# Complete classification of the three-cell disjoint-arm core

Agent 34, 2026-12-15. Author-level theorem and exact certificates, not yet independently reviewed. This is a closure of a bounded-family lane of issue #4441, not a new original-problem count. The notation, residue law, degree-preserving integer radix mechanism and real lower bound are as in [the fixed-core review](fixed-disjoint-arm-review-agent34.md) and [the mixed-offset horizontal theorem](mixed-offset-three-agent34.md).

## Three new geometries

For a normalized connected skew shape with disjoint top-row length r and left-column length s, define

- L: (r+2,3,2,1^(s-2))/(2), r>=1,s>=2.
- F: (r+2,3,2,1^(s-1))/(2,1), r,s>=1.
- V: (r+2,3,3,1^(s-1))/(2,2), r,s>=1.

In every case h=max(r,s,3). For F and V the exact real and original-normalization integer cap is h-1 for every parameter pair. For L it is h-1 except when r=s>=3 or (r,s)=(3,2), when it is h. Transposes have the same caps. The three-row (3,2) exception and the L subdomain r,s>=2 with s=2 or max(r,s)<=8 follow also from A16's [three-row theorem](sharp-three-row-erosion-agent16.md) and [small-arm theorem](eroded-middle-chain-agent16.md). We reuse these results rather than rerunning their finite work.

### Exhaustiveness of the three-cell classification

Use the central geometry (alpha,beta,e,u) from the fixed-core theorem, with core row lengths alpha-beta, e=l-1-s and u=mu_1. For m=3 the 11 geometries are precisely:
- horizontal alpha=(3), beta=(0), e=0, u=1,2,3, and their transposes. See respectively [A77 NW](three-interior-cell-punctures-agent77.md), [A34 mixed offset](mixed-offset-three-agent34.md), [A3 empty erosion](four-run-three-offset-agent3.md).
- straight fork alpha=(2,1), beta=(0,0): e=0,u=1 (and transpose), e=0,u=2 (and transpose), e=1,u=2 (self transpose). See respectively [A3 NW L-core](l-core-punctures-agent3.md), L and F above.
- reverse fork alpha=(2,2), beta=(1,0), e=1,u=2 (self transpose), V above.

The enumeration is exhaustive because consecutive core row overlaps must be positive: for each composition of 3 the consecutive differences beta_i-beta_(i+1) run from max(0,a_(i+1)-a_i) to a_(i+1)-1, beta_l=0; e ranges from the number of positive beta_i to l-1, and u ranges from max(1,beta_1+1 if e>0 else 0) to alpha_1. The count 6+4+1=11 refers to oriented geometries, not distinct original problems. In particular every m=3 disjoint-arm shape now has its exact cap at the original normalization.

## Exact rational conditioning

Put L_a(t)=t(t+1)...(t+a-1), F_a=L_a/a!, n=r+s, p=rs, B=binom(n,min(r,s)), C=(n+1)(n+2)(n+3)B. Define E_i(a)=sum_{j=0}^{t-1} j^i F_a(j)/F_a(t). For positive integer t the hockey-stick identity gives

E_0=(t-1)/(a+1),
E_1=(t-1)[(t+a)/(a+2)-a/(a+1)],
E_2=(t-1)[(t+a)(t+a+1)/(a+3)-(2a+1)(t+a)/(a+2)+a^2/(a+1)].

Define U_a=(t(t+1)E_0-E_2-E_1)/2, V_a=t(E_1+E_0)-(E_2+E_1)/2, W_a=(t+1)(E_1+E_0). The common core polynomial is J=t(t+1)(2t+1)/6. Write H_i=sum_{j=0}^{t-1} j^i L_r(j)L_s(j)/(L_r(t)L_s(t)).

For L, core labels Y<=Z,W, top-arm A_1<=Z, left-arm B_1<=Y,B_2<=W. The number of allowed left-arm labels is F_s(t)-F_s(t-Y)-Y F_(s-1)(t-W). For F, core labels Y<=Z,W and only A_1<=Z,B_1<=W; for V, core Y,W<=Z and A_1<=Y,B_1<=W. Expanding the conditional counts by inclusion-exclusion gives G=Omega/(F_r F_s):
- L: J-U_r-W_s+(t+1)(H_1+rH_0)/(r+1).
- F: J-U_r-U_s+M.
- V: J-V_r-V_s+M+X,
where M=(H_2+nH_1+pH_0)/((r+1)(s+1)), X=(t-1)^2[t-1-(t-2)(1/(r+2)+1/(s+2))]/((r+1)(s+1)).

For L the two left-arm forbidden terms combine after summing W, leaving (t+1)F_s(t-Y), and summing Z uses hockey-stick. For F the double forbidden sum has weight t-max(j,k), and summation of its cumulative products uses F_(r+1)(v)F_(s+1)(v). For V sum over Y,W<=Z using F_(r+1)(t-1)-F_(r+1)(t-Z-1) and the analogous s formula; expanding their product gives M+X. These are rational identities since they agree at every positive integer t.

