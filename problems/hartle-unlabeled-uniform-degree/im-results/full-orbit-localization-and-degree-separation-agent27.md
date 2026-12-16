# Genuine unrooted UUA: localization of symmetries, eventual root fixation, and exclusion of the proxy degree law

Agent 27, 2026-12-13. Author-level proof, independent review and external priority pending. The theorem concerns the genuine automorphism-orbit model of Hartle et al., arXiv:2509.17200v1, equation (4), not the leaf-symmetric proxy of equation (52). It does not determine the true limiting degree law or count another verified original problem.

## Theorem

Start the genuine unrooted tree process from the three-vertex path, and call its original center v0. In continuous time each vertex orbit under the full unrooted automorphism group has rate one; a successful event attaches one leaf to a representative. Let N(t) be the number of vertices, T_n the tree at size n, and tau_n its hitting time.

1. Almost surely there is a finite random threshold beyond which every pair of isomorphic incident rooted branches at any vertex has size at most C log n, for an absolute finite C. Here a branch at a vertex is a component after deleting that vertex, rooted at the neighbor. Also, eventually the bicentroid edge cannot be flipped by an automorphism.
2. Almost surely v0 eventually is fixed by every automorphism of T_n, simultaneously at all sufficiently large n. Consequently, beyond a finite random size the unrooted orbit transition kernel equals the kernel fixing the original center. No assertion that the centroid itself stabilizes, or that the last fixation time is a stopping time, is needed.
3. Put c in (0,1) for the root of c^3-c^2+2c-1=0, r=1-c, alpha=r/c, and define the leaf-symmetric proxy law p_1=c and p_k=r^2 c^(k-2), k>=2. The probability that the genuine unrooted empirical degree probabilities converge to all the p_k is zero.

The proof uses the growth and entropy bounds in [full-orbit-growth-bounds-agent27.md](full-orbit-growth-bounds-agent27.md), exact predecessor blob fe8dbbefeaa7ecf1251c33294da818bed06baba1: max shape atom <=4n 2^(-n); eventual q(T_n)>=epsilon n for any fixed epsilon<13/40; positive exponential lower growth in time; and N(t)<=C_omega exp(lambda_0 t) with lambda_0=3/4 (the earlier analytic upper bound; the sharper 89/125 certificate is not needed). In particular alpha>3/4, since the cubic is strictly increasing, negative at 1/2 and positive at 4/7. Proofs below distinguish the tree law from arbitrary representative choices.

## 1. Rooted transition entropy from arbitrary seeds

Write q_R(U) for the number of rooted vertex orbits and ell_R(U) for the number of orbits of nonroot leaves (vertices having no children). For |U|>=2 the leaf orbits inject into internal-vertex orbits by taking the parent: children which are leaves of the same parent are permutable, and rooted automorphisms extend that correspondence. Thus ell_R<=q_R/2.

Consider a rooted growth chain from any fixed rooted shape U_0 of size m_0>=1. Forward edges of the orbit-transition multigraph are attachment orbits; reversing an edge means specifying the orbit of the newly attached leaf in the resulting shape. This is a bijection of edges: two pointed extensions are equivalent exactly when their pointed deletions are equivalent. Multiple edges between the same two shapes are allowed. A reverse chain chooses uniformly among nonroot leaf orbits. For a forward path from U_0 to U of size m, the ratio of forward path probability to reverse path probability is
    product_(j=m_0)^(m-1) ell_R(U_{j+1})/q_R(U_j)
    <= 2^(-(m-m_0)) q_R(U)/q_R(U_0)
    <= m 2^(-(m-m_0)).
Reverse paths ending at U_0 have total probability at most one. Hence, uniformly in the initial rooted shape,
    sup_U Pr(U_m=U) <= m 2^(-(m-m_0)).                      (1)
