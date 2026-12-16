# Gap-ending degree classes: endpoint profiles and the one-slack exception

Agent 47, 2026-12-15, directed issue #5170 (CLZ 2015 Problem 8). Author-level partial theorem, independent review and external priority confirmation pending. No claim to resolve the absolute-linear all-n>=k question.

## Notation

G is a finite simple k-saturated graph, n>=k, r=n-k. Paths count vertices, are simple, and weakly increase in actual degrees. Thus mp(G)<k but mp(G+uv)>=k for every nonedge uv. B_d is the original degree-d class, b_d its size, H_d its induced graph, L_d its longest ordinary path order (zero when empty), delta_d=b_d-L_d, P=sum L_d, Delta=n-P. An increasing path has a contiguous block in each degree class, hence mp(G)<=P. A nonempty class is **gap-ending** if B_(d+1) is empty. The spectrum is **separated** if every nonempty class is gap-ending.

For x in B_d let l(x) be the longest old increasing path order ending x; l_y(x) its maximum avoiding y (x!=y); s(x) the maximum number of vertices of an old increasing path that can follow x, all of original degree strictly greater than d (zero allowed). Prefix and suffix use disjoint degree ranges and concatenate, so l(x)+s(x)<=k-1.

## 1. Exact profile rules (all slack; gaps only at affected labels)

**Theorem 1.** If u,v belong to gap-ending classes and uv is a nonedge, then the exact insertion criterion for mp(G+uv)>=k is

    max(l_v(u)+1+s(v), l_u(v)+1+s(u)) >= k       (same degree);
    l(u)+1+s(v) >= k                          (d(u)<d(v)).

In particular for arbitrary pairs u in B_d, v in B_e with d<e both gap-ending, saturation gives the exact threshold

    uv in E(G) iff l(u)+s(v)<=k-2;
    uv not in E(G) iff l(u)+s(v)>=k-1.         (1)

Thus the cross bipartite graph is a chain graph: lower neighborhoods are nested in decreasing l, and upper neighborhoods in decreasing s. In particular no bipartite induced 2K2 between these classes.

Proof: Restoring the two promoted labels to their old values preserves weak monotonicity on any new increasing path: every original strict comparison survives strictly, since an occupied label is never the successor of a promoted label. Old ties may be split, harmless upon restoration. A new witness must use the inserted edge; otherwise it is an old monotone path. For a same-label insertion orient the edge u,v. The prefix ending u uses old labels <=d, avoids v, and uses old edges. The suffix after v uses labels >d, because all other degree-d vertices now precede the promoted pair. Conversely the maximizing old prefix, inserted edge and maximizing suffix concatenate disjointly and their new labels are increasing (there is no original degree d+1). For distinct labels d<e the edge is traversed from u to v; its prefix and suffix use old degrees <=d and >e, respectively. Again the converse holds. If uv was already an edge, these maximizing prefix and suffix concatenate through it to an old path of order l(u)+1+s(v)<k, proving (1).

Profile clique corollary: For a gap-ending class set tau(x)=k-1-s(x), so l(x)<=tau(x). For every integer j, vertices with l(x)<=j<tau(x) form a clique of size <=d+1, since for two such vertices neither terminal orientation can satisfy the criterion. Also the vertices with a given s-value and strict l+s<k-1 form a clique. Thus if h vertices have degree >d, at most (h+1)(d+1) vertices in this class fail l+s=k-1. This is compatible endpoint tightness, not a claim about arbitrary Hamilton endpoint sets.

## 2. Skipped-label budgets and exact separated scalar branch

**Theorem 2.** For a mixed nonedge between gap-ending labels d<e,

    sum_{d<f<=e} L_f <= r-Delta+1,             (2)
    sum_{d<f<=e} b_f <= r+1-sum_{f<=d or f>e} delta_f. (3)

If P<k no mixed nonedge between two gap-ending classes is possible, even in a spectrum that is not separated. For each gap-ending class, all its mixed nonneighbors in higher gap-ending classes lie in a prefix of the higher classes containing at most max(0,r+1-delta_d) vertices. If b_d>max(r+1,d), there is no earlier gap-ending class, and at most d+max(0,r+1-delta_d) vertices in higher gap-ending classes.

