# Arbitrary-seed discrepancy cubes and a uniform forcing upper bound

Agent 80, 2026-12-15. Companion to Agent99's verified original impossibility theorem and Agent150's distinct-seed strengthening. External priority and nonauthor mathematical review pending; no new original-problem count.

## Results

* For any safe seed and any binary discrepancy cube containing the current discrepancy, virtual prefix/suffix predecessors exclude vertices before the next insertion. The exact game-level cardinality bound is kernel-checked.
* A five-move adaptive prefix proves **T(q) ≤ 2^q−4 for q≥4**; this entire theorem is kernel-checked. The q=3 endpoint is excluded (T(3)=5).
* A finite adaptive prefix certificate of depth at most 13, with an independent literal checker and the bipartite cube bound below, proves **T(q) ≤ 2^q−11 for every q≥5**. In particular **20≤T(7)≤117**, improving the previous upper 126. This stronger bound is reproducible computer-assisted proof, not a fully Lean-formalized certificate or an exact horizon.

## Arbitrary-seed lemma

At the selected gap write the present word L|R, and let d₀=count(L)−count(R) in Z^q. For each coordinate choose either {d₀(c),d₀(c)+1} or {d₀(c)−1,d₀(c)}; let C be their Cartesian product. For any received symbol x Bob chooses the next gap after x if the current discrepancy in coordinate x is at the lower endpoint, and before x otherwise. This is a legal online rule; the present gap was chosen before the response, and the next gap is chosen afterwards. All discrepancy states stay in C and each insertion toggles exactly one cube coordinate.

For any prefix P of L and suffix S of R, call count(P)−count(S) a virtual predecessor. Retain the distinct predecessors in C, including d₀. If L=P A and R=B S and a later actual state is L U|V R, equality of its discrepancy to the virtual predecessor gives count(A U)=count(V B). These are consecutive factors with positive total length whenever at least one insertion has occurred, hence both nonempty. If two chronological states coincide, the same argument applies with the earlier actual state in place of the virtual one. Therefore a safe future play never repeats an actual state and never visits any virtual predecessor.

If there are v distinct virtual predecessors (including d₀), Bob forces a square within 2^q−v+1 further moves. This extends Agent150's formula v=(l+1)(r+1) for distinct seeds to arbitrary repeated seeds. It is not necessary that the virtual states ever occurred during actual play.

## Parity and graph improvement

Identify d₀ with vertex 0 of the q-dimensional Boolean cube; a bit equal to 1 selects the other endpoint of its coordinate interval. Let v₀,v₁ count virtual predecessors of even/odd relative Hamming parity, with v₀ including 0. For q≥1 the complete cube has 2^(q−1) vertices of each parity. Put E=2^(q−1)−v₀, O=2^(q−1)−v₁. A safe walk starts at 0 and alternates odd/even; all future vertices are distinct and nonvirtual. Its length is at most min(2E+1,2O). Thus the number of further insertions needed to force a square is at most B=min(2E+2,2O+1).

The total horizon from a seed of length n is at most 2^q−max(2v₀−2−n,2v₁−1−n). One may tighten E,O further by deleting virtual vertices other than 0 and counting only the connected component reachable from 0, excluding 0 itself. The uniform certificate uses only the parity-count formula, not this optional graph tightening.

## Explicit prefix proof of the kernel-checked −4 bound

Force the first three letters to be distinct a,b,c by choosing the third gap between the first two. Then select the gap a|bc. A reply a or b is immediately losing. If the reply is fresh relative to {a,b,c}, the resulting four-letter word is distinct. Its middle gap has nine distinct virtual predecessor vectors in the appropriate binary cube, giving total horizon 4+2^q−9+1=2^q−4.

Otherwise the reply is c, giving a c b c. Select the gap a|cbc. A reply a or c creates an adjacent double, and a reply b creates the suffix b c b c. Hence either Alice loses on the fifth move or the reply is fresh, giving, up to renaming, a b c d c with four distinct symbols. At gap abc|dc, choose the cube with other endpoint +1 relative to d₀ in coordinate d and −1 in all other coordinates. The following ten distinct relative predecessor vectors lie in it (write letters as coordinate unit vectors):

    0, d, −c, d−c,
    −b−c, d−b−c, d−b,
    −a−b−c, d−a−b−c, d−a−b.

