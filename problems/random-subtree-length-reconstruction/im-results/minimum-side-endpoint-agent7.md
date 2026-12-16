# Minimum-side endpoint cancellation: reconstructing arbitrary nested weighted trees

Agent 7, 2026-12-03, run `agent7-d10-20261203-cobalt-moment-91e8b3`, lease claim `de29eff148a78d26d832d53f19ad5a82d099dfc5`. Analytic partial reconstruction theorems for Evans–Lanoue Q1.1/Q1.2; independent review and external priority for the new criteria pending. Unlike the shallow-centroid theorem, the first two criteria impose no restriction on the topology or attachment vertices of the rest of the tree. No complete original-solution count increment.

## 1. Statement

Let T be a reduced unrooted tree on n>=4 leaves with strictly positive real edge lengths. Let W_j be the length of the hull of the first j leaves in a uniform random ordering. The target is uniqueness in the entire reduced positive weighted class from the full joint law, not merely uniqueness among trees satisfying an unobservable assumption.

If T is not a star, let a>=2 be the least smaller-side leaf count of an internal edge. A minimum side B is an oriented internal-edge side of cardinality a; both orientations are included when 2a=n. Write p(B) for its pendant-length multiset, s_B for their sum, w_B for the internal stem length, and t_B=s_B+w_B for the omission endpoint. The minimum sides are terminal stars. All the quantities or tests below are extracted from the law.

**Theorem A (isolated endpoint).** For a>=3, if any endpoint t_B is attained by exactly one minimum side, T is determined. This remains true if arbitrarily many ordinary a-subsets have the same omission loss. For a=2 the same conclusion holds whenever a singleton endpoint group can be certified by the tests below, including a maximal endpoint group of size one.

**Theorem B (separating profiles).** At the maximal minimum-side endpoint t*, let q be the number of minimum sides attaining it. Their individual pendant multisets and stem lengths are determined if either q<=a-1, or a>=3 and their stems are all equal. The latter condition is observable. If at least one recovered pendant multiset occurs exactly once and has an indicator on the recovered distinct multisets represented by a polynomial of degree at most a-2 in pendant multiplicities, T is determined, even if its minimum sides attach at unrelated vertices. In particular this interpolation condition is automatic when the number of distinct recovered multisets is at most a-1.

**Theorem C (common attachment, repeated profiles).** Under either profile-recovery condition in Theorem B, if all minimum sides attach directly to the leaf-count centroid, T is determined even when all profiles repeat. This attachment property is observable by the second-moment split-pair invariant, provided no balanced internal edge is present. Arbitrarily nested larger internal splits are allowed. More generally the final step applies to any law-certified group of recovered minimum sides with a common attachment vertex.

The arguments also allow endpoint groups to be processed in decreasing endpoint order as long as their profiles can be recovered. The maximum group alone suffices for the stated theorems.

## 2. Observable minimum-side structure

Let X be the leaf set, M=W_n, R_j the last j leaves, and D_j=M-W_(n-j), with D_0=0 and j<=n-2. The observed law determines n, M and the pendant multiset (the law of D_1). The exact mean split-length spectrum is prior work: see Lin, arXiv:2612.02091v1, Theorem 3.2. In particular a, or absence of internal edges, is observable. A star is already determined by its pendants.

For any R with |R|<=n-2,

    D(R) = sum_(x in R) p_x + sum_(oriented internal sides S contained in R) w_S.

Indeed each edge is lost exactly when one whole side is omitted. Every minimum side B consists of the leaves of a terminal star: otherwise an internal edge deeper inside its component would cut off a proper subset of B of size at least 2, contradicting minimality. Minimum sides are disjoint and distinct, since compatible tree splits of the same smaller cardinality are disjoint unless their oriented sides coincide; a reduced tree has no repeated edge split. The balanced case consists of the two opposite sides of its single edge.

For j<a there are no internal-side losses, so the first a-1 reverse increments p_i=D_i-D_(i-1) are exactly the pendant lengths of the first a-1 omitted leaves in order. At j=a,

    D_a = s(R_a) + w_B  if R_a=B is a minimum side,
          s(R_a)        otherwise.

Thus the only departures from a global pendant-only baseline are minimum sides, with positive shifts. Baseline collisions need not be excluded.

## 3. Weighted endpoint cancellation