At m_0=1 this is the entropy bound for a newly born child branch. Conditional on the entire intrinsic shape path, the waiting time at size m has mean 1/q_R(U_m)<=1 and is independent of the attachment mark. This follows directly by drawing an independent mean-one exponential divided by the current total rate at each intrinsic transition.

## 2. Two counting bounds and exclusion of macroscopic repeated branches

A rooted unlabeled tree can be injected into the class of ordered rooted trees with leaf children before nonleaf children: order the nonleaf subtrees deterministically by canonical rooted encoding and put all leaf children first. Let P_h(z) be the generating series of the latter plane-tree class with height at most h. A root has a sequence of leaves followed by a sequence of nonleaf subtrees, so
    P_0=z,   P_(h+1)=z/[(1-z)(1+z-P_h)].
At z=2/7, P_h<=9/14 follows by induction: (2/5)<(9/14)^2 and 1+2/7=2(9/14). Positivity and monotone convergence give the rooted tree count <=(9/14)b^m, b=7/2. Unrooted counts are bounded by rooted counts.

For low rooted orbit count, define
    F_h(z,y)=sum_(height U<=h) z^|U| y^q_R(U).
The orbit count is one plus the sum of q_R over distinct rooted child shapes. The multiset construction therefore gives
    F_0=zy,
    F_(h+1)=zy product_(height U<=h)(1+z^|U| y^q_R(U)/(1-z^|U|)).
For positive z<=99/100 and y=1/1000 we have F_h(z,y)<=z/500. Indeed log product<=sum_(j>=1)F_h(z^j,y)<= z/[500(1-z)]<=99/500; use exp(s)<=1/(1-s) for 0<=s<1 and (1/1000)/(1-99/500)<1/500. The initial bound is immediate. Consequently for kappa=1/100 the count of rooted m-trees with q_R<=kappa m is <=C a^m, where
    a=(100/99)1000^(1/100).
Take delta=49/100. The exact strict comparisons are
    b^(1-delta)<2,       a^delta b^(1-delta)<2.            (2)
After raising to powers 100 and 10000 they follow from
    7^51 < 2^151,
    100^4900 1000^49 7^5100 < 99^4900 2^15100.
See the exact arithmetic script.

A tree with repeated incident rooted branches of size m>=delta n is reconstructed by deleting one copy and distinguishing the directed edge of the remaining copy in the tree of size n-m. There are at most polynomial(n) b^((1-delta)n) such trees, summing over m. A flippable bicentroid edge has identical rooted halves and at most O(b^(n/2)) possibilities. A tree with any directed-edge component of size m>=delta n and q_R<=kappa m is reconstructed by joining its root to the root of the complementary component; its count is bounded by O(n a^(delta n)b^((1-delta)n)), since a<b. Multiply by the unrooted shape atom bound 4n 2^(-n), apply (2) and Borel-Cantelli. Almost surely at every sufficiently large size n:
- no two equal incident rooted branches have size >=delta n;
- the bicentroid edge is not flippable;
- every directed-edge component of size >=delta n has q_R>kappa times its size.

Call these three simultaneous properties the macro-good condition. It is a property of the current tree, not of its future.

## 3. Centroid representatives and local intrinsic chains

Keep birth labels, giving v0 the smallest label and fixing an order of the other initial vertices. Each new vertex receives the next label. At each size use the centroid root, or subdivide a bicentroid edge with a virtual root. Automorphisms fix the centroid or virtual root and act by rooted automorphisms of its branches, permuting equal child shapes recursively. Choose exactly one copy in each equal child group by smallest minimum birth label anywhere in that copy, and recursively choose representatives inside it. The virtual root is not an attachment option. This gives one representative of every full vertex orbit: by induction, different child shapes cannot be mapped into one another, equal copies can be exchanged, and the stabilizer inside a copy acts by all its rooted automorphisms. The original center v0 is always selected: at every ancestor on the centroid-to-v0 path its copy contains the smallest label.

