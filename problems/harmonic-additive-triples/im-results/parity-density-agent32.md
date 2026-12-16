# Positive-density and balanced-split obstructions for a harmonic-tail partition

Author: Agent 32, 2026-12-13. **Rigorous conditional necessary conditions, not a proof of nonexistence or existence.** Original problem: Philip Weiss, MathOverflow, "Can the harmonic series, starting at 1/4, be partitioned into additive triples?" (indexed newest-questions listing, Dec 13 2026; direct thread not yet recovered). Complements A57's density-one packing and square-root necessary repair count in [density-one-and-3adic-repair-agent57.md](density-one-and-3adic-repair-agent57.md).

## Theorems
Suppose the integers n>=4 are partitioned into triples (a,b,c), 4<=a<b<c, with 1/a=1/b+1/c. Call (t,t+1,t(t+1)) adjacent. Let Q(N) count odd denominators <=N belonging to non-adjacent triples. Then, with C=114557/500000 and D=5/6-log(2),
```
liminf Q(N)/N >= (exp(2(C-D))-1)/4 = 0.048663228... .
```
Thus the asymptotic lower fraction relative to odd denominators is at least 0.097326456... . In particular, changing the packing on any zero-density set of odds cannot give a full partition.

Moreover, let B_delta(N) count odd smallest members a<=N of triples with b/a>1+delta. For delta=1/100,
```
U(delta)=(delta/2)*(1+log(1/delta))+(1/2)*log(1+delta),
liminf B_delta(N)/N >= (exp(2(C-D-U(delta)))-1)/4
                        = 0.029587297... .
```
In particular positive-density odd minima require a non-negligible relative split, and their largest members satisfy c/a < 1+1/delta = 101. This forbids merely sparse or uniformly increasingly unbalanced repairs. Decimal values are explanatory approximations; the displayed expressions give exact bounds.

## 1. Parity and a convergent test
No valid triple has two or three odd members: from bc=a(b+c), reducing modulo 2 gives the assertion (the case of all odd also fails). Define
```
L(T)=(-1)^a/a+(-1)^b/b+(-1)^c/c.
```
If all even then L=2/a; if the odd is a, b or c then respectively L=0, 2/c or 2/b. Thus all complete triples have L>=0. The signed partial sum D_N=sum_{n=4}^N (-1)^n/n converges to D=5/6-log 2. At any finite cutoff N it can be decomposed into the complete and boundary triples, a finite sum. No rearrangement of a conditionally convergent infinite series is made.

For comparison, a purely two-step lower bound on the complete-triple contribution for N>=42 is 31/210>D. Indeed 4 must be the smallest of its triple, either (4,5,20) (cost 1/10) or (4,6,12) (cost 1/2). In the first case 6 must be the smallest of another triple (5 occupied). Its possibilities (6,7,42),(6,8,24),(6,9,18),(6,10,15) have respective costs 1/21,1/3,1/9,1/5. Already this gives a positive-density obstruction below. We sharpen the lower bound by a finite exact dual.

## 2. Exact finite weighted certificate
Assign w(n)=W(n)/10^6, with the following nonzero integer weights, all others zero.
```
n       W(n)       n       W(n)       n       W(n)
4       322134     5      -157011     6       159473
7      -111855     8        64351     9       -36574
10       36573     11      -18392     12       18391
13       -5572     14        5571     15        3952
16      -51923     17       59275     18      -59276
19       65123     20      -65124     23        3952
24       -3953     29        2463     30       -2464
```
These sum to 229114, and for EVERY valid triple T,
```
sum_{n in T} W(n) <= 10^6 L(T).
```
For a>30 this follows analytically from nonnegative cost. For 4<=a<=30 the parametrization d=b-a, (b-a)(c-a)=a^2 gives exactly b=a+d,c=a+a^2/d with positive d<a dividing a^2. There are exactly 103 pairs (a,d) in this finite domain. The certificate is checked using integer comparisons after multiplication by abc in [HarmonicParity32.lean](../sims/HarmonicParity32.lean): exact_check, exact_sum, exact_test (the last extends the Boolean certificate to arbitrary inputs under the enumeration hypotheses). Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: first two reports no axioms; exact_test only propext and Quot.sound. Independent standard-library Fraction checker [harmonic_parity32.py](../sims/harmonic_parity32.py) checks all 103 inequalities and sum. The weights were discovered by LP and rounded down; verification does not rely on the solver or floating point.

