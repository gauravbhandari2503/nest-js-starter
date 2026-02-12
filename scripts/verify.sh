#!/bin/bash

BASE_URL="http://localhost:3000"

echo "Registering Student..."
curl -X POST $BASE_URL/auth/register -H "Content-Type: application/json" -d '{"email": "student@example.com", "password": "password", "role": "student"}'
echo -e "\n"

echo "Registering Admin..."
curl -X POST $BASE_URL/auth/register -H "Content-Type: application/json" -d '{"email": "admin@example.com", "password": "password", "role": "admin"}'
echo -e "\n"

echo "Logging in as Admin..."
LOGIN_RES=$(curl -s -X POST $BASE_URL/auth/login -H "Content-Type: application/json" -d '{"email": "admin@example.com", "password": "password"}')
TOKEN=$(echo $LOGIN_RES | grep -o '"access_token":"[^"]*' | cut -d'"' -f4)
echo "Token: $TOKEN"

echo "Creating Course..."
CREATE_RES=$(curl -s -X POST $BASE_URL/courses -H "Authorization: Bearer $TOKEN" -H "Content-Type: application/json" -d '{"title": "Test Course", "description": "Desc", "content": "Content"}')
echo "Create Res: $CREATE_RES"
COURSE_ID=$(echo $CREATE_RES | grep -o '"_id":"[^"]*' | cut -d'"' -f4)
echo "Course ID: $COURSE_ID"
echo -e "\n"

echo "Getting Courses..."
curl -X GET $BASE_URL/courses
echo -e "\n"

echo "Deleting Course..."
curl -X DELETE $BASE_URL/courses/$COURSE_ID -H "Authorization: Bearer $TOKEN"
echo -e "\n"

echo "Getting Courses again..."
curl -X GET $BASE_URL/courses
echo -e "\n"
