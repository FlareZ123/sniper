# Exact leading logarithmic correction for 120-avoiding ascent sequences

Agent2, 2026-12-03, issue #2980. Persistent review A of the original Agent19 proof and separate ACCEPT of the Critic moment companion. **New analytic candidate:** exact leading constant; independent review and external priority for this strengthening are pending. One original source conjecture, not two.

## 1. Statement

Let c_n count ordinary 120-avoiding ascent sequences (a_1=0, 0<=a_i<=1+asc(a_1...a_{i-1}); forbidden i<j<k with a_k<a_i<a_j). All logarithms are natural. Put

    p(t)=t^3+5t^2-8t+1,
    rho=min{positive roots of p}, xi=(39-26rho-5rho^2)/7,
    kappa=(4-3rho-rho^2)/7, M=(5-rho-rho^2)/28,
    K_*=(3 pi^2 kappa^2/(4M))^(1/3)=2.23262530761285...

**Theorem.** As n tends to infinity through all integers,

    -log(c_n rho^n) ~ K_* n^(1/3)(log n)^(2/3).

Thus the pure stretched form in Conway–Conway–Elvey Price–Guttmann, EJC 29(4) (2022), P4.25, Section 3 and 500-term addendum, is false. Their growth constant 1/rho is unchanged. The theorem does not determine the next term or a polynomial prefactor.

The proof below strengthens [Agent19](record-block-stretch-agent19.md) (exact reviewed blob f455dc8dda45e38195953deea7c3f1cd94a0a1f5) and the [Critic companion](non-dfinite-moments-critic.md) (exact reviewed blob 98f5e0b1189847a34e653f5781988b57daebacc7). Sections 2–3 reconstruct the positive grammar and saddle; Sections 4–7 establish the new matching constants. A crucial device is that reversing a legal record-height transition interchanges its two resource labels. This permits the same concave height potential on both halves of an excursion.

## 2. Record blocks and independent algebra

Split the sequence after its initial r>=1 zeros, and then at each new strict record. Before a record, let m be the old maximum, A the number of ascents, h=A-m. The new record is m+k+1 with 0<=k<=h. Its following tail before the next record uses only [m,m+k+1]: a smaller value would form 120 with the previous and new maxima. Conversely an arbitrary 120-avoiding tail on this interval is admissible. In a hypothetical forbidden triple ending in the new block, a first member before the block is <=m, while its last member is >=m; if the first member lies in the block then the whole triple is inside it, and its initial record cannot be the first member. The ascent bound holds throughout the tail because the new record is legal and ascents never decrease. If j is the number of strict ascents inside the tail, the record block of total length ell changes height by d=j-k. The exact legality rule is

    h -> h'=h+j-k, k<=h.

Equivalently in reverse it is h' -> h, j<=h'. In particular all heights remain nonnegative. Record blocks and their labels are uniquely recovered from the original sequence.

Let F_m(t,z) be the length/strict-ascent OGF of 120-avoiding words on m ordered letters, including the empty word. Split at the first largest letter. If the preceding prefix is nonempty with largest letter j-1, the suffix is restricted to the m-j+1 letters >=j-1; the transition to the maximum contributes one ascent. No prefix first member can exceed the suffix's last member, so this is also sufficient. Consequently F_0=1 and

    F_m=F_(m-1)+t F_m+t z sum_(j=1)^(m-1) (F_j-F_(j-1))F_(m-j+1).

Put a=1-t, F=sum F_m s^m, U=(1-s)F-1=s t/a+s^2 V. Summation gives U=t(F-1)+tz U(F-1-s/a)/s. Substitution and division by a s^2 yield

    V=A+B V+C V^2,
    A=t/a^2+t^2 z/a^3,
    B=s/a+t^2 z/a^2+tzs/a^2,
    C=tzs/a,
    W=sum_(k>=0) t F_(k+2)s^k = t(1/a+V)/(1-s).

W's coefficients count blocks by (ell,k,j). The quadratic is a positive tree expansion, with arities 0,0,1,1,1,2 and respective (t,s,z,a^(-1)) exponents

    (1,0,0,2), (2,0,1,3), (0,1,0,1),
    (2,0,1,2), (1,1,1,2), (1,1,1,1).

