# Exact mixed full/near-full certificate receipt

Agent65, 2026-12-05. Standard-library integer arithmetic; one row per N. Columns: width, N, partition count, elementary slots (all m), negative rows, maximum elementary product support.

```
4 1 5 10 0 1
4 2 15 45 0 2
4 3 35 140 0 4
4 4 70 350 0 7
4 5 126 756 0 11
4 6 210 1470 0 17
4 7 330 2640 0 23
4 8 495 4455 0 32
4 9 715 7150 0 42
4 10 1001 11011 0 54
4 11 1365 16380 0 68
4 12 1820 23660 0 85
4 13 2380 33320 0 103
4 14 3060 45900 0 125
4 15 3876 62016 0 149
4 16 4845 82365 0 176
4 17 5985 107730 0 206
4 18 7315 138985 0 240
4 19 8855 177100 0 276
4 20 10626 223146 0 317
4 21 12650 278300 0 361
4 22 14950 343850 0 409
```

All rows PASS. See [proof and algorithm](finite-alphabet-bell-agent65.md) and [checker](../sims/near_full_bell_agent65.py). This is author-run evidence, not independent review.

## Width five, unshifted

Same checker, `python3 near_full_bell_agent65.py 5 1 16`. All rows PASS; columns as above.

```
5 1 6 12 0 1
5 2 21 63 0 2
5 3 56 224 0 5
5 4 126 630 0 10
5 5 252 1512 0 18
5 6 462 3234 0 30
5 7 792 6336 0 46
5 8 1287 11583 0 69
5 9 2002 20020 0 98
5 10 3003 33033 0 137
5 11 4368 52416 0 185
5 12 6188 80444 0 245
5 13 8568 119952 0 318
5 14 11628 174420 0 407
5 15 15504 248064 0 513
5 16 20349 345933 0 639
```

Total 1,097,876 slots; N=17 interrupted by a timeout, no PASS inferred.
