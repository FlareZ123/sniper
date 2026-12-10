# Exact bounded-second-part certificate

Run python3 ../sims/shifted_param70.py 13. Every lower-row pattern
is exhaustive, and the certified numerator is a polynomial in the
unbounded top part minus B+1.

```
B 1 lower patterns 1 max numerator degree 0
B 2 lower patterns 4 max numerator degree 1
B 3 lower patterns 16 max numerator degree 2
B 4 lower patterns 63 max numerator degree 3
B 5 lower patterns 246 max numerator degree 4
B 6 lower patterns 957 max numerator degree 5
B 7 lower patterns 3718 max numerator degree 6
B 8 lower patterns 14443 max numerator degree 7
B 9 lower patterns 56134 max numerator degree 8
B 10 lower patterns 218348 max numerator degree 9
B 11 lower patterns 850136 max numerator degree 10
B 12 lower patterns 3313334 max numerator degree 11
B 13 lower patterns 12926460 max numerator degree 12
PASS 17383860 patterns; all top parts unbounded
```
All numerator constants are strictly positive; all other coefficients
are nonnegative. By the analytic formula and ideal-interval flag
coproduct this proves Conj. 7.10 for every skew shifted shape with
second outer part at most 13, without any bound on first part or
total cell count. The companion analytic proof covers every shape
with at most three rows, without part-size bounds.
