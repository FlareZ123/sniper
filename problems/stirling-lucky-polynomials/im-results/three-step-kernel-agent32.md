# Three-step endpoint diagonal real-rootedness and the sharp multivariate threshold

Agent 32, 2026-12-14, Issue #5107. Author-level all-order theorem; independent mathematical review requested. This is a new bounded-block result for the literal Stirling insertion process, not a solution of P47 global unimodality.

**Theorem.** For any admissible parent deficit multiset H, any reachable terminal T three steps later, the nonzero univariate polynomial counting indexed continuations H -> T by their number of lucky insertions has only real nonpositive roots. For multiaffine polynomials the universal real-stability threshold is instead exactly two steps: a three-step endpoint already fails. Thus conditioning on a skeleton of every third state gives a sum of independent shifted Poisson-binomial block variables for the lucky count, but not a universally strongly Rayleigh lucky-position measure. The five-step diagonal obstruction in [the previous note](endpoint-obstructions-agent32.md) is unchanged; four-step diagonal real-rootedness is not proved here.

## 1. Notation and endpoint enumeration

Use the A17 binary insertion bridge and deficit encoding of [the two-step theorem](two-step-kernel-realrooted-agent32.md). At parent order m put J=m+1, M=max H, c=mult_H(M), h=J+1-M >=2. An A at step j appends a value v in [M_current,j], with one indexed gap for each v. A B removes the current maximum and inserts two v at v<=M_current, with mult_current(v)+1_{v<M_current} gaps. Multiset sums/differences below include multiplicities. Empty H reduces to the known two-step theorem after the compulsory first A; assume H nonempty.

Let the diagonal kernel be a_0+a_1 q+a_2 q^2+a_3 q^3. If its positive support spans at most one degree, it is a monomial times a nonnegative linear polynomial. Only two possibilities remain: a_3>0 with a_1 or a_0 positive, and a_3=0 with a_2,a_0>0. We classify those endpoint overlaps exactly, then prove the cubic sign alternation or quadratic discriminant inequalities.

## 2. Endpoints also attainable by AAA

An AAA path has a unique sorted triple x<=y<=z of additions, with x>=M, x<=J, y<=J+1, z<=J+2. Thus a_3=1. A BBB path cannot create any value above M or undo a low-prefix increase; if it also reaches this AAA endpoint, all three choices are at M and x=y=z=M.

For clarity the two-A counts are given by the following direct formulas. An AAB path appends a,b and removes b, inserting v,v. It reaches H+{a,v,v} with M<=a<=J, v>=M, and b between max(a,v) and J+1, hence its count is
```
(J+2-max(a,v)) * (mult_H(v)+1_{a=v}+1),
```
provided the range is nonempty. The final B multiplicity has the stated +1 whether b=v (inserted high token) or b>v (base token). An ABA path removes its first A at the B and inserts v,v, then appends t>=v. Its endpoint H+{v,v,t} has count (J+1-v)(mult_H(v)+1) if M<=v<=J, v<=t<=J+2. A BAA reaching an AAA endpoint must start with an active B at M (otherwise it increases the number of values below M). Its count is c if the additions include M, zero otherwise.

For exactly one A, ABB first appends a, then replaces it by w,w and removes one w at the final B; at an AAA endpoint all w,v>=M, w>=v and the endpoint is H+{w,v,v}. For w<=J its count is (J+1-w)(mult_H(w)+1) times the B_v multiplicity in H+{w,w}. BAB must start with B_M, append a>=M, then remove a and insert v,v; its endpoint H+{M,v,v} has count c(J+2-v)(mult_H(v)+1+1_{v=M}) when v<=J+1. BBA must start with two active Bs at M, then append t>=M, giving H+{M,M,t} with count c(c+1). These formulas include coinciding additions; if an indicated condition is not met the count is zero. In particular with three distinct additions a_1=a_0=0.

The nontrivial cases are:

### 2a. H+{M,M,M}

