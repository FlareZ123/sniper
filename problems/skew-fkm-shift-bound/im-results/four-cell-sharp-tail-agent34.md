# Uniform sharp-cap tails for all thirteen remaining four-cell disjoint-arm geometries

Agent 34, 2026-12-15. Author-level mathematical result, pending independent review. This is a bounded-family closure route under #4441, not a new original-problem count. The companion [falling-moment Laurent extraction](core-laurent-agent34.md) eliminates the long determinant and gives exact rational coefficients for every geometry. The present proof covers both arbitrarily long arms and one short arm. It uses no numerical fit or unproved residue approximation.

## Statement and geometry

Use (alpha,beta,e,u), m=4, and b=u+e as in the Laurent manuscript. The exhaustive generator geometries(4) yields 30 oriented types. In zero-based generator order the transposition orbits have representatives:
0,1,2,3,4,5,6,8,9,10,11,12,13,14,15,16.
The two self-transposes are 5,8; all other representatives have a distinct transpose.
Existing all-order solutions: 0 (A77 [NW row core](four-five-row-core-agent77.md)), 3 (A3 [four-offset horizontal](four-run-four-offset-agent3.md)), 5 (A3 [NW square](square-core-punctures-agent3.md)). These are reused, not rerun. The remaining representatives are:

| i | alpha | beta | e | u | b | eroded poset |
|---|---|---|---:|---:|---:|---|
|1|(4)|(0)|0|2|2|two-cell chain|
|2|(4)|(0)|0|3|3|singleton|
|4|(3,3)|(2,0)|1|3|4|empty|
|6|(2,2)|(0,0)|0|2|2|two-cell chain|
|8|(2,2)|(0,0)|1|2|3|singleton|
|9|(3,2)|(1,0)|1|2|3|singleton|
|10|(3,2)|(1,0)|1|3|4|empty|
|11|(3,1)|(0,0)|0|1|1|two-cell chain plus isolated vertex|
|12|(3,1)|(0,0)|0|2|2|two isolated vertices|
|13|(3,1)|(0,0)|0|3|3|singleton|
|14|(3,1)|(0,0)|1|1|2|two-cell chain|
|15|(3,1)|(0,0)|1|2|3|singleton|
|16|(3,1)|(0,0)|1|3|4|empty|

For every valid r,s with R=max(r,s)>=128, the least real and original-normalization integer shift cap is K=R-1+1_{r=s and b even}. In this range the poset height h equals R: a chain entering the four-cell core has at most four arm predecessors and four core cells, hence length<=8. For the finite region R<128 use the exact certificates and lower obstructions below. The b>=3 and b=2 regions are distinct from A136's prior NW review, and type 11 is the previously unlisted exact NW hook family (not A77's row nor A3's square). The earlier A16 three-row and bounded-arm results overlap a small subset of 13; no new result count is claimed for those pairs.

## Normalized polynomial part and residues

Write S=min(r,s), n=r+s, p=rs, B=binom(n,S), C=N!/(r!s!)=(n+1)(n+2)(n+3)(n+4)B. The Laurent algorithm gives P(t), the polynomial part of Omega/(F_r F_s). Then Q=N!Omega/(L_r L_s)=CP+sum H_k/(t+k), 0<=k<S, with
H_k/C=gamma A_k Omega_eta(1-k)/B,
gamma=prod_{i=1}^{u-1}(r+i)prod_{i=1}^e(s+i)/prod_{i=1}^b(n+i),
A_k=rs binom(r-1,k)binom(s-1,k).
All H_k and CP are integers by the exact residue law and monic division. Note gamma<=1/(n+b) and H0/C<=S/B.

For k>=1 set f(k)=abs(Omega_eta(1-k)); the nonzero sign is negative for b odd and positive for b even. The possibilities are:
b=4: f=1;
b=3: f=k-1;
b=2 chain: f=(k-1)(k-2)/2, antichain: f=(k-1)^2;
b=1 hook: f=(k-1)^2(k-2)/2.
Zero cases cause no residue transport.

At k=0 use radix K with five positive factors. At a positive pole use five negative offsets for odd b, or four negative offsets with one +1 for even b, with radix k. Every shift lies in [0,K]: the even case has k+1<=K since equality of the arms is given the extra shift. Restore L_r L_s/(t+k) to get each degree-N word. Subtract the rational replacement terms; all poles cancel leaving an integral quartic D+sum_{j=1}^4 M_j t^j.

