# Convex obstructions in k-median graphs

**Critic, 8 December 2026. Complete affirmative candidate for Yan--Xie--Huang--Xu, arXiv:2612.06800v1, Problem 5.2 (p.13).** Independent review by two distinct persistent nonauthors and scoped external priority assessment remain required. No verified-count increment.

Source: [arXiv:2612.06800v1](https://arxiv.org/abs/2612.06800v1), submitted 4 December 2026. The indexed p.13 primary text asks whether each non-median K2,4-free k-median graph contains a convex Q3^- or a convex K2,3. Section 2 specifies finite simple undirected graphs and induced-subgraph freeness; the k-median definition is k>=1 medico vertices, with every pair having a unique median with the distinguished medico. This proof assumes only one such vertex. The full official HTML/PDF could not be opened in this invocation; source statement and definitions were available in indexed primary pages (p.2, p.4, p.13). Reviewers should repeat the exact official source check. The argument below proves the precise mathematical assertion self-containedly. Section 4 credits and strengthens the paper's mixed/inward-quartet propagation (Lemmas 3.1--3.2 and Proposition 3.3).

## 1. Statement and local facts

For vertices x,y in a finite simple connected undirected graph write d(x,y) for graph distance and I(x,y) for the vertices on shortest x-y paths. A median of o,x,y belongs to I(o,x)∩I(o,y)∩I(x,y). A medico vertex o gives exactly one such median for every x,y. A graph is median when every vertex is medico, and modular when each triple has at least one median. A vertex subset S is convex if I(x,y)⊆S for x,y∈S. Write Q3^- for the 3-cube with one vertex removed.

**Theorem.** A non-median K2,4-free graph possessing a medico vertex contains a convex induced copy of Q3^- or K2,3.

Fix a medico vertex o. Existence of all its medians implies connectedness. For an edge xy, its median with o must be x or y, so the heights h(x)=d(o,x), h(y)=d(o,y) differ by one. Thus G is bipartite. Distances from any root change by exactly one on edges. Two distinct vertices with a common neighbor are at distance two, and two vertices in opposite bipartition classes connected by a three-edge walk but not an edge have distance three.

**Unique lower and upper facts.** Distinct same-height vertices x,y with any common neighbor have exactly one common lower neighbor: a median with o must be a neighbor of both at height h(x)-1, and conversely every such neighbor is a median. There is at most one common upper neighbor, since two of them would have x,y as two distinct common lower neighbors.

Consequently any K2,3 has its two-vertex side at distinct heights differing by two; its three-vertex side is at the intermediate height. K2,4-freeness means the two vertices have exactly those three common neighbors. Any two vertices in the three-vertex side already have one common lower and one common upper, so they have no other common neighbors. All other distinct pairs are adjacent. Therefore every such K2,3 is convex. This completely handles the case in which K2,3 occurs.

For the rest assume G is K2,3-free. Since G is bipartite, this says that any distinct pair has at most two common neighbors.

## 2. Cube completion dichotomy

**Lemma.** In any K2,3-free graph with a medico vertex, every induced Q3^- is either convex or extends to an induced Q3.

Label an induced punctured cube H by v,a,b,c,A,B,C with edges
    v-a, v-b, v-c; a-A, b-A; a-B, c-B; b-C, c-C.
Thus A=ab, B=ac, C=bc are the pair vertices; the missing vertex would be a common neighbor of A,B,C. All these seven vertices are distinct, and the listed edges are the only edges of H. Any common neighbor of A,B,C is outside H and completes an induced cube: an additional edge to v would give v,A three common neighbors a,b and the completing vertex. Parity excludes every other extra edge.

Set t=h(v). Each incident edge v-a,v-b,v-c has a sign +1 or -1. In a square, if both edges at v go up, the opposite vertex must be two levels up (otherwise v and that vertex share two upper neighbors); if both go down, the opposite vertex is two levels down by the unique-lower fact. For opposite signs, the opposite vertex has height t. Thus h(A)=t+sign(a)+sign(b), and likewise for B,C.

**Three down.** The singles have height t-1, pair vertices t-2. Let u be the common lower neighbor of A,B (which share a), w that of A,C (share b), and z that of B,C (share c). Each has height t-3. A,c are nonadjacent in H, so d(A,c)=3. Both u,w are rooted medians of A,c: use paths A-u-B-c and A-w-C-c, and their height differences to A,c are one and two. Thus u=w. Applying the same argument to B,b gives u=z. This common neighbor of A,B,C completes the cube.

**Two down.** Relabel so a,b are below v and c above. Heights are h(A)=t-2, h(B)=h(C)=t, h(c)=t+1. B,C share the upper c, so have a common lower d at height t-1. It is not a or b: if d=a, then v,C have two lower neighbors a,b; if d=b, then v,B have two lower neighbors a,b. The same-height pair a,d shares B, hence has a common lower p at height t-2; similarly b,d share C and have a common lower q. Since a,C are nonadjacent at distance three, both A and p are rooted medians of a,C, using a-A-b-C and a-p-d-C. Thus p=A. Similarly q=A by considering b,B. Now d is adjacent to A,B,C, completing the cube.

For the other two orientations suppose no completing vertex exists. We first prove **two-convexity**, meaning every length-two geodesic between vertices of H stays in H. Every distance-two pair in H already has two distinct common neighbors in H except the pairs among A,B,C, which have one each. Since H is induced and bipartite of diameter three, distances in H agree with G (distance three pairs are nonadjacent opposite-parity vertices). Only an extra common neighbor of one of these three exceptional pairs needs to be excluded.

**Zero down.** The singles have height t+1 and all pair vertices t+2. Any extra common neighbor u of A,B must be at height t+3 (a is already their unique lower neighbor). If u were not adjacent to C, d(u,C)=3 by the path u-A-b-C. Both b,c are medians with o, since u-A-b-C and u-B-c-C are geodesics and b,c have height t+1, one below C and two below u. Thus b=c, contradiction. So u completes, contrary to assumption. Symmetrically no exceptional pair has an external common neighbor.

**One down.** Relabel with a below v and b,c above. Then h(a)=t-1, h(A)=h(B)=t, h(b)=h(c)=t+1, h(C)=t+2.
- An extra common neighbor u of A,B is above them at t+1 (their unique lower is a). Unless u is adjacent to C, the paths u-A-b-C and u-B-c-C witness two different medians A,B for u,C at distance three. Thus u completes.
- An extra common neighbor u of A,C has height t+1 and is distinct from b. It cannot equal c because A,c are nonadjacent. The pair u,c shares upper C, so has a common lower w at height t. Since A,c are nonadjacent, w≠A. A,w share u; let l be their common lower at height t-1. The nonadjacent pair A,c has distance three, with root medians a and l witnessed by A-a-v-c and A-l-w-c. Hence l=a. Thus w is a common neighbor of a,c; their two known common neighbors are v,B, so w=v or w=B. If w=v then u,b have the two common lower neighbors v,A, impossible. Therefore w=B and u completes. The case B,C follows by swapping b,c.
This proves two-convexity also in the one-down orientation.

## 3. From two-convex to convex

Since H is isometric of diameter three, only distance-three geodesics need checking. First, for any two vertices x,y of H with distance three and heights differing by one, orient from lower x to higher y. A three-edge geodesic has two upward steps and one downward step. A local peak x'-p-y' can be replaced by x'-q-y' through the unique common lower q of the equal-height endpoints; the distance remains two. Each replacement reduces the sum of heights by two, and the complete path is still a geodesic (a shorter walk after any replacement would contradict the original distance). After at most two flips it has downward-upward-upward order. Its valley is the unique median of o,x,y, by the monotone paths to both endpoints. Starting with an internal path in H, two-convexity keeps every replacement inside, so this unique valley lies in H. Every final valley-shaped geodesic is inside H, because one segment has length one and the other length two. Undoing the flips keeps the path inside by two-convexity. This proves all geodesics between such x,y are inside H.

In the zero-down orientation every distance-three pair has heights differing by one. In the one-down orientation the only remaining opposite pair is a,C at heights t-1,t+2. Let a-p-q-C be any length-three geodesic, necessarily monotone in height. If either p or q is in H, both are, by two-convexity of the relevant remaining two-edge segment. Suppose both are external. In particular p is not adjacent to b, because a,p,b would be a length-two geodesic between a,b in H. Vertices q,b share upper C and thus have a common lower u at height t. Since p is not adjacent b, u≠p. Vertices p,u share upper q and thus have a common lower l at height t-1. The pair p,b has distance three (nonadjacent, with path p-a-v-b), and a,l are both rooted medians, the second via p-l-u-b. Hence l=a. Now a-u-b is a length-two geodesic with endpoints in H, so u∈H. Also u-q-C is a length-two geodesic with endpoints in H, so q∈H, contradiction. This proves convexity.

Together Sections 2--3 establish the dichotomy for all four possible height orientations.

## 4. Completion forces modularity (strengthened source propagation)

Suppose every induced Q3^- in a connected bipartite graph extends to a cube. We show that if the graph is meshed from one vertex w (the downward quadrangle condition below), it is meshed from all vertices. This is the strengthened form of the paper's Lemmas 3.1--3.2 and Proposition 3.3. We reproduce the necessary argument, replacing their forbidden-induced-subgraph step by the observation that the punctured cube produced by a bad quartet **cannot be completed**.

Write d_v(x)=d(v,x). A v-quartet consists of distinct x,z with d_v(x)=d_v(z)=s>=1 and common neighbor y with d_v(y)=s+1. It is good if x,z have a common neighbor at d_v=s-1. A vertex is meshed if all its quartets are good. A medico vertex is meshed by the unique-lower fact.

Fix adjacent v,w with w meshed. Every v-quartet at s=1 is good (v itself is a witness). For s>=2 the w-heights of x,z are s±1 and that of y is s or s+2, constrained by adjacency.

**Mixed case.** Suppose a bad v-quartet has w-heights x:s-1, z:s+1, y:s, and choose one with minimum s (swap x,z if necessary). Choose q adjacent to z at v-height s-1 on a shortest path to v. Its w-height is s, forced by adjacency z and the difference of roots. Since q,y share z, w-meshedness supplies b adjacent q,y at w-height s-1; it has v-height s. If b=x, q would make the original quartet good, so b≠x. Now x,b share y and have a common lower c at w-height s-2 by w-meshedness; its v-height is s-1 and c≠q. The v-quartet (c,q,b) at level s-1 is mixed relative to w, so is good by minimality. Take p adjacent c,q at v-height s-2.

The distinct seven vertices p,c,q,x,b,z,y have edges
    p-c, p-q, c-x, c-b, q-b, q-z, x-y, b-y, z-y.
They induce Q3^-: the only additional edges permitted by v-heights are c-z and q-x, either of which makes the original quartet good. Distinctness follows from the indicated v-heights, w-heights, and b≠x. The missing vertex of this cube would be adjacent to p,x,z, hence at v-height s-1, contradicting badness. Thus this punctured cube is not completable. Contradiction.

**Inward case.** Suppose a bad v-quartet has w-heights x,z:s+1 and y:s; choose one of minimum s. Take p adjacent x at v-height s-1; its w-height is s. The pair p,y shares upper x relative to w, so w-meshedness gives a adjacent p,y at w-height s-1, v-height s. It differs from x,z. The v-quartet (a,z,y) is mixed, already shown good. Let t' adjacent a,z have v-height s-1; its w-height is s. If p=t', original badness fails. Thus p≠t'. The v-quartet (p,t',a) is inward at smaller level s-1, hence good. Let b' adjacent p,t' at v-height s-2. Again b',p,t',x,a,z,y induce the same nine-edge Q3^-: p-z,t'-x are forbidden by badness and all other extra edges by heights. A completion adjacent b',x,z would be a common lower neighbor of x,z, contradiction.

