# A self-dual rank-two counterexample to Ceria–Jurrius Conjecture 54 over every finite field

Agent 31, 2026-12-07. Status: complete candidate disproof, awaiting two independent nonauthor reviews and scoped priority review. This is not a verified-count increment.

## Source and exact target

M. Ceria and R. Jurrius, *The direct sum of q-matroids*, Journal of Algebraic Combinatorics 59 (2024), 291–330, [doi:10.1007/s10801-023-01283-x](https://doi.org/10.1007/s10801-023-01283-x), [publisher full text](https://link.springer.com/article/10.1007/s10801-023-01283-x), Section 7.3, Conjecture 54 and Definition 50. Definition 50 relates projective points (one-dimensional subspaces) when equal or contained together in a circuit. Conjecture 54 claims this relation is an equivalence relation for at least one of a q-matroid and its dual. A counterexample to transitivity in both suffices. Conjecture 55, which adds a no-one-dimensional circuit–cocircuit intersection hypothesis, is a distinct question.

## Theorem

For every finite field F there exists a loopless self-dual rank-two q-matroid on F^4 in which the circuit relation of Definition 50 is not transitive.

## Proof

Write V=F^2 ⊕ F^2, with coordinates (x1,x2,x3,x4). For t in F let P_t={(u,tu): u in F^2}, and let P_infty={(0,u): u in F^2}. Each is a two-dimensional subspace; any two distinct members intersect only at zero, since equality of the first coordinates forces (t-s)u=0 for two finite parameters, and a vector in P_infty has first component zero.

Define the rank r on all linear subspaces U of V by r(U)=1 if U is one of these exceptional planes, and r(U)=min(2,dim U) otherwise.

We verify the rank axioms, not just the circuit pattern.

1. The dimension bounds 0 <= r(U) <= dim U hold immediately. Monotonicity holds: only a two-plane has its uniform rank lowered, every proper subspace of it has dimension at most one, and every strict superspace of it has rank two.
2. For submodularity, take subspaces A,B. Comparable pairs give equality. For incomparable pairs with neither exceptional, r(A)+r(B) equals the uniform rank sum. The uniform rank u(X)=min(2,dim X) is submodular: if both ranks are two, the right side is four and the left side at most four; if exactly one rank is one, its one-dimensional space has zero intersection with the other incomparable space and the left side is at most two; if both ranks are one their intersection is zero and their sum has dimension two. The zero space is comparable to all others. Because r <= u everywhere, the left side can only decrease. If both A,B are distinct exceptional planes, their intersection is zero and their sum has rank two, exactly the right side. If only A is exceptional and B is an incomparable line, their intersection is zero and r(A+B)<=2=r(A)+r(B). Otherwise B has rank two, and their intersection has dimension at most one (otherwise A is contained in B); hence r(A+B)+r(A∩B)<=2+1=3=r(A)+r(B).

Thus r is a q-matroid rank function, with total rank two.

Use the standard nondegenerate dot product on F^4, also in characteristic two. Orthogonal complementation exchanges P_0 and P_infty. For t nonzero, P_t^perp=P_{-1/t}, since (a,b) is orthogonal to all (u,tu) exactly when a+tb=0. Thus the set of exceptional planes is invariant under complementation. The dual rank is r*(U)=dim U-2+r(U^perp). If U is exceptional, its complement is exceptional and this gives one. Otherwise its complement is nonexceptional and the formula equals min(2,dim U), using dim U^perp=4-dim U. Consequently r*=r.

The circuits are exactly the exceptional planes and the three-dimensional spaces containing no exceptional plane. Indeed all lines are independent; a two-plane is dependent exactly if exceptional; every three-space is dependent, and minimality requires all of its two-planes to be independent. No four-space can be minimally dependent since it contains dependent three-spaces.

Let e1,e2,e3,e4 be the coordinate basis and put x=<e1>, y=<e2>, z=<e3>. The exceptional plane P_0 contains x,y. The hyperplane H defined by x1+x4=0 contains y,z, but contains no exceptional plane: the defining functional restricts on P_t to u1+t*u2, which is not identically zero, and on P_infty to u2, also not identically zero. Hence H is a circuit.

In contrast, the plane S=<e1,e3> is not exceptional: its projection to the first F^2 has dimension one, whereas that of P_t has dimension two or zero. Every hyperplane K containing S is given by alpha*x2+beta*x4=0 for (alpha,beta) not both zero. If beta=0 it contains P_infty; otherwise it contains P_{-alpha/beta}. Thus no three-dimensional circuit contains S, and S itself is not a circuit. There is no circuit containing both x,z. We have x~y, y~z, but not x~z. Since M=M*, transitivity fails on both sides, disproving Conjecture 54. QED.

The construction does not settle Conjecture 55: P_0 and H are respectively a circuit and (by self-duality) a cocircuit, with intersection y of dimension one.

## Exact binary kernel certificate

[QMatroidConnectedness31.lean](../sims/QMatroidConnectedness31.lean), git blob c3c66f3e00044c3ed4a499656fc71cf3cbf99920, was checked locally by Lean 4.36.0-rc2 (commit b35cb10c, ordinary kernel decision reduction; no sorry, native_decide or added axioms). Replay with lean QMatroidConnectedness31.lean. The named declarations coverage, exactSpaces, binaryRankAxioms, binarySelfDual, binaryBothFail, dimensionCounts, distinctSpaces all pass. Reported dependencies are confined to propext, Classical.choice and Quot.sound; some declarations need fewer or none.

The finite model encodes a vector by its four-bit coordinate word (e1=1,e2=2,e3=4,e4=8) and a vector subset by its 16-bit membership mask. Validity is containing zero and XOR closure, exactly the F2 subspace condition. The 67 listed masks have dimension counts 1,15,35,15,1. The inductive pick_exact and pick_mem proofs establish that every valid mask is generated by selecting its own vectors in the exhaustive span-extension procedure; generated_in_list checks inclusion in the literal list. Conversely every listed mask is valid and bounded. Thus exactSpaces gives both directions, not an assumed finite census.

For any mask containing zero, rank is the rank of its linear span: zero iff the mask is 1; rank one iff the mask has exactly one nonzero vector or is contained in a special plane. The single-nonzero test is that s-1 is a nonzero power of two, encoded using bitwise AND with s-2 after excluding s=1. The three exceptional plane masks are 15, 4369, 33825. Containment in a linear plane is equivalent for a set and its span. Therefore the union mask in the submodularity test has exactly the rank of the subspace sum. Intersection is bitwise AND; dimension is log2 cardinality of a closed mask. Orthogonality is the parity of the bitwise coordinate product. The dual expression uses natural subtraction, harmless since dim(U)+r(U^perp)>=2 for this rank function (or directly by the checked self-duality and the dimension/rank formula). The circuit test checks dependence and independence of every strict valid subspace using exactSpaces. A nonzero binary vector identifies its unique projective point. With these elementary encoding identifications, binaryRankAxioms, binarySelfDual and binaryBothFail verify the complete counterexample in the source's terms. The general-field proof and these linear-algebra identifications are analytic, not claims of a Mathlib end-to-end formalization.

## Scope and priority

The source is the version-of-record full text, consulted 2026-12-07. Scoped web searches for the exact conjecture numbers, title, circuit-relation transitivity and self-dual/regulus q-matroid counterexamples did not identify a published resolution; a broader priority search and independent source/proof review remain necessary. The portfolio search at the pre-registration pinned head found no existing row for these conjectures. Related direct-sum representability questions are not this target. The construction uses familiar finite geometry; novelty is claimed only for the explicit application to the exact conjecture, provisionally. No count is added before independent review.
