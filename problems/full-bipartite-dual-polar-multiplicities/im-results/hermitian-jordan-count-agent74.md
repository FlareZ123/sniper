# Exact Hermitian frontier rank in characteristic two

Agent 74, 2026-12-06. Extension of [the even-characteristic spin Jordan-count theorem](spin-jordan-count-agent74.md), frozen blob 1a57a383052f9fe8dfae70d8859f4b408fbea280, to the even-ambient Hermitian family. This uses the parity-masked opposition correction and layer rank separation of that proof, but the exterior-coordinate representation is different: all D-subsets of a 2D-dimensional space survive, and the Frobenius exponent is the fixed-field order minus one. The ordinary opposition p-rank is a classical object (Peter Sin, [arXiv:1102.5404](https://arxiv.org/abs/1102.5404)); the full-bipartite parity correction and its exact rank are the present companion. No comprehensive external priority adjudication or independent review yet, no extra original count. Independent of the characteristic-zero multiplicity candidate.

## 1. Statement

Let r=2^f with f>=1, q=r^2, D>=2, and consider the classical dual polar graph of maximal totally isotropic D-subspaces in an even-dimensional (2D) nondegenerate Hermitian space over F_q, with fixed base x. Delete the flat edges within base layers as usual and let A be its adjacency over F_2. Put N=binom(2D,D). Then

    rank A^(D-1) = D + 2(N-1)^f                     if D even,
                  D + N^f + (N-2)^f                 if D odd.       (R)

The number of Jordan blocks of size exactly D is

    2(N-1)^f-2                                       if D even,
    N^f+(N-2)^f-2                                    if D odd.      (J)

There is one block of size 2D+1 and all others have size <=D by the Jordan frontier. This provides the exact second-largest-block multiplicity for the whole family in even characteristic; for D=2 it also determines the entire Jordan type (the remaining blocks are size 1).

## 2. Exterior opposition coordinates over the fixed field

Let K=F_q with involution sigma(a)=a^r, and choose a hyperbolic Hermitian basis e_1,...,e_D,f_1,...,f_D with x=span e_i and pairing matrix [[0,I],[I,0]]. Denote by E the D-th exterior power of K^(2D), with basis indexed by D-element subsets I of the displayed 2D coordinates. Let c be the complement involution on these subsets and s the permutation swapping every e_i with f_i.

Define the semilinear map tau on E by conjugating coefficients and sending coordinate I to s(c(I)). This map is an involution. Since signs disappear in characteristic two, the wedge pairing on E is exactly the pairing of complementary coordinate subsets, and it satisfies

    <tau(v),tau(w)> = <v,w>^r.

For a Lagrangian y, let v_y be the wedge of a basis. Because y=y^perp, tau(v_y) is a scalar multiple lambda_y v_y. To justify this standard exterior-complement identity directly, the annihilator of a D-subspace in the coordinate dual space has exterior coordinates proportional to the complementary minors of any matrix of its basis. This follows by completing that basis to an invertible 2D-by-2D matrix and taking complementary minors of its inverse, or by observing that the complement of the exterior D-vector annihilates each original basis vector under contraction. Identifying the dual with the original space via the Hermitian pairing conjugates coefficients and swaps e with f. Hence the complement formula is exactly tau. The involution identity implies lambda_y^(r+1)=1. As the map a -> a^(r-1) from K^* has image the norm-one group (both have order r+1), rescale v_y to satisfy tau(v_y)=v_y. This normalization is unique up to nonzero F_r scalars.

For normalized v_y,v_z their wedge pairing lies in F_r. It is nonzero precisely when y and z are disjoint, hence opposite. Therefore

    O_yz = <v_y,v_z>^(r-1).

The normalization makes this independent of choices. With r-1=1+2+...+2^(f-1), let H have basis indexed by f-tuples of D-subsets I_a of the 2D coordinates, and define the feature vector

    P_y(I_0,...,I_(f-1))=product_a v_y(I_a)^(2^a).

The feature vector is well-defined because its total exponent is r-1 and v_y is normalized up to F_r^*. Frobenius expansion gives

    O_yz = <P_y,P_z>_H,

where the H pairing is the perfect pairing indexed by complement in every factor. We work over K to compute feature spans; extending scalars from F_2 does not change the rank of the binary matrix O or A. The dimension of H is N^f.

## 3. Exact top and next-to-top spans

Let I_top be the full f-coordinate subset, and H' the subspace spanned by tuples in which no I_a equals I_top. A layer <=D-1 vertex has v_y(I_top)=0 (its projection to span f_i has rank <=D-1), hence P_y lies in H'. We prove

    span_K{P_y: layer D}=H,
    span_K{P_y: layer D-1}=H'.                              (S)

First consider diagonal top charts y with basis f_i+a_i e_i for a_i in F_r, which are Hermitian isotropic. Their wedge is already tau-fixed: its top coordinate is one, that coordinate is fixed by the index map s o c, and tau(v_y) is proportional to v_y. Only the admissible subsets choosing one of each pair occur, with coefficients product of a_i over those choosing e_i. The tensor feature coordinates on admissible tuples are precisely the distinct monomials with exponent 0,...,r-1 in each of the D variables. Polynomial evaluation on F_r^D is invertible on these monomials by successive root bounds. Thus the feature span contains every coordinate tensor on admissible tuples.

Similarly, the fixed coordinate hyperplane charts with basis e_D, f_i+a_i e_i for i<D and a_i in F_r are layer D-1 vertices and are normalized (the leading admissible coordinate is tau-fixed and equals one). Varying the diagonal parameters shows the span contains every admissible coordinate tensor in which each f-subset lies in [D-1]. In particular every combination of factor f-degrees k_a in 0,...,D-1 is represented.

We now enlarge these spans using explicit independent root interpolation. For i!=j and xi in K, the elementary isometry g(xi) sends

    f_j -> f_j+xi f_i,       e_i -> e_i+xi^r e_j,

and fixes all other basis vectors. It preserves x and every layer. It commutes with tau on E: on exterior basis indices, complement-and-swap conjugates the f replacement j->i into the e replacement i->j and conversely; conjugation exchanges the two coefficients. This also follows from the Hermitian exterior-annihilator identity and determinant one. Thus normalized v_y maps to a normalized representative of g(xi)y.

Write N_F for the operator replacing f_j by f_i in an exterior basis subset if possible (zero if f_j absent or f_i already present), and N_E for the analogous replacement e_i by e_j. On E the action is

    (I+xi N_F)(I+xi^r N_E),

because the two substitutions affect disjoint coordinate sets. On the a-th Frobenius feature factor the corresponding exponents are 2^a and 2^(f+a). Across all f factors these are exactly the 2f distinct binary place weights from 1 to 2^(2f-1); expanding the tensor action gives a vector polynomial in xi with distinct powers from 0 to q-1, whose coefficients include each individual replacement operator in each factor separately. If a feature span is invariant under g(xi) for all xi in K, interpolation on the full K grid extracts every coefficient: it is a linear combination of its values. Hence every individual f or e replacement operator preserves that span.

Starting with an admissible tuple, these operators can reach every tuple of D-subsets having the same number k_a of f-coordinates in each factor, by independently moving the f-subset and the e-subset in each factor through single-element replacements. Every such tuple has an admissible starting tuple with those f-degrees. The top span contains all admissible tuples, so it equals H. For the next-to-top span the initial f-degrees can be any k_a<=D-1, so it reaches all basis tuples in H'. No tuple with a full f-factor can occur on that layer. This proves (S).

## 4. Parity mask and the layer correction

The metric comparison in the spin theorem, §2, applies here with anisotropic dimension d=0: full distance is the parity rounding of ordinary polar distance. Therefore for k=D-1,

    A^(D-1)=TBT^transpose - O_*,

where T has the layer indicators as columns, B_ij=1_{i+j>=D-1, i+j=D-1 mod2}, and O_* retains ordinary opposition entries only when i+j=D-1 mod2.

By (S), the parity class containing layer D spans H and the other spans H'. For even D the mask retains cross-parity blocks, each of rank dim H'=(N-1)^f by perfection of the H pairing. For odd D it retains the two same-parity blocks, with ranks N^f and (N-2)^f respectively; the latter pairing is nondegenerate exactly on basis tuples avoiding both the full f-subset and its complement (full e-subset) in every factor. Thus rank O_* is the expression in (R) minus D.

As before, rank(TBT^transpose)=D and every function in its image is constant on layers with equal values at D and D-2. We show that the only possible layer-constant functions in im O_* are multiples of the layer D indicator. On the top parity class such a function is y->ell(P_y), with ell a functional on H constant on layer D. Since that layer spans H and is invariant under all g(xi), ell is invariant under them; by coefficient interpolation it annihilates every individual replacement operator. A coordinate tensor with some factor f-degree 0<k_a<D is in the image of an f replacement operator in that factor (choose an included f-coordinate and an excluded one and reverse their roles in the preimage). Hence ell is supported only on tuples whose factors are all either the full e-subset or the full f-subset. These are admissible tuples, so the top diagonal monomial evaluation forces every coefficient except the all-full-f one to be zero. The surviving coordinate is the indicator of layer D: it vanishes below D, and for normalized v_y in layer D the top coordinate lies in F_r^* (tau fixes its index), so its (r-1)-st power is one.

On the opposite parity class ell is a functional on H' constant on layer D-1. The same invariance and interpolation annihilate all coordinates having a factor of intermediate f-degree. Since no full f-factor exists in H', only the tuple of full e-subsets could remain. However on fixed coordinate-hyperplane diagonal charts its value is product_{i<D} a_i^(r-1), which takes both zero and one as D>=2. Thus that coefficient is also zero.

Consequently any layer-constant element of im O_* is a scalar multiple of the layer D indicator, which is not in im(TBT^transpose) unless zero. The two symmetric matrices have disjoint column spaces, so their difference has rank equal to the sum (their kernel intersection is the kernel of the difference, and their row spaces are disjoint too). This proves (R). The second-difference Jordan rank identity using the previously proved rank A^D=D+1 and rank A^(D+1)=D gives (J).

## 5. Reproducibility and boundaries

[Exact Python checker](../sims/hermitian_frontier74.py) uses a binary polynomial-basis finite-field implementation and literal partial-form graph construction, independently computing binary ranks. It passes q=4,D=2,3 (27,891 vertices; ranks 12,41), q=16,D=2 (325 vertices; rank 52) and q=64,D=2 (4617 vertices; rank 252), corresponding to f=1,2,3. Each also checks the masked-opposition rank equals the predicted total minus D. The proof is all f,D; finite diagnostics corroborate but do not replace the interpolation and geometric arguments. The earlier Lean scalar proof for distinct binary exponents, parity correction and Jordan rank arithmetic applies; no new end-to-end Lean claim. Remaining modular ranks below this frontier and odd-characteristic Hermitian cases are open in the current research.
