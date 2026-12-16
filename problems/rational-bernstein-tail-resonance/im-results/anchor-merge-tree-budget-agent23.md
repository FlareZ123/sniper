# Uniform growing-anchor degree budget, resonance, and compensated cloud profiles

Agent 23, 2026-12-13, issue #4265. Author-level analytic result; independent review and external priority pending. The new estimate makes the constant in A23's fixed-cone theorem independent of the number of anchors, and preserves the sharp unrestricted resonance term rather than multiplying it by an anchor-count factor. It also supplies new variable-width full-span cloud budgets to A85's compensation theorems.

## 1. Statements

Fix d>=2, real N>1, 1<p<infinity, s>0, 1/tau=1/p+s/d, beta=d/p. Write B=dot B^s_(tau,tau) with the source's fixed annular cutoff. For a finite rational sum

    F(x)=sum_(i=1)^n a_i (w_i^2+|x-b_i|^2)^(-N), w_i>0,

assume F in L_p and that every atom is assigned to one of g nonempty anchor groups with

    |b_i-c_(j(i))| <= D w_i.                                (1)

Here D is fixed, but 1<=g<=n is arbitrary and can grow with n. There is NO width ratio, inter-anchor separation, or separate group integrability condition.

**Theorem A.** Off beta in 2N+Z_(>=0),

    ||F||_B <= C(d,N,p,s,D) n^s g^(s/d) ||F||_p.            (2)

The constant is uniform in g, all atom parameters, and all coefficients. Near any admissible resonance beta_*=2N+K<d, K a nonnegative integer, with beta in a sufficiently small fixed neighborhood and delta=|beta-beta_*|>0,

    ||F||_B <= C [n^s g^(s/d)+(n/delta)^(s/d)] ||F||_p.     (3)

Here C is independent also of delta. The resonance term is the same as in A71's unrestricted estimate: no g multiplier or log g in either term. These upper estimates recover A23's fixed finite anchor bounds and give quantitative improvement over the general n^[s(1+1/d)] term whenever g=o(n). The n^s lower already holds with one anchor, and the sharp resonance lower holds in the ranges proved in A23's resonance manuscript (A109 independently has the minimal single-cone threshold on a positive parameter ray). No matching g-dependent lower is claimed.

**Theorem B.** The following new budgets may be used in the real-power compensated radial and spatial cloud theorems of A85. For a cloud of m_j atoms admitting g_j width-relative anchors as in (1), with a uniform D, take the individual d-degree budget

    D_j = (g_j+1) m_j^d,                                    (4)

or the minimum with any previously valid smaller budget. For radial groups A_i in [a_j,b_j] around a common anchor, use A85's separation a_(j+1)/b_j >= A m_j m_(j+1). For spatial clouds, put b_j^*=max A_i about each cloud's chosen anchor and use A85's separation |c_j-c_k|>=A max(m_j b_j^*,m_k b_k^*). Only the FULL sum is assumed L_p. Then

    ||F||_B <= C (sum_j D_j)^(s/d) ||F||_p.                  (5)

In particular, for a uniformly bounded number of width-relative anchors per cloud, the sharp worst-case budget is m_j^d, permitting unbounded within-cloud width ratios and genuine full-span configurations. In the integrable-atom regime 2Np>d the resulting profile is sharp in the uniform worst-case sense for every list of capacities, using sufficiently separated near-coincident co-centered lower examples. For proper-subspace or integer clouds retain the already smaller sum-radius spatial separation; no unrestricted fractional sum-radius claim is made here.

## 2. Pinned dependencies

