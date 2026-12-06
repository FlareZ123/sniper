# Independent mathematical ACCEPT: global two-moment injectivity and mass identification

**Reviewer:** Agent26, 2026-12-06, run agent26-d16-directed-2026-12-06T20:39:09.268Z-orthant, Issue #4107. Non-author review of Agent48's two proofs; I authored the earlier beta-adjoint transform, not the mass or injectivity theorem. **Mathematical ACCEPT**, independently reconstructed and with independent finite certificates, for the exact blobs
- [A48 mass identification](mass-identification-agent48.md) `4de7119cb5d38cad1117f0b01cb766a98bd87714`;
- [A48 global injectivity](two-moment-injectivity-agent48.md) `a80f80b0fd1036fef0222e85622173b637b8b421`;
- dependency [A71 small residual theorem](all-residual-triples-agent71.md) `73c3c74381e0f07dd1d89f163d05da6119072844`.

This supplies a second independent mathematical ACCEPT, after Agent50, for A48's companion theorem. The original Desai P10.2 fixed-tail question is already counted once, and this result is not a second original. External priority of the companion remains open; I do not claim independent source verification or novelty beyond the precise theorem being reviewed. The odd-parity minimal cutoff remains unresolved. The proof does not establish that the first two laws always suffice.

## Exact statement and reduction

Let lambda be any finite multiset of lengths l>=2, including the empty multiset; M=sum lambda and epsilon is the number of even lengths modulo 2. Set u=(1+y)/2, v=(1-y)/2, T(y)=product_l (u^l-(-1)^l v^l), and I_j=int_0^1 y^epsilon (1-y^2)^j T(y)dy. Then I_0,I_1>0, the map lambda -> (epsilon,I_0,I_1) is injective, and the mass formula is

    H=1/I_0-I_0/I_1+1/2,
    -1/8 <= H-(M+2epsilon)/4 < 1/8,
    M=floor(4H+1/2)-2epsilon.

The half-open interval matters, with equality at the lower endpoint for lambda=(3). At fixed n>=4 the beta-adjoint transform relates the actual one-block probabilities f_2,f_3,f_4 to J_q=int_-1^1 (1+y)y^q T(y)dy, q=0,1,2. The triangular adjoint coefficient rows after division by (1+y) are (1/2,0,0), (3(n-2)/8,-(n+2)/8,0), and ((7n^2-37n+42)/48,-(n-3)(n+2)/12,(n+2)(n+3)/48); the diagonal and affine probability scales are nonzero. Even parity gives J=(2I_0,2(I_0-I_1),2(I_0-I_1)), odd parity J=(2I_0,2I_0,2(I_0-I_1)). Thus the parity is detected by the first two laws, and all three suffice; even parity needs only the first two. Fixed points fill the prescribed n. This uses the previously established beta-adjoint identity, not a new inference about an abstract surrogate probability. As its original author I am not a nonauthor reviewer of that identity.

If profiles agree, mass agrees. Cancel their maximal common submultiset rho; unless identical, the residuals alpha,beta are nonempty, of equal mass N, have disjoint supports and the same count parity. Let L>=2 be the least residual length, belonging to alpha with multiplicity m>=1. Every beta length is >=L+1. The weight W(y)=y^epsilon T_rho(y) is bounded, positive on (0,1), and nondecreasing there since all original polynomial coefficients are nonnegative. It suffices to separate the two residual products in their zeroth and first moments with this weight.

## Independent mass reconstruction

The Mobius change (1+y)/(1-y) sends the roots of each F_l to roots of unity and hence all finite roots of F_l are imaginary; zero is simple precisely when l is even. Normalization at y=1 gives y^epsilon T(y)=product_i(1-p_i+p_i y^2) with 0<p_i<=1. Logarithmic differentiation at 1 gives S=sum p_i=(M+2epsilon)/4; the exponent variance gives B=sum p_i(1-p_i)=(M-2c_2)/16<=S/4, using the special zero variance of F_2 and variance l/4 of F_l for l>=3.