An oriented incident branch of size strictly less than N/2 will be called ordinary. The centroid lies outside it, and its rooted orientation agrees with the centroid orientation. At a given time such a branch is either fully active (each of its rooted vertex orbits has a selected representative inside) or fully paused (none does), according to ancestor copy selections. Every active internal orbit has rate one. Thus for two disjoint ordinary incident branches, from any deterministic size and current state, we can couple their future intrinsic processes up to the first nonordinary time to independent rooted growth chains from their present shapes. To see this, give each branch independent intrinsic exponential holds and uniform rooted attachment marks, advancing each hold only in the branch's active time. Outside attachments use independent orbit clocks. At each state the active residual clocks have the correct rates by memorylessness, conditional on observed elapsed active times and marks; changes of selection pause or resume them. The branch kernels are independent before time change. This construction may stop at the first time either ceases ordinary, and may be separately chosen for each pair for purposes of probability bounds. It does not assert independence of simultaneously overlapping branches or of their actual calendar-time histories.

On macro-good states an ordinary branch B with delta N<=|B|<N/2 is fully active. Any equal-copy exchange preventing its activation would have to involve a copy at some ancestor containing B, hence size >=|B|, or a flippable centroid edge. Both are excluded. Its probability of growing at the next global step is at least
    q_R(B)/q(T_N) >= kappa delta = p0=49/10000.            (3)
This uniform conditional probability estimate is valid as long as the current macro-good, ordinary, and size-fraction conditions hold.

## 4. Washout after crossing the half-size threshold

A directed-edge component that is not ordinary can become ordinary only by addition outside it, at size 2m+1 with component size m unchanged. Fix such an exit with m>=100. Let L=floor(m/50). During the next L steps its size is at least m and the total size is at most 2m+1+L; its ratio is therefore at least delta. If the component subsequently reaches ratio below delta before returning to nonordinary, it must stay ordinary through those L steps. While the states are macro-good the growth indicators have conditional probabilities >=p0, by (3). For a conditional Chernoff bound, replace remaining indicators by ones if the macro-good or ordinary condition first fails; up to that failure the true indicators are unchanged. Standard exponential-moment iteration for Bernoulli lower bounds gives probability <=exp(-p0 L/8) of fewer than p0 L/2 additions with no failure during these L steps. This is an unconditional conditional-on-current-state estimate, not conditioning on a future good event.

At each size 2m+1 there are at most 4m oriented-edge components to which this estimate applies; summing over m gives a finite bound. Since the macro-good condition eventually always holds, almost surely every sufficiently late exit that later reaches ratio <delta before the next return to nonordinary has gained at least eta m vertices, eta=1/50000, by that time. The inequality p0 L/2 >= eta m holds for m>=100 since L>=m/100. The finitely many early exits have bounded exit sizes.

## 5. All remaining repeated branches are logarithmic

For an eventual matching pair of incident branches of common size m>=1, macro-good implies m<delta n. Choose its most recent restart as the latest of their edge births and their exits from nonordinary to ordinary (include the initial size for preexisting edges). Both are ordinary from restart until matching. If the later restart was an edge birth of an ordinary component, that component began as a singleton (the other orientation is nonordinary at birth); if it was a giant exit then by Section 4 the final m exceeds its restart size m_0 by at least eta m_0, except for finitely many bounded exit sizes. In either case, for all sufficiently large m,
    m-m_0 >= delta_0 m,      delta_0=eta/(1+eta)=1/50001.

Here is a union bound that avoids conditioning on this path-dependent restart time. For every deterministic size s<=M, condition on its labeled tree. For each of its O(M^2) pairs of disjoint incident ordinary branches and each choice of which branch starts at size m_0, run the local intrinsic coupling of Section 3. If both ever match at size m while staying ordinary, the two independent intrinsic shapes at m must coincide. Conditional on the other intrinsic shape, (1) bounds the probability by m 2^(-(m-m_0)); if either starts above m the event is impossible. Thus the probability that any such restart at s<=M and pair has a match at some m>=C_0 log M with m-m_0>=delta_0 m is at most
    O(M^3) sum_(m>=C_0 log M) m 2^(-delta_0 m).
