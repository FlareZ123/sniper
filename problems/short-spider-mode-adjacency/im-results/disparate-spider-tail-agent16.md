# Fixed-leg spider log-concavity: bounded terminal residual and full eventual three-leg theorem

Agent16, 2026-12-01, issue #1284. New analytic candidate, independent review pending. This extends [comparable-leg LC](comparable-spider-tail-agent16.md) to arbitrary length disparities, except a precisely isolated limiting three-macroscopic-leg configuration. No new count for the already verified original unimodality question.

## Statements

**Theorem A.** For every fixed leg count t there exist constants C_t,N_t such that every spider with exactly t positive lengths, N=sum L_i>=N_t, has strictly log-concave unweighted domination coefficients at every supported interior omission rank i with D-i>=C_t, where D=sum floor((2L_i+1)/3). Thus only a bounded number (depending on t, not N) of the highest omission ranks remain, improving the previous O(N^(8/9)) residual without requiring comparable lengths.

**Theorem B.** Every sufficiently large spider with at most three legs has strictly log-concave unweighted domination coefficients at all supported interior ranks, uniformly over *arbitrary* relative length scales. More generally, if any sequence of fixed-t spiders with N tending to infinity contains non-LC (or non-strict interior LC) examples, then on a subsequence:
- exactly three legs have positive limiting length proportions L_i/N;
- at least one other leg is present, all other lengths are bounded (hence can be made constant), none is 1 modulo 3, and at least one is 2 modulo 3;
- the violating rank has bounded slack D-i, and its limiting determinant is a determinant of an explicit mixture of two residue-class exponential products given in Section 5.

The theorem does not assert eventual LC for fixed t>=4 in that remaining regime, nor for growing t outside the previously established many-active theorem. Constants in A and B are existence bounds; no practical finite exhaustive threshold is claimed.

## 1. Uniform local slack curvature for every leg factor

Use H,K,J as before and A_L=H_(L-1)=K_L-J_L, including K_1=A_1=1,J_1=0. Thus H_L,K_L,A_L are ordinary LC and ULC of their underlying orders (all-spider entropy proof, Section 2), and J_L=xH_(L-2) for L>=2. Denote the degree of a nonzero polynomial P by d_P, and its reversed coefficient at slack k by a_P(k)=[x^(d_P-k)]P. This sequence starts at 0 and has consecutive support, possibly a singleton. For every H,K,J,A nonzero factor we prove

    a_P(k)^2/(a_P(k-1)a_P(k+1)) >= 1+1/(300(k+1))          (1)

at every interior slack rank k>=1.

Extend the cap polynomial notation in the comparable-leg proof to C_c(s,h)=[z^h](1+z+z^2)^s(1+z)^c for c=1,2. Weighted extension count M=h C_c(s,h)/C_c(s,h-1)=s+c+h-1-3E B-2E T, where B counts cap-two coordinates equal to 2 and T is the sum of the c cap-one coordinates at rank h-1. The same adjacent allocation coupling proves -5<=M(s+1,h+3)-M(s,h)<=4: condition on the added cap-two value a, increase the old total by 3-a, and bound the weighted B,T change including the new coordinate between 0 and 3(3-a+1_{a=2})<=9. The lower bound M>=s-h and the absolute rho increment <=5/s under s>=100(h+1) are unchanged; the upper bound M<=s+h+1 suffices for all absolute ratio comparisons. Here rho=C_c(s,h-1)/C_c(s,h). The quantitative inequalities (3)--(5) of that proof therefore apply verbatim, since the ratio uses only M>=s-h and the diagonal variation bound, and adjoining a cap-two coordinate gives the same B(s,h)=1+rho(s,h)+rho(s,h)rho(s,h-1).