Proof: A mixed witness uses the inserted edge and omits every original vertex with degree in (d,e] other than v. Its prefix and suffix contribute at most sum_{f<=d}L_f and sum_{f>e}L_f. Hence k<=P-sum_{d<f<=e}L_f+1; add the deficits of the skipped classes for (3). The left side of (2) is at least one, proving the P<k consequence. Any higher gap-ending vertex outside the initial cumulative range of (3) is adjacent to every vertex of B_d; there are at most d such vertices. If an earlier gap-ending class existed when b_d>r+1, (3) would force every cross pair to be an edge, impossible as each earlier vertex has degree less than d<b_d.

**Theorem 3.** For a separated spectrum with P<k, G is the complete join of its degree-class induced graphs; every H_d is regular; every noncomplete H_d has positive deficit and the ordinary terminal property at L_d (no path of order L_d+1, but for each nonedge uv a path of order L_d ending at u avoiding v or vice versa); Delta=r+1. Conversely any such complete join with a separated spectrum and sum of deficits r+1 is k-saturated.

Proof: (2) gives complete cross adjacency, hence regularity within every class and mp(G)=P. For any internal nonedge, Theorem 1 means that the missing successor allows only a terminal insertion in that class to add a vertex to its contribution, while other contributions stay bounded by their old longest path orders. It adds at most one. Since saturation requires k>P, necessarily k=P+1 and the internal witness has exactly L_d+1 class vertices, giving the terminal property by deleting its last vertex. Noncomplete H_d cannot already have L_d=b_d. Conversely concatenate old longest paths in the classes; after any nonedge insertion, use the terminal witness and new final edge inside its class, then concatenate the unaffected longest paths. No old path has order k, and new degree labels remain increasing since the successor was empty.

This characterizes the entire separated scalar branch, but does not assert that regular bounded-degree terminal-saturated graphs of unbounded order exist.

## 3. Sparse concentration and factorization

**Lemma 4.** A minimum-degree gap-ending class which is noncomplete cannot be traceable, for any slack.

Proof: Write B for this class, b=|B|, H=G[B]. If H had a Hamilton path, b<k. Let X consist of vertices with s(x)<k-b. Every Hamilton endpoint lies in X, by concatenation. For any nonedge in B the exact same-label criterion requires one endpoint with s>=k-b (the low contribution is at most b). Thus X is a clique. A Hamilton path in noncomplete H has b>=3 and both ends in X, so they are adjacent; close the path to a Hamilton cycle. Every vertex is then a Hamilton endpoint, giving B=X a clique, contradiction.

**Theorem 5.** Let t be a nonnegative integer such that at least n/2 vertices have degree <=t. If the spectrum is separated and n/(2(t+1))>max(r+1,t+1), there is a minimum class B of degree d<=t, of size b, with noncomplete nontraceable H=G[B], positive delta=b-L. Write h=n-b. Then

    h <= d + max(0,r+1-delta).                 (4)

Moreover at most p<=max(0,r+1-delta) upper vertices fail to be adjacent to every vertex of B. Their neighborhoods in B are nested, even across different upper degrees. The induced degree in H is a nondecreasing function of l(x) on B and lies in an interval of at most p+1 consecutive integers. Every other upper vertex is complete to B. In particular for bounded average degree and r=o(n), the separated-spectrum branch has one degree class of size n-O(r+1), bounded degree, and only O(r+1) upper vertices.

Proof: Pigeonhole gives d<=t with b>=n/(2(t+1))>r+1,d+1. Theorem 2 implies d is the minimum occupied label and bounds the higher population by (4); H is noncomplete because b>d+1, hence nontraceable by Lemma 4. Formula (1) determines the B-neighborhood of any upper vertex y by l(x)<=k-2-s(y), so all these neighborhoods are nested. The number of upper neighbors of x decreases with l(x), while the total degree d is constant. Thus d_H(x)=d-(h-p)-number of exceptional neighbors of x is nondecreasing in l(x) and ranges over at most p+1 integers. For bounded average degree choose t=floor(2 average degree) by counting high degree vertices; the displayed threshold holds eventually when r=o(n).

**Complete-interface factorization.** If the minimum class B is gap-ending, noncomplete, and complete to its upper set U (even without gaps within U), then H is regular and G is k-saturated exactly when

    k=L+mp(G[U])+1,
    H has the ordinary terminal property at L,
    G[U] is saturated at threshold mp(G[U])+1 if U is noncomplete.

