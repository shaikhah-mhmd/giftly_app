const express = require('express');
const { PrismaClient } = require('@prisma/client');
const { PrismaPg } = require('@prisma/adapter-pg');
require('dotenv').config();
const adapter = new PrismaPg({ connectionString: process.env.DATABASE_URL });
const prisma = new PrismaClient({ adapter });
const app = express();
const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
function requireAuth(req, res, next) {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({ error: 'No token provided' });
  }

  const token = authHeader.split(' ')[1];

  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.userId = decoded.userId;
    next();
  } catch (err) {
    return res.status(401).json({ error: 'Invalid or expired token' });
  }
}
app.use(express.json());

app.get('/', (req, res) => {
  res.json({ message: 'Giftly API running' });
});

app.get('/gifts', async (req, res) => {
  const gifts = await prisma.gift.findMany();
  res.json(gifts);
});

app.post('/gifts', requireAuth, async (req, res) => {
  const { name, price, category, purchaseLink, storeId } = req.body;
  const gift = await prisma.gift.create({
    data: { name, price, category, purchaseLink, storeId },
  });
  res.status(201).json(gift);
});

app.get('/recommendations', async (req, res) => {
  const { budget, category } = req.query;
  const gifts = await prisma.gift.findMany({
    where: {
      price: budget ? { lte: parseFloat(budget) } : undefined,
      category: category ? { equals: category, mode: 'insensitive' } : undefined,
    },
  });
  res.json(gifts);
});

app.post('/signup', async (req, res) => {
  const { name, email, password } = req.body;

  const existing = await prisma.user.findUnique({ where: { email } });
  if (existing) {
    return res.status(400).json({ error: 'Email already in use' });
  }

  const hashedPassword = await bcrypt.hash(password, 10);

  const user = await prisma.user.create({
    data: { name, email, password: hashedPassword },
  });

  res.status(201).json({ id: user.id, name: user.name, email: user.email });
});

app.post('/login', async (req, res) => {
  const { email, password } = req.body;

  const user = await prisma.user.findUnique({ where: { email } });
  if (!user) {
    return res.status(401).json({ error: 'Invalid email or password' });
  }

  const valid = await bcrypt.compare(password, user.password);
  if (!valid) {
    return res.status(401).json({ error: 'Invalid email or password' });
  }

  const token = jwt.sign({ userId: user.id }, process.env.JWT_SECRET, { expiresIn: '7d' });

  res.json({ token, user: { id: user.id, name: user.name, email: user.email } });
});
app.post('/occasions', requireAuth, async (req, res) => {
  const { name, date, reminderDays } = req.body;

  const occasion = await prisma.occasion.create({
    data: {
      name,
      date: new Date(date),
      userId: req.userId,
    },
  });

  if (reminderDays) {
    const reminderDate = new Date(date);
    reminderDate.setDate(reminderDate.getDate() - parseInt(reminderDays));

    await prisma.reminder.create({
      data: {
        date: reminderDate,
        message: `Reminder: ${name} is coming up!`,
        occasionId: occasion.id,
      },
    });
  }

  res.status(201).json(occasion);
});

app.get('/occasions', requireAuth, async (req, res) => {
  const occasions = await prisma.occasion.findMany({
    where: { userId: req.userId },
    include: { reminders: true },
    orderBy: { date: 'asc' },
  });

  res.json(occasions);
});
app.post('/recipients', async (req, res) => {
  const { name, age, interests } = req.body;
  if (!name || age == null || !interests) {
    return res.status(400).json({ error: 'name, age, and interests are required' });
  }
  const recipient = await prisma.recipient.create({
    data: { name, age: parseInt(age), interests },
  });
  res.status(201).json(recipient);
});

app.get('/recipients/:id', async (req, res) => {
  const recipient = await prisma.recipient.findUnique({
    where: { id: parseInt(req.params.id) },
  });
  if (!recipient) return res.status(404).json({ error: 'Recipient not found' });
  res.json(recipient);
});

// --- Favorites ---
app.post('/favorites', requireAuth, async (req, res) => {
  const { recipientId } = req.body;
  if (!recipientId) return res.status(400).json({ error: 'recipientId is required' });

  const recipient = await prisma.recipient.findUnique({ where: { id: recipientId } });
  if (!recipient) return res.status(404).json({ error: 'Recipient not found' });

  const favorite = await prisma.favorite.create({
    data: { userId: req.userId, recipientId },
    include: { recipient: true },
  });
  res.status(201).json(favorite);
});

app.get('/favorites', requireAuth, async (req, res) => {
  const favorites = await prisma.favorite.findMany({
    where: { userId: req.userId },
    include: { recipient: true },
  });
  res.json(favorites);
});

app.delete('/favorites/:id', requireAuth, async (req, res) => {
  const favorite = await prisma.favorite.findUnique({
    where: { id: parseInt(req.params.id) },
  });
  if (!favorite || favorite.userId !== req.userId) {
    return res.status(404).json({ error: 'Favorite not found' });
  }
  await prisma.favorite.delete({ where: { id: favorite.id } });
  res.status(204).send();
});

// --- Stores ---
app.get('/stores', async (req, res) => {
  const stores = await prisma.store.findMany();
  res.json(stores);
});

app.listen(3000, () => console.log('Server running on http://localhost:3000'));
