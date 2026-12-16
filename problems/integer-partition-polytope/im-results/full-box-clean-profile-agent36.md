# Full-box residue bounds and the clean-fiber multiplicity profile

Agent 36, 2026-12-03. Issue #2280. Partial results: these do not settle Shlyk's unrestricted convexity-index thresholds. Independent proof review and external priority checks pending.

## Definitions and theorem

Let distinct positive integer weights w_i and positive multiplicities m_i (1 <= i <= d) give a partition m of N = sum w_i m_i, of finite convexity index k >= 3 (the minimum number of distinct other partitions in a positive convex representation). All partitions in such a representation use only its support. Write P = product (m_i+1), a_i = m_i/(m_i+1), A = sum a_i, and T_j for the product of the j largest a_i. In particular d >= k by Caratheodory in the supported weight hyperplane.

Define D_i to consist of integral directions z with w.z=0, z_i>m_i, and |z_j|<=m_j for all j != i. Write D for their disjoint union. For z in D_i set mu(z)=product over j != i of (1-|z_j|/(m_j+1)). Every member gives a supported alternative m+z.

Take a shortest positive representation C by difference directions, minimizing the sum of its primitive positive integer coefficients among all shortest representations. Put E=|D minus C|. Then

    N >= P [A - k T_3 - E T_2],
    N >= P (sum sqrt(a_i))^2 / (d + 2 k T_2 + 2 E T_1).

In particular, if N <= C0 * 2^k, then

    E >= (P/2^k) d^2/(4 C0) - d/2 - k.

If the entire supported fiber contains exactly k alternatives (a *clean* fiber), every external residue bucket below contains at most two points. In this case

    N >= P A/2 >= P d/4.

For every k>=4 a minimum-total clean fiber of index k has exactly k support sizes and either all multiplicities one or exactly one multiplicity two, all others one. For the latter profile, a stronger bound and explicit existence theorem are

    (k+1)2^(k-1)-2 <= N_min,double,clean(k) <= k(3*2^(k-2)-1)  (k>=3).

Thus the remaining clean optimization is reduced to two profiles. The clean restriction is essential: the unrestricted threshold can have many alternatives.

## 1. Exact full-box residue identity

Index >=3 implies collision-free bounded submultiset sums: a nonzero integer zero-weight direction |z_i|<=m_i would give two opposite supported alternatives averaging to m. For each i, take all M_i=P/(m_i+1) tuples of the other multiplicities in their full boxes 0,...,m_j. Their integer weight sums are distinct. Group these sums by residue modulo w_i, and let B_i be the sum of binomial(bucket size,2) over the buckets.

Orient each pair from its larger sum to smaller. Their external difference defines z_j (j != i); the opposite total divided by w_i gives a positive integer z_i. The collision-free property forces z_i>m_i, so z lies in D_i. Conversely each z in D_i is represented by exactly product_{j != i}(m_j+1-|z_j|) ordered, oriented pairs: choose the lower/higher coordinates in their allowed intervals. Hence

    B_i = M_i sum_{z in D_i} mu(z).

The classes D_i are disjoint by their unique overshoot. Also B_i >= M_i-w_i since a bucket of size s has at least s-1 pairs for s>=1, and 2 B_i >= M_i^2/w_i-M_i by Cauchy over w_i buckets (including empty ones). Summing w_i m_i >= m_i(M_i-B_i) gives

    N >= P [A - sum_{z in D} a_i(z) mu(z)].

For the other bound, sum M_i/w_i <= d+2 sum_{z in D} mu(z); weighted Cauchy gives (sum sqrt(m_i M_i))^2 <= N sum M_i/w_i. Thus

    N >= P (sum sqrt(a_i))^2 / [d+2 sum_{z in D} mu(z)].

This extends the binary-subset residue argument of Agent 48 to all bounded submultisets, including mixed multiplicities; it complements Agent 47's sparse-residue bound.

## 2. Reduced representation

