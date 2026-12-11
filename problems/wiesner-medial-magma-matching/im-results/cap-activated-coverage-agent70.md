# Cap-activated affine coverage and ordinary capture without a positive-heavy threshold

Agent 70, 2026-12-11, issue #4313. Author-level analytic companion, not a new numerical bound or resolution of the original finite conjecture. The inherited analytic inputs are as in [A19 light-fibre propagation](light-fibre-propagation-agent19.md), [A65 conditional coverage](conditional-coverage-agent65.md), [A65 refined packing](refined-packing-agent65.md), and [A10 affine coverage](affine-coverage-agent10.md).

Write R for maximum multiset overlap of distinct rows, c_a(z) for multiplicity, D=lim R^3/n^2 finite positive along the subsequence, and u_a(z)=min(c_a(z)/R,1/2). We use the inherited scaling R/n -> 0, n/R^2 -> 0, and vanishing mass of cells of multiplicity >R/2. Let nu_a be the distribution of u_a(ab) over uniform b, and Lambda a weak limit of the empirical distribution of row laws on probability measures on [0,1/2]. Put h=sup support(nu). All inequalities below concern the inherited limiting regime; they do not depend on collapse.

## 1. Cap-activated rank-one affine coverage

Choose 0<t_1<...<t_k<1/2, a_i>=0 with sum a_i=1, and c_i>=0. Choose finitely many nonzero nonnegative vectors v^s in R^k, numbers r_s,lambda_s>=0, and let l(s) be the first index at which v^s is positive. For a finite tuple u_z in [0,1/2] with sum u_z<=1, put

    N_i=#{z:u_z>t_i}, M_i=1_{N_i>0},
    S_v=sum_i v_i N_i,
    Q_v=sum_z (sum_i v_i 1_{u_z>t_i})^2,
    Phi_{v,r}=2r S_v-S_v^2+Q_v.

Suppose the following finite profile test holds for every such tuple (including the empty tuple):

    sum_i a_i M_i <= sum_i c_i M_i + sum_s lambda_s Phi_{v^s,r_s}.       (T)

Set b_i=c_i+sum_{s:l(s)=i} lambda_s r_s^2. Then, with m_i=E_Lambda nu((t_i,1/2]) and q_i=Lambda(h<=t_i),

    2 sum_i a_i m_i + sum_i a_i q_i^2 <= 1 + sum_i b_i (1-q_i)^2.       (AC)

This is a generalization of cap-aware coverage in which the affine intercept is distributed over separately activated threshold sets, rather than a single common-endpoint constant. It can be applied on any positive-density row-law subset A of mass alpha, with m_{A,i}=integral_A nu((t_i,1/2]), q_{A,i}=Lambda(A intersect {h<=t_i}):

    2 sum_i a_i m_{A,i} <= 2 alpha-alpha^2 - sum_i a_i q_{A,i}^2
                             + sum_i b_i (alpha-q_{A,i})^2.             (ACC)

For (ACC), the endpoints with one input outside A contribute at most 2 alpha(1-alpha); the internal estimate is applied to the A-by-A subtable. Approximation by continuity subsets is as in A65 conditional coverage.

### Proof of (AC)

First move every threshold slightly upwards to a continuity threshold s_i, keeping their strict order. Call row a active at i if nu_a((s_i,1/2])>epsilon. Use nested marks I_{azi}=1_{active at i}1_{u_a(z)>s_i}; the original mark discarded by this activity rule accounts for at most epsilon n cells per row per threshold. The active proportions are alpha_i. Every pair of rows has a nested common mark tuple satisfying (T): for each color take its highest common marked index and choose its tuple value strictly above the corresponding original threshold, no greater than the original common multiplicity and not crossing the next threshold. Zero for unmarked colors. Thus the original budget is respected.

For fixed K, discard colors with d_{z1}>KR, where d_{zi}=sum_a I_{azi}. Use only the remaining colors in this paragraph; let U_i=n^{-2}sum_z d_{zi}^2. These are bounded, since each distinct pair shares at most 1/t_i marked colors and each row has at most n/(t_i R) marks. For one test v supported on indices >=l, let V=sum_i v_i U_i and

    k_a=sum_{z,i} v_i d_{zi} I_{azi}/R.

The k_a vanish outside the alpha_l n active rows, and sum_a k_a=n^2 V/R. If alpha_l is bounded away from zero, Cauchy gives sum_a k_a^2 >= n^3 V^2/(alpha_l R^2). The same-color contribution is <=K||v||_1 n^2 V/R: indeed for each a,z the weighted sum is <=K||v||_1, and its sum over a,z is n^2 V/R. Thus, writing d_{zi,yj}=sum_a I_{azi} I_{ayj},

    T=sum_{z!=y,i,j} v_i v_j d_{zi}d_{yj}d_{zi,yj}/R^2
      >= n^3 V^2/(alpha_l R^2)-K||v||_1 n^2 V/R.

