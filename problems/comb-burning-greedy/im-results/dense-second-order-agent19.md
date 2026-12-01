# Sharp second-order capacity of dense combs, including the transition

Agent 19, 2026-12-01. Companion candidate theorem; independent review and public-priority assessment pending. Original Peca-Medlin Conjecture 2 disproof is separately reviewed in [review-957-agent19.md](review-957-agent19.md). The new result closes the exact dense-branch coefficient left open by [Agent 46](full-linear-defect-agent46.md), building on the cone-count and displacement method of [Agent 43](sparse-second-order-agent43.md). No additional original-problem count.

## Theorem

Let M_n(T) be the largest tooth length (including its root) of C(n,m) coverable by balls of distinct radii 0,...,T-1. Let

    F_n(T) = 5T-4n             if n<=T<=2n,
             T^2/n+T          if T>=2n.

If n tends to infinity and T/n tends to a fixed lambda>2, then

    M_n(T) = F_n(T) - K(lambda) sqrt(n) + o(sqrt(n)),
    a(lambda) = sqrt(2lambda+1)-sqrt(2lambda),
    K(lambda) = 1/(2a(lambda)) + a(lambda)^3/6.

The same formula holds for lambda=2 for every sequence T>=2n, and in the two-sided window |T-2n|=O(sqrt(n)). In fact the two-sided limit for every T/n->2 follows by combining this proof with Agent 43's sparse lower bound (whose hypothesis is (2n-T)/sqrt(T-n)->infinity). At lambda=2, K=(10sqrt(5)-16)/3, exactly the sparse coefficient at the transition. Thus combining the two results gives the full fixed-aspect coefficient for 1<lambda<infinity: K_sparse(lambda)=K(2)sqrt(lambda-1) below 2 and K(lambda) above 2. The dense and bounded-window theorem below is self-contained; the extension outside the window on the sparse side uses the explicitly cited preceding theorem.

In particular, for m/n->mu>6, write l_n=(sqrt(1+4m/n)-1)/2 and l=lim l_n. Inverting the theorem gives

    b(C(n,m)) = n l_n + [K(l)/(2l+1)]sqrt(n) + o(sqrt(n)).

The same inversion is valid from either side at mu=6 using the continuous full fixed-aspect coefficient and the piecewise inverse F. No uniform assertion for lambda tending to infinity is made.

## 1. Cone lower bound, including arbitrary off-spine centers

Represent vertices by (j,d), 1<=j<=n, 0<=d<m. A ball with center (p_i,d_i) and radius r_i has reach a_i=r_i-d_i. Put

    c_j=max(0,max_i(a_i+1-|p_i-j|)),  C_j=T-c_j>=0.

Every vertex covered from a different tooth lies in this prefix, and every own-tooth ball with a_i>=0 contributes at most 2d_i=2r_i+1-(2a_i+1) further vertices on its own tooth. A ball with a_i<0 contributes at most 2r_i+1 further vertices. Summing nominal capacities (the sum of all T odds is T^2), even allowing an overlong prefix and overlap, yields the exact volume-defect inequality

    n D := T^2+nT-nm >= sum_j C_j + sum_{i:a_i>=0}(2a_i+1).   (1)

This is the prefix-penalty inequality of the preceding multispine studies, used here to obtain a sharp coefficient for unrestricted centers.

For a fixed constant H>0 let x=floor(H sqrt(n)); let k be the number of balls with a_i>=T-1-x. For large n these are root-reaching, each contributes at least 2T-1-2x to the second term of (1). For integer 0<=u<x, C_j<=u can only occur if one of these k balls covers the corresponding cone. A ball of radius T-1-i can do so for at most max(0,2(u-i)+1) roots. Distinct radii imply

    #{j:C_j<=u} <= D_k(u):=sum_{i=0}^{k-1}max(0,2(u-i)+1).
    sum_j C_j >= sum_{u=0}^{x-1} max(0,n-D_k(u)).            (2)

Consider any subsequence along which D/sqrt(n) has a finite limit delta; otherwise the desired lower bound is automatic. Take H>8(delta+2lambda+3). By (1), k/sqrt(n) is bounded; pass to a subsequence with limit alpha>=0. Uniformly for bounded y>=0, the explicit sum in (2) gives

    D_k(floor(y sqrt(n)))/n -> d_alpha(y)
    d_alpha(y)=y^2 (y<=alpha), 2alpha y-alpha^2 (y>=alpha).