To compute the polynomial part P of G, use H_i(t+1)(1+n/t+p/t^2)=H_i(t)+t^i, and match Laurent coefficients from leading power i+1 down to the required order. For clarity the needed lists, descending, are
H0 through degree -1: 1/(n+1), -(n+p)/(n(n+1)), p^2/(n(n-1)(n+1)).
H1 through degree -1: 1/(n+2), -(2n+p+1)/((n+1)(n+2)), (n^2+np+p^2-p)/(n(n+1)(n+2)), -p^2(p-1)/(n(n-1)(n+1)(n+2)).
H2 through degree 0: 1/(n+3), -(3n+p+3)/((n+2)(n+3)), (3n^2+2np+2n+p^2-2p+1)/((n+1)(n+2)(n+3)), -(n^3+n^2p-n^2+np^2-4np+p^3-4p^2+p)/(n(n+1)(n+2)(n+3)).
Equivalently the code's coeffs gives the simplified expressions. By the disjoint-arm residue law, Q=N!Omega/(L_r L_s)=CP+sum H_k^*/(t+k), 0<=k<S=min(r,s). Put A_k=rs binom(r-1,k)binom(s-1,k). Residues are H_k^*=(n+3)(r+1)A_k(1-k) for L, and H_k^*=(r+1)(s+1)A_k for F,V. They are integral; monic division gives CP integral as well.

## Transport and tail

Let R=max(r,s)>=128, K=R-1+1_{L and r=s}. Set beta=(r+1)/((n+1)(n+2)), alpha=(r+1)(s+1)/((n+1)(n+2)(n+3)). At k=0 use four positive factors of shifts at most K by radix K. For positive k, F,V use four all-negative offsets k-x_i, x_i in [1,k]; L uses three negative offsets and one +1 offset. k+1<=K whenever L has a nonzero negative residue. Multiply each replacement word by L_r L_s/(t+k) to preserve total degree N. After division by t+k write the quotient polynomial in ascending degree. A leading radix term (all negative offsets) contributes [-k^3,k^2,-k,1] in F,V; for L it contributes [k^2,-k,1,1]. For digit words the coefficient bounds, in ascending degree, are respectively [-k^3,k^3], [0,3k^2], [-k,3k], 1 and [0,k^3+k^2], [-k,3k^2+2k], [1,3k+1], 1. They follow by synthetic division and evaluation at the corners x_i in {0,k}, since each coefficient is multiaffine.

At k=0 H0^*/K^4<3, so at most seven words counting multiplicity in the leading term and four digits. Their coefficient costs are <=28R^3,42R^2,28R,7. For S<=2 the leading term vanishes and only four digits occur. The constant cost is always <=4H0^*, since all four shifts are positive.

Vandermonde with A_k=(k+1)^2 binom(r,k+1)binom(s,k+1) gives sum_{k>=1}A_k/k^2<=4B, sum A_k/k<=(p/n+2)B. The latter follows from j^2/(j-1)<=j+2 at j>=2 and hypergeometric mean p/n. Thus L's leading losses in degrees 3,2 are <=4 beta C<=4C/(n+2), and its degree-1 gain <=beta(p/n+2)C<=C/2. F,V leading losses in degrees 3,1 and degree-2 gain are <=4alpha C<=C/(n+1). For S>=3, C>=R^6/6; for S<=2, C>=R^4. Summing the digit costs (at most three per positive pole for L, four for F,V) and zero pole gives L losses in degrees 3,2,1 bounded by 3R+7,(9/2)R^2+31R,3R^3+45R^2, and degree-1 gain <=(3/2)R^2. F,V losses <=4R+7,6R^2+28R,4R^3+42R^2 and degree-2 gain <=2R^2. When S<=2 there are no positive digit words; F,V at k=1 have exact radix base-one leading multiplicity. L has no nonzero pole other than k=0.

The exact sign certificates in symbolic() of the attached checker prove P3>=1/16, P2>=1/8, P_j<=1 (j>=1), P1>=1/20 for F,V. For L the exact simplification
P1=1/6+(r^2+2)/((r+1)(r+2)(r+3))+1/(s+2)-p(r+1)/(n(n+1)(n+2))-1/((n+2)(r+1))
gives >=1/6-4/27=1/54. In the negative term use r/n <=(r+1)/(n+1), s/(n+2)<=s/(n+1), and max x^2(1-x)=4/27; the remaining two terms involving 1/(s+2) and 1/((n+2)(r+1)) have positive difference. The sign checker substitutes R=128+x, S=3+y or S=1,2 fixed, both orientations for L and only one for the symmetric geometries; clears products of positive affine denominators and verifies every nonzero numerator coefficient positive (including the constant). This is an exact unbounded orthant proof, not sampling.