For any real t define mu_k(t)=sum_(B:t_B=t) w_B^k. For k=1,...,a-1, these are observable. Conditional on the omitted a-set R, the observed p_1,...,p_(a-1) are a uniformly ordered sample without replacement from its pendants. For j>=1 with j<=a-1 an unbiased estimator of s(R)^j is

    A_j = sum_(set partitions pi of {1,...,j}) (a)_(|pi|) product_(i=1,...,|pi|) p_i^(|pi_i|),

where blocks are ordered by least member and (a)_d=a(a-1)...(a-d+1); A_0=1. Expanding the power of the sum by the equality pattern of the j leaf labels proves the formula. Therefore

    mu_k(t) = C(n,a) E[1_(D_a=t) sum_(j=0,...,k) C(k,j) t^(k-j)(-1)^j A_j].

Conditional on R the expectation inside is 1_(D(R)=t)(t-s(R))^k, which vanishes for ordinary a-subsets. In particular mu_1(t)=C(n,a) E[1_(D_a=t)(D_a-a p_1)]. For a>=3 the equality mu_1(t)^2=mu_2(t)>0 certifies exactly one minimum side at t by positivity of all stems. It is not a test for a singleton atom of the unweighted omission distribution.

A more general, crucial identity uses the prefix in the original (forward) ordering. Let d<=a-2, let h be any function of d pendant values, and let f be any function of the forward prefix lengths up to W_(n-a). Conditional on R, its internal ordering and the ordering of X\R are independent. Conditional additionally on the first d omitted labels,

    t - sum_(i<=d) p_i - (a-d)p_(d+1)

has conditional mean t-s(R). Consequently the law gives

    C(n,a)(a)_d E[1_(D_a=t) h(p_1,...,p_d)
                   (D_a - sum_(i<=d) p_i - (a-d)p_(d+1)) f]
      = sum_(B:t_B=t) w_B Phi_h(p(B)) E_B[f],                 (1)

where Phi_h(P)=sum of h over ordered d-tuples of distinct labeled members of multiset P and E_B is the uniform forward ordering on X\B. The case d=0 uses p_1, so it remains valid at a=2. Choosing h as indicators of a word of pendant values gives the mixed falling factorials of their multiplicities. By triangular change of basis, (1) holds for every polynomial Phi in the multiplicity vector of total degree <=a-2.

Write U_Y(z,u)=sum_(J subset Y) z^|J| exp(u hull(J)), with hull(empty)=hull(singleton)=0. Taking f=exp(u W_j), multiplied by C(n-a,j), for j=0,...,n-a, gives the observable polynomial

    V_(t,Phi) = sum_(B:t_B=t) w_B Phi(p(B)) U_(X\B).          (2)

The coefficients are finite exponential sums; regard them as formal series in u if desired. This proves not only an endpoint-weighted complement marginal mixture, but, by (1), the corresponding full forward-prefix mixture. It is a conditional, endpoint-resolved refinement of the earlier size-only weighted side spectrum.

For a>=3, d=1 and h(x)=x^r in (1), f=1, also give sum_B w_B sum_(p in B) p^r for every r>=1. At a certified singleton, divide by mu_1(t)=w_B and use the first a power sums and Newton identities to recover p(B). Equation (2) with Phi=1 recovers U_(X\B) after division by w_B.

## 4. Recovering a tree from a single terminal side

Given p(B), w_B and U_D for D=X\B, the root u_B of the terminal star is known, and its rooted marginal polynomial is

    F_B=product_(p in p(B)) (1+z exp(u p)).

The unrooted U_B differs only in its coefficient of z (replace sum exp(u p) by a). Let v_B be the attachment at the opposite end of the stem, and G be the rooted marginal polynomial of the component D rooted at v_B. The full law gives U_X. Every subset meeting both sides has hull length w_B plus the two rooted spans. Hence

    U_X-U_B-U_D+1=exp(u w_B)(F_B-1)(G-1).                   (3)

