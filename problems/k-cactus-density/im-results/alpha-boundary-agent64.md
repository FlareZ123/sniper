# Exact upper transition: signed clique versus the three-neighbor two-star

A64, 2026-12-10. Conditional author-level theorem on the finite dense-deletion companion. This resolves the C/M → alpha window, including all triangular remainders and monotonicity at fixed **total** missing-edge budget. It is not a new original-problem count. Independent review of the analytic inputs and this proof, and an effective global cutoff, remain pending.

## 1. Statement

For n vertices and r missing edges H, minimize the maximum all-length simple-cycle count through a surviving edge in G=K_n-H. Put N=n-2, M=n-3, C=r-N, K=M-C, c=C/M; B_j=sum_{l=1}^j (j)_l, Q_j=1+B_{M-j}. Let alpha be the positive root of 1-alpha=exp(-2 alpha), lying strictly between 3/4 and 4/5. Write t=h+1 with binom(t,2)<=C<binom(t+1,2), m=C-binom(t,2), 0<=m<=h.

On any fixed compact interval I in (3/4,5/6) containing alpha in its interior, for all sufficiently large n, all minimizers are among exactly two branches:

* The signed-clique branch of [the closed signed-clique theorem](signed-clique-phase-agent64.md): m=0, ordinary pendant or subdivision extensions of the residual deleted K_t; m=1, unique signed outside-centered missing wedge on K_t with the positive pair connecting its center to a detached outside; m=h, signed K_(t+1) with a detached positive outside pair; 2<=m<h, signed K_t plus w=m+1 distinct pendants or w-matching according as n-1<=(2h-1)w+3 or n-1>=(2h-1)w+4, with completely detached positive outside pair in either case. A positive pair denotes the two surviving neighbors of the added degree-two vertex. Let its exact cap be V(C,M).
* The two-star branch: ordinary K_(n-2) plus vertices x,v. Vertex v is nonadjacent to x and to C+2 ordinary vertices, while x is adjacent to exactly three ordinary neighbors of v. Its exact cap is
  ```
  L_2=(K-2)Q_1+6[(K-4)(Q_2-Q_3)+Q_2].
  ```
  This is the a=2 case of the A46 two-star theorem.

The smaller cap is optimal; in exact equality both branches are optimal. All listed types within a minimizing branch, and only those, attain it.

For fixed C, and also for fixed r (so C+M=r-1), the ratio L_2/V is strictly increasing with integer M whenever consecutive parameters are in I, for all sufficiently large M. In particular there is one switch in the window, from two-star to signed clique as M increases, with at most one tied integer. No assertion of nonexistence of this possible tie is made.

Define u0=1-alpha, s0=2alpha-1, and
```
F(c,h,m) = 0                     if m=0,
           1                     if m=1,
           min(2,1+4c*m/h)       if 2<=m<h,
           -(2c-1)               if m=h.
S(c)=6-2/(1-c).
```
(The cases m=1,h coincide only for small h, not in this eventual statement.) At fixed C the real crossing location, expressed in n=M+3, is
```
T(C)=C/alpha-u0*h/alpha+3
     +u0/(alpha*s0)[2alpha-2alpha^2/3+F(alpha,h,m)-S(alpha)].
```
For |n-T(C)| bounded, the sign of the log ratio is the sign of n-T(C)+O(1/h). Exact integer counts determine arbitrarily close cases. At fixed total r, put M0=(r-1)/(1+alpha), d=1+alpha, and use the CURRENT h,m. For integers with M-M0+u0*h/d bounded, the sign of the log ratio is the sign of
```
M - [M0-u0*h/d+u0/(d*s0)*(2alpha-2alpha^2/3+F(alpha,h,m)-S(alpha))] + O(1/h).
```
The bracket is a local real-valued comparison center evaluated at the current h,m, not a guarantee of an integer or real root across a jump. The switch integers satisfy M=M0-u0*h/d+O(1); the first winning integer is obtained by the exact monotone comparison. The strict monotonicity proof below covers the triangular jumps.

## 2. Pinned inputs and two-branch completeness