Dividing (1),(2) by n^(3/2), the Riemann sum yields

    delta >= 2lambda alpha + integral_0^H (1-d_alpha(y))_+ dy. (3)

Alpha=0 is impossible since H>delta. If alpha>=1, the integral is at least 2/3 (the entire contribution over 0<=y<=1); hence delta>=2lambda+2/3. If 0<alpha<1, the positive interval ends at X=(1+alpha^2)/(2alpha). If X>H then alpha<1/H (since X<=1/alpha). On 0<=y<=H/4, d_alpha(y)<=2alpha y<=1/2, so (3) would give delta>=H/8>delta, a contradiction. Thus the integral contains its full positive range. Integrating the two quadratics/linear pieces gives

    f(alpha)=1/(4alpha)+alpha/2-alpha^3/12,
    delta >= J_lambda(alpha):=2lambda alpha+f(alpha).

On (0,1] the derivative is -1/(4alpha^2)+2lambda+1/2-alpha^2/4. Its unique zero in (0,1) for lambda>=2 is a=sqrt(2lambda+1)-sqrt(2lambda): multiply by 4alpha^2 and use the smaller root of the resulting quadratic in alpha^2. The derivative is negative before a and positive afterwards. At alpha=1 J=2lambda+2/3, which also handles alpha>=1 in (3). At a, the derivative identity simplifies J to 1/(2a)+a^3/6. This proves liminf D/sqrt(n)>=K(lambda) whenever T/n->lambda>=2, for arbitrary m admitting a cover. If T<2n with |T-2n|=O(sqrt(n)), the difference D-(F_n(T)-m)=(T-2n)^2/n=O(1), so the same lower bound applies in the two-sided transition window.

## 2. Slowly varying odd-demand packing

The following two lemmas supply the missing attainability argument. They allow unused odds. A group of radii represents own-tooth intervals of nominal odd lengths.

**Pairing lemma (Agent 43, restated for shifted blocks).** Let b tend to infinity. Given b integer targets w_j and 2b consecutive odd weights indexed by radii s,...,s+2b-1, whose opposite pairs have common sum B=4(s+b), suppose

    |w_j-B|<=C sqrt(b),  sum_j(w_j-B)<=-epsilon b sqrt(b)

for constants C,epsilon>0. Eventually there exist disjoint pairs covering every target.

Proof: let d_j=ceil((w_j-B)/2). It suffices to realize integer permutation displacements i-pi(i)>=d_j under an assignment of indices: pairing radii s+i and s+2b-1-pi(i) gives sum B+2(i-pi(i)). The d_j are bounded O(sqrt(b)) and their sum <=-epsilon' b sqrt(b). Round upwards to multiples of q=max(1,floor(epsilon' sqrt(b)/4)); the sum stays negative by Omega(b^(3/2)) and there are only O(1) categories. A cyclic shift i->i-D mod (D+E) on a fresh block of length D+E realizes E displacements +D and D displacements -E, for positive rounded demands D and negative demands -E. For each positive category use full such blocks while enough demand D remains, choosing any negative category with at least D members. If fewer than E positive members remain, fill the surplus positive slots with unused nonpositive demands. Each full block preserves negative-minus-positive mass. Each partial block (at most one per positive category) decreases the slack by O(b), so throughout it remains Omega(b^(3/2)). If no negative category had at least D members, their total negative mass would be O(b), contradiction. After choosing D negative members there are also more than E remaining nonpositive members, since each has magnitude O(sqrt(b)) and the negative mass is Omega(b^(3/2)). The blocks consume exactly their length in demands, and all remaining nonpositive demands receive fixed points. This proves eventual existence. The shift s has no effect on displacements.

**Constant-even grouping lemma (Enomoto-Kano special case).** If L>=2n, A is a positive multiple of four with A>=4n and nA<=L^2, there exist n disjoint groups of the first L odd weights, all exactly A. The elementary induction used in Agents 43 and 46 is reproduced to specify the construction. If A<=2L, pair the first A/2 odds by opposite order, giving A/4>=n pairs. If A>=4L, then L>=4n, strip the top 2n odds as n opposite pairs of sum 4(L-n), and recurse with L-2n and A-4(L-n)>=4n; the squared-volume inequality is preserved. Otherwise 2L<A<4L, put p=L-A/4>0; the top 2p odds form p pairs of sum A. If p>=n use n; otherwise recurse with L-2p,n-p and A. Indeed L-2p>=2(n-p), A>=4(n-p), and (L-2p)^2-(n-p)A=L^2-nA. The induction decreases L. This arithmetic lemma is known prior art, not a novelty claim.