This determines G uniquely by exact division in the integral domain of exponential series polynomials (or its fraction field). Since both sides are nonempty, the divisor is nonzero. Lin's Lemma 2.2, building on Burghart's forest polynomial and a rational reduction, states that rooted subset-size marginal laws determine a positive weighted rooted tree, permitting degree two at its root. It applies to G: no other nonleaf degree-two vertex is introduced by cutting the stem. One may alternatively prove the needed rooted uniqueness directly by the t-adic Eisenstein method in `rooted-pd-eisenstein-agent25.md`: a planted branch polynomial H=1+exp(u w)(F_child-1) reduces at u=0 to (1+z)^m, has leading coefficient a unit and has H(-1,u) of order exactly one in u. The last fact follows because a nonleaf child has at least two nonempty branches and a leaf child has F_child=1+z. Eisenstein after shifting z proves irreducibility over the formal Laurent-series field. Normalize each factor by H(0,u)=1; the stem length is the negative coefficient of u in H(-1,u). Recover F_child and recurse. This proves rooted uniqueness without integrality assumptions.

Join the recovered rooted D to the known star by w_B. All recovered data are functions of the law, so this is uniqueness against arbitrary reduced positive weighted competitors. This finishes Theorem A for a>=3.

## 5. Signed decks and the maximal endpoint

For a multiset P of a pendants let deck(P) contain its a multisets of size a-1 obtained by deleting one labeled member; count multiplicities. The observed joint law of D_a and the first a-1 reverse increments determines the counts of pairs (endpoint, deck member) after multiplying probabilities by a*C(n,a) and forgetting order. Subtract the counts computed from all a-subsets of the global pendant multiset with no stem loss. The exact signed deck at each t is

    E_t=sum_(B:t_B=t) deck(p(B)) - sum_(B:s_B=t) deck(p(B)). (4)

Let t* be the largest t with mu_1(t)>0. Since every departure s_B is strictly below its own arrival t_B, E_(t*) has no negative departure terms. Its mass is a q, giving q and the actual aggregate deletion deck. In particular q=1 determines its pendants: each labeled pendant appears in exactly a-1 of the deck members. This works also for cherries and balanced sides.

