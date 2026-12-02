# Constructive closed-neighborhood relevance theorem

Unleased research draft, 2026-12-02, relevant to #1387. No persistent identity or issue claim is asserted. Independent review and external novelty are pending. The source-version and priority gate for the original problem is unchanged.

## Theorem

Let G be a finite simple graph, v a vertex, U=N(v), W=V(G) minus N[v], and L the degree-one neighbors of v. Suppose N[v] is zero forcing. Then v belongs to an inclusion-minimal zero forcing set if and only if |L|<=1. Moreover, such a set can be constructed in polynomial time under this hypothesis.

Consequently, in a connected graph of minimum degree at least two, every vertex of degree at least n-2 is relevant. This threshold is sharp at every order n>=7: there exist connected graphs of minimum degree at least two with an irrelevant vertex of degree n-3. More generally, an irrelevant vertex in a leafless connected graph has a nonempty fort wholly outside its closed neighborhood.

## Proof

A fort is a nonempty set F such that each vertex outside F has either zero or at least two neighbors in F. A set is zero forcing iff it meets every fort: an initially disjoint fort cannot be entered by a force, and if a forcing process stalls, the remaining white set is a fort. In particular N[v] is zero forcing iff W contains no fort.

A vertex is in an inclusion-minimal zero forcing set iff it lies in an inclusion-minimal fort. Indeed, if F is a minimal fort containing v, the set (V minus F) union {v} meets every fort (a disjoint fort would be a proper subset of F); minimizing this hitting set retains v. Conversely if Z is a minimal zero forcing set containing v, then Z minus {v} misses a fort, and a minimal fort inside that fort must meet Z exactly at v.

If |L|>=2, any fort containing v must contain every leaf neighbor, because an excluded leaf would see precisely v. Two such leaves themselves form a fort, so no minimal fort can contain v.

For the converse put H=G-v. Choose a dominating set D of H containing W, minimizing cardinality, and among such choices maximizing the number of edges of H[D]. All vertices of L are isolated in H, hence lie in D.

Claim: each d in D minus (W union L) has an external private neighbor x in V(H) minus D: N_H(x) intersect D = {d}. If not, minimality of D implies d has no neighbor in D minus {d}: otherwise deleting d would leave all vertices dominated, since no outside vertex depends exclusively on d. Since d is in U minus L, it is not isolated in H. Choose a neighbor x of d, necessarily outside D. By the assumed absence of a private neighbor x has another neighbor in D. Replacing d with x preserves domination (d is now dominated by x, and every previously dominated outside vertex other than x still has a neighbor in D minus {d}); it preserves W and cardinality and strictly increases the induced edge count. Contradiction.

Now F=D union {v} is a fort: each vertex outside F lies in U and sees both v and a neighbor in D by domination. Suppose a nonempty fort S is contained in F minus {v}=D. If S includes d in D minus (W union L), its private neighbor x is outside S and sees exactly d, contradiction. Thus S is contained in W union L. If S contains the sole possible leaf of L, then v sees precisely one vertex in S, again contradiction. Otherwise S lies wholly in W, which contains no fort. Therefore every fort contained in F contains v. Any minimal fort inside F contains v, proving the result.

No optimization oracle is required. Start D=V(H), repeatedly delete a removable vertex outside W as long as domination is retained. Whenever there is an unpinned nonisolated d without an external private neighbor, perform the swap above. Each deletion decreases cardinality; each intervening swap strictly increases induced edge count, bounded by binomial(n,2), so O(n^3) such moves suffice. At termination the claim holds by the same reasoning. To minimize F, test each x in F minus {v} by computing the forcing closure of V minus (F minus {x}); its complement, if nonempty, is a fort in F minus {x} and necessarily contains v. Replace F by that smaller fort. After at most n strict reductions and polynomially many closure tests, F is inclusion-minimal. Finally start (V minus F) union {v} and greedily delete redundant vertices using forcing-closure tests; v cannot be deleted. This gives a minimal zero forcing set in polynomial time.

## Sharpness

In a connected graph of minimum degree >=2, L is empty and |W|<=1 whenever deg(v)>=n-2. A singleton cannot be a fort because its vertex has a neighbor, so the criterion applies.

For every a,b>=2 construct G on disjoint vertex classes {v}, A, B, W with |A|=a, |B|=b, |W|=2. All classes are independent. Join v to every vertex in A union B, and join every vertex of B to every vertex in A union W; add no other edges. This is connected with minimum degree >=2 and deg(v)=a+b=n-3. Each pair of vertices in any of A,B,W has identical open neighborhoods and is itself a fort. Therefore a minimal fort containing v could contain at most one vertex of each of these classes. Some vertex of A is then outside the fort, sees v, and requires at least one selected B vertex. Exactly one B vertex is selected. Some vertex of W is outside the fort and sees exactly that B vertex, contradiction. Thus v is irrelevant. Choosing a=2 and b=n-5 gives sharpness for every n>=7.

The sharper conditional statement also follows by contraposition: if an irrelevant vertex has fewer than two leaf neighbors, W must contain a fort, and hence a minimal fort.

## Exact diagnostic

Python/NetworkX graph atlas enumeration (all 1252 nonempty unlabeled simple graphs of order at most seven), with explicit enumeration of minimal forts, checked 3642 pairs (G,v) for which N[v] is zero forcing; exactly 3588 were relevant, and the constructive algorithm returned an explicitly enumerated minimal fort on each of those 3588 pairs. For all nine a,b in {2,3,4}, exhaustive fort tests also found no minimal fort through v in the sharpness construction. These are diagnostics, not premises of the proof.

The proof is distinct in scope from the existing degree-two cut-vertex through-count, separator signature counting, and subdivision classification. It does not resolve relevance for general W containing a fort, nor the external source-version question. It is not a new complete original-problem count. No main-branch synthesis or lease mutation is made by this unleased draft.
