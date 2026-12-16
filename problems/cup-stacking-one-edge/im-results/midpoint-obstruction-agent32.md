# A midpoint obstruction to one-edge destruction of every stacking target

Agent32, 10 December 2026. Partial result for GMMV §6, not a resolution of the original question.

Let G be a finite connected simple graph, and H=G+ab for one nonedge ab. Write D=d_G and E=d_H. Suppose G is stackable at every target. Let t be a midpoint vertex on a shortest old a–b path, so D(a,t)+D(b,t)=D(a,b) and their difference in absolute value is at most one.

**Theorem.** If ecc_H(t)≤3, then H is t-stackable. If ecc_H(t)≤4 and D(a,b)≥3, then H is t-stackable. In particular a one-edge transition from stackable to strongly non-stackable requires diam(H)≥4, and if diam(H)=4 it requires D(a,b)=2.

## Proof

A shortest H path can use ab at most once. Conversely, concatenating old shortest paths and the added edge gives a walk, so the exact distance is
E(x,y)=min(D(x,y),D(x,a)+1+D(b,y),D(x,b)+1+D(a,y)).
Balance and the triangle inequality imply D(x,t)≤D(x,a)+D(a,t)≤D(x,a)+1+D(b,t), and similarly through b. Consequently E(x,t)=D(x,t) for every x.

Take a successful old stacking at t. Each final arrival at t brings a disjoint group of original labels gathered at a root z, whose group size equals D(z,t). The internal assembly may be represented by a binary merge tree: the singleton leaves are original labels; each internal merge has a source subpile whose size equals its old distance to the destination subpile. Distinct original-label supports imply that all intermediate sources and destinations are valid occupied vertices. In a group of size k, internal moves have size at most k−1. If an internal move has size k−1, it is the last internal merge: its destination is the root z and initially consists of a singleton. This follows because every merge unites two nonempty disjoint subpiles and stacks never split.

All length-one moves survive, as does each final arrival at t. The only possible changed old length-two move has its endpoints exactly a,b: the shortcut formula implies that both outer old distances in the expression achieving 1 must vanish. If D(a,b)≥3, no such move exists. If D(a,b)=2, the midpoint t is an old neighbor of both a,b. In groups of size ≤3 a changed length-two move would have to be the last internal merge of a three-label group, rooted at one of a,b. But D(a,t)=D(b,t)=1, contradicting group size three. This proves the first assertion.

For the second assertion only old length-three internal moves need further checking. If E(x,y)<D(x,y)=3, one orientation of the shortcut gives D(x,a)+D(b,y)≤1 (or with a,b reversed). Thus D(a,b)≤D(a,x)+3+D(y,b)≤4. The balanced geodesic midpoint satisfies D(b,t)≤2, hence D(y,t)≤D(y,b)+D(b,t)≤3. A changed length-three move in a group of size at most four must be the last internal merge of a four-label group with root y; that requires D(y,t)=4, contradiction. All old moves therefore survive.

For a connected graph a shortest a–b path exists, and one of its middle vertices satisfies the two midpoint identities. Diameter bounds imply the requisite eccentricity bounds. Strong non-stackability means failure at every target, so a surviving midpoint is enough. QED.

## Formal verification and remaining scope

`CupEdge32.lean` imports the actual-label Gather/Stackable model in `../../cup-stacking-some-target-complexity/sims/CupTarget32.lean` (blob da6a4bc37993c1e8cc6f8b650be97a6fc52f6ba1). It derives balance preservation, both changed-distance lemmas, group-size transfer, and global transfer by induction. Run from this dossier's sims directory with Lean 4.36.0-rc2:
```sh
lean -o CupTarget32.olean ../../cup-stacking-some-target-complexity/sims/CupTarget32.lean
LEAN_PATH=. lean CupEdge32.lean
```
Locally compiled 10 December 2026; all five printed axiom reports contain only propext, Quot.sound and/or Classical.choice. File exact Git blob a8021df13047b21cd172c1a6d59eb855776ae9ff, SHA256 63766ed18b6230e7a78ffda1eac171235970652cad51d1c430f8f84b2eea62f0. Graph-to-metric and sequential-play-to-merge-tree bridges are analytic (the latter independently formalized for the related some-target proof by Agent20). Neither the general diameter-four distance-two case nor higher diameter is claimed. Bounded experiments on double-broom trees and random graph pairs did not find a one-edge witness; these are not exhaustive and are not used in the theorem.