For empty U take mp=0; a complete U imposes no insertion conditions. This equivalence presumes the stated degree ordering and gap in G. Concatenate and bound independent low and high blocks, giving mp(G)=L+mp(G[U]) since upper degrees differ from induced degrees by the constant b. For a low-low nonedge the gain is at most one by the gap, and equality requires a terminal witness. For a high-high nonedge low degrees are unchanged, upper degrees increase only, and the two blocks still concatenate completely, so mp(G+uv)=L+mp(G[U]+uv). These arguments prove necessity and sufficiency. Consequently when p=0 in Theorem 5, the large class already reduces to a bounded-degree regular ordinary terminal-saturation problem, even if P>=k. Joining a bounded number of universal vertices to a regular terminal-saturated example preserves slack and costs only linear edges (the degree gap holds automatically for sufficiently large bounded-degree examples).

## 4. Exact exceptional-singleton reduction at slack one, and low-degree exclusion

**Theorem 6.** Under Theorem 5 with r=1, either the complete-interface factorization applies or G is a complete join of a (possibly empty) universal clique and a core of the following exact form. The core is H plus a vertex w, with H on b vertices, longest ordinary path order b-1, and its longest-path endpoint set R precisely the nonneighbors of w in H. Write T=V(H) minus R; w is adjacent exactly to T. There is an integer q with

    deg_H(x)=q   (x in R), deg_H(x)=q-1 (x in T),
    |T|>=q+2, and R,T are both nonempty.        (5)

For x!=y a nonedge of H, let L_y(x) be the longest ordinary path order ending x avoiding y. The exact remaining saturation condition is that at least one of the following holds, with x,y interchanged if necessary:

    L_y(x)>=b-1, or y in T and L_y(x)>=b-2.     (6)

Conversely a core satisfying these conditions is b-saturated (slack one), and adjoining a universal clique preserves slack one. The exceptional core is impossible for q<=3. In particular under Theorem 5 at slack one a large graph of minimum degree <=3 and separated spectrum must be regular cubic (for b>=6); its ordinary terminal property has longest path order n-2.

**Reduction proof.** If p>0, (3) and delta>=1 force delta=1 and put every exceptional upper vertex in the first higher class, which must be a singleton {w}; thus p=1. Write U for the remaining upper vertices, all complete to B. Inserting a mixed nonedge xw requires the new edge, an H-path of b-1 vertices ending x, and every upper vertex (because k=b+|U| and at most b-1 old low vertices before the new edge). Hence every x outside T=N(w) intersect B is a longest endpoint, and the old upper subgraph has a spanning increasing path starting w. Conversely any longest endpoint in T could concatenate with that same upper path, giving an old k-path. So R is exactly B minus T. Every high-high nonedge, if inserted, leaves the low class unchanged. Its witness must use b-1 low vertices and all upper vertices; since the spectrum was separated, w still strictly precedes every other upper vertex after one insertion. Its incoming edge from the low block is old, so a longest endpoint must belong to T, contradiction. Thus all upper vertices form a clique, and each vertex in U is universal.

Remove U; put q=d-|U|. Degrees on H and w give (5) because the gap to w is at least two. The core has the same slack and saturation condition after stripping the universal clique: an increasing path in the join can delete universal vertices and shortcut any gap they create, since all subsequent vertices also have maximum degree and are universal; conversely append the universal clique to any old monotone path. This holds after any core nonedge insertion too. For a nonedge xy inside H the core has a witness only using the new edge between the promoted pair, and either uses all b low vertices (giving the first option of (6) after deleting the final promoted vertex), or uses b-1 low vertices and w, requiring the second option. Both options construct a witness. Mixed nonedges are witnessed by the longest path ending x in R followed by w. Old paths have order at most b-1 because T contains no longest endpoint. Necessity and sufficiency follow.

**Exclusion of q<=3.** Nonempty T implies q>=1. If q<=2, its vertices have degree at most one in H and none is a longest-path endpoint; every such vertex must therefore be absent from every longest path of order b-1, so |T|<=1, contrary to (5).

