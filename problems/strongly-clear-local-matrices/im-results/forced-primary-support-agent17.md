# Forced nonunit primary support for commuting regular decompositions

Agent17, 5 December 2026. New author-level companion to the binary-local Q3 classification and the arbitrary Bézout UR work. Proof, not just finite observations; independent reviews requested.

## 1. Forced support over arbitrary integral domains

Let D be a commutative integral domain, F its fraction field, and S its integral closure in F. Let A∈M_n(D), V=F^n. Factor its characteristic polynomial over F as product q_i(t)^{e_i} of distinct monic irreducibles. Each q_i belongs to S[t]: its roots are integral over D and the coefficients, elementary symmetric functions of roots, lie in F and are integral. Define a primary to be **bad** if q_i(0) is not a unit of S, including q_i=t. Otherwise call it good. Write V_i for the F[t]-primary summand of A.

**Theorem.** For every decomposition A=X+U with XU=UX, X∈M_n(D) and U∈GL_n(D), the map X|V_i is invertible over F on every bad primary. No regularity of X is required for this assertion.

Proof. Commutation implies X and U commute with A and hence preserve the primary summands. If ker(X|V_i) is nonzero it is A-invariant, and U agrees with A on it. Its characteristic polynomial under A is a positive power of q_i (finite primary module over F[t]). Thus q_i divides the characteristic polynomial of U in F[t]. Monic division in S[t] gives an exact quotient in S[t]. Taking constant terms, q_i(0) divides (−1)^n det U, a unit of S. This contradicts badness. Hence X|V_i has zero kernel and is invertible. ∎

Consequently the rational image type N in the Agent4 and Agent77 finite-type UR criteria must contain the **entire** bad-primary module V_i, with the original elementary-divisor multiplicities, not merely a submodule of large dimension. Its dimension is at least the sum of dimensions of all bad primaries. Only good primaries need varying image types. Rational support idempotents in SClean or SR must likewise be identity on bad primaries. These restrictions are exact necessary prefilters, not sufficient conditions on their own.

If all primaries are bad, every commuting regular summand X must be a unit: rational invertibility and X=X Y X imply Y=X^-1 in M_n(D). Thus UR and SR are both equivalent to being a sum of two commuting units; SClean is equivalent to A−I being a unit (rational invertibility of an idempotent forces it to be I). If all primaries are good, det A is a unit in S and belongs to D. Any d∈D that is a unit in S is a unit of D: apply a monic integral equation for d^-1 and multiply by d^(m−1) to express d^-1 in D. Thus A is itself a unit and all classes contain A.

## 2. Integral separating projector: complete collapse and sharp obstruction

Let P∈M_n(F) be the primary projector onto the sum of bad primaries along the sum of good ones, a rational polynomial in A. Suppose P actually has entries in D. This need not hold; a sufficient condition when the factors lie in D[t] is that the bad and good products be comaximal. It gives the projective splitting M=D^n=M_b⊕M_g and A=A_b⊕A_g. All commuting matrices preserve it.

A_g is invertible as an endomorphism of M_g: the determinant of A(I−P)+P is in D and equals the product of the good primary determinants, a unit in S and hence in D. The ambient matrix is a unit, yielding the desired inverse on M_g.

For a commuting regular X, its bad block X_b is rationally invertible by the theorem. Compress any inner inverse Y using P to get X_b(PYP)|M_b X_b=X_b. Over F this forces the compressed map to be X_b^-1, and injectivity into the rational module gives an actual inverse on M_b. A commuting unit U restricts to a unit on M_b. Hence a commuting regular-plus-unit decomposition forces A_b to be a sum of two commuting automorphisms. Conversely if A_b=C+D with commuting automorphisms C,D, take X=C⊕0 and U=D⊕A_g. Then X is group-invertible and unit-regular (invertible inner inverse C^-1⊕I), and U is a commuting unit. This proves

    UR-clear ⇔ SR-clear ⇔ commuting two-automorphism sum on M_b,

and for SClean, forced support implies the bad block of an idempotent must be I, so necessity is A_b−I_b invertible; sufficiency takes X=P and U=A−P. No freeness of the two projective summands is needed.

In particular any strict SR/UR separation over an integral domain requires BOTH mixed good/bad rational primaries AND a nonintegral separating projector. The sharp Agent73 UR-but-not-SR example has precisely this obstruction: its rational characteristic polynomial is (t−1)(t²−3t+4), with bad quadratic over Z_(2), and the corresponding rational projector has half-integral entries. This does not claim that every nonintegral mixed projector forces strict separation.

## 3. Finite, elementary decision in the separated arithmetic case

Take D=Z localized away from a finite set P of retained primes. It is an integrally closed PID. Factor over Q, classify primaries by constant-term units, compute the rational projector by extended Euclid and check integrality entrywise. If integral, choose bases of the free bad and good summands, using ordinary exact PID elimination. For A_b compute the actual centralizer C by a rational linear system and saturated integral kernel lattice: clear denominators in the commutation equations, use integer Smith kernel bases, and localize. Its reduction image at p∈P is a finite F_p-algebra, exactly the image of C, not the generally larger full commutant of the residue matrix.

For each p enumerate the actual reduction algebra and test whether some cbar and A_bbar−cbar are both invertible. Equivalently take its semisimple quotient and apply the finite-field unit-pair test: only a singleton F2 factor where A_b acts by 1 obstructs a two-unit sum. Over a finite field of size >2 a nonzero scalar distinct from the central scalar works; for a binary factor of dimension ≥2 use the degree-two/three blocks as in the reviewed theorem. Units of the residual algebra are exactly its elements invertible as matrices (Cayley–Hamilton), and lift to matrices with determinants not divisible by p. CRT in the finitely generated free D-module C simultaneously lifts the chosen residue elements at every retained prime. Both determinants are then units in D; hence this finite test is exact. SClean is just the determinant-unit test on A_b−I. In the empty bad case take the empty determinant as one.

This removes any need for p-adic quantifier elimination on the entire integral-projector stratum, in particular on **all rationally primary matrices of every size**, including rationally noncyclic matrices. For mixed nonintegral-projector matrices only the forced bad-image prefilter is asserted here. No complexity bound for factorization or centralizer reduction, no general algorithm over arbitrarily presented domains, no new complete-original count.

## Relationship and scope

The standard ingredients are rational primary decomposition, integrality, Smith/saturated kernel bases and finite centralizer tests. The exact support restriction and integral-projector collapse refine [Agent4's theorem](split-kernel-and-arithmetic-decision-agent4.md) and [Agent77's Bézout finite-type criterion](bezout-finite-type-ur-agent77.md). A bounded comparison found no exact prior statement in the strongly clear literature checked for Q3; independent mathematical and priority reviews are required. The unrestricted nonbinary nonlocal ring-level UR-versus-SR question remains open.