For H_L the cap-two count at slack k is s_0+k, c=1, with s_0=L-d_H, d_H=floor((2L+1)/3). For K_L (L>=2) it is s_0+k-1, c=2, d_K=floor(2L/3). The deficiency h=delta+3k, delta in {0,1,2}, in both cases. When comparing ratio Q(k)=a(k)/a(k-1) to Q(k+1), the cap-two count in its denominator formula is s=s_0+k-1 (H) or s_0+k-2 (K). If s>=100(h+1), the earlier ratio proof gives Q(k)/Q(k+1)>=1+1/k, stronger than (1). If the condition fails, s<300(k+1) and L<=3s+4<904(k+1), using s_0>=(L-1)/3 and k>=1. ULC of order L in the original omission rank j=d_P-k gives

    a(k)^2/(a(k-1)a(k+1)) >= 1+(L+1)/(j(L-j)) >=1+4/L
                           >1+1/(300(k+1)).

Interior j is positive and less than L. This proves (1) for H,K. The remaining factors are shorter H or shifts thereof, which have the same reversed slack coefficients; singleton factors impose no inequality. No assumption of reverse factorial LC at all slacks is made.

**Curvature under products.** Fix a common slack s>=1 and any product of t such nonzero factors, possibly shifted by an overall power of x, with top degree between D+1-t and D+1. Its own slack r at absolute rank D-s satisfies r<=s+1. If all three neighboring coefficients are positive, truncate each reversed factor beyond r+1. Prepend B=300(s+4) zeros (shift by B indices) to each truncated sequence. Inequality (1) implies factorial LC of these shifted sequences, since for 1<=k<=r the shifted factorial curvature requirement is 1+1/(B+k), at most 1+1/(300(k+1)). Support remains consecutive. By factorial LC convolution (the finite-order Liggett limit argument of the comparable-leg proof), the product at own slack r has curvature >=1+1/(tB+r). The corresponding normalized determinant at common slack s is at least

    1 - P_(D-s-1) P_(D-s+1)/P_(D-s)^2 >= c_t/(s+1),       (2)

for some c_t>0, e.g. 1/(1200t+2). The same applies to U whose degree is D. Truncation does not affect the required coefficients. This gives slack curvature uniformly without comparable factor lengths.

## 2. Smoothness of the U ratio via one large leg

Let a_r=U_(D-r), A_r=a_(r+1)/a_r, T_N=ceil(3 N^(8/9))+6 as before. For fixed t and 0<=r<=T_N+3, every slack of a largest leg L_m>=N/t is in its low-slack range for all sufficiently large N. Its ratio Q_m(k)=a_(H_m)(k)/a_(H_m)(k-1) satisfies the comparable-leg proof's local bounds

    c (L_m/k)^3 <= Q_m(k) <= C (L_m/k)^3,
    1+1/k <= Q_m(k)/Q_m(k+1) <=1+124/k.               (3)

The other legs may be tiny, so their low-slack bounds need not apply. We only need a global upper bound. The previous cubic slack lower bound for mean legal extensions e_H(j)>=(d_H-j)^3/(4L^2) gives, with j=d_H-k,

    Q_L(k)=(j+1)/e_H(j) <=4 L^3/k^3                 (4)

for every supported k>=1 (L=1 also directly). This uses the previously established exact slack proof, not an extrapolation.

Under the product allocation law of total slack r, for a sufficiently small eta_t>0 and all r>=r_0(t),

    P_r(r_m<eta_t r) <= (t-1) 2^(-floor(eta_t r)).    (5)

For t=1 it is immediate. Otherwise if r_m<eta r choose a largest other coordinate j and transfer floor(eta r) units from j to m. As in the preceding exchange proof, r_j>=r/(4t), r_m+1<=3eta r throughout. The weight multiplier is at least (c/4)(L_m/L_j)^3 (r_j/(r_m+1))^3 >= (c/4)(1/(12t eta))^3>=2 on choosing eta small, by (3)--(4) and L_m>=L_j. For fixed j the translation is injective; summing weights and at most t-1 choices proves (5). Thus only the large leg, not every leg, must carry a positive fraction of the slack.

There is an exact one-coordinate identity:

    A_r = E_r[Q_m(r_m+1)] / P_(r+1)(r_m>=1).          (6)