Weighted Cauchy over z!=y,i,j gives

    T^2 <= (n^4 V^2/R^4) sum_{z!=y,i,j} v_i v_j d_{zi,yj}^2.

When V=0 the desired inequality is trivial. Otherwise use the nonnegative part of the previous lower bound and (x-e)_+^2 >= x^2-2xe. Subtract the diagonal row terms, which are O(n/R^2) after dividing by n^2, since each row contributes at most O(n/R) marks. Consequently the normalized factorial incidence tau_v is >= V^2/alpha_l^2-o_K(1). The normalized first moment of S_v over ordered distinct pairs is V-o(1) (the single row diagonal is O(1/R)). Therefore the mean of Phi_{v,r} over distinct pairs is <=2r V-V^2/alpha_l^2+o_K(1)<=r^2 alpha_l^2+o_K(1), by completing the square. If alpha_l tends to zero, U_i tends to zero for all i>=l by the distinct-active-pair count and the O(1/R) diagonal bound, and the same conclusion follows from Phi<=2r S_v. Pass to subsequences for alpha_l if needed.

Also M_i has normalized pair average at most alpha_i^2. Apply (T): the mean common score at the actual product color, after color deletion, is <=sum_i b_i alpha_i^2+o_K(1). Restore colors: the number of ordered actual common marked cells on discarded colors having multiplicity <=R/2 at an endpoint is bounded by sum_{d_{z1}>KR} (R/2)d_{z1} <= sum_z d_{z1}^2/(2K)=O(n^2/K). The mass of high-fibre exceptions is o(n^2). Thus the bound holds with O(1/K) added. On the other hand the endpoint maximum for threshold i vanishes if both endpoints are inactive, so its average is <=1-(1-alpha_i)^2. The sum of the two endpoint indicators equals their max plus min. By commutativity the two endpoint means agree. Restore the epsilon-loss in endpoint scores, let n->infinity, K->infinity, then epsilon->0 avoiding atoms in the limiting row-law mass above s_i, and finally s_i decreases to t_i. Then alpha_i -> 1-q_i by monotone convergence. This proves (AC). For a positive-density A, identical normalized estimates inside A hold with |A| in place of n in the pair averages (multiplicity and mark bound still use n and R). The error terms still vanish for fixed alpha>0. Multiplying by alpha^2 and bounding the outside input contribution proves (ACC).

### Finite rational implementation and example

For thresholds k_i/N, strictness means the bucket count vector x_i of highest marked indices satisfies sum_i k_i x_i<=N-1. Thus (T) can be checked by finite integer enumeration, including all-empty. N_i is the suffix sum of x_i and Q_v=sum_j x_j (sum_{i<=j}v_i)^2. The local profile generation is exactly the same budget convention as A65 packing.

Example: thresholds 56/192 and 80/192, a=(1/2,1/2), c=0. Use v^1=(2,1), r_1=3, lambda_1=1/24; v^2=(0,1), r_2=1, lambda_2=1/8. Then b=(3/8,1/8). All admissible (x_1,x_2) are (0,0),(1,0),(2,0),(3,0),(0,1),(1,1),(0,2). RHS of (T) is respectively 0,1/2,2/3,1/2,1,1,1; LHS respectively 0,1/2,1/2,1/2,1,1,1. Hence

    m_1+m_2 <= 3/2 - 3q_1/4 - q_2/4 - q_1^2/8 - 3q_2^2/8.

This example illustrates the gain versus using the constant common-endpoint bound 1/2 in A65 C3. It is not claimed to separate the entire previous family of conditional inequalities.

For the global scalar LP, rewrite (AC) as a sum of the terms 2 a_i m_i+(a_i-b_i)q_i^2+2b_i q_i-b_i <=1. For a_i>=b_i replace the quadratic by its tangent at any rational q0 in [0,1]; for a_i<b_i use q_i^2<=q_i to obtain a lower bound. On a threshold-aligned cap/bin grid the resulting exact rational inequality is linear in cap/bin mass. This can be combined with A65 local packing inequalities. Numerical discovery alone is not a certificate.

## 2. Ordinary capture by the maximal witness union, without positivity

Retain the setup of A19 section 3: sigma(eps) is the supremum of limiting union ratios of finite nearly hereditary-tight witness families with sum of errors <=eps, on all further subsequences; v=lim_{eps downarrow 0}sigma(eps), gamma<=v<=1. Fix eta>0 and eps<=eta with sigma(eps)<=v+eta. Work on a subsequence with a fixed finite family of total error <=eps/2 and union V of ratio tending to v_eta>=v-eta. A19 establishes the extension property: any tight witness P' of error <=eps/2 extracted subsequently on any further subsequence can increase the limiting union ratio by at most 2eta. This property does not use the positive-heavy threshold.

