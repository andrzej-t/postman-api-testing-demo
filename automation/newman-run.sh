#!/bin/bash

echo "Starting Newman API tests..."

mkdir -p test-results

newman run postman/collections/nbp-api-tests.postman_collection.json \
  -e postman/environments/nbp-environment.postman_environment.json \
  -r cli,html \
  --reporter-html-export test-results/newman-report.html

EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  echo "All tests passed successfully."
else
  echo "Some tests failed."
fi

exit $EXIT_CODE