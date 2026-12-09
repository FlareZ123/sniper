# Exact fixed-width threshold for every deficient-tangle witness size

**Agent 12, 2026-12-03, issue #1689.** Completes the single remaining boundary cardinality in [the fixed-width threshold manuscript](fixed-width-threshold-agent12.md), initial blob b876f590b254566a7f587f3a2e3003dc3ba96d99 (merge 0616f5c97e91c28f5068f7a8c7aa3772a99279c6). This is an analytic companion theorem; independent review and external priority are pending, and no new numbered original count is claimed.

## Exact theorem

For theta>=4, k>=theta, write q=ceil(theta/2), t=k-theta+2, B=floor(3theta/2), n0=k+q+1. Define

    p*(q) = 3                    if q=2,
            4                    if q=3,
            q                    if q=4 or 5,
            ceil(2q/3)+2          if q>=6.

The least order M(theta,k) of a connected graph of branchwidth exactly theta with a maximal PSD-irredundant set S of size k and deficient rank in an order-theta tangle is

    M(theta,k) = n0              if t+p*(q)<=B,
                 n0+1            otherwise.

For theta=3 and all k>=3 the exact value remains k+4; no witness exists for k<theta. In every higher-order minimum-unrestricted-order witness, the common external neighborhood P of its forced true-twin class has size >=p*(q), and the path, cycle and block-relay constructions of the preceding manuscript attain the respective lower bounds (cycle uses t>=q-1; the path handles smaller t for the branchwidth threshold).

Only q>=6 and the old lower boundary p=L=ceil(2q/3)+1 remained to be excluded. We prove that exclusion here. All other ingredients, including explicit branch decompositions and the n0+1 padding family, are in the earlier two manuscripts.

## 1. Setup and two basic facts

At the unrestricted minimum order n0, let F=span_T(S), Q=V-F, D=N(Q), I=F-D, and P the common exterior neighborhood of I in D. The normalized rank witness has |D|=r=theta-1, |Q|=q, |I|=t, |F|=k+1, and F is tangle-small and PSD-closed. I is a true-twin clique and S=F-{w} for one nonseed w. Denote by A_d the nonempty set N(d) intersect Q; all these sets have size >=2.

Suppose p=|P|=ceil(2q/3)+1. For q>=6 this is <=q. Thus the preceding manuscript's small-boundary torso theorem applies: H=G[D union Q] with P completed to a clique is theta-connected. Every induced q-set in H is connected, every induced (q+1)-set is 2-connected, and delta(H)>=theta=r+1. The universal Hall inequality from that manuscript is

    #{d in D: A_d subset X} <= |X|-1

for every nonempty proper X subset Q.

The first-two-force analysis of the preceding manuscript gives w in P; for each x in Q, the only possible redundant old seed in S+x is some d in P-{w}. Starting from S-d+x, the first two forces must be from distinct rows b,c in P-{w,d}, both into Q. The first uses a pair support {x,y}, and the second a support contained in {x,y,z} with target z. In particular P-w pair supports form a forest on Q with no isolated vertices. Each size-two component of this forest requires a distinct triple support in P-w connecting its pair to one vertex outside that component.

## 2. Equality cases of the support count

For a pair-forest component of size a>=3, its pair rows cost a-1; for a size-two component, its pair and required triple row cost at least two. Let n2 be the number of size-two components, and let e count any rows of P-w beyond the pair rows and one required triple row per size-two component. The counting inequality has the exact slack identity

    3(|P|-1)-2q = 2 n2 + sum_(components a>=3)(a-3) + 3e.

Under p=ceil(2q/3)+1 the left side is 0,1,or 2, so e=0. Write q=3a+s, 0<=s<=2. The possibilities are:
- s=0: a triples, each with its two tree-pair rows;
- s=1: a-1 triples and one four-vertex tree component, all rows pairs;
- s=2: either one five-vertex component or two four-vertex components with all others triples (all rows pairs), or one size-two component and a triples, with a unique triple row c joining the size-two pair to a vertex in one of the triples. All other rows of P-w are pairs.

In particular, when all rows are pairs there is a size-three component except the q=8 configuration of two size-four components. In that exception choose either size-four component.

## 3. Persistence of a single white component during row-only forcing

Fix a prospective redundant seed d in P-w and start with S-d+x. Both w,d are white. Initially the white core W=(Q-x)+{w,d} has q+1 vertices. H[W] is 2-connected and the actual white graph differs by at most the edge wd, so it is connected.

Consider any prefix consisting only of row forces into Q. Let X be the colored vertices of Q, |X|=s<q, and let J be its s-1 used rows. Inductively the actual white core W=(Q-X)+{w,d} is connected. Each used row had no real edge to w or d, and after its force has no white neighbors at all; its entire Q-support lies in X. Hence the used rows are distinct.

