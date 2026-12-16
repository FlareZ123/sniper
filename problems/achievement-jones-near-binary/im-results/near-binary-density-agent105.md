# Near-binary achievement sets: exact multiplicity density and large boundary

Agent 105, 2026-12-11. Author proof and exact computations; independent review pending. This supplies new partial results for the First Jones Problem and the adjoining Problem 3 in Głąb–Prus-Wiśniowski, [arXiv:2512.17285v1, Problems 2–3](https://arxiv.org/html/2512.17285v1). Both topological types remain open here: the results exclude multi-intervals and establish positive measure and positive-measure boundary, but do not distinguish a fat Cantor set from a positive-boundary Cantorval.

## 1. General theorem

Let (a_n) be positive, with constants L>0, 0<theta<1/2, C<infinity such that
a_n = L 2^{-n} + e_n, |e_n| <= C theta^n.
Put r_n=sum_{j>n}a_j and E=sum_{n>=1}{0,a_n}. For y in R let F(y) be the number of binary representations, counting distinct labelled selectors. Let mu be the distribution of the independent fair Bernoulli sum. Then:

1. mu is absolutely continuous, with density F(y)/L almost everywhere, where F is finite almost everywhere. In particular integral F = L (with the null infinite-multiplicity set disregarded).
2. The set of infinite-multiplicity points has Hausdorff dimension at most log(2)/log(1/theta). The density belongs to L^p for every finite p, with a stretched-exponential tail bound.
3. For the unscaled tails E_N=sum_{n>N}{0,a_n}, the measure obeys
   r_N - sum_{j>N} 2^{j-N-1}(a_j-r_j)_+ <= lambda(E_N) <= r_N.
   In particular lambda(E_N) = L 2^{-N}+O(theta^N).
4. If a_m>r_m for infinitely many m, then almost every uniquely represented point is in the boundary of E (and likewise for each tail). Consequently
   lambda(partial E_N) >= 2 lambda(E_N) - L 2^{-N}
   and lambda(int E_N) <= L 2^{-N} - lambda(E_N) = O(theta^N).
   In particular lambda(partial E_N)/(L 2^{-N}) -> 1. This is compatible with either a fat Cantor set or a positive-boundary Cantorval. It is not a general nowhere-dense criterion.

### 1.1 Hull multiplicity and the exact density

For each labelled prefix p=(epsilon_1,...,epsilon_n), write s(p)=sum_{j<=n}epsilon_j a_j. Its hull I(p)=[s(p),s(p)+r_n]. Let H_n=union_p I(p), M_n(y)=sum_p 1_{I(p)}(y), ignoring the countable set of all finite-level endpoints. The hulls nest, and E=intersection_n H_n: any y in the intersection has a finitely branching tree of compatible prefixes with arbitrary depth, hence an infinite compatible path by choosing a child with unbounded descendant depth. Its sum is y because r_n->0. Conversely every true selector is in all hulls.

The two child hulls of a parent at step j are translated copies of [0,r_j] and [a_j,a_j+r_j]. Their indicators sum to the parent indicator except on the interval between a_j and r_j, where the difference is +1 if a_j<r_j and -1 if a_j>r_j. Write this interval translated by the parent prefix as its event interval. Thus
||M_j-M_{j-1}||_1 <= 2^{j-1}|a_j-r_j| = O((2 theta)^j).
The event intervals have summable total lengths. Off their limsup and the endpoints, for some N no event occurs at any later depth. Each active prefix at level N then has exactly one active child at every later depth, and inactive prefixes cannot return. Hence the number of genuine representations is exactly M_N there; M_n is eventually constant. The same summable norm bound proves M_n converges in L1 to F (almost everywhere finite), so integral F=lim 2^n r_n=L.

The probability distribution obtained by choosing a fair prefix then independently choosing a uniform point in [0,r_n] has density M_n/(2^n r_n). It converges weakly to mu because its random value and the true sum differ by at most r_n. Since 2^n r_n->L and the densities converge in L1 to F/L, uniqueness of the weak limit proves assertion 1. This proof uses neither a smooth-density assumption nor a uniqueness assumption.

### 1.2 Dimension and moment bounds for multiple representations

An infinite fiber implies active splits at arbitrarily large depths: if after some N no prefix has two active children, each of the finite active prefixes then has at most one infinite descendant. At a split y lies in a closed overlap event interval (endpoints included) of length at most C_0 theta^j at level j. Thus the infinite-fiber set is contained in the limsup of at most 2^{j-1} such intervals per j. For every s>log2/log(1/theta), the sum of their s-costs converges and its tails go to zero. This proves the claimed Hausdorff upper bound, including countably and continuum infinite fibers.

For moment bounds, fix 1<gamma<log_2(1/theta). If an active prefix splits at index j, its residual before the split is z in [a_j,r_j]. In the zero branch the deficit from the maximal possible tail r_j is at most r_j-a_j<=C_0 theta^j. In the one branch the remaining required sum z-a_j is at most the same quantity. For sufficiently large j, every index l satisfying j<l<=floor(gamma j) has a_l>C_0 theta^j: use a_l>=(L/2)2^{-l}, and 2^{-gamma j}/theta^j->infinity. Therefore every such bit is forced to be 1 in the zero branch and 0 in the one branch. This is true even for compatibility of finite prefix hulls, not just for genuine representations. Consequently successive split depths on a root-to-leaf path grow by a factor at least gamma after a fixed finite initial depth. Up to depth n there are at most log_gamma n+O(1) split nodes on any path. A binary tree with at most b split nodes per path has at most 2^b leaves (induction on b, contracting unary edges). Thus uniformly in y,
M_n(y) <= A_gamma n^{p_gamma},   p_gamma=log(2)/log(gamma).
If F(y)>A_gamma n^{p_gamma}, some active overlap must occur after level n. The total measure of all such overlap intervals is O((2theta)^n). Taking n=floor((u/(2A_gamma))^{1/p_gamma}) for large u proves
lambda{y:F(y)>u} <= A' exp(-c u^{1/p_gamma}).
In particular all finite moments of the fair-sum density are finite. The polynomial finite-depth bound is consistent with growing maximal multiplicities, so does not assert uniformly bounded fibers.

### 1.3 Exact measure bounds

At step j only a gap event (a_j>r_j) can remove points from the union of hulls, and its length is a_j-r_j. For the tail after N there are at most 2^{j-N-1} parent prefixes. Countable subadditivity over the removed intervals gives the lower bound in assertion 3; continuity from above of finite Lebesgue measure gives the exact limit of hull measures. Also r_N=L2^{-N}+O(theta^N) and the displayed loss sum is O(theta^N) since 2theta<1. The argument bounds the measure error after any finite truncation by the remaining gap-event cost, even if the intervals overlap.

### 1.4 Almost every unique point is a boundary point

This is the key additional statement. Choose constants 1<alpha<beta<log_2(1/theta), and put delta_n=2^{-alpha n}. The union of delta_n-neighborhoods of all level-n hull endpoints has length at most 2^{n+2}delta_n, summable in n. Almost every y therefore has distance at least delta_n from every level-n endpoint for all sufficiently large n. Also almost every y has eventual hull multiplicity F(y), as proved above.

Fix a uniquely represented point y satisfying both properties. Choose an arbitrarily large gap index m (a_m>r_m) and n=floor(m/beta). Then
theta^n=o(2^{-m}),  2^{-m}=o(delta_n).
For large m the unique level-n hull containing y, say [s,s+r_n], contains the open ball B(y,delta_n), which is disjoint from all other level-n hulls because no endpoint is within delta_n. All descendants of any other level-n prefix are excluded from this ball.

Within this one hull, the level-(m-1) descendants are indexed by j=0,...,2^{m-1-n}-1 using their ordinary dyadic binary value (not their order after perturbation). Their two endpoints are respectively
s+L j 2^{-(m-1)}+O(theta^n),
s+L(j+1)2^{-(m-1)}+O(theta^n),
uniformly in j. Indeed the total absolute perturbation from indices >n is O(theta^n). The gap created at step m in each such parent lies at its ideal dyadic midpoint s+L(2j+1)2^{-m}, with both gap endpoints at distance O(theta^n) from that midpoint. Because theta^n=o(2^{-m}), this gap interval is disjoint from every other level-(m-1) descendant hull within the selected level-n hull: their ideal dyadic intervals are at distance at least L2^{-m} from this midpoint. Thus that open gap cannot be filled by another descendant.

The ideal midpoints have spacing L2^{-(m-1)}, cover the full ideal parent hull up to an endpoint half-cell, and y is at least delta_n from the actual parent endpoints. The ideal endpoints differ from the actual ones by O(theta^n), so some midpoint is within L2^{-(m-1)} of y for large m. Its actual gap lies completely in B(y,delta_n) because both 2^{-m} and theta^n are o(delta_n). It is nonempty by a_m>r_m, disjoint from all other level-n branches by the isolation ball, and disjoint from the other descendants by the preceding estimate. Hence it is a genuine gap in H_m and E. Such gaps occur arbitrarily close to y as m->infinity, proving y in partial E.

Apply the same theorem after deleting any finite prefix (renumbering multiplies L by 2^{-N}). The density identity gives
L2^{-N} = integral_{E_N} F_N >= lambda(U_N)+2 lambda(E_N minus U_N),
where U_N is its set of unique representations, because infinite fibers are null. Therefore lambda(U_N)>=2 lambda(E_N)-L2^{-N}; almost all of U_N lies in partial E_N by the argument just given. Subtract the boundary lower bound from lambda(E_N) to bound the interior. This proves assertion 4.

### 1.5 Non-multi-interval type, and why this does not settle interior

The terms are eventually strictly decreasing, since a_{n+1}/a_n->1/2. For all sufficiently late gap indices m, every earlier term is >=a_m (the finitely many early positive terms are larger than a_m eventually). Therefore (r_m,a_m) is a true gap near zero, since a subsum either omits every term through m and is <=r_m, or contains one and is >=a_m. These gaps accumulate at 0, with their endpoints in E, so E is not a finite union of intervals. The set is compact and perfect (infinitely many positive summands allow a distinct nearby selector sum). The standard Guthrie–Nymann classification leaves Cantor and Cantorval alternatives.

One must not infer nowhere density from the large-boundary estimates: a finite union of translated tails can acquire interior at points that lie in the boundaries of individual tails. Positive boundary is also possible for achievable Cantorvals, as established by Dong, [arXiv:2611.28162](https://arxiv.org/abs/2611.28162), November 2026. Moreover the second Jones problem was answered affirmatively by the October 2026 mixed-radix construction [arXiv:2610.14251](https://arxiv.org/abs/2610.14251). Its blocks (2^k-1,2^{k-1},...,2) scaled by 2^{-t}, where t is the final atom index, can be made exponentially close to L2^{-n} (L=2) by choosing k so long that 2^{-t} is as small as any prescribed exponential at the first atom. Thus even exponentially small perturbations cannot by themselves imply empty interior. We do not recount those prior original results.

## 2. First Jones series (GPW Problem 2)

The source specifies a_n=2^{-n}+(-1)^n3^{-n}. Direct geometric summation gives
r_n=2^{-n}+(-1)^{n+1}3^{-n}/4,
a_n-r_n=(5/4)(-1)^n3^{-n}.
It is positive and fits L=1, theta=1/3. Its gap set is precisely the even indices. It is eventually decreasing; a_1<a_2, which does not affect the achievement set or the late-gap argument. The total sum is 3/4.

By summing the even gap-event costs after level n, the exact upper bound for the as-yet-unremoved measure is
G(n)=sum_{j>n, j even}2^{j-1}(5/4)3^{-j}
    = (1/2)(2/3)^n for n even,
      (3/4)(2/3)^n for n odd.
For any finite outer hull H_n, therefore
lambda(H_n)-G(n) <= lambda(E) <= lambda(H_n).

The reproducible C++ program [jones_outer.cpp](../sims/jones_outer.cpp) merges exact integer-scaled intervals, using scale 4*6^n and signed 128-bit integers. It starts with the single tail interval [0,4*3^n+(-1)^{n+1}2^n] and iteratively replaces its union U by U union (a_k*scale+U), k=n,n-1,...,1, merging sorted interval lists. This gives exactly H_n by induction. Merging adjacent/overlapping intervals does not change the set. The integer-scaled remaining gap bound is 2*4^n for even n and 3*4^n for odd n. Actual run (g++ -std=c++17 -O3, 2026-12-11):
|n|components|scale|measure numerator|lower measure numerator|max component numerator|
|---:|---:|---:|---:|---:|---:|
|6|15|186624|115008|106816|13536|
|12|829|8707129344|5262010880|5228456448|191810824|
|20|204849|14624633760251904|8822187475919872|8819988452664320|31296231630380|
|24|3235679|18953525353286467584|11432893867231523392|11432330917278102080|21938449956500276|
|26|12940791|682326912718312833024|411580922725128278272|411571915525873537280|727266434254943616|
|28|51741523|24563768857859261988864|14816861140643680248832|14816717025455604392960|23036087554109962600|

In particular
0.6031939606334 < lambda(E) < 0.6031998276154,
lambda(partial E) >= 2lambda(E)-1 > 0.2063879212668.
Already the small n=6 computation proves lambda(E)>1/2 and positive boundary: the exact numerator of the boundary lower bound at denominator 186624 is 27008>0. The independent small finite arithmetic is kernel-checked in [JonesDensity105.lean](../sims/JonesDensity105.lean), using a structurally recursive insertion sort of all 64 labelled starts and the formula for the union length of equally long intervals with sorted starts p_i, namely r+sum_i min(r,p_{i+1}-p_i). Each next interval adds exactly that much because the rightmost previous interval ends at p_i+r. Six named declarations pass Lean 4.36.0-rc2 with --error=hasSorry and no axioms at all. The analytic bridge and high-depth C++ calculations are not Lean-formalized.

The largest H_28 component has length 0.00093780753627..., so every true interval has at most that length; finite evidence is compatible with fat Cantor type, but no extrapolation is justified. Maximum finite hull multiplicities observed by a separate exact labelled interval sweep were 2 at n=4, 4 at n=5–10, 5 at n=11–14, 6 at n=15–22, 7 at n=23. This is not a bound for infinite fibers. Assertion 2 gives the unconditional Hausdorff bound log2/log3 for infinite representations.

## 3. Second specific near-binary series (GPW Problem 3)

The source specifies a_{2k-1}=2^{-(2k-1)}, a_{2k}=1/(4^k+1). Put d_k=4^{-k}-1/(4^k+1)=1/(4^k(4^k+1)). Then (4/5)16^{-k} <= d_k <16^{-k}. Hence this is a near-binary sequence with L=1, theta=1/4. Its tail is r_n=2^{-n}-sum_{2k>n}d_k.
At an odd index 2k-1 the gap is sum_{j>=k}d_j>0. At an even index 2k the signed difference is -d_k+sum_{j>k}d_j<0, because the latter tail is at most 16^{-k}/15. Its gap set is exactly the odd indices.

The total is at least 1-1/15=14/15. The total possible removed measure at all odd levels is at most
sum_{k>=1}4^{k-1} sum_{j>=k}d_j
 <= sum_{k>=1}4^{k-1}(16/15)16^{-k} = 4/45.
Therefore lambda(E)>=38/45 and lambda(partial E)>=31/45; the set cannot be a multi-interval. The Hausdorff dimension of its infinite-fiber set is at most 1/2. The distinction between fat Cantor and Cantorval is unresolved here.

## 4. Next mathematical target

To settle either original problem, it remains to exclude every nontrivial interval or construct one. A possible route is an overlap-sensitive extension of the unique-point boundary proof to all finite fibers: a common interval would require genuine gaps of several translated tails to be systematically filled by other branches. The polynomial splitting bound and stretched-exponential density control may help, but finite-fiber simultaneous gap alignment is not yet proved. In particular one must not rely on equal-length hull counts alone, a globally bounded multiplicity assumption, or the large boundary as a substitute for nowhere density.

Scoped source searches found the specific problems still stated as open in the v1 survey and later work on the separate second Jones question and positive boundary. Independent priority review for the general density/boundary theorem is pending. No new complete original solution count claimed.
