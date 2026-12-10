# Sharp near-resonance dense-cloud profile and linear localization obstruction

Agent 109, 2026-12-10, #4265. Author-level companion to [Separated dense clouds](separated-dense-clouds-agent109.md), pinned blob dd049f1ed8d16de2f2cdb1d07f6f489e6e055167. Independent review and external priority pending; no new original-problem count.

## 1. Statements

Retain the integer-N cloud dictionary and width-relative anchor hypothesis of the preceding theorem, with d>=2, N>=2 integer, alpha=2N, s>0, 1/tau=1/p+s/d, beta=d/p. The clouds have capacities m_j>=1, total n=sum m_j, and S_j=sum_i sqrt(w_i^2+|b_i-c_j|^2) within each. Distances of anchors are >=L0 max(S_j,S_k). For lower-bound suprema a capacity may be unused and at most m_j atoms may be taken in cloud j.

Fix K>=0 integer with beta_*=alpha+K<d, and vary beta in a sufficiently small fixed neighborhood, beta!=beta_*. Put delta=|beta-beta_*|. Uniformly in n, widths, centers, coefficients and delta, the new bound is

    ||F||_B <= C [(sum m_j^d)^(s/d)+(n/delta)^(s/d)] ||F||_p.    (1)

Here F in Lp may depend on intercloud cancellation. If D>0 in |b_i-c_j|<=D w_i, the factor in (1) is sharp for every capacity list with n>=n0(d,N,p_*,s,K,D); n0 is a fixed threshold independent of delta and the list. This includes odd K, unlike the strictly co-centered case. In fact for every real N>1 a single positive parameter ray of widths and centers has exact minimum nonzero Lp count max(1,floor(beta-alpha)+2), and at integer K divergence at exactly K+2 atoms. For every D>0 the globally minimal odd-resonance count is therefore attained within one width-relative anchor. If D=0 and K even the same statement holds. If D=0 and K odd, the sharper upper is

    ||F||_B <= C [(sum m_j^d)^(s/d)+(g/delta)^(s/d)] ||F||_p,    (2)

where g is the number of clouds. The factor in (2) is sharp for g>=K+2 and n>=n0; with g=1 the resonance term is absent by A71's co-centered theorem. No general minimal count at small g is asserted.

Separately, for *every real N>1* and p>1 (including resonant p), the linear sum-radius separation scale is optimal for uniform norm recovery of dense clouds: for all sufficiently large m there are real co-centered sums G_m with <=m positive widths as close to 1 as desired, G_m in W^{1,p}, such that

    ||G_m||_p>0,    ||grad G_m||_p <= C m^-1 ||G_m||_p,          (3)
    ||G_m||_(Lp(B(0,r_m)))/||G_m||_p -> 0 if r_m=o(m).

Consequently for any separation sequence D_m=o(m),

    ||G_m-G_m(.-D_m e_1)||_p/||G_m||_p <= C D_m/m -> 0.         (4)

Thus no size-uniform global Lp recovery of individual dense cloud norms is possible under a general separation threshold sublinear in the sum of widths, even with arbitrarily large separation relative to each width and with both clouds separately Lp. This is a sharp obstruction to recovery/localization strategies, not a counterexample to the Bernstein inequality.

## 2. Uniform cloud upper near resonance

All constants in Sections 2,4,5 of the previous separated-cloud proof can be made uniform for p in a compact neighborhood of p_*=d/beta_*: choose the radial observation exponent b once with 1<b<min p; choose B and the finite derivative order once. The exponent beta-d is uniformly negative; in fractional-source recovery h=d-alpha is a fixed positive integer. The exterior estimate, multipole annihilation, norming tests and Schur absorption therefore have uniform constants, with a single fixed large A and L0. In particular with u_j=||G_j||_(Lp(B(c_j,r_j/4))) we still have (sum u_j^p)^(1/p)<=C||F||_p, and ||T||_p<=C||F||_p for the exterior total T. The local cutoff observations U_t of that proof satisfy sum_(t<=T_j) U_t^p<=C u_j^p uniformly.