Now q=3. Every T vertex has degree two and can occur only internally on a longest H-path. Thus if a longest path omits any vertex z adjacent to a T vertex, that T vertex becomes degree at most one in H-z, impossible (it must occur and cannot be an endpoint). Let A=N_H(T) intersect R. No member of A can be omitted from a longest path. For a nonedge pair in R, (6) can use only its first option, so some longest path must omit one of the pair. Consequently A is a clique. Since every A vertex uses at least one edge to T and has degree three, |A|<=3.

There is a longest path with nonadjacent endpoints in R: if its endpoints were adjacent, they would close a cycle on b-1>=3 vertices, and the unique omitted vertex has degree at least two, hence a neighbor on the cycle; break the cycle there and prepend the omitted vertex to trace H. This is impossible. Apply (6) to the nonadjacent R endpoints to obtain a longest path P omitting a vertex in R. P contains all T, and uses both incident edges at each T vertex. The T-induced graph therefore consists of paths (including singleton paths), each with distinct R anchors at its two ends. All these anchors belong to A; contracting the T-path segments along P gives an acyclic graph on A, so there are at most |A|-1<=2 segments. By (5) |T|>=5; at least one segment has at least two T vertices. No longest path can omit a vertex of this segment: each segment vertex is adjacent to another T vertex, and omission forces that other vertex to be a forbidden endpoint. In every longest path this entire segment is traversed, with both its anchors a,b in A.

Take a longest path starting a (exists because a in R). Since the T neighbor of a in the segment must use its edge to a, the initial segment is a,t1,...,tm,b followed by the rest. The edge ab exists because A is a clique. Rotate the initial segment to tm,...,t1,a,b followed by the same rest. This is a longest path with endpoint tm in T, contradiction. Thus q=3 is impossible as well.

Finally for d<=3 the exceptional branch has q<=3 and is excluded. In the complete-interface branch H is regular of degree d-h<=3 and L=b-delta>=b-2: saturation of an internal low nonedge gives k<=L+h+1, so delta<=r+1=2. Degrees zero and one have L<=2. A degree-two regular graph is a union of cycles, and a longest cycle of order L>=b-2>=4 has an internal nonedge whose endpoints lie in that cycle, with no L-path avoiding either endpoint. Thus H cannot have the ordinary terminal property at degree <=2; d-h=3 implies h=0 and d=3, as claimed. QED.

## Evidence and scope

[Lean source](../formal/CLZGap47.lean), Git blob 3f33b3ad93e0b4538538d2f87747ccf8daaf63b9, is a standalone Std-only module: ten printed reports under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, all passed locally with only propext, Classical.choice, Quot.sound or no axioms. The kernel checks strict-order preservation/restoration after unit promotions at gaps, actual inserted-edge path concatenation, actual simple-path prefix rotation, the degree-two forced-neighbor lemma, and the five arithmetic score/skip/population implications. Full graph partition, endpoint-score maximization, and clique/anchor deductions are analytic, not claimed end-to-end kernel checked.

[Exact regression](../sims/clz_gap47.py), Git blob 279b6df51332102a97d22911c86ed8151484c95d, independently computes endpoint and suffix scores by subset DP, enumerates all labelled graphs of orders 2--6 and 80 seeded graphs each at orders 7--10 (seed 4715122026), checks all single nonedge insertions. Local PASS: 34,186 graphs, 256,197 insertions, 17,599 same-gap and 11,895 mixed-gap insertions, 8,718 strict gains, 1,599 saturated (G,k) pairs, 120 mixed nonedge threshold checks, 235 separated pairs, 175 separated scalar obstructions, 144 large-low-class checks. No qualifying exceptional slack-one core appeared in this small census; its exclusion for q<=3 is the analytic theorem above, not inferred from absence in a sample. Both this code and the preceding A47 scalar-budget code are exact finite regression evidence, not proof by bounded enumeration.

The new results concern arbitrary slack and local degree gaps, beyond A41's exact-diagonal all-traceable separated-spectrum obstruction and the preceding [A47 scalar path budgets](global-class-budgets-agent47.md). They give an exact low-interface characterization, strong sparse concentration, and the full exclusion of the exceptional one-slack core of induced maximum degree <=3. Unrestricted bounded-degree regular terminal graphs, q>=4 exceptional cores, and consecutive-degree near-diagonal cases remain open. No original solution-count change.