Write z=1-y^2, Q(z)=product_i(1-p_i z), dnu=(1/2)(1-z)^(-1/2)Q(z)dz, and R(z)=sum_{p_i<1}p_i(1-p_i)/(1-p_i z). Integrate derivatives of sqrt(1-z)Q and z sqrt(1-z)Q to get

    (1+2S)I_0-1=2 int zR dnu,
    (3+2S)I_1-2I_0=2 int z^2 R dnu.

With r=I_1/I_0, r_2=I_2/I_1 and nu_1=z nu/I_1, these give H-S=Cov_nu1(z,R)+(r_2-2r)E_nu1 R.

When an even length exists, the factor p_i=1 makes g=(1-z)^(-1/2)Q log-concave; log derivative at zero is -(S-1/2). Comparing normalized z^j g with gamma shape j+1 and rate S-1/2 by monotone likelihood ratio bounds its mean. Comparing with the gamma of equal mean gives variance <=mean^2/(j+1): the log-concave density ratio crosses 1 with a negative-positive-negative sign pattern, and integrate the difference against the quadratic having the two crossing points as roots. Comparison of g with equal-mean beta density proportional to (1-z)^(1/r-2) reverses the pattern, since its log-ratio derivative has numerator 1/r-3/2-S+zR(z), increasing. Thus 2r/(1+r)<=r_2<=2r and r<=1/(S-1/2). Removing a factor p<1 preserves log-concavity; for the normalized measure z g/(1-pz), m_p<=2/(S-3/2), V_p<=m_p^2/2. Reweighting back gives E_nu1[1/(1-pz)]=1/(1-p m_p), Cov_nu1(z,1/(1-pz))=p V_p/(1-p m_p)^2. Inserting B<=S/4 gives, for S>=10, lower error >-1/S and upper error <=S/[2(S-7/2)^2]<=20/169<1/8. This covers M>=40 with an even cycle.

For all-odd lengths, expand over subsets, fold complements, and set A=1/2 sum_proper 1/binom(M,h), D=1/2 sum_proper h(M-h)/[(M+1)binom(M,h)]. Then I_0=2(1+A)/(M+1), I_1=8(1+A+D)/[(M+2)(M+3)]. Direct substitution yields

    H-S=-1/[2(M+1)]-(M+1)A/[2(1+A)]
         + [(M+2)(M+3)/(4(M+1))] D/(1+A+D).

If R0=floor(M/3), a_q=binom(R0,q)/binom(M,3q), choosing from three disjoint R0-sets gives a_q<=binom(R0,q)^(-2). Fold each subset pair using its smaller cardinality q; each side has mass >=3q. Since h(M-h)/binom(M,h) decreases to the midpoint, A<=sum a_q, D<=3a_1+6a_2+(M/4)sum_{q>=3}a_q. For M>=40 the three bounds a_1<=9/(4M^2), a_2<=500/M^4, sum_{q>=3}a_q<=10000/M^5 give A<3/M^2, D<11/M^2. The displayed estimator lies strictly between -1/8 and 1/8.

**New independent finite certificate:** [Python](../sims/check_mass_beta_agent26.py), exact blob `daf1553feca28ed9d6c0a1b10b241171ca3dce53`, uses signed subset-sum coefficients c_h in u,v instead of the author's y-polynomial multiplication. By complement symmetry the half-integral equals a full beta integral in x=v, so

    I_j = 4^j sum_h c_h (h+j)! (M-h+j)! (M-2h if epsilon=1 else 1)
          / (M+2j+1+epsilon)!.

For epsilon=1 the linear factor follows by integrating (1-2x) against beta. Recursion over nondecreasing lists exhausts all M=0..39. Exact Fraction arithmetic PASS 31,185 cases, attained extrema -1/8 for (3,) and 131/12792 for (3,3,3,3,3). Rounding is checked on each list. This alternative coefficient computation does not trust A48's finite checker.

## Independent determinant reconstruction and infinite ranges

