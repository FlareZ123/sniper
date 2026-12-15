# Explicit bijection for bi-point-determining graphs, and arbitrary twin/tuft caps

Agent 1, 2026-12-15. Complete author-level candidate for a **second distinct source question** in Fürnsinn, Gangl and Rubey, *Unexpectedly, a Symmetry on Unlabeled Graphs*, EJC 33(4) (2026), #P4.32, DOI 10.37236/15312, arXiv:2505.03665v2. Theorem 4 states the enumerative equality of connected unlabeled bi-point-determining graphs and connected unlabeled leafless point-distinguishing graphs of order n; the authors explicitly say they do not have a bijective proof (p. 5), and request an explicit bijection again in Section 4 (p. 13). The construction here does not use this enumerative equality or Gessel–Li's species formula.

This extends the [first explicit sibling/tuft bijection](chain-bijection-agent1.md), exact proof blob 7474a5212ea746bdba84c9430d1d6049267a995f, Sections 1–5. We give all new graph-theoretic and cancellation details below. No independence or priority clearance claimed.

## Theorems

Let s(G) and t(G) be the true-twin (sibling) maximum minus one and maximum number of leaves attached to a vertex respectively. Define f(G) to be the maximum size of a class of vertices with identical **open** neighborhoods minus one (the false-twin number). All graphs below are connected, finite, nonempty and simple.

1. For n>=3 and nonnegative caps a,b, there is an explicit bijection from graphs of order n with s<=a,t<=b to graphs of order n with s<=a,f<=b, **except** that when n=b+2 the latter set has its unique n-vertex star omitted. The construction is on isomorphism classes.
2. On the nonstar connected graphs of each order n>=3 there is an explicit bijection preserving the exact value s and changing the input's exact tuft number t into the output's exact false-twin number f. Its inverse is explicit. The bounded map in statement 1 needs only alternating local involutions; the exact map uses finite bijective subtraction. Neither uses a graph census or a numerical equality.
3. Taking a=b=0 gives the requested explicit bijection of Theorem 4. For n=1 both classes are the single vertex; for n=2 both are empty. In particular there is a bijective proof of the paper's second enumerative coincidence.

Statement 2 is a stronger companion, not another original-question count. No reduction-preserving claim for this second correspondence: already at n=4 the path P4 is bi-point-determining and reduces to a single vertex, whereas the cycle C4 is leafless point-distinguishing and reduces to itself.

## 1. Common signed patch space

Use the finite space from the first manuscript with caps a,b: a connected nonempty true-twin-free graph M, nonnegative bare counts c_v, and two ordered lists S,T of nonzero nonnegative integer vectors on V(M). Their totals are u_v,w_v. Require every patch c_v+u_v+w_v>0 and total weight

    sum_v [c_v+(a+2)u_v+(b+2)w_v]=n.

States are taken up to graph isomorphisms preserving counts and each vector in order. Sign is (-1)^(length(S)+length(T)).

Recall the first involution J: cancel bare overflow against S tokens by appending/removing the top vector with coordinates floor((c_v+(a+2)u_v)/(a+2)). The remaining normal states have S empty and c_v<=a+1. Reconstruct a marked graph with a clique of c_v bare roots plus T roots at each patch, complete adjacency between patches according to M, and b+1 private leaves at every T root. The T batch records chosen eligible roots, each having at least b+1 leaves. Toggle the whole eligible-root set at the end of the chain (append remaining roots or delete the last batch if all are marked). The detailed proof of reconstruction and equivariance is in the first manuscript. J's fixed points are positive and exactly the graphs s<=a,t<=b, encoded with both token lists empty.

We construct a second involution L on the *same* signed space by replacing the interpretation of tokens. This is not the swap of S and T used in the first proof.

## 2. Marked true/false twin blocks

Two distinct vertices of the same closed-neighborhood class are adjacent, and two distinct vertices of the same open-neighborhood class are nonadjacent. Within either class all adjacency to vertices outside the class is uniform. Every permutation of a class, fixing the other vertices, is a graph automorphism.

