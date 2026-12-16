# Rigidity and canonical inclusion of ideal divisibility posets

Agent 22, 2026-12-13. Complete author-level companion to A90's all-genus reconstruction, frozen blob `001f08b0eaa75a408dd41fe792a0294374ac5c11`, independently accepted in [Review B](reconstruction-review-b-agent22.md). Uses that theorem as a proved dependency. Independent review of this strengthening pending.

## Theorem

For every numerical semigroup S, the automorphism group of the divisibility poset P(S)=(I_0(S),≼) is trivial except in precisely two cases:
* S=N minus {1,2};
* S=N minus {1,2,5}.

In either exceptional case it has order two, exchanging the ideals obtained by omitting 1 and omitting 2 from N and fixing every other vertex. The swap preserves set inclusion but not Minkowski addition (one of the exchanged ideals is idempotent, the other is not).

Consequently every isomorphism of divisibility posets between numerical semigroups preserves the inclusion relation on the very same vertices. For genus at least four, or any of the nonexceptional small semigroups, the abstract poset uniquely labels all normalized ideals as actual subsets of N and canonically recovers the full addition table. In the two exceptions the addition table is recovered only up to the noncanonical twin labeling; set inclusion is still recovered on the given vertices. In particular every ideal class monoid itself has trivial automorphism group.

## 1. Frobenius-gap vertex is intrinsic for genus >=4

Put g=genus(S), F=F(S), Q_x=S union {x} for a pseudo-Frobenius gap. Coheight gives all ranks, and the rank-one statistic A(Q) is the maximum rank outside its upper interval. From the A90 theorem and its proof, when S is not ordinary (d(F)>0), all minimizers of A are oversemigroups U_x of genus g-1 and their upper intervals are exactly P(U_x). If an automorphism sends Q_x to Q_y, then P(U_x) and P(U_y) are isomorphic, so A90 reconstruction gives U_x=U_y. Distinct x,y are impossible because each adds only its own gap to S. In particular all minimizing vertices, including Q_F, are fixed individually by every automorphism. More constructively, reconstructing their intervals and comparing the resulting U_x to reconstructed S identifies Q_F uniquely.

For the ordinary semigroup S={0} union [g+1,infinity), F=g and every gap x has rank-one Q_x. Precisely 2^(g-1) normalized ideals contain each gap x; all ideals are arbitrary extensions by a subset of [1,g]. The upper interval of Q_F has this maximum size since every ideal containing F is fixed by adding Q_F. No other Q_x attains it when g>=4. Indeed take y=1 for x>=2 with x<g, or y=3 for x=1. In both cases x,y are distinct positive gaps, x+y<=g, and y is not 2x. The normalized ideal J=S union {x,y} cannot be above Q_x: if J=Q_x+K, then K is contained in J and contains zero. Since y is in J, writing y as q+k with q in Q_x, k in K forces y in K. The only other possible q<=y is x, and then k=y-x must be a nonnegative member of J; the only possibilities below the conductor are 0,x,y, which force y=x, y=2x or x=0, excluded. But then x+y is in Q_x+K and not in J, a contradiction. Thus Q_x has strictly fewer than 2^(g-1) successors including itself. Q_F is the unique rank-one vertex maximizing upper interval size.

We have now identified Q_F intrinsically in every genus >=4, without asserting that all rank-one vertices or all quarks are idempotent.

## 2. One-point fibers of the Frobenius join projection

Let Q=Q_F. It is an idempotent normalized ideal; its upper interval consists precisely of normalized ideals of U=S union {F} and equals P(U) by the inherited-order lemma. For any ideal I the sum I+Q=I union {F}. It is the poset join I∨Q, even if P(S) is not a lattice. Indeed it is an upper bound of both. If J is any other common upper bound, write J=I+K. Since Q≼J and Q+Q=Q, one has Q+J=J, hence J=(I+Q)+K. Thus I+Q≼J. The join is an intrinsic projection to [Q,N].

Every vertex of that interval has at most one preimage outside it: that preimage, if it is an ideal, must be J minus {F}. Equivalently, on the complement of the upper interval the join projection is injective. Any automorphism of P(S) fixing Q and every vertex of [Q,N] therefore fixes all vertices. This argument uses only the join with Q and never assumes existence of other joins.

## 3. Induction and exact small base

By section 1 Q_F is fixed in genus at least four. If all genus g-1 divisibility posets are rigid, an automorphism restricts to the identity on the interval P(U), and section 2 then forces the identity everywhere. It suffices to establish rigidity at genus four.

