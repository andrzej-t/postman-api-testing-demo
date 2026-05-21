# Edge Case Scenarios — NBP Web API

## 1. Boundary Date Range (Maximum Allowed)

### Test Case: Maximum supported range

**Request:**
```
GET /exchangerates/rates/a/usd/2026-01-01/2026-04-01/
```

**Expected Results:**
- Status code: 200 (if within limit)
- Response contains maximum allowed dataset

---

## 2. Single-Day Range

### Test Case: Same start and end date

**Request:**
```
GET /exchangerates/rates/a/usd/2026-01-01/2026-01-01/
```

**Expected Results:**
- Status code: 200
- Response contains exactly one record

---

## 3. Future Date Request

### Test Case: Requesting future data

**Request:**
```
GET /exchangerates/rates/a/usd/2030-01-01/
```

**Expected Results:**
- Status code: 404 or empty dataset

---

## 4. Large Volume Response

### Test Case: Maximum dataset size

**Expected Results:**
- API responds within acceptable time
- No missing or corrupted records
- Response structure remains consistent

---

## 5. Special Characters in URL

### Test Case: Inject invalid characters

**Request:**
```
GET /exchangerates/rates/a/usd/%20/
```

**Expected Results:**
- Status code: 400 or 404
- API handles input safely without crash