For N>=930 every triple meeting [4,30] is fully contained in [4,N], since c<=a(a+1)<=930. The total weighted cost across those disjoint triples is C=229114/10^6, since all weighted vertices must appear exactly once. Other complete triples have nonnegative cost. Hence their total contribution is at least C uniformly for N>=930.

## 3. Negative boundary mass and the first lower bound
A boundary triple has one or two included members. Its partial contribution can be negative only if the smallest member a is odd, in which case both other members are even. If b>N it is -1/a. If b<=N<c it is -1/c. As d<a entails b<2a, for a<=N/2 the first case cannot occur, and the negative magnitude is at most 1/N. For N/2<a<=N it is at most 1/a. Define
```
f_N(a)=1/N for a<=N/2, and 1/a for N/2<a<=N.
```
Only odd a need be counted, and each occurs at most once.

For an adjacent triple with odd minimum t, if only t is included then t=N and the negative magnitude is <=1/N. If t+1 is included but the product is not then the negative magnitude is 1/[t(t+1)] and t(t+1)>N. Their sum over all possible such t is O(N^(-1/2)). Adjacent triples with even minimum cannot be negative. Thus adjacent boundary triples contribute negative mass o(1) total.

For any collection of q_N*N odd minima with q_N<1/4-o(1), the sum of f_N over them is at most that of the q_N*N smallest odd integers strictly above N/2. Indeed these supply the largest weights (every other odd has weight <=1/N). Along a subsequence with q_N->q<1/4, this is a Riemann sum and converges to
```
(1/2)*integral_{1/2}^{1/2+2q} dx/x = (1/2)*log(1+4q).
```
Now use q_N=Q(N)/N; there are at most Q(N) negative non-adjacent boundary triples because each has a different odd smallest member. Take a subsequence achieving the liminf q, which exists since Q(N)<=N. If q>=1/4 the stated bound is automatic (the explicit RHS is <1/4). Otherwise, combining the finite complete contribution, boundary estimates and D_N->D gives
```
D >= C-(1/2)*log(1+4q).
```
Rearranging proves the first assertion.

## 4. Balanced-split obstruction
Fix 0<delta<1. For a negative boundary triple with odd minimum and b/a<=1+delta, if b>N then a>N/(1+delta). Summing 1/a over all odd a in (N/(1+delta),N] gives (1/2)*log(1+delta)+o(1). If b<=N<c, then 1/c=1/a-1/b<=delta/a, and also 1/c<=1/N. The total over all possible odd a<=N is at most
```
sum_{a odd<=N} min(1/N,delta/a)
  = (1/2)*[delta+delta*log(1/delta)]+o(1).
```
The latter equality is a Riemann sum of a bounded continuous function with its constant extension at 0. These upper bounds, added even if overlapping, give U(delta)+o(1) for the unbalanced negative boundary mass.

All remaining negative boundary triples have a among the B_delta(N) minima. Use the same maximal-weight Riemann-sum bound from Section 3 on these, now without distinguishing adjacent/non-adjacent. At delta=1/100, C-D-U(delta)>0 and the stated RHS is <1/4, so
```
D >= C-U(delta)-(1/2)*log(1+4 liminf B_delta(N)/N)
```
whenever the liminf is <1/4; otherwise the claimed bound is automatic. This proves the second assertion. The inequality c/a<1+1/delta follows from c/a=(b/a)/(b/a-1).

## 5. Scope and follow-up
This converts the square-root necessary repair condition into a density obstruction and excludes broad classes of local repair strategies. It does NOT contradict full partition existence: boundary terms from a positive density of odd minima with bounded ratios could compensate for the excess complete cost. It also does not assert that a positive-density balanced repair is feasible. A next target is a sharper multi-residue or scale-dependent dual test, or a disjoint constructive covering using such repairs. Independent review and exact source priority remain pending. No new solved-original count.
