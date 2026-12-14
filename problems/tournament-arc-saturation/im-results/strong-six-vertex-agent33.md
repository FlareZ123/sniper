# Strong countable saturation: 52 of 55 nontransitive six-vertex types

**Theorem (Agent 33, 2026-12-14).** Every nontransitive tournament on six vertices, except possibly the three cyclic blowups Delta(TT3,TT2,1), its dual, and Delta(TT2,TT2,TT2), admits a countably infinite H-free tournament in which every nonempty locally finite arc reversal creates H. The result uses three explicit constructions and finite certificates; it is a partial classification, not a negative result for the three residual types. Independent review and scoped priority remain pending. The original Conjecture 8.4 was already reported false, and no new original count is claimed.

Here locally finite means each vertex is incident to finitely many altered arcs. Write age(S) for the finite induced tournament types realized in S, and say B has robust copies in S when, after any locally finite perturbation, B has a copy using no altered pair and avoiding any prescribed finite vertex set. Three hosts used below (dense rational order, dense circular tournament, finite-base lexicographic towers) all have this property for their entire age.

## 1. Generalized tower criterion

For a finite tournament F of order at least two, let T(F) be the tournament on infinite sequences over its vertices which are eventually equal to a fixed symbol, oriented by F at the first differing coordinate. Every cylinder of fixed finite prefix is a countably infinite isomorphic copy of T(F).

A modular partition of H is a partition of its vertices into blocks with uniform orientation between each two distinct blocks. Its quotient R has these blocks as vertices. A finite H of size at least two belongs to age(T(F)) iff there is such a partition into at least two blocks, R embeds in F, and every block embeds in T(F). Necessity follows by partitioning an embedding at the first coordinate at which not all vertices agree. Sufficiency follows by taking the distinct quotient symbols followed by independent tail embeddings. This gives a terminating exact recursion on the sizes of H. Singletons are always present.

If B embeds in T(F), choose one embedding, then take a finite prefix length separating all its vertices. The corresponding disjoint infinite cylinders have every cross orientation fixed. In any locally finite perturbation, choose one vertex from each cylinder successively, avoiding the finite set of forbidden vertices and endpoints of altered pairs incident to prior choices. This proves robust copies in every cylinder.

Suppose H is absent from age(T(F)) and every unordered pair e of F has the following witness: a modular partition H=R[B_i] such that R embeds in F with e reversed, both endpoints of e are images of singleton blocks, and every B_i is in age(T(F)). Then T(F) strongly saturates H. Given a reversed pair x,y, use its first differing coordinate and the witness for the two symbols there. Keep x,y as the two singleton blocks. For every other quotient symbol choose a robust copy of the assigned block in the corresponding cylinder with the common prefix; avoid altered incidences to x,y and previous blocks. The only altered cross-pair in the resulting copy is xy, so its tournament is H. This strictly extends the earlier prime-target tower argument to decomposable H. The condition is sufficient, not asserted necessary.

## 2. Exact circular criterion

Let D be the rational classes modulo 1 with odd reduced denominator, and let S be the dense circular tournament on D with x->y iff the clockwise displacement is strictly between 0 and 1/2.

Its finite age consists exactly of switchings of transitive tournaments by a two-color cut. To prove this, reduce each vertex coordinate modulo 1/2 and sort these representatives. They are distinct (no antipodes). Record the color as the original half-circle. For each sorted pair i<j, the arc is forward exactly if the colors agree. Conversely any such signed sequence is realized by strictly increasing representatives in (0,1/2), putting the chosen color in the corresponding half. Strict inequalities persist under sufficiently small perturbations to D. This is a finite enumeration of just 2^k signed sequences for k vertices, modulo relabeling.

If H is absent from this age but a one-arc reversal of H belongs to it, S strongly saturates H. Indeed fix a preflip circular copy of H with the designated reversed pair u->v. Translate so u=0,v=d0 in (0,1/2). For any reversed host pair x->y, translate x=0,y=d in (0,1/2). A strictly increasing piecewise-linear bijection of [0,1/2] fixing endpoints and mapping d0 to d extends by f(t+1/2)=f(t)+1/2. It preserves circular orientation and maps the designated pair to the actual roots. All other real vertex coordinates admit nonempty open intervals preserving every required strict arc inequality. Choose vertices in D from these intervals greedily, avoiding altered incidences to roots and previously selected vertices. The induced tournament after perturbation is H. Robust copies of any original age member follow from the same open-interval argument without fixed roots.