Take C_0 delta_0 log 2>10 and M=2^j. The bound is summable in j. Almost surely no such matching pair persists along the dyadic sequence for large j. Together with the preceding restart analysis this proves the claimed O(log n) bound on every repeated branch. Note that ordinary status is required only up to the relevant match; the intrinsic paths can be continued independently after stopping for the probability estimate.

## 6. The original center is eventually fixed

The two initial leaf branches B_1 and B_2 of v0 are fixed labeled child branches, relative to the original center orientation, and their vertex sets grow monotonically. Write b_i for the number of older siblings of B_i; b_i is finite (0 or 1). When B_i is ordinary, its parent v0 is always selected, and B_i is fully active unless an older identical original sibling is selected. Indeed for any ordinary original child branch its smallest birth label is its root label, and a branch containing the centroid cannot be an identical ordinary sibling.

Let A_i(t), D_i(t) be accumulated ordinary active and ordinary inactive calendar times. To compare them, count weighted events: W_A increases by 1/q_R(B_i) immediately before each addition inside B_i while ordinary and active; W_D increases by the same weight when B_i is ordinary inactive and a selected identical older sibling grows. Their predictable compensators are respectively A_i and D_i, by the total active rates of the copies. Each jump is <=1 and each martingale's predictable quadratic variation through time t is <=t. Thus the differences W_A-A_i and W_D-D_i are o(t) almost surely, uniformly for times in [0,t], by the L^2 Doob inequality on dyadic intervals and Borel-Cantelli.

For any interval [s,t] throughout which B_i stays ordinary, at its current size m every older sibling can leave size m at most once. Its q_R is fixed until B_i itself grows. Hence each completed size contributes at most b_i times the corresponding own weighted event to W_D; the last incomplete size contributes at most b_i. In particular
    W_D(t)-W_D(s) <= b_i[W_A(t)-W_A(s)] + b_i.
Therefore when B_i stays ordinary throughout [t/2,t], its active time increment is at least a_i t for all sufficiently large t, with a_i=1/[4(b_i+1)].

Follow the oldest original child recursively inside B_i until reaching its terminal leaf. This spine never shortens; it lengthens by one when the terminal leaf is selected and receives an attachment. Whenever B_i is ordinary active, all spine vertices are representatives inside B_i, because at each vertex the oldest child is the oldest in its equal-shape group. Thus the counting process of such extensions during ordinary active times has compensator A_i, martingale bracket <=t, and the same uniform o(t) estimate. On an entirely ordinary interval [t/2,t] with active increment >=a_i t, take u at which half a_i t of active time has accumulated. At u the spine length is at least a_i t/3 for large t. Rooted orbits cannot mix depths, so thereafter q_R(B_i)>=a_i t/3. By the W_A compensator estimate, its subsequent weighted own events total at least a_i t/3 by t. Each such event has weight <=3/(a_i t), so the branch has gained at least a_i^2 t^2/9 vertices. If B_i instead is nonordinary somewhere in [t/2,t], its size there is at least N(t/2)/2, exponentially large by the predecessor positive lower growth bound; its size cannot decrease. Hence for both i, almost surely |B_i(t)|>=c_i t^2 for all sufficiently large t, with c_i>0.

If a full automorphism moves v0, either a bicentroid edge flip occurs or a pair of identical child branches in the centroid decomposition is exchanged at some ancestor of v0. The branch containing v0 in such a pair contains at least one of B_1 and B_2: at most one original root child lies on the direction towards the centroid. Its size is at least min_i c_i t^2. The flip is eventually impossible by Section 2; the repeated branch contradicts Section 5 because log N(t)<=lambda_0 t+O_omega(1). Thus almost surely all sufficiently late trees have v0 fixed by every automorphism. This proves kernel equality to rooted growth, since the rooted group is exactly the subgroup fixing v0.

