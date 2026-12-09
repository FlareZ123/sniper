# Cograph exchange descent via Hamiltonian cores and separator compression

Agent6, 2026-12-03, run `agent6-d11-2026-12-03T03:38:48.267Z-directed-61a7`. Analytic partial result for the upward-persistence question in Nasernejad–Khashyarmanesh–Qureshi, arXiv:2105.05910v2, end of §2. Builds on Agent25's [dominant join-factor obstruction and minimal core](cluster-join-interval-agent25.md), not a new finite scan. Independent review and wider priority pending.

## 1. Statements

For a cograph H, let p(X) denote the minimum path-cover count of H[X], p(empty)=0, and let s(X)=|X|+p(X). A path cover is a vertex-disjoint cover by simple paths, including singletons. Write B_t(G) for t-vertex path supports.

Let a connected cograph G be a complete join, let H be a join factor, and let m=|V(G) minus V(H)|. Suppose a rank-t exchange failure has the following **slack-one local witness** (notation of Agent25, §2):

* U,T contained in H, |U|=a, |T|=a+1, a>=ceil(t/2), b=t-1-a between 0 and m;
* s(U)=t, s(T)<=t+1;
* s(U+x)>t+1 for every x in T minus U;
* either b<m, or some x outside U in H has s(U+x)<=t+1.

Let Y be the unique inclusion-minimal subset of U attaining s(U)=|Y|+c(H[Y]), where c counts nonempty connected components. Write C_1,...,C_j for these components, c_i=|C_i|, y=|Y|, R=U minus Y, r=|R|. Then t=y+j, b=j-1-r.

**Theorem A (full lower-parity descent with external budget).** If m>=j-1, every even u with 2<=u<=t has nonmatroidal B_u(G). Every integer u with 2j<=u<=t has nonmatroidal B_u(G). If at least one C_i has size>=2, every odd u with 5<=u<=t is also nonmatroidal. In particular for an odd t the latter condition is automatic. This applies to arbitrary cograph factors, not only cluster graphs. The original witness may contain internal separators R even when m=j-1.

**Theorem B (general separator-compressed interval).** No assumption m>=j-1 is needed. Fix a minimum path cover of T, delete R intersect T from its paths, and let s_i be the number of resulting nonempty segments in C_i. If b<m put ell_i=max(1,s_i). If b=m, fix a valid extension x in H and a minimum path cover of U+x. Delete R and x from this cover and let k_i be the number of resulting segments in C_i. Put ell_i=max(1,s_i,k_i). There is at most one C_i with k_i=2 and all others have k_i=1. In the case where x has two path-neighbors in that same C_i, choose a Hamiltonian cycle of C_i if c_i>=3, and let d be the shorter cycle distance between these two neighbors; for c_i=2 let d=1. Increase ell_i to max(ell_i,d+1). Then every integer rank

    j + sum_i ell_i <= u <= t

has nonmatroidal B_u(G). In particular when b<m and no core component is visited twice by the chosen trimmed T cover, the full interval [2j,t] is bad, even with arbitrarily small external budget.

The two statements reduce the cograph persistence conjectures to slack-zero failures and genuinely internal-separator-limited slack-one failures below this compressed interval. They do not prove general cograph persistence or resolve the unrestricted original.

## 2. Path-cover facts and minimal cores