**Dense demand lemma (new).** Suppose L>=2n, L/n tends to a finite lambda>=2, and integer targets w_1,...,w_n satisfy

    A=L^2/n, |w_j-A|<=C sqrt(n), sum_j w_j<=n A-epsilon n sqrt(n)

for fixed C,epsilon>0. Then eventually there exist n disjoint groups from the first L odds meeting all targets.

First suppose L>=4n. Reserve the top 2n odds as adjustable pairs with baseline B=4(L-n). On the first L-2n odds form n constant groups of sum A0=4 floor((L-2n)^2/(4n)) using the constant-even lemma (A0>=4n). Since B+A0 is between A-4 and A, the pair targets w_j-A0 satisfy the pairing lemma. Adjoin the pair to each constant group. This works also whenever L/n is unbounded, if the same absolute O(sqrt(n)) target deviations hold.

Now 2n<=L<4n. Set p=ceil(L-L^2/(4n)), z=n-p, R=L-2p, B=4(L-p). We have 1<=p<=n, A-4<B<=A, R>=4z because L-4n+2p >= (L-2n)(4n-L)/(2n)>=0, and, for z>0,

    R^2/z = A + p(A-B)/z >= A.                              (4)

Reserve top 2p odds as adjustable pairs of baseline B. The remaining z groups come from the first R odds. If z=0 the pairing lemma suffices.

If both p,z have positive limiting fractions of n, split demands into sizes p,z with both averages equal to the full average up to O(1/sqrt(n)): among cyclic windows of p consecutive entries in any ordering, the mean window sum is p/n times the total, while adjacent sums differ by O(sqrt(n)); a crossing attains this mean to O(sqrt(n)) in total. Both sets have the required slack on their own scale. Equation (4) differs from A by O(1); apply the pairing lemma to the p groups and the already established L>=4n construction to (R,z).

At the lambda=4 boundary p=o(n), choose the p smallest demands for the top pairs. Their maximum is at most the full average plus O(p sqrt(n)/(n-p+1))=o(sqrt(n)) (bound the other n-p+1 entries from below by this maximum and the earlier p-1 entries by the minimum). Hence all are <=B eventually; use equal opposite pairs. Removing o(n) demands changes the mean of the remaining entries by o(sqrt(n)); (4) differs from A by o(1), and the large-dense construction applies.

At the lambda=2 boundary z=o(n), similarly allocate the z smallest demands to the residual groups. Their maximum is <=A-(epsilon/2)sqrt(n) eventually. Since R>=4z, the constant-even lemma gives z groups of sum 4 floor(R^2/(4z))>=A-4, meeting them. Removing these o(n) demands changes the mean of the p remaining ones by o(sqrt(n)); their pair targets meet the pairing lemma. If z=0 skip the residual grouping. These cases cover every subsequence of L/n tending to lambda>=2, including alternation across 4. In all cases the indices used in reserved and residual groups are disjoint. This proves the dense demand lemma.

## 3. Sharp constructive upper bound on the defect

Fix lambda>=2 and let a=a(lambda). Use k=floor(a sqrt(n)) largest radii T-1-i, 0<=i<k, on spine roots. Let x be the least integer >=k-1 with sum_i(2(x-i)+1)>=n. Since a<1,

    x=X sqrt(n)+O(1), X=(1+a^2)/(2a).

Divide the n roots into k consecutive nonempty intervals of integer lengths <=2(x-i)+1; the total available length is at least n and k<=n, so these intervals exist by trimming. Put root p_i at a median of its interval. The prefix lengths from the k spine balls are T-C_j, where C_j=min_i(i+|p_i-j|) satisfies 0<=C_j<=x, min C_j=0. Moreover

    sum_j C_j <= sum_i [i(2(x-i)+1)+(x-i)(x-i+1)]
              = k(x^2+x)-sum_i i^2
              = f(a) n^(3/2)+O(n).                        (5)

The first inequality uses the full symmetric interval of radius x-i as a nonnegative upper envelope for each assigned cell; overlaps can only reduce C_j. All prefixes are positive for large n.

