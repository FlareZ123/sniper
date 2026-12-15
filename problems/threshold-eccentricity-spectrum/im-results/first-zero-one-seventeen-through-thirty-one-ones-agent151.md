# First-zero-one four-pair rigidity through thirty-one one-vertices

**Status:** author-level exact partial theorem, 15 December 2026. This extends the fixed-one-count endpoint reduction through D=31. The unrestricted standard minimum-rule problem remains open.

## Theorem

For every \(D\in\{17,18,\ldots,31\}\), a connected threshold graph with complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,\qquad b+d+f+h=D,
\]
is determined by its standard minimum-rule eccentricity spectrum among all connected threshold graphs.

As in the D=15 and D=16 notes, the claim is conditional on Agent 89's inherited analytic endpoint reduction. For \(t\le4\) the earlier family theorem applies. For \(t\ge5\), the endpoint equation and sixth-coefficient identity reduce any nontrivial mate to the finite arithmetic enumeration below.

## Exact enumeration

For each D, enumerate positive endpoints satisfying
\[
b'>b,\quad h>h'\ge b+2,\quad h\ge b'+2,
\quad b+h\le D-2,\quad b'+h'\le D-2,
\]
\[
tK=2hh'(b'-b),\quad
K=(b'-b)h(h'-1)-b(b'+1)(h-h')>0,
\quad t\in\mathbb Z,\ t\ge5.
\]
The sixth-coefficient equation gives
\[
T=\frac{2bh'(2D+1)^2(t+2)}
 {t(b+1)-h'(t-2-4b)}.
\]
The denominator must be positive in an actual comparison. Filter the endpoint list by positive integral T, then enumerate
\[
T=(t+2)D(2D+1)+cq_t(D-b)+eq_t(f+h)+gq_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\]
over all positive integers \(c,e,g,f\) with \(d=D-b-h-f\ge1\).

The exact endpoint, positive-T, scalar-solution and common-moment counts are:

| D | Endpoint rows | Positive integral T | Scalar solutions | Positive integral moment-compatible mates |
|---:|---:|---:|---:|---:|
| 17 | 47 | 32 | 0 | 0 |
| 18 | 68 | 35 | 11 | 0 |
| 19 | 84 | 49 | 10 | 0 |
| 20 | 108 | 50 | 72 | 1 |
| 21 | 121 | 57 | 2 | 0 |
| 22 | 135 | 82 | 46 | 2 |
| 23 | 150 | 65 | 12 | 1 |
| 24 | 188 | 84 | 39 | 0 |
| 25 | 208 | 111 | 14 | 0 |
| 26 | 237 | 92 | 62 | 3 |
| 27 | 263 | 126 | 24 | 0 |
| 28 | 300 | 154 | 103 | 3 |
| 29 | 331 | 125 | 24 | 1 |
| 30 | 375 | 139 | 146 | 1 |
| 31 | 406 | 206 | 53 | 0 |

An endpoint row includes every integral \(t\ge5\) solution with \(K>0\), even when the denominator of T is nonpositive; such a row cannot contribute a positive T. The checker separately excludes zero and negative denominators. Every scalar solution is tested against every admissible candidate split \(1\le d'\le D-b'-h'-1\) by solving the common \((S_0,M,N)\) linear system over \(\mathbb Q\). The final column counts only triples of positive integers.

## The twelve moment-compatible cases and fifth traces

Only D=20,22,23,26,28,29,30 leave candidates after the first three common zero-run moments. In the following table the original scalar parameters are listed as \((b,h;t;f,c,e,g,d)\), followed by the candidate split \((d';c',e',g')\).

| D | Original parameters | Candidate split | Original \(\operatorname{tr}(E^5)\) | Candidate \(\operatorname{tr}(E'^5)\) |
|---:|---|---|---:|---:|
| 20 | (2,9;36;3,22,29,15,6) | (3;28,31,7) | 15,823,883,700 | 16,042,434,900 |
| 22 | (2,9;36;2,19,17,59,9) | (6;17,60,18) | 24,057,329,640 | 24,268,419,240 |
| 22 | (2,9;36;6,27,19,17,5) | (2;33,22,8) | 19,365,296,040 | 19,739,561,640 |
| 23 | (1,17;17;1,24,8,21,4) | (2;45,7,1) | 10,022,586,100 | 10,242,432,820 |
| 26 | (1,17;17;1,30,11,15,7) | (3;39,15,2) | 14,794,226,680 | 15,139,694,680 |
| 26 | (2,9;36;8,14,3,130,7) | (11;13,105,29) | 47,008,282,200 | 46,928,778,360 |
| 26 | (2,9;36;14,13,21,59,1) | (9;35,36,22) | 34,391,465,280 | 34,626,678,720 |
| 28 | (2,9;36;8,30,12,54,9) | (7;27,42,27) | 41,930,209,740 | 42,633,263,820 |
| 28 | (2,9;36;9,24,12,80,8) | (12;30,62,24) | 46,211,766,780 | 46,471,654,140 |
| 28 | (2,9;36;12,24,25,27,5) | (3;17,44,15) | 38,754,616,860 | 39,662,344,860 |
| 29 | (3,11;55;9,9,11,35,6) | (12;20,34,1) | 42,948,285,240 | 43,038,897,240 |
| 30 | (2,9;36;2,15,73,83,17) | (14;13,125,33) | 71,443,336,920 | 71,918,589,720 |

For each row, the original and candidate words are respectively
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad
0^1 1^{b'}0^{c'}1^{d'}0^{e'}1^{f'}0^{g'}1^{h'},
\]
where \((b',h')\) is the endpoint row and \(f'=D-b'-h'-d'\). The full eccentricity matrix has block form
\[
E=\begin{pmatrix}2A(H)&J\\J^T&J_t-I_t\end{pmatrix}.
\]
The fifth-trace identity and exact matrix construction are independently replayed by the Python checker. In all twelve cases the fifth traces differ, so none can be cospectral. The Lean file kernel-checks all twelve final integer inequalities; it does not purport to formalize the graph-to-matrix construction or finite endpoint enumeration.

## Conclusion and limits

The first-zero-one four-pair family is now determined through \(D=31\), conditional on the inherited endpoint reduction. Consequently any remaining member of this stratum has \(D\ge32\). The cubic graph-order bound from Agent 89 remains available at each fixed D. This is not a solution of the unrestricted threshold-graph eccentricity-spectrum problem, does not address other four-pair strata, and does not change the complete-solution count.

Reproduce with `check_first_zero_one_d17_d31_agent151.py`; it uses exact Python integers and `Fraction`, and independently multiplies the full eccentricity matrices for all twelve fifth-trace comparisons. `FirstZeroOneD17D31Agent151.lean` checks the final numerical inequalities with `--trust=0 --error=hasSorry -DwarningAsError=true` and standard axioms only.