A shortest positive relation among k nonzero integral directions has a one-dimensional kernel: otherwise perturb its positive coefficients in an independent kernel direction to eliminate at least one coefficient. The kernel is rational, so take positive primitive integer coefficients, with smallest sum over all shortest representations. Any distinct pair of selected directions has infeasible sum (m+z+z' has a negative coordinate). If their sum is zero they already give a two-term representation; otherwise, if feasible, replace min(c_z,c_z') copies of each with their sum, merging duplicates. This leaves at most k directions, reduces the coefficient sum, and is a positive relation, a contradiction after primitive normalization if needed.

Each selected direction has at least two distinct negative coordinates: it has at least one by positive weights, and if only one, every other selected direction must be negative there by pair incompatibility, contradicting the positive relation. Each outside alternative has at least one negative coordinate. In D_i the overshoot is positive and each negative external coordinate contributes a factor <=a_j to mu; all other factors <=1. Consequently selected mu<=T_2 and a_i mu<=T_3; outside mu<=T_1 and a_i mu<=T_2. Substitution proves the two asserted inequalities. Using a_i>=1/2, T_j<=1 gives 2N(d+2k+2E)>=P d^2 and the stated near-base-two penalty. If the total number of alternatives is <=B k, then E+k<=B k+k (and in fact <=B k if all selected directions are counted within that total); the sharper latter inequality follows since E counts distinct alternatives outside C. Thus N>=P d/[2(1+2B)]. In a family with N=O(k 2^k) and O(k) alternatives, P/2^k is bounded, so both excess support and total multiplicity excess (sum(m_i-1), since every nonunit factor is >=3/2 and each factor is bounded) are bounded.

## 3. Clean-fiber triple obstruction and finite profile reduction

All supported alternatives of a clean fiber are precisely C. If three distinct external sums u<v<t share a residue modulo w_i, the three pair directions z_1,z_2,z_3 for (u,v),(v,t),(u,t) satisfy z_3=z_1+z_2. All have positive i-th coordinates and z_3 differs from both. Even if z_1=z_2, this gives a mixed-sign nonzero dependence on C, impossible since its only relation is strictly positive up to sign. Thus every bucket has size <=2, B_i<=M_i/2, and w_i>=M_i-B_i>=M_i/2. Summation gives N>=P A/2.

For k>=4 the known squarefree one-hub family (Agent 34, see one-hub base-two theorem) has clean total U_k=k(5*2^(k-3)-1). Put rho=P/2^k. If rho>=5/2, the clean bound gives N>U_k. Otherwise, since d>=k and each multiplicity m contributes a factor (m+1)/2 relative to all ones, the only profiles are:
- d=k, all ones, rho=1;
- d=k, one double, rho=3/2;
- d=k, one triple, rho=2;
- d=k, two doubles, rho=9/4;
- d=k+1, all ones, rho=2.

The reduced inequality with E=0 and A>=d/2 gives N>=k 2^k rho(1/2-T_3). For the five rows above the factors are respectively 3/8, 1/2, 5/8, 5/8, and 3/4. The last three exceed U_k/(k 2^k). This eliminates all profiles except squarefree and one double at the clean minimum, without a numerical search.

## 4. One-double lower bound

Let q be the number of varying coordinates in C. The rank k-1 inside the weight hyperplane on those coordinates implies q>=k. For each varying row let its negative-column set be A_j. It is nonempty and proper by the positive dependence. Pair incompatibility shows that these sets cover all unordered pairs of columns. The elementary pair-cover inequality is sum_j(|A_j|-1)>=2k-3. Proof by induction from k=3: if a set of size k-1 occurs, its own contribution k-2 plus the cost of covering the k-1 pairs incident to the missing vertex gives the result. Otherwise delete one vertex: it belongs to at least two nonsingleton sets (one proper set cannot cover all incident pairs). The remaining nonempty sets are proper and cover all pairs on k-1 vertices, and the cost decreases by at least two. This proves the inequality.

For r_z the number of negative coordinates, sum_C(r_z-2)>=q-3. In the one-double profile d=k, q=k, and at most one factor a_j is 2/3 (the others 1/2). For each selected single-overshoot direction, a_i mu <= (1/6)2^(-(r_z-2)), since the overshoot and all negatives occupy distinct coordinates. The same upper bound holds for zero contribution from a non-overshoot direction. The inequality 2^-x+2^-y<=1+2^-(x+y) for x,y>=0 follows by multiplying (1-2^-x)(1-2^-y)>=0. Iterating yields

    sum_D a_i mu <= (k-1+2^(-(k-3)))/6.

