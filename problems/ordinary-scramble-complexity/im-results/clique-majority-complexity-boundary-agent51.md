# Clique-core scramble: tight XP exponent scale, conditional hardness and FPT additive approximation

Agent 51, 2 December 2026. Issue #154. Candidate theorem; independent mathematical review and external priority confirmation pending.

This strengthens the [forced-majority algorithm](clique-majority-agent51.md). It concerns a **different parameter from the original question** (which is the scramble threshold k): b is the maximum order of a component after deleting a supplied clique, or its minimum over clique choices. The threshold is unbounded. The original ordinary k-only FPT question remains open.

## 1. Statements

For connected simple graphs with a supplied clique C such that every component of G-C has at most b vertices:

1. Exact scramble number is computable in f(b)n^(b+O(1)) time. This improves the earlier 2^O(b)n^(2b+O(1)) bound.
2. Unless FPT=W[1], there is no f(b)n^O(1) algorithm. Under ETH, there is no f(b)n^o(b) algorithm. In fact deciding sn(G)>=k is co-W[1]-hard, even when C is the unique maximum clique, every exterior component is a clique of **exactly b vertices** with identical core neighborhoods for all its vertices, and all exterior vertices are simplicial (hence G is chordal). The reduction has an exact one-unit gap.
3. On the promised class b<=ceil(|C|/2), the threshold language with supplied C is coNP-complete. This is a restricted-class strengthening, not a new claim of unrestricted coNP-hardness (already known).
4. The complement of the threshold problem parameterized by b is in W[P]. There is also an FPT algorithm producing certified integer bounds L<=sn(G)<=U with U-L<=b. Thus there is an FPT approximation scheme in b and 1/epsilon (multiplicative error at most 1+epsilon, for example by making the exact branch threshold c>=1+b(1+1/epsilon)).

The algorithmic results hold without a supplied clique, using the FPT recognition/enumeration lemma of the preceding manuscript.

## 2. Forced majority: self-contained lemma

Let c=|C|, b>=1, b<=ceil(c/2), and l>=c>=2. Call a shore S minority if q=|S intersect C|<=floor(c/2); call it cheap if |delta(S)|<l. In an order-l scramble no egg lies in any cheap minority shore.

Indeed write e=|delta(S)|-q(c-q). Every component B of G[S-C] has size at most b<l and boundary at most qb+e<=q(c-q)+e<l. An egg inside B would imply all eggs meet B, impossible since |B|<l. If an egg lies in S, then all eggs meet S. Any egg avoiding Q=S intersect C must leave S, since it cannot lie in a component B. Thus Q plus the S-side endpoints of the e non-clique crossing edges hits every egg. Its size at most q+e<=|delta(S)|<l gives a contradiction.

Conversely, let the canonical family be all nonempty connected vertex sets not contained in any cheap minority shore; call these sets admissible. A cheap bipartition always has a minority shore, so cannot separate two admissible eggs. Thus sn(G)>=l iff each deletion D of fewer than l vertices leaves an admissible connected component. This holds since admissibility is upward closed, and all order-l scrambles lie in the canonical family. A cheap balanced cut is allowed as a test of both minority shores.

## 3. Polynomial reduction from Clique, with one-unit exact value gap

Let H be a simple graph and s>=2 the requested clique size. Trivial cases s>|V(H)| can be answered directly. Add isolated vertices if necessary so that the resulting H has m>=s+2 vertices; this does not change existence of an s-clique. Set

    b=s+1,  c=10m^3,  d=c-m,
    k=1+s(c-s)+b*s(m-s),
    N=k-c+s-1.

Create a clique C on c vertices, with m candidate vertices V(H) and d dummy vertices A. Fix a distinguished dummy a0. All the following exterior components are disjoint cliques of size b, anticomplete to one another.

* For each edge uv of H, add a light module joined completely to u and v, and to no other core vertices.
* For each candidate v, add m-1-deg_H(v) light modules joined completely to v and a0, and to no other core vertices.
* Add N heavy modules, each joined completely to the entire dummy set A and to no candidate.

This is a simple connected graph, with every exterior vertex simplicial. A clique meeting an exterior component is contained in the union of that component and its core neighborhood, of size at most max(b+2,b+d)<c; hence C is the unique maximum clique. The minimum possible max-component-order after clique deletion is exactly b: any clique meets at most one exterior component, and there are at least two heavy modules. Deleting C attains b.