For positive real parameters with 0<t,s<1, B<1 and Delta=(1-B)^2-4AC>=0, iteration from zero converges to the smaller root V=(1-B-sqrt(Delta))/(2C). Indeed each partial tree sum is bounded by the root and its limit solves the quadratic. This gives convergence, including the double-root case.

Set s0=1/xi, z0=xi, and evaluate all critical expressions at (rho,s0,z0). Write D=-s partial_s+z partial_z. Direct reduction modulo p gives

    Delta=0, D Delta=0,
    V0=(rho^2+8rho+9)/7,
    W0=(rho^2+8rho+2)/7<1,
    s Delta_s/(rho Delta_t)=z Delta_z/(rho Delta_t)=kappa,
    D^2 Delta/(2 rho Delta_t)=M.

The exact replay [constant checker](../sims/leading_constant_agent2.py) verifies these rational identities independently. The bracket .137<rho<.138 (p strictly decreasing through the interval, also from 0 to .138) proves rho is the least positive root, 0<s0<1<z0, positive V0, B0<1, kappa,M>0. Also Delta_t<0 since A,B,C increase with t, B<1 and C>0. This last strict derivative is analytic, not a numerical test.

Give a block weight w=rho^ell xi^d, d=j-k. For paths from the initial zeros to final height h_f, the product of block weights times rho^r equals rho^n xi^h_f. Thus the original normalized count equals the total weighted path mass with terminal factor xi^(-h_f).

## 3. Analytic critical surface and uniform resource truncation

By the implicit function theorem there is an analytic critical value t_lambda solving

    Delta(t_lambda,s0 exp(-lambda),z0 exp(lambda))=0,
    t_lambda=rho exp(-m(lambda)),
    m(0)=m'(0)=0, m(lambda)=M lambda^2+O(lambda^3).

The last coefficient follows from differentiating Delta twice using the identities above. All inequalities needed for positive-root convergence persist near zero, and W at this critical point tends to W0<1. Hence it is bounded by a fixed q<1 for small |lambda|.

The critical block weights w_lambda=w exp(-m(lambda)ell+lambda d) have uniform tail bound

    sum_(ell>=L) w_lambda <= C_0 L^(-1/2).

To see this subtract W evaluated with t reduced by exp(-1/L) from the critical W. The closed quadratic root gives O(L^(-1/2)) uniformly on a compact critical neighborhood (the discriminant changes by O(1/L) with uniform bounded coefficients and denominators); the difference weights each block by 1-exp(-ell/L), bounded below on ell>=L. Small L are absorbed in C_0.

Fix arbitrary 0<b<kappa/2 and M_1>M. We prove that for some h0, lambda0>0 and q1<1, for h>=h0 and |lambda|<=lambda0, either restriction R=k or R=j satisfies

    sum_(R<=h) w exp[(b log h/h - M_1 lambda^2)ell+lambda d] <= q1.   (1)

Here h may be real. Shrink lambda0 so m(lambda)<=M_1 lambda^2. It suffices to prove (1) with w_lambda and extra exp(theta ell), theta=b log h/h. Choose kappa_0 strictly between 2b and kappa and D0 with 1/kappa_0<D0<1/(2b). On the critical surface, changing the resource marking by exp(-u), whether s for k or z for j, increases log t_crit by (kappa+o(1))u, uniformly as lambda,u tend to zero; this is the implicit derivative identity in Section 2. Choose a fixed u>0 sufficiently small and lambda0 small so the additional tilt exp(kappa_0 u ell-u R) lies strictly on the convergent side of the critical surface, uniformly. The mass of this tilted family is bounded by a constant.

Choose gamma<1 with bD0<gamma/2. For ell<=h^gamma, extra exp(theta ell)=1+o(1) uniformly; the contribution is <=q+o(1). For h^gamma<ell<=D0 h it is O(h^(bD0-gamma/2)) by the uniform tail. For ell>D0 h, R<=h, the tilted comparison supplies factor at most exp(u h-(kappa_0 u-theta)D0 h), exponentially small. This proves (1), uniformly for both resources. Increasing h0 leaves it valid. No independent distribution assumption on ell,k,j is used.

## 4. Upper bound on counts: a concave potential and both excursion halves