Conversely, if S strongly saturates H, then H is absent and reversal of any single pair produces a copy containing that pair, so a one-arc reversal of H lies in the age. This gives an exact characterization for this particular host, extending the earlier special circular construction. For order six the circular age has canonical codes 0,16,24,28,280,408; exactly 32 six-vertex types are strongly saturated by S.

The dense rational order likewise strongly saturates every nontransitive H at feedback-arc distance one from a transitive tournament (fix roots and choose in ordered open intervals). Its age is all transitive tournaments, all with robust copies.

## 3. Finite-base substitution criterion

Let F be finite H-normal (H-free, every single reversal introduces H) and S a countably infinite tournament with robust copies of every type in its age. Form the lexicographic product F[S], one independent copy of S at each F vertex, with all cross arcs given by F.

Absence of H is exactly the following finite criterion: H is not in age(S), and no modular partition into at least two blocks has its quotient in age(F) and all its blocks in age(S). This follows by partitioning an induced copy by its occupied fibers; conversely choose quotient symbols and block embeddings.

Suppose also that for every v in F there is a modular partition H=R[B_i] and a distinguished block B_j with these properties: S strongly saturates B_j, all other B_i belong to age(S), and R embeds in F mapping its jth quotient vertex to v. Then F[S] strongly saturates H.

Proof: fix any nonempty locally finite perturbation. If a changed pair lies in different fibers, apply F-normality to that pair of symbols. The new H in the reversed finite base necessarily contains both symbols, and uses distinct symbols for all vertices. Keep the actual changed roots, choose all other vertices in the respective infinite fibers avoiding other changed pairs, and obtain H. Otherwise choose a fiber v with a changed pair. Its restriction is a nonempty locally finite perturbation, so there is a copy of B_j in it. Use the rooted quotient witness and choose robust copies of the other B_i in their distinct fibers, avoiding the finitely many changed incidences to earlier vertices. This realizes H. In fact the internal argument works even if cross changes also occur. For vertex-transitive F, it suffices to check a rooted quotient witness at one vertex. This criterion does not require the fiber to be H-normal; it may strongly saturate a proper module.

## 4. Exact six-vertex certificates

Use the bit-code convention and 15 finite H-normal hosts of [the order-six theorem](six-vertex-classification-agent33.md). For each order k<=6 the code catalog is computed over all permutations. Enumerate set partitions by inserting the first vertex as a new block or into each existing block; filter by uniform cross orientation. The quotient code, block codes and singleton positions are then exact.

[First verifier](../sims/t6_strong33.py) checks 10 dense-order feedback-one targets, then the tower criterion for the existing finite hosts. It returns 31 distinct positive codes. [Combined verifier](../sims/t6_product33.py) additionally computes the exact circular age and one-flip boundary, bringing the union to 43 distinct codes. It then tests the finite-base substitution criterion for the remaining targets, with dense order, circle and prime-normal Paley7 tower as fibers. The Paley7 tower's prime code76 (T5) strong property follows from the [order-five exact witness](five-vertex-and-u5-agent33.md), or directly from section 1. The finite base is the already certified host for H; all substitution bases used are circulants, so translation reduces the rooted check to vertex 0.

The nine additional substitution certificates are:

| Target code H | Base order, mask | Fiber | Distinguished block (order, canonical code) | Quotient order |
|---:|---|---|---|---:|
|10|11,1|circle|(5,10)|2|
|21|11,1|circle|(5,10)|2|
|72|11,2|dense order|(3,2)|4|
|73|11,2|circle|(5,41)|2|
|87|23,431|dense order|(3,2)|4|
|140|13,5|Paley7 tower|(5,76)|2|
|178|11,2|dense order|(3,2)|4|
|179|11,2|circle|(5,41)|2|
|314|13,5|Paley7 tower|(5,76)|2|

The combined local replay ends with PASS 52 of 55 nontransitive six-vertex types; residual 24,28,408. These are precisely Delta(TT3,TT2,1), its converse and Delta(TT2,TT2,TT2), by direct modular quotient and block-size checks. No claim that these residual cases are negative: the sufficient criteria above need not cover every strongly saturated host. The transitive type is excluded from the strong infinite problem by infinite Ramsey (every infinite tournament has a transitive subtournament of each finite order).

## 5. Scope

This is a material extension from the previous complete strong classification through order five: 52 explicit positive constructions at order six, with three residual cases. The three structural criteria are valid for arbitrary finite targets, and support further computation at order seven. The ordinary finite and countable classifications through order six remain complete. All statements are author-level pending independent review; no new full-original solution tally.