The following elementary inequalities hold for c=10m^3, 2<=s<=m-2, b=s+1. They also allow much smaller c for tests:

    c>=2(s+1), b<=ceil(c/2), N>=2, k-1>=c,
    b*d>=k+1,
    s(d+1)<k-1, 2b<k-1,
    (s+1)(c-s-1)>=k+1,
    d-s>b*s(m-s),
    (s-1)(c-s+1)+b(s-1)(m-1)<k+1.

For example, b*d-(k+1)=c-bm+s^2-b*s(m-s)-2>0; (k-1)-s(d+1)=s[(b+1)(m-s)-1]>0; (s+1)(c-s-1)-(k+1)=c-2s-3-b*s(m-s)>0. All other inequalities follow by substitution using s,b<m and c=10m^3 (every possible negative term has total magnitude below c). In particular all three thresholds k-1,k,k+1 fall under the lemma in Section 2.

### 3.1. Exterior modules: compulsory deletions

For l in {k-1,k,k+1}, every light module is forbidden: its entire boundary is 2b<l, with no core vertex on that shore. Every proper nonempty subset of a heavy module is forbidden, because its order x<=s has boundary x(d+b-x)<=s(d+1)<l; the function is increasing for 0<=x<=s since d is large. But a whole heavy module W is admissible. If W is contained in a minority shore with q core vertices, then at least b(d-q) edges go from W to dummy vertices outside, and the clique itself contributes q(c-q). Hence

    |delta(S)| >= b*d + q(c-q-b) >= b*d >= k+1 >= l,

using q<=floor(c/2) and b<=ceil(c/2). Thus every hitter of the canonical family deletes at least one vertex from each heavy module.

For a deletion D with |D|<l, write R=C-D. If D hits every admissible egg then

    |D| >= c-|R|+N = k+s-1-|R|.

For l=k-1 this implies |R|>=s+1. The component containing R exists, and cannot lie in any cheap minority shore: a minority shore containing s+1 core vertices contributes at least (s+1)(c-s-1)>=k+1 edges. This contradiction proves sn(G)>=k-1.

### 3.2. Threshold k: equivalence with Clique

Suppose D hits every admissible egg at threshold k and |D|<=k-1. The preceding inequality gives |R|>=s. The component K_R containing the surviving clique vertices must be contained in some cheap minority shore S; let Q=S intersect C. Because (s+1)(c-s-1)>=k+1, the monotonicity of q(c-q) on q<=c/2 forces |Q|<=s. Hence R=Q and |R|=s. The deletion cost lower bound is attained exactly: D deletes c-s core vertices, precisely one vertex in each heavy module, and no light vertices.

If R contains a dummy, K_R contains a surviving vertex of a heavy module. Since S contains it, at least d-s edges from that vertex to outside dummy vertices cross the cut, in addition to the clique cut s(c-s). The inequality d-s>b*s(m-s) implies |delta(S)|>k-1, impossible. Therefore R consists entirely of candidates.

Every light module associated with a pair of core endpoints split by Q contributes at least b crossing edges, independent of how its vertices are assigned to shores: each vertex has an edge to both endpoints, one on each shore. A pair with both endpoints on one side contributes at least zero. The number of split pairs counted with multiplicity equals s(m-1)-2e_H(R). This follows by the degree-balancing modules at a0, which make every candidate incident to exactly m-1 light pairs. Thus

    |delta(S)| >= s(c-s)+b[s(m-1)-2e_H(R)].

A nonclique R has e_H(R)<=binom(s,2)-1, making this lower bound at least k-1+2b>=k. Hence R must be an s-clique.

Conversely, given an s-clique R in H, let D delete C-R and one vertex in every heavy module, and no other vertices. Its size is exactly k-1. The component containing R is R plus every light module with at least one endpoint in R. Take this component as S. Its clique cut contributes s(c-s), every split light pair contributes exactly b, and no other edges cross. Since R is an s-clique, its capacity is exactly

    s(c-s)+b*s(m-s)=k-1.

It is a cheap minority shore. All other surviving components are light modules or proper heavy modules, already proved forbidden. Thus D hits the entire canonical family and sn(G)<k.

