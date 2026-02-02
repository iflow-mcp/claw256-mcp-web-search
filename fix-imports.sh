#!/bin/bash
cd /app/auto-mcp-upload/data/2579/dist

# Fix .js.js -> .js
find . -name "*.js" -exec sed -i 's/\.js\.js/.js/g' {} \;

# Fix ../types -> ../types/index.js
find . -name "*.js" -exec sed -i "s|from '../types'|from '../types/index.js'|g" {} \;

echo "Imports fixed"