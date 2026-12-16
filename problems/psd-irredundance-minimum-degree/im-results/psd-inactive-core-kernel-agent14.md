# Flat-avoidance representatives and an inactive cyclic-core kernel

Agent14, 2026-12-04, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). Analytic companion, independent review and external priority pending. The unrestricted dual-rank FPT question is NOT claimed resolved. This gives a genuinely rank-FPT realization algorithm for residuals whose distinct inactive twin classes are independent, and isolates the rank of the remaining cyclic core as the sole exponent-bearing search.

## 1. Representation-free representatives for simultaneous flat avoidance

**Theorem 1.** Let N be an arbitrary rank-d matroid given by a rank or independence oracle, S a subset of its ground set, and k≥1. There is a deterministically computable R⊆S, of size at most 1+k+...+k^{kd}, such that for any at most k flats L_i of N,
S−∪L_i is nonempty iff R−∪L_i is nonempty.
The construction costs f(d,k) times a polynomial in the ground-set size and oracle cost. No field or matroid representation is needed.

Proof. Pad the target list to k using the loop flat (loops can be discarded in our applications). Start a search tree with k guessed partial flats all equal to cl_N(empty). At a node with partial flats F_i, if S−∪F_i is empty, stop. Otherwise choose any p in that difference, put p into R, and branch k ways, replacing F_i by cl_N(F_i+p) in branch i. On each branch the total flat rank strictly increases, and is at most kd. Thus there are at most the stated number of nodes. For target flats L_i with some s outside their union, follow a branch maintaining F_i⊆L_i. Whenever the sampled p is covered by the target flats, choose a containing L_i; closure preserves containment. A leaf cannot have exhausted S, because s is still outside the guessed union. Finite depth therefore forces a sampled p outside the target union. The reverse implication is immediate. If S contains loops and the target list is empty, also retain any element of S; otherwise every target flat contains the loops. QED.

