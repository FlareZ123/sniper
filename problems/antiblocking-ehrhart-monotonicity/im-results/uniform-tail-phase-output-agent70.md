# Exact output of uniform_tail70.py 30

The certificate checks the full all-integer phase for every nontrivial
uniform-matroid polytope with min(rank,corank)<=30. For h=1 use the
elementary rank-one and A6 truncated-cube proofs. Each row for h>=2
gives the smallest found dimension D where both monotone analytic
bounds hold, and a complete exact derivative certificate and finite
integer checks below D. All derivative cutoffs were M=h+1.

```
h 2 epsilon 0 D 13 finite dimensions 9 max t cutoff 3 steps 9
h 2 epsilon 1 D 12 finite dimensions 7 max t cutoff 3 steps 7
h 3 epsilon 0 D 19 finite dimensions 13 max t cutoff 4 steps 26
h 3 epsilon 1 D 18 finite dimensions 11 max t cutoff 4 steps 22
h 4 epsilon 0 D 25 finite dimensions 17 max t cutoff 5 steps 51
h 4 epsilon 1 D 25 finite dimensions 16 max t cutoff 5 steps 48
h 5 epsilon 0 D 32 finite dimensions 22 max t cutoff 6 steps 88
h 5 epsilon 1 D 31 finite dimensions 20 max t cutoff 6 steps 80
h 6 epsilon 0 D 38 finite dimensions 26 max t cutoff 7 steps 130
h 6 epsilon 1 D 38 finite dimensions 25 max t cutoff 7 steps 125
h 7 epsilon 0 D 45 finite dimensions 31 max t cutoff 8 steps 186
h 7 epsilon 1 D 44 finite dimensions 29 max t cutoff 8 steps 174
h 8 epsilon 0 D 52 finite dimensions 36 max t cutoff 9 steps 252
h 8 epsilon 1 D 51 finite dimensions 34 max t cutoff 9 steps 238
h 9 epsilon 0 D 58 finite dimensions 40 max t cutoff 10 steps 320
h 9 epsilon 1 D 58 finite dimensions 39 max t cutoff 10 steps 312
h 10 epsilon 0 D 70 finite dimensions 50 max t cutoff 11 steps 450
h 10 epsilon 1 D 65 finite dimensions 44 max t cutoff 11 steps 396
h 11 epsilon 0 D 88 finite dimensions 66 max t cutoff 12 steps 660
h 11 epsilon 1 D 72 finite dimensions 49 max t cutoff 12 steps 490
h 12 epsilon 0 D 108 finite dimensions 84 max t cutoff 13 steps 924
h 12 epsilon 1 D 88 finite dimensions 63 max t cutoff 13 steps 693
h 13 epsilon 0 D 130 finite dimensions 104 max t cutoff 14 steps 1248
h 13 epsilon 1 D 108 finite dimensions 81 max t cutoff 14 steps 972
h 14 epsilon 0 D 154 finite dimensions 126 max t cutoff 15 steps 1638
h 14 epsilon 1 D 130 finite dimensions 101 max t cutoff 15 steps 1313
h 15 epsilon 0 D 180 finite dimensions 150 max t cutoff 16 steps 2100
h 15 epsilon 1 D 154 finite dimensions 123 max t cutoff 16 steps 1722
h 16 epsilon 0 D 208 finite dimensions 176 max t cutoff 17 steps 2640
h 16 epsilon 1 D 180 finite dimensions 147 max t cutoff 17 steps 2205
h 17 epsilon 0 D 238 finite dimensions 204 max t cutoff 18 steps 3264
h 17 epsilon 1 D 208 finite dimensions 173 max t cutoff 18 steps 2768
h 18 epsilon 0 D 270 finite dimensions 234 max t cutoff 19 steps 3978
h 18 epsilon 1 D 238 finite dimensions 201 max t cutoff 19 steps 3417
h 19 epsilon 0 D 304 finite dimensions 266 max t cutoff 20 steps 4788
h 19 epsilon 1 D 270 finite dimensions 231 max t cutoff 20 steps 4158
h 20 epsilon 0 D 340 finite dimensions 300 max t cutoff 21 steps 5700
h 20 epsilon 1 D 304 finite dimensions 263 max t cutoff 21 steps 4997
h 21 epsilon 0 D 378 finite dimensions 336 max t cutoff 22 steps 6720
h 21 epsilon 1 D 340 finite dimensions 297 max t cutoff 22 steps 5940
h 22 epsilon 0 D 418 finite dimensions 374 max t cutoff 23 steps 7854
h 22 epsilon 1 D 378 finite dimensions 333 max t cutoff 23 steps 6993
h 23 epsilon 0 D 460 finite dimensions 414 max t cutoff 24 steps 9108
h 23 epsilon 1 D 418 finite dimensions 371 max t cutoff 24 steps 8162
h 24 epsilon 0 D 504 finite dimensions 456 max t cutoff 25 steps 10488
h 24 epsilon 1 D 460 finite dimensions 411 max t cutoff 25 steps 9453
h 25 epsilon 0 D 550 finite dimensions 500 max t cutoff 26 steps 12000
h 25 epsilon 1 D 504 finite dimensions 453 max t cutoff 26 steps 10872
h 26 epsilon 0 D 598 finite dimensions 546 max t cutoff 27 steps 13650
h 26 epsilon 1 D 550 finite dimensions 497 max t cutoff 27 steps 12425
h 27 epsilon 0 D 648 finite dimensions 594 max t cutoff 28 steps 15444
h 27 epsilon 1 D 598 finite dimensions 543 max t cutoff 28 steps 14118
h 28 epsilon 0 D 700 finite dimensions 644 max t cutoff 29 steps 17388
h 28 epsilon 1 D 648 finite dimensions 591 max t cutoff 29 steps 15957
h 29 epsilon 0 D 754 finite dimensions 696 max t cutoff 30 steps 19488
h 29 epsilon 1 D 700 finite dimensions 641 max t cutoff 30 steps 17948
h 30 epsilon 0 D 810 finite dimensions 750 max t cutoff 31 steps 21750
h 30 epsilon 1 D 754 finite dimensions 693 max t cutoff 31 steps 20097
PASS 13751 dimension/rank cases; 308444 integer steps; maximum cutoff 31
```

All finite dimension cases are proven for every integer t>=1,
not just the printed finite comparisons, because the exact polynomial
certificate covers the entire half-line t>=M. The monotone product
bound at each D covers every larger dimension. This leaves min(rank,
corank)>30 outside the two central lines and the analytic outer
dimension region as the main unresolved global phase.