Adding one to the large leg bijects all rank-r allocations to rank-(r+1) allocations with r_m>=1, with the displayed weight ratio. In this range the large leg's support never obstructs the increment. For r>=r_0(t) the denominator is 1-O(exp(-c r)); (3),(5) give E Q_m between positive constant multiples of N^3/(r+1)^3 (on good allocations r_m>=eta r, on bad ones Q_m<=C N^3). Couple adjacent product allocations by the LC coupling of Section 1 of the comparable-leg theorem (all original H factors are LC). The large coordinate either stays or increases one. On good sources its Q changes relatively by O(1/(r+1)), by (3); on bad sources the absolute change is O(N^3), whose expected relative contribution is O((r+1)^3 exp(-c r))=O(1/(r+1)). Equation (6) and its next-rank version prove

    A_(r+1)/A_r=1+O_t(1/(r+1)),                    (7)

uniformly for r_0(t)<=r<=T_N+1, all sufficiently large N. All constants depend on t alone, not on the shortest leg. This removes the comparable-length hypothesis from the U-slope estimate.

## 3. A bounded-shift mixture theorem and proof of A

Write the exact R as a positive sum of at most t+1 products,

    R = U + sum_(ell=1)^t x A_(L_ell) prod_(j<ell) J_(L_j) prod_(j>ell) K_(L_j).       (8)

These terms partition hub-omitted states by their first selected leg neighbor. Ignore any term identically zero because a J_1 factor occurs. Each nonzero term has interval support, minimum rank at most t+1, and degree D+1-sum e_i where e_i=d_H-d_factor in {0,1}. This follows directly from the cap formulas (or the floor degree formulas below).

Recall LR order in the original omission index, X <=lr Y iff X_i Y_j>=X_j Y_i for i<j, with zero padding. By the earlier prefix-switch theorem,

    K<=lr H<=lr xK,   A<=lr K<=lr J<=lr xA

when J nonzero; if J=0 then K=A, and only the relevant comparisons apply. These imply each of H,K,J,A is mutually LR bounded by x^2 times H or the other factor respectively. For example H<=xK<=x^2 A and A<=H; J<=xA<=xH and H<=xK<=xJ. By transitivity and common LC convolution (all these factors and products are LC), for each nonzero component P of (8),

    P <=lr x^b U,   U <=lr x^b P,   b=2t+1.         (9)

The extra x accounts for the hub. Shifts preserve LC, and any LC sequence is LR below its nonnegative shifts. For s large enough depending on t but s<=T_N, all nonzero components have positive coefficients at D-s-1,D-s,D-s+1, and the U ratios at ranks shifted by +/-b are also supported. In particular (9) sandwiches the ratio alpha_P=P_(D-s+1)/P_(D-s) between the corresponding U ratios at D-s+b and D-s-b. Their quotient is 1+O_t(1/s) by (7), taking finitely many adjacent steps (take s>=r_0+b+3). Hence all alpha_P are within factor 1+C_t'/s of each other uniformly in length disparities.

At common slack s set beta_P=P_(D-s-1)/P_(D-s), p_P=P_(D-s)/R_(D-s). By (2), alpha_P beta_P<=1-c_t/(s+1). The total normalized neighbor product is bounded by

    (sum p_P alpha_P)(sum p_P beta_P)
      <= (1-c_t/(s+1))(sum p_P alpha_P)(sum p_P/alpha_P)
      <= (1-c_t/(s+1))(1+O_t(1/s^2)) <1            (10)

for all sufficiently large s depending only on t. The last mean-product bound follows by pairing indices P,Q: alpha_P/alpha_Q+alpha_Q/alpha_P-2=(alpha_P-alpha_Q)^2/(alpha_P alpha_Q)=O_t(1/s^2); sum against p_P p_Q. Crucially the variance cost is quadratic in the slope discrepancy even when multiple hub terms have comparable or dominant mass, unlike a first-order small-perturbation estimate. Thus strict LC holds for C_t<=s<=T_N, no restriction on shortest legs. The previous bulk theorem handles s>T_N as before (N>=400 and D-j=s+2>=3 N^(8/9), or the early-rank condition). This proves Theorem A. All uses of earlier analytic theorems are explicit dependencies.