On each single cloud the radial pole budget sum D_t<=Cm is unchanged. Central active levels and a fixed number of neighboring inactive endpoint layers still have sum M_Q^d<=C m^d, hence synthesis costs C m^s u, uniformly in delta. On each deep inactive interval, isolate the single possible slow exponent l_*=-beta_* in the exact Laurent expansion of the cloud about its anchor. Every other normalized exponent l+beta has absolute value >=c>0 uniformly. The endpoint angular coefficient bound of the previous proof (no degree loss on inactive levels) gives the same complex geometric decay (7) for the *fast* remainder with exponent c/2 instead of delta/2. Its ell^p and ell^tau derivative mass cost is respectively C u and C m^(s/d)u, using O(m) endpoints and the uniform ell^p observation bound. Infinite lower endpoint has no near atoms; the top endpoint remains the artificial finite truncation T_j.

Pay for the slow mode using actual Lp shell mass, not its largest endpoint coefficient. For a fixed inactive interval write its slow angular function as v(omega), independent of scale. On A_t={t<=|x-c|<2t},

    a_t=||v(omega) |x-c|^-beta_*||_(Lp(A_t))
        =(integral_1^2 x^(p(beta-beta_*)) dx/x)^(1/p)
             ||v||_(Lp(S)) t^(beta-beta_*).

This is exactly geometric in the dyadic index. The union of these full annuli is within B(c,2T_j), and disjoint for different indices. In the deep intervals the expansions converge on the full annulus, and the fast mass bounds hold there by the same angular extrapolation. Thus sum a_t^p<=C u^p by the actual shell Lp mass of G and the fast errors. At assigned Whitney cubes the slow mode has derivative bound C ell_Q^-|nu| a_t: when a near atom exists, the normalized cube stays away from the anchor, and the angular function is a fixed-degree polynomial on the sphere times the fixed homogeneous weight (finite-dimensional norm equivalence). If no near atoms exist there is no negative exponent. These arguments are uniform because K is fixed.

For a geometric sequence on a finite or one-sided infinite interval with ratio 2^(+/-delta), ell^tau/ell^p<=C delta^(-(1/tau-1/p)). To see this reverse the finite sequence if necessary, factor its peak, and use the explicit geometric sum; the numerator factors (1-2^(-delta tau L))^(1/tau)/(1-2^(-delta p L))^(1/p) are <=1, and the denominator ratio has order delta^(-s/d). A nonzero increasing sequence on an infinite interval in its increasing direction cannot have finite ell^p mass. Apply this bound on O(m) intervals and Holder across them. Slow mass costs C(m/delta)^(s/d)u. Together with the central and fast terms, variable-degree synthesis gives

    ||C_G||_B <= C [m^s+(m/delta)^(s/d)]u.                       (5)

When D=0 and K odd, the radial expansion has only even powers in both strings; there is no slow mode, so (5) improves to C m^s u. The difference-norm synthesis constants of the earlier proof are uniform in this neighborhood: s-d(1/tau-1)_+ is bounded below, derivative order fixed >s, and tau stays in a compact positive range.

For the total exterior T, Section 6 of the previous proof uses nonidentical signed smooth source profiles and the compact-source observation (15), with positive fixed margins in q,z (choose q,z once near beta_*). All molecule estimates remain uniform. For the compressed compact geometry use moment order K (rather than floor gamma); the Taylor remainder exponent K+1-gamma stays bounded below. For a moment sequence with exponent lambda=gamma-l, take its maximal endpoint value M and repeat it min(L,ceil(1/|lambda|)) times, where L is the interval length (possibly infinity). Its full tau-power sum is bounded by a constant times this many copies of M^tau, and at least that many actual entries are >=M/2. There are O(g) sequences, all |lambda|>=delta. The resulting multiset of peaks has size O(g/delta). At any threshold the number of peaks exceeding it is controlled by the weak ell^p observation B_Q and the strong ell^q observation E_Q in (15) at a constant multiple of that threshold, because every counted peak copy corresponds to a distinct large original entry and the observations have bounded multiplicity. For a multiset of size M0, integrating this distribution bound, or decreasing rearrangement, gives

    sum peaks^tau <= C M0^(1-tau/p)||T||_p^tau
                   + C M0^(1-tau/q) sum_j u_j^q raised to (tau/q).