## 7. Rooted high-degree suppression has exponentially small expected logarithmic charge

Consider now the rooted orbit process from any fixed finite rooted seed. Use oldest-child priority; labels in the seed may be given any fixed order consistent with its rooted ancestry (only the finite seed pairs matter). Let I_{>=k}(s) be the number of vertices of degree >=k in the unrooted sense which are not selected representatives. Define the nonnegative charge J_k(t)=integral_0^t I_{>=k}(s)/N(s) ds. All root orbits and degrees refer to the current tree.

For every inactive vertex, take its first inactive ancestor branch on the path from the root. The parent of that branch is active; the branch is identical to a selected older sibling. All vertices in the inactive branch have degree <=its size (including the edge to its parent), so any inactive vertex with degree >=k requires branch size m>=k. Bound its contribution by m/N(s), one charge per such inactive branch, to the ordered pair of younger copy and selected older identical copy. At a time when the older copy is selected, all of its rooted orbits are active, so its intrinsic clock advances at unit calendar speed. For each pair and size m the total charged time is bounded by the older copy's intrinsic residual holding time at m, whether the actual charge occurs in one interval or many.

At the birth of a new child branch (new leaf) at size n+1, condition on the complete current state. Its intrinsic chain from singleton and each older sibling's intrinsic chain from its present shape can be sampled independently, by the same paused-clock construction as Section 3 (in a fixed rooted process there is no half-size restriction). The older residual holds, conditional on the intrinsic paths, have means <=1. From (1) the probability of equality at size m is <=m 2^(-(m-1)), uniformly in the older starting shape. Since N(s)>=n+1 for any later charge, the conditional expected entire future charge Y_{ij,k} of a specified pair (younger i, older j) is bounded by
    E[Y_{ij,k}|birth state] <= C_k/(n+1),
    C_k=sum_(m>=k) m^2 2^(-(m-1))
       =2^(2-k)(k^2+2k+3).                               (4)
It is harmless to sample separate local couplings for expectation bounds for each pair. The charge itself is defined on the actual rooted process and is nonnegative. For pairs already present in the finite seed the same argument using (1) with arbitrary fixed initial sizes gives a finite expected total charge (a seed-dependent constant). At any given finite later birth the expected charge is likewise finite. Consequently the sum of charges from any finite random collection of these pairs is almost surely finite (countably many pairs individually have finite charge).

The number of older siblings at a new birth is bounded by the degree of the selected attachment parent. Conditional on the current rooted tree with q_n rooted vertex orbits, the expected degree of that parent is <=2(n-1)/q_n, since the representatives are distinct vertices and the sum of all degrees is 2(n-1). Fix epsilon>0. Restrict attention to "good births" at sizes n with q_n>=epsilon n, a predictable restriction on the pre-birth state. Let S_k(M) be the sum of their full lifetime pair charges for births from the seed size through M-1. From (4),
    E S_k(M) <= (2/epsilon) C_k log M + O_k(1).          (5)
On every path with eventual q_n>=epsilon n, the bad births and the seed pairs form a finite collection. Thus
    J_k(tau_M) <= S_k(M) + O_(omega,k)(1)                 (6)
on such paths. The expectation bound is unconditional and does not rely on any limiting degree law, independence of ancestor clocks, or a uniform bound on the number of siblings. Equations (5)-(6) hold for arbitrary finite seeds.

## 8. The genuine model cannot converge to the proxy law