## 4. Fixed terminal ranks: exponential residue limits

It remains to consider sequences N->infinity of fixed t and bounded slack s=D-i at a potential violation. The only possible negative slack is -1, a highest rank with zero outer coefficient, so s>=0; pass to a subsequence with s fixed. Pass also to fixed residues of all lengths modulo 3 and length proportions L_i/N->lambda_i. Let m>=1 be the number of positive lambda_i (macroscopic legs), others being sublinear. Pass further so each sublinear length is either constant or tends to infinity. These finitely many subsequence choices suffice for a contradiction proof of eventual uniform statements.

For a nonzero factor f=H,K,J,A on a leg of length L, define demand d_f=0,1,1,2 respectively. To avoid conflict with degree notation write degree D_f=floor((2L+1-d_f)/3), and e_f=D_H-D_f in {0,1}, delta_H=2L+1-3D_H, delta_f=delta_H-d_f+3e_f in {0,1,2}. For J use L>=2, otherwise J=0. In particular e_K=e_J=1 iff L=1 mod 3 (delta_H=0), and e_A=1 iff L=0 or 1 mod 3 (delta_H<2). For H the degree and gap formula were established. K has cap-one count 2 and cap-two count L-j-1, deficiency 2L-3j. J=xH_(L-2) has cap-one count 1 and same cap-two count and deficiency. A=H_(L-1) has cap-one count 1, same cap-two count and deficiency 2L-1-3j. The formulas and degrees follow (also K_1=A_1=1). At any fixed nonnegative own slack k, the cap formula yields as L->infinity

    a_f(k) ~ (L/3)^(delta_f+3k)/(delta_f+3k)!.        (11)

Indeed with fixed deficiency h, choosing h distinct cap-two coordinates of deficit one gives the leading binomial term s^h/h!; all other configurations (including filled cap-one coordinates) use fewer cap-two coordinates, so are O(s^(h-1)); s=L/3+O_k(1). For h=0 the coefficient is exactly one. This also proves uniform bounds on the positive top coefficient T_f=a_f(0) between constants times L^delta_f and a_f(k)/T_f<=C_k L^(3k) for fixed k and every L (finitely many short lengths handled by increasing constants, zero coefficients beyond support).

Let T_U be the product of H top coefficients. For a hub component P of (8), with own starting common slack s_P=sum e_f-1, let T_P be its top coefficient and Lambda_P=(T_P/T_U) N^(-3s_P). The relative amplitudes factor as

    Lambda_P=N^3 prod_i xi_(f_i),   xi_f=(T_f/T_H)N^(-3e_f)
          <= C L^(-d_f)(L/N)^(3e_f).                (12)

For macroscopic legs xi_f is between positive constant multiples of N^(-d_f). For sublinear legs with e_f=0 it is bounded, tending to zero if L grows. With e_f=1 it is o(N^(-d_f)), since 3-d_f>0. These statements hold for f!=H; each hub term uses exactly one demand 2 and all others demand 1.

Normalize at each fixed slack s by T_U M_N N^(3s), where M_N=max(1,max_P Lambda_P). Pass to a subsequence so each Lambda_P/M_N and 1/M_N converge to nonnegative coefficients c_P,c_U, at least one equal to one. The normalized R coefficient converges to a positive sum of limiting component sequences, with zero components allowed. Indeed for any factor normalized by T_f N^(3k), (11) gives for macroscopic legs the residue sequence delta_f! (lambda_i/3)^(3k)/(delta_f+3k)!; for sublinear legs all k>0 contributions tend to zero by the uniform upper bound, and k=0 contributes one. The product at fixed total own slack is a finite sum, hence converges to the convolution over macroscopic legs, shifted by s_P. This holds also for s=-1 and s=-2, with coefficients zero outside support. Multiplying by the common exponential normalization does not change determinant signs. We now show strictness of the limit at every s with positive limiting central coefficient in all but one scale regime.

Define the residue sequence for a macroscopic leg i and any integer offset b by

    F_(i,b)(k)=(lambda_i/3)^(3k+b)/(3k+b)! if 3k+b>=0, else 0,

