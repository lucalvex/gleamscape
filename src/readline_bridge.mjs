import { createRequire } from 'module';
const require = createRequire(import.meta.url);
const readlineSync = require('readline-sync');

export function question(prompt) {
  return readlineSync.question(prompt);
}