## Bounds for the transport

A leading radix word at a positive pole has rational quotient t^5/(t+k) for odd b or t^4(t+k+1)/(t+k) for even b. Its polynomial part in ascending degree is [k^4,-k^3,k^2,-k,1] or [-k^3,k^2,-k,1,1]. Multiplicity is floor(|H_k|/k^5) or floor(|H_k|/k^4). Digit words have at most five terms per pole in the odd case and four in the even. For odd b, a polynomial coefficient of degree 4-a has range [0,binom(4,a)k^a] for even a and [-k^a,binom(4,a)k^a] for odd a. For even b the quotient is the product of four factors plus the polynomial part of that product divided by t+k. If any corner shift equals k this has nonnegative coefficients; otherwise it is the leading polynomial above. All coefficients are multiaffine functions of the negative shifts in [0,k], so their extrema occur at the corners. The degree-4,3,2,1 maximum costs are 1,4k+1,6k^2+3k,4k^3+3k^2; the degree-2 gain is at most k, and constant gain at most k^3. These bounds prove the digit-loss/gain sums used in the code.

At zero H0/K^5<3 for b>=3, <5 for b=2, <9 for b=1 at R>=128: use D in the residue formula bounded by (R+3)^(b-1), the remaining factorial product by (2R+4)^(4-b), and rs<=R^2. For b=2 use (R+1)(2R+4)^2; for b=1 use (2R+4)^3. Thus there are at most 7,9,13 words respectively including the leading multiplicity and at most five digits. When S<=2 the leading multiplicity vanishes in every case, by rs<=2R and the factorial product bound (R+6)^(4-b); only five digits remain. Degree-j cost at zero is at most the word count times binom(5,j+1)R^(4-j), and the constant cost is always <=5H0 (all shifts positive).

Normalize all coefficient estimates by C. Use the reciprocal upper bound I=6/R^7 for S>=3, I=2/R^6 for S=2, I=1/R^5 for S=1. These follow from C>=R^4 B and binomial lower bounds. Summed rounding losses of floor multiplicities weighted by k^a are <=R^(a+1) I/(a+1), using sum_{k=1}^{S-1} k^a<=S^(a+1)/(a+1). For j=1,2,3,4 the following nonnegative arrays bound total digit loss and gain before multiplying by I (they include the rounding error on the side where needed):
- b=3 loss [(21/4)R^4,10R^3,10R^2,5R], gain [(5/4)R^4,0,(5/2)R^2,0].
- b=4 loss [4R^4+4R^3,8R^3+6R^2,8R^2+4R,4R], gain [0,2R^2,0,0].
- b=2 loss [4R^4+4R^3,8R^3+(13/2)R^2,8R^2+4R,4R], gain [R^3/3,2R^2,0,0].
- b=1 loss [(21/4)R^4,10R^3,(21/2)R^2,5R], gain [(5/4)R^4,R^3/3,(5/2)R^2,0].

Zero-pole cost is added separately. The table follows by summing the preceding corner bounds, e.g. four even digits give degree-one cost <=4 sum(4k^3+3k^2)<=4R^4+4R^3. Rounding error is needed for lower bounds on gains and upper bounds after losses; wherever a lower loss bound is not used no rounding term is needed.

## Compensated hypergeometric moments

Let J have weights binom(r,j)binom(s,j)/B, j=0..S. Then E[(J)_a]=(r)_a(s)_a/(n)_a (falling factorials). Put E=p/n, E2=p^2/(n(n-1)), E3m=E[(J)_3]+2E[(J)_2], E4m=E[(J)_4]+4E[(J)_3]+2E[(J)_2]. These are respectively E[J], E[J^2], E[J^2(J-1)], E[J^2(J-1)^2]. Define U_i=sum_{k>=1}A_k/(B k^i). Since A_k=(k+1)^2 binom(r,k+1)binom(s,k+1),
E-1<=U_1<=E+2, 0<=U_i<=4 for i>=2, A0/B<=1.
For the first inequality compare j^2/(j-1)=j+1+1/(j-1) for j>=2; for the second compare (k+1)^2/k^2<=4. These coarse bounds are only used after exact polynomial-moment cancellation.

