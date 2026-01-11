#!/usr/bin/env node
// Direct test of compiled dist/index.js to see actual errors

console.log('[TEST] Node version:', process.version);
console.log('[TEST] CWD:', process.cwd());
console.log('[TEST] Loading compiled server...');

try {
  require('./dist/index.js');
  console.log('[TEST] Server module loaded successfully');
  
  // Wait a bit to see if server starts
  setTimeout(() => {
    console.log('[TEST] Still running after 5 seconds');
  }, 5000);
} catch (err) {
  console.error('[ERROR] Failed to load server:', err.message);
  console.error('[STACK]', err.stack);
  process.exit(1);
}