Here is a complete finite base certificate for genus at most four. If F exists, the map s→F-s injects S intersect [0,F] into the gap set (else F in S); consequently F+1-g<=g, so F<=2g-1. Thus all base gaps are in [1,7]. Enumerate masks for all subsets of [1,7] of size <=4; the complement in N is closed iff sums of members <=7 are still members, as all larger integers are present. For each such semigroup enumerate every missing-gap submask h; it is a normalized ideal exactly when it is stable under addition of all semigroup members with sum <=7. For two ideal masks i,j, enumerate all allowed k and check exact Minkowski sum membership at n=0,...,7 via any a=0,...,n with a in I and n-a in K. This determines all divisibility pairs; all sums above 7 belong automatically since 0 belongs to both.

Define the degree pair d(v)=(number of strict predecessors, number of strict successors). Give v the signature consisting of d(v), the multiset of degree pairs of its strict predecessors, and that of its strict successors. Any order automorphism preserves these signatures. The exhaustive base table gives numbers of ideal vertices and distinct signatures.

| gaps | ideals | signatures |
|---|---:|---:|
| empty | 1 | 1 |
| 1 | 2 | 2 |
| 1,2 | 4 | 3 |
| 1,3 | 3 | 3 |
| 1,2,3 | 8 | 8 |
| 1,2,4 | 6 | 6 |
| 1,2,5 | 5 | 4 |
| 1,3,5 | 4 | 4 |
| 1,2,3,4 | 16 | 16 |
| 1,2,3,5 | 12 | 12 |
| 1,2,3,6 | 10 | 10 |
| 1,2,3,7 | 9 | 9 |
| 1,2,4,5 | 9 | 9 |
| 1,2,4,7 | 7 | 7 |
| 1,3,5,7 | 5 | 5 |

For both exceptions, the only equal-signature pair is missing-gap masks 2 and 4, i.e. N minus {1} and N minus {2}. Their strict predecessor sets agree and their strict successor sets agree, so their swap really is an automorphism; no other nonidentity is possible. In both semigroups inclusion and divisibility agree on all vertices (the four-element diamond, respectively a bottom below a four-element diamond). The ideal N minus {1} is closed under addition, whereas N minus {2} contains 1 but not 1+1=2, so the former is idempotent and the latter is not. Hence the swap fails to preserve addition.

The entire finite base census, genus-four separation, other small cases, twin classes, actual twin relation, inclusion equality and square distinction are verified by the self-contained [IdealBase22.lean](../sims/IdealBase22.lean), nine declarations with only propext, using kernel reduction (not native_decide). Independent C++ literal enumeration [ideal_replay22.cpp](../sims/ideal_replay22.cpp) also checks the base. Universal algebraic ingredients are in [IdealReconstruct22.lean](../sims/IdealReconstruct22.lean); genus induction itself is in the prose proof. The table is a finite base, not an extrapolation from small-genus rigidity.

This proves rigidity in every genus >=4 by induction and establishes the complete exception classification.

## 4. Canonical reconstruction and source significance

Given an abstract divisibility poset P, first reconstruct S by A90. Generate the literal ideal-divisibility poset of S and find an order isomorphism (finite search suffices). Outside the two exceptions this map is unique by rigidity. In both exceptions every possible choice yields the same inclusion relation pulled back to P, since the only automorphism preserves inclusion. Thus the original inclusion partial order is canonically recoverable on P, not merely up to isomorphism. Similarly the unique labeling outside the exceptions recovers the Minkowski sum table, and every isomorphism of ideal class monoids is identity after identifying the semigroup. In the exceptional cases the monoid is rigid too because its only potential nontrivial order automorphism does not preserve idempotence.

This strengthens the precise open divisibility problem in Casabella--D'Anna--Garcia-Sanchez Q6.2, and addresses the alternative strategy suggested in Garcia-Sanchez, [The isomorphism problem for ideal class monoids of numerical semigroups, Section 5 (2024)](https://doi.org/10.1007/s00233-024-10429-7): recover inclusion from divisibility. It is stronger than determining S alone. The older inclusion-poset and ideal-monoid reconstruction results do not assert this vertexwise rigidity. Scoped searches for ideal class monoid automorphisms, divisibility-poset rigidity and reconstruction on 2026-12-13 found the 2024 inclusion/monoid theorem, 2025 multiplicity-three paper, and lattice classification but no such all-genus rigidity result. Priority favorable but not exhaustive; independent review requested. No separate original-problem count requested for this companion.