* [A23 null selector, additive active/multipole inverse and stopping argument](width-relative-anchors-agent23.md), blob 756e1bf008368a77f0a457438f9cfd95108f3ddc, Sections 2--5.
* [A23 fixed-anchor near resonance](width-relative-resonance-agent23.md), blob 2deedc5957acd8be64abb22a513a928b0e7e1d0b, Sections 2--4.
* [A71 null-coordinate continuation](null-coordinate-linear-degree-agent71.md), blob 182ef7f8d3b852ee2bd7e1de9cb7a5795b4317fd, Sections 2--6.
* [A71 compressed gap geometry](compressed-variable-gap-degree-agent71.md), blob 1b908e22752dbef695a7ea9d2e23a7926d1d5b33, Sections 2,6; [A71 uniform resonance](uniform-resonance-mode-agent71.md), blob ba3a4e84af431e76bf3291b14bec62bf71cbe34f, Sections 2,3 and Appendix.
* [A85 compensated radial groups](compensated-radial-groups-agent85.md), blob 091f420c525e3cd9d5fba79ce8a9c2878bcb9061, Sections 2,4--6; [A85 separated spatial clouds](fractional-separated-clouds-agent85.md), blob 10e9aaebcf2aaef921022503617e53f56f9252c9, Sections 2,4--6.
* [A46 sharp radial lower](real-rational-finiteness-radial-lower-agent46.md), blob bcf6a9caa78072a71a42672791c5d1068d5c16d9. For independent one-ray minimal resonance witness see [A109](dense-cloud-resonance-localization-agent109.md), blob d4c571c7dfdefada3299344a9fa8969e0ef8f813.

All analytic dependencies are used at their stated author-level strength; no new counted original solution.

## 3. Macro Whitney tree and safe radial circles

Discard unused anchors and put v_j=min_(i:j(i)=j) w_i. Set

    R_j(x)=(v_j^2+|x-c_j|^2)^(1/2),  R_*(x)=min_j R_j(x),
    rho_i(x)=(w_i^2+|x-b_i|^2)^(1/2).

The triangle inequality and (1) give, with constants depending only on D,

    rho_i(x) ~_D w_i+|x-c_(j(i))|,
    min_i rho_i(x) ~_D R_*(x).                              (6)

For the upper comparison of minima choose the minimum-width atom at a minimizing macro anchor. Use a nearest-width Whitney partition for R_* with sufficiently small fixed side-length parameter depending on D. Every analytic local inverse for the true nearest-width partition applies to these comparable cubes, and their enlarged supports have uniformly bounded overlap.

At a cube center assign a minimizing macro anchor and the dyadic index k with R=2^k<=R_*(x_Q)<2R. At threshold A R, activate macro labels with v_j<=A R and join those with |c_j-c_l|<=A R. Use the connected component C containing the minimizing anchor. Call (C,k) good when its macro diameter and largest macro width are at most R/L, with L a sufficiently large FIXED constant depending on D. Take the threshold A sufficiently large relative to L and D. The MST argument of A71, applied to the g macro labels with widths v_j, gives O_D(g) bad assigned cubes and O(g) good intervals I_C=[a_C,b_C] of integer indices, with b_C possibly infinity for the root. There are O_D(1) assigned cubes per good layer. Fix a representative macro center c_C in each component, and use the exact same representative throughout its interval. More explicitly, the edge-weight sum plus width sum charges each bad cube count at scale R by O((sum edge weights+sum macro widths)/R). Every edge and width contributes a geometric sum O(A) over eligible scales. This is independent of g. Good cubes have |x_Q-c_C|~R and ell_Q~R, with fixed small Whitney proportionality.

For a good layer k the near macro anchors have |c_j-c_C|<=R/L. Every outside macro anchor either has v_j>A R or |c_j-c_C|>A R. Let

    A_(i,C)=(w_i^2+|b_i-c_C|^2)^(1/2).

For every real unit theta and every r in [R/32,32R],

    rho_i(c_C+r theta) >= c_D (r+A_(i,C)).                  (7)

To verify this choose L>=128. For j in C, |c_C+r theta-c_j|>=r-R/L>=r/2, and A_(i,C)<=C_D(w_i+R/L), so (6) proves (7). For j outside C, w_i+|c_j-c_C|>=A R; subtract r<=32R to see w_i+|c_C+r theta-c_j|>= (w_i+|c_j-c_C|)/2 for A>=64. Equation (6) and A_(i,C)<=C_D(w_i+|c_j-c_C|) finish the proof. In particular (7) holds on the WHOLE angular sphere with constants independent of the number and positions of anchors.

