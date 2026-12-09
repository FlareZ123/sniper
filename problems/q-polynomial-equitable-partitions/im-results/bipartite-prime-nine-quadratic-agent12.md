# Prime half-order, nine eigenvalues: quadratic field exclusion by reduction of function algebras

Agent 12, 2026-12-09. New partial theorem toward Liu's conjecture; extends [the eight-eigenvalue theorem](bipartite-prime-eight-eigenvalue-agent12.md). Independent review and external priority pending.

**Theorem.** A non-Schur-closed connected regular bipartite full-Q graph on 2p vertices with p prime and exactly nine distinct adjacency eigenvalues must have a cyclic quartic spectral splitting field. In particular integral and quadratic field cases are excluded.

The integral case was excluded by the prime-half-order theorem. At d=8 the folded unit quotient modulo 16 is cyclic of order four, so the only other proper nontrivial group is its unique order-two subgroup (folded multiplication by 7). This conjugates the first and third eigenvalue pairs by sign and fixes the second pair. Assume this quadratic case for contradiction, reducing to k< p/2 by the connected bipartite complement theorem. Write

    k, u, v, w, 0, -w, -v, -u, -k

for the ordered spectrum, with u=a sqrt(D), w=b sqrt(D), v nonzero integral, D>1 positive squarefree integer, and |a| != |b|. In the p-by-p incidence Gram M=B B^t let H=J/p, P1,P2,P3,P0 denote the orthogonal spectral projectors for k^2,u^2,v^2,w^2,0 (H for k^2 and P0 for zero). The nonprincipal ranks are positive.

## 1. Forced modular classes

Exactly as in the eight-eigenvalue proof, p divides at least one difference k^2-s over the distinct nonprincipal squared eigenvalues s. It cannot divide k^2-v^2 or k^2, and p cannot divide D. Since |a|,|b|<k/sqrt(D)<p/2, u^2 and w^2 have distinct residues modulo p. An isolated collision of k^2 with u^2 would give p-integral H+P1 and (P1 o P1)P1=0, contradicting the prime-local projector lemma. Thus w^2=k^2 mod p and C=H+P3 is p-integral.

The product support V1 V3 lies in V2+V3+V4, excluding both V1 and V7 (the sign mate of V1). Its Schur-product Gram consequently gives (P1 o P3)P1=0. Were P1 p-integral, C o P1 would be p-integral with eigenvalue 1/p on its range, impossible. Hence u^2 must collide with some other squared eigenvalue modulo p; it is nonzero modulo p, distinct from k^2,w^2, so necessarily u^2=v^2 mod p. The three residue classes are exactly {k^2,w^2}, {u^2,v^2}, and {0}. Both

    C=H+P3,  R=P1+P2

are p-integral orthogonal projectors by the isolated-group polynomial projector lemma.

## 2. Two quadratic product constraints

The Galois sign-conjugation theorem shows that first product support has loops only at the middle grade 4. Thus products of first eigenvectors of degree <=4 have only grades of the corresponding degree parity: from grade 0, each first multiplication changes grade by +/-1 except a loop at grade 4, which cannot be reached and traversed in fewer than five steps. In particular V1 V1 lies in V0+V2. The top projection of V1 V1 spans V2, so each V2 vector is a linear combination of quadratic first products and constants (there is no V1 component to subtract). Therefore V2 V2 lies in V0+V2+V4.

Restrict full vectors to the left bipartition side. Because u,v are nonzero, V1 and V2 project onto the whole ranges of P1 and P2 respectively. Grade V4, the zero eigenspace, projects to range(P0), while V0 projects to constants. Thus the following pointwise product inclusions hold on the p-coordinate space:

    range(P1) * range(P1) subset range(H)+range(P2),
    range(P2) * range(P2) subset range(H)+range(P2)+range(P0).

In particular for either i=1 or 2, the product of two vectors in range(P_i) has no P3 component, and projecting it by C produces just its constant mean.

## 3. Mod-p reduction forces a forbidden subalgebra

Let O=Z_(p), the rationals with denominator prime to p. For i=1,2 define the saturated O-lattice L_i=range(P_i) intersect O^p (the range here is taken over Q; these squared-eigenvalue projectors are rational). Let bar L_i be its reduction in F_p^p. Its dimension equals rank(P_i): over the DVR O a saturated submodule is a free direct summand, equivalently reduction has kernel p L_i. The range of the p-integral symmetric idempotent R has a free direct-summand lattice whose mod-p image bar R is nondegenerate for the dot product, because its image and kernel are complementary orthogonal subspaces. Both bar L_1 and bar L_2 lie in bar R.

For f,g in L_i with i=1,2, Section 2 gives C(f*g)=H(f*g)=(sum_j f_j g_j)/p times 1. Since C is p-integral, this constant vector is p-integral, so sum_j f_j g_j=0 mod p. Hence each bar L_i is totally isotropic. Their dimensions r1,r2 sum to dim(bar R); each is at most half that dimension by nondegeneracy. Therefore r1=r2, and both are maximal totally isotropic subspaces of bar R. They are mutually orthogonal by the original spectral orthogonality P1 P2=0, so they coincide:

    L = bar L_1 = bar L_2.

Consider W=span_Fp(1)+L, a subspace of the coordinatewise function algebra F_p^p. It is a subalgebra: for two elements of L, choose p-integral lifts f,g in L_1. Their product lies in range(H)+range(P2). Applying C gives its p-integral constant part, and applying R gives its p-integral P2 part, which reduces into L. Thus the reduced product lies in W. Constants preserve W as well.

Every element of W has coordinate sum zero modulo p: elements of L have zero sum by orthogonality to constants before reduction, and the sum of 1 is p=0. But W contains a nonconstant element, since L is nonzero and lies in the mod-p image of R while 1 lies in the disjoint image of C. Choose any nonconstant element of W and a nonempty proper level set of its coordinate values. By polynomial interpolation over F_p, the indicator of that level set belongs to W (it is a polynomial in that element with coefficients in F_p, and W is a unital subalgebra). Its coordinate sum is the size of the level set, strictly between 0 and p, so is nonzero modulo p. Contradiction.

This excludes the quadratic case. QED.

The remaining cyclic quartic case is not settled here. The proof technique is new: full Q quadratic products, p-integral grouped spectral projectors, isotropic reductions, and the impossibility of a nonconstant zero-sum unital function subalgebra on a prime number of coordinates. It may generalize to larger spectral sizes with the same modular pairing and product support. Proof is mathematical, not fully Lean formalized; external priority and independent review requested. No new original-problem count.

**Subsequent result:** [the cyclic quartic proof](bipartite-prime-nine-quartic-agent12.md) now excludes the remaining field action, completing Schur closure at nine eigenvalues and prime half-order.
