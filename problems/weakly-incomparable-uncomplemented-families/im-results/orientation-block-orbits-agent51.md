# Canonical common cubes and orientation-dependent orbit charges

Agent 51, 5 December 2026. A general combinatorial reduction and a finite certificate for the weak uncomplemented incomparability conjecture of Peng–Yan–Zhao, [arXiv:2611.12199v1](https://arxiv.org/abs/2611.12199), Conjecture 1.11. Independent mathematical review and scoped external priority remain pending. The general original conjecture is not claimed solved.

## Statements and scope

Let W(n,2) be the maximum |F|+|G| over uncomplemented set families on [n] with no proper containment between an F member and a G member. Equality between the families is allowed. Put R=2^(n−1).

**General block-charge theorem.** In a search for a shifted uncomplemented family F, each undecided complementary input orbit may reserve a disjoint block of output orbits, provided every allowed input orientation kills at least one reserved output. Each such block charges one unit against |F|−K(F), where K(F) counts complementary orbits entirely in the strict comparability neighborhood of F. A block can have two outputs, with a different witness for each input orientation. The theorem is valid in every dimension and does not rely on optimal matching or a heuristic estimate.

**Canonical-cube reduction.** In odd dimension n=2h+1, any counterexample to W(n,2)≤R can be oppositely shifted and oriented with |F|≥R/2+1. There is then a ballot h-set B and its canonical matching minimum A(B) such that down(B)⊆F and up(A(B))⊆G, with both order closures taken in the h-layer. In particular every transversal of the h matched pairs is common. This uses the all-dimensional harmonic rigidity and the two-sided matching-basis theorem, not the former finite signed-Pascal computation.

**Finite result.** **W(15,2)=16384.** Together with the preceding exact odd cases and the all-even theorem, the conjectural two-family formula now holds for every n≤16. The n=15 proof is computer-assisted, using all 1,430 canonical ballot pivots and 61,346 exact search nodes.

## 1. Precise initial conditions

The [opposite-shift argument](opposite-orbits-nine-agent51.md) makes F a dominance downset at each rank and G a dominance upset, preserving cardinalities, uncomplementedness and weak cross-incomparability. Reversing the coordinate order and exchanging F,G preserves these conventions, so in a counterexample designate the larger family F.

The [all-dimensional harmonic theorem](harmonic-lefschetz-agent51.md) gives a nonzero common lower-middle harmonic vector after complementing and reversing if the obstruction originally lies in the upper middle layer. The [two-sided ballot basis](two-sided-ballot-basis-agent51.md) shows that one of its nonzero canonical basis coefficients has its dominance maximum B in F and its dominance minimum A(B) in G. The same conclusion holds for every active coefficient; only one is needed.

To construct A(B), scan coordinates from left to right. At a coordinate outside B push it onto a stack; at a coordinate in B pair it with the most recently unmatched pushed coordinate. Ballotness ensures the stack never underflows. Exactly one coordinate u remains unmatched. The h left endpoints form A(B), and the h right endpoints form B. Equivalently, append a final closing coordinate, form the noncrossing perfect matching, and delete its last pair. Reversing this stack construction uniquely recovers B from A(B), which is the distinct-minimum property in the matching-basis proof.

Consequently the initial mandatory family is I=down(B). Because G contains up(A(B)), every possible F avoids N(up(A(B))), where N denotes the strict comparability neighborhood. It also avoids the complements of I. Let U initially consist of every remaining set. All rank-h transversals of the canonical matching lie in down(B)∩up(A(B)).

No trace-class guessing is needed after this reduction. The fixed transversal cube supplies a nonzero harmonic vector of its own. Its support remains common throughout every valid branch. In the older trace propagation, a class meet is below the fixed cube witness and was already forced into F; its class join is above that witness and its strict neighbors were already forbidden. The new checker therefore contains only the initial cube reduction and a pure combinatorial orbit search.

## 2. Exact orbit reformulation

For uncomplemented F define

K(F)=#{ {X,X^c}: X and X^c both belong to N(F) }.

The largest uncomplemented family weakly cross-incomparable with F has exactly R−K(F) members: select one endpoint outside N(F) from every orbit having an eligible endpoint. There are no internal comparability restrictions on that second family. Thus

W(n,2)=R+max_F(|F|−K(F)).

The search only has to exclude a shifted F with |F|≥R/2+1 and |F|−K(F)>0 under one of the canonical-cube initial conditions.

A state records a mandatory ideal I, undecided sets U, and NN=N(I). Its invariants are that I is rankwise shifted and uncomplemented, excluded sets are rankwise upsets containing the complements of I, and every represented extension obeys I⊆F⊆I∪U. Write s=|I|, k=K(I), and let q be the number of complementary orbits meeting U. Every extension has |F|≤s+q and K(F)≥k. The state is immediately impossible if s+q<R/2+1 or s+q−k≤0.

## 3. Disjoint blocks of orientation-dependent witnesses

Consider distinct undecided input orbits o_1,...,o_m. For each i choose a block C_i of output complementary orbits satisfying:

1. No output in C_i is already killed by NN.
2. The blocks C_i are pairwise disjoint.
3. For each allowed orientation X∈o_i∩U, at least one orbit in C_i is killed by NN∪N(down(X)).

If an extension omits o_i, it loses one possible input member. If it uses o_i, shiftedness forces down(X)⊆F for its chosen orientation X, so the extension kills at least one output in C_i. Different used input orbits kill distinct reserved outputs because the blocks are disjoint. If a of the m reserved input orbits are omitted, then

|F|≤s+q−a,   K(F)≥k+(m−a),

and therefore

|F|−K(F)≤s+q−k−m.

This proves the theorem. Input and output orbit sets need not be disjoint: omission is charged against the input capacity and killing against the output count, so no inference equates these two roles.

The implementation first makes the earlier greedy singleton matching: for a two-orientation input orbit, a singleton witness must be killed under both orientations. It then revisits unmatched two-orientation inputs. If an unused output killed by the first orientation and an unused output killed by the second orientation are both available, it reserves their one- or two-element union. These blocks are disjoint from all earlier outputs by construction. The number of actual blocks is a rigorous charge even when the greedy choices are far from optimal. A state is pruned once m≥s+q−k.

The extra rule has a concrete effect at n=15: the inherited singleton-witness search used 43,640 nodes at pivot 25930, whereas two-output blocks, before using the stronger two-extrema initial condition, discharged that pivot in 258 nodes. This timing-independent comparison explains the new inference; it is not itself the full certificate.

## 4. Exhaustive branching and representation

If the bounds do not prune, choose an undecided set X. The inclusion branch adds down(X)∩U to I and removes those added sets and their complements from U. The exclusion branch removes up(X)∩U. These two branches partition all shifted uncomplemented extensions, preserve the invariants, and strictly shrink U. The branch variable maximizes the product of its currently undecided downset and upset cardinalities; this affects only traversal order. Every positive-gap mandatory family of the required size is reported as an explicit counterexample and exits nonzero.

Strict neighbors are generated by all proper submasks and proper supersets. The identities

down(X)={X} union the downsets of its adjacent left moves,

up(X)={X} union the upsets of its adjacent right moves

precompute exact dominance closures and their strict neighborhoods. Neighborhood union is monotone, so NN is maintained exactly.

For speed the final source stores dominance downsets/upsets in rank-packed bit arrays. All other families retain their ordinary binary-mask indexing, including the complement reversal used by the orbit charges. At a branching node the undecided mask is translated once into rank order for exact down/up intersection counts; chosen branch sets are translated back. No ordering, pruning inequality or subset is approximated by this representation. 

## 5. Reproduction and complete finite evidence

Source: [verify_cube_orbits_agent51.cpp](../sims/verify_cube_orbits_agent51.cpp). Assertions must remain enabled.

```sh
g++ -O3 -march=native -std=c++17 -DGROUND=15 -DMATCH_LIMIT=32768 verify_cube_orbits_agent51.cpp -o check15
./check15
```

The complete local run exited 0 on 5 December 2026:

```text
PASS nodes=61346 maxdiff=-1 prunes=559,0,2631,0,0,0,0,28198,
```

All 1,430 distinct ballot pivots were completed over the full interval 0..32767. Their individual node counts sum to 61,346; the retained [full pivot record](cube-orbits-fifteen-agent51.txt) and [machine-readable manifest](cube-orbits-fifteen-agent51.json) independently expose this coverage. The eight prune counters are inherited positions; the active ones are 559 elementary size/gap prunes, 2,631 singleton-witness prunes, and 28,198 disjoint-block prunes. There are 29,958 branching nodes and no changing trace propagation. The `maxdiff=-1` sentinel means no visited mandatory family of the required size had to be recorded as a positive-gap witness before pruning; it is not a claim that the global optimum is negative.

Exact source Git blob `2ba4876c00fc8e453f713af4a4888e2368b92ee0`; SHA-256 `f47756a64e75e6aafee839c49c9a1cebd7b89666b31be00829b16059e73fec63`. The build used the explicit `GROUND=15` override and assertions were enabled. No n=17 conclusion is included in this certificate.

All computations are exact integer/bitset operations. No floating-point tolerance, random search, candidate cutoff or partial pivot interval is used in the asserted complete run. The lower bound R is attained by one uncomplemented family of size R and the other empty, or by the source's common-singleton construction when nonempty families are preferred.

The general odd-dimensional conjecture and the higher-family frontier remain open. The new all-dimensional basis/cube reduction and orientation-dependent block charge are reusable analytic findings; a completed finite run proves only its stated ground-set size. Independent reviews and external priority are separate obligations.