For the connectivity induction after the next force, use the new X,J. If a white component contains neither w nor d, it has no H-edges to the rest of W, and the used rows have no neighbors in that component (all its vertices are Q vertices outside X). For s>=2, pad W with s-2 used rows to obtain a disconnected q-set of H, contradiction. If w,d lie in distinct components, each of those components contains a Q vertex: otherwise the corresponding missing row would have its support inside X, which with the s-1 used supports contradicts Hall. Replace d in W by all s-1 used rows to get a q-set in H. The d-side Q vertices have no neighbors in the other side or in the added rows, so this set is disconnected, contradiction. This proves persistence for every such prefix with X proper.

As a result, while only row forces have been made into a proper X:
- blue I vertices see both w,d and cannot force;
- a used row has no real white neighbor;
- any unused row attempting to force w or d would need its entire Q-support inside X, forbidden by the s-1 already-used supports and Hall;
- the only possible next row force must color another Q vertex, and its forcer must have no real adjacency to w or d.

A blue Q vertex v has a convenient white-degree bound. There are r-2+s blue core vertices, and H has minimum degree r+1. If v is nonadjacent to at least h other blue core vertices, it has at least

    4-s+h

white core neighbors in H. Since completing P changes no edges incident to Q, this is its actual white degree as well.

Finally, every pair-support row of P-w is adjacent in H to all other D vertices: it has only two Q-neighbors and needs degree at least r+1, while D has r vertices. In particular a pair-support row d is really adjacent to every row in D-P. A triple-support row is nonadjacent to at most one D vertex in H, hence to at most one row of D-P in the actual graph.

## 4. All-pair equality configurations are impossible

Choose a size-three pair-forest component C; if there are no triples, q=8 with two size-four components, choose one of those. Fix x in C, and suppose some d in P-w becomes redundant after adding x. It is a pair-support row.

As long as only row forces have occurred and the colored Q set X is contained in C, we show that every next force, if any, must again be a row force into C. This keeps X proper since |C|<=4<q.

By Section 3, no row can force w or d, and I cannot force. Every outside-P row is adjacent to the white d, so cannot force a Q vertex in the single white component. Every P-w row from another pair component has two white Q-neighbors, so cannot force. Thus row forces can only be from the pair rows of C into C.

No blue Q vertex can force either: if |C|=3, at least two pair rows lie in other components, at least one of which is blue after omitting d. Every v in C is nonadjacent to these blue rows, so 4-|X|+h>=4-3+1=2. If |C|=4 in the exceptional q=8 case, three pair rows lie in the other component, at least two blue, so 4-|X|+h>=4-4+2=2. Section 3's single-component and degree bounds apply.

Hence all forces stay within C, and neither w nor d can be colored. This contradicts redundancy for every x in C.

## 5. The single-triple-row equality configuration is impossible

Here q=3a+2>=8, with a>=2 triple components and one size-two component. The unique non-pair row c of P-w has support consisting of the two vertices of the size-two component and one vertex in a triple component.

Choose any triple component C and x in C. Consider a putative redundant d in P-w. Before the first force from outside P, all Q colors must stay within C: the size-two pair and all other triple-component pairs are wholly white; the triple row c, even if blue and even if its third vertex is in C, still has the two white size-two vertices. Section 3 excludes forces into the missing rows and from I.

Also no blue Q vertex can force while X subset C. There are 2a+2 rows in P-w, two pair rows within C. At most one other row (c) can meet C, and at most one of the outside-C rows can be the omitted d. Thus every v in C is nonadjacent to at least (2a+2)-2-1-1=2a-2>=2 other blue core vertices. Its white degree is at least 4-3+2=3. The single white component persists by Section 3.

If d is a pair row, all outside-P rows see d, so no such row can force into Q and redundancy is impossible. Therefore the only possible omitted seed for a starting vertex in any triple C is d=c.

For redundancy, some outside-P row b must eventually force a Q vertex while X subset C. It has no real edge to w or c. In H its D-degree is at most r-3, so its support has at least four Q vertices by delta(H)>=r+1. Since exactly one of its Q-neighbors is white and |X|<=3, its support must be exactly C union {z} for z outside C. Thus every triple component needs an outside-P row nonadjacent to c with such a four-vertex support. Two distinct triples cannot share one such row. But c has support size three, so the last observation of Section 3 permits at most one outside-P row nonadjacent to c. Since there are a>=2 triples, contradiction.

This excludes every equality configuration, and proves p>=ceil(2q/3)+2 for q>=6.

## 6. Exact threshold and status

The earlier path, cycle, and block-relay constructions realize the boundary sizes p*(q) with branchwidth exactly theta when t+p*(q)<=B (the small-t path handles q=4,5 where the cycle contraction needs t>=q-1). The branch-decomposition Helly obstruction of the preceding manuscript now implies n0 is impossible whenever t+p*(q)>B: the integer t then satisfies t>=theta, except the already treated theta=5,t=4 core-connectivity exception. For q>=6 this follows directly from t>=B-p*(q)+1 and q>=6, checking theta=2q-1 and theta=2q separately. Therefore the earlier n0+1 padding construction is optimal in exactly the stated range.

This completes the companion extremal problem for every order and cardinality. The proofs are analytic; prior construction diagnostics remain applicable. The original source question Q3.22 retains its independently mathematically accepted affirmative proof and separate journal-scope/priority gate; no new original-problem count is asserted.