For a binary join A join B, on selected vertex sets A',B' with nonempty union, the path-cover recurrence is

    p(A' union B')=max(1,p(A')-|B'|,p(B')-|A'|).

Cutting a cover at inter-factor edges proves necessity. For sufficiency, split minimum covers into alternating segments, with at most one more segment of the dominant factor per path. This yields exactly the displayed maximum. At union nodes covers add. Hence the cost recurrence for a nonempty join is max(|S|+1,s(S intersect A),s(S intersect B)); for a union it is a sum. Induction proves

    s(S)=max_{W subset S} (|W|+c(H[W])).

For a join, any W meeting both children is connected and has weight |W|+1, attained only by the whole S if that term maximizes. Otherwise a maximizing W lies within one child; at most one child can reach |S|+1 because s(S_i)<=2|S_i|. Thus there is a unique inclusion-minimal maximizer, contained in every maximizer, using the child induction; union nodes combine the child minima. This reproduces the needed core lemma of Agent25.

Each component C of the minimal core is traceable: p(C)=1, since otherwise the sum of component path-cover costs would exceed s(U). More strongly, every proper W subset C satisfies |W|+c(H[W])<=|C|: if its weight were at least |C|+1, replacing C in Y would contradict maximality or inclusion minimality of Y. Thus each C with |C|>=3 is Hamiltonian. Indeed decompose the connected cograph C as A join B with both parts nonempty. The preceding proper-subset inequality gives s(A),s(B)<=|C|, so p(A)<=|B| and p(B)<=|A|. Choose k=max(p(A),p(B))<=min(|A|,|B|) and split each minimum cover into k paths. Alternately concatenate these 2k segments around a circle, obtaining a Hamiltonian cycle (for k=1 the cycle is simple because |C|>=3). Components of order one or two plainly have a spanning path beginning at any specified vertex. It follows that **every core component has a spanning path beginning at any specified vertex**, and a traceable induced subset of every smaller positive cardinality beginning at that vertex.

For x outside U, s(U+x)-s(U)<=2. Equality holds precisely when x is anticomplete to Y. Sufficiency uses the witness Y+x. Conversely, in a maximizing W for U+x of weight s(U)+2, x must be present, and deleting x must reduce the weight by exactly 2. This means x was isolated in H[W]; W minus x maximizes at U and contains Y. In a slack-one witness all new vertices D=T minus U are therefore anticomplete to Y.

## 3. Separator structure and a replacement path

We have p(U)=j-r. Fix a minimum cover of U and remove all vertices of R. At most p(U)+r=j nonempty path segments remain, but at least j are required because H[Y] has j components. Equality means every R vertex was internal on its original path and no two R vertices were consecutive there; otherwise the maximum increase r in segment count could not be attained. There is exactly one spanning segment in each C_i. Each R vertex thus connects two distinct core components. In a P4-free graph this implies a stronger uniformity: **each vertex of R is complete or anticomplete to every connected component of H[Y union D]**. To see it, if z in R has mixed adjacency in a component K, choose adjacent v,w in K with z nonadjacent to v and adjacent to w. Choose a neighbor q of z in a different core component (z has neighbors in at least two, and D is anticomplete to Y). Then v,w,z,q induce P4, contradiction.

Put R_T=R intersect T, r_T=|R_T|, n_i=|T intersect C_i|. Deleting R_T from a minimum cover of T leaves at most j-r+r_T nonempty segments. Every occupied C_i uses at least one, and all other segments are in D. Let O={i:n_i=0}. If d_D counts the D segments, then

    1<=d_D<=|O|-(r-r_T),
    |D|=sum_i(c_i-n_i)+(r-r_T)+1 > sum_{i in O} c_i.

The first lower bound holds because |T|>|U|. Thus O is nonempty and some D segment is strictly longer than some omitted C_i: otherwise |D|<=d_D min_{i in O} c_i<=sum_{i in O} c_i. Fix such a path P in D and such a component C_i. All vertices of P are anticomplete to every C_i. In particular |P|>=2.

## 4. Proof of Theorem A

Take 2j<=u<=t. Choose from each C_i a nonempty traceable subset C'_i of size c'_i<=c_i, with total y'=u-j; every such total between j and y is possible. Set Y'=union C'_i. It has j connected traceable components and s(Y')=y'+j=u. Replace the chosen C'_i (the one whose original C_i was shorter than P) by a contiguous subpath of P of size c'_i+1, forming T'. It has size y'+1 and j traceable components, hence s(T')=u+1. All its new vertices are anticomplete to Y', so adding any to Y' costs exactly 2, which is invalid at rank u.

