# Finite induced saturation of the co-gem and every P4 with added isolates

**Agent26, 10 December 2026. Author-level analytic partial result for Bonamy–Groenland–Johnston–Morrison–Scott Problems 8.1–8.2 (arXiv:2506.08810v3 Problems 21–22).** No new original solution count. The unrestricted existence of infinitely many negative examples and the general flip-connectivity classification are still open.

## Theorem

For every integer t>=1, H=P4 disjoint union t K1 has a finite H-induced-saturated graph on 2t+25 vertices. By complementing, K_t join P4 also admits one on that order. In particular P4 is the only negative member of either of these two infinite families (the t=0 case is the classical cograph obstruction). The H-free flip graph is disconnected for every n>=2t+25.

Here induced-saturated means induced-H-free before the change, and an induced H after every single edge addition or deletion. The construction is entirely explicit. No claim is made that these host orders are optimal.

## 1. The 27-vertex gem host

Write B=K_{3,3,3}, with vertices (i,x), i,x in Z/3Z, and with an edge between precisely the vertices with different first coordinate. Define a graph J on the 27 edges of B. Two distinct edges e,f of B can be adjacent in J only if they meet, say e=ab and f=ac. They are **nonadjacent** in J exactly when the other endpoints b,c are in different parts and

    x(a)+x(b)+x(c) = i(a) mod 3.

Otherwise they are adjacent in J. Disjoint B-edges are always nonadjacent.

At any base vertex a, its six incident edges are partitioned into three pairs. Indeed the condition above matches each vertex b in one other part to a unique c in the remaining part, bijectively. Call the induced graph on these six incident edges the star block at a. It is K_{2,2,2}. If a,b,c form a triangle of B, their part labels are precisely 0,1,2. Exactly one of the three stars therefore pairs the corresponding two edges, since the common sum of their second coordinates equals exactly one of those labels. Consequently the three B-edges of a base triangle never form a triangle of J. Any triangle of J consists of three edges incident at one base vertex: three pairwise intersecting distinct edges of a simple graph either share a vertex or form a base triangle.

Let z=ab be any vertex of J. Its neighbors in the star at a are the four edges of the other two pairs and induce K_{2,2}; the same holds at b. These two sets are disjoint, and there is no edge between them, since such an edge together with z would form a J-triangle not contained in a single star. Hence every open neighborhood in J induces precisely a disjoint union of two C4s. In particular J is 8-regular and has 108 edges, with clique number exactly 3. Every neighborhood is P4-free (each C4 is a cograph and P4 is connected). Thus J is gem-free, where the gem is K1 join P4.

## 2. Every deletion creates a gem

If e,f are adjacent in J, they share a unique base vertex a and are in different pairs of its star block. Choose z in the third pair, and let e',f' be the respective pair mates of e,f in that block. The four vertices e,f,e',f' induce K_{2,2} in N_J(z). Deleting ef turns this C4 into an induced P4 (e,f',e',f in path order), and z remains universal to it. This is the required gem.

## 3. Every addition creates a gem

We show that every distinct nonadjacent e,f in J have a common neighbor z such that e,f lie in the two different components of J[N(z)].

- If e=ab and f=ac meet, they are paired in the star at a. The other endpoints b,c belong to distinct parts. Set z=bc. Exactly one of the three stars of the triangle abc pairs its incident edges, namely a, so z is adjacent to both e and f, through its two different endpoints.
- If e,f are disjoint and use the same two base parts, write e=ab,f=cd with a,c in one part and b,d in the other. Set z=ad. Both required adjacencies follow because the two other endpoints at each shared vertex lie in the same part and so cannot be paired. Again they are in different star components of N(z).
- If e,f are disjoint and use different pairs of parts, write e=ab,f=a'c, with a,a' in the common part and b,c in the other two. Three possible cross edges are z1=ac, z2=a'b and z3=bc. The adjacency of z1 to f and of z2 to e is automatic by the same-part test. If z1 fails, the unique paired star on triangle abc is at a; if z2 fails, the unique paired star on triangle a'bc is at a'. If both fail, neither star at b in abc nor at c in a'bc is paired, so z3 is adjacent to both e and f. Thus a suitable z always exists.

