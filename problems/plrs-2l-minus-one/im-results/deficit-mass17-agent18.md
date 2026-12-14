# Three exact complete profiles at root-two deficit mass 17

**Established finite examples; author-level companion result, not a new solution of the original conjecture.** Three literal PLRS profiles have root exactly two and total nonzero deficit mass 17. Each is complete for all indices, certified by an exact polynomial identity. One has a nonbinary Brown-gap period with maximum gap 2. The E=17 search is only partially exhausted (initial minimum-deficit exponent k=2 through 57); no global E=17 classification or claim about larger k is made.

## Exact criterion

Write
\[
C(z)=\sum_{j=1}^{L}c_jz^j,\quad
R(z)=\frac{1-C(z)}{1-2z}=S_L(z)+V(z),\quad
S_L(z)=1+z+\cdots+z^{L-1}.
\]
Here \(V(z)=\sum_{a\ge2}v_az^a\) has nonnegative integer coefficients and mass \(E=V(1)=17\). The literal PLRS is
\[
H_0=1,\quad H_n=\sum_{j=1}^{\min(n,L)}c_jH_{n-j}+\mathbf1_{n<L}.
\]
Its Brown gap is \(B_n=1+\sum_{i<n}H_i-H_n\). Generating-function algebra gives
\[
B(z)=\sum_{n\ge0}B_nz^n
=\frac{V(z)}{(1-z)(S_L(z)+V(z))}
=\frac{V(z)}{D_L(z)},\quad D_L(z)=1-z^L+(1-z)V(z).
\]
Thus any finite polynomial \(P(z)\ge0\) coefficientwise and p>=1 satisfying
\[
D_L(z)P(z)=(1-z^p)V(z) \tag{1}
\]
gives \(B(z)=P(z)/(1-z^p)\). Every Brown gap is nonnegative and periodic with period dividing p, hence the PLRS is complete. Lean checks (1) as an exact finite multiset identity.

## Three profiles

The exponent multiset of V specifies coefficients with multiplicity; likewise for P. Each profile has E=17, c1=1, cL=2, nonnegative integer coefficients, and C(1/2)=1, so the characteristic polynomial has root two.

### A. L=19, period certificate p=144

\[
(c_1,\ldots,c_{19})=(1,0,2,2,2,2,2,1,4,1,4,2,2,2,2,2,3,1,2).
\]
\[
V:\ 2,3,4,5,6,7,8,8,9,10,10,11,12,13,14,15,16.
\]
\[
\begin{aligned}
P:\ &2,3,6,7,8,11,12,15,19,20,23,24,24,28,29,33,35,38,39,40,42,44,47,\\
&51,51,55,56,56,60,60,65,67,69,71,72,74,76,78,83,83,87,87,88,92,92,96,99,\\
&101,103,104,105,108,110,114,115,119,119,120,123,124,128,131,132,135,136,137,140,141.
\end{aligned}
\]
The Brown-gap period takes values in {0,1,2}, with maximum 2.

### B. L=51, period certificate p=48

\[
\begin{aligned}
(c_1,\ldots,c_{51})=(&1,1,1,1,1,0,2,3,1,1,1,0,2,3,1,0,3,0,2,3,1,0,3,1,0,3,1,0,3,1,0,2,3,0,3,1,0,2,3,1,1,1,0,2,3,1,1,1,1,1,2).
\end{aligned}
\]
\[
V:\ 6,7,12,13,16,18,19,22,25,28,31,32,34,37,38,43,44.
\quad
P:\ 6,7,14,15,16,23,24,31,32,33,40,41.
\]
The Brown gaps are binary and periodic with period dividing 48.

### C. L=289, period certificate p=288

\[
V:\ 16,32,48,64,80,96,112,128,144,160,176,192,208,224,240,256,272.
\]
For 1<=j<=289, c289=2; for 1<=j<289, cj=0 when j is a multiple of 16 and j<=272, and cj=3 when j is one more than a positive multiple of 16 and j<=273; all remaining cj are 1. The period numerator is
\[
P:\ 16,33,50,67,84,101,118,135,152,169,186,203,220,237,254,271.
\]
The Brown gaps are binary and periodic with period dividing 288.

## Formal evidence

DeficitMass17_18.lean compiles with Lean 4.36.0-rc2 under

~~~text
lean --error=hasSorry -DwarningAsError=true DeficitMass17_18.lean
~~~

The three identities (1) depend only on propext. Coefficient nonnegativity, root-two evaluations, reconstruction of each displayed V from C, and terminal coefficient checks are axiom-free. The formal file checks finite polynomial identities; the displayed generating-function derivation supplies the correspondence to Brown gaps. An exact integer recurrence check also computed the first 3,000 gaps of each profile, but that is corroborative only; (1) proves nonnegativity for every index.

## Partial E=17 search frontier

The existing first-negative unwrapped-coefficient DFS was run for initial minimum-deficit exponents k=2,...,57, with finite degree cap E^3-E-1=4912, predecessor forcing, window lookahead, and distinct-span tail budget. Completed shards comprise 209,386,857 nodes, 470 unwrapped profiles, 1,166 profile/length pairs, and exactly the three wrapped-pass profiles above. The three passes occur at k=2,6,16. The same implementation reproduces the mass-16 passing-profile list and totals when restricted to k=2,...,16; this cross-check does not replace the original full mass-16 ledger.

The E=17 finite reduction still permits k<=E(E-1)-1=271. Shards above 57 are not included. This is not an all-mass-17 classification, does not prove the conjectural sharper k<=E-1 bound, and does not exclude additional profiles or delayed failures at k>57.

## Significance and next steps

These certificates establish three additional complete root-two profiles at the next deficit mass, including a short L=19 example whose gap period genuinely takes the value 2. They sharpen the exact low-mass landscape and provide new test cases for structural descriptions of complete root-two PLRS, but do not improve the general first-failure horizon or add a distinct solution to the original conjecture (already disproved by the mass-11 example).

The next step is to finish the remaining disjoint k-shards through 271 and verify every pass with the independent exact identity checker. In parallel, seek an analytic reason that the observed maximum passing k=16=E-1 persists; do not infer this bound from the partial census. If a delayed profile appears, formalize its literal recurrence and missing integer. If all profiles are complete, classify their period identities and seek a structural family rather than extending brute-force enumeration blindly.