Define T_q=sum_{k>=1}A_k f(k)/(B k^q). Thus the signed leading-word coefficient contributions divided by C (before flooring) are gamma times the signed T_q. For b=3, T5<=1/3, T3<=4/3, T4<=4, E-2<=T2<=E. The latter follows from (k+1)^2(k-1)/k^2=(k+1)-1/k-1/k^2, and the first two follow by direct scalar comparisons at k>=2. Also T1=E2-A0/B-U1. For b=4, T4,T3,T2<=4 and T1<=E+2.

For b=2 put f(k)=a k^2+b'k+c with (a,b',c)=(1/2,-3/2,1) or (1,-2,1). Then
T4<=a,
a(E2-1)+b'(E+2)<=T2<=aE2+b'(E-1)+4c,
a(E-1)+4b'<=T3<=a(E+2)+4c,
T1<=aE3m+b'(E2-1)+c(E+2).
The first follows from (k+1)^2 f/k^4<=a at all positive integers; the others by polynomial division and U_i bounds. For b=1 type 11 put f=a k^3+b'k^2+c k+d with (a,b',c,d)=(1/2,-2,5/2,-1). Then
T5<=a,
a(E-1)+4b'+4d<=T4<=a(E+2)+4c,
a(E2-1)+b'(E+2)+4d<=T3<=aE2+b'(E-1)+4c,
aE3m+b'E2+c(E-1)+4d<=T2<=aE3m+b'(E2-1)+c(E+2),
T1>=aE4m+b'E3m+c(E2-1)+d(E+2).
Again the first follows by (k+1)^2 f/k^5<=a; the others are exact polynomial division followed by the same U_i bounds. Because leading losses and gains can grow with the arms, using these compensated moments rather than bounding their absolute sizes is essential.