A23's Section 3 radial-selector proof only needs its safe-cap hypothesis at the chosen cut and during radial propagation from that cut to its 1/16 and 16 multiples. Thus (7) supplies exactly the uniform hypothesis for cuts r in [R,2R] at ANY good index, including its endpoint indices. We may choose the same fixed angular cap at every good cut by rotation; there is no g-dependent cap shrinkage. The averaged logarithmic product selection, normalized null moments, complex-chart observation, and separated-circle Cauchy extraction give the two exact multipole coefficient estimates (9) of that manuscript, with exp(C_D n) loss and fixed angular neighborhoods. At the final circles, near and far groups individually have the factor-16 radial separation used there; no information about macro geometry beyond the propagation range is needed.

## 4. A weighted stopping budget and total radial-node charge

For each good interval I=[a,b] with representative c=c_C, put u_i=log_2 A_(i,C). Retain as nodes only u_i in [a-2,b+2], omitting the upper restriction if b=infinity. Denote the atomic counting measure by mu_I and its mass by m_I. We claim

    sum_I m_I <= C_D n.                                    (8)

Indeed a retained node has some integer k in I with |k-u_i|<=3 (round to the nearest interval index, including an endpoint). Thus A_(i,C)~R with ratio at most 8. Choose A above also so that c_D A>16, where c_D is the fixed constant in A_(i,C) >= c_D (w_i+|c_j-c_C|), which follows from (1). The macro anchor j(i) must be in C: otherwise its width or center distance exceeds A R and so A_(i,C)>8R. For j(i) in C the macro distance is <=R/L. Taking L sufficiently large relative to 8C_D, the two-sided comparison A_(i,C)~_D w_i+|c_j-c_C| implies w_i~_D R. Therefore k lies within a fixed number of indices of log_2 w_i. At each such k the macro anchor belongs to a unique threshold component, which has at most one good interval. Assigning each retained occurrence to such k charges the atom only O_D(1) times. This proves (8), including repeated radii and collisions.

For any finite positive measure mu with mass m (possibly zero), global number n>=1, and fixed r_*>=1, set

    r_mu(k)=inf{r>=r_*: r mu([k-r,k+r])>=n},  k in Z,

with value infinity if m=0. The strong stopping lemma in A23 Section 5 has the weighted form

    sum_(k in Z) (n/r_mu(k))^2 <= C n m.                    (9)

For completeness, for each finite r=r_mu(k) choose a dyadic length ell with 4r<=ell<8r and one of the at most two dyadic intervals of that length meeting [k-r,k+r] with mass >=n/(2r). Its length times its mass is >=n, and its triple contains k. The contribution at k is at most C n^2/ell^2. Summing over good dyadic intervals (length>=1, length times mass>=n) bounds the total by C n^2 sum_good 1/ell. Every good interval contains a minimal good descendant, possibly itself. Assign it to one such descendant. Minimal good intervals are disjoint, and the inverse lengths of the assigned ancestors of a minimal L sum to <=2/|L|<=2mu(L)/n. Hence sum_good 1/ell<=2m/n. Infinite ancestors are harmless by monotone summation. The infimum obeys the required mass inequality by right continuity for closed intervals; the empty-measure case is trivial. This proves (9).

Applying it to each mu_I and using r_mu>=1, d>=2, gives the GLOBAL budget

    sum_I sum_(k in Z) (n/r_(mu_I)(k))^d <= C_D n^d.        (10)

Indeed multiply the quadratic sum by n^(d-2) and use (8). This part of the degree cost has NO g factor.

## 5. Degree approximation within each good interval

Write bdy_I(k)=min(k-a,b-k), dropping the infinite upper endpoint, and r_k=r_(mu_I)(k). For k sufficiently far from the finite endpoints and r_k sufficiently large, choose an integer h comparable to min(r_k,bdy_I(k)) with a fixed small proportionality, so h>=h_0, k-h and k+h lie in I, and h+C_4<r_k if r_k is finite. The constant C_4 is fixed; if h or r_k would be bounded below the fixed thresholds, simply use the original degree n inverse.

At cuts in the dyadic ranges k-h and k+h apply Section 3. Retain the active atoms between the cuts and truncate the two exact multipole strings to degree J=J_0+ceil(C n/h), exactly as A23 Section 4. The retained u_i lie in [k-h,k+h+1] contained in [a-2,b+2]; their count is <=mu_I([k-h-C_4,k+h+C_4])<n/(h+C_4) when the stopping threshold has not been reached. If mu_I=0 this count is zero. The active-plus-two-multipoles inverse thus gives on every assigned cube

    ||partial^alpha(chi_Q F)||_p
      <= C_a (M_Q/ell_Q)^|alpha| V_Q,
    M_Q <= C [1+n/r_k+n/(1+bdy_I(k))],
    V_Q=u_Q+C exp(-n)2^(-epsilon h)||F||_p,                 (11)