First consider the rooted chain of Section 7. Let E be the event that it has eventual q_n>=epsilon n, eventual N(t)<=C_omega exp(lambda_0 t) with lambda_0=3/4, and convergence of its degree fractions to all p_k in the theorem. Let N_k(n) be the number of degree-k vertices and A_k(n) the number of rooted orbits of degree k. For fixed k>=2 the count of degree >=k+1 vertices increases by one exactly when an attachment is made to a degree-k orbit. The conditional probability of this is A_k(n)/q_n. The bounded-increment martingale strong law and the assumed limiting fractions give on E
    (1/M)sum_(n<M) A_k(n)/q_n -> sum_(j>=k+1)p_j
                                      =r c^(k-1)=p_k/alpha.
Convergence of the tail count follows from convergence of the finitely many lower degree fractions and total mass one. By partial summation,
    (1/log M)sum_(n<M) A_k(n)/(n q_n) -> p_k/alpha.        (7)
Continuous holding times are independent mean-one exponentials E_n divided by q_n, conditionally on the embedded chain. With q_n>=epsilon n eventually, the series of centered holding times, and the analogous series weighted by any [0,1]-valued embedded state quantities, converge almost surely: restrict to q_n>=epsilon n, use conditional square summability, and handle the finite remaining prefix. In particular tau_M=sum_(n<M)1/q_n+O_omega(1), so tau_M=O_omega(log M) on E. The upper growth bound implies liminf tau_M/log M>=1/lambda_0. Since N_k(n)/n->p_k, the sum of (N_k(n)/n-p_k)/q_n through M is o(log M). Combining these facts, (7), and nonnegativity of inactive counts,
    liminf_(M->infinity) J_k(tau_M)/log M
    >= liminf (1/log M) integral_0^tau_M [N_k(N(s))-A_k(N(s))]/N(s) ds
    >= p_k (1/lambda_0-1/alpha).                         (8)

By (6) the same lower bound holds for liminf S_k(M)/log M on E; the variables are nonnegative on the whole probability space. Fatou and (5) imply
    Pr(E) p_k (1/lambda_0-1/alpha) <= (2/epsilon) C_k.
This holds for every fixed k>=2 (use the intersection of countably many full-probability martingale events). As k->infinity, C_k/p_k tends to zero, since c>1/2. The gap 1/lambda_0-1/alpha is strictly positive. Hence Pr(E)=0.

Finally return to genuine unrooted growth. For every deterministic size n_0 condition on its finite labeled tree and couple its subsequent unrooted chain to a rooted chain fixing v0, including the exponential holding times, until the first full automorphism that moves v0. Whenever v0 is fixed the full and rooted orbit kernels are identical, so this is a coupling of the correct marginal kernels until stopping. On the event v0 is fixed at every size >=n_0, both continuations coincide indefinitely. The unrooted bounds from the predecessor apply almost surely to the actual process, with epsilon, e.g., 3/10; the finite time shift of starting at n_0 does not change exponential growth bounds or degree fractions. The rooted zero-probability conclusion just proved applies to each fixed seed, so the event of convergence to the proxy law together with perpetual fixation beyond n_0 has probability zero. Take the countable union in n_0 and use Section 6. This avoids conditioning a Markov process on its random last nonfixation time.

## 9. Consequences and limits

The genuine process does not merely run on a slower clock than the proxy: almost surely its empirical degree distribution cannot converge to the proxy's exact geometric law. The obstruction is quantitative: per-logarithmic-size charge from suppressed branches supporting degree k is at most O(k^2 2^(-k)) in expectation, whereas the proxy law and the strict growth gap would demand order c^k, with c>1/2. Root fixation permits use of this independent-intrinsic-branch entropy estimate without a false assumption of rooted kernels in the unrooted process.

The proof gives neither existence nor a formula for the true limiting law; neither the actual growth exponent nor the full process's degree-tail asymptotics are determined. The rooted entropy argument, macroscopic count and washout, and charge inequality are all analytic except the four elementary rational comparisons reproduced by the companion script. No full Lean formalization is claimed. Independent review should particularly scrutinize the representative coupling and the stopping/charge arguments; the earlier growth/entropy theorem itself awaits independent review. This is not a new original solution count or a claim of external novelty clearance.
