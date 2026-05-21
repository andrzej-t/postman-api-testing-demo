# API Overview — NBP Web API Testing Project

## 1. Project Purpose

This project demonstrates API testing of the official National Bank of Poland (NBP) Web API using Postman and Newman.

The goal is to validate API functionality, data correctness, and error handling for currency exchange rates and gold price data.

---

## 2. API Under Test

### Name:
NBP Web API

### Official Documentation:
https://api.nbp.pl/en.html

### Base URL:
```
https://api.nbp.pl/api
```

---

## 3. API Type

- REST API
- Public access (no authentication required)
- JSON responses
- Read-only data service

---

## 4. Business Domain

The API provides financial data including:
- foreign currency exchange rates
- historical exchange rates
- gold price data published by the National Bank of Poland

---

## 5. Main Functional Areas

This project covers testing of the following API areas:

### Currency Exchange Rates
- Current rates for major currencies (USD, EUR, GBP, etc.)
- Historical exchange rate data

### Precious Metals
- Gold price data endpoint

---

## 6. Key Characteristics

- Stateless API
- No authentication or authorization layer
- Standard HTTP methods (GET only)
- Time-series financial data
- Strict validation for date-based queries

---

## 7. Response Format

All responses are returned in JSON format.

Example structure (currency rates):

```json
{
  "table": "A",
  "currency": "US dollar",
  "code": "USD",
  "rates": [
    {
      "no": "101/A/NBP/2026",
      "effectiveDate": "2026-05-19",
      "mid": 3.95
    }
  ]
}
```

---

## 8. Test Artifacts in This Project

This repository contains:

- Postman collection (API test cases)
- Environment configuration
- Test strategy document
- Positive test scenarios
- Negative test scenarios
- Edge case scenarios
- Newman automation scripts
- CI pipeline configuration (GitHub Actions)

---

## 9. Testing Approach  

Detailed testing approach is documented in:
```
test-strategy.md
```

---

## 10. Test Coverage  

Detailed scenarios are documented in:
```
positive-scenarios.md
negative-scenarios.md
edge-cases.md
```

---

## 11. Automation & CI

Automated execution is handled using:
- Newman (CLI test runner for Postman)
- GitHub Actions (CI pipeline execution)

Pipeline configuration is stored in:
```
.github/workflows/
```

---

## 12. Project Goal Summary

The goal of this project is to demonstrate practical API testing skills, including:
- understanding REST APIs
- designing test scenarios
- validating JSON responses
- handling negative and edge cases
- automating API tests in CI environment