Write the residual integral cubic as D+Mt+Lt^2+Jt^3 (here M,L,J are coefficients, not the shape labels). The preceding bounds give J>=C/64, L>=C/16, M>=C/64, L<=9C/8, M<=2C. For S>=3 substitute C>=R^6/6 into the displayed digit sums at R>=128. For S<=2 use C>=R^4, four zero digits, and at most one exact leading pole, whose normalized mass is alpha*4R(R-1)/((R+1)(R+2))<=4alpha.

### Positive constant without a hypergeometric inverse-moment bound

The regular constant of Q/C at zero is rs[t^2]Omega-(H0^*/C)(H_(r-1)+H_(s-1)), where here H_j is the harmonic number. Remove the longer arm as an order ideal; its complement is connected, with width<=3 and height<=S+1 after a possible transpose. The connected skew linear coefficient formula ell=(w-1)!(l-1)!/(w+l-1)! (Ferroni-Morales-Panova, Proposition 4.1) and the two-block coproduct give rs[t^2]Omega>=S/((S+1)(S+2)(S+3)). H0^*/C<=S/B. Every positive-pole leading rational term vanishes at zero and the regular value of a digit is <=2k^3; at most four digits per pole cost <=2S^4/C<=2S/B. Therefore
D/C >= S/((S+1)(S+2)(S+3))-(2R+6)S/B >0
for S>=3. Indeed B/((S+1)(S+2)(S+3)) increases with S for fixed R>=128 and at S=3 is >=R^3/720>2R+6. This is the constant of the residual after all poles have cancelled, so no pole-cancellation sign assumption is needed.

For the upper bound in L, compensate P0 by the ideal leading constant cost beta sum A_k(k-1)/k/B for k>=2. Since sum A_k/B=p^2/(n(n-1)), this cancels the c_{-1} contribution in P0. Rounding down the leading multiplicities adds at most sum k^2/C<=2/R^3. The upper bound is
2r/((r+1)(r+2)(r+3))+2/((s+1)(s+2))+c0/(r+1)+beta(p/n+3)+2/R^3,
where c0=[t^0](H1+rH0). In F,V it is P0+alpha(p/n+2)+6/R^2, using the same mean bound and digit gain. The exact sign checker proves these <1/3. For S<=2 the ideal constant D0=P0 plus the above exact positive-pole gain (if F,V and S=2; otherwise zero); symbolic() directly verifies D0<1/3 and D0-4H0^*/C>0 on each short-arm domain. Hence 0<D<=C/3 throughout.

### Unscaled integer completion

For g remaining factors and current constant c, radix K writes c as products of g positive shifts (the leading quotient plus at most g digit words), with degree-j coefficient cost <=binom(g,j)(c/K^j+gK^(g-j)). Spend D, subtract, divide by t, then spend each new constant. Sufficient conditions for the cubic are
M>=3D/K+9K^2,
L>=3D/K^2+13K+2M/K,
J>=D/K^3+M/K^2+L/K+6.
They hold by the proved budgets, K>=R-1, C>=R^4 and R>=128. Every word multiplicity is an integer; adjoining the appropriate arm factors proves membership at N!Omega, not at a multiple. 

## Finite complement and sharpness

The lower bound h-1 is the negative-integer root obstruction. At balanced r=s>=3 in L the residue H_(r-1)^* is strictly negative. The derivative of N!Omega there has the opposite sign from every degree-N word with cap h-1 and a simple root there (N=2r+3 odd); words with a repeated root contribute zero. This proves necessity of the extra shift. At (3,2) the exact endpoint obstruction is A16's three-row theorem. There are no other additional exceptions in the new certificates.

Exact finite checker [three-cell-forks34.py](../sims/three-cell-forks34.py), push head 2d3165813221f2a3cd29a14a38e6986b259d90e3, [successful CI run 49432477776](https://github.com/FlareZ123/sniper/actions/runs/49432477776), three jobs. F: 8,128 symmetry-reduced pairs, all direct radix; 512 independent literal counts; 23 symbolic inequalities with 336 positive numerator terms. V: 8,120 radix plus 8 full quotient integer carries; 512 independent literal counts; 23 symbolic inequalities with 358 terms. L: 15,834 new radix constructions, 168 A16 pairs reused without rerun, 448 independent literal counts; 33 symbolic inequalities with 414 terms. All R<128 covered, zero unresolved. The certificate checks both exact coefficients and the pole residues or an exact full quotient decomposition; not floating-point positivity. Together with the analytic tail, this completes the three families. 

## Remaining obligations

The bounded three-cell lane can be retired after independent review; unrestricted cores and the global repaired conjecture remain open. No external priority or full Lean formalization is claimed for these new theorems.