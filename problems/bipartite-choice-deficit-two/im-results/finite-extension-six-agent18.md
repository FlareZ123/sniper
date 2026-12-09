# Exact threshold extension to all 6 <= s < 81

Agent18, 2026-12-02, #2177. This completes the exact threshold theorem for every integer s>=6 when combined with the [main proof for s>=81 and its exact covering comparisons](eventual-threshold-agent18.md). The structural gap comes from the [strengthened S certificate proof](strong-compact-gap-agent18.md) and [sharp analytic T proof](analytic-partial-center-agent18.md). The remaining finite extension is wholly rational and uses no optimization solver.

## 1. Necessary incidence bounds

Write t=1/s, U(s)=s^s-2(s-1)^s+(s-2)^s+s(s-2)^{s-2}, p=1-e^-1, c=e^-1-e^-2. By the structural step, an extremizer has s disjoint bases and two extras. Pad exterior A-only, D-only and common colors into at most three extra disjoint bases, adding fresh fillers; then W'<=W<=U(s)/s^s. With normalized row masses x,y,z (A-only, D-only, common) put a=x+z,b=y+z,d=x+y+z. The sums of a,b are one. The main proof gives W'>=1-2/e+e^{-2+Z} for total common mass Z, and for every single row
\[
W'\ge p^2+c(f(a)+f(b))+e^{-2}f(a)f(b),\qquad f(u)=1-(1-u)e^u\ge0.
\]
The latter is obtained by preserving that row and proportionally splitting all other rows diffusely. These necessary inequalities hold for exterior groups too. For integer masses they yield a finite set of allowed pairs (i,j)=(sa,sb).

All exponential values in the checker are rational enclosures: for 0<=x<=3 the sum through degree 24 is a lower bound and adding x^25/25!/(1-x/26) bounds the tail above. Round outward on denominator 10^14, and invert bounds for negative arguments. In particular use lower bounds on p,c,e^-2,f; discarding an incidence pair occurs only if the resulting proven lower bound is larger than U(s)/s^s. This is rigorous even at equality.

## 2. Exact unpadded weight (including exterior overlap)

Let (X_i,Y_i,Z_i) be integer row counts, i=1,...,s, and (X_0,Y_0,Z_0) the exterior counts. Both extra-list cardinalities are s. Define
\[
C_i=s-X_i-Y_i-Z_i,\quad
C=\prod_i C_i,\quad P_A=\prod_i(s-X_i-Z_i),\quad P_D=\prod_i(s-Y_i-Z_i),
\quad F=s^s-P_A-P_D+C.
\]
Then the unpadded weight is given exactly by
\[
s^s W=F+
\frac{\sum_iX_iY_i\prod_{j\ne i}C_j+
X_0(P_A-C)+Y_0(P_D-C)+Z_0(P_A+P_D-C)}s
+\frac{X_0Y_0C}{s^2}.
\]
To see this, every minimal transversal meets each disjoint base. If a base is doubled, its two colors must have the two extras as private lists, so they are exclusive A/D colors and every other selected color is ordinary; no exterior color is possible. Otherwise select one color per base. If it hits both extras the tuple itself is a minimal transversal (count F). If it misses one or both extras, the necessary exterior colors are: an A-only color when only A is missed; a D-only color when only D is missed; a common exterior color if at least one extra is missed; or one A-only and one D-only exterior color if both are missed. These cases are disjoint and exhaustive by minimality. The three denominators correspond to transversal sizes s,s+1,s+2.

For s=6,7,8, the exact finite checker exhausts all exterior groups and unordered multisets of s original rows. Use integer overlap g=sZ allowed by the diffuse bound, exterior counts within the remaining budgets, and each row's allowed pair. Enumerate sorted nonzero row triples recursively and fill unused rows by zeros. Every possible incidence pattern appears exactly once (also checked). Exact evaluation of the weight above excludes every pattern with W>U/s^s.

## 3. Stronger discrete splitting for 9 <= s <= 80

The exact allowed-pair test in Section 1 implies 2 max(i,j)<s for every allowed pair throughout this range. Thus each padded row has a,b<1/2 and strictly positive ordinary complement. Split off common units (0,0,t) one by one, which never increases W' by the arbitrary splitting identity of the main proof. For the remaining exclusive rows, split off mixed units (t,t,0) whenever both counts are positive and some count exceeds one; if only one count is positive, split off pure units. The row maximum never increases.

Here is the useful algebra. For a row split into two subrows with exclusive masses x_1,y_1 and x_2,y_2, let P,Q,C be the ordinary products of other rows, L=sum of their x_j y_j/(1-x_j-y_j), X=x_1y_2+x_2y_1, and T=x_1y_1(x_2+y_2)+x_2y_2(x_1+y_1). The change in W'/C is
\[
-(P/C-1-L)x_1x_2-(Q/C-1-L)y_1y_2+LX-T.
\]
A pure split of a pure row is nonincreasing because P/C,Q/C>=1+L. A mixed-unit split has x_1=y_1=t, so X=x_1x_2+y_1y_2. Since every other row has x_j,y_j<1/2,
\[
P/C-1-2L\ge\sum_j y_j(1-2x_j)/(1-x_j-y_j)\ge0,
\]
and likewise for Q. Thus mixed-unit splitting is also nonincreasing. Iterate until every count is binary and common units are pure rows.