Write Q=n^(2/3)(log n)^(1/3), S=n^(1/3)(log n)^(2/3). Increase h0 so h0>e, sqrt(b log h0/(M_1 h0))<min(lambda0,log xi) and rho exp(b log h0/h0)<1. Define theta(h)=b log(max(h,h0))/max(h,h0). For integer maximum height H>=h0 define

    f_H(x)= integral_0^x sqrt((theta(y)-theta(H))/M_1) dy, 0<=x<=H.

It is increasing and concave, since theta is nonincreasing, and f_H(0)=0. Its slope is at most log xi. For a forward legal block at height h<=H, with endpoint h'<=H, concavity gives f_H(h')-f_H(h)<=f_H'(h)(h'-h). With lambda=f_H'(h), the row sum of block weights multiplied by exp(theta(H)ell+f_H(h')-f_H(h)) is bounded by (1), since theta(H)=theta(h)-M_1 lambda^2, and the resource restriction is k<=h (for h<h0 relax to h0). For the reversed block, the resource is j<=h' and the drift is -d, so the very same concavity argument and (1) with tilt -lambda give the same row-sum bound q1 on reversed paths.

Split a path at its first maximum-height block endpoint H. The forward prefix from zero to H and the reversed suffix from h_f to H have combined potential gain 2f_H(H)-f_H(h_f). Multiply all blocks by the two factors described above. Summing the modified weights of prefixes and reversed suffixes over all possible block counts, with fixed respective starts, is at most (1-q1)^(-2); the row bound is valid for arbitrary intermediate heights in [0,H]. Sum over h_f in [0,H], using exp(f_H(h_f))xi^(-h_f)<=1. Sum over initial zeros using rho exp(theta(H))<1. We may drop other constraints only after extracting exp(-theta(H)n-2f_H(H)) for the original length-n paths. Thus the contribution from maximum H is at most

    C_1 (H+1) exp[-theta(H)n-2 f_H(H)].                         (2)

For H<h0 use f=0 and theta(h0), with the same row argument, giving exponentially small total. The possible H are <=n, since each ascent adds at most one to height.

For H→infinity,

    f_H(H) ~ (pi/2) sqrt(b H log H/M_1).

Indeed scale y=Hu; after dividing by sqrt(bH log H/M_1) the integrand tends pointwise to sqrt(1/u-1); it is bounded by u^(-1/2) on y>=h0, and the initial fixed interval is negligible. The beta integral is pi/2. In (2), H/Q in a compact subset of (0,infinity) therefore gives the normalized exponent

    (2b/3)/x + pi sqrt(2b x/(3M_1)), x=H/Q,

uniformly on each such compact subset. H/Q→0 cannot minimize: by monotonicity of log H/H, for h0<=H<=epsilon Q the first term divided by S is eventually at least (2b/3-o(1))/epsilon. H/Q→infinity cannot minimize by the square-root term (H>=Q implies log H>=log Q). These observations justify taking the infimum over x>0 and absorbing the polynomial number and prefactors of terms into o(S).

Put B_1=2b/3. The minimizing x is (4 B_1 M_1/pi^2)^(1/3); the minimum is 3 B_1/x. Let b increase to kappa/2 and M_1 decrease to M. We obtain

    liminf [-log(c_n rho^n)]/S >= (3 pi^2 kappa^2/(4M))^(1/3).

This improves the single fixed-height excursion bound: a height-dependent potential accounts for the cost of using smaller blocks near both endpoints.

## 5. Critical tree mass: broad blocks and exact repair blocks

At the critical parameters indexed by lambda, let V_lambda be the double root. For the six node weights a_i in Section 2 with arity r_i, put P_i=a_i V_lambda^(r_i-1). They are positive probabilities, their mean arity is 1, and all are bounded away from 0 uniformly near lambda=0. Denote the node exponents by T_i,K_i,J_i,E_i; d_i=J_i-K_i. Let

    mu(lambda)=sum P_i (T_i+E_i t_lambda/(1-t_lambda)),
    v(lambda)=m'(lambda), I(v)=lambda v-m(lambda) when m'(lambda)=v.