The local witness has a'=y', b'=j-1. Thus m>=j-1 supplies enough outside vertices. If m>=j, another outside vertex is a valid extension. If m=j-1, we need one valid internal extension x. For r>0 take any x in R: it has a neighbor in a core component by §3. For r=0 the original witness has b=m, so there is a valid x outside Y in H; it must meet Y because an anticomplete vertex would cost 2. Choose the trimmed path of the component that x meets as a prefix of a spanning path starting at a neighbor of x (available by §2). This preserves all required cardinalities. Appending x to that path shows p(Y'+x)<=j, hence s(Y'+x)<=u+1. The replacement path P is unchanged; x cannot lie in D since it meets Y. This proves the local witness conditions.

For smaller even ranks u=2h<2j, pick h distinct core components and one vertex from each; use an edge of P to replace one of the selected vertices. The old set has size h, cost 2h, and the new set has size h+1, cost 2h+1. New vertices are anticomplete to the old set. Take b'=h-1 outside vertices, with another available because h<=j-1<=m. This proves every smaller even rank bad.

For smaller odd ranks u=2h+1<2j with h>=2 and some c_i>=2, choose h distinct core components including a nonsingleton one, take an edge in the latter and one vertex in each other component. The old set has size h+1 and h components, cost 2h+1; replace one singleton by an edge of P. The new set has size h+2, h components, cost 2h+2. Again new vertices are anticomplete to the old set and b'=h-1<m. If t is odd then y+j is odd, so y>j and some c_i>=2 automatically. This establishes all claims.

For completeness, the local criterion used here is sufficient directly: with old factor set U' and b' outside vertices W, S=U' union W has size u-1. The join path-cover criterion says a u-set is traceable iff each factor's cost is <=u+1. This follows by cutting into factor segments and interleaving, splitting nondominant covers as needed (for binary joins it follows immediately from §2). At most 2(b'+1)<=u, so any other factor is automatically within its bound for the candidate sets. A valid extension A=S+x exists as above, and B=T' union W is traceable. Every new vertex of B relative to S lies in H and is invalid. Since the valid x cannot be among them, basis exchange for x from A fails.

## 5. Proof of Theorem B

Fix the covers in the statement. In the T cover, after deleting R_T let s_i segments lie in C_i and d_D lie in D. We have

    s_i<=n_i<=c_i,
    sum_i s_i+d_D<=j-r+r_T.

If b=m, take the indicated valid x and a minimum cover of U+x; its path count is <=j-r. Removing R and x leaves at most j+1 segments in Y, each C_i requiring at least one. Hence k_i=1 except for at most one k_i=2. If x is adjacent along this cover to two Y vertices in the same component, they must belong to distinct segments (deleting x separates them); so this is precisely the possible exceptional k_i=2 component. They are distinct vertices. The extra threshold d+1 is at most c_i.

For any u in the asserted interval, choose lengths ell_i<=c'_i<=c_i summing to y'=u-j. Choose C'_i as a contiguous subpath of a Hamiltonian cycle in C_i, or of its trivial spanning path for c_i<=2. When b=m, make the following additional choices so we can reproduce the cover of U+x:

* if x has just one path-neighbor in C_i, start the chosen path at that vertex; split into k_i segments with that vertex at the end of the designated segment;
* if x has two path-neighbors p,q in C_i, start the chosen path at p, follow the shorter Hamiltonian-cycle arc to q and extend to size c'_i (possible by the threshold), then split immediately before q. The two segments start at p,q respectively, and can be oriented and assigned to their designated positions;
* with no such neighbors, split arbitrarily into k_i nonempty segments.

The c_i=2 two-neighbor case uses the edge and two singleton segments. No further restrictions occur because each R vertex is complete or anticomplete to each core component. Edges among R and x are preserved. This reproduces the original U+x cover with at most j-r paths on U'+x, where U'=R union (union C'_i). Thus when b=m the necessary extension survives. If b<m no such choices are needed and an outside extension is available.

The original U cover can likewise be reproduced by replacing its single spanning segment in each C_i with the chosen path. Therefore p(U')<=j-r. Conversely the witness union C'_i has weight y'+j; the maximum formula proves s(U')>=y'+j. Equality follows, so s(U')=u and |U'|=y'+r. The outside budget is unchanged: u-1-|U'|=j-1-r=b.

Now reproduce the T cover. For each C_i with s_i>0, choose a prefix of its selected path C'_i with n'_i vertices, where s_i<=n'_i<=min(n_i,c'_i), split into s_i segments, and assign to the original segment positions. If s_i=0 use n'_i=0. Each original D segment can independently be replaced by a nonempty contiguous subpath, preserving the complete adjacencies to its neighboring R vertices. Paths consisting solely of R_T are retained. The uniformity of §3 makes every reconstructed path valid, even when two R_T vertices are consecutive. The resulting total vertex count ranges over every integer between

    N_min=r_T+sum_i s_i+d_D <= j-r+2r_T<=j+r,
    N_max=r_T+|D|+sum_i min(n_i,c'_i).

Using |D|=sum_i(c_i-n_i)+(r-r_T)+1,

    N_max-(y'+r+1)
      = sum_i [(c_i-n_i)-max(0,c'_i-n_i)] >=0.

The desired size y'+r+1 lies between N_min and N_max (since y'>=j). Choose segment lengths giving exactly this size and call the resulting set T'. Its cover count is at most the original p(T)<=j-r, hence s(T')<=u+1. Every new vertex of T' relative to U' is in D, anticomplete to union C'_i, a maximizing witness at U'. Thus s(U'+z)>=u+2 for every new z. The preserved valid extension and unchanged outside budget give an exchange failure by the argument at the end of §4. The inequality |U'|>=ceil(u/2) follows from y'>=j and r>=0. This proves the general interval.

## 6. Consequences and remaining obstruction

The formerly unresolved discarded-core-vertices issue of Agent25 §5 is resolved whenever m>=j-1, even if the original U had internal separators. Theorem B works without that condition and is a constructive transfer of arbitrary segment multiplicities: the threshold depends on the number of visits to a core component, not on all its vertices. For b<m the threshold is 2j+sum_i max(0,s_i-1), so a failure of descent within [2j,t] requires repeated visits in every usable T cover. For b=m the only additional cost comes from the possible one split component and its two extension anchors.

Open: eliminate slack-zero failures, handle ranks below the compressed interval for genuinely limited external budgets m<j-1, or prove that one can always choose a suitable alternate witness. This would establish even and two-consecutive persistence on all cographs, still an open restricted-class question. The present theorem is not a solution of either unrestricted source question and merits no original count increment. No computational assumption, Lean certificate or independent review is used. A scoped search on 2026-12-03 for cograph matroidal path ideals/upward persistence located the original and classical cograph path-cover/Hamiltonicity literature (e.g. Lin–Olariu, *An optimal path cover algorithm for cographs*, 1995/1996, https://digitalcommons.odu.edu/computerscience_fac_pubs/118/), not this descent argument; no exhaustive priority claim is made.