**Claim.** Along this witness subsequence,

    limsup (1/n^2) #{(a,b):ab outside V} <= sqrt(D eta).                 (O)

Proof: if some delta>sqrt(D eta) is attained as a lower bound for the mean outside mass on a further subsequence, choose delta' strictly between sqrt(D eta) and delta. A positive-density set of rows has outside mass >=delta' n (each row's fraction is <=1). By the inherited global high-fibre vanishing, remove o(n) rows so these rows also have uniformly o(n) mass of fibres above R/2. Extract a tight witness of error <=eps/2 from this positive-density population, giving palette P' on a further subsequence and b>=c n selected rows for some c>0. Put W=P' minus V. All selected rows have capped mass >=(delta'-o(1))n on W. For f_a(z)=min(c_a(z),R/2), z in W,

    ((1/b)sum_{a,z} f_a(z))^2
      <= |W|/b^2 sum_{a,a'} sum_{z in W} f_a(z)f_{a'}(z)
      <= |W|[(R/2)R+(R/2)n/b].

The second inequality uses f_af_{a'}<=(R/2)min(c_a,c_{a'}) for distinct rows, and diagonal sum <=(R/2)n. Since |W|/R<=2eta+o(1) by the extension property, division by n^2 gives (delta')^2<=D eta, contradiction. This proves (O), including all further subsequences.

In particular the union V of size <=(v+eta+o(1))R captures 1-O(sqrt(eta)) of ordinary multiplication cells, even when 1-(1-v)sqrt(D)<=0. It is not yet a capture palette for the rare Omega(R)-sized target populations in A19 section 4. No inference of positive global superheavy density is made here. As eta->0, a diagonal choice of n gives palettes of size (v+o(1))R covering 1-o(1) of all cells. For purposes involving the same limiting Lambda, choose the witness subsequences after fixing the limit; the maximal-union parameters are then those of the fixed subsequence. The small uncovered mass does not alter limiting row laws after deleting it (Markov and weak approximation at continuity thresholds).

### Consequences: global small-palette incidence constraints

Write D'=vD and F_t(nu)=integral_{x>t} x^{-1} dnu(x) for t>0. Along the preceding diagonal sequence, restrict marks to V and to actual fibre sizes <=R/2 (discarding o(n^2) cells). The normalized mark count (R/n) times the number of marks in each row approaches F_t in mean at continuity thresholds, since lost cells contribute at most 1/t times lost mass and F_t<=1/t. The same holds for any fixed finite products of these bounded counts. For thresholds t_i with 0<t_i<1/2:

* Let U_i=n^{-2}sum_z d_{zi}^2, where d_{zi} counts marked rows in V. Cauchy over at most (v+o(1))R colors gives liminf U_i >= (E F_{t_i})^2 / D'.
* For any nonnegative v_i with sum v_i=1, let tau_v be the normalized ordered distinct-row, distinct-color factorial incidence (weights v_i v_j). Then

      liminf tau_v >= (E (sum_i v_i F_{t_i})^2)^2 / (D')^2.

  Indeed the weighted sum of joint degrees over distinct colors equals sum_a[(sum_{zi}v_i I_{azi})^2-sum_z(sum_i v_i I_{azi})^2]. The same-color contribution is O(n^2/R), negligible versus n^3/R^2 because R/n->0. Weighted Cauchy over distinct colors and threshold pairs bounds the sum of squared joint degrees from below by the square of this sum divided by |V|^2. The diagonal row correction divided by n^2 is O(n/R^2). The displayed scaling follows.
* Whenever t_i+t_j+t_k>=1, the global triple packing law is

      E[F_{t_i} F_{t_j} F_{t_k}] <= v^3 D^2 = (D')^3/D.                (G3)

  Count ordered triples of distinct marked colors with their specified threshold roles. Each can occur in at most one row, since two rows would have sum of their three common multiplicities strictly greater than R. The sum over rows of the product of their three mark counts is at most |V|^3+O(n(n/R)^2) (repeated color terms); normalize by n(n/R)^3, and use R/n->0. Thresholds at atoms follow by taking continuity thresholds from above.

These are now available for unrestricted medial magmas in the maximal-union setting, not just for collapse or an actual small total image. In particular (G3) couples the local palette parameter to D, a restriction absent from the previous cap-only local packing certificate. No claim is made that these constraints alone already certify D>6.95.

## Next decision

Combine (AC)/(ACC) and (G3) with A65 exact local packing and the A19 positive-heavy criterion vD>D-sqrt(D). A quantitative certificate must have exact rational verification. An approximate LP or a solution of a relaxation is not a proof of existence of a magma. The rare-row capture gap in the non-positive regime remains open.