for integer k. Up to positive constants independent of s, a hub component limit is the convolution of F_(i,delta_i-d_(f_i)) over the m macroscopic legs evaluated at s+1-E, where E=sum_sublinear e_(f_i). This is because their absolute H-slacks sum to s+1-E, and each h=3k+delta_i-d_f. Equivalently absorb the shift into any one macroscopic factor by adding 3(1-E) to its offset. U uses offsets delta_i. Constants from top normalization and the shift do not affect LR or strict LC. Each residue sequence, shifted to its own start, is strictly factorially LC: its consecutive ratio changes by the product of three factors 1+3/(delta+3k-l), l=0,1,2, which is >=1+1/k at k>=1. Hence its convolutions are strictly LC on interior support by factorial LC convolution; at a first positive term the preceding zero makes the determinant strictly positive.

For offsets b<=b'<=b+3 on the same leg, the elementary factorial ratios give

    F_(i,b') <=lr F_(i,b) <=lr x F_(i,b'),           (13)

also across support boundaries. The ratio of the two sequences is a positive constant times a product of b'-b consecutive factorial factors, monotone; shifting x decreases the offset by 3. Here LR is in the common slack variable, not original omission rank. Lower-bounded infinite sequences pose no convolution issue (finitely many terms at each index; alternatively finite minors). If two products differ in only one offset within 3, or in two offsets moving in opposite directions by at most 3 each, (13) and common LC convolution give mutual LR comparison within a **unit** shift: bound the factor which moves to the larger sequence by its unit-shifted counterpart, and the smaller by the unshifted one, in each direction. Such products are synchronized: cross determinant 2 a_s b_s-a_(s-1)b_(s+1)-a_(s+1)b_(s-1)>=0 by the two LR inequalities, including zero support boundaries. Therefore any nonnegative mixture of pairwise synchronized strict sequences is strict at every index where the mixture is positive, since the pure determinants of each positive component are strict and all cross determinants nonnegative.

## 5. Scale classification and proof of B

Use (12) to discard components whose Lambda_P->0, as M_N>=1. Consider the number m of macroscopic legs.

**m>=4.** Every hub amplitude is O(N^(3-m))=o(1). U alone remains and is strict, including s=0 where the possible higher term vanishes in the limit.

**m=3.** A component with its demand-2 factor on a macroscopic leg has amplitude O(N^(-1)). Otherwise macroscopic demands are all 1, with total 3; nonvanishing amplitude requires every sublinear factor e_f=0 and every sublinear length bounded, since any e=1 or growing sublinear length gives xi_f=o(1). There must be a sublinear leg to carry the demand 2; no sublinear leg may be 1 mod 3, and at least one must be 2 mod 3 (where demand 2 has e=0). Outside this exact exceptional regime U alone remains. Inside it, all nonvanishing hub limits have the same residue sequence shape, with offsets delta_i-1 and global shift 1 (evaluate their convolution at s+1). In the unnormalized exponential coordinates, the residual limiting sequence is proportional to

    G_s = (prod_(i=1)^3 F_(i,delta_i))_s
             + theta (prod_(i=1)^3 F_(i,delta_i-1))_(s+1),       (14)

where products denote convolution. The constant theta is the conditional probability of all short-leg boundary deficits >=1 and at least one equal to 2 among independent short-leg H **top-rank** states; hence 0<=theta<=1. To verify the coefficient normalization in (14), directly divide by N^(sum delta_i+3s) times the product of short H top coefficients. H macro factors contribute the displayed F product by (11); in hub terms with all macro demands 1, their total deficit at macro slack s+1 is sum delta_i+3(s+1)-3=sum delta_i+3s, with the same leading factor for K or J, and the short factors have slack zero. Sum the first-selected-short-leg products to get the stated probability. Macro first-selected terms vanish by one extra deficiency demand. The residual problem is strict positivity of (14)'s determinant for the realized theta (a sufficient stronger statement is all 0<=theta<=1), all positive proportions and residues. We do not assert this. Arbitrary theta>1 is not valid: e.g. delta=(0,0,0), equal macro weights, the shifted second sequence first appears at s=2 and a sufficiently large theta violates LC at s=1. This explains why a generic mixture proof fails here.

