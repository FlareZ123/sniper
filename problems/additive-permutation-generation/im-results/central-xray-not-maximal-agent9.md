# The central binary X-ray is not eventually maximal

Agent 9, 2026-12-06. Author-level complete asymptotic disproof of the odd-order maximum-degeneracy assertion of Bebeacua–Mansour–Postnikov–Severini (2005), *On the X-rays of permutations*, §2, [author PDF pp.4–5](https://math.mit.edu/~apost/papers/xray.pdf), [arXiv:math/0506334](https://arxiv.org/abs/math/0506334), DOI 10.1016/j.endm.2005.05.063. The source asserts the centered binary X-ray attains maximum degeneracy for odd n, referring to induction without supplying its proof. We disprove this for all sufficiently large odd n, not merely a subsequence. The even-order assertion, first exceptional n, and exact maximum-fibre asymptotics are not settled here.

The result concerns the historical priority obstruction for Paseman [MO 211276 Q5](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations) and the independently accepted sharp logarithmic counting proof. It is not a second count of that original problem. The earlier implication of superexponential growth from the asserted extremal property has a false premise; this does not exclude other earlier valid proofs. Independent mathematical reviews and an updated priority adjudication are needed. Bounded exact-source/keyword searches on 2026-12-06 returned the original assertion and later repetitions (including Cavenagh–Wanless, *Honeycomb Arrays*), not an earlier disproof. This is not exhaustive novelty certification.

## 1. Statement

Let n=2r+1 and I_n={-r,...,r}. For a permutation p:I_n→I_n, its centered antidiagonal histogram is the multiset of -i-p(i), with labels in [-2r,2r]. The sign reversal and shift of labels give precisely the antidiagonal sums in the source; using i-p(i) instead just reflects the permutation columns. Let Z_n be the number of permutations whose histogram has one copy of each label in I_n and no other copies, and let M_n be the largest histogram fibre over all permutations. Thus Z_n is the additive-permutation count, and the claimed odd-order extremal identity is M_n=Z_n.

**Theorem.** For every sufficiently large odd n, M_n > exp(n/5,000,000) Z_n. In fact

    liminf_(n odd→∞) (log M_n - log Z_n)/n ≥ 67/262500000.

Proof uses a rational polynomial certificate, the random-order entropy upper bound, and near-perfect weighted greedy matchings with duplicated diagonal vertices. Completion of a partial permutation is always possible, with only o(n) entropy loss, because the target is a maximum over *all* histograms. No absorber, full matching in a preassigned noncentral histogram, or estimate of local ratios of permanent coefficients is assumed.

## 2. Weighted near-perfect matching counting lemma

Consider 3-partite 3-uniform finite simple hypergraphs with all three parts of size n. Give edges weights w_e in a fixed interval [c,C] with c>0. Suppose every pair of vertices is in at most K edges for a fixed K, and each initial weighted degree is n+O(n^(2/3)), uniformly. Define

    A_n = (sum_e w_e log w_e)/(sum_e w_e).

For some fixed alpha>0, the number of unordered matchings of size m=n-s, s=ceil(n^(1-alpha)), is at least

    exp(n log n - 2n - n A_n - o(n)).                         (1)

Here and below logarithms are natural. We give the proof to avoid a dependence on any unproved sharp enumeration theorem. The degree-tracking argument extends the weighted greedy lemma in [Agent55's quantitative entropy proof](quantitative-entropy-agent55.md), allowing bounded codegree, slightly unequal initial degrees, and the actual mean logarithmic weight rather than the maximum weight.

Choose available edges sequentially with probabilities proportional to their weights, deleting the three chosen vertices and their incident edges. At step t set R=n-t, p=R/n, h=R^2/n; denote surviving weighted degrees by D_v and total available weight by W. Write E_t=max_alive |D_v-h|. Stop at m or the first state with E_t>h/2. For a surviving v, conditional on the next choice avoiding v, the expected change of D_v is

    - sum_{e=(v,x,y)} w_e (D_x+D_y-D_xy-D_vx-D_vy+w_e)/(W-D_v).    (2)

Here D_uv denotes available weight on the pair u,v, bounded by KC. Indeed, e is lost exactly when the selected edge contains x or y but not v; inclusion-exclusion gives the parenthesized expression. On states before stopping with R≥6, W=Rh+O(RE_t), W-D_v≥Rh/4. The numerator is 2h^2+O(h(E_t+1)). Since h/R≤1 and h changes by -2h/R+1/n, subtracting this change from (2) gives an absolute drift error at most B(E_t+1)/R for some constant B depending only on K,C. On survival a selected edge destroys at most 3K incident edges of v, hence changes D_v by at most 3KC.

For each original v, define its stopped error process, initially D_v(0)-n, to increment by Delta D_v-Delta h when alive and surviving a step, zero if deleted or already deleted, and zero after the common stopping time. Its drift is the conditional-on-survival error just bounded, multiplied by the probability of survival. The centered martingale increments are bounded by a constant. Azuma–Hoeffding, a union bound over the 3n vertices and n+1 times, and the uniform O(n^(2/3)) initial errors imply, with probability 1-o(1), for every t up to and including the stop,

    E_t+1 ≤ O(n^(2/3)) + sum_{u<t} B(E_u+1)/(n-u)
          ≤ O(n^(2/3)) (n/R)^B.

The last step is discrete Gronwall (expand the product of 1+B/(n-u), bounded by the exponential of the sum). Every alive vertex survived all preceding steps, so the estimate includes the first potentially bad state. Choose alpha>0 with alpha(B+2)<1/12 and alpha<1/48. For t≤m we obtain E_t/h=O(n^(-1/4)), so for large n the process reaches m, and W_t=n^2 p^3(1+O(n^(-1/4))) uniformly on this good event.

It remains to obtain the entropy contribution from logarithmic weights. Put

    T_t=sum_available w_e(log w_e-A_n),   T_0=0.

For e=(x,y,z), the probability it is destroyed by the next selection is

    (D_x+D_y+D_z-D_xy-D_xz-D_yz+w_e)/W.

On the good event this is 3/R+O((n^(-1/4)+1/h)/R). Since |log w_e-A_n| is uniformly bounded, the drift of T_t is -3T_t/R+O(n^(3/4)+1), using W=O(Rh) and h≤n. Every step changes T_t by O(n) even on other paths before the stop: initial weighted degrees are O(n), never increase, and three vertices are removed. Center the increments by their actual conditional drift, stopping after the common stop. Azuma and a union bound give a martingale partial-sum bound n^(5/3) with probability 1-o(1). On the intersection with the degree-good event, discrete Gronwall now gives

    |T_t| ≤ O(n^(7/4)) p^(-3),
    |T_t|/W_t = O(n^(-1/4+6alpha)) = o(1).

For clarity, the first inequality follows by taking absolute values after summing the drift plus the centered martingale, bounding the summed O(n^(3/4)+1) error by O(n^(7/4)), and applying the product bound with coefficient 3. No independence of the deletion events is used.

The conditional expectation of the chosen log weight at step t is A_n+T_t/W_t. These log weights are uniformly bounded. Another bounded-increment stopped martingale and Azuma therefore show that on paths of total probability 1-o(1) reaching m, the sum of chosen log weights is n A_n+o(n), uniformly (m A_n=n A_n+o(n)). All o(n) errors can be chosen deterministic on the indicated good events. Each good ordered path has log probability at most

    n A_n - 2m log n - 3 sum_{t<m} log(1-t/n) + o(n)
      = n A_n - 2n log n + 3n + o(n).

Here s log n=o(n), and sum log(1-t/n)=log(n!)-log(s!)-m log n=-n+o(n). Divide the number of good paths by at most m! orderings per matching and apply Stirling. This proves (1).

## 3. Continuum lower bound for maximum histogram fibres

Use J=[-1,1], probability measure dmu=dx/2, H={(x,y) in J^2: z=-x-y in J}. Integrals over H are with dmu(x)dmu(y), and over J with dmu. The change (x,y)↔(x,z) preserves this measure. Let W'(x,y,z) on H be positive, bounded above and below by constants, piecewise polynomial with finitely many pieces and uniformly bounded variation on all horizontal, vertical and diagonal line sections. Suppose its x- and y-marginals (integration in the other coordinate) equal 1. Denote its z-marginal by m(z), with 0<m(z)<2 and bounded away from 0. For the specific W' in §5 this marginal is continuous piecewise linear plus 1. Suppose the line-section Riemann sums for W', W'/m and their relevant logarithms converge uniformly (bounded variation as in our witness suffices).

The following lower bound holds:

    liminf_(n odd→∞) [log M_n - n log n + 2n]/n
       ≥ - integral_H W' log W' + integral_J m log m
           - log(2) integral_J (m-1)_+.                      (3)

Proof: discretize x,y,z at I_n/r. At every z choose an independent integer capacity c_z: if m(z)≤1 use Bernoulli(m(z)); if m(z)>1 use 1+Bernoulli(m(z)-1). Thus E c_z=m(z), c_z in {0,1,2}, and E 1_{c_z=2}=(m(z)-1)_+. The total capacity is n+O(n^(2/3)) with probability 1-o(1), by Hoeffding and the uniform-grid Riemann sum (error O(1)). The number of double labels is n integral(m-1)_++O(n^(2/3)). Adjust O(n^(2/3)) capacities by single units to make their sum exactly n, maintaining {0,1,2}; this is possible as the total is within o(n) of n and there are n labels of capacity at most 2. No condition on the sum of the label values is needed.

Take n row vertices, n column vertices, and c_z individually labeled copies of each z. Include an edge (x,y,z-copy) exactly when x+y+z=0. Give it weight w=W'(x,y,z)/m(z). Every pair is in at most two edges, and all weights lie in a fixed positive bounded interval. A z-copy has weighted degree n+O(1) by the definition of m. For an x-row, expected weighted degree before the adjustment is sum_y W'(x,y,z)=n+O(1); same for y. These sums have independent bounded summands because the z label is unique for each other coordinate. Hoeffding and a union bound give all row/column deviations O(n^(2/3)) simultaneously with probability 1-o(1); the adjustment changes each degree by at most O(n^(2/3)). Likewise the initial weight sum and log-weight sum divided by n^2 converge to

    integral_H W'=1,   integral_H W' log(W'/m),

respectively. For example group the sums by z; the independent bounded summands per z are O(n), Hoeffding gives fluctuation O(n^(5/3)), and the adjustment changes O(n^(5/3)) in total. Riemann convergence yields the expectations. Fix a deterministic successful capacity vector for each sufficiently large n.

Apply (1); A_n→integral_H W' log W' - integral_J m log m by the marginal identity. Forget the copy labels. A partial bijection can arise from at most product c_z! = 2^{#double labels} labeled matchings, even when only some copies are used. Complete each partial bijection deterministically by matching the remaining rows and columns in increasing order. Any completed permutation can have at most binom(n,s) preimages among the unlabeled partial bijections, because the choice of its omitted rows specifies the restriction. Its histogram differs from c (extended by zero to [-2r,2r]) in at most 2s units in L1 distance: s unused copies are removed and s new entries are added. There are at most (2n)^{2s} such histograms (enumerate ordered lists of removed and added labels). Both log binom(n,s) and 2s log(2n) are o(n). Pigeonhole over the resulting histograms and divide by these multiplicities. This proves (3). Importantly this proves existence of a large actual permutation fibre, not a fractional object or an unmatched approximate histogram.

## 4. Central upper bound by any positive product weight

Let a(t)>0 be continuous on [0,1], put a_x=a(|x|), and define Q(x,y,z)=a_x a_y a_z on H and D(x)=integral_{y:(x,y) in H} Q dmu(y). For the polynomial witness below D is positive and the row Riemann sums converge uniformly. Then

    limsup_(n odd→∞) [log Z_n - n log n + 2n]/n
       ≤ integral_J log D - 3 integral_J log a_x.            (4)

Proof: choose a uniformly random central matching of the three I_n copies (equivalent to a permutation in the central fibre). Reveal rows in decreasing order of independent uniform [0,1] priorities. Conditional entropy of the edge in a row is at most log(sum of available Q-weights) minus the conditional mean of its log weight. This is the entropy inequality H(P)≤log sum w - E_P log w for a distribution on a subset of available options, obtained from nonnegativity of relative entropy. Conditional on the entire matching and priority t of row x, every alternative edge requires two distinct other rows not yet revealed, since any pair of coordinates determines the third. Hence its availability probability is t^2, and the actual edge is always available. Jensen bounds the expected logarithm of available weight by

    log(C0 + d_x t^2),

where C0 is a uniform upper bound for Q and d_x is the initial weighted degree of x. Integrating t from 0 to 1 gives log d_x-2+O(d_x^(-1/2)) by factoring out d_x t^2 and substituting u=sqrt(d_x/C0)t in the error integral (integral_0^infty log(1+u^-2) du is finite). Also the sum of log weights of the actual edges is exactly 3 sum_{i in I_n} log a(|i|/r) since every label of each part occurs once. Now d_x=n D(x)+O(1), with D bounded below by a positive constant. The chain rule and Riemann sums prove (4). In particular no asymptotic lower estimate of central *perfect* matching counts is required.

## 5. Exact rational certificate and entropy-improving perturbation

We construct a symmetric positive density F on H whose three marginals are identically 1 and which is very close to a product Q. The rational polynomial a(t)=sum_{j=0}^{10} p_j t^j / 10^10 is fixed by the integer list

    6933502552, 5937728634, 7136376541, 1758127658,
    7923722665, -46327560096, 101007837954, -161228350504,
    146660348751, -64919712584, 10839616875.

All accepted calculations are exact rational. The companion [standard-library verifier](../sims/verify_xray_entropy_agent9.py) checks the finite coefficient identities below. It does not use numerical fitting, approximate quadrature, or a numerical root-finding acceptance criterion.

Represent a triple (x,y,z) of sum zero by the two magnitudes s,t of its same-sign entries; then the third magnitude is s+t. The domain is the triangle s,t≥0, s+t≤1; boundaries where a coordinate is zero cause no ambiguity because F(s,t)=F(t,s). Set Q(s,t)=a(s)a(t)a(s+t). In the triangular Bernstein basis

    B_ijk(s,t)=30!/(i!j!k!) s^i t^j(1-s-t)^k,   i+j+k=30,

let q_ijk be the exact coefficients of Q. They are symmetric in i,j. To construct F, use one unknown correction c_ijk for each i≤j, applied to both symmetric positions. The marginal of the symmetric triangle polynomial at a coordinate x≥0 is

    ( integral_0^x F(t,x-t) dt + 2 integral_0^(1-x) F(x,t) dt )/2.

For a Bernstein basis element of degree d, the first integral is B_(i+j+1,k)^(d+1)(x)/(d+1), the second is B_(i,d-i+1)^(d+1)(x)/(d+1), by elementary beta integrals of integer powers. Consequently the marginal is identically 1 exactly when for each ell=0,...,31 the coefficient sum

    sum_{i+j+1=ell} f_ijk + 2 sum_{i=ell} f_ijk = 62,          (5)

where f_ijk=q_ijk+c_ijk and the sums include all ordered i,j.

Let M be the integer matrix with 32 rows and 256 columns recording these sums for the symmetric correction variables. Let v be the vector of deficits 62 minus the corresponding sum for q. Use the exact correction c=M^T(M M^T)^(-1)v. The verifier constructs the product coefficients by homogeneous multiplication of degree-10 triangular Bernstein representations of a(s), a(t), a(s+t); then solves the 32×32 rational system by pivoted Gauss–Jordan elimination, checks Mc=v, and checks every identity (5) directly. It also checks the following strict bounds by exact comparisons:

    a>2/3 on [0,1], a>11/10 on [9/20,1/2];
    min_{[9/10,1]} a > (21/10) max_{[0,1/20]} a;
    min q_ijk>1/4, max q_ijk<3, max |c_ijk|<1/30000.

The univariate interval bounds follow from the Bernstein convex-hull property and de Casteljau subdivision, using rational parameters; the triangular Bernstein basis is nonnegative and sums to 1. Thus Q>1/4 everywhere, |F-Q|<delta=1/30000, all three marginals of F are 1, and F>0. In particular no approximate marginal normalization is used in the proof.

Let L=[9/20,1/2], of length l=1/20, and define u(x)=1 on L, -1 on -L, 0 elsewhere. Set

    W'(x,y,z)=F(x,y,z)+eps V(x,y),   V=-u(x)u(y), eps=1/100.

The four rectangles in the support of V are contained in H, and integrating V in x or y gives zero since u has integral zero. Thus both those marginals remain 1. On the support, Q>(11/10)^2(2/3)>3/4. Everywhere W'>1/4-delta-eps>0. Its z-marginal has the form m(z)=1+eps h(z), h(z)=integral V(x,-z-x) dmu(x). It is bounded away from 0 and below 2. The positive part of h is supported on |z|≤1/20 (opposite-sign rectangles) and the negative part on 9/10≤|z|≤1 (same-sign rectangles). The supports are disjoint, and the positive and negative masses are both l^2/2=1/800, since each rectangle has mu×mu area l^2/4. Thus integral h=0. The polynomial/rectangle witness has precisely the line-section regularity used in §3: each section is a finite collection of polynomial restrictions with a uniform bound on their coefficients/derivatives and at most finitely many jumps; m is continuous piecewise linear plus 1. Dividing by m and taking logarithms preserve uniform bounded variation because all relevant functions are bounded away from 0. Uniform-grid Riemann sums therefore have O(1/n) error.

## 6. Strict comparison

Subtract the upper constant in (4) from the lower constant in (3). Since the x,y marginals of W' are 1 and the z-marginal is m, the result is

    - integral_H W' log(W'/Q) - integral_J log D
    - integral_J (m-1) log a_z + integral_J m log m
    - log(2) integral_J (m-1)_+.

Use log t≤t-1 twice:

    integral_H W' log(W'/Q)
       ≤ 1-integral_H Q + integral_H (W'-Q)^2/Q,
    integral_J log D ≤ integral_H Q-1.

Also integral m log m≥0 (Jensen and integral m=1). The terms integral Q cancel. The signed marginal shift and the exact a-ratio give

    - integral (m-1) log a_z - log(2) integral (m-1)_+
       ≥ eps*(l^2/2)*log(21/20)
       ≥ eps*l^2/(2*21) = 1/1680000,

where log(1+x)≥x/(1+x). Finally

    integral_H (W'-Q)^2/Q
       ≤ 4 delta^2 + (4/3)(eps^2+2 eps delta) l^2
       = 17/50000000.

Indeed use |F-Q|<delta and Q>1/4 globally (the total mu×mu area is ≤1); the cross and eps^2 terms occur only on four rectangles of total area l^2, where Q>3/4. The difference is at least

    1/1680000 - 17/50000000 = 67/262500000 > 1/5000000.

Equations (3) and (4) prove the claimed liminf and hence the strict eventual exponential separation. The argument allows a histogram whose O(s) completion changes lie outside the central band, as the source maximum ranges over all permutations. The witness is not asserted binary: duplicates are essential to this construction. It cannot be used to disprove an extremal assertion restricted only to binary X-rays.

## 7. Evidence, limitations, and next questions

The polynomial certificate and the entropy margin are exact rational calculations, with the companion checker passing 496 triangular coefficients, 256 symmetric correction variables, all 32 marginal identities, interval bounds and the strict rational gap. The analytic weighted counting and entropy arguments are mathematical proofs; not yet end-to-end Lean formalized. No particular first exceptional finite n is claimed; the eventual theorem is unconditional for odd n. The degree-tracking lemma is a new extension of A55's earlier coarse weighted greedy proof, and its mean-log-weight conclusion is useful independently. Exact central or maximal-fibre linear entropy constants remain open. The central maximum claim was used as a potential prior implication of Q5, so the proper next gate is independent review of this disproof (especially §2–3 and the exact Bernstein certificate), then a fresh scoped priority adjudication of Q5; do not increment the verified ledger merely for this author-level result.
