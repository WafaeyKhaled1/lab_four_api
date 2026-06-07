#!/bin/bash
export PATH="$HOME/.rbenv/bin:$HOME/.rbenv/shims:$PATH"
cd /home/wafaey/ruby/lab_four_api

echo "=== 1. CREATE User 1 ==="
curl -s -X POST http://localhost:3000/users \
  -H "Content-Type: application/json" \
  -d '{"user":{"name":"Alice","email":"alice@example.com"}}'

echo ""
echo "=== 2. CREATE User 2 ==="
curl -s -X POST http://localhost:3000/users \
  -H "Content-Type: application/json" \
  -d '{"user":{"name":"Bob","email":"bob@example.com"}}'

echo ""
echo "=== 3. LIST Users ==="
curl -s http://localhost:3000/users

echo ""
echo "=== 4. SHOW User 1 ==="
curl -s http://localhost:3000/users/1

echo ""
echo "=== 5. UPDATE User 1 ==="
curl -s -X PATCH http://localhost:3000/users/1 \
  -H "Content-Type: application/json" \
  -d '{"user":{"name":"Alice Wonderland"}}'

echo ""
echo "=== 6. DELETE User 2 ==="
curl -s -w "HTTP %{http_code}" -X DELETE http://localhost:3000/users/2

echo ""
echo ""
echo "=== 7. CREATE Post for User 1 ==="
curl -s -X POST http://localhost:3000/posts \
  -H "Content-Type: application/json" \
  -d '{"post":{"title":"My First Post","body":"Hello World!","user_id":1}}'

echo ""
echo "=== 8. LIST Posts ==="
curl -s http://localhost:3000/posts

echo ""
echo "=== 9. SHOW Post 1 ==="
curl -s http://localhost:3000/posts/1

echo ""
echo "=== 10. UPDATE Post 1 ==="
curl -s -X PATCH http://localhost:3000/posts/1 \
  -H "Content-Type: application/json" \
  -d '{"post":{"title":"Updated Title"}}'

echo ""
echo "=== 11. LIST Users (verify cascading - no Bob) ==="
curl -s http://localhost:3000/users

echo ""
echo "=== 12. DELETE Post 1 ==="
curl -s -w "HTTP %{http_code}" -X DELETE http://localhost:3000/posts/1

echo ""
