# First-zero-one four-pair rigidity at thirteen one-vertices

**Status:** author-level partial theorem, 15 December 2026. This extends the D=12 exact exclusion by one further value of total one-run mass. The spectral and transfer reductions are inherited from Agent 89; this note supplies the new exact D=13 arithmetic exclusion only.

## Theorem

Let a connected threshold graph have complement-core word
\[
0^1 1^b0^c1^d0^e1^f0^g1^h,
\qquad b,c,d,e,f,g,h\ge1,
\]
with four alternating run pairs and total one count D=b+d+f+h=13. Its standard minimum-rule eccentricity spectrum determines it among all connected threshold graphs. Together with the previous results, the first-zero-one four-pair stratum is determined through D=13. The unrestricted standard-rule problem remains open.

## Inherited endpoint reduction

Agent 89's endpoint inversion settles t<=4. A nontrivial mate for t>=5 has endpoints b',h' satisfying
\[
b'>b,\quad h>h'\ge b+2,\quad h\ge b'+2,
\quad b+h\le11,\quad b'+h'\le11.
\]
The endpoint equation is
\[
tK=2hh'(b'-b),\quad
K=(b'-b)h(h'-1)-b(b'+1)(h-h')>0.
\]
The sixth-coefficient identity also gives
\[
T=N/Z,\quad Z=t(b+1)-h'(t-2-4b),\quad
N=2bh'27^2(t+2),
\]
where T must be a positive integer. The inherited positive-run identity is
\[
T=(t+2)13\cdot27+cq_t(13-b)+eq_t(f+h)+gq_t(h),
\quad q_t(z)=8z^2+t(4z-1),
\]
with c,e,g positive and 1<=f<=12-b-h. These identities and their graph-theoretic hypotheses are not re-proved by the finite certificates here.

## Exact endpoint classification

The endpoint equation has exactly nineteen candidates. Each row is listed as (b,h;b',h';t,K,Z,N,T):

| Endpoints | t | K | Z | N | T |
|---|---:|---:|---:|---:|---:|
| (1,5;3,3) | 5 | 12 | 13 | 30,618 | 30,618/13 |
| (1,6;2,3) | 12 | 3 | 6 | 61,236 | 10,206 |
| (1,6;3,3) | 6 | 12 | 12 | 34,992 | 2,916 |
| (1,7;2,3) | 21 | 2 | -3 | 100,602 | -33,534 |
| (1,7;3,3) | 7 | 12 | 11 | 39,366 | 39,366/11 |
| (1,8;2,3) | 48 | 1 | -30 | 218,700 | -7,290 |
| (1,8;3,3) | 8 | 12 | 10 | 43,740 | 4,374 |
| (1,9;2,4) | 6 | 12 | 12 | 46,656 | 3,888 |
| (1,9;3,3) | 9 | 12 | 9 | 48,114 | 5,346 |
| (1,9;5,3) | 6 | 36 | 12 | 34,992 | 2,916 |
| (1,10;3,3) | 10 | 12 | 8 | 52,488 | 6,561 |
| (2,6;3,4) | 24 | 2 | 16 | 303,264 | 18,954 |
| (2,6;4,4) | 6 | 16 | 34 | 93,312 | 46,656/17 |
| (2,8;3,5) | 10 | 8 | 30 | 174,960 | 5,832 |
| (2,8;4,4) | 16 | 8 | 24 | 209,952 | 8,748 |
| (2,8;5,4) | 8 | 24 | 32 | 116,640 | 3,645 |
| (2,9;4,4) | 36 | 4 | 4 | 443,232 | 110,808 |
| (3,7;5,5) | 7 | 20 | 63 | 196,830 | 21,870/7 |
| (3,8;5,5) | 16 | 10 | 54 | 393,660 | 7,290 |

Positivity and integrality of T leave thirteen rows:
(1,6;2,3;12;10206), (1,6;3,3;6;2916),
(1,8;3,3;8;4374), (1,9;2,4;6;3888),
(1,9;3,3;9;5346), (1,9;5,3;6;2916),
(1,10;3,3;10;6561), (2,6;3,4;24;18954),
(2,8;3,5;10;5832), (2,8;4,4;16;8748),
(2,8;5,4;8;3645), (2,9;4,4;36;110808),
and (3,8;5,5;16;7290). The Lean checker proves both exact lists.

## Positive-run exclusions

For each survivor, put R=T-(t+2)13*27. The remaining equation is
\[
R=q_t(13-b)c+q_t(f+h)e+q_t(h)g,
\quad c,e,g\ge1,\quad 1\le f\le12-b-h.
\]
Since q_t(z+1)-q_t(z)=16z+8+4t>0, the minimum coefficient sum is
q_t(13-b)+q_t(h+1)+q_t(h).

Ten rows are excluded by this lower bound:

| Endpoints and t | R | Minimum sum |
|---|---:|---:|
| (1,6;3,3;6) | 108 | 2,414 |
| (1,8;3,3;8) | 864 | 3,216 |
| (1,9;2,4;6) | 1,080 | 3,326 |
| (1,9;3,3;9) | 1,485 | 3,689 |
| (1,9;5,3;6) | 108 | 3,326 |
| (1,10;3,3;10) | 2,349 | 4,210 |
| (2,8;3,5;10) | 1,620 | 3,218 |
| (2,8;4,4;16) | 2,430 | 3,872 |
| (2,8;5,4;8) | 135 | 3,000 |
| (3,8;5,5;16) | 972 | 3,640 |

Three rows require exact linear Diophantine checks. For (1,6;2,3;t=12), R=5292 and the five coefficient triples are
(1716,716,564), (1716,884,564), (1716,1068,564),
(1716,1268,564), and (1716,1484,564).
For (2,6;3,4;t=24), R=9828 and the four triples are
(2000,1040,840), (2000,1256,840), (2000,1488,840), and
(2000,1736,840). For (2,9;4,4;t=36), f=1, R=97470 and the
triple is (2516,2204,1908). All ten equations have no solution even
in nonnegative integers. The Lean certificate checks these ten hard
equations, ten positive-variable lower-bound contradictions, all 32
coefficient triples, the endpoint list and the positive-integral filter.
The independent Python checker exhaustively checks all 32 equations.

Thus the positive-run identity has no solution in any of the thirteen
endpoint cases. This contradicts a nontrivial cospectral mate and proves
the theorem.

## Verification scope and next frontier

- Python uses exact integers and fractions, with no floating-point arithmetic.
  It reproduces 19 endpoint candidates, 13 positive-integral T rows, and all
  32 nonnegative-integer exclusions.
- Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true
  kernel-checks the endpoint and T classifications, ten hard equations,
  ten lower-bound contradictions, all 32 coefficient values, and the
  D=14 obstruction. It does not formalize the inherited graph-to-matrix
  reduction or endpoint inversion.
- The inherited graph-order bound is 4D^3+2D^2+ceil(3D/2), giving 9,146
  vertices at D=13 and 11,389 at D=14. These are finite bounds, not
  exhaustive graph searches.
- The scalar method stops at D=14. The endpoint (b,h;b',h';t)=(2,9;4,4;36)
  has T=127832 and residual R=112404. At f=1 the positive-run equation
  has the nonnegative solution (c,e,g)=(2,6,49), since
  2844*2+2204*6+1908*49=112404. This solves only a necessary scalar
  identity; it is not a graph counterexample or a cospectral mate.
  D=14 therefore needs the open moment-interval condition and/or further
  raw spectral coefficients.
