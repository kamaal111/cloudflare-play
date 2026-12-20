import type { Context, Input } from 'hono';

interface Env {
  DB: D1Database;
}

export interface HonoEnvironment {
  Bindings: Env;
}

export type HonoContext<P extends string = string, I extends Input = Input> = Context<HonoEnvironment, P, I>;