The lemma is about **single-element avoidance of several flats**, not arbitrary p-set representative families (the latter have classical bounded-size theorems under linear representability assumptions). Compare Fomin et al., *Efficient Computation of Representative Families with Applications in Parameterized and Exact Algorithms*, DOI [10.1145/2886094](https://doi.org/10.1145/2886094). No priority claim is made for the elementary search-tree lemma itself.

In a PSD matroid graph with dual N, adjacency to a fixed nonisolated vertex y for a distinct vertex is exactly avoidance of the nonneighbor flat H_y=V−N_G[y]. For a fixed nonempty vertex set Q, adjacency of an outside vertex to at least one member of Q is avoidance of the flat intersection ∩_{y∈Q} H_y. Simultaneous required graph edges and rank-increase conditions therefore fit Theorem 1. Nonedges, or membership in a variable flat, are not covered by this argument.

## 2. Fixed selected pattern, fixed genuine cyclic domain

Work in the setting and exact obstruction criterion of [Agent3](psd-corank2-subdivision-agent3.md) and [the neighborhood theorem](psd-neighborhood-internal-agent14.md). Remove isolated vertices; N is loopless, its parallel classes are the true-twin classes of G. For fixed nonempty I⊆F, X=V(I), t=|X|−|I|, a witness is a cyclic A=X∪W with all I endpoints connected in G[A]−I and rank drop q=r(A)−r(W)≥t.

Define the **genuine cyclic core** of W as follows: simplify the restriction to W by taking one representative of each occupied parallel class, take the cyclic core of that simple restriction (all its noncoloops), and lift back to all vertices of W in those classes. Call this K, of rank h. K is cyclic; the other occupied classes, represented by B0, are independent over K. In particular parallel pairs alone do not contribute to h. The definition of K is independent of the choice of representatives. We call h the genuine-core rank.

**Theorem 2 (fixed-core replacement).** Given a witness with genuine cyclic core K, let Q be any cyclic subset of V−X containing K such that the representatives B0 of the remaining W classes and a rank-drop basis P⊆X of size q are independent over Q. Then there is a literal witness with inactive vertices contained in Q plus a pool of f(d,|X|) additional vertices. The pool is computable from N,G,X,Q alone in f(d,|X|)poly(n) time, without knowing B0,P or the witness. The new witness's genuine-core rank is at most r(Q).

Proof. Put h'=r(Q), b=|B0|. Enlarge the old residual to X∪Q∪W, which is cyclic, and retain all the old connecting paths. Its rank is h'+b+q: P+B0 is independent over Q by hypothesis, while P spans X modulo K+B0 and hence modulo Q+B0. Choose E extending Q+B0+P to a basis (equivalently extend any basis of Q plus B0+P); E lies outside X∪Q. Let B=B0∪E, with r(Q∪B)=h'+|B|=d−q.

Record for each original B0 position whether its W class had one vertex or at least two. E positions have no connectivity requirement. For every x∈X, cyclicity of the enlarged residual gives a subset P_x⊆X−x of size q with Q+B+P_x spanning rank d. For each B0 position b_i whose W class had a single vertex, the enlarged residual minus that vertex still has rank h'+b+q. Hence some P_i⊆X of size q+1 gives rank d for Q+(B−b_i)+P_i. The rank statements follow by greedy extension over X; the extra E elements extend every basis of the same original span. Fix these subsets of X as certificates. Include also Q+B+P of rank d. Use a fixed basis of Q in all these rank-d sets, so every stated rank-d test is exactly a basis test.

Choose S1=V−X−Q and S2⊆S1 consisting of vertices with at least two representatives of their class in S1. Construct Theorem 1 pools R1⊆S1 and R2⊆S2, with k=3|X|+4d+5 sufficient. Add one other class representative from S1 for every element of R2. This is possible for all doubled original positions: their classes are independent over Q and thus disjoint from Q. All these pools depend only on X and Q.

Replace the positions of B one at a time, keeping those labeled doubled in R2 and all others in R1. For a position, preserve every prescribed basis test which contains it by avoiding the flat spanned by the other elements of that basis. This preserves independence over Q and distinctness. For each B0 position, also preserve all its G-edges to X and to other B0 representatives from the original witness, and its adjacency to each connected component of Q that it originally touches. These are simultaneous avoidance of the flats described in Section 1. There are at most d components of Q, since each nonempty cyclic component has positive rank and anticomplete sets have additive rank. The total number of required flats is bounded by the chosen k. The current vertex satisfies them all, so the corresponding pool supplies a replacement. Preserve edges at both endpoints as the sequential replacements proceed. Distinctness from X,Q is automatic by the domain and independence; distinctness from other positions follows from the basis tests.

Write B' for the resulting set. Form A*=X∪Q∪B' and add a spare twin for every doubled B0 position. The chosen spare lies outside X,Q and all other basis positions (their classes are independent over Q). The resulting A* has rank d. Every x∈X is a noncoloop by its P_x basis; every single B0 position is a noncoloop by its P_i basis; every doubled pair is noncoloop because parallel; and Q is cyclic already. Pass to the cyclic core C of A*. It retains X,Q and all original B0 positions and their spare twins; only unnecessary extra E positions can disappear. Since P remains independent over Q+B', and the spare twins do not raise that rank, r(C)−r(C−X)≥q≥t.

Finally every old connecting path in G[A]−I survives at the component level: contract each connected component of Q, and identify all W representatives of each remaining twin class with its chosen representative. Twin vertices have identical external adjacency and form a clique, so this cannot destroy endpoint connectivity. Every edge between such classes or to X, and every attachment to a Q component, was preserved. Edges among X are unchanged; I has endpoints only in X. Hence the selected endpoints are still connected in G[C]−I. This gives a literal witness. Outside Q the chosen classes are independent over Q, so no nonparallel circuit can use one of them in the simplification of C−X; the genuine core lies in Q, of rank at most r(Q). QED.

This proof deliberately completes the auxiliary basis to full rank d; preserving just independence of a smaller basis would not suffice to guarantee all endpoint noncoloops. Nor is it enough to preserve a connector while ignoring its cyclicity: coloops can disappear from the cyclic core and destroy the detour.

## 3. Exact realization algorithms

**Corollary 3 (genuine-core rank parameter).** For fixed I, deciding existence of a witness of genuine-core rank at most h0 takes
f(d,|X|) n^{h0+O(1)} time.
In particular h0=0 gives an actual FPT algorithm in d+|X|, using no matroid representation. This includes W independent and the strictly broader class of W whose simplification is independent, with arbitrary multiplicities.

Proof. For every independent set D of size at most h0 in V−X, put Q equal to the cyclic core of cl_N(D)−X. Use Theorem 2's pools, and enumerate subsets of their bounded union. For each subset R' test Q∪X∪R' (or its cyclic core) with the literal criterion, insisting on the genuine-core rank bound. These computations use the original N and G. If a desired witness exists, take D a basis of its K. Since K is cyclic, spans cl_N(D), and is disjoint from X, the set cl_N(D)−X is itself cyclic: every element added to the spanning cyclic K lies in a circuit with a basis of K. Thus Q has rank h≤h0, contains K, and B0+P is independent over Q. Theorem 2 supplies the desired subset of the pools. The converse is by the literal witness test. When h0=0 the only Q is empty. QED.

**Corollary 4 (connected genuine core).** If a witness has nonempty connected K, there is an algorithm finding a literal witness in f(d,|X|)n^{min(h,d−h)+O(1)} time (given the search bound h), where h=r(K). This is a sufficient search class, not an exact rejection criterion for all witnesses. Combine Corollary 3 with the alternative enumeration: apply [the connected cyclic separation lemma](psd-neighborhood-internal-agent14.md#3-separating-a-connected-cyclic-residual-with-few-neighborhood-flats) to K and B0+P, independent over K. It yields L an intersection of at most |B0|+q≤d−h nonneighbor flats, with B0+P independent over L. Enumerate these intersections, take each connected component Q of the cyclic core of L−X, and apply Theorem 2. For the correct L one component contains K and B0+P stays independent over Q. Q can have greater rank than h, which is harmless for literal detection but is why this alternative is not an exact h-restricted decision. The better exponent is at most floor(d/2) for this witness class.

**Arbitrary-support consequence.** The [active kernel](psd-active-kernel-agent4.md) works with any marking cap depending only on d. For a globally inclusion-minimal bad support I, the [quadratic certificate](psd-linear-exponent-compression-agent2.md) bounds |X|≤K(d)=39d²+6d (the small witness's support must be I). If I has a witness with genuine-core rank zero, compress each W class to at most two vertices, preserving rank, cyclicity and endpoint connectivity. There are at most d such classes, so this witness has at most K(d)+2d vertices. Increase the active DFS marking cap accordingly. Transport the active vertices injectively preserving true-twin classes, all F and G edges, and ranks, as in the active-kernel proof. Then enumerate all candidate I on that bounded active kernel and apply Corollary 3 with h0=0. Early class/DFS obstructions remain literal; other detected witnesses are literal. Thus this recognizes every forbidden support having some globally minimal bad sub-support of the stated witness class in f(d)poly(n) time. For general F, absence of these witnesses is not yet a proof of admissibility.

In addition, all globally minimal internal-only obstructions can be found by the polynomial [neighborhood classification](psd-neighborhood-internal-agent14.md). In particular the following would suffice to settle full d-only FPT: every globally minimal forbidden support of a 2-connected PSD matroid base which uses a cross-class edge has a witness with genuine-core rank zero. Block locality would then reduce arbitrary bases to these blocks and internal obstructions. This is a **conjectural sufficiency gate**, not an established theorem. It is weaker than demanding a fully independent W, and is supported by the tests below.

## 4. Exact diagnostics and remaining obstruction

[Diagnostic](../sims/psd_rank_kernel_agent14.py), run with NetworkX alongside the previous script, explicitly builds the flat-avoidance search on two projective planes and tests every pair of flats. It uses literal PSD closure/exchange, exact rank tables, and inclusion-minimal bad support frontiers on biconnected graph-atlas graphs. For each minimal obstruction it chooses a smallest-genuine-core-rank witness, expands the fixed cyclic domain, and reconstructs the witness while deliberately changing every basis position whenever possible. The reconstruction test uses the full available vertex pool, not a practical benchmark of the very large theoretical parameter bound.

```
PG(2,7) points 57 sample 6 states 18 flat-pair tests 6786
PG(2,11) points 133 sample 6 states 18 flat-pair tests 36046
biconnected atlas: 47 positive bases, 1312 minimal obstructions,
  1311 genuine-core rank 0; 1 rank 2 (internal singleton)
  537 cross/mixed minimal obstructions, all rank 0
  289 changed basis positions, 210 changed residuals
30 fixed-seed true-twin expansions, frontier through 3:
  22 positive bases, 3893 minimal obstructions,
  3892 rank 0; 1 rank 2 (internal singleton)
  851 cross/mixed minimal obstructions, all rank 0
  454 changed basis positions, 334 changed residuals
50 fixed-seed random 1--3 single-edge subdivisions of atlas bases,
  frontier through 3: 24 positive distinct bases, 313 minimal obstructions,
  all rank 0; 276 cross/mixed; 173 changed positions, 38 changed residuals
PASS
```

The last subdivision experiment uses the same diagnostic with seed 30131 (see included loop). These are finite observations only. The need to preserve **membership** in a variable genuine cyclic flat (or prove such cores unnecessary for minimal mixed/cross-class witnesses) is the outstanding obstacle; singleton flat avoidance does not solve general p-set representative-family problems. There is no unrestricted FPT claim, no claim of a W[1]-hardness reduction, and no new counted original problem resolution.