The frozen inputs are A46 [star-phase](star-phase-agent46.md) blob 2b7e5da2acb803a3b2baaab07ddee6ce580be612, [two-star phase](double-star-phase-agent46.md) dc3c154e769a0d38061f35a5207c3e1ba8800183, [wide below-barrier](wide-below-barrier-agent46.md) eaa94c63fffe2bd8e911adab92750e15ec12111b, [integer transition](below-barrier-integer-transition-agent46.md) f18f30cc41769420e59b15dcc3ab9352397ea2a9, and A64 [signed template theorem](clique-gap-agent64.md) bd1685c5bcd146fd463bfdf176382b190df14ce1 and [closed signed-clique theorem](signed-clique-phase-agent64.md) f687294610640e374819113f48163aafffb59a2c. A18 first/second-order sieves, pins 4080fb1b31c691c1e9d85b266fc179fd0281c538 and b1246323c21869a719666362d7265f817a588694, enter through these proofs. The previously proved open phases dispose of sequences with c tending to a limit different from alpha; only c->alpha needs a new joint argument.

Work along such a minimizing sequence. Both feasible comparison constructions have cap O(B_M)=o(B_N). A46's positive macroscopic anchored-product bound (star-phase Sec. 3, extended to total density 1+c as in two-star Sec. 2) forces the largest missing degree to be N-a with a=o(N). Remove its vertex x; the residual F has L=C+a deletions and L/M->alpha. By comparing to either explicit candidate, cap(F)/B_M has limsup at most u0=exp(-2alpha). In the residual macroscopic optimization at rho=alpha, every largest missing-degree fraction strictly between 0 and alpha has strict excess over exp(-2alpha): all G_k(alpha)>0 for k>=2, G_1(alpha)=0, and the interpolation is strictly concave. A positive fraction must therefore equal alpha; the sum of all fixed largest-degree fractions is <=alpha. After passing to subsequences there are just two cases:

(i) Delta(F)=o(M). A64 template Sec. 3's uniform all-endpoint path limit is exp(-2alpha), and implies a<=1 (the isolated case is excluded there by strict deletion improvement; this argument only needs Delta=o(M)). For pendant or subdivision the ordinary residual is the corresponding C-deletion problem; after the possible restoration of one edge it still has Delta=o(M). Its cap is at most that of the explicit ordinary pendant comparison. A46 star-phase Sec. 4's mesoscopic proof uses exactly these hypotheses and c tending to a fixed number in (1/2,1), and gives the usual ordinary families; it does not need the strict macro inequality once Delta=o(M) is known. For the parallel extension, the A64 signed centered estimate, integer shape exclusions, strict feature conversion, wedge and rollover comparisons, and signed integer comparison (template Secs. 4-6 and closed theorem Secs. 3-7) apply unchanged. Specifically their degree-moment inequality uses only a fixed positive lower bound for 2c-1 and for 1-c, the bounds by explicit ordinary P_m,D_m, and the forest estimates at A comparable to h^2. The upper endpoint alpha was needed solely to obtain Delta=o(M), not in those conditional mesoscopic steps. Thus every minimizer in this case belongs to the asserted signed-clique branch.

(ii) Delta(F)/M->alpha. Write its maximum degree as L-b, b=o(M), with center v. The two-star proof Secs. 2-4 after the macro step applies at c=alpha. All-endpoint base path limits are u0 if one endpoint is v, u0^2 otherwise. The cycles through a surviving x-y partition into a such path families, so a is bounded. The near-star union bound at a safe center anchor, and insertion counts for pairs of x-neighbors, give the lower bound (with all terms normalized by B_M)
```
u + [-a+a(a+1)u+(2c-1-o(1))b]/M + o(1/M),   u=1-c,
```
when x is not joined to v and a>=1. The proof also gives the bounds u+[(2c-1-o(1))b]/M+o(1/M) when a=1 and x is joined to v, and excludes a>=2 with this adjacency by the x-v anchor. For a=-1,0 the base bound gives at least u+[(2c-1-o(1))b]/M+o(1/M). Compare with the feasible a=2 all-allowed construction. Its coefficient -2+6u is strictly negative. The polynomial a(a+1)u-a has unique integer minimum at a=2 for 1/6<u<1/4: its adjacent difference is 2(a+1)u-1, or its difference from a=2 is (a-2)((a+3)u-1). This shows a=2 and b=0 eventually, since b>=0 integral, 2c-1 is bounded below, and all errors have the stated relative form. The exact safe-anchor count is strictly decreasing with the number of the three x-neighbors that are v-neighbors (two-star Sec. 4); all can be allowed, uniquely up to isomorphism. The safe anchor is maximal, since the non-safe center anchors lose a u/M+O(M^-2) and the outside/hub anchors have smaller leading normalized limits. The exact cap is L_2.