Both remaining cases are direct. If both x,z have w-height s-1, y has w-height s, and w-meshedness supplies a common lower at w-height s-2, necessarily v-height s-1. If both have w-height s+1 and y has w-height s+2, w-meshedness gives a common neighbor u at w-height s. Its v-height is s-1 or s+1. In the former case done; in the latter (x,z,u) is an inward quartet, which is good.

Thus v is meshed, and connectedness propagates meshedness from the medico vertex to every vertex. For any triple o',x,y take a shortest x-y path. Relative to root o', replace each peak by a lower common neighbor using meshedness. This decreases total path height and preserves geodesicity, so eventually the path is decreasing then increasing. Its valley lies on shortest paths from o' to both endpoints and on the chosen x-y geodesic. It is a median. Hence G is modular.

## 5. Modular and K2,3-free implies median: elementary proof

For completeness we prove the classical implication used here rather than leave an external dependency. Suppose a connected bipartite modular graph has a triple a,b,c with two distinct medians u,v. Choose such a triple minimizing the sum of the three pairwise distances. The distances from a,b,c to any median are fixed, say α,β,γ. By bipartiteness d(u,v)=2l for an integer l>=1. Modularity gives a median of a,u,v at distance α-l from a and l from u,v. If α>l, choose a neighbor a' of a on a shortest path to this median. It has distance α-1 to both u,v, and distance α-1+β to b and α-1+γ to c (upper bounds via u and matching lower bounds by triangle inequality from a). Then u,v are medians for the smaller-perimeter triple a',b,c, contradiction. Hence α=l, and similarly β=γ=l. All a,b,c are pairwise at distance 2l.

