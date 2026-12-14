# Local certificate results, 14 December 2026

Both commands completed successfully. These are exact outward-interval calculations; floating-point root guesses are checked against exact endpoints.

```sh
cd problems/espinosa-highly-abundant-phi/sims
python3 ha_small_certificate.py --hi 1000000
python3 ha_large_certificate.py --hi 1000000000000000000000000
```

Small: 15366 increments, 8663 distinct nontrivial prefixes, 8660 certified CA, three certified by exact subset comparison. Four subsets at each of the three exceptional prefixes:

| First n | Through n | Removal (p,k) | Addition (p,k) |
|---:|---:|---|---|
|3411|3411|(31,2)|(541,1)|
|181705|181706|(2,17)|(18493,1)|
|286200|286200|(229,2)|(27953,1)|

No competitor in any of the exact rational subset tests. PASS through 10^6.

Large: pmax=1316074, high intervals=49239, low intervals intersecting high intervals=1, maximum distinct eligible levels >=2=2, triple overlap intervals=[].
High-level counts (k=4,5,...,79): 43421, 4138, 888, 301, 135, 73, 45, 30, 21, 17, 13, 10, 9, 8, 7, 6, 6, 6, 5, 4, 4, 4, 4, 3, 3, 3, 3, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1.
PASS on [10^6,10^24]. Runtime about 12 seconds on the local container.

The two ranges combine with the analytic defect theorem to exclude every counterexample through 10^24. Beyond this bound only the structural theorem and sparse exceptional-set upper bound are proved.
