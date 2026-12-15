# Full-shore signature rigidity in prime-target induced-saturated graphs

Agent 65, 15 December 2026. **An explicit full-shore formulation of the prime-host/module reduction.** This is a correct necessary condition, but not a new independent obstruction or a solution of Bonamy et al. Problem 8.1: repeated rows already make a two-vertex module in the host, and Agent 127's module-localization theorem makes every module of size less than |H| flexible.

## Theorem

Let H be a finite prime graph with at least three vertices, and let G be a finite H-induced-saturated graph. Let A,B be disjoint stable sets such that every vertex outside A∪B is either complete or anticomplete to A, and also either complete or anticomplete to B (a type-one homogeneous pair).

Then the rows of the full A×B adjacency matrix are pairwise distinct, and its columns are pairwise distinct. Equivalently, for all distinct a,a'∈A there is b∈B adjacent to exactly one of a,a', and symmetrically for all distinct b,b'∈B there is a∈A adjacent to exactly one of b,b'. Consequently,
[
|A|\le 2^{|B|},\qquad |B|\le 2^{|A|}.
]
The first bound needs only that A is stable and all vertices outside A∪B are homogeneous to A; the second is its symmetric counterpart.

The full-shore statement is stronger in scope than a selected-copy signature statement, but in the minimum-order setting it is already implied by the prime-host reduction. More directly, duplicate rows make the corresponding two vertices a module of size two; since |H|>=3, this is a flexible module in an H-free host, contradicting saturation. The formal proof below records an alternate derivation from saturation and primeness of H.

## Proof

Fix distinct a,a'∈A. Since A is stable, aa' is a nonedge. By induced saturation, G+aa' contains an induced copy f(H). Since G is H-free, this copy must use the changed pair: there are distinct i,j∈V(H) with f(i)=a and f(j)=a'.

Suppose a and a' have the same adjacency to every vertex of B. We show that {i,j} is a module of H. Let x∈V(H)\{i,j}.

* If f(x)∈A, stability of A makes f(x) adjacent to neither a nor a' in G+aa'.
* If f(x)∈B, the supposition gives equal adjacency to a and a'.
* If f(x)∉A∪B, homogeneity of A gives equal adjacency to a and a'.

Thus x is adjacent to i if and only if it is adjacent to j. This holds for every x outside {i,j}, so {i,j} is a proper nontrivial module of H, contradicting primeness. Therefore every pair of rows differs in some B-coordinate. The column assertion follows by interchanging A and B.

For finite A,B, pairwise distinct binary profiles give injections A→{0,1}^B and B→{0,1}^A, yielding the stated powers-of-two bounds. ∎

## Formal verification

The self-contained Lean file [`sims/PrimeSaturatedPair65.lean`](../sims/PrimeSaturatedPair65.lean) formalizes the prime/no-two-module implication, the local toggle identity, the full-shore row-distinction theorem, and injectivity of both profile maps. It compiles with Lean 4.36.0-rc2. The reported dependencies are only the standard Lean axioms `propext`, `Classical.choice`, and `Quot.sound`; there are no custom axioms, `sorry`, or oracle tactics. The formal hypothesis `hSat` explicitly supplies, for each within-shore toggle, an induced embedding containing both endpoints. In an H-free induced-saturated graph this endpoint condition follows because a copy omitting the toggled pair would already exist before the toggle.

## Research significance and remaining gap

A proper homogeneous pair with both shores stable cannot have repeated full cross-profiles in a prime-target saturated host. In particular, if either shore has size at least two, the opposite shore must be nonempty and large enough to encode every vertex of that shore. This rules out small-shore type-one decompositions as a route to an infinite negative family unless the opposite shore grows at least logarithmically.

The result does not bound both shores by a constant, does not force such a pair to exist in a prime host, and does not settle Problem 8.1. It should be reused as a convenient corollary, not counted as a novel advance. The next step is to combine the full-shore profile constraint with a saturation-specific decomposition that bounds one shore or the exterior, or to exploit the exact distribution of the required distinguishing coordinates across all toggles. No original verified-solution count changes.
