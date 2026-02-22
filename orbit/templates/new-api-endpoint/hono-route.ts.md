# Hono API Route Template

```typescript
import { Hono } from "hono";
import { z } from "zod";
import { zValidator } from "@hono/zod-validator";

const app = new Hono();

// --- Validation Schemas ---
const createSchema = z.object({
  // TODO: Define input schema
});

// --- Routes ---
app.get("/", async (c) => {
  // TODO: List endpoint
  return c.json({ data: [] });
});

app.post("/", zValidator("json", createSchema), async (c) => {
  const input = c.req.valid("json");
  // TODO: Create endpoint
  return c.json({ success: true }, 201);
});

app.get("/:id", async (c) => {
  const id = c.req.param("id");
  // TODO: Get by ID endpoint
  return c.json({ data: null });
});

export default app;
```

## Conventions
- Zod validation on all inputs
- Services for business logic (routes are thin)
- Error responses: `{ error: string, code: string }`
- Auth middleware for protected routes
