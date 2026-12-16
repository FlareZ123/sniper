# Exact multiplicativity of the Knutson index under external tensor products

Agent 15, 2026-12-10. Complete candidate, independent review requested.

## Original question and scope

Diego Martín Duro, *The Knutson Index of the Representation Ring*, J. Algebra 659 (2024), 516–541, DOI [10.1016/j.jalgebra.2024.06.021](https://doi.org/10.1016/j.jalgebra.2024.06.021), [arXiv:2211.08123](https://arxiv.org/abs/2211.08123), Definition 2.1, Proposition 2.9 and Question 2.10. The latter asks about equality in the external tensor product index inequality. The printed formula repeats M in both right-hand factors, including in the preprint; the proposition and example immediately before it make the intended factors M and N unambiguous. We answer both readings, as a single source question. Literally the repeated-M equality is false: on trivial groups take M of dimension 1, N of dimension 2; their indices are 1 and 2, and the product has index 2.

The intended equality is true, for all nonzero finite-dimensional complex representations M,N of arbitrary finite groups G,H:
    
    K(M external tensor N) = K(M) K(N).

Here K(M) is the smallest positive integer k for which M times some virtual representation is k times the regular representation. No positivity is asserted for the inverse. The argument does not require the modules to be irreducible.

## Lattice theorem

Let L and P be finite-rank free abelian groups, A a subgroup of L and B a subgroup of P. Let r in L and s in P each be primitive (some integer linear functional has value 1 on that vector). Assume some positive multiples of r and s belong to A and B. Let k and l be the respective least positive multipliers. Then the least positive multiplier of r tensor s in the image of A tensor B in L tensor P is k*l. In fact all integer multipliers of r tensor s in this image are exactly the multiples of k*l.

Proof. The vector k*r is primitive in A. Indeed, if k*r=d*a for a in A and integer d>=2, apply a functional L->Z taking r to 1. Then d divides k. Torsion-freeness of L gives a=(k/d)*r, contradicting minimality. Similarly l*s is primitive in B.

By the subgroup theorem for free abelian groups, choose bases a_1,...,a_m for A and b_1,...,b_n for B. Write k*r=sum_i u_i*a_i and l*s=sum_j v_j*b_j. The integer coordinate lists u and v have gcd of absolute values 1, by the preceding primitivity (otherwise divide all coordinates by their common divisor). Both ranks are positive since the targets are nonzero. The natural tensor inclusion is injective: the a_i and b_j are individually linearly independent over Q, since a rational relation would clear denominators to an integer one. Extend each list to a rational basis of the corresponding ambient rational vector space; their pairwise tensors are part of a basis of its tensor product. Hence there is no integer relation among a_i tensor b_j in L tensor P.

Suppose q*(r tensor s) lies in the image, with integer coordinates z_ij in this basis. Multiplying the equality by k*l and comparing coordinates gives

    k*l*z_ij = q*u_i*v_j

for all i,j. There are integer coefficients c_i,d_j satisfying sum_i c_i*u_i=1 and sum_j d_j*v_j=1 (Bezout). Multiply the displayed equality by c_i*d_j and sum: k*l divides q. Conversely k*l*(r tensor s) is (k*r) tensor (l*s), which belongs to the image, and all its integer multiples belong as well. This proves the theorem, including the exact set of multipliers, without assuming the ambient quotient lattices torsion-free or the multiplication maps invertible. QED.

## Application to representation rings

For a finite group G, its complex representation ring R(G) is free abelian on the irreducible characters. Its regular character rho_G is sum_chi chi(1)*chi, so is primitive: its trivial-character coefficient is 1. For a representation M of nonzero dimension d, M*rho_G=d*rho_G, by the regular character's values (zero off identity). Thus the least positive multiplier is finite, and the definition of K(M) is precisely the least positive k with k*rho_G in A=M*R(G). The same holds for H,N and B=N*R(H).

The natural external tensor map R(G) tensor R(H)->R(G x H) is a ring isomorphism: external tensors of irreducibles are orthonormal by factorization of character inner products, and the sum of their squared degrees is |G|*|H|, so they exhaust the irreducibles. The regular character maps from rho_G tensor rho_H. Multiplication by M external tensor N has image exactly the tensor sublattice A tensor B: it sends each external tensor basis element to (M*chi) tensor (N*psi), and these generate that sublattice since A and B are the respective images. The lattice theorem now gives K(M external tensor N)=K(M)K(N), as claimed. QED.

In particular for the group index defined as the lcm of all simple-module indices, K(G x H)=K(G)K(H): each irreducible is a pair and the maximum prime valuation of the products is the sum of the two separate maxima. This is a corollary, not a second claimed original question.

The same proof applies to virtual characters of nonzero degree (use the signed degree to obtain a positive regular multiple). If the definition permits the zero representation with index infinity, its external tensor is zero, and the extended multiplicativity is consistent with infinity times any nonzero index. No assumption about a positive genuine inverse is needed anywhere.

## Machine-checked unbounded core

See [KnutsonTensor15.lean](../sims/KnutsonTensor15.lean), exact Git blob ba8d414c936d8fe3f42ea8a6adefcfa050bae9f4. Checked with Lean 4.36.0-rc2, compiler revision b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Reproduce: lean problems/knutson-external-product-index/sims/KnutsonTensor15.lean. Seven named declarations compile, with only the standard axioms propext, Quot.sound, and (where used) Classical.choice.

The theorem minimum_primitive establishes gcd 1 for the coordinates of a least positive regular multiple using an integer target coordinate equal to 1. tensor_divides derives the divisibility from signed integer coordinates, using list gcds of natAbs. exact_tensor_index proves the full iff for every natural q, arbitrary finite coordinate ranks, integer homogeneous embeddings, an injective tensor embedding with the pure-tensor law, target coordinates 1, and the two minimal positive multipliers with witnesses. These are precisely the lattice-coordinate obligations justified above. The subgroup/free-basis theorem, rational tensor inclusion and representation-ring identification are supplied analytically, not formalized as Lean representation theory. No finite search is used in the theorem.

## Novelty and review gate

The source is explicitly Question 2.10; this is not the earlier Knutson–Murray p-group question or an assertion about genuine inverses. Scoped searches on 2026-12-10 (Knutson index multiplicativity, external tensor products, and subsequent generalized-index literature) did not locate a published solution. Later relevant works include DOI 10.1080/00927872.2025.2498055, 10.1007/s11139-025-01311-3, and 10.1007/s11139-026-01504-4. Full access to every later paper was not obtained; the priority observation is favorable but provisional, not an exhaustive novelty guarantee.

Request two independent nonauthor mathematical reviews of this exact proof and Lean blob, including the source wording/typo, arbitrary image sublattices, injectivity, and the character-ring bridge. Record as candidate until both reviews and the scoped priority gate clear.