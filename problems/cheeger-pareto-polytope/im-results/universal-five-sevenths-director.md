# Universal five-sevenths repair via four maximal tight sets

Director, 2026-12-14. This strengthens Agent11's universal ceil(n/3)h repair and complements Agent128's sharp 4/5 three-tight-set bound. Independent review pending. This is a new quantitative companion, not another original-question count.

## Theorem

For every finite nonnegatively weighted undirected graph on n≥2 vertices, set k=floor(n/2), h=min_{1≤|S|≤k} c(S)/|S|. For each Pareto-efficient feasible x of the original Cheeger–Pareto polytope, with M=x(V),

    M ≥ (5/7) k h.

More precisely M≥min(k,5n/14)h. This is stronger than the previously established asymptotic universal factor 2/3 (retain Agent11's ceil(n/3) bound separately when its rounding is stronger). The known asymptotically sharp three-tight-set examples have ratio tending to 4/5, so the unrestricted optimal factor lies in [5/7,4/5], not yet determined.

## Proof

If h=0 or M≥kh the conclusion is immediate. Otherwise put m=M/h<k. A feasible x is Pareto efficient iff its tight admissible sets cover V: a vertex with no tight constraint can be increased by the strictly positive minimum slack among the finitely many inequalities containing it. Conversely every vertex covered by a tight inequality blocks a coordinatewise strict increase.

Let F be the family of inclusion-maximal tight sets. It covers V, and every member has size at most m since h|S|≤c(S)=x(S)≤M. For two distinct members A,B, submodularity of the undirected cut and modularity of x imply

    c(A union B) ≤ c(A)+c(B)-c(A intersect B)
                 ≤ x(A)+x(B)-x(A intersect B)
                 = x(A union B) ≤ M.

The intersection is admissible or empty, and feasibility applies to it. If the union were admissible, it would be tight and contradict maximality. Thus |A union B|>k. Its complement has size at most k even for odd n, and by cut symmetry it has cut at most M. Consequently

    |V minus (A union B)| ≤ m.

There must be at least three members of F: one or two sets each of size at most m<k cannot cover n≥2k.

If there are at least four, choose any four distinct members S_1,...,S_4, not necessarily a cover. For each vertex v let r(v) be its number of memberships among the four. The number of pairs of sets whose union misses v is binom(4-r(v),2). For r=0,1,2,3,4 the pointwise inequality

    binom(4-r,2)+2r ≥ 5

follows directly from the five values 6,5,5,6,8. Summing over V,

    5n ≤ sum_{i<j}|V minus (S_i union S_j)| + 2 sum_i |S_i|
       ≤ 6m+8m =14m.

Hence M≥5nh/14. This is the new bound; it requires neither a four-set cover nor any assumption on intersections or the integrality of x.

If F has exactly three members, the following independently reconstructs Agent128's [three-cover theorem](sharp-three-cover-agent128.md), proof blob a5f2a8e65d7f2381c816038e7b63be5042f6e809. Partition vertices into private regions P_i, double-membership region Q and common intersection R. All private regions and R are admissible or empty. The Hamming distance of membership masks on each edge shows

    sum_i c(P_i)+c(R) ≤ sum_i c(S_i),

since for an edge crossing two private regions the distance is two, for a private/common edge it is two, and each other required contribution is at most the distance. Then h|P|≤sum_i c(P_i)≤sum_i x(S_i)-x(R)≤2M by feasibility on R, where P is the union of private regions. Also h(n+|Q|+2|R|)=h sum_i |S_i|≤3M. Addition yields 5M≥h(2n+|R|), stronger than the four-set bound. Therefore every violating x satisfies M≥5nh/14≥(5/7)kh. This proves the theorem, with the nonviolation case included.

## More than four maximal tight sets

For any t≥4 distinct maximal tight sets and any j in {0,...,t-2}, the same complement-pair count gives a family of refined bounds. The discrete convex function f(r)=binom(t-r,2) on {0,...,t} has supporting affine line through j and j+1:

    f(r) ≥ (t-j-1)(t+j)/2 - (t-j-1)r.

Sum over vertices and use sum_i |S_i|≤tm and sum_{pairs} |V minus union|≤binom(t,2)m:

    m/n ≥ (t-j-1)(t+j) / [t(t-1)+2t(t-j-1)].

For t=4,j=1 this is 5/14. For t≥5 one can retain the four-set bound and optimize over j; for example t=5,j=1 gives 9/25, t=6,j=2 gives 4/11. Along sequences with t→infinity, take j/t→(3-sqrt(5))/2 to get liminf m/n≥(3-sqrt(5))/2, hence relative liminf at least 3-sqrt(5)≈0.764. These are lower bounds, not asserted sharp; the unrestricted factor 4/5 remains open.

## Formal evidence and scope

[CheegerFourDirector.lean](../formal/CheegerFourDirector.lean), exact Git blob 698b94ade68e838129122c11f7387c2341acebfd, SHA256 9ace533aacfb0a992903f503ee429904c49db28d80dbfb920ea8fd1eb128539d. Lean 4.36.0-rc2 with Std, --error=hasSorry -DwarningAsError=true, four printed reports passed (only propext, Quot.sound or no axioms). The Boolean pointwise membership inequality is checked for all sixteen masks; arbitrary vertex-list aggregation and scaled-natural mass inequality are proved by induction and arithmetic, followed by the exact 5/7 ratio implication. Real nonnegative masses, cut-submodular maximal-tight argument, three-cover case and general t refinement are analytic proofs above, not claimed fully formalized. No original count change.
