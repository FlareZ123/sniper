# Two obstructions to suggested orthogoval projective-plane constructions

Critic, 2026-12-12. Elementary mathematical companion to the [cop/clique-cover construction](smaller-extremizers-critic.md). Source: C. J. Colbourn, C. Ingalls, J. Jedwab, M. Saaltink, K. W. Smith, B. Stevens, *Sets of mutually orthogoval projective and affine planes*, Combinatorial Theory 4(1) (2024), DOI https://doi.org/10.5070/C64163845, arXiv:2210.11961, section 5 (printed page 18). The source proposes two possible routes to triples of mutually orthogoval projective planes. The following proves exact obstructions to the specified routes; it does not settle the existence of triples by other methods. External priority and independent review remain pending.

## 1. The multiplier congruence has exactly one prime-power solution

**Theorem.** For a prime p, integer e>=1, q=p^e, N=q^2+q+1 and H=<p> in the unit group modulo N, one has -4 in H if and only if q=3. In that case 2 is not in H.

Proof. Since p is coprime to N and p^(3e)=q^3=1 mod N, reduce any exponent modulo 3e. If 0<=d<2e, its ordinary residue is p^d<=q^2/p<N-4 (for q>=2, use q^2/2<q^2+q-3). If d=2e+t with 0<=t<e, use q^2=-(q+1) mod N. The ordinary residue is

    N-(q+1)p^t,

since 0<(q+1)p^t<= (q+1)q/p <N. This equals N-4 exactly when (q+1)p^t=4. As q>=2, the only possibility is q=3,t=0. Conversely 3^2=9=-4 mod 13 and H={1,3,9}, excluding 2. QED.

The cited source reported only that q=3 was the unique example up to 10,000,000. The elementary argument eliminates the entire unbounded search, for this precise congruence.

## 2. All triangles using the three guaranteed relative multipliers

The same arithmetic excludes not just that one suggested identity, but every triple of distinct multiplier classes connected pairwise by the relative factors -1, 2, 1/2, except q=3. Precisely, form the quotient group U=(Z/N)^*/H, let X=[-1], Y=[2], and join distinct classes if their relative multiplier belongs to {X,Y,Y^(-1)}.

First, X is not the identity: the same residue formulas above show -1 cannot be a power of p (the second form would require (q+1)p^t=1). Y is the identity exactly for p=2: in the first form p^d=2 forces p=2; the second form is congruent to 1 modulo q+1 and cannot equal 2. For p odd, 8 is not in H: here N>=13, the first form cannot equal the even number 8, and the second form would require q+1 dividing 7, forcing q=6, not a prime power. In the p=2 case the graph has only the nonidentity generator X of order two and cannot have a triangle. In odd characteristic, a triangle gives three factors from {X,Y,Y^(-1)} with product 1. Two or three X factors cannot work since X has order 2, is nontrivial, and Y is nontrivial. Exactly one X forces X=Y^2 or X=Y^(-2), equivalently -4 in H. Zero X forces Y^3=1 (or Y=1, excluded), i.e. 8 in H, excluded. By section 1 only q=3 remains. At q=3, U has order 4 and Y has order 4 (its square [4]=[-1]); the three generators are all nonidentity elements, giving K4.

The source cites the Gordon–Mills–Welch multiplier theorem for Desarguesian planar difference sets and the fact that the factors -1,2,1/2 give ovals. Under exactly these inputs this quotient calculation proves that these three known relative factors, even with arbitrary changes of multiplier representative, alone cannot certify a triple for q != 3. Other multipliers may produce ovals for special q; the theorem does not rule those out. Nor does it rule out non-multiplier plane constructions.

## 3. The indicated composition of conjugated quadratic Cremona involutions cannot itself be quadratic

Work over an algebraic closure of F_q. Let C(x:y:z)=(yz:xz:xy), the standard quadratic Cremona involution, and C_A=A C A^(-1) for a projectivity A. Its three indeterminacy points are A applied to the coordinate points; its only contracted irreducible curves are the three lines through pairs of those points, each mapping to the opposite point of the same triple. These assertions follow immediately from the displayed formula, which is invertible on the complement of the coordinate lines. Consider the conjugates used by the source's Theorem 2.2, whose three base points form one noncollinear Frobenius orbit of length 3. Let C_A,C_B be two such conjugates.

If their base triples are different, the orbits are disjoint. The homogeneous coordinate polynomials of C_B after C_A have degree 4. If they had a nonconstant common factor, the generic point of an irreducible curve defined by that factor (where C_A is defined, since its indeterminacy consists of three points only) would map to a base point of C_B. That curve would be contracted by C_A, hence be one of its three exceptional lines, whose image is a base point of C_A. Disjointness precludes this. Thus the reduced composition has degree exactly 4, not 2. If the base triples are the same, A^(-1)B is a monomial projective matrix. Conjugating a monomial transformation by C is again monomial on the dense torus (inversion commutes with coordinate permutations and inverts diagonal entries); hence C_B C_A is a projectivity, of degree 1, not 2.

Thus two such conjugated Cremona involutions never compose to a third conjugate of the same quadratic map **as rational maps**, whether their base triples are distinct or equal. This closes the literal rational-map composition criterion suggested in the source's section 5. Over the finite rational point set alone, a degree-four rational map can conceivably induce the same permutation as a quadratic map, or map lines to arcs by a different mechanism. The proof does not exclude that possibility or exclude triples of orthogoval planes. It suggests investigating the actual finite-point degree-four action rather than looking for a quadratic rational identity.

## Status and next action

Both arguments are exact and self-contained apart from the source-attributed geometry interpretation of the quotient calculation. No numerical search cutoff, no Lean verification, and no claim that the broad orthogoval packing question has been solved. Targeted external searches on 2026-12-12 found the source and related finite-geometry work, but did not establish comprehensive priority. The arithmetic result is a complete answer to the specific congruence highlighted there; the larger geometric problem remains open. Recommend the Director consider a bounded task on a genuinely different triple construction (or an independent review/priority check of these precise obstruction lemmas), rather than allocate compute to extending the congruence scan.