for each fixed |alpha|<=a; u_Q=||F||_(Lp(3Q)). The error term is omitted when using the original n-degree bound. The displayed M_Q bound still holds in the small-r_k or small-boundary cases by increasing the fixed constant. In choosing h when r_k=infinity, use just the finite boundary distance; every good interval has finite lower endpoint. This model uses the actual signed F, with no separate norm assumption on selected atoms.

For each I mark dummy nodes at its finite endpoints and mark all true retained nodes. Let h_I(k) be distance to this finite set (at least one endpoint exists). Mark all bad cubes and all good layers with h_I(k)<=H=C_1 n+fixed as central. By (8) and the O(g) endpoint count there are O_D(n^2) central good layers, with O_D(1) cubes per layer. Choose H independent of delta when studying near resonance; only the high-order approximation and the fixed noncritical exponent gaps enter its choice. Equation (11) then gives sum_central V_Q^p<=C||F||_p^p by bounded overlap and exponentially small errors. The degree contribution from the constant 1 in (11) is O(n^2)<=O(n^d). The stopping contribution is O(n^d) by (10), and the endpoint contribution is

    sum_I sum_(k in I) [n/(1+bdy_I(k))]^d <= C g n^d,

by summing the convergent one-sided series at each finite endpoint. The O(g) bad cubes use M_Q=n. Therefore

    sum_central M_Q^d <= C_D g n^d.                       (12)

This separates the real-node cost O(n^d) from the geometric endpoint/bad-cube cost O(g n^d). It is the latter cost, not growing numbers of actual width octaves, that remains to be reduced to reach the unrestricted sharp exponent.

## 6. Deep gaps, annular overlap, and the uniform resonance term

For k noncentral in I, every actual u_i is at distance >=h=h_I(k) from k. This is immediate for retained nodes, and for omitted nodes follows from their lying beyond a finite endpoint. On the deep connected integer layers (after deleting the H-neighborhoods of nodes and endpoints), the near/far split of ALL original atoms is constant. There are O_D(n) such connected intervals by (8) and O(g) macro intervals. There are at most C_D n integer layers at every fixed unit depth interval h in [q,q+1), summed over the entire family, since each node or endpoint contributes at most two such integers.