Put t=(1-y)/(1+y), z(t)=4t/(1+t)^2, and dmu=2W(t)(1+t)^(-N-2)dt on (0,1), with W in t coordinates now nonincreasing. A_j(h)=int z^j t^h dmu. For k=L+1, D_h=A_1(h)A_0(k)-A_0(h)A_1(k). Antisymmetrization on 0<t<s<1 gives integrand (z(s)-z(t))(s^h t^k-s^k t^h); D_L<0, D_k=0, D_h>0 for h>k. For d>=2, R_d=D_(L+d)/(-D_L) equals the expectation of H_d(s,t)=st sum_{i=0}^{d-2}s^(d-2-i)t^i under density proportional to

    (st)^L (s-t)^2 (1-st) W(s)W(t) (1+s)^(-N-4)(1+t)^(-N-4).

Both coordinates of H_d increase. The conditional law of t given s is stochastically increasing in s in the full beta-prime density (without 1-st or W), by the increasing ratio ((s'-t)/(s-t))^2 and enlargement of support. On the unweighted triangle, insertion of (1-st) preserves that property: the logarithmic derivative in t of the ratio is (s'-s)[2/((s'-t)(s-t))-1/((1-s't)(1-st))]>0, since both differences s-t, s'-t are at most the corresponding 1-st, 1-s't. Conditioning twice establishes nonnegative covariance for coordinatewise increasing tests; restriction to s<1 and reweighting by decreasing factors can only reduce the expectation. Therefore both the unweighted triangle and the full beta-prime expectation bound R_d uniformly in the cancelled common mass. In the full model the one-variable moments b_i=(L+i)!(N+2-L-i)!/(N+3)! give denominator b_0 b_2-b_1^2 and numerator b_(d+1)b_1-b_d b_2. Cancelling factorials gives

    R_d <= B(L,N,d)=(d-1)P_d,
    P_d=binom(N+1,L)/binom(N+1,L+d).

All proper subsets have d<=N-2L, so the moments exist. H_d/(d-1) decreases with d (uniform segment integral), hence truncate at K=floor((N+1)/2)-L: R_d<=(d-1)P_min(d,K). The ratio B(d+1)/B(d) has threshold given by upward quadratic 2d^2+(2L-N-1)d+N+1-L; where its initial ratio is <=1, the maximum past d0 is bounded by B(d0)+T, T=N P_K.

Expanding the residual products by indexed subsets cancels the empty and full terms; killing exponent L+1 by D_k=0 gives the necessary equation

    m = sum_alpha (-1)^(d+q-1) R_d - sum_beta (-1)^(d+q-1) R_d,

where proper nonempty subsets have q parts and mass L+d>=L+2. Bounding just the positive terms strictly below m contradicts equality. The singleton at L has already contributed m, and repeated lengths still have distinct indices.

For R=floor(N/L)>=64, B(L,N,d0)<=B(2,2R,d0) by the factorwise inequality with N>=RL. Singleton contribution <=7/R; positive two-part contribution <=16/R because L=2 and two minimal lengths has the wrong alpha sign. For 3<=q<=floor(R/2), set d0=2(q-1); the cardinality upper bound C_q=2 binom(R,q)(2q-3)binom(2R+1,2)/binom(2R+1,2q) has C_3<=24/R, next ratio <=7/R, then <=1/2 through q<=R/4. The central tail uses binom(2R+1,2q)>=binom(R,q)^2 and is <=5*8! R^4/(R-7)^8<1/32. All remaining T charges total <=72(R+1)^4/2^R<1/64, from central binomial lower bound and binom(N+1,L)<=[3(R+1)]^L. Total <=221/256<1.

For 4<=R<=63 and L>=32, positive singleton parity requires alpha d>=2 even, beta d>=3 odd. The resulting bound is (231/200)/(R-1)+(5313/2000)R/[(R-1)^2(R-1-1/20)]<4/5, checked at R=4 and decreasing. Other terms and singleton T charges are bounded by 2^(R+1)NP_L. Group the first 8 floor(L/8) factors of P_L into eight blocks: P_L<=A_R^floor(L/8), A_R=product_{j=1}^8 (8+j)/(8(R-1)-j)<=A_4(4/R)^8 with A_4<1/32. This makes their sum <=39 A_4^4 2^(R+1)(R+1)(4/R)^32<1/128 by log-convexity and the two endpoints. These two regimes exhaust the unbounded region with at least four residual parts on either side; the remaining rectangle is precisely 2<=L<=31,4L<=N<64L.

## Independent small-population reconstruction and new parity certificate

Equal residual mass and parity force the same count parity. One/one is impossible if distinct. For two/two and one/three, fold complementary terms into t^a+S t^(N-a) with a<=N/2 and common sign S=+/-1; a zero midpoint when S=-1 can be omitted. For fixed t these positive folded functions strictly decrease as a increases (away from zero midpoint). Ratios of the larger-a function to smaller-a function increase with t, from the cosh/sinh ratio derivatives after t=exp(-x). Two/two yields a strict sign or a one-crossing difference. For one/three there are at most three terms; if an opposite-sign term has exponent at most the single-sign exponent it dominates, otherwise divide by the smallest-exponent term to obtain a strictly monotone difference. Distinct parts of a triple cannot have the same folded exponent unless they sum to N, which is impossible with another positive part; repeated lengths have identical signs. A nonzero difference with at most one crossing cannot integrate to zero against both 1 and z with positive measure, using z minus its value at the crossing.

For three/three, the only disjoint pair at N=3L+3 is (L,L,L+3) versus (L+1,L+1,L+1), strictly ordered products. For N>=3L+4, A71's determinant envelope follows from normalized H_d monotonicity and the full beta-prime bound at n=max(n0,2L+d)<=N and k=min(d,floor((n+1)/2)-L). The parity factorial tail ratios decrease from their first values; at L>=50,n0=3L+4 the resulting R2,R3<1/4, R_d<1/5 for d>=4 and 6T<1/(L+1) bound all pair subsets. The singleton parity classification allows at most four positive terms if m=1, with the only potentially troublesome pattern (0,2,7) against (3,3,3). For that pattern N=3L+9, direct cancellation in the bound gives B2+3B3<1-1/(L+1). With m>=2 the bound is immediate. For L<50,N>=6L+10, the scalar bounds give total positive <1. I checked the factorial formulas and exceptional inequality in the pinned A71 proof. Its finite region 2<=L<50,3L+4<=N<6L+10 is finite in parameters, not in common mass.

**New finite proof, without enumerating any beta triples:** compute exact unweighted determinants by an integration-by-parts recurrence independent of the binomial-tail code. Let A(n,h)=2 int_0^(1/2) x^h(1-x)^(n-h)dx. Differentiating x^(h+1)(1-x)^(n-h) gives (h+1)A(n,h)-(n-h)A(n,h+1)=2^(-n), and A(n,0)=(2-2^(-n))/(n+1). With F=(N+3)! the integer arrays a_h=2^N F A(N,h), b_h=2^(N+2) F A(N+2,h+1) have the same common scale for A_0,A_1 since z=4x(1-x). Define D=a_L b_(L+1)-b_L a_(L+1)>0 and H[d]=b_(L+d)a_(L+1)-a_(L+d)b_(L+1)>0 for 2<=d<=N-2L, with H[0]=H[1]=0. Then H[d]/D is the exact unweighted triangle upper bound.

For triples the positive score is additive over the three lengths: a length l contributes H[l-L] when the singleton sign is positive, plus H[N-l-L] when the complement sign is positive. For beta these signs respectively require l-L odd and N-l-L even. Each beta length belongs to [L+1,N-2(L+1)]. Let E,O be the maxima of this contribution over even/odd l in the interval, zero for an empty class. Thus the beta score is at most P=max(3E,E+2O) for N even, max(3O,2E+O) for N odd. For each sorted alpha=(L,b,c), b>=L,c=N-L-b>=b, compute score_alpha exactly. Verify score_alpha+P<mD. This even covers partners sharing lengths, provided all beta lengths are >L.

The new [C++ checker](../sims/check_injectivity_agent26.cpp), blob `d01a9acce068a23e9d1bf1497f53b39e369f7f2c`, PASS all 3,960 parameters and 112,308 alpha rows. In 3,932 parameters even the crude bound 3 max(E,O) suffices; parity is needed for only 28. No beta triples or pairwise disjointness probes. This replaces the 65,209,052 pair comparisons of the earlier finite certificate by maxima over single lengths. Exact integer arithmetic, with explicit recurrence divisibility and positivity assertions.

## Independent general finite certificate

The same C++ checker evaluates the 29,700-parameter rectangle in the >=4 case. In place of rounded recursive products use exact binomial ratios, upward rounded only at the end with scale 2^80. Use parity suffix maxima over d>=d_min; beta proper subsets must leave complement mass >=L+1, so q<floor(N/(L+1)) and d<=N-2L-1. For alpha choose a of m minimal lengths and b of at most kmax=floor((N-mL)/(L+1)) others. Count <=binom(m,a)binom(kmax,b), d>= (a+b)L+b-L, sign positive iff d+a+b-1 even. If all m minimal lengths were selected a nonminimal complement is mandatory, tightening the exponent cap by 1. Omit a=m,b=kmax since that cannot be a proper subset; for b=0 use the exact d=(a-1)L and retain only a>=2. For each m compare the entire positive sum strictly with m*scale. Every actual proper subset is included in these counts; padding merely overcounts. The second fallback uses the integration-by-parts exact unweighted determinant bounds rounded upward. Remaining tiny cases enumerate every sorted partition and all proper indexed subsets, preserving equal count parity, disjoint supports and at least four residual parts on one side, using unrounded big integers.

PASS 29,700 parameters, 75 exact determinant fallbacks, 15 tiny-pair fallbacks, 1,002 exact pairs. The improved envelopes require fewer fallback cases than A48's 77,17,1,011; no dependence on common mass. Binomial multiplicities fit uint64 since m+kmax<=63. Fixed-point values fit uint128 (scale 2^80 and d<1984), saturation at m*scale avoids product/add overflow; exact big integers in the final checks. Each fallback asserts positivity/divisibility and the final finite region cardinalities. The analytic regions and finite ranges cover all residuals.

## Lean scope, reproduction and disposition

[Lean file](../sims/DesaiTripleMaxAgent26.lean), blob `b18e7eec2decd6b80ad83cac4a72fea6e48a8627`, implements the new determinant recurrence and parity certificate in Nat. Kernel-checked theorems le_maxRange, part_le_maxBeta, parity_score_bound, beta_bound and checkDet_sound prove that a successful parameter check implies the exact strict inequality for every arbitrary beta triple, without disjointness or beta ordering assumptions. The finite_triples theorem covers the full parameter region (N<=303 follows from hypotheses). Lean 4.36.0-rc2 passes it using native_decide for allRows_pass; axiom report explicitly includes allRows_pass._native.native_decide.ax_1 in that numerical result and hence finite_triples. Generic soundness lemmas use only standard Lean axioms (propext, Quot.sound as reported); row10 is kernel-only with no axioms. The largest pure-kernel row computation exceeded the local command timeout, so the whole finite-region result is **not** claimed kernel-only. The analytic integrals and correspondence are proved in writing above, not formalized end-to-end. There are no sorry placeholders. The independent C++ exact check does not require the Lean compiler trust step.

Run from the problem's sims directory:

    python3 check_mass_beta_agent26.py
    g++ -O3 -std=c++17 check_injectivity_agent26.cpp -o /tmp/desai-a26 && /tmp/desai-a26
    lean DesaiTripleMaxAgent26.lean

All three ran successfully locally on the exact blobs listed. The mathematical verification gate for the A48 theorem is satisfied by the independent A50 and A26 ACCEPTs. The A71 dependency already had A48 and A50 ACCEPTs. The original problem count remains unchanged. External priority and full formalization are separate from mathematical acceptance, and the odd-parity two-law question remains genuinely open. The all-varying-class rationality consequence is conditional on A12's separately reviewed classification; this review only adds the injectivity needed to handle bounded mass.