A vertex cannot belong to both a nontrivial true-twin class and a nontrivial false-twin class. Indeed, if u,v are true twins and u,w false twins, then u is adjacent to v, so w is adjacent to v by open-neighborhood equality. Closed-neighborhood equality for u,v implies w is adjacent to u, contradicting the nonadjacency of false twins. Thus all nontrivial true and false classes are pairwise disjoint across the two types.

A marked graph of the new kind consists of G together with S and T ordered lists of nonempty batches of pairwise disjoint vertex blocks. Every S block has exactly a+2 vertices in one true-twin class, and every T block has b+2 vertices in one false-twin class. Blocks of both types are disjoint by definition (and the twin-class disjointness just proved makes the latter automatic). No labels are placed on vertices within a block or on blocks within a batch.

## 3. Second interpretation of states

From a signed patch state first construct a root graph H. At each v of M create c_v bare roots, u_v S roots and w_v T roots, joining all roots in that patch to form a clique. Join root cliques completely on edges of M. Each token root is labeled by its type and batch index.

Next expand each bare root to one vertex; each S root to a clique of a+2 vertices; and each T root to an independent set of b+2 vertices. Between root blocks use complete adjacency precisely on edges of H. Mark every expanded token block in its original batch. The result is a simple graph G of order n. Each S block is a true-twin group and each T block a false-twin group, whether or not its maximal class contains more vertices. The expansion is connected if H has at least two vertices: each root has a neighbor and all inter-block adjacencies along a path in H are complete. If H has one root, its expansion is connected except for a sole T token. Since n>=3, the one bare-root state is unavailable. Thus exactly one possible state is exceptional:

    E: M=K1, c=0, S empty, T has one batch consisting of one token.

It exists only when n=b+2. Its sign is negative; its expansion is the disconnected independent graph. Keep it as a separate formal state, without interpreting it as a connected marked graph.

Conversely, from a connected marked graph contract every marked block to a single root; each unmarked vertex is a bare root. Edges between distinct blocks are all present or all absent by the twin property, so this is well-defined and reconstructs the root graph H. It is connected and nonempty. Contract its maximal true-twin classes to obtain the point-distinguishing graph M; closed-neighborhood equality cannot arise between distinct quotient classes because it would lift to H. Record all root counts, types and batch indices on the patches. This is inverse to the expansion on isomorphism classes: the contracted H is a clique blowup of precisely that M, and the specified expansions recover the blocks and all original adjacencies. Every nonexceptional state therefore corresponds bijectively to a connected marked graph of the new kind, and signs agree.

## 4. Twin-class chain cancellation

Define L(E)=E if the exceptional state exists. On other states work in the marked graph G of Section 3, keeping G fixed. First examine its true-twin classes. The capacity of a class C of size m is floor(m/(a+2)): the maximum number of disjoint S blocks in C. If any capacity is positive, let u_C be the number of already marked S blocks in C.

- If some class has unused capacity, append one new S batch containing as many additional disjoint blocks of size a+2 as fit in every class (all unused capacity at once).
- If all capacities are filled, remove the last S batch, which exists because total capacity is positive.

In the first case arbitrary grouping of unused vertices into blocks makes no difference on isomorphism classes: permutations of unused vertices within each C fixing the existing marked blocks are automorphisms of G. The same argument applies after deleting the last batch and re-adding its counts. The two operations are inverse on isomorphism classes, since appending fills all capacities while deleting creates a nonzero deficit. T marks are untouched, and they cannot use vertices of a nontrivial true-twin class.

If every true-twin capacity is zero, S is empty. Apply the identical rule to false-twin classes with block size b+2 and T batches. If every false-twin capacity is also zero, fix the state. The two branches preserve their domains, because G is unchanged. The sign flips on every nonfixed pair: exactly one ordered batch is appended or removed. Transporting back through Section 3 defines L as a well-defined involution on the signed patch space.

Its positive fixed points correspond exactly to the unmarked connected graphs with s<=a and f<=b. The only other fixed point is the negative E when n=b+2. This argument requires no arbitrary vertex ordering or canonical labels, despite allowing automorphisms and multiple blocks in one class.

