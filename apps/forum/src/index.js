import { closePool } from './database.js';
import { getThreadBySlug, listRecentThreads } from './forum.js';

async function main() {
  const slug = process.argv[2];
  const result = slug
    ? await getThreadBySlug(slug)
    : await listRecentThreads();

  if (slug && result === null) {
    console.error(`Thread not found: ${slug}`);
    process.exitCode = 1;
    return;
  }

  console.log(JSON.stringify(result, null, 2));
}

try {
  await main();
} catch (error) {
  console.error('Forum database request failed:', error.message);
  process.exitCode = 1;
} finally {
  await closePool();
}
