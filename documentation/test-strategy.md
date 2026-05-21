# Test Strategy — NBP Web API Testing Project

## 1. Objective

The objective of this testing project is to validate the functionality, reliability, and data accuracy of the NBP Web API using Postman and Newman.

The focus is on:
- verifying correct API responses,
- validating business rules,
- ensuring proper error handling,
- automating test execution via CI pipeline.

---

## 2. Scope

### In Scope:
- Currency exchange rate endpoints
- Historical exchange rate endpoints
- Gold price endpoint
- Positive and negative API behavior
- Response validation (status codes, schema, data types)

### Out of Scope:
- Performance/load testing
- Security penetration testing
- Authentication (API is public and does not require auth)
- Data modification (API is read-only)

---

## 3. Testing Approach

The testing approach is based on:

### Functional Testing
- Validate correct response for valid requests
- Validate business logic (currency codes, date ranges)

### Negative Testing
- Validate API behavior with invalid inputs
- Ensure proper error codes are returned

### Boundary Testing
- Validate limits (e.g., date range restrictions)

### Data Validation
- Ensure correct structure of response
- Validate numeric values and required fields

---

## 4. Tools Used

- Postman — API test design and execution
- Newman — CLI automation
- GitHub Actions — CI pipeline execution
- JavaScript — Postman test scripts

---

## 5. Test Levels

- Smoke Testing (basic endpoint availability)
- Functional API Testing
- Regression Testing (via Newman automation)

---

## 6. Exit Criteria

Testing is considered successful when:
- All critical endpoints return expected responses
- No high-severity test failures remain
- CI pipeline executes successfully