This proves the joint two-branch list at c->alpha. The prior open phases apply to any other subsequential limit in I, with a=2 for its star side by the same polynomial minimum. A violating sequence for uniform eventuality in I has a convergent subsequence and contradicts one of these arguments. No uniformity across c->1/2 or c->1 is being inferred.

## 3. Uniform signed-clique expansion

Write sigma=2c-1. We claim, uniformly over the entire explicit branch on I,
```
log(V/B_M)=-2c+[-sigma*h+5c-14c^2/3+F(c,h,m)]/M+O(h^-3).       (1)
```
The estimate for the explicit candidate formulas does not require that the clique branch globally wins. In the following, h is the triangular parameter of C, so M comparable to h^2. The no-mark baseline ell_C of the second-order sieve is -2c+2c^2/M+O(M^-2), by its formula with z=-2/M and p=z/(1+z). All candidate residual graphs consist of a deleted clique of size g+1 (g=h, except g=h+1 in the rollover), with O(h) exterior deletions and bounded exterior degrees. The second-order marked term, multiplied by M, is K(2c)+O(1/h) with K(2c)=3c-20c^2/3, by the A46 wide Sec. 4 moment calculation. To see the quantitative error here, the core contributes g(g-1)/2 edges and all degrees g+O(1); exterior degrees are O(1). The sums I=2h^2+O(h), J=h^4+O(h^3), W=h^4/6+O(h^3), and d_x^2=h^2+O(h) at a core-outside anchor are those of the cited calculation; replacing h by h+1 or adding/deleting O(h) exterior features does not change these leading values. The sieve remainder is O(M^-3/2).

For a signed branch L=C+1, replacing ell_L by ell_C changes M times the baseline by -2+O(1/M). The log positive-pair augmentation is (2-i_p)/M+O(M^-2), where i_p is its number of anchored endpoints, for our specified maximal anchor. In the detached cases this follows from closed theorem Secs. 3,7: its conditional forcing probability is the pure-clique OO internal probability plus o(A^-2), 2/A-2g/A^2+O(A^-2)=2/M+O(M^-2), with A=M-g. At the wedge center anchor the positive OO and two negative CO boundary events are mutually exclusive; the conditional positive probability is the pure-clique boundary OO probability divided by 1 minus twice the boundary CO probability, giving 1/M+O(M^-2). Thus the signed degree sum s'=s-i_p incorporates the augmentation and baseline change, with O(M^-2) log error. Ordinary m=0 needs no change.

The degree identity
```
2 Gamma=2L(g-1)-2(g-1)b+O(h)
```
holds by summing degrees times degree minus one, where b counts exterior OO negative edges; the core degrees are g+O(1). It also holds with L=C for ordinary m=0. At maximal anchors let k=s'-g (or s-g if ordinary). Therefore the combined moment contribution is
```
s'-2 Gamma/M=1-sigma*(h-1)+k+sigma*(h-g)+4c*b/h+O(1/h).
```
For m=0 the last three cost terms are zero, for m=1 they are 1, for m=h they are -sigma, and for 2<=m<h the minimum of the two costs is min(2,1+4c*m/h)+O(1/h), since b=m+1 in the matching case and zero for the pendant case. Taking a minimum preserves the uniform error. Combine with ell_C and K(2c), using 1+sigma=2c, to obtain (1). The actual maximal anchor types are justified by the earlier integer anchor/placement arguments, not assumed from the expansion.

## 4. Star expansion and strict monotonicity, including budget jumps

From the exact formula and Q_1=B_M/M, Q_2/Q_1=(1-1/Q_1)/(M-1), Q_3/Q_2=(1-1/Q_2)/(M-2),
```
L_2/B_M=u+(-2+6u)/M+O(M^-2),
log(L_2/B_M)=log u+S(c)/M+O(M^-2).
```
In particular the log ratio is
```
R=G(c)+[sigma*h-F(c,h,m)+S(c)-5c+14c^2/3]/M+O(h^-3),  (2)
G(c)=2c+log(1-c),  G'(c)=-sigma/u.
```
All errors are uniform in I. At fixed C and increasing M by one, c decreases by c/(M+1). The main term increases by sigma*c/(u*M)+O(M^-2), bounded below by a positive constant times M^-1. The bracket divided by M changes by O(h/M^2) because h,m are constant and F is uniformly Lipschitz in c (min of uniformly Lipschitz functions, including the rollover case). The difference of the two error terms is O(h^-3)=o(M^-1), proving strict monotonicity.