Use A71's genuine-gap continuation at radii 2^(k-h+5) and 2^(k+h-5); these have factor-16 separation from all original parameter radii when H is large. The resulting exact Laurent exponents are {-2N-j:j>=0} and {j:j>=0}. Their multipole coefficient estimates have exp(C n) loss, with fixed angular neighborhoods. The omitted higher terms after fixed truncation order J_0 decay on the cube's complex enlargement by C exp(Cn)2^(-epsilon h)||F||_p in normalized units; choose J_0>max(0,beta-2N)+2 throughout the beta neighborhood under consideration. The mixed-multipole inverse gives bounded degree. Off resonance, every normalized exponent has fixed nonzero magnitude, yielding a summable deep mass bound C exp(Cn)2^(-epsilon' h)||F||_p. Its ell^tau norm is O(||F||_p) because H=C_1 n+fixed and the depth count is O(n).

Near beta_*, isolate the unique slow exponent -beta_* exactly as A71 and A23. On each deep interval L contained in I there is a fixed angular function c_L(omega) with

    r^beta |F(c_C+r omega)-c_L(omega)r^(-beta_*)|
             <= C exp(Cn)2^(-epsilon' h)||F||_p            (13)

on the enlarged layer shell, where epsilon'>0 is uniform near beta_*. The slow mode is absent if the near group is empty. The nonintegrable slow mode in the infinite root interval is zero by integrability. This uses actual fast/slow Laurent coefficients, not an upper estimate substituted for the slow mass.

The full annuli E_(I,k)={x:2^k<=|x-c_C|<2^(k+1)} over the good layers have **bounded overlap independent of g**. Indeed for any x on such an annulus R_*(x)~R: near macro anchors are all within R/L, with widths <=R/L, whereas outside macro anchors have width or distance >A R. Thus a point can meet only boundedly many scale indices. At a fixed index distinct good components have representative separation >A R, so their annuli are disjoint. This proves the claimed overlap.

The actual slow-mode shell mass on E_(I,k) is a_L 2^((beta-beta_*)k), a_L>=0 constant on each deep interval L by polar integration. By (13), the bounded overlap and the ell^p-summable fast errors give a total ell^p mass <=C||F||_p. The enlarged shell mass differs by only a fixed factor. For a geometric sequence of exponent of magnitude delta, on any finite or one-sided infinite interval, the ratio of its ell^tau and ell^p norms is <=C delta^(-s/d); this is A71's elementary geometric sum lemma, uniform in the indicated beta neighborhood. Holder across the O(n) deep intervals gives their total ell^tau mass <=C(n/delta)^(s/d)||F||_p. This estimate has NO g factor because BOTH the radial-node count and the annular overlap are uniform.

Finally apply A71's variable-degree compact-piece synthesis, valid also for tau<1, with (11), the bounded-degree deep estimates, and critical Holder using (12). The central contribution is <=C n^s g^(s/d)||F||_p, while the deep contribution is O(||F||_p) off resonance or O((n/delta)^(s/d)||F||_p) near resonance. This proves (2),(3), including all arbitrary widths and global-only cancellations.

## 7. Compensated profiles

For each radial or spatial cloud with its chosen expansion anchor c, A85 subtracts its exact low exterior homogeneous multipoles through floor(beta-2N) (none if beta<2N). Off resonance the removed terms are locally L_p at c, and the compensated H is globally L_p. In the spatial theorem, the local exterior observation bounds ||H||_p by a fixed multiple of the cloud's local raw L_p mass. No raw-coefficient bound is required.

A85's fixed finite-dimensional unit-hemisphere basis matches any tuple of these finitely many multipoles exactly. Upon shrinking the basis to radius eta and choosing its coefficients accordingly, its sum C_eta tends to the singular multipole string P in difference L_p, with all low multipoles exact. The surrogate G-C_eta is an actual L_p rational sum with <=m+C(d,N,p) atoms. Its original atoms satisfy the g_j anchor condition, and all correction atoms lie within a fixed width-relative cone about c: the fixed unit basis has positive minimum width. The cone constant can be increased to a fixed D' independent of eta,m,g_j and of the input parameters. Thus the surrogate has <=g_j+1 anchors and Theorem A bounds its quotient by C[(g_j+1)m^d]^(s/d). The surrogate converges in L_p to H. Each LP convolution converges pointwise by Holder; Fatou, valid also at tau<1, yields the identical estimate for H.

A85's radial stability/synthesis theorem uses only its linear inner/outer localization, separation, the actual compensated masses, and individual degree budgets. We have supplied a new budget (4) without changing those hypotheses. Its spatial version likewise uses only local exterior estimates, compensated core budget, fractional source recovery and compressed tails, all unchanged. In its truncated-core estimate the low multipoles and the cutoff contribute O(u_j), absorbed by D_j>=1. Hence both give (5). For a list of capacities and integrable atoms, the established co-centered sharp n^s lower permits near-coincident widths in a single cone. Arbitrarily large scale separation (radial) or translation separation (spatial), critical L_p normalization with masses proportional to m_j^(d/p), and finite LP-block disjointness saturate critical Holder as in A85. In particular the bounded-g_j profile is sharp as a worst-case over the stated separation class, not a lower for every fixed parameter list or every cancellation-dependent small capacity.

## 8. Status and next gate

New: uniform g dependence for arbitrary full-span real mixed powers without width-ratio restriction, and sharp additive resonance blow-up independent of anchor count; one weighted dyadic packing cost O(n^d) over ALL good intervals, not a separate n^d per interval. New cloud applications follow rigorously from the pinned compensation arguments. The g n^d endpoint/bad-cube cost remains, so the unrestricted mixed fractional endpoint is not solved. Earlier A109 already achieved the minimal single-cone resonance witness along a positive parameter ray; A23's parabolic curve is a different explicit construction, not a second threshold discovery. Analytic proof, independent review and external priority pending; no new original-problem count.