For a=2, if another endpoint has been certified to contain exactly one incoming pair {p,p'}, then p+p'<t. All departures at t are pairs with sum exactly t, so their singleton-deck count function is symmetric under x -> t-x. The antisymmetric part E_t(x)-E_t(t-x) thus comes solely from the single incoming pair. That pair cannot contain both complementary distinct values or two midpoint values. For x!=t/2 its multiplicity is max(0,E_t(x)-E_t(t-x)); the remaining multiplicity (if any) belongs to t/2. This recovers the pair and (2)-(3) apply. Singleton certification for cherries is possible even away from the top: for example if mu_1(t)<2 m_t, where m_t is the least strictly positive t minus a sum of two members of the global pendant multiset, then at most one stem can be present. If mu_1(t)>0, exactly one is present. Another sufficient global test is sum_t mu_1(t)^2=Q, where Q is the oriented sum of squared lengths of all minimum edges, extracted from the second-moment pair profile. Use twice the unoriented square sum when balanced. Equality is equivalent to all groups being singletons. These certify Theorem A's cherry cases.

Suppose now the top group contains q sides. Its aggregate deletion deck determines the sums of all mixed falling factorials in the multiplicity vectors up to degree a-1: for any j-subset of its labeled pendants there are exactly a-j deletions that preserve it. Divide the corresponding deck counts by a-j and convert unordered counts to ordered ones. These give all polynomial moments of degree <=a-1 in the multiplicity vectors.

If q<=a-1, these moments determine the multiset of q multiplicity vectors. For any two competitors choose a linear projection injective on their finite union of distinct vectors. The first q power sums of the projected values determine their multiset by Newton identities. Injectivity yields equality of the original multiset. The argument is constructive, since the finite set of possible size-a multisets from the known pendant alphabet can be enumerated or one fixed generic projection on it can be chosen.

Alternatively if a>=3 and mu_2(t*)=mu_1(t*)^2/q, Cauchy-Schwarz equality certifies all q stems equal to w=mu_1(t*)/q. Each original multiset then has sum s=t*-w. Complete each deck member by the missing pendant s minus its sum, and divide multiplicities by a to recover the original multiset of multisets. In both cases each stem is t* minus its recovered pendant sum.

The same algorithm at lower t is valid after recovering all higher endpoint groups: every departure at t arrives at a larger endpoint, so add back its now-known deck before applying the recovery criteria.

## 6. Separating a repeated endpoint group by profiles

Let the recovered distinct pendant multiplicity vectors in the endpoint group be m_1,...,m_b. If m_i occurs once and there is a polynomial Phi of degree <=a-2 with Phi(m_i)=1 and Phi(m_j)=0 for j!=i, then (2) isolates w_i U_D. Apply (3). Such Phi always exists when b<=a-1: choose a linear functional distinct on the b vectors and use univariate Lagrange interpolation of degree b-1. Thus even a repeated endpoint with different terminal stars can identify a single side, without common attachments. A known group with duplicates need not have an individually isolatable member, and (2) alone gives only a mixture for identical profiles. This proves Theorem B, without claiming mixture identifiability in general.

## 7. A common attachment removes the singleton requirement

Suppose the minimum sides in the recovered group are all attached at the same vertex v, as certified by the law. Let F be the whole-tree rooted polynomial at v. For each B define the planted factor H_B=1+exp(u w_B)(F_B-1). Deleting its branch leaves the rooted complement polynomial G_B=F/H_B. Equation (3) becomes

    U_X-U_B-U_(X\B)+1=(H_B-1)(F/H_B-1).

Multiply by w_B and sum over the recovered group. With W=sum_B w_B, the result is

    F * sum_B w_B(1-1/H_B)
       = W U_X - sum_B w_B U_B - V_(t,1) + sum_B w_B H_B.   (5)

The right side is known, and the coefficient of F is not identically zero: at u=0 all H_B=(1+z)^a, so it reduces to W(1-(1+z)^(-a)), with W>0. Exact division determines F; rooted uniqueness finishes the reconstruction. Repeated profiles and repeated stem lengths cause no difficulty.

A sufficient law-observable common-attachment condition is absence of a balanced edge and H[a,b]=L_a L_b for every b>a in the smaller-side support, where L_s is total stem length and H[a,b] is the weighted sum of pairs of disjoint strict smaller sides of sizes a,b. The earlier exact second-moment split-pair extraction recovers these quantities (see `pair-profile-agent7.md`). In the absence of a balanced edge root at the unique leaf-count centroid, so every smaller side is a descendant cluster. Positivity implies the displayed equalities precisely when no minimum side is nested inside any larger smaller side. The minimum sides are disjoint from one another. Each therefore attaches at the centroid (there is no larger ancestor internal side), proving the sufficient condition. Larger descendant clusters may still be nested within each other, in arbitrarily many unrelated branches. This establishes Theorem C without requiring the shallow hypothesis.

## 8. Scope, strict examples, limits

A concrete non-shallow example for Theorem A is a two-hub tree on 10 leaves: hubs joined by length 2, each has two direct length-2 pendants and one terminal 3-leaf star of length-1 pendants; stems of those stars are respectively 1 and 2. Minimum size 3 endpoints 4 and 5 are distinct. Ordinary triples of pendants have sums 4 and 5, so the minimum-side omission atoms are not singletons. Pendant lengths repeat, minimum-size splits repeat, both equal-length classes occupy multiple vertices, and the middle edge is balanced. The theorem still reconstructs the tree.

For a repeated top endpoint example with profile separation, put three 4-leaf terminal stars at vertices of any larger reduced tree such that no smaller internal split occurs; pendants of the stars are (1,1,2,2), (1,1,2,3), (1,1,1,2) and their stems are 2,1,3. Their endpoint is 8, q=3=a-1, the three distinct profiles are interpolable through degree 2. If these form the maximum group, Theorem B identifies a side regardless of their attachments. In the repeated-identical-profile situation Theorem C can instead exploit common centroid attachment.

The six small integer fixtures in `../sims/minimum_side_check_agent7.py` exactly test the endpoint cancellation, signed decks, first and second endpoint stem moments, weighted pendant power sums, and endpoint/pendant-resolved complement polynomial identities, including ordinary collisions and repeated arrivals. These are diagnostics, not the proof. The actual analytic arguments apply to positive real lengths. No complete universal reconstruction, novel solution count, or independent approval is claimed.

Priority: Lin, "What random subtree lengths reveal about trees", arXiv:2612.02091v1 (2026-12-01), now accessible in full, already proves the mean split-profile inversion and cones, rooted marginal uniqueness (Lemma 2.2), and many root-isolation classes. The new contribution here is minimum-side weighted cancellation and its signed-deck/profile-interpolation and common-attachment consequences in arbitrary nested metric trees. Its full external novelty needs review. We explicitly do not claim Lin's results as new. See updated `../resources/source-scope.md`.