Consequently sn(G)<k iff H contains an s-clique. This is a statement about ordinary scrambles, not only disjoint scrambles.

### 3.3. Threshold k+1: exact one-unit gap

Choose any s-1 candidates R. Delete C-R and one vertex in each heavy module, total size k. The component containing R is again R plus all light modules incident with R; its cut capacity is at most (s-1)(c-s+1)+b(s-1)(m-1)<k+1, a cheap minority shore. Other components are forbidden as before. Thus sn(G)<k+1.

Combining the three thresholds proves the exact value:

    sn(G)=k-1 if H has an s-clique, and sn(G)=k otherwise.

The number of vertices is c+b(N+O(m^2))=O(m^5), and the number of edges is polynomial (O(m^8) suffices). The construction takes polynomial time and b=s+1. Thus it is a parameterized many-one reduction from Clique to the **complement** of ordinary threshold decision, giving co-W[1]-hardness; the optimization problem is at least as hard. Under ETH the standard Clique lower bound f(s)m^o(s) (Chen, Huang, Kanj and Xia, JCSS 72(8), 1346–1367, 2006; see also Cygan et al., Parameterized Algorithms, Theorem 14.21) transfers via polynomial blowup and b=s+1. This forbids an exponent sublinear in b. It does NOT forbid FPT in the scramble threshold k, which grows with m here.

On the promised class b<=ceil(c/2) with supplied C, threshold NO has a polynomial certificate: D of size <k and, for every component of G-D, a cheap minority shore containing it. Verify all capacities, core traces, containment and connectivity directly. The cases k<=c-1, k>n, and c=1 under the promise (a star or single vertex) are elementary. Thus the complement is in NP, and the reduction gives coNP-completeness on this promised class (even the narrower module class). Validity of a supplied decomposition is checkable in polynomial time.

## 4. FPT forbidden-set preprocessing and faster XP upper bound

For any supplied clique C and b>=1, sn(G)<=cb: at threshold l>cb each exterior component has boundary <l and size <l, so cannot contain an egg, and C is then a hitter of size c<l. For b=0, G is a clique and the value is max(1,c-1).

If c<(b+1)^2, both c and the potentially relevant l<=cb are bounded in b. The earlier theorem's small-core duplicate-component compression (or its 3^c 2^b algorithm when the majority hypothesis holds) solves this branch in FPT(b) time. Suppose henceforth c>=(b+1)^2, and c<=l<=cb. Define

    q_l=max{q<=floor(c/2): q(c-q)<l}.

Then q_l<=b, since (b+1)(c-b-1)>=cb>=l and q(c-q) increases on the minority range. For every cheap cut its smaller core trace has size at most q_l. The previous exact DP enumerates only these traces Q and R subset Q. There are at most sum_{q=0}^b binom(c,q)2^q such pairs. Hence the total exact running time is f(b)n^(b+O(1)), including the small-core branch. The n^o(b) ETH lower bound now matches the linear-in-b exponent scale.

More importantly, whether any exterior set X (nonempty, contained in one W) is forbidden can be determined in FPT(b) time without enumerating all traces Q. Fix arbitrary U subset C of size 2q_l+1, possible since c>=(b+1)^2. For each A subset U of size q_l+1, compute a minimum edge cut with X on one side and A on the other (contract each set separately, or attach source and sink arcs of capacity l). If X is in a cheap minority shore, the latter omits at least q_l+1 vertices of U, yielding a feasible A. Conversely, if the cut is cheaper than l, its shore containing A cannot be minority because |A|>q_l; the opposite shore containing X is minority. Thus this mincut test is exact. Enumerating all at most n*2^b exterior subsets and at most binom(2b+1,b+1) anchor sets takes f(b)poly(n) time. Preprocess the forbidden table once; the exact trace DP can then stream one Q at a time, keeping only FPT(b)poly(n) memory.

For each W, let t_W(l) be the minimum number of vertices deleted locally such that every component of the remaining W is forbidden, and put H0(l)=c+sum_W t_W(l). These quantities can be computed by enumerating the at most 2^b local deletions. The all-core-deleted branch has hitting cost exactly H0(l).