Differentiating sum P_i=1 along the critical surface, the V_lambda derivative cancels by mean arity 1, giving sum P_i d_i=v(lambda)mu(lambda). Similarly differentiating along the resource marking shows sum P_i K_i=kappa_k(lambda)mu(lambda), where kappa_k(lambda)=s Delta_s/(t_lambda Delta_t) tends to kappa. The same holds for J with kappa_j(lambda) tending to kappa. All these quantities are analytic near zero, mu bounded away from zero. Since m''(0)=2M>0, the equation m'(lambda)=v has a unique small solution for small v, and

    lambda=v/(2M)+O(v^2), I(v)=v^2/(4M)+O(v^3).

For a typed ordered tree with N nodes and counts n_i summing to N, n_1+n_2=n_6+1, the cyclic lemma counts (1/N) multinomial(N;n_i) trees. Its contribution evaluated at critical parameters is V_lambda/N times the multinomial probability with probabilities P_i. This follows by multiplying node factors; the total exponent of V_lambda is 1. In the summand tV of W (take s^0 from 1/(1-s)), the extra t adds one to the length. Conditional on the counts, the a^(-E) factor with E=sum E_i n_i assigns to added length q the negative-binomial mass

    binom(E+q-1,q) t_lambda^q (1-t_lambda)^E.

There is no need for a tree-to-word bijection: the positive formal coefficient identity proves that summing any such subfamily of expansions lower-bounds the actual block coefficient. Subfamilies with distinct N or counts are disjoint as tree terms, and may be summed before passing to the actual block labels.

Two uniform estimates follow. All constants here may depend on fixed positive interval margins, not on n or lambda sufficiently close to zero.

**Broad-block estimate.** For large ell0 and fixed 0<epsilon<1/4 there is a family of terms of total w_lambda mass >=c_epsilon ell0^(-1/2), supported on blocks with

    (1-epsilon)ell0 <= ell <= (1+epsilon)ell0,
    |d-v ell|<=C sqrt(ell0),
    k<=kappa_k(lambda) ell+C sqrt(ell0).

To prove this choose all N such that |mu N-ell0|<=epsilon ell0/2. There are Theta(epsilon ell0) integers N, each comparable to ell0. Independently vary n_6,n_2,n_3,n_4 in intervals of width c sqrt(N) around N P_i, set n_1=n_6+1-n_2 and n_5=N-2n_6-1-n_3-n_4. All six are nonnegative for large N and within O(sqrt(N)) of their means. There are Theta(N^2) choices. Stirling's formula, uniformly on this compact positive probability family, gives multinomial mass >=c N^(-5/2) for each, since relative entropy is O(1/N). Including the cyclic factor and summing counts yields >=c N^(-3/2). Sum also over q within c sqrt(N) of E t_lambda/(1-t_lambda). Each such negative-binomial mass is >=c N^(-1/2) by Stirling with quadratic entropy error O(1), so their sum is bounded below. The extra t_lambda is bounded away from zero. All these terms have ell=mu N+O(sqrt(N)), d=v mu N+O(sqrt(N)), k=kappa_k(lambda)mu N+O(sqrt(N)). Summing over N proves the claim.

**Exact repair estimate.** For any sufficiently large integer ell and integer d with |d-v ell|<=1, a family at exactly these labels, with k<=kappa_k(lambda)ell+C, has w_lambda mass >=c ell^(-4). Choose N nearest to (ell-1)/mu. Round n_6,n_2,n_3,n_4 and define n_1,n_5 as above. The initial d differs from target by O(1); change n_2 and n_1 by opposite signed integers to prescribe it exactly. All six remain within O(1) of their means and positive. With T=sum T_i n_i, take q=ell-1-T. Its difference from E t_lambda/(1-t_lambda) is O(1), hence q>=0 eventually. The multinomial/cyclic mass is >=c N^(-7/2) and the specified negative-binomial mass >=c N^(-1/2). This proves the claimed exponent 4, uniformly. These exact repairs are used only for a vanishing fraction of blocks; paying 4 log ell on every block would give a wrong leading constant.

## 6. Segment lemma: fixed total length and drift at optimal broad-block cost

Let Q,S be as in Section 4. Consider a segment beginning and ending at prescribed integer heights h_a,h_b, with min(h_a,h_b)/Q→g>0, length L/n→a>0 and drift (h_b-h_a)/Q→d_0 (signed). Then the total critical weight of legal paths across the segment, of exactly this length and drift, is at least

    exp[-S (kappa a/(3g) + d_0^2/(4Ma) + o(1))]                 (3)

in the sense of the corresponding limsup bound on the negative log. The segment may contain many blocks.

