import { drizzle } from 'drizzle-orm/d1';

import type { HonoContext } from '../context';

export function createDB(c: HonoContext) {
  return drizzle(c.env.DB);
}
