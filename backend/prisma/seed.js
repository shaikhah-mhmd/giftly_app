const { PrismaClient } = require('@prisma/client');
const { PrismaPg } = require('@prisma/adapter-pg');
require('dotenv').config();

const adapter = new PrismaPg({ connectionString: process.env.DATABASE_URL });
const prisma = new PrismaClient({ adapter });

async function main() {
  const store = await prisma.store.create({
    data: {
      name: 'Amazon',
      location: 'Online',
      link: 'https://amazon.com',
      gifts: {
        create: [
          { name: 'Wireless Headphones', price: 45, category: 'Tech', purchaseLink: 'https://amazon.com/headphones' },
          { name: 'Scented Candle', price: 15, category: 'Home', purchaseLink: 'https://amazon.com/candle' },
          { name: 'Board Game', price: 30, category: 'Games', purchaseLink: 'https://amazon.com/boardgame' },
        ],
      },
    },
  });

  console.log('Seeded store:', store);
}

main()
  .catch((e) => console.error(e))
  .finally(async () => await prisma.$disconnect());