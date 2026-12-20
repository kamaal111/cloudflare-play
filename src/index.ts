import { Hono } from 'hono';

import type { HonoEnvironment } from './context';
import { createDB } from './db';
import { users as usersTable } from './db/schema';

const app = new Hono<HonoEnvironment>();

app.get('/', c => {
  return c.text('Hello Hono!');
});

app.get('/users-count', async c => {
  const db = createDB(c);
  const users = await db.select().from(usersTable);

  return c.json({ count: users.length });
});

export default app;