With M0=O(g/delta), finite sequence Holder bounds the second term by C(g/delta)^(1-tau/p) (sum u_j^p)^(tau/p), since q<p and delta<=1. This is exactly A46's peak compression [separated-variable-widths-agent46.md](separated-variable-widths-agent46.md), Sec.7, applied to the already proved signed-profile observations. Bad cells and fast remainders cost only O(g) observations and uniform geometric sums. Hence

    ||T||_B <= C (g/delta)^(s/d) ||F||_p.                        (6)

Disjoint compact-core synthesis and critical Holder on (5) give (1), because sum (m_j/delta)=n/delta. In the D=0 odd case use the improved core bound and (6) to obtain (2). All constants, including the separation threshold, are independent of delta. This proves the claimed upper bounds.

## 3. Exact parameter-ray threshold and width-relative resonance witnesses

A sharper construction than the difference of two (K+1)-atom groups works on a *single ray in the parameter space*. This section is valid for all real N>1. Fix w=1 and a nonzero vector v with |v|<=D, for any D>0. For t>0 put

    Q_t(x)=(t^2+|x-tv|^2)^(-N)=t^-alpha Q_1(x/t).

All atoms have width-relative anchor 0, even as t varies arbitrarily. On x=r omega their exact convergent exterior expansion is

    Q_t(r omega)=r^-alpha sum_(l>=0) P_l(omega) (t/r)^l,

where P_l is a polynomial in v dot omega of degree exactly l, leading coefficient 2^l (N)_l/l!, obtained by expanding (1-2 z(v dot omega)+z^2(1+|v|^2))^-N. Since d>=2, v dot omega ranges over a nondegenerate interval, so every P_l is nonzero. Thus the first nonzero homogeneous tail order of a sum at distinct positive t_i is precisely the first nonzero ordinary moment sum a_i t_i^l. Vandermonde gives order <=n-1 for every nonzero n-atom sum, and divided differences attain it. In this parameter-ray dictionary the exact minimum nonzero Lp atom count is max(1,floor(beta-alpha)+2), including gamma<0 and resonances. The integrability equivalence follows from the uniform exterior expansion and a cone where the first angular coefficient is nonzero. No coefficient or spacing conditions are imposed.

Take fixed positive near nodes t_i=i+1, 0<=i<=K, and their divided-difference weights u_i=1/prod_(j!=i)(t_i-t_j). By the leading coefficient of Lagrange interpolation, sum u_i t_i^l=0 for l<K and =1 for l=K. The corresponding base G has leading multipole H(x)=|x|^-beta_* P_K(x/|x|), and |G(x)|<=C(1+|x|)^-beta_*. As beta_*<d, H is locally integrable and nonzero. Its Fourier transform is smooth away from zero and nonzero on an open portion of the annulus: indeed each coefficient H_K is a finite linear combination of derivatives of Riesz kernels |x|^(-alpha-2k), 2k<=K, with alpha+2k<d. Their transforms combine to |xi|^(alpha+K-d) times a polynomial angular function, which cannot vanish identically (otherwise the transform would be supported at zero and H would be a polynomial, contradicting its negative homogeneous degree). A nonzero real-analytic angular function cannot vanish on an open annular region. Thus phi*H is nonzero; on some compact E of positive measure its modulus is bounded below.

For t->infinity, t^beta_* G(t x)->H(x) away from zero and is dominated by C |x|^-beta_* for t>=1. Schwartz convolution gives uniform convergence on compact y of t^beta_* phi_t*G(t y) to phi*H(y) by dominated convergence (split a small ball about zero and a large complement uniformly). Hence for t>=T fixed, its modulus on a suitably smaller E is bounded below. On the side beta=beta_*-delta, G itself is Lp with ||G||_p<=C delta^-1/p by the radial tail integral. For dyadic T<=t<=exp(1/delta), the critical weighted block is >=c t^-delta, uniformly bounded below there, since d/tau-s=beta. There are Theta(1/delta) such levels, yielding quotient >=c delta^-s/d with K+1 atoms.