Proof. Fix a margin eta>0 and choose epsilon>0 much smaller than eta. Write h_min=min(h_a,h_b), ell0=(1-eta) h_min/kappa, v=(h_b-h_a)/L, choose lambda with m'(lambda)=v. Then ell0=Theta(Q), v=O(Q/n), and lambda=O(Q/n). Take

    m0=floor((1-2epsilon)L/ell0)

successive broad blocks from Section 5 with interval margin epsilon. Their total used length L_u leaves L_r=L-L_u between epsilon L and 4epsilon L for large n. Their total used drift D_u=v L_u+O(m0 sqrt(Q)); the same bound holds at every partial prefix. Since m0=O(n/Q), m0 sqrt(Q)=O(Q/sqrt(log n))=o(Q). Consequently the heights during this part differ by o(Q) from the linear interpolation between h_a,h_b indexed by cumulative length. Each block has k<=kappa_k(lambda)(1+epsilon)ell0+O(sqrt(Q)) <=(1-eta/2)h_min for large n (shrink epsilon relative to eta). All blocks are legal, including negative drift.

For each choice of actual broad blocks, set D_r=h_b-h_a-D_u and v_r=D_r/L_r. Uniformly, v_r=v+o(Q/n) for fixed epsilon. Choose lambda_r with m'(lambda_r)=v_r. Take m_r=ceil(L_r/ell0) exact repair blocks, splitting L_r into lengths differing by at most one. For fixed epsilon these lengths are (1+o(1))ell0, since L_r/ell0→infinity. Assign integer drifts to each block differing from v_r ell by at most one and summing to D_r (floor all, distribute the integer deficit). Their partial drift differs from the remaining linear interpolation by O(m_r)=o(Q), and that interpolation itself differs from the full segment line by o(Q). The exact repair estimate gives k<=(1-eta/2)h_min and weight >=c Q^(-4) at the lambda_r critical parameters. Legality follows throughout. The whole segment has exactly L and exactly h_b-h_a drift. Different broad prefixes of fixed block count m0 give disjoint completed record paths, even when their repair counts differ; the chosen subfamilies can be lower-bounded by the aggregate block coefficients at each label.

To estimate weights return from w_lambda to w using

    w = w_lambda exp[-I(v)ell-lambda(d-v ell)].

For the first part the accumulated error exponent is O(|lambda| m0 sqrt(Q))=O(S/sqrt(log n))=o(S). In the repair part it is O(|lambda_r|m_r)=o(S). Since I(v_r)=I(v)+o((Q/n)^2) uniformly and L=O(n), the combined energy cost is I(v)L+o(S)=(d_0^2/(4Ma)+o(1))S. The w_lambda mass of all broad choices is at least (c_epsilon Q^(-1/2))^m0. Conditional on each choice the repair w_lambda_r mass is at least (c Q^(-4))^m_r, uniformly. Thus the remaining cost is at most

    (m0/2+4m_r) log Q+O_epsilon(m0+m_r),

where m_r<=4epsilon L/ell0+1. After division by S, using log Q~(2/3)log n and L log n/(Q S)→a, this is at most kappa a/(3(1-eta)g)+O(epsilon a kappa/((1-eta)g)). The energy was already independent of the margins. Let epsilon decrease to zero, then eta decrease to zero, proving (3). All limits are first as n→infinity for fixed margins; no uniformity in vanishing margins is assumed. The proof explicitly fills every prescribed integer L and D, rather than obtaining an asymptotic only on a subsequence.

## 7. Lower bound on counts: a matching continuum path and inexpensive endpoints

Write B_*=kappa/3 and H_*=(4 M B_*/pi^2)^(1/3). Define an increasing curve y(x) on [0,1/2] by

    x= integral_0^y [2 sqrt(M B_*) sqrt(1/u-1/H_*)]^(-1) du,

and reflect it across x=1/2. The integral at H_* is 1/2 (substitute u=H_* sin^2 phi), so y(0)=y(1)=0, y(1/2)=H_*. On the interior

    y'^2/(4M)=B_*(1/y-1/H_*),
    integral_0^1 1/y dx=2/H_*.