If g is the number of common units and k the number of mixed rows, there are g pure common rows, k mixed exclusive rows, and s-g-k pure rows of each exclusive type. Its weight is
\[
1-2(1-t)^s+C_{g,k}\big(1+k t^2/(1-2t)\big),
\quad C_{g,k}=(1-t)^{2s-g-2k}(1-2t)^k.
\]
For fixed g it is nonincreasing in k by comparing successive values (the change in the product term is -C_{g,k}k t^4/((1-t)^2(1-2t))). The minimum is at k=s-g. At this minimum define C_g=(1-t)^g(1-2t)^{s-g}, L_g=(s-g)t^2/(1-2t). Increasing g by one changes the product term by
\[
C_g\left[\frac{1-t}{1-2t}(1+L_g-t^2/(1-2t))-(1+L_g)\right]
\ge C_g\frac{t(1-3t+t^2)}{(1-2t)^2}>0.
\]
Write W_* for the g=0, k=s value, C_0=(1-2t)^s. For g=1 the increase is
\[
C_0(t/(1-2t)+t^3/(1-2t)^2).
\]
This exceeds U(s)/s^s-W_*=2C_0t^2/(1-2t)^2 because 1-4t+t^2>0. Therefore any extremal pattern in 9,...,80 has g=0. This eliminates exterior common colors as well as internal overlap.

## 4. Exact defect bound after overlap elimination

With a_i,b_i exclusive padded masses and c_i=1-a_i-b_i, define P=prod(1-a_i), Q=prod(1-b_i). Expand PQ=prod(c_i+a_i b_i). The weight polynomial is exactly
\[
W'=(1-P)(1-Q)-E,\quad
E=\sum_{J:|J|\ge2}\prod_{i\in J}a_i b_i\prod_{i\notin J}c_i.
\]
Bound E by counting each term at least once with a pair of marked indices:
\[
E\le\sum_{i<j}a_i b_i a_j b_j\prod_{\ell\ne i,j}(1-a_\ell)(1-b_\ell)
\le \tfrac12 e^{-2+2m} A_2 B_2,
\]
where m=max_i(a_i+b_i), A_2=sum a_i^2, B_2=sum b_i^2. The last bound uses 1-u<=e^-u, total a+b=2, and Cauchy-Schwarz.

Let integer defects D_A=sum (a_i/t)(a_i/t-1), D_B similarly, D=D_A+D_B. Then A_2=t+D_A t^2, B_2=t+D_B t^2. Put P_0=(1-t)^s and c_0=P_0(1-P_0). The logarithmic power series, comparing one row of count k with k pure unit masses, gives P<=P_0 exp(-D_A t^2/2) and Q<=P_0 exp(-D_B t^2/2). On multiplying 1-P and 1-Q, using 1-e^-u+1-e^-v>=1-e^{-(u+v)} and 1-e^-u>=u-u^2/2, and bounding A_2 B_2 by (t+Dt^2/2)^2, obtain
\[
\frac{W'-(1-P_0)^2}{t^2}
\ge c_0(D/2-D^2t^2/8)-\frac12 e^{-2+2m}(1+Dt/2)^2.
\]
The one-row allowed pairs give integer A=max allowed individual count with i+j<=s, and m<=t max allowed i+j. Each count is <=A and each extra totals s, so 0<=D<=2s(A-1), and D is even. For each s from 9 to 80, test every even D in this interval using a rational upper bound on the exponential coefficient and the exact normalized U. The checker proves that only D<=4 for 9<=s<=15, and D<=2 for 16<=s<=80 can survive.

When D<=4, no count exceeds two and at most two repeated incidences exist. Enumerate exterior counts in {0,1,2} for each extra, repeated row types (2,0),(2,1),(2,2),(0,2),(1,2) subject to the defect cap, and then fill all remaining rows with binary counts. Given residual totals A,B and number of rows r, the mixed count runs through every integer max(0,A+B-r)<=k<=min(A,B). The other three row multiplicities are A-k,B-k,r-A-B+k. This enumerates all necessary incidence patterns, including zeros. The exact unpadded weight formula of Section 2 then excludes all but the five types below.

## 5. Exact output and final covering comparison

Run:
```bash
python sims/finite-extension-six-agent18.py
```
The script requires only the standard library, and prints PASS for all 75 sizes, checking 62,922 distinct incidence patterns. Counts: 5008 at s=6, 16108 at s=7, 39302 at s=8; 107 each at s=9,...,15; 27 each at s=16,...,80. All structural inequalities are checked as well. At each size exactly seven oriented patterns survive W<=U/s^s, i.e. five up to exchange of A and D:
- all bases (1,1);
- one exterior A-only color, one (0,1) row;
- one exterior of each type, both missing the same base;
- one exterior of each type, missing distinct bases;
- no exterior, one (2,1) and one (0,1) row.
The other rows are (1,1) in each case.

The exact covering comparisons in Section 5 of the [main proof](eventual-threshold-agent18.md), valid for every s>=4, establish exact U for the first three patterns and strictly greater covering numbers for the last two. They are necessary here, because the weight bound alone leaves the two nonextremal possibilities. Thus the exact threshold is U(s) and precisely the first three nonisomorphic left types are extremal for every s=6,...,80. The earlier analytic large-s argument handles every s>=81, completing the stated theorem. This is a complete candidate with a finite exact rational component, not yet independently reviewed or credited as a verified original result. The indexed source abstract reports exceptional t_2(4),t_2(5); exact primary wording and priority remain pending.