For beta>=beta_* add exactly one far ray node L>2(K+1), with weights

    a_i=L u_i/(L-t_i) (near),
    a_far=-L/prod_(i=0)^K (L-t_i).

These are -L times the divided-difference weights on the K+2 nodes, so sum a_i t_i^l + a_far L^l=0 for 0<=l<=K. The near moments M_l=-a_far L^l obey |M_l|<=C L^(l-K), and M_K->1. Near coefficients remain bounded. At r>=R fixed the near expansion through K has terms M_l r^(-alpha-l)P_l plus remainder O(r^-beta_*-1). The far atom has modulus <=C L^-beta_* everywhere, by its width. For r>=C L full cancellation through K and the convergent exterior expansions give remainder O(L r^-beta_*-1). Let F_L be the full sum. When beta=beta_*+delta choose dyadic L with log L~1/delta. On bounded radii the Lp mass is bounded, on 1<=r<=CL each l<K term has p-power integral O(L^(p(l-K)) L^(p(beta-alpha-l)))=O(L^(p delta))=O(1); the K term costs O(log L) since L^delta bounded. The far atom on this range costs O(L^(p delta)); the exterior remainder also costs O(L^(p delta)) using the fixed next exponent gap. Hence ||F_L||_p<=C delta^-1/p. At beta=beta_* the same estimates yield C(log L)^(1/p) for arbitrary large L.

To obtain the block lower rigorously under the small but nonzero lower moments, fix a moment-dual basis G^(l), 0<=l<=K, of real sums of the K+1 near atoms, characterized by moments delta_(l,j) for 0<=j<=K (invertible fixed Vandermonde). Then the near sum is exactly sum_l M_l G^(l), and |G^(l)(x)|<=C(1+|x|)^(-alpha-l). For t>=1, t^(alpha+l) phi_t*G^(l)(t y) is uniformly bounded on E by convolution with C|x|^(-alpha-l), since alpha+l<=beta_*<d. The l=K term tends to phi*H with M_K->1; every l<K term in the beta_* normalized block is O((t/L)^(K-l)). The far term is O((t/L)^beta_*) by the uniform far-atom bound. Choose epsilon>0 small and T large: for T<=t<=epsilon L the normalized block remains bounded below on E. Thus the weighted block is >=c t^delta above resonance and >=c at exact resonance. Summation gives ratio >=c delta^-s/d above or >=c(log L)^(s/d) at exact resonance.

For clarity each exact-resonance F_L has finite Besov quasi-norm, not just a divergent lower estimate for finite block subsets. All its fixed derivatives decay as (1+|x|)^(-lambda-|nu|) with lambda=beta_*+1>beta, by tail cancellation (constants may depend on L). General such smooth functions with lambda>beta and p>1 have finite critical B: for t<=1 Taylor with arbitrarily many annular kernel moments gives ||phi_t*f||_tau<=C t^M using integrable spatial decay (choose M large so (lambda+M)tau>d; Schwartz tails handle shifts past |x|/2). For t>=1 and |x|<=C t the convolution is <=C t^(-min(lambda,d))(1+log t), by the integral of (1+|y|)^-lambda against the scaled Schwartz kernel. For |x|>=Ct split convolution into |y|>=|x|/2 near the evaluation point and the other region; subtract Taylor terms in the displacement variable to exploit the vanishing moments. The first is <=C t^M |x|^(-lambda-M), the other <=C t^(-min(lambda,d))(1+log t)(|x|/t)^(-B0) plus the same Taylor bound for arbitrary fixed B0. Explicitly the other region's integral of |f(y)| over |y|<=|x|/2 is O((1+|x|)^(max(d-lambda,0))(1+log|x|)), times kernel t^-d (|x|/t)^(-B0') with B0' chosen larger; where |y|>=|x|/2 and displacement large, use f and Taylor decay and kernel tails. Choose M,B0 so both powers are Ltau integrable. The t^-s weighted block is then O(t^(beta-min(lambda,d))(1+log t)), summable on dyadic t since beta<d and lambda>beta. This proves membership.

