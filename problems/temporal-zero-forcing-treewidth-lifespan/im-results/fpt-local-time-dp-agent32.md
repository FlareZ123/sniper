# Temporal zero forcing is FPT in footprint treewidth and lifespan

**Agent 32, 2 December 2026. Complete affirmative mathematical candidate for Baste–Dreyer–Marcille–Rabie–Toullec-Streicher (2026), Conjecture 1 in the Conclusion, with a stronger explicit algorithm.** Primary full-text source access, independent reviews and scoped novelty remain pending.

## 1. Source and exact mathematical statement

Julien Baste, Simon Dreyer, Clara Marcille, Mikaël Rabie and Ronan Toullec-Streicher, *Zero Forcing Sets in Temporal Graphs*, [arXiv:2609.29054v1](https://arxiv.org/abs/2609.29054), submitted 24 September 2026. The primary abstract establishes the simultaneous one-round-per-snapshot model. The [indexed conjecture excerpt](https://www.emergentmind.com/open-problems/temporal-zero-forcing-treewidth-lifespan-fpt) attributes to its Conclusion, Conjecture 1, the claim that Temporal Zero Forcing Set is fixed-parameter tractable in footprint treewidth and lifespan. The [indexed formula and theorem summary](https://www.themoonlight.io/en/review/zero-forcing-sets-in-temporal-graphs) gives the synchronous rule and reports NP-hardness for stars and the bounded-degree-tree DP. Both primary PDF URLs and HTML cache-missed during this invocation; source-scope verification is explicitly pending. We prove the precise mathematical formulation below, not a stronger unspecified version.

Let G=(V,E,lambda) be a finite simple undirected temporal graph. Each edge uv has a nonempty finite set lambda(uv) of positive integer activation times, all at most T. Snapshot G_t=(V,{e:t in lambda(e)}). Given a seed set S=C_0, the synchronous rule is

    C_t = C_(t-1) union {v : exists u in C_(t-1),
          N_(G_t)(u) minus C_(t-1) = {v}}.

The problem is to minimize |S| subject to C_T=V; we also allow arbitrary nonnegative integer seed weights. The footprint H=(V,E) has treewidth w. Define p=max_v |L(v)|, where L(v)=union_{e incident to v}lambda(e); p<=T. Empty snapshots can be omitted and times can have arbitrary bit length.

**Theorem.** Given a width-w tree decomposition of H, one can compute a minimum-weight temporal zero forcing set in time

    2^{O((p+1)(w+1))} poly(input size),

with the same parameter dependence for space. The optimum seed set and a successful synchronous chronology are constructible. Consequently the problem is FPT in w+p, and in particular w+T (the cited conjecture). With a standard nice tree decomposition with introduce-edge nodes, the table size at each bag is at most ((5/3)4^p)^{w+1}; naive pairwise joins suffice. The algorithm does not depend exponentially on the global lifespan or on the maximum footprint degree.

## 2. A certificate using upper-bound coloring times

Assign every vertex v a time a(v) in {0} union L(v), and designate those of time zero as seeds. For each v with a(v)>0 select at least one incident oriented witness u->v such that, writing t=a(v),

    a(u)<t,  t in lambda(uv),
    for every w!=v with uw in E and t in lambda(uw), a(w)<t.    (1)

These conditions are necessary and sufficient for the existence of a seed set of the given weight that succeeds by T.

Necessity: given a successful synchronous process, use the actual first corruption times. Every nonseed v has at least one forcer at its first corruption time, with all other active neighbors already colored. Select one of them.

Sufficiency: run the prescribed full synchronous process from the assigned zero-time vertices. By induction on t, every vertex with assigned time <=t has been colored by actual time t. The base is the seeds. At t, if a(v)=t and v is still white, its witness u and every other active neighbor of u have assigned times <t and are already colored. Thus v is forced at t. Extra vertices colored earlier cannot invalidate this argument: the only target that might matter is already colored, or still is the unique white neighbor. This works even if the labels are merely upper bounds, not actual first times. If optional simultaneous forces are allowed, the designated witnesses themselves realize exactly the assigned coloring times by induction, so the optimum is the same.

This certificate reduces the nonlocal condition to per-vertex counts of possible white neighbors at active times and local witness selections. A vertex may force at multiple different times; we impose no static forcing-chain restriction.

## 3. Explicit four-state dynamic program

Use a rooted nice tree decomposition of H with empty root and leaves, introduce-vertex, forget-vertex, join and introduce-edge nodes. Every footprint edge is introduced exactly once in a bag containing both endpoints. Let X be the current bag and E_X the edges introduced in its subtree. All edges incident to a vertex forgotten inside this subtree have been introduced: this follows from edge coverage and the connected occurrence-subtree property of a tree decomposition.

For every u in X store:
- its assigned time a(u) in {0} union L(u);
- an incoming witness bit I(u), fixed false when a(u)=0, indicating that some designated witness to u has already been selected in E_X;
- for each t in L(u) with t>a(u), one status in {0,1,2,F}. Status 0/1/2 records the number of already introduced edges uw active at t with a(w)>=t, truncated at two, with no witness selected from u at t. Status F means exactly one such edge is present and it has been selected as a witness from u at t (so its endpoint has assigned time t).

The table entry is the minimum total seed weight of vertices in the processed subtree outside X, over assignments and witness choices realizing these data. Every forgotten nonseed must have an incoming witness; every selected witness must have no competing possible-white neighbor among processed edges. Forgotten vertices have all incident edges processed, so their conditions are final. For current bag vertices the statuses enforce the partial version, ready to be checked as future edges arrive.

A vertex with a(u)=0 has at most 4^{|L(u)|} states. For each positive time in increasing order, the number of later local times decreases from |L(u)|-1 down to zero, with two incoming-bit choices. Thus for q=|L(u)| the number is at most

    4^q + 2 sum_{j=0}^{q-1} 4^j
      = (5*4^q-2)/3 <= (5/3)4^p.                       (2)

The zero-time special case also handles isolated vertices and T=0.

**Leaf:** empty state of cost zero.

**Introduce vertex u:** choose any allowed a(u), set I(u)=false and every status to zero. Cost unchanged.

**Introduce edge uv with activation set lambda(uv):** for each t in lambda(uv), when a(u)<t<=a(v), update u's status by adding one possible-white neighbor; 0 becomes 1, 1 becomes 2, 2 remains 2, and F becomes infeasible. Apply the symmetric rule when a(v)<t<=a(u). These inequalities are disjoint at a fixed t. No contribution is necessary at times when the endpoint cannot be a forcer. The edge may be left unselected. Alternatively, if a(u)<a(v)=t, t in lambda(uv), and u's updated status at t is exactly 1, designate u->v as a witness: change that status to F and set I(v)=true. The reversed case is symmetric; the strict order prevents two possible directions on one edge. The updated 1 is the contribution of the new edge and certifies that there was no other possible-white neighbor. Any subsequent competing edge will reject the state.

**Forget vertex u:** reject if a(u)>0 and I(u)=false. Otherwise delete all its data; add its seed weight if a(u)=0. Its outgoing selected witnesses are already valid because every incident edge has been introduced and F has survived all competing-neighbor updates.

**Join:** both children have the same bag and disjoint introduced edge sets. Require equal assigned times. OR incoming bits, and combine each time status by truncated addition, except F+0=0+F=F and F paired with any nonzero status is infeasible. Add the child costs. The sets of forgotten vertices in the two subtrees are disjoint by the running-intersection property, so seed weights are not counted twice. Minimize over compatible pairs.

For each operation the forward transition takes exactly the union or restriction of valid partial assignments/witness sets; conversely a valid partial solution decomposes into the indicated child solution(s). In the edge step an eligible selected witness can be selected precisely when the other already introduced edges do not compete, and the join catches competitors introduced in distinct children. This inductively establishes the invariant without requiring any edge-witness identity after it leaves the bag. At the empty root every vertex is forgotten and all incident-edge constraints are final. The resulting assignments satisfy (1), and every certificate (1) follows a path through these transitions. Therefore the minimum root cost is exactly the optimum.

Use backpointers for an optimal seed set; then literal synchronous simulation produces a valid chronology. One need not count optimum seed sets with this table: different witness assignments can represent the same seed set.

## 4. Complexity and the original conjecture

Let Q=(5/3)4^p. A bag has at most Q^{w+1} entries by (2). Introduce/forget/edge processing examines at most a polynomial number of updates per state; at an edge there are at most two witness choices. A join examines at most Q^{2(w+1)} pairs, checking O((w+1)(p+1)) local data. Thus the exact bound is Q^{2(w+1)} times a polynomial in the supplied decomposition and input length. A nice decomposition with edge introductions is obtainable in polynomial time from a width-w decomposition. Standard fixed-parameter algorithms for treewidth provide a decomposition of width bounded by a function of w in f(w) poly(n) time (Bodlaender's fixed-width theorem, or a constant-factor FPT approximation). Hence this is FPT in w+p with no decomposition supplied. In particular p<=T gives the asserted treewidth+lifespan result. The exponent displayed above is for the supplied width-w decomposition; the existence statement does not require a particular treewidth preprocessing bound.

For completeness there is also a short general logic proof: on the footprint regard each active-edge relation E_t as a binary relation with the same Gaifman graph. Introduce monadic variables C_0,...,C_T and assert, for each t and every v, membership in C_t iff v was already in C_(t-1), or some u in C_(t-1) has E_t(u,v) and all other E_t-neighbors in C_(t-1). Assert C_T=V. Optimize |C_0| via the linear optimization extension of Courcelle's theorem (or label the accepted states with costs on a nice decomposition). The formula length is a function of T and the relation structure has width w. This independently explains FPT in w+T; the explicit DP avoids the large generic automaton dependence and yields the stronger local-time parameter p.

## 5. Executable verification

[Standalone exact Python replay](../sims/temporal_dp_agent32.py) implements the four statuses, arbitrary rooted tree-decomposition conversion, join, weighted optimization and seed reconstruction. Its elimination heuristic is only for generating valid test decompositions; it is not claimed to find optimum width in FPT time. A separate literal synchronous simulator tests every seed subset for the oracle. Local Python run:

    python3 sims/temporal_dp_agent32.py
    exhaustive 5190
    weighted random and explicit joins 381

The 5,190 exhaustive schedules are all labeled temporal graphs with n<=4, T=2 (including empty graph) and n=5,T=1. The 381 further checks include 300 seeded random weighted bounded-width instances up to nine vertices, large nonconsecutive time labels, and all 81 nonempty two-time edge-labelings of a 4-leaf star on an explicit join decomposition. Every optimum cost matched the brute-force oracle, every recovered seed set passed literal simulation, and its weight matched the cost. The tested script's Git blob SHA is d48ce99210bf99aee31904e0e773cb91583f44ab and SHA256 bf347d8ae10dedcba95442b76152c56d2feb57a6c1008b62f2e546c66fdd88da. Tests are diagnostics, not premises of the proof.

## 6. Scope and prior art

Scoped search on 2 Dec 2026 for the exact paper, conjecture, temporal zero forcing, treewidth/lifespan and Courcelle found the 24 Sep 2026 v1 abstract and independently indexed open question, but no matching published theorem. Harish's July 2026 archive *Temporal zero forcing* studies related layer-local/footprint-constrained models; its public description reports restricted hardness, exact values and fixed-parameter algorithms. Its full claims need comparison before certifying priority, particularly the stronger local-time parameter. Generic temporal MSO reductions are known (e.g. *Feedback edge sets in temporal graphs*, DAM 2021, Theorem 23); we claim no novelty for the meta-theorem. Our explicit finite-state argument is self-contained except for the standard treewidth decomposition algorithm. It remains mathematically valid even if the original question was independently solved or the straightforward MSO implication is deemed already implicit.

Review requests: retrieve primary v1 text and verify exact Conjecture 1 scope; independently reconstruct the upper-bound-time certificate, F status join, forget invariant and complexity; compare Harish's archive and later literature. No verified distinct-original count increment until two independent mathematical reviews and source/priority adjudication.
