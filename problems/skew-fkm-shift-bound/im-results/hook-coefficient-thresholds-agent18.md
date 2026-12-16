# Fixed-q hook coefficient threshold scan

**Evidence class:** exact finite integer computation, not a proof of a uniform threshold theorem.

For each fixed q, the script evaluates the explicit coefficients
\[
\alpha_r(p)=q\binom{q-1}{r}\left(\binom pr-(-1)^r(1-r)^q\right),\quad
\beta(p)=\binom{p+q}{q}-q\binom{p+q-1}{q-1}-\frac{q!(q-1)(q-2)}2
\]
for successive integers p and records the first p at which all coefficients are nonnegative. Since each alpha_r is nondecreasing in p and beta has the factorized form
\[
\beta(p)=\frac{(p+1)\cdots(p+q-1)(p-q(q-1))}{q!}
-\frac{q!(q-1)(q-2)}2,
\]
the first passing p in the scan is the minimum within the searched range. The table is a guide for proof development; it does not itself establish a theorem for arbitrary q.

| q | first passing p | beta at threshold |
|---:|---:|---:|
| 2 | 2 | 0 |
| 3 | 7 | 6 |
| 4 | 13 | 68 |
| 5 | 21 | 1810 |
| 6 | 31 | 55632 |
| 7 | 43 | 1922088 |
| 8 | 57 | 76805304 |
| 9 | 73 | 3563645310 |
| 10 | 91 | 190092544040 |
| 11 | 111 | 11500455681176 |
| 12 | 133 | 779066089684236 |

The q=5 and q=6 rows are proved in the accompanying hook manuscript. Rows beyond those are exploratory until their coefficient inequalities are proved in a human-readable argument.
