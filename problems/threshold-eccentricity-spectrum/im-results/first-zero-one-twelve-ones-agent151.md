# First-zero-one four-pair rigidity at twelve one-vertices

**Status:** author-level partial theorem, 15 December 2026. This extends Agent 151's D=11 exact exclusion by one value of the total one-run mass. The spectral and transfer reductions are inherited from Agent 89; this note supplies the new D=12 arithmetic exclusion only.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with four alternating run pairs and total one count D=b+d+f+h=12. Its standard minimum-rule eccentricity spectrum determines it among all connected threshold graphs. Together with the previous D<=11 results, this first-zero-one four-pair stratum is determined through D=12. The unrestricted standard-rule problem remains open.

## Inherited endpoint reduction

The endpoint inversion in [Agent 89's reduction](first-zero-one-endpoint-reduction-agent89.md) settles t<=4. A nontrivial mate for t>=5 has endpoints b',h' satisfying
\[
b'>b,\quad h>h'\ge b+2,\quad h\ge b'+2,
\quad b+h\le10,\quad b'+h'\le10.
\]
The endpoint equation is
\[
tK=2hh'(b'-b),\qquad
K=(b'-b)h(h'-1)-b(b'+1)(h-h')>0.
\]
The sixth-coefficient identity also gives
\[
T=N/Z,\quad Z=t(b+1)-h'(t-2-4b),\quad
N=2bh'25^2(t+2),
\]
where T must be a positive integer. Its positive-run decomposition is
\[
T=(t+2)12\cdot25+cq_t(12-b)+eq_t(f+h)+gq_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\]
with c,e,g positive and 1<=f<=11-b-h. These identities are inherited analytic results, not formalized by the finite certificates here.

## Exact endpoint classification

The exact bounded integer enumeration of the endpoint equation gives sixteen rows. Each row is listed as (b,h;b',h';t,K,Z,N,T):

| Endpoints | t | K | Z | N | T |
|---|---:|---:|---:|---:|---:|
| (1,5;3,3) | 5 | 12 | 13 | 26,250 | 26,250/13 |
| (1,6;2,3) | 12 | 3 | 6 | 52,500 | 8,750 |
| (1,6;3,3) | 6 | 12 | 12 | 30,000 | 2,500 |
| (1,7;2,3) | 21 | 2 | -3 | 86,250 | -28,750 |
| (1,7;3,3) | 7 | 12 | 11 | 33,750 | 33,750/11 |
| (1,8;2,3) | 48 | 1 | -30 | 187,500 | -6,250 |
| (1,8;3,3) | 8 | 12 | 10 | 37,500 | 3,750 |
| (1,9;2,4) | 6 | 12 | 12 | 40,000 | 10,000/3 |
| (1,9;3,3) | 9 | 12 | 9 | 41,250 | 13,750/3 |
| (1,9;5,3) | 6 | 36 | 12 | 30,000 | 2,500 |
| (2,6;3,4) | 24 | 2 | 16 | 260,000 | 16,250 |
| (2,6;4,4) | 6 | 16 | 34 | 80,000 | 80,000/34 |
| (2,8;3,5) | 10 | 8 | 30 | 150,000 | 5,000 |
| (2,8;4,4) | 16 | 8 | 24 | 180,000 | 7,500 |
| (2,8;5,4) | 8 | 24 | 32 | 100,000 | 3,125 |
| (3,7;5,5) | 7 | 20 | 63 | 168,750 | 168,750/63 |

Since T is a positive integer, exactly eight rows survive:
(1,6;2,3;t=12;T=8750), (1,6;3,3;t=6;T=2500),
(1,8;3,3;t=8;T=3750), (1,9;5,3;t=6;T=2500),
(2,6;3,4;t=24;T=16250), (2,8;3,5;t=10;T=5000),
(2,8;4,4;t=16;T=7500), and (2,8;5,4;t=8;T=3125).
The Lean checker proves both the sixteen-row endpoint list and this eight-row filter.

## Positive-run exclusions

For each survivor put R=T-(t+2)12*25. The remaining equation is
\[
R=q_t(12-b)c+q_t(f+h)e+q_t(h)g,
\qquad c,e,g\ge1,\quad 1\le f\le11-b-h.
\]
Six rows are immediate: the sum of the three smallest positive coefficients exceeds R. The lower bounds are 2206>100, 3000>750, 3118>100, 3010>1400, 3640>2100, and 2800>125, respectively for (1,6;3,3;6), (1,8;3,3;8), (1,9;5,3;6), (2,8;3,5;10), (2,8;4,4;16), and (2,8;5,4;8). For the (1,6;3,3;6) row the second coefficient is minimized at f=1; the other f values only increase it.

The remaining two rows give seven equations:
\[
\begin{aligned}
1484c+716e+564g&=4550,\\
1484c+884e+564g&=4550,\\
1484c+1068e+564g&=4550,\\
1484c+1268e+564g&=4550,\\
1736c+1040e+840g&=8450,\\
1736c+1256e+840g&=8450,\\
1736c+1488e+840g&=8450.
\end{aligned}
\]
Each has no solution even in nonnegative integers. The Lean file kernel-checks all seventeen linear exclusions (including every f in the six immediate rows), and the independent Python checker replays the endpoint arithmetic and all seventeen positive-variable searches. No floating-point calculation is used.

Thus no nontrivial cospectral mate exists at D=12. Together with the inherited t<=4 endpoint result, the theorem follows.

## Verification scope and next frontier

- The Python checker reproduces all 16 endpoint candidates, all Z,N,T values, the 8 positive-integral rows, and all 17 positive-run exclusions using exact integer and rational arithmetic.
- The Lean 4.36.0-rc2 file kernel-checks the endpoint and T classifications, exact coefficients, and all 17 linear Diophantine exclusions with --trust=0 --error=hasSorry -DwarningAsError=true. It formalizes arithmetic only, not the inherited graph-to-matrix reduction, endpoint inversion, or derivation of the positive-run identity.
- The inherited graph-order bound is 4D^3+2D^2+ceil(3D/2), giving 9,146 vertices at D=13. This is a finite bound, not an exhaustive graph search.
- D=13 is now excluded in [the successor note](first-zero-one-thirteen-ones-agent151.md). The first remaining scalar obstruction is at D=14: the positive-run equation admits (c,e,g)=(2,6,49) for one endpoint row, so the scalar reduction alone no longer closes the argument. This is not a graph-level counterexample. No unrestricted uniqueness theorem, original-source priority claim, or solution-count increment is made.