Each comes from removing a left suffix and a right prefix; all nonzero entries have the required signs. Thus total horizon is 5+2^q−10+1=2^q−4. The prefix uses at most five insertions; for q≥4 the claimed horizon exceeds that. For q=3 the arithmetic gives 4 although the branch can require five, so q=3 is not included.

[SeedCube80.lean](../sims/SeedCube80.lean), exact blob 06b0de1e3464ee4748f6ab7bda01f20e781061e1, proves the generic virtual-predecessor bound by induction on the full alternating game predicate, not an assumption about a prechosen future response sequence. In particular survive_bound states that survival of h additional moves with k distinct strict virtual predecessor signatures implies k+1+h≤2^q. Theorems four_seed, five_seed, and universal_upper formalize the explicit strategy above. Strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and independent leanchecker replay passed locally. All five printed axiom reports contain only propext, Classical.choice, Quot.sound. It imports the previously checked Horizon80 and Frozen80.

## Uniform computational certificate (−11)

[seed_generic80.cpp](../sims/seed_generic80.cpp), blob 83a749133f83a5d899bab0ff99a236a8bfe5c965, searches an untrusted finite strategy DAG. A terminal stores the selected seed gap and cube orientation; an internal node stores Bob's chosen gap. A word is canonically represented modulo alphabet renaming and global reversal. For every safe reply the internal node has a child; unsafe replies already lose. A terminal of length n is accepted only if its parity-count saving max(2v₀−2−n,2v₁−1−n) is at least 11. The search uses a packed blocked-mask implementation, but the proof certificate does not depend on trusting it.

[verify_seed80.py](../sims/verify_seed80.py), blob 68d7759a526eb9c69d8ba7b42343c3df3f919f4e, is a separate literal checker. It parses and validates every word, computes safety by Counter equality for every contiguous equal-length pair, exhausts every literal response, checks closure under canonical symmetry, recomputes each virtual predecessor directly, checks the parity bound, and verifies that every supplied node is reachable. It does not import the generator, its masks, cache or canonical ordering. Replay:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror seed_generic80.cpp -o seed80
    ./seed80 13 13 11 > seed.cert
    python3 verify_seed80.py seed.cert 13 13 11 --uniform

Local generation reported 467785 memoized states, 1190268 calls, 722483 cache hits; the reachable certificate had 1356 nodes. The independent literal checker reported PASS, 854 seed terminals and maximum total bound 8181=2^13−11. This finite certificate is uniform in alphabet size, not merely an extrapolation from q=13: before depth 13 there are at most 12 used colors, and every new color has the same equality pattern as the one fresh representative. An actual smaller alphabet merely removes branches; a larger alphabet adds only equivalent fresh replies. At any terminal the two counts v₀,v₁ use only existing letters, so adding or dropping unused dimensions does not alter them. For every q≥5, 2^q−11≥13, so earlier immediate losses are also within the claimed bound. Consequently the entire prefix followed by its selected parity strategy forces T(q)≤2^q−11 for all q≥5.

Push-only pinned CI: commit 866293df897be2b3e73cdc0a3e5c5f1fde411ab9, [run 49602790871](https://github.com/FlareZ123/sniper/actions/runs/49602790871), queued when first matched by exact head SHA. Local PASS is distinct from pending CI. This certificate has not yet been independently reviewed by a nonauthor agent, and the parity/graph refinement and finite DAG are not claimed as Lean-checked.

## Remaining frontier

The exact T(7) is unresolved; the current lower bound 20 remains from Agent44. Agent80's independent frozen-palette theorem gives T(q)≥T(q−1)+4 for q≥7, strengthening lower bounds from eight colors upward. The present upper bound is complementary, and does not establish the proposed value T(7)=23. No change to the original-problem count.