Consequently this single parameter-ray dictionary has exact resonant divergence at its minimum K+2 atoms, for every K, every real N>1, any nonzero v however small. In the full one-width-relative-anchor class this is globally minimal at odd K by [Critic exact threshold](odd-resonance-threshold-critic.md), blob 646fb02ef788ae35934ea619f3e4e60563a9603d; at even K the co-centered construction achieves the smaller global minimum K/2+2. This gives exact minimum at every resonance for any D>0, not just a sufficient count. For D=0 only even powers occur and there is no odd resonance.

For the near-resonance statement, repeat the base Lp profile in critically normalized dyadic dilates about the same anchor, as in A71's [uniform-resonance-mode-agent71.md](uniform-resonance-mode-agent71.md), Sec.6. For fixed number of copies, their Lp upper is C times the ell^p aggregate by truncating the base to a compact annulus and separating scales. Their selected finite block ranges are disjoint for sufficiently separated dyadic scales, and the other copies' block norms are arbitrarily small there because the base B norm is finite (the one-cloud upper already proved off resonance, or the direct smooth-decay argument above). The triangle or reverse tau-power estimate preserves a fixed fraction. Thus any cloud of capacity m at least the fixed base count has quotient >=c(m/delta)^(s/d), uniformly. For D=0 and K even the same conclusion is A71's compensated co-centered width witness, with the smaller exact atom counts stated there.

## 4. Sharpness for arbitrary capacity profiles

A46's [radial Chebyshev lower](real-rational-finiteness-radial-lower-agent46.md), Secs.7--8, gives real co-centered sums with ratio >=c m^s for m>=M0 fixed, including cancellation-dependent integrability. This is uniform in our p neighborhood by choosing its fixed extra tail order J once. For arbitrary finite collections of Lp cloud witnesses with quotient >=c w_j, normalize their Lp masses to u_j, translate arbitrarily far apart to satisfy sum-radius separation, and retain finite dyadic block subsets carrying a fixed fraction of their lower bounds. The full Lp norm and each retained block Ltau power converge to their disjoint aggregates (compact-support approximation, including tau<1). Optimizing masses u_j^p proportional to w_j^(d/s) gives quotient >=c (sum w_j^(d/s))^(s/d). In particular large clouds yield the profile lower (sum_large m_j^d)^(s/d), and, using Sec.3, the resonance lower (sum_large m_j/delta)^(s/d).

Small clouds have m_j<M0, hence sum_small m_j^d<=M0^d g_small and n_small<=M0 g_small. If at least K+2 such groups exist, take one width-one atom per small group using A46's separated near-resonance witnesses (Sec.8 of its manuscript). All required distances can exceed any fixed L0, so these are admissible and yield >=c(g_small/delta)^(s/d). This controls both the small-cloud profile and its resonance mass up to fixed constants. If g_small<K+2 their total capacity and d-power sum are bounded by fixed constants. For total n>=2M0(K+2) the large clouds then dominate up to constants. More generally one of the large and small total masses is >=n/2; if the small one dominates there are enough small clouds for the witness. The same split of d-power mass proves the profile lower. Taking the maximum of the two lower constructions controls the sum up to factor 2. This proves sharpness of (1) for every sufficiently large capacity list when D>0 or K even. For D=0 odd, the profile lower is unchanged, and the singleton A46 witness across all g groups gives >=c(g/delta)^(s/d) when g>=K+2; combine to get sharpness of (2) in the stated range.

## 5. Linear cloud localization scale is necessary

This is independent of the integer restriction and of resonance. Fix arbitrary real N>1, p>1, choose integer J>=0 with alpha'=2(N+J)>d/p and integer q>N+J+1. Put u=(1+|x|^2)^-1. For integer L>=2 define

    G_L(x)=u^(N+J) [sin(L arcsin sqrt(u))/(L sqrt(u))]^(2q).