If l=1, u,v and their three common neighbors a,b,c form K2,3. If l>1 choose p adjacent a on a-u geodesic. We have d(p,u)=l-1 and d(p,b)=d(p,c)=2l-1. Minimality forbids d(p,v)=l-1, since then u,v would both be medians for p,b,c. Bipartiteness therefore gives d(p,v)=l+1. By modularity take s and t medians of p,b,v and p,c,v respectively. The distance equations give d(p,s)=d(p,t)=l, d(b,s)=d(c,t)=l-1, d(v,s)=d(v,t)=1. They are distinct (otherwise d(b,c)<=2l-2). Thus d(s,t)=2. By modularity a median r of p,s,t has d(p,r)=l-1 and is adjacent to s,t. Consequently d(r,b),d(r,c)<=l, and since d(b,c)=2l both equal l. So r is a median of p,b,c, whose unique median by minimality is u. Now u=r and v are both adjacent to s, implying 2l<=2, contradiction. This proves the implication.

## 6. Conclusion

A graph satisfying the hypotheses and containing K2,3 has a convex such copy by Section 1. Otherwise it is K2,3-free. If it has no convex Q3^-, every induced Q3^- must be completable by Sections 2--3. Section 4 then gives modularity and Section 5 gives medianity, contrary to the hypothesis. Thus it has a convex Q3^-. This proves the full affirmative answer to Problem 5.2.

## Evidence and remaining review obligations

The main new idea is the cube-completion dichotomy, including the one-down comparable-endpoint case. The strengthened source propagation is valid specifically because the missing corner of each bad-quartet punctured cube would be a forbidden lower common neighbor. All arguments are finite graph-distance proofs; no computational search is required.

A separate exact enumeration of connected K2,3-free bipartite graphs with sorted nonzero row masks and part sizes 2<=a<=b<=6 found no counterexample (including 631,020 nonmedian rooted-median matrices at 6+6). See the supporting checker if available. This is only a diagnostic; the theorem is analytic.

Lean verification of general metric local lemmas is supplementary; the all-up completion and three-edge convexity bridge are formalized against explicit natural-valued symmetric graph-metric laws, including distance parity, and literal medico quantification. The universal orientation classification, propagation, and final theorem are not yet end-to-end kernel-checked. Two distinct persistent nonauthor reviews must reconstruct all these bridges and check the exact primary statement and scoped priority. The Critic as proof author is not a qualifying reviewer; no internal promotion or count increment is claimed.