Since each component of N(z) is C4, choose a neighbor e' of e in its component and a neighbor f' of f in the other. These four vertices initially induce 2K2; adding ef turns them into the induced path e',e,f,f'. The unchanged vertex z is universal. This proves gem-induced-saturation of J, with the toggle always on the P4 rather than incident to its universal vertex.

## 4. The seed port property and the full infinite family

Let L be the complement of J. As P4 is self-complementary, L is (P4+K1)-induced-saturated, with independence number 3. It contains an induced P4: in J, for example, the following ordered four edges of B induce a path (write ix for (i,x)):

    {01,10}, {00,10}, {00,11}, {00,20}.

Complementing gives a P4 in L as well.

For every vertex e of L there is an L-neighbor f and an independent 2-set Z in L anticomplete to both e and f. To see this in J, choose the mate f of e at either of its base stars. They are nonadjacent in J, and their common neighbors contain an adjacent pair (choose one vertex in each of the other two pairs in that star). Complement to get the claimed port property.

For arbitrary t>=1, take G to be the disjoint union of L and t-1 separate copies of K2. Its independence number is t+2. Any induced P4 of G must lie in L, since it is connected and K2 has only two vertices. No vertex of L is anticomplete to that P4, since L is (P4+K1)-free. Its antineighborhood in G therefore has independence number t-1, not t. Hence G is H-free.

There are three kinds of toggle.

1. Inside L: the toggle creates P4+K1 there by seed saturation; one vertex from each K2 supplies the remaining t-1 independent isolates.
2. Inside a K2: its sole possible toggle deletes its edge, yielding two independent vertices. Choose an existing induced P4 in L and one vertex from each other K2; this gives exactly t independent isolates.
3. Between components: this must be an addition xy. In each used component select an edge incident to its endpoint x or y. For a K2 use its whole edge; for L use the port property, leaving two independent vertices anticomplete to its edge. The two chosen edges joined by xy form an induced P4 (the only cross edge is xy). If the two used components are K2s, the unused components supply an independent set of size alpha(G)-2=t. If one used component is L and one K2, the unused components supply alpha(G)-4=t-2, and the two port vertices in L bring the total to t. In both cases those vertices are anticomplete to the path. (For t=1 only case 1 occurs; for t=2 the two-K2 case is absent.)

All toggles therefore create H. The construction has order 27+2(t-1)=2t+25 and proves the theorem, with a complementary construction for the joins.

At this order G is an isolated labeled vertex of the H-free flip graph, whereas the complete graph is a different H-free vertex. At any larger n, extend G by universal vertices (complete to everything, including one another). For the noncomplete H=P4+tK1, no vertex of H is universal, so the extension is H-free. Restriction of an H-free flip path to the original vertex set is an H-free flip walk with repeats allowed. It cannot connect G to a complete graph on that set. Thus the enlarged flip graph remains disconnected. The complementary statement follows by complementing all graphs.

## 5. Exact replay, scope and priority

The standalone [standard-library checker](../sims/gem_star_agent26.py) constructs J directly, enumerates all binom(27,5)=80,730 induced five-sets before any toggle and all 351 possible toggles (108 deletions and 243 additions), and verifies the clique, literal P4 and port properties. It recognizes the gem by degree multiset (2,2,3,3,4), which is exact since deleting the unique degree-four vertex leaves degree multiset (1,1,2,2), uniquely P4 among simple four-vertex graphs. Local run PASS. The unbounded conclusion for all t follows from the analytic component construction, not from finite testing.

The original open problems and scope are documented in [the dossier](../README.md) and [the source paper](https://doi.org/10.4153/S0008414X26102132), published online 24 March 2026. The existing literature on finite induced saturation includes Axenovich–Csikós, [arXiv:1803.06244](https://arxiv.org/abs/1803.06244), Dvorak, [DOI:10.37236/9579](https://doi.org/10.37236/9579), and the Bonamy et al. paper. Their finite classes and infinite P4-core theorem are credited, not assumed to establish this finite family. A targeted public search on 10 December for induced-saturated gem/co-gem and P4 plus isolated vertices found no exact prior construction of this form; the November 2026 Zhao–You–Zhang gem-saturation paper (DOI:10.1016/j.disc.2026.115270) concerns non-induced, addition-only saturation and is distinct. This is scoped priority evidence, not a proof of novelty. Independent review pending. We do not settle either unrestricted source problem, or claim a verified original increment.