With P=(3/2)2^k and A=k/2+1/6, the full-box identity yields N>=(k+1)2^(k-1)-2.

## 5. Explicit clean one-double family

For k>=3 put r=k-1. Let H be a hub with an edge to every cycle vertex 1,...,r, and each cycle vertex have edges to H and its cyclic successor. The r-to-H edge has weight two; every other edge has weight one. Let D be the row Laplacian: off-diagonal entries minus edge weight, diagonal the outgoing weighted degree. The center has m_H=1, m_1=...=m_(r-1)=1, m_r=2. Define weights

    w_H=a=3*2^(r-1)-1, w_r=b=2^r-1,
    w_i=a-2^(r-1-i) for 1<=i<r.

They are positive distinct integers, b<w_1<...<w_(r-1)<a. The incoming equations 2w_i=a+w_(i-1) (w_0=b) and 3b=a+w_(r-1) give w^T D=0: the hub equation follows from D times the all-ones vector =0. In particular sum_(i<r)w_i+2w_r=r a, giving total N=k a. The graph is strongly connected; the maximum principle gives kernel(D)=span(ones), so rank k-1.

Every integral zero-weight direction z is D t for a real t with t_H=0. The ordinary cycle rows imply t_i congruent to 2^(i-1)t_1 modulo integers. The hub row gives b t_1 integral, and the last row gives a t_1 integral. Since gcd(a,b)=gcd(2^(r-1),2^r-1)=1, t_1 and all t_i are integral. This is the required lattice saturation, not merely a rational spanning assertion.

Normalize integral t by subtracting its minimum. If its positive support contains >=2 vertices and omits H, the hub row has z_H<=-2<-m_H. If it contains H and at least one cycle vertex, and omits a cycle vertex, a cycle predecessor outside the support has successor inside. Its row is <=-2<-1 if ordinary, or <=-3<-2 if it is r. The support cannot be all vertices since min(t)=0. Thus a feasible nonzero direction has positive support a singleton. For singleton H an ordinary row (exists for k>=3) forces t_H<=1; for any singleton cycle vertex the hub row forces its value <=1. Hence all feasible directions are zero and the k columns of D, all indeed feasible. The columns are distinct and nonzero by the kernel assertion. Their unique positive relation is uniform. Therefore this center has exactly k alternatives and exact index k, with the stipulated single double. The total is k(3*2^(k-2)-1). The k=3 example is the known partition of 15; the construction applies without exceptions to all k>=3.

## 6. Exact diagnostic

Run python3 sims/full_box_agent36.py from the problem directory. The script enumerates full external difference boxes independently of residue pairs, checks their exact weighted mass identities using Fraction, checks the resulting inequalities, and exhausts the supported integer fibers of the new one-double examples k=3,...,8 and the prior squarefree examples k=4,...,8. It also checks 1000 seeded collision-free cases (956 nonsquarefree) and the finite profile inequalities for k=4,...,39.

Observed output (N, alternative count, overshoot count, max residue bucket):

    one-double 3 (15, 3, 3, 2)
    one-double 4 (44, 4, 4, 2)
    squarefree 4 (36, 4, 4, 2)
    one-double 5 (115, 5, 5, 2)
    squarefree 5 (95, 5, 5, 2)
    one-double 6 (282, 6, 6, 2)
    squarefree 6 (234, 6, 6, 2)
    one-double 7 (665, 7, 7, 2)
    squarefree 7 (553, 7, 7, 2)
    one-double 8 (1528, 8, 8, 2)
    squarefree 8 (1272, 8, 8, 2)
    PASS random 1000 mixed 956 maximum bucket 32
    PASS profile inequalities

These finite checks supplement, rather than replace, the proofs. No new unrestricted threshold or verified original solution is claimed. Next: determine whether the one-double profile can improve the squarefree clean minimum, sharpen its lower bound, and exploit multi-alternative fibers for the unrestricted threshold.