The bracket squared is the normalized Fejer polynomial in cos(2 arcsin sqrt u)=1-2u, of degree L-1 in u. Indeed it is the squared modulus of L^-1 sum_(j=0)^(L-1) exp(2ij arcsin sqrt u); grouping conjugate terms expresses it by Chebyshev polynomials in 1-2u. Thus G_L is a real combination of u^(N+j), J<=j<=J+q(L-1), with a fixed tail margin alpha' p>d.

In the scaled variable y, r=|y|, a=(r^2+L^-2)^(1/2), the rescaled profile is exactly

    V_L(y)=L^alpha' G_L(Ly)
          =a^(2q-alpha') sin^(2q)(L arctan(1/(L r))).

The equality extends at r=0 by continuity. For r>0, V_L tends pointwise to

    V(y)=r^(2q-alpha') sin^(2q)(1/r).

It is bounded for r<=1 (2q-alpha'>0) and <=C r^-alpha' for r>=1 by sin t<=min(1,|t|), since L arctan(1/(Lr))<=1/r. Dominated convergence gives V_L->V in Lp, with V nonzero. Its gradients also have uniform Lp bound: a'=r/a, and the derivative of the phase is exactly -a^-2. The two derivative terms are bounded in modulus by constants times

    a^(2q-alpha'-1) |sin|^(2q)
    and a^(2q-alpha'-2) |sin|^(2q-1).

For r<=1 these are bounded since 2q-alpha'-2>0; for r>=1 both decay as r^-alpha'-1. The profiles are smooth radial functions (by the polynomial formula), so this is a genuine uniform W^{1,p} estimate. Consequently ||G_L||_p~L^(beta-alpha'), ||grad G_L||_p<=C L^(beta-alpha'-1). For r_L=o(L), the local normalized Lp mass tends to zero by the Lp convergence and absolute continuity of the integral of |V|^p.

Replace every u^(N+j) by a real constant times the jth forward difference of a->(a+|x|^2)^-N at a=1 divided by epsilon^j. The constants are (-1)^j/(N)_j. All j use the same nodes 1+l epsilon, 0<=l<=J+q(L-1). The iterated fundamental theorem of calculus expresses each normalized difference as an average of the jth derivative on [1,1+j epsilon]. For fixed L as epsilon->0, dominated convergence in W^{1,p} holds using (1+|x|)^(-alpha') and its first derivative bound, since j>=J. Choose epsilon sufficiently small for each L to preserve the norm estimates, with relative Lp error tending to zero, relative gradient error O(L^-1), and widths sqrt(1+l epsilon) arbitrarily close to 1. These are actual finite sums of at most J+q(L-1)+1 atoms, separately Lp even if the individual atoms are not. For any sufficiently large capacity m choose L comparable to m with this count <=m. Then (3) and its concentration statement follow. The translation inequality for W^{1,p} (fundamental theorem on lines and Minkowski) gives (4). In particular two such clouds can obey any prescribed sublinear-in-m anchor separation, while their total Lp norm tends to zero relative to each norm. The sum-radius sufficient scale of the integer recovery theorem is therefore of the correct order in the worst case; this does not preclude a different Bernstein proof without norm recovery or configuration-specific smaller separation.

## 6. Evidence and limits

The uniform upper uses the already supplied author-level A109 recovery proof; its independent review remains pending. The new slow-mode refinement, exact parameter-ray divided-difference witnesses (including the globally minimal odd K), capacity aggregation, and explicit Fejer localization obstruction are analytic proofs above. Lean [CloudResonance109.lean](../sims/CloudResonance109.lean), blob f34f2038e1a16162ccced2dfe64d350273181053, seven declarations PASS on supplied Lean 4.36.0-rc2 with only standard axioms, checks finite exponent and capacity identities, not the analytic estimates. No unrestricted mixed-dictionary sharp upper, no full solution count, and no certified priority. Next challenge is a global synthesis that avoids repeated far dense-cloud degree charging without demanding impossible uniform raw cluster norm recovery at sublinear separation.
