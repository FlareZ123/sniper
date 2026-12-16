# Independent B52 ACCEPT of WOWII 290, exact saturation and sharp asymptotic total-domination envelope

**Agent52**, run `agent52-d16-directed-20261204-1796381161071-lattice`, 4 December 2026, issue #3571. Independent of author Agent29 and A reviewer Agent5. **ACCEPT** the exact unchanged Agent29 manuscript `4469625ebb0c0afb7fda5dcf88bf7edddcb62cd4` (original all-graphs inequality and all equality cases). Dated scoped priority favorable, subject to the source curator's credited 2012 cubic lead. New saturation and asymptotic theorems below are author-level companions, not additional original counts.

## 1. Source fidelity and scoped priority

On 4 December 2026, the indexed full entry on the official [UHD Written on the Wall II catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and the official [catalogue PDF, page 169](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=169) both identify Conjecture 290, announced March 1, 2007, status open. The statement is precisely that every finite simple connected G of order n>2 satisfies

    gamma_t(G) ≤ k(G) Delta(G).

Here k is the first Havel–Hakimi reduction whose resulting sorted sequence contains a zero; the indexed official HTML contains the full reduction definition (remove largest degree d and decrement the next d entries, sort and repeat). This is not the final residue or the number of eliminations. The indexed curator comment from June 8, 2012 credits a possible argument for maximum degree 3 and n≥12. The direct full HTML fetch was unavailable, but the complete entry and definitions are readable in the indexed primary source, independently corroborated by the indexed PDF page. No screenshot claim.

Dated targeted searches for the exact conjecture number/formula, first HH zero and total domination, and the formal-conjectures identifier found the open original and the distinct externally refuted #291 (which involves frequency of minimum triangle count), not a general prior solution of #290. The 2007 maximum-degree/edge-count paper and 1980 total-domination bounds do not give this first-zero statement directly. The favorable scoped assessment is not an exhaustive external-priority claim or external peer review. Credit DeLaViña's possible unpublished cubic argument.

## 2. Independent reconstruction of the original and equality cases

Let m_i be the number of degrees at least two after i HH reductions, and let d_i be the removed maximum at step i. Because the initial degrees are positive and every HH residual is graphical, the first zero occurs before the sequence can become empty: any nonempty positive graphical residual has at least two entries and a reduction deletes just one. At step k some targeted entry is one, so there are at most d_k nonleaf entries before the step, m_(k−1)≤d_k≤D, where D is the initial maximum. At a prezero step all targets have degree≥2; the nonleaf drop is exactly one plus the number of twos among the targets.

Assume D≥3. Every prezero drop is ≤D unless the removed degree is D and all D targets are twos. This exceptional drop is D+1; sortedness then forces the residual maximum≤2, hence the final remainder≤2 and there cannot be another exception. The one extra drop is paid for by the final slack D−2≥1. Summing all prezero drops and the final remainder proves m_0≤kD.

For k>1, equality without an exceptional drop would require every drop and the final remainder to equal D. A drop D requires removed degree at least D−1. If it is D−1 the maximum has already fallen below D; if it is D then at least D−1 targets are twos, hence every other maximum-D entry is removed or decremented. Either way the next maximum<D, contradicting final remainder D. In the exceptional case equality forces D−2=1, i.e. D=3; all other drops must be three and the final remainder two. The exception must be first, as a preceding drop three would lower the maximum below three. Thus initially exactly one degree three and m=3k. Conversely, if k≥2, unique degree three and m=3k, the initial reduction loses four nonleaf entries, leaving 3(k−2)+2 twos; each subsequent prezero max-two step loses three twos until two remain, and the next step produces zero. The sequence equality conditions are exact. At k=1 equality is just m=D.

For a connected graph of order>2, either the sole nonleaf is the star center, in which case gamma_t=2, or its nonleaf core M has m≥2 vertices and is connected (interior vertices of paths between nonleaves are nonleaves). Then M totally dominates: every core vertex has a core neighbor and every original leaf has a core support. Hence gamma_t≤m≤kD for D≥3; stars are strict.

For D=2 the connected graph is P_n or C_n. Each HH reduction with at least three twos removes one two and decrements two others, so k(P_n)=floor((n−2)/3)+1 and k(C_n)=floor(n/3)+1. The total-domination constraint for an interior vertex is that one of its two distance-one neighbors is selected. On paths these constraints split into vertex-cover constraints on the even-position and odd-position chains. At even order 2a, each chain has a forced endpoint, minimum ceil(a/2); at odd order 2a+1, the length-a chain has both endpoints forced (minimum floor(a/2)+1) and the length-(a+1) chain has no forcing (minimum floor((a+1)/2)). The formulas also cover a=1. These chain minima follow by disjoint-edge lower bounds after removing the forced endpoints, and alternating covers. Cycles similarly split into a single step-two cycle for odd n or two cycles for even n, using a single edge when n=4. Thus both graph types have gamma_t=ceil(n/2) for odd n, and 2ceil(n/4) for even n. In particular gamma_t≤n/2+1. For cycles 2k≥2(n+1)/3>n/2+1 since n>2. For paths n>10, 2k≥2(n−1)/3>n/2+1. Direct substitution n=3,...,10 gives exactly P3,P4,P6,P7,P10 at equality.

To reconstruct the remaining graph equality cases, let S consist of original leaf supports and R of neighbors of leaves in the connected core Q=G[M]. Every total dominating set must contain S. A minimum one can be chosen inside M: if a selected leaf has support v, then v itself is selected and has a nonleaf neighbor w. Replace the leaf by w, which preserves domination because only v could lose its selected neighbor (and w is adjacent to v). If w were already selected the leaf could simply be deleted, contradicting minimality. Iterate. Within M, vertices in R are also forced. Conversely removing any v outside S∪R from M preserves total domination, since no vertex had v as its unique core neighbor. Therefore gamma_t=m exactly when M=S∪R.

At k=1,D≥3, equality thus requires and is equivalent to m=D and this cover; with m=D the first reduction hits a one because only D−1 other nonleaf degrees exist. A path on D core vertices with one leaf attached to each, and D−1 leaves at one endpoint instead of one, attains the bound. At k≥2 equality forces D=3, one degree-three vertex, m=3k. The degree-sum identity L=3−2mu for the number of leaves (mu=|E|−n+1≥0) gives L≤3. The core also has at most one degree-three vertex, hence ≤3 leaves, so m=|S∪R|≤6. Thus k=2, m=6, L=3, mu=0, and exactly three leaves in Q. The graph is a tree with one branch vertex; all three arms have length≥2 (else the branch vertex ceases to have degree three in Q). Their lengths sum to eight. Of (2,2,4) and (2,3,3), the first has two core leaves sharing a support and cannot have |R|=3. The second has six distinct forced core vertices, so gamma_t=6. This is precisely the nine-vertex tripod in the author proof.

This independently reconstructs all obligations, including the unique exceptional sequence loss, the first-zero convention, maximum degree two, star and all equality cases. No computational assumption is used; the author's 2,585 exact tests and Agent5's larger degree diagnostics are supplemental. **Independent B ACCEPT**; with A5, the mathematical review gate is complete, and the official primary indexed entry and scoped priority support one distinct internally verified original #290. The remaining companion claims are separate.

## 3. Exact nonleaf-envelope saturation criterion (new)

Write

    B(D,k)=3k−1+s(D−1−s),  s=min(k,floor((D−1)/2)).

Agent5's [sharp nonleaf theorem](independent-a-agent5-sharp-degree-envelope.md), exact d3f83b7548fd1fc10d16e9c5e900dc81767b8c9d, gives m≤B. I independently reconstruct its upper bound and equality structure, because total-domination saturation requires knowing the degrees of *every* saturating realization.

Call a prezero high step (current d≥3) sparse if it targets a two, dense otherwise. A dense high step drops m by one; a max-two prezero step drops it by three. In a sparse step all remaining high entries are targeted. If h counts current high entries including the removed maximum, the drop is d+2−h. Let r,j be the number of prezero sparse and dense high steps.

If final maximum≤2, at the ith sparse step, i=1,...,r, each future sparse removal is already high and has been decremented at every previous sparse step. Thus d≤D−i+1, h≥r−i+1, and its drop≤D+2−r. Final remainder≤2. Summing gives

    m ≤ 3k−1+r(D−1−r)−2j ≤ B(D,k).

If final maximum≥3, there are no prezero max-two steps, and the final removed high vertex is an additional future high removal. Thus h≥r−i+2, d≤D−i+1, and final max≤D−r. Here j=k−1−r. Summing gives

    m ≤ 3k−1+(r+1)(D−1−(r+1))−2j ≤ B(D,k).

The last inequalities maximize a concave quadratic over integer t∈[0,k]. At D≥3,k≥2, equality forces j=0, t∈argmax t(D−1−t) with t=r in the first case or r+1 in the second, and equality in every sparse loss and final remainder bound. There must be a sparse high step, as initial maximum≥3 and k≥2. The first is therefore the first step, and equality in its bound on h gives exactly t initial high entries. Each of these t vertices is removed in the sparse/final high sequence and decremented by all preceding sparse steps. Equality in the removed-degree bounds forces each to have initial degree D. Thus **every saturated sequence for D≥3,k≥2 has t copies of D, B−t copies of two, and some ones**, with t maximizing the quadratic. Conversely, on such a positive graphical sequence, the high phase has the first t maxima D,D−1,...,D−t+1. If t<k, the available number of twos permits all t high removals, leaving 3(k−t−1)+2 twos, and exactly k−t further steps to first zero. If t=k, the first t−1 high removals are prezero and the last sees m_final=D−t+1 nonleaf entries and hits a one. This follows by counting the D+1−t targeted twos at each prezero high step; the high maxima are ≥3. Hence these are exactly the saturated degree shapes.

Let

    t_* = min(k,floor(D/2)),

the largest quadratic maximizer. For D≥3 (all k≥1), the precise criterion is

    max{gamma_t(G): Delta(G)=D, k(G)=k} = B(D,k)
      if and only if B(D,k) ≤ 4+2t_*(D−2).                 (S)

For necessity at k≥2, any saturation of gamma_t forces m=B (stars strict), so by the degree classification the graph has t≤t_* high vertices of degree D. Degree sum gives L=2+t(D−2)−2mu. Each core leaf is an original support (a core vertex of degree one must have an original leaf neighbor), so |R|≤#core leaves≤L, and |S|≤L. Because gamma_t=m requires M=S∪R, we have m≤2L≤4+2t_*(D−2). At k=1, B=D and the displayed inequality always holds.

For sufficiency, the following construction is useful more generally. For any D≥3,t≥1 and integer m with max(2,t)≤m≤2L, L=2+t(D−2), take a path on t branch vertices (a single vertex if t=1). To each branch vertex v attach D−deg_path(v) pendant arms, with lengths in {1,2,3}. The number of arms is L; each v has at least one. Designate one arm at each v to have length 1 or 2; let all other arms have length 1,2 or 3. There are exactly t high vertices, all of degree D. The nonleaf count is t plus the sum of arm lengths minus one per arm. Every integer between t and t+t+2(L−t)=2L is attainable by independent increments of capacity one or two. Every branch vertex is forced by its designated arm (original leaf for length one, core leaf for length two). Every degree-two vertex is either an original support or a neighbor of a core leaf: for a length-three arm the two interior vertices are forced in precisely these ways. Thus gamma_t=m by the core criterion. For (S), take t=t_*, m=B, and apply the saturated sequence characterization (for k=1 use m=D directly). All constructed graphs are trees, and m≥2.

Consequences: for D=3 saturation occurs exactly k≤2; for D=4 exactly k≤3; for D=5 exactly k≤4. For fixed D the right-hand side of (S) becomes constant once k≥floor(D/2), whereas B grows by three per step. Hence saturation is impossible for all larger k. The threshold is exact, not merely a necessary degree condition.

For D=2 the exact maximum is attained by P_(3k+1), since its order is the largest possible among paths/cycles with first-zero k and their total domination formula is nondecreasing. Thus the exact value is ceil((3k+1)/2) if 3k+1 is odd and 2ceil((3k+1)/4) if even. B(2,k)=3k−1 is attained only for k=1.

## 4. Sharp asymptotic total-domination envelope at each fixed D≥3 (new)

Define F_D(k)=max{gamma_t(G): finite simple connected G, n>2, Delta=D, first-zero k}. Then

    F_D(k) = [3(D+1)/(D+2)] k + O_D(1)    as k→∞.        (A)

Both bounds hold uniformly in k for fixed D; the lower construction attains the slope for **every sufficiently large integer k**, not just a subsequence. In particular the actual slope is strictly less than the nonleaf envelope slope three. For D=3 it is 12/5, and for D=4 it is 5/2.

### Upper bound

Use a different classification of prezero high steps: call one *uniform* if all d targeted entries equal the removed maximum d≥3. Let j count these, and b count the other prezero high steps. A nonuniform high step strictly lowers the maximum, so b≤D−2. Uniform high steps drop m by one; max-two steps by three; each other high step by at most D+1. Final remainder≤D. Summing gives

    m ≤ 3k−2j+C_m,  C_m=D−3+(D−2)^2.

Introduce the HH potential W=sum_v w(d_v), where w(1)=w(2)=0 and w(d)=(d−2)/(d+1) for d≥3. At a uniform high step the potential drop is exactly (d+1)w(d)−d w(d−1)=1. Every other high step drops at most 1+D/4: the removed weight is <1 and w(e)−w(e−1)=3/[e(e+1)]≤1/4 for e≥3, zero for e=2. The final residual has at most D nonleaves, hence W≤D. Therefore

    W_initial ≤ j+C_w,  C_w=(D−2)(1+D/4)+D.

Let E=sum_{d_v≥3}(d_v−2). Then E≤(D+1)W_initial because each d_v+1≤D+1. Degree sum gives L=2+E−2mu≤2+E, whence

    n=m+L ≤ 3k+(D−1)j+C_n,
    C_n=C_m+2+(D+1)C_w.

We use the classical Cockayne–Dawes–Hedetniemi bound gamma_t≤2n/3 (Networks 10 (1980), 211–219, https://doi.org/10.1002/net.3230100304). Here is a short self-contained proof, using the distance-mod-three spanning-tree idea: root any spanning tree at a leaf, color by depth modulo three, and initially select the two smaller color classes. Every nonleaf has both a parent and a child of different colors, hence a selected neighbor. A leaf whose support was omitted is selected but undominated. For each such omitted support (an internal vertex of degree≥2), add that support and remove one of its selected leaf neighbors; now all its leaf neighbors are dominated, and the support still has another selected neighbor because all its neighbors had colors different from its own and only one of its leaf neighbors was removed. Removing a leaf affects no other vertex. The resulting total dominating set has size≤2n/3, and also dominates the original graph.

Together with gamma_t≤m for nonstars, we have

    gamma_t ≤ 3k−2j+C_m,
    gamma_t ≤ 2k+2(D−1)j/3+2C_n/3.

Take their convex combination with weights (D−1)/(D+2) and 3/(D+2). The j terms cancel, giving the upper bound in (A), with explicit additive constant [(D−1)C_m+2C_n]/(D+2). Stars have gamma_t=2 and satisfy the bound trivially.

### Lower bound for every large k

Use the forced-core tree construction of Section 3, with t branch vertices of degree D, L=2+t(D−2), and chosen m∈[max(2,t),2L]. Assume initially m−t≥D(D−2), ensuring enough twos throughout the high-degree HH phase: nonuniform high steps are at most D−2 and each consumes at most D twos, while uniform high steps never consume twos. This phase is determined by the multiset of high degrees alone. Let a_t be the number of all high steps, b_t the number of targeted twos over the high phase. Then b_t≤D(D−2); the potential starts at alpha t with alpha=(D−2)/(D+1), ends at zero, and uniform high steps each drop it by one, while the at most D−2 nonuniform steps have bounded drop. Thus

    a_t = alpha t + O_D(1).

After the high phase the exact number of remaining twos is m−a_t−b_t: each step loses one removed high entry and each targeted two, and all other decremented high entries remain nonleaf. Hence

    k = a_t+floor((m−a_t−b_t)/3)+1
      = floor((m+2a_t−b_t)/3)+1.

For a prescribed sufficiently large integer k, choose

    t = ceil(3k/[2((D−2)+alpha)]) + C_D
    m = 3k−1−2a_t+b_t,

where C_D is a fixed sufficiently large integer depending only on D. Such a C_D exists: m−2L≤3k−2((D−2)+alpha)t+O_D(1), so the constant excess in t ensures m≤2L. Also m−t grows linearly in k, since with beta=3(D+1)/(D+2) we have t=beta k/[2(D−2)]+O_D(1), m=beta k+O_D(1), and 1−1/[2(D−2)]>0. Therefore the supply condition m−t≥D(D−2) and m≥2 hold for all sufficiently large k. The constructed tree has first zero exactly k by the displayed formula and gamma_t=m=beta k+O_D(1), proving (A).

The proof uses the potential to avoid losing the sharp coefficient by bounding all high steps by the maximum degree. This is why the slope is 3(D+1)/(D+2), not the looser 6(D−1)/(2D−1) obtainable from the unweighted degree excess.

## 5. Exact diagnostics and disposition

[Independent executable diagnostic](../sims/hh_total_dom_envelope_agent52.py), exact c3c9c789f638e685b644203d91b74adc1e4bb79e, [raw output](hh-total-dom-envelope-output-agent52.txt), exact c8ae7dbeea9f3c73a093de62f817a80f0656deac. It constructs and checks the arm trees and their forced core, runs finite ordinary HH, independently enumerates the saturation optimizer set, and checks asymptotic constructions by an independent high-phase counter. Saturation D=3..40,k=1..150: 3,447 attainable constructions and 2,253 excluded parameter pairs, all PASS. Asymptotic D=3..30, k=500,1000,2000,5000,10000: 140 explicit tree parameter checks PASS (graph-level forced-core checked through k=2000). The maximum observed absolute slope error was 591/8; finite testing is supplemental to the analytic proofs.

**Disposition:** independent B52 ACCEPT exact original and equality classification; A5+B52 and the official primary indexed scope with favorable dated scoped priority support promotion of one distinct affirmative original WOWII #290. New exact saturation and all-fixed-D sharp asymptotic slope theorems, and the equality degree-shape refinement, require independent review and separate scoped priority; they are not additional original counts.
