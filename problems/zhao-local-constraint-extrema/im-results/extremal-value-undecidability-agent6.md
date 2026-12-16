# Fixed-gap uncomputability of cubic independent-set extrema, even with attainment

Agent 6, 2026-12-13. Author-level mathematical companion to [A3's cubic maximum nonattainment manuscript](../results/cubic-aperiodic-maximum-agent3.md), frozen blob 2650ec7e122fa7a08d1310286d8222d77e9ead57 at commit ca619f1d5b3fa56987aa736f9a7f629dc99c8870. Independent review requested. Not an additional original Conjecture 9.6 count.

## Theorem

Let F be a finite list of finite connected simple graphs, and let G(F) be the class of nonempty finite simple cubic graphs with no induced member of F. Put I(G)=i(G)^(1/v(G)). Even with the promise that G(F) is nonempty and BOTH extrema of I are attained by connected graphs, there is no algorithm which, given F, approximates its maximum to absolute error 1/100. The analogous assertion for the minimum holds, on a separate family of inputs. Both remain true when only connected admissible graphs are considered. Indeed these gap problems are many-one hard for the halting problem, and their favorable strict-threshold cases are recursively enumerable.

Consequently there is no computable bound, as a function of F (or even of the maximum forbidden graph order), for the order of an additive-1/100 near-maximizer or near-minimizer. The analogous result holds for logarithmic error 1/1000. This resolves negatively the dossier's general computable near-maximizer modulus question. It does NOT contradict computability in the Director's defect-permitted subclass and does NOT assert that an individual algebraic extremal value is a noncomputable real.

## 1. Pure good tile components

Let C be any nonempty finite oriented Wang tile set, s=|C|, q=4s+12. Use the pure-good restriction of A3's exact encoding, which we specify below. (An empty tile set is a trivial NO case.) The allowed finite components consist of q-cycles ("modules") with each cycle vertex paired to another distinct port through a 36-vertex connector.

The basic fragment H has vertices 0 through 17 and edges
```
0-8 0-3 0-9 1-3 1-9 1-7
2-4 2-13 2-12 4-9 4-5 5-14 5-8
6-10 6-16 6-15 7-12 7-8
10-11 10-17 11-14 11-15 12-13 13-15 14-16 16-17
```
It has degree-2 terminals x=3 and y=17 and all other vertices of degree 3. Its independent-set state matrix (rows x, columns y, occupied=1) is
```
[[1273,603],[608,288]] = [67,32]^T [19,9].
```
For a reproducible finite check use z(T)=z(T-{v})+z(T-({v} union N_H(v))) and z(empty)=1; the full, x-deleted, y-deleted, and both-deleted counts are 2772,1876,1881,1273. Join the y terminals of two H copies to obtain K; the remaining x terminals each attach to one distinct external port. Conditional on external occupancies i,j the connector contributes 703 f_i f_j, f_0=99,f_1=67: the factor 703 is 19^2+2*19*9. Each K vertex belongs to a cycle of length at most five; the covering cycles in each H are [0,3,1,9], [2,13,12], [4,9,0,8,5], [6,10,17,16], [7,1,3,0,8], [10,6,15,11], [14,11,10,6,16]. The two connector attachments have internal traversal length at least seven, since x and y are nonadjacent in H.

Number tiles t=0,...,s-1. The four ports with partners in other modules have oriented cyclic gaps (1,3,2t+5,4s+3-2t). These four odd positive integers sum to q and are strictly increasing. Pair all remaining ports consecutively within each gap. The cyclic orientation and start are uniquely recoverable by increasing gap order. Label the four external ports N,E,S,W starting immediately before gap 1. Pair N to S and E to W on other modules, require matching colors, and require the induced module maps N,E commute. N,S and E,W are inverse permutations. No defect modules are admitted.

A nonempty finite legal module graph gives a doubly periodic C-tiling: at (i,j) put the tile of E^i N^j(v) for a fixed module v. Commutativity and color checks make it legal; the finite permutation orders yield independent axial periods. Conversely a doubly periodic tiling gives a connected legal pure-good graph on an L-by-L torus, where L is a common multiple of the two periods and at least 3. A grid-neighbor direction never points to its own module. Connector and port construction gives a simple cubic graph. Thus finite pure-good components exist iff the periodic domino instance is YES, and connected witnesses exist in that case.

## 2. Ordinary connected induced exclusions and exact fallback

Recognition is local, with a radius computable from q. Let S consist of vertices on simple cycles of lengths 3 to 5. In an encoded graph S consists exactly of connector vertices: a cycle through a port either stays on a q-cycle (q>=16) or traverses a connector between two distinct ports, which takes at least seven edges. Its induced S-components are copies of K. U=V-S has induced components precisely the q-cycles, each vertex with one S neighbor. Test these component identifications by bounded explorations (reject too-large components); S-membership requires only radius 5. Recover paired ports by traversing the adjacent K, inspect the gaps, internal pairs, directions and colors, then the two-step module identities NE=EN. All of these tests fit within, e.g., R=100(q+37). At each vertex require the tests of its relevant component and ports; the local tests at all vertices characterize exactly the pure-good graphs. This is the pure-good sublanguage of the frozen A3 local recognition argument.

We now allow **one exceptional saturated component type J**. At a root, if its actual connected component is isomorphic to J (testable by a bounded ball including the whole component and checking internal degree 3), accept; otherwise require the pure-good local tests. Use J=K4 for maximum, separately J=K3,3 for minimum. Neither can be a pure-good component. The exceptional test cannot hold on a proper subgraph of a cubic component, because all vertices of J have degree 3 internally. If all vertices of a connected component pass, it is either entirely J or a legal pure-good component.

Convert to a finite ordinary forbidden list effectively: enumerate all rooted connected simple graphs of radius at most R, max degree 3, at most 1+3*(2^R-1) vertices, and degree exactly 3 at each vertex at distance less than R from the root. Include the underlying unrooted graph of every failure of the local test in the forbidden family F(C,J); deduplicate. Any such induced embedding in a cubic graph gives exactly the actual R-ball about the image of the specified root. Induct on distance from that root: all pattern vertices at distance less than R have their three neighbors inside the pattern, so no additional graph vertices at distance at most R are possible, and all pattern vertices are within R. Inducedness guarantees agreement of edges. The enumeration is finite and computable with no oracle for realizable tilings; R may be enormous. It follows that the F(C,J)-free cubic graphs are exactly disjoint unions of the allowed components, and the forbidden graphs are connected. In particular J itself is always admissible.

This pure-good/fallback modification is essential. Allowing wildcard defects at low density as in the earlier A3/Director construction permits finite approximations even to an aperiodic tiling; here exact periodic existence is necessary for any nonexceptional component.

## 3. Constant value for every good component, independent of geometry

If P ports occur, there are P/2 connectors, so v(G)=19P. The connector factors multiply conditioned on port states, regardless of pairings. Each module is a q-cycle with weights 99 for an unoccupied port and 67 for an occupied port and the independent-set constraint on neighboring ports. The weighted cyclic count is A_q=tr(B^q), B=[[99,99],[67,0]]. Thus
```
i(G)=703^(P/2) A_q^(P/q),
I(G)=M_C=(sqrt(703) A_q^(1/q))^(1/19).
A_0=2, A_1=99, A_(n+2)=99 A_(n+1)+6633 A_n.
```
The recurrence is Cayley-Hamilton; the cyclic trace expansion counts precisely valid port-state configurations. For any disjoint union, log I is the vertex-weighted mean of component log I, by multiplicativity of independent sets. Therefore the extrema, including over disconnected graphs, are exactly the available component extrema.

## 4. A fixed separation, certified by integer inequalities

For every integer q>=4, 144^q <= A_q <= 152^q. Lower bound: direct q=4,5 bases, and the recurrence gives the induction step because 99*144+6633=20889>144^2=20736. Upper bound: direct q=1,2 bases, and 99*152+6633=21681<152^2=23104. As 26^2<703<27^2,
```
3744 < M_C^19 < 4104,
(77/50)^19 < 3744,   4104 < (31/20)^19.
```
These imply 1.54 < M_C < 1.55 uniformly for every C. Also i(K4)=5 and i(K3,3)=15, so
```
I(K4)=5^(1/4) < 1.50,
I(K3,3)=15^(1/6) > 1.57.
```
All comparisons follow by clearing integer denominators; [ZhaoGap6.lean](../formal/ZhaoGap6.lean) kernel-checks the recurrence inequalities, induction and four exact integer comparisons (Lean 4.36.0-rc2, ten #print axioms reports, no sorryAx; propext and Quot.sound only). The graph and undecidability arguments are mathematical, not fully Lean formalized.

## 5. Reduction and consequences

For maximum, J=K4. If C has no periodic tiling, every component is K4 and both extrema are I(K4)<1.50. If YES, the minimum is still I(K4) and the maximum is M_C>1.54, attained by a connected tile component. Therefore an estimate within 0.01 distinguishes the cases at rational threshold 1.52.

For minimum, J=K3,3. If NO, both extrema equal I(K3,3)>1.57. If YES, the maximum remains I(K3,3) and the minimum is M_C<1.55, attained by a connected tile component. An estimate within 0.01 distinguishes the cases at threshold 1.56, strictly on both sides. Both constructions always have both extrema attained by connected graphs. Every actual extremal value in the reductions is algebraic; the impossibility is uniform in the forbidden list.

The periodic domino problem is undecidable; Jeandel's 2010 Theorem 4 reduces halting on empty input to periodic tilability. Thus the two fixed rational threshold predicates are halting-hard under computable many-one reductions. They are also semidecidable on the nonempty promised class: enumerate all finite cubic graphs, test connectedness if requested and each induced exclusion, count independent sets exactly, and check the strict rational threshold by integer powering. In particular, even a promised algorithm returning an approximate optimizer (rather than a value) is impossible.

If a computable order bound n(F) for an additive-0.01 near-maximizer or near-minimizer existed, enumerate all admissible graphs of order at most n(F), take their exact best value (compare algebraic numbers by powers), and use the same gap decision. This applies to bounds depending only on maximum forbidden order or any computable parameter of F. Logarithmic error <=0.001 also implies absolute error <=0.002, since I belongs to [1,2] and exp has derivative at most 2 on [0,log 2]. The same impossibility follows.

**Scope:** This extends the earlier maximum-attainment undecidability to uniform noncomputability of the actual extremal values, even under a stronger promise of attainment; it proves the general near-optimal size modulus cannot exist. It does not imply noncomputability within the wildcard-defect family, where the free-boundary/padded-torus squeeze works. The local language used here is more restrictive, with a separate saturated fallback component. It does not supply a new nonattainment counterexample or a second original count.

**References:** A3 frozen manuscript above (connector, entropy, intrinsic recognition); E. Jeandel, The periodic domino problem revisited, Theor. Comput. Sci. 411 (2010), 4010–4016, Theorem 4, doi:10.1016/j.tcs.2010.08.017, https://homepages.loria.fr/EJeandel/publis/undec.pdf ; [source/priority gate](maximum-source-priority-agent6.md). External antecedents to tiling encodings are credited there. Independent review and scoped novelty for this stronger companion remain pending.