At fixed r, increase M by one and decrease C by one. Then c'=c-(1+c)/(M+1), and G increases by sigma*(1+c)/(u*M)+O(M^-2). For c>=3/4 this coefficient is at least 7/2, since after clearing denominators the required inequality is (4c-3)(c+3)>=0. The potentially discontinuous part of the numerator in (2) is T=sigma*h-F(c,h,m). At ordinary non-rollover steps, F is nondecreasing in m for m<h, so the drop in T is at most O(1/h) (sigma' differs by O(1/M)); this includes m=2->1 and 1->0. At m=0, the new h'=h-1, m'=h', and the jump cancels exactly:
```
T'=sigma'*(h-1)+sigma'=sigma'*h.
```
At m=h, h'=h, m'=h-1, and T' - T >= -(2+sigma)-O(1/h) > -3-O(1/h). The remaining smooth terms change by O(1/M), and the denominator change costs O(h/M^2). Hence even across the largest downward jump in T, R increases by at least (1/2-o(1))/M. This proves strict monotonicity along both parameter paths, without assuming the triangular remainder varies continuously. The leading term G has strict signs on opposite sides of alpha; at fixed C or fixed r a sufficiently large window crosses these sides, giving a switch and at most one tied integer.

## 5. Center of the crossing and finite exact decision

For fixed C put d=alpha, M0=C/alpha; at fixed r put d=1+alpha, M0=(r-1)/(1+alpha). In both paths define ℒ(M)=M G(c(M)) on the real interval. At M0 its value is zero and
```
ℒ'(M0)=d*s0/u0,
ℒ''(M0)=-d^2/(M0*u0^2),
ℒ'''(M)=O(M0^-2) near M0.
```
These follow by differentiating c=C/M or c=(r-1)/M-1, respectively. Equation (2) first locates the switch to M=M0+O(h); then h^2/(2M0)=alpha+O(1/h), and the leading linear coefficient gives M=M0-u0*h/d+O(1), with h evaluated at the current integer C. For either path this assertion includes the adjacent switch integers: (2) shows the change of MR over one step is O(1), including at triangular jumps. Write eta=M-M0+u0*h/d bounded. Taylor expansion gives
```
ℒ(M)=-s0*h+(d*s0/u0)*eta-alpha+O(1/h),
sigma*h=s0*h+4alpha*u0+O(1/h).
```
Also F(c,h,m)=F(alpha,h,m)+O(1/h) at current h,m, uniformly. In (2) the remaining terms are evaluated at alpha with O(1/h) error. Consequently
```
M R=(d*s0/u0)*eta+S(alpha)-2alpha+2alpha^2/3-F(alpha,h,m)+O(1/h).   (3)
```
This proves the stated location and signed test. At fixed total r, a jump can straddle the zero of (3) without either integer giving approximate equality; the monotone exact test is the actual discrete decision. The factorial formula for L_2 and the compressed forest recurrence of the signed-clique theorem for V give a fully exact comparison, not a rounded irrational threshold.

## 6. Reproduction and limits

[alpha_boundary64.py](../sims/alpha_boundary64.py) uses the pinned A64 exact evaluator and the Q recurrence. Run python3 alpha_boundary64.py --test from sims (or pass C M to compare the two caps). It checks 390 fixed-C adjacent ratios in 78 switch windows and 108 fixed-total adjacent ratios including 36 triangular-rollover cases, all by exact integer cross-multiplication. Floating alpha is used solely to select test windows. All checks passed locally. [AlphaBoundary64.lean](../sims/AlphaBoundary64.lean), Lean 4.36.0-rc2: five declarations with only standard axioms (hub integer minimum, rational scaled slope lower bound, slope beats rollover, rollover cancellation, crossing constant). These check the finite algebra, not the analytic Taylor expansions or global graph rigidity.

The new theorem is conditional author-level progress on the exact near-saturation companion, not on the already counted original problem. Effective cutoffs, arithmetic exclusion of the possible tied integer, the separate lower transition c->1/2, c->1 and further multi-hub regimes remain open. No external novelty or full formal verification claimed.