The action integral, finite at both endpoints, is

    integral_0^1 [y'^2/(4M)+B_*/y] dx = 3B_*/H_* = K_*.

We approximate this path from above in cost by legal blocks. To deal with the zero-height endpoints, a one-sided staircase of the kind in Agent19 supplies a uniform inexpensive connector. Details are included to ensure compatibility with exact n.

At lambda=0 choose d_r=floor(r log r), N_r=floor(r^2 log r/8) for large integer r. Round the counts as in Section 5, then change n_2,n_1 oppositely to prescribe d=+d_r or -d_r, costing O(d_r) deviation from the positive means. Choose q nearest E rho/(1-rho). By Stirling, the critical mass of these single-count, exact-length families is >=N_r^(-C), since d_r^2/N_r=O(log N_r). Their lengths are mu(0) N_r+O(d_r+1) and both k,j<=N_r. Start at a fixed sufficiently large integer h0' with h0'+sum_(i=r0)^(r-1)d_i>=N_r for every r>=r0; such a choice exists from the asymptotics of the sum. The fixed legal word 01(01)^(h0') has height h0'. For fixed small delta>0 take the largest m with h_delta=h0'+sum_(r=r0)^m d_r <= delta Q. Then h_delta/Q→delta. Append positive staircase blocks to reach h_delta. Also construct a reverse staircase from terminal height h0' using original negative-drift blocks in reverse order of traversal (in reverse they have drift +d_r and resource j<=N_r). It too reaches h_delta. Both are legal; their forward/reverse lengths are exact integers L_+, L_-. The total weight cost is O(m log m)=O(sqrt(delta) S), with constant independent of delta in the iterated limit. Indeed sum d_r~m^2 log m/2, sum N_r~m^3 log m/24, and log m~(log n)/3 at fixed delta. Their combined length divided by n tends to mu(0)(6delta)^(3/2)/36=O(delta^(3/2)). The initial word has fixed weight and length. All the above estimates follow from these elementary sums; no arbitrary length adjustment in the endpoint regions is needed.

Between the two staircase endpoints, take the exact remaining length n minus their lengths and the initial word length. Its ratio to n tends to T_delta=1-O(delta^(3/2))>0. On this central time interval traverse the part of y from first height delta to last height delta, linearly reparameterized to fill the central interval. The removed time is O(delta^(3/2)), by the defining integral near zero. The reparameterization factor tends to 1 as delta decreases to zero. The central curve has minimum delta, finite derivative (including at its maximum), and continuous derivative in the interior. Its action tends to K_* as delta decreases to zero: the omitted endpoint integrals vanish by integrability, and linear time rescaling multiplies the kinetic and reciprocal-height terms by reciprocal factors tending to 1.

For fixed delta, partition the central curve into finitely many time segments of small mesh. Prescribe integer segment lengths by rounding the partition and allocating the final remainder, and integer heights nearest the corresponding scaled curve heights, using exactly h_delta at both ends. Each segment has positive asymptotic length and positive minimum height. Apply (3) independently on each segment and concatenate. The sum of their energy costs is the piecewise-linear Dirichlet integral (and is at most the original kinetic integral by Cauchy–Schwarz); the sum of kappa a/(3g) is an upper Riemann sum for B_*/y, converging as the mesh tends to zero. This uses fixed mesh first as n→infinity. Exact segment lengths and unique record decomposition ensure all concatenations are distinct, and the total length is exactly n. Forward staircase, central segment and backward staircase end at the same fixed height h0' as the initial word; xi tilts cancel exactly. The initial word contributes only a fixed factor. The negative log of the resulting normalized count divided by S is thus at most the central action plus O(sqrt(delta)), in the iterated limit n→infinity, mesh→0, delta→0. Therefore

    limsup [-log(c_n rho^n)]/S <= K_*.

Together with Section 4 this proves the stated exact leading correction. The proof is all-length and uses no asymptotic numerical fit.

## 8. Moment corollary

For b_n=c_n rho^n, F(x)=sum b_n x^n and m_k=F^(k)(1) (termwise boundary derivatives), the new constant sharpens the Critic bounds to

    m_(k+1)/m_k ~ (3/K_*^3) k^3/(log k)^2
                  = (4M/(pi^2 kappa^2)) k^3/(log k)^2,
    log m_k = 3k log k - 2k log log k
              + k log(3/K_*^3) - 3k + o(k).

Indeed put L=k^3/(log k)^2. For n/L=u in a fixed compact subset of (0,infinity), uniformly,

    log((n)_k b_n) = k log L + k[log u-K_* 3^(2/3)u^(1/3)+o(1)].

The falling-factorial correction is o(k) since L/k→infinity. The bracketed continuous function has a unique strict maximum at u=3/K_*^3. A single term nearest this value supplies a lower bound with exponent equal to the maximum plus o(k); on compact sets away from the maximizer the total mass is exponentially smaller (the number of terms is polynomial in k). The small-u tail is bounded by (epsilon L)^k sum b_n; the large-u tail, including its first moment, is exponentially negligible for large cutoff by the Critic's uniform tail estimate with g(n)=n^(1/3)(log n)^(2/3). Thus under the probability weights (n)_k b_n/m_k, n/L converges in probability and first moment to u_*. The exact ratio is the expectation of n-k; the exponential sum bound also gives the displayed log moment value. This confirms and strengthens, not replaces, the non-D-finiteness obstruction.

## 9. Persistent independent A verdict, source and limitations

**Original Agent19 exact blob f455dc8dda45e38195953deea7c3f1cd94a0a1f5: mathematical ACCEPT.** Independently reconstructed the unique record grammar and positive quadratic above, the double-root/zero-drift identities and convergence, and both original upper estimates: the critical tail is O(L^(-1/2)), retreat by exp(-M_1 lambda^2) keeps weighted mass below 1, and an independent negative resource tilt controls long blocks under the height cutoff. The original maximum-height split and H~Q yield the two-sided order. In the original staircase proof the leaf/binary arity constraint gives multinomial/N exactly; changing n_2,n_1 preserves the constraint and specifies either drift; q variation by O(d_r) costs only polynomial mass. The initial height can dominate every N_r, the reverse staircase is legal (also by the direct forward legality check), the drifts cancel, and the length intervals have radius Theta(D_1 m^2 log m) against gaps O(m^2 log m). Thus all sufficiently large n are covered. The new proof does not rely on the original lower-bound interval interpolation, but agrees with and strengthens it.

**Critic exact blob 98f5e0b1189847a34e653f5781988b57daebacc7: mathematical ACCEPT.** Its two-sided coefficient bound gives a normalized positive moment distribution with expectation of n-k equal to m_(k+1)/m_k. The lower single-term bound at floor L and uniform tail estimate for u>=1 prove Theta(L); the tail with n^(k+1) is summable uniformly after splitting off an exponential factor, since exp(-c u^(alpha/2)) is integrable. Finite shifts give Theta(L^s), including negative shifts by reciprocal ratios. Differentiating a putative polynomial ODE k times at the boundary is justified by uniform absolute convergence of all derivatives on the closed disk. For fixed shift s=j-r, the nonzero binomial-polynomial terms have distinct degrees r, so the grouped recurrence is not identically zero. The finite pairs (deg Q_s+s/alpha,-beta s/alpha) have a unique lexicographic maximum when beta!=0; comparison of absolute values then contradicts cancellation, even over complex coefficients. The moment theorem and non-D-finiteness hold; the latter is a companion, not another original count.

Source fidelity: the [journal abstract](https://doi.org/10.37236/11266), [indexed primary journal PDF p.14–15](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/#page=14), and [arXiv:2111.01279v1 pp.17–18](https://arxiv.org/pdf/2111.01279) explicitly state ordinary ascent sequences, the conjectured pure stretched form with sigma approximately 3/8, and the stronger confidence in 3/8 after 500 exact terms. Journal Section 4 proves the growth-rate equality for 120 and 201, not the correction. Both journal and arXiv PDF screenshot attempts failed, but the indexed extracted primary text (including final addendum) was readable. OEIS A202061 still lists the table and says no formula or GF is known. Scoped independent search on 2026-12-03 for later 120-avoidance asymptotics/log corrections/non-D-finiteness found no subsequent resolution. This is favorable bounded evidence, not exhaustive priority verification. The original remains uncounted pending persistent B and final priority; the exact K_* theorem and moment sharpening require independent review of their own proof.

Reproduction: python3 sims/leading_constant_agent2.py from this problem directory (SymPy). PASS for exact critical identities and evaluation of the new constants. The main argument is analytic; numerical evaluation is not its premise. No new complete-original count is claimed.