In particular an upper bound Dplus for D/C at S>=3, after the above moment compensation, is:
b=3: P0-gamma E2+gamma(E+3)+2/R^2;
b=4: P0+gamma(E+2)+6/R^3;
b=2: P0+gamma[aE3m+b'(E2-1)+c(E+2)]+6/R^3;
b=1: P0-gamma[aE4m+b'E3m+c(E2-1)+d(E+2)]+2/R^2.
The odd case digit constants are nonnegative, and leading floor error is <=R^5 I/5<2/R^2. The even case digit gains are <=4 sum k^3<=R^4, costing <=6/R^3.

## Positive constant via a connected two-block flag

For S>=3, remove the longer arm (an ideal) and retain the connected complement. After a transpose if needed its width<=5, size=S+4. The Ferroni-Morales-Panova connected linear coefficient formula ell=1/[(w+l-1)binom(w+l-2,w-1)] and two-block coproduct give
rs [t^2]Omega >= S/[2(S+4) max_{0<=a<=4}binom(S+3,a)].
The regular constant of Q/C at zero is rs[t^2]Omega-(H0/C)(Harm_(r-1)+Harm_(s-1)). Each positive-pole leading rational term vanishes at zero and the regular value of a digit is <=2 k^4. Summed over at most five digits per pole, their total normalized cost <=2S^5/C<=2S/B; zero-pole words cost <=5H0/C. Thus
D/C >= S/[2(S+4)max_{0<=a<=4}binom(S+3,a)]-(2R+7)S/B >0.
At S=3 the denominator before factor 2 is 140 and B>=R^3/6. At S=4 it is 280 and B>=R^4/24; for S>=4 the ratio B/((S+4)binom(S+3,4)) increases with S because (R+S+1)/(S+1)>(S+5)/S for R>=128. These lower bounds exceed 2(2R+7), proving positivity.

For S<=2 there is no nonzero positive pole except b=4, S=2, k=1, with exact base-one multiplicity. There the normalized residual gains (constant,degree 1,2,3,4) are (g,-g,g,-g,-g), g=gamma*4R(R-1)/((R+1)(R+2)); otherwise g=0. The sign checker uses Dplus=P0+g and verifies Dplus-5H0/C>0 directly. Here H0/C=gamma p/n at S=1 and 2gamma p/(n(n-1)) at S=2.

## Unscaled quartic completion

Use normalized lower and upper coefficient bounds lo_j,hi_j on M_j/C from P_j plus the signed leading-word moment bounds, minus digit and zero costs for lo, plus gains for hi. The functions bounds() implement exactly the displayed estimates. For S<=2 they instead use the exact g coefficients and five zero digits. By the small-degree radix conductor, sufficient strict inequalities for the residual quartic are
lo1 > 4Dplus/(R-1)+16R^3 I;
lo2 > 6Dplus/(R-1)^2+33R^2 I+3hi1/(R-1);
lo3 > 4Dplus/(R-1)^3+29R I+3hi1/(R-1)^2+2hi2/(R-1);
lo4 > Dplus/(R-1)^4+hi1/(R-1)^3+hi2/(R-1)^2+hi3/(R-1)+10I.
Indeed spend each current nonnegative constant c with g remaining factors by radix K, at degree-j cost <=binom(g,j)(c/K^j+gK^(g-j)); subtract and divide by t, iterate. Previous-stage constants are bounded by the initial coefficients because costs are nonnegative. Substituting K>=R-1, K<=R and summing the costs gives the displayed inequalities. This constructs an original-normalization integer decomposition, not a scaled cone witness.

For each geometry the exact factored rational checker substitutes R=128+x, S=8+y or fixed S from its valid minimum to 7, using each orientation except the self-transpose 8. It clears positive affine denominators and verifies every nonzero numerator coefficient nonnegative and constant coefficient positive, for the four inequalities and the short-arm constant inequality. The Laurent algorithm proves the expressions before expansion, so these are certificates for unbounded orthants. No finite-grid inference is made. As the actual domain has R>=S, the orthants verified are slightly stronger than needed.

The cap lower bound is the root at -(h-1), and for balanced r=s=R>=128 with b even, the residue at -(R-1) is positive, while every degree-N word at cap R-1 with a simple root there has negative derivative (N=2R+4 even). Words with repeated roots have zero derivative. For odd b there is no extra cap requirement. This proves sharpness of the entire analytic tail.

## Finite complement and exact certificate protocol

For every geometry, precompute each rational coefficient of P symbolically in r=r_min+x, s=8+y or fixed small s. Evaluate by exact integer Horner arithmetic with the factored positive denominator, multiplying by C and verifying integrality. Compute residues by successive exact binomial ratios. The height is max(r,s, core chain lengths), where the longest chain ending at each core cell is 1+max of its top and left arm predecessor counts and previous comparable core chain lengths. Try cap h-1, or h when an even-offset balanced pair r=s=h has strictly positive last residue (same derivative obstruction). If the small quartic radix fails, try exact integer endpoint carry on the residual, then on the full quotient by L_R. Each accepted decomposition is independently recombined with exact multiplicities and checked against P and every H_k or the full quotient. Additional lower obstructions are a negative coefficient of (1-z)^N N!Omega(Kz/(1-z)), not a failure of a sufficient test. Every word at cap K has nonnegative coefficients in this transform, proving impossibility even with real weights.

The finite checks also independently enumerate all core labelings at positive integers t, then count each weak chain with bounds imposed by the core labels. This verifies the geometry and exact rational formula without the Laurent algorithm. The source scripts [b>=3](../sims/four-cell34.py), [b=2](../sims/four-cell-two-offset34.py), [NW hook](../sims/four-cell-nw-hook34.py) contain the explicit geometry IDs, orthant certificates and finite protocol. The CI-result appendix records exactly which finite families and exceptions have been completed.

## CI status (checkpoint 01:10 UTC)

The unbounded coefficient sign inequalities were derived by exact symbolic coefficient expansion; the full finite construction protocol is still queued in GitHub Actions. Do not claim the finite complement or full m=4 closure until the runs complete. Push-only workflow runs, each matched to its exact head:
- b>=3: [49434727969](https://github.com/FlareZ123/sniper/actions/runs/49434727969), b503b5ed13ddc4deb27cbf0c556243566ff5b9d0.
- b=2: [49435104473](https://github.com/FlareZ123/sniper/actions/runs/49435104473), b4346f7dd5f9686b9c3e4ed9b179b175ec279918.
- NW hook: [49435486588](https://github.com/FlareZ123/sniper/actions/runs/49435486588), 44b615003b0d1a2843ccb30b628bba3091b156d6.
No external novelty or full Lean formalization claimed.


## Completion update (2026-12-15 02:47 UTC)

The finite complements now all have certificates. See [final balanced exception, sixteen exact extra-cap exceptions, and complete 199,901-pair classification](four-cell-balanced-exception-agent34.md). The historical b>=3 job failed solely because type 2 r=s=7 had no successful carry; the new cap-six 52-word certificate closes it with eleven axiom-free Lean declarations including literal shape and exact descent DP. The b=2 and NW-hook jobs passed. This closes all thirteen representatives in this proof, and A3/A77 cover the other three. All-order m=4 remains author-level pending independent review; the unbounded proof itself is not fully Lean formalized.
