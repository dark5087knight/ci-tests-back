export function readConfig(env: NodeJS.ProcessEnv = process.env) {
  const rawPort = env.PORT?.trim();
  const port = rawPort ? Number(rawPort) : 4000;
  if (!Number.isInteger(port) || port < 1 || port > 65535)
    throw new Error("PORT must be an integer from 1 to 65535");
  const databaseUrl = env.DATABASE_URL?.trim();
  if (!databaseUrl) throw new Error("DATABASE_URL is required");
  const corsOrigins = (env.CORS_ORIGINS ?? "")
    .split(",")
    .map((s) => s.trim())
    .filter(Boolean);
  if (corsOrigins.length === 0) throw new Error("CORS_ORIGINS is required");
  const instanceId = env.INSTANCE_ID?.trim() || "backend-a";
  if (!/^[a-zA-Z0-9._-]{1,80}$/.test(instanceId))
    throw new Error(
      "INSTANCE_ID must contain 1-80 letters, digits, dots, underscores or hyphens",
    );
  return {
    port,
    host: env.HOST?.trim() || "127.0.0.1",
    instanceId,
    appName: env.APP_NAME?.trim() || "task-api",
    databaseUrl,
    labEnabled:
      env.NODE_ENV?.trim() === "development" &&
      env.ENABLE_LAB_ENDPOINTS?.trim() === "true",
    corsOrigins,
  };
}
export type Config = ReturnType<typeof readConfig>;