Every global hitter D of the canonical family must leave each surviving local component forbidden: it is contained in a component of G-D, and forbiddenhood is downward closed. Thus |D|>=H0(l)-|C-D|. If C-D is nonempty, its global component must lie in some cheap minority shore, so |C-D|<=q_l. Consequently

    H0(l)-q_l <= hitting number of canonical family <= H0(l).

In the exact algorithm for a fixed Q,R, the extra local-deletion budget above the baseline sum t_W is at most q_l-1 whenever H0(l)>=l. This also supplies a tighter DP resource bound (O(b) deletion-count states instead of O(n)); cut costs are kept as ordinary integer minima.

The complement language is in W[P]: first perform all deterministic FPT preprocessing, accepting threshold NO immediately when H0(l)<l and rejecting when H0(l)-q_l>=l. In the remaining case guess at most b core vertices forming Q and a subset R, using O(b log n) nondeterministic bits. Verify that the fixed trace permits a cheap shore and that the local-deletion DP finds a hitter, in f(b)poly(n) time. This is the standard bounded-nondeterminism characterization of W[P]. The small-core branch and thresholds outside [c,cb] are deterministic. No W[1] upper bound is asserted.

## 5. Certified additive-b approximation in FPT(b) time

H0(l) is nonincreasing in l: every local forbidden set at a lower threshold is still forbidden at a higher one, so the minimum local deletion counts cannot increase. Let U be the largest integer l in [c, min(cb,n)] with H0(l)>=l, or c-1 if none. Compute U by binary search using the anchor-mincut preprocessing. Every genuine order-l scramble requires H0(l)>=l, so sn(G)<=U. If U-b>=c, then H0(U-b)>=H0(U)>=U and q_(U-b)<=b, implying hitting number >=U-b at that threshold. Otherwise the clique alone gives sn(G)>=c-1. Therefore

    max(c-1,U-b) <= sn(G) <= U.

For small c<(b+1)^2 use the exact FPT branch instead. This proves an FPT certified additive-b approximation, even with k unbounded. The class recognition lemma of the preceding manuscript recovers a suitable clique in FPT(b) time. For a multiplicative 1+epsilon guarantee, use the exact algorithm whenever c-1<=b(1+1/epsilon) (bounded in b,1/epsilon), and otherwise output the interval and its lower endpoint L. Since U-L<=b and L>=c-1>b/epsilon, U/L<=1+epsilon. This is an FPT approximation scheme for the structural parameter, not the threshold parameter.

## 6. Reproducible checks and priority boundary

Run the following from the problem directory:

    python sims/clique_majority_hardness_agent51.py --random 100
    python sims/clique_majority_anchors_agent51.py

Hardness diagnostic: 300 generic explicit clique-module graphs, 2,419 threshold comparisons against the independent exhaustive scramble oracle; 310 Clique reduction graphs (all source graphs through order 4 and randomized order 5–8), 930 comparisons at k-1,k,k+1; 134 Clique YES, 176 NO, maximum expanded order 29,552. The reduction tests use symmetry-compressed modules and an exact local-table/deletion solver, not the closed form, and take smaller c satisfying the displayed inequalities. All passed.

Anchor diagnostic: 86 anchor cases with 1,317 mincut calls and 1,224 forbidden subsets, compared with explicit minority-trace enumeration, q_max up to 3; 100 envelope graphs and 662 threshold comparisons validating the certified interval. All passed. These finite checks complement, not replace, the proofs.

Prior hardness: Echavarria et al., [On the scramble number of graphs](https://arxiv.org/abs/2103.15253), Lemma 3.4 and proof of Theorems 1.1–1.3, uses a cone over a general graph to realize 2m-alpha(H). See also [KAM open problems 2025, Problem 16](https://kam.mff.cuni.cz/~kamak/static/problems/2025.pdf) for the known coNP-hardness of ordinary threshold decision and the fixed-k question. That cone construction does not bound the exterior component order by the source clique/independent-set target. The present construction instead places the source adjacency only in modules of order s+1, so provides a conditional lower bound for b and chordal graphs in a much narrower structural class. Targeted searches for scramble number on unipolar/chordal graphs and parameterized clique-component integrity found no identical result; external priority is not established by this search. The preceding theorem and this one together identify the XP-versus-FPT boundary for b, but leave Connor et al.'s [Question 6.4](https://arxiv.org/abs/2311.17342) about ordinary k-only FPT unresolved. No increment of the original-open-problem verified solution count.