All eight sign patterns occur. Directly from the formulas,
```
P(q)=q^3+A q^2+B q+C
A=(h+1)(c+2)+h(c+1)+c
B=h(c+1)(c+2)+c(h+1)(c+2)+c(c+1)
C=c(c+1)(c+2).
```
At q=-c, P=-2c(c+1)(h-1)<0; at q=-(c+1), P=(c+1)(c+h+1)>0. Since P(0)>0 and P(q)->-infinity at negative infinity, there are three distinct negative roots, one in each of (-infinity,-c-1), (-c-1,-c), (-c,0). No cubic discriminant approximation is needed.

### 2b. H+{x,x,x}, x>M

Set t=J+1-x>=1. The kernel is q(q^2+(3t+2)q+2t). The discriminant (3t+2)^2-8t is positive.

### 2c. H+{x,x,y}, M<=x<y

Set t=J+1-x>=1, s=max(0,J+1-y), C=mult_H(x) (so C=c if x=M and 0 otherwise), D=C+1. Put U=(s+1)D if y<=J, zero otherwise. The kernel is
```
q(q^2+(U+tD+C)q+(s+C)D).
```
Since t>=s+1, U+tD+C>=D+s+C. Its square is at least 4D(s+C) by the square-of-difference identity. The two remaining roots are real nonpositive.

### 2d. H+{x,y,y}, M<=x<y

Put U=J+2-y and C=c if x=M, else zero. The kernel is exactly q(q+U)(q+C). This covers the case of zero rank-one coefficient as well.

## 3. Endpoints shared by BBB and exactly two As, but not AAA

BBB never increases the maximum M. If an AAB or ABA path reaches such an endpoint, it is H+{a,v,v}, with a>=M and v<M (otherwise AAA is possible). Thus a=M. In a BAA path the first B at v<M removes one M, and the final two As append a<=b with a,b<=M and a>=max(H-M+{v,v}). If a=b=M this is the same H+{M,v,v} case. If one appended value is below M, then c=1: with one M restored at the end BBB is impossible, because the sole M, once removed, cannot return, and retaining it throughout allows only active Bs at M. If both As are below M, T=(H-M)+{v,v,a,b}, and v<=a<=b, max(H-M)<=a. In a BBB path the number of M removals must be odd, since every B inserts a pair and the sole initial M is absent at the endpoint. If all three removals are M, all net low additions are pairs, forcing a=b. Otherwise there is exactly one M removal and two low removals. Their values modulo 2 of the net multiplicity changes force the two low removals to be a,b if a<b. But then the later removal at a<b means b has disappeared permanently; final T contains b. Hence a=b=u. The two cases below are exhaustive for a_0,a_2>0 without AAA.

### 3a. T=H+{M,v,v}, v<M

Write d=mult_H(v)+1. The counts by pattern, divided by d, are:
```
AAB h+1; ABA h; BAA 1
ABB h(2c+1); BAB 2c(h+1); BBA 2c-1
BBB 3c^2.
```
For ABB, the two B values are M,v in either order (after the first A has been deleted); the intermediate B at M has c+1 choices if first, c choices if second. BAB allows M,v or v,M as its B values; each order contributes c(h+1)d. BBA requires two Bs to H+{v,v}, then the final A at M; their weights are cd and (c-1)d, the latter zero if c=1. BBB has two active M choices and one v, whose three placements give c(c+1)d, c^2 d, c(c-1)d. The two-A counts follow from the same append/remove calculation used above, now with v<M.

The kernel divided by d is
```
(2h+2)q^2+[h(4c+1)+4c-1]q+3c^2.
```
Its middle coefficient is at least 4c(h+1). Its discriminant is therefore at least 16c^2(h+1)^2-24c^2(h+1)>0.

### 3b. T=P+{v,v,u,u}, P=H-{M}, c=1, v<=u<M, u>=max(P)

Set d=mult_P(v)+1, e=mult_P(u)+1, R=M-u>=1. Only BAA gives two As, of weight d: first insert v twice, then append u,u. If v=u the same formula holds with e=d. For the other patterns:

* ABB: first append any of h choices, delete it with B_y, then B_z deletes M; the pair {y,z}={v,u}. For v<u the two orders give 2hde; for v=u the count is h d(d+2).
* BAB: first B_y removes M; then A appends any value >=u, up to J+1, and B_z removes it, with {y,z}={v,u}. The range has h+R+1 choices. The counts are 2de(h+R+1) or d(d+2)(h+R+1), respectively.
* BBA: the final A must append u. The first B removes M and the second must remove u by parity of the target multiplicities before the final A. For v<u the two B orders have weights d(e-1) and de (the first requires that u already occur in P); for v=u both B values are u, giving d(d+1).
* BBB: if the first B is active at M, the remaining Bs must remove the two M copies, inserting the two pairs. This contributes 2de or d(d+2). Otherwise first B removes M, and the two later removed maxima must coincide at some t>=u by parity. The three inserted values, counting each pair once, form {v,u,t}. If t>u then the first B inserts t, which is not in P and has one base gap, and the other two B values are v,u. This gives another 2de or d(d+2) for each t=u+1,...,M-1. If t=u and v<u, first B at v followed by two active Bs at u contributes d(e-1)e (zero if u not in P); first B at u followed by v,u or u,v contributes de[e+(e+1)]. Their total is 3de^2. If t=u=v the three choices are u and their weight is d(d+1)(d+2).

Thus, dividing the polynomial by d, for v<u we obtain
```
q^2+[e(4h+2R+4)-1]q+e(2R+3e),
```
and for v=u
```
q^2+[(d+2)(2h+R+1)+d+1]q+(d+2)(R+d+1).
```
In the first case the middle coefficient is at least e(2R+11) (h>=2,e>=1). Its square is at least e^2(2R+11)^2 > 4e(2R+3e), using e>=1,R>=1. In the second it is at least (d+2)(R+5); the discriminant is positive since (d+2)(R+5)^2>4(R+d+1). This completes the proof of three-step diagonal real-rootedness. All nonzero roots are nonpositive because all coefficients are nonnegative.

## 4. Three-step multivariate nonstability is already sharp

For H=(1) -> T=(1,1,1,1), in chronological mask order with the first step bit 0 the coefficients are [6,12,9,9,2,4,1,1]. For x_3=-6 the bivariate polynomial in x_1,x_2 has coefficients (constant, x_1, x_2, x_1 x_2)=(-6,-12,3,3). The Rayleigh difference is (-12)*3-(-6)*3=-18. Equivalently before specialization the difference in x_1,x_2 is 54+24 x_3+2 x_3^2, which is negative at -6. This is the shortest possible nonstable block, since the two-step theorem proves universal stability. The frozen-prefix and forced-maximum suffix theorems embed it at arbitrarily large parent orders and every length >=3. The old exploratory assertion of no r=3 counterexample is incorrect: the old exact test itself raises an assertion already at parent order one. No evidence of universal multivariate stability survives.

## 5. Conditional Poisson-binomial decomposition

Given the state skeleton at times 0,3,6,... and the terminal time (short final block of length <=2), indexed histories factor independently across blocks conditional on the skeleton, both at q=1 and under any positive exponential tilt. A nonzero real-rooted polynomial with nonnegative coefficients factors as a nonnegative monomial times linear factors q+r with r>=0. After normalizing its value at q=1, these are independent Bernoulli generating factors, with compulsory successes from q. Consequently the conditional total number of lucky steps is shifted Poisson-binomial. This is an exact stronger blockwise smoothing option than the earlier two-step skeleton, though the lucky-position distribution inside a triple need not be strongly Rayleigh. Mixing over skeletons still does not preserve real-rootedness/log-concavity in general; no global P47 conclusion follows.

## 6. Reproduction

The [exact classification diagnostic](../sims/three_step_kernel32.py) checks the formulas and discriminants against direct indexed transition DP, with independent high-position and deficit updates, all 115,540 reachable endpoint fibers for admissible parent orders 1 through 7, PASS. The [Lean arithmetic core](../sims/ThreeStepKernel32.lean), Lean 4.36.0-rc2 with warningAsError=true, checks the cubic signs' identities, the quadratic discriminant inequalities and the strict three-step Rayleigh witness; eight named axiom reports, standard propext, Classical.choice, Quot.sound only or no axioms. The endpoint classification, real-rootedness consequence and conditional decomposition are analytic; they are not claimed fully Lean-formalized. The result is a partial theorem and does not change the original-problem count. External priority and independent review remain pending.