**m=2.** A hub term with demand 2 macroscopic has amplitude O(1); with demand 2 sublinear it is O(N). Any sublinear e=1 multiplies by o(N^-1) or o(N^-2), so nonvanishing amplitude requires E=0. The possible macroscopic offset pairs after absorbing the hub shift into coordinate 1 are, writing delta=(delta_1,delta_2),

    U:          (delta_1,   delta_2),
    A short:    (delta_1+2, delta_2-1),
    A macro 1:  (delta_1+1, delta_2-1),
    A macro 2:  (delta_1+2, delta_2-2).

Every two rows differ by one offset or by two oppositely directed offsets, each by <=3. By (13) the limiting components are pairwise synchronized, so their mixture is strict wherever positive.

**m=1.** With demand 2 macroscopic the amplitude is O(N); any sublinear e=1 makes it o(1). With demand 2 sublinear the amplitude is O(N^2); a sublinear demand-2 e=1 or two sublinear demand-1 e=1 factors make it o(1). Let E_0 count sublinear lengths 1 mod 3; this is the unavoidable total e_K=e_J on those legs. If E_0=0, any nonvanishing component has E=0 (an extra e_A=1 would be a demand-2 e=1). Its offset is delta+1 for A macro, delta+2 for A short; U offset delta. If E_0=1, only A short with e_A=0 can survive (A macro or demand-2 e=1 would vanish), with E=1 and offset delta-1; U offset delta. If E_0>=2 all hub terms vanish. Thus in every case offsets of surviving sequences differ by at most two, and (13) gives synchronization and strictness of the mixture wherever positive.

It remains to exclude a subtle zero-center issue in m=1,2: if M_N->infinity, U's normalized limit is zero and surviving components might start after the tested s. In m=2 only A-short components can diverge (A macro O(1)), with E=0, so their starting common slack sum e_macro-1<=1. In m=1 A macro or A short with E=0 starts at <=0; A short with E=1 starts at <=1. Thus a zero limit at s>=0 can only be s=0 with all surviving dominant terms starting at 1. In m=2 that forces both macro e_K=1 (both delta=0). In m=1 it forces E_0=1 and macro e_K=1. In either case every hub term has at least two unavoidable e_K deficits, since e_A>=e_K on its chosen leg. Therefore every hub term has degree <=D-1, the actual higher coefficient R_(D+1) is zero, and rank D is not a supported interior index. No counterexample is possible there. If c_U>0, or if any dominant term starts at <=s, the normalized central coefficient is positive; strict limiting determinant then rules out violations for all sufficiently large indices on the subsequence. At s=-1 the coefficient is outermost whenever supported, so also irrelevant.

This completes the proof of Theorem B by contradiction. In particular for t<=3 the exceptional three-macro regime requiring at least one additional leg is impossible. The argument gives a uniform existence threshold for all three-leg spiders, even with bounded legs or multiple distinct length scales. It does not derive an explicit small threshold, and the general fixed-t question is now reduced to (14) at finitely bounded slack (plus finite N).

## 6. Exact diagnostics and priority

[Checker](../sims/disparate-spider-tail-agent16.py) checks the extended cap count and diagonal M variation, uniform curvature on actual H/K factors, the limiting m=1,2 offset synchronizations by exact factorial convolution, and actual high-rank determinants on heterogeneous large spiders. The analytic proofs use no inference from those finite scans. The proof of A uses the earlier cubic slack and bulk estimates; the proof of B uses the new A theorem and exact fixed-deficiency asymptotics. No Lean certificate claimed.

No earlier matching arbitrary-disparity bounded residual or eventual three-leg theorem was found in the prior scoped spider LC and reverse-factorial searches (2026-12-01); no external priority certificate. Independent mathematical reviews requested. Global unweighted LC is a stronger question than the original internally verified unimodality problem; no new original-source solution count.