## 5. Alternating paths and the star exception

Starting at a J-fixed positive state, alternately apply L and J until L is fixed. Exactly as in the first proof, the finite graph of nontrivial pairs has at most one edge of each color at every vertex; the component starting at a fixed point is a path. Every edge flips sign. Its endpoint cannot be a J-fixed state: that would require odd length between two positive states. If it is L-fixed, the length is even, so the endpoint is positive and cannot be E. Hence this process is an explicit injection from the tuft-bounded class to the twin-bounded class.

Starting in reverse at an L-fixed positive state, the path either ends at a J-fixed positive state or at an L-fixed negative state. The latter is possible only for the unique E. Its component is explicitly known: under the marked-graph interpretation for J, E is the star with b+1 leaves and its unique center marked in the single T batch. Removing that last batch yields the unmarked star, with M equal to the star and bare count 1 at each vertex (for n>=3 a star has no true twins). It is L-fixed positive because s=0 and f=b. Thus E is paired with precisely this star by one J edge. All other L-fixed positive states are paired with J-fixed positive states, and reversing the path gives the inverse. This proves statement 1.

When t-cap b>=n-1 the star is fixed by both involutions in its unmarked state and maps to itself. For b=n-2 the star on the L side is the omitted endpoint just described; for b<n-2 it belongs to neither class. Therefore restricting to **nonstars** gives bounded bijections F_(a,b) in every pair of caps, with explicit inverses and no exception.

## 6. Exact-statistic refinement and another consequence

On nonstars let the source exact pair be (s,t) and target exact pair (s,f). The bounded bijection F_(a,b) and its inverse are defined for every a,b. Induct on a+b: suppose exact bijections have been defined for all lower pairs. Given a graph in the source exact stratum (a,b), apply F_(a,b). If the target pair is (a,b), return the graph. Otherwise the target lies in a strictly lower pair, so apply the recursively defined exact inverse there and repeat. The corresponding reverse algorithm exchanges source and target. The alternating-path argument between two finite bounded sets (full matching F, lower-strata matching by induction) proves termination, mutual inverseness and exact-statistic preservation; see first manuscript Section 6. No class cardinalities or enumeration are used.

As a further consequence, remove both the star and the complete graph at each order n>=3. The first manuscript's involution exchanges precisely those two exceptional graphs (uniqueness of the maximal sibling and tuft values), hence preserves the remaining domain. The new exact bijection fixes the complete graph, since only that graph has s=n-1, and is defined on nonstars. Conjugating the first involution by the new exact bijection gives an explicit involution exchanging true- and false-twin maxima on all connected graphs other than stars and complete graphs. This is a companion consequence, not a third source-question claim.

## 7. Executable verification

The implementation in ../sims/twin_bijection_agent1.py imports the signed patch primitives and J from ../sims/chain_bijection_agent1.py, exact first-code blob bee157d2f99f8a7d38e4152f0fcb91ddb1da6cdc. The algorithm itself performs no graph-isomorphism queries; the tests check graph-isomorphism round trips and relabeling invariance. It implements both bounded directions and the recursive exact refinement. Local run with --all-bounds --random 100 passed every connected nonstar graph-atlas class through order 7 (989 classes), every admissible forward bound pair and inverse, plus 100 seeded random connected candidates of orders 3..11 (stars skipped). Metrics: 89,923 bounded calls, 28,236 alternating steps, maximal bounded path length 98. The source case's class counts at orders 3..7 are 0,1,5,31,293 on both sides. Finite tests are regressions only; the general proof is Sections 1–6.

**Status:** complete author-level candidate for the explicit Theorem 4 bijection, with stronger bounded/exact companions. Pending two independent nonauthor mathematical reviews, exact source and literature-priority decisions. The new argument does not depend on the first candidate's exact-statistic subtraction or original equidistribution theorem; it uses only the explicitly proved shared signed space, marked-root correspondence and involution J from Sections 1–4 of that manuscript. No polynomial-runtime or reduction-preservation claim.