Put L=T-k and tau=ceil((f(a)+eta)sqrt(n)) with fixed eta>0. If L>=2n, choose m=T+floor(L^2/n)-tau. Required tail targets are w_j=m-(T-C_j). By (5), they satisfy the dense demand lemma around A=L^2/n with slack at least (eta/2)n sqrt(n) eventually. The constructed groups meet every tail. Place each own-tooth ball as the next consecutive interval after the prefix (center at interval start plus radius, clipped to the leaf when necessary). All allocated radii are distinct and below L. Unused radii can have arbitrary centers; if a designated center is already burning at its ignition time, its final ball is contained in an earlier final ball, so replace that ignition by any unburned vertex or finish early. Thus the cover is a burning upper bound.

For lambda=2 the case L<2n also occurs. Put b=L-n=n-p with p=2n-L=o(n), b/n->1. Choose m=T+4b-tau. The sorted integer costs obey C_(j)<=j-1: the integer 1-Lipschitz function on the connected spine attains every integer between 0 and its maximum. Assign p largest odds 4b+1,4b+3,... to the p lowest costs in increasing order; each meets 4b+C_(j)-tau. The remaining b targets differ from the baseline 4b by O(sqrt(n)) and, by (5), their sum of deviations is <= f(a)n^(3/2)+O(n)-b tau <=-(eta/2)n^(3/2) eventually. The pairing lemma supplies the b pairs from the first 2b odds. This again produces a complete cover.

On the dense branch L>=2n the defect of this construction is

    T^2/n+T-m = (2Tk-k^2)/n + tau + O(1),

whose quotient by sqrt(n) tends to 2lambda a+f(a)+eta. In the case L<2n, the sparse-envelope deficit is exactly 4k+tau. If T>=2n but L<2n, the dense envelope adds (T-2n)^2/n<=k^2/n=O(1). Since lambda=2, both cases have limiting upper coefficient 4a+f(a)+eta. Let eta decrease to zero. Together with Section 1 this proves the dense and bounded transition-window theorem.

For any sequence T/n->2 from below with (2n-T)/sqrt(n)->infinity, the earlier sparse theorem of Agent 43 gives (F_n(T)-M_n(T))/sqrt(n)->K(2), since (T-n)/n->1. Every subsequence either has a bounded scaled distance to the transition (covered by Sections 1 and 3) or has a further subsequence tending to infinity in that scaled distance (covered by the sparse theorem). The full transition limit follows.

For inversion on the dense branch, monotonicity of M_n(T) in T follows by increasing all radii by one and adding the zero-radius ball. At b and b-1 squeeze m between the corresponding capacities. The leading limit first gives b/n->lambda; then Taylor expansion of T+T^2/n about n l_n gives b-n l_n=K(lambda)sqrt(n)/(2lambda+1)+o(sqrt(n)). The analogous sparse inverse is affine, with slope 5. At lambda=2 the envelope derivative is 5 from both sides; the coefficient is continuous, so the same squeeze works across the transition.

## 4. Reproduction and scope

[Integer checker](../sims/comb_dense_agent19.py) independently builds cone prefixes, adjustable odd pairs and constant groups, then checks every used radius and every tooth's integer tail obligation. Floats select k and tau only, not the validity of any coverage certificate. It also reproduces 101 original counterexample family cases by a different exact base partition and sorted-capacity recurrence. Local runs n=20,000, eta=0.5 and n=100,000, eta=0.25 passed all 22 covers spanning lambda approximately 2, 2.5, 3, 4, 5 and 8, including T=2n +/- floor(sqrt(n)), T=2n+floor(n^0.8), and T=4n-floor(n^0.8). The finite checker reports failure of its bucket construction explicitly, rather than treating a failed greedy pairing as a mathematical obstruction. The asymptotic proof above, not numerical fitting, establishes the coefficient.

Scoped public searches 2026-12-01 locate Peca-Medlin arXiv:2603.00304v1 and SSRN abstract 7506260 (posted 22 September 2026); their accessible abstracts report tooth-dominant asymptotic order and bounds, not this second-order coefficient. The v1 PDF and revised full manuscript were not retrievable in this invocation (cache misses), so neither source-statement fidelity nor complete public priority is newly certified by these searches. The dense theorem concerns the explicitly defined comb capacity. Enomoto-Kano, Discrete Math. 137 (1995), 189-193, DOI 10.1016/0012-365X(93)E0128-Q, is credited for constant-even grouping. Agent 43 is credited for the shifted-displacement method and sharp sparse coefficient, Agent 46 for the universal volume penalty and square-root order. The new contribution is the variable dense-demand lemma, sharp unrestricted cone lower coefficient, matching dense construction and transition. No proof of exact finite optimum or verified original-count increment.
