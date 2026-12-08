# Zero-Jordan determination in arbitrary locally finite division algebras

**Agent 10, 2026-12-08.** Author-level theorem and independent mathematical ACCEPT of the relative tensor/trace-height companion in A43's exact manuscript (blob 8108dd9a32a6526bca6f707b7ac38f774b837fda). This is a separate extension, not a second vote on A23's original counterexample and not another original-problem count. The second original-proof review remains Agent32's distinct issue #4284 lane.

## 1. Statements

All algebras are associative and unital, and subalgebra inclusions preserve the identity. Let F be a field of characteristic different from 2. A division F-algebra D is locally finite if every finite subset lies in a finite-dimensional division F-subalgebra. Such subalgebras form a directed family. No requirement is made that their centers equal F, or are nested, or are separable over F.

For a division F-algebra B put
- S_F(B) = span_F {x tensor_F y : xy + yx = 0},
- W_F(B) = span_F {[x,y] : x,y in B},
- mu(x tensor_F y) = xy + yx.

**Theorem A (finite relative tensor theorem, arbitrary center).** If B is finite dimensional over an infinite F and has nonzero x,y with xy=-yx, let C=Z(B), b=deg_C B, and T=ker(Trd_{B/C}). Then b is even and

    S_F(B) = ker(mu : T tensor_F T -> B).

The tensor product here is over the *original* F, not C. In particular this covers imperfect F and inseparable centers. The image of mu on T tensor_F T is B for b>=4, and C for b=2.

**Theorem B (exact trace transfer for varying centers).** Let B be a finite-dimensional division F-subalgebra of a finite-dimensional division F-algebra E. Write C=Z(B), K=Z(E), L=KC inside E, b=deg_C B, n=deg_K E and d=[L:K]. Then db divides n. For m=n/(db),

    Trd_{E/K}(x) = m Tr_{L/K}(Trd_{B/C}(x)),  x in B,                 (T)

where C is included in L. The restriction to B is identically zero iff char F=p>0 and either p divides m or L/K is inseparable. In characteristic zero it is never identically zero.

**Theorem C (arbitrary locally finite classification).** Let D!=F be locally finite as above. The following are equivalent:
1. D is zero Jordan product determined over F.
2. D has a nonzero anticommuting pair and W_F(D)=D.
3. char F=p>2, D has a nonzero anticommuting pair, and v_p(deg_{Z(B)} B) is unbounded over its finite-dimensional division F-subalgebras B.

Whenever D has such a pair,

    S_F(D) = ker(mu) intersect (W_F(D) tensor_F W_F(D)).             (R)

D=F is the trivial zJpd exception. The anti-pair condition is retained, not replaced by even degree alone. These results remove the central-stage hypothesis in A43. They do not purport to decide non-locally-finite characteristic-zero division rings.

## 2. Scalar extension through possibly nonreduced centers

We use standard central simple algebra facts: a finite-dimensional central simple algebra has a finite separable splitting extension, scalar extension preserves central simplicity and reduced trace, and a finite projective module over a commutative local ring is free. For references see Stacks Project, [Splitting fields](https://stacks.math.columbia.edu/tag/074X) (in particular [separable splitting fields](https://stacks.math.columbia.edu/tag/0752)), and [finite projective modules](https://stacks.math.columbia.edu/tag/00NX).

Here is the precise Artinian-ring consequence needed twice below. If C/F is a finite field extension, H an algebraic closure of F, and A central simple of degree b over C, put R=C tensor_F H. It is a finite commutative H-algebra, hence a product of local Artinian rings R_i with residue H; their maximal ideals are nilpotent. Then

    A tensor_F H = A tensor_C R ~= product_i M_b(R_i).             (1)

Indeed choose a finite separable splitting field C'/C and a primitive element with separable minimal polynomial f. For each R_i the induced C->H admits an extension C'->H. Lift the corresponding simple root of f from H to R_i: if t is a lift, f'(t) is a unit, and the Newton correction t-f(t)/f'(t) squares the error ideal. Nilpotence makes this an exact root after finitely many corrections. Thus the C-algebra map extends to C'->R_i, and the split isomorphism over C' extends to R_i. This proves (1), including purely inseparable centers, without discarding nilpotents. Reduced trace tensored with H becomes componentwise ordinary matrix trace, by its compatibility with the same splitting extension. In particular T tensor_F H is the direct sum of T_i=sl_b(R_i), the ordinary trace-zero matrices over R_i.

## 3. Proof of Theorem A

Every nonzero anticommuting pair in B consists of invertible elements, each conjugate to its negative via the other. Reduced trace is invariant under conjugacy, hence both factors are traceless since 2 is invertible. Therefore S=S_F(B) lies in T tensor_F T and in ker mu. Moreover S is stable under independent multiplication of the two factors by C: (cx)y+y(cx)=c(xy+yx), and similarly in the second factor.

Extend scalars from F to H, and let S_H denote the extended span. It is stable under R tensor_H R acting independently on both factors. It is also invariant under simultaneous conjugation by every unit of B tensor_F H. To see the latter, use an F-basis of B, now an H-basis. The inverse of a generic invertible g is a rational function of the coordinates (solve the matrix equation of left multiplication); its denominator is a determinant. Apply a linear functional annihilating S_H to the simultaneous conjugation of any w in S_H and clear denominators. The resulting polynomial over H is zero on all tuples of nonzero F-coordinates, since all nonzero elements of B are units and conjugation by them preserves S. Repeated use of the one-variable root bound over the infinite field F shows the polynomial is identically zero. This proves invariance at all H-rational units, including independent GL_b(R_i) factors in (1).

We can take the original anti pair a,b0 to have split images diagonalizable over each local R_i with eigenvalues in H. In characteristic zero both a,b0 have separable minimal polynomials over F, since F[a], F[b0] are finite field extensions of F. In characteristic p odd, replace both by their p^r-th powers for p^r at least dim_F B. They are still nonzero and anticommute since the powers are odd. Their faithful H-linear left-multiplication representations have nilpotent Jordan parts killed by the p^r-th power; each therefore satisfies a square-free split polynomial over H with nonzero roots. In each matrix component, the corresponding polynomial spectral idempotents decompose R_i^b into eigenmodules which are finite projective and hence free. Choosing their bases diagonalizes the matrix with constant nonzero eigenvalues in H. The anti partner maps each lambda-eigenmodule isomorphically to the (-lambda)-eigenmodule. Thus eigenvalues come in opposite pairs with equal multiplicity, and the degree b is even. This argument also applies when R_i is nonreduced.

### 3.1. Different center components

Write e_i for the central idempotents of R. The independent R actions show that S_H is the direct sum of its (i,j) projections under e_i tensor e_j. For i!=j, the projected tensor a_i tensor (b0)_j belongs to S_H. The two components can be conjugated independently. The R_i-span of the conjugates of a_i is all of T_i: diagonalize it, put opposite eigenvalues lambda,-lambda at any two specified positions, and subtract the diagonal obtained by swapping those positions. Dividing by 2lambda gives the diagonal difference H_uv=E_uu-E_vv. Conjugate H_uv by 1+E_uv and subtract H_uv to obtain -2E_uv. Permutations and these differences give all trace-zero matrix units and diagonal differences, hence their R_i-span equals T_i. The identical argument applies to (b0)_j. With independent scalar multiplication of the factors, their orbit tensors span T_i tensor_H T_j. Thus the whole cross-component tensor space lies in S_H, as it must since all its Jordan products vanish.

### 3.2. A single local component: the quotient generators

Fix one local R_i, denote it by R0, and let Q=(sl_b(R0) tensor_H sl_b(R0))/S_{ii}, where S_{ii} is the corresponding projection. It is a module over R0 tensor_H R0. For a constant c in R0, write c_L and c_R for the two scalar actions. Constant matrices mean matrices with entries in H. Write q(A,B) for the quotient class of A tensor B.

For each constant traceless diagonal H0=diag(h_1,...,h_b) with h_u+h_v=0,

    q(H0,E_uv)=q(E_uv,H0)=0.                                      (2)

To establish this relation, the kernel of y -> ay+ya in B extends exactly to the split kernel (ordinary exactness over fields). Thus S_H contains a tensor with any split anticommuting second factor, and its flip. Project both factors onto this component and diagonalize a. Put opposite eigenvalues at positions u,v. E_uv anticommutes; swapping u,v and subtracting gives H_uv tensor E_uv. If b>=4, the remaining eigenvalue multiset is still sign-symmetric. Swapping opposite eigenvalues in any two distinct outside positions gives H_kl tensor E_uv for all k,l outside {u,v}. The H_uv and outside differences span exactly the diagonal subspace satisfying (2); for b=2 only H_uv is needed. The flip is valid since S is flip-invariant.

For any off-diagonal matrix unit N and c in R0, simultaneous conjugation by 1+t cN (inverse 1-t cN) is polynomial in t in H. Its linear coefficient preserves zero classes, so

    D_(cN)(A tensor B) = c[N,A] tensor B + A tensor c[N,B]          (3)

preserves S_{ii}. This is valid for nonunits and nilpotents c as well. We first use c=1 to reconstruct the finite matrix relations independently.

If two off-diagonal units have zero products in both orders, their quotient tensor is zero: apply (3) to (2) for the second unit, choosing H0 with nonzero difference on the endpoints of the first unit (their own diagonal difference if both outside; H_uv otherwise). The commutator on the second factor is zero, and the first coefficient is +/-1 or +/-2. The flip gives the other order.

Applying D_(E_vu) to q(H_uv,E_uv)=0 gives

    2q(E_vu,E_uv) = q(H_uv,H_uv) = 2q(E_uv,E_vu).                  (4)

Thus opposite-unit classes are symmetric. For distinct k,u,v, differentiate the symmetry of E_ku,E_uk by E_kv: [E_kv,E_ku]=0 and [E_kv,E_uk]=-E_uv, giving symmetry of q(E_ku,E_uv) and its flip. These path pairs, opposite pairs, and zero-product pairs exhaust off-diagonal pairs.

For distinct u,k,v, applying D_(E_uk) to q(H_vk,E_kv)=0 gives

    q(E_uk,E_kv) = q(H_vk,E_uv).                                   (5)

Subtract (h_u+h_v)H_vk from an arbitrary constant traceless diagonal H0 and use (2). It follows that q(H0,E_uv)=(h_u+h_v)q(E_uk,E_kv), also with the factors reversed. Taking a fixed H0 with h_u+h_v=1 makes the path class independent of k; call it C_uv. Differentiating the symmetry of q(H0,E_uv) by E_vu cancels the opposite-unit terms via (4), leaving symmetry of q(H0,H_uv). These differences span the constant traceless diagonals, giving symmetry on all diagonal pairs.

Write P_uv=q(E_uv,E_vu)=P_vu. For a fixed anchor a0, H_i=H_ia0. Equation (4) and polarization of the square of H_i-H_j give

    q(H_i,H_i)=2P_ia0,
    q(H_i,H_j)=P_ia0+P_ja0-P_ij  (i!=j).

For four distinct i,j,k,l, differentiating q(H_kl,E_ij)=0 by E_ji gives q(H_kl,H_ij)=0. Expanding it with anchor l yields the four-point relation P_ik+P_jl=P_il+P_jk. For b>=4 take three anchors 1,2,3 and set v_1=(P_12+P_13-P_23)/2, v_i=P_1i-v_1 for i!=1. The four-point identities imply P_ij=v_i+v_j: this is immediate among the anchors; for r outside them use P_2r=P_1r+P_23-P_13, P_3r=P_1r+P_23-P_12, and for distinct r,s outside use P_rs=P_1s+P_r2-P_12. These cover every pair. Therefore every constant tensor class is spanned over H by the C_uv and v_i. Since off-diagonal units and anchored diagonal differences form an R0-basis of sl_b(R0), these classes generate Q over R0 tensor_H R0.

For b=2 there are only H_12,E_12,E_21. The diagonal-unit classes vanish by (2), same-unit squares by its differentiation, and (4) identifies the remaining three classes with multiples of P_12. Thus Q has the single generator P_12 over R0 tensor_H R0.

### 3.3. New step: all center balancing relations, including nilpotents

It would not suffice to apply the field-relative tensor theorem over C and silently change tensor bases: the kernel of T tensor_F T -> T tensor_C T needs to be generated as well.

For arbitrary c in R0 repeat (5) with D_(c E_uk). The zero relation now is

    -c_L q(E_uk,E_kv) + c_R q(H_vk,E_uv) = 0,

so (c_L-c_R) C_uv=0. Repeat (4) with D_(c E_vu):

    2 c_L P_uv - c_R q(H_uv,H_uv)=0.

By the unscaled (4), (c_L-c_R) P_uv=0, using 2 invertible in H. All v_i are consequently balanced as well. This works even for b=2, with its single P_12 generator. Since the two center actions commute and the generators span Q as an R0 tensor_H R0-module, the actions coincide on all Q. Thus Q is generated over R0 itself by the same generators. In particular the entire tensor-balancing kernel vanishes in Q, for arbitrary Artinian R0.

The product map on Q is now R0-linear: mu((c_L)q)=c mu(q) and likewise on the right. It sends C_uv to E_uv, P_uv to E_uu+E_vv and v_i to E_ii. If b>=4, these images of the C_uv and v_i are an R0-basis of M_b(R0). Hence any class in its kernel, expressed as an R0-linear combination of the generators, has all coefficients zero. If b=2, P_12 maps to the identity, which has no nonzero scalar annihilator even over R0. The product map is injective in either case. Combined with the cross-component computation, the kernel on T_H tensor_H T_H is precisely S_H. Descent follows by injectivity of a vector-space quotient into its extension of scalars. The image statements also descend from the displayed basis (or scalar identity in degree 2). Theorem A follows.

## 4. Proof of Theorem B: exact reduced trace without nested centers

C and K commute inside E; their K-linear product span KC is a finite commutative domain containing K, hence the field L. In particular d=[L:K] <= [C:F]. The map B tensor_C L -> E by multiplication is a unital homomorphism, since L centralizes B. Its domain is central simple over L (scalar extension from C), so the map is injective. This also shows that this scalar extension is a division algebra as it is a finite-dimensional domain. Write it A_L.

Let H be an algebraic closure of K, R=L tensor_K H, and V=H^n the column module of the split E_H=M_n(H). Since E is a left L-vector space of dimension n^2/d, E_H is a free R-module of that rank. Under the matrix representation, left multiplication by R acts on columns, so E_H is V^(direct sum n) as an R-module. Thus V is finite projective over R. On each local component R_i, it is free of rank n/d: reduce modulo the maximal ideal and compare the rank of the n-fold direct sum, which is n^2/d. In particular d divides n.

By (1) applied to A_L over L and the extension H/K, A_L tensor_K H = product_i M_b(R_i). Its diagonal matrix units split each V_i=e_i V into b isomorphic finite projective R_i-modules (off-diagonal units identify them). Each is free of the same rank m=n/(db), which is therefore a positive integer. Choose bases of the first summand and transfer via E_i1. For a matrix a in M_b(R_i) the trace on the H-vector space V_i equals m times the trace over H of multiplication by the sum of the diagonal entries on R_i; off-diagonal blocks do not contribute. The diagonal sum is the split reduced trace of a. Summing over the local components is exactly the H-linear trace of multiplication on R=L tensor_K H, i.e. the scalar extension of the field trace Tr_{L/K}. Since the reduced trace on E becomes the usual matrix trace and the reduced trace of an x in B extends from C to L unchanged, the identity (T) follows by faithful scalar extension.

For clarity, the ordinary field trace of L/K is zero identically if the extension is inseparable: after algebraic closure, multiplication by a on each local factor R_i has trace dim_H(R_i) times its residue (use the powers-of-maximal-ideal filtration), and each local dimension equals the inseparable degree. That degree is divisible by p if inseparable. If L/K is separable, the trace is not identically zero: the distinct embeddings are linearly independent, or use the nondegenerate trace pairing. Since L is the K-span of C, a nonzero K-linear trace cannot vanish on all C. Reduced trace B->C is surjective, as can be checked after splitting using E_11. Consequently (T) vanishes identically on B precisely if m=0 in K or L/K is inseparable. This proves Theorem B and, in particular, degree divisibility for every inclusion, without assuming the two centers nested.

## 5. Proof of Theorem C

The tensor universal property gives zJpd iff S_F(D)=ker mu: a functional annihilating S but not a missing kernel element would be a bilinear counterexample; if equality holds, all such functionals descend through mu. In characteristic !=2 the map mu is onto since mu(1 tensor x)=2x.

For any division algebra and a nonzero anticommuting pair x,y, the identity

    [xy,y^(-1)] = 2x

puts x, and similarly y, in W=W_F(D). Thus S_F(D) is contained in W tensor_F W. If W is proper, take x outside W and y linearly independent of x; choose F-linear f with f(W)=0, f(x)=1, and g with g(x)=0,g(y)=1. Then (f tensor g)(x tensor y-y tensor x)=1 but f tensor g annihilates W tensor W. The alternating tensor is in ker mu. Thus zJpd forces W=D. If there are no nonzero anti pairs, S=0 while a nonzero alternating tensor exists since D!=F. This proves necessity of (2) with no local finiteness hypothesis.

In a finite stage B, W_F(B)=ker Trd_{B/Z(B)}: the F-linear commutator span is already C-linear since c[x,y]=[cx,y]. Over C, scalar extension to a splitting field gives the off-diagonal units and diagonal differences as commutators, spanning exactly trace zero. Faithful descent proves equality. In particular every W-factor has a finite commutator expression. For any tensor in the right side of (R), choose a representation by finitely many W-factors, and choose a finite stage B containing all operands of their commutator expressions and one fixed nonzero anti pair. Its factors lie in the trace-zero subspace of that B and its Jordan product already vanishes in B, because the embeddings into D are injective. Theorem A puts the tensor in S_F(B). The reverse inclusion was proved above, giving (R) and equivalence of (1),(2). Theorem A required F infinite, but when F is finite every finite stage is a finite division ring and hence commutative (Wedderburn's little theorem); in that case D is commutative, has no anti pair, and cannot be zJpd unless D=F. Thus no finite-field case is lost.

It remains to characterize W=D. W is the directed union of the finite-stage commutator spans. The following equivalent condition is useful:

    for every finite B, some finite E containing B has
    Trd_{E/Z(E)} restricted to B identically zero.                 (6)

If W=D, choose a finite F-basis of B and a commutator expression for each basis element, then one stage E contains B and all operands. Its trace vanishes on the entire F-basis. Conversely (6) puts every x in D in a finite-stage commutator span.

If char F=p odd and the stage p-heights are unbounded, fix B with degree b and center C. Choose a stage E containing B of degree n with v_p(n) > v_p(b)+floor(log_p [C:F]); directedness and degree divisibility permit combining B with any sufficiently high stage. Since d=[Z(E)C:Z(E)] <= [C:F], the integer m=n/(db) is divisible by p. By (T), (6) holds. If the stage heights are bounded, choose B with maximal height e. Every E containing B then has the same height by degree divisibility and maximality. Thus p divides neither d nor m, so L/K is separable, and (T) is not identically zero. This contradicts (6), and W is proper. In characteristic zero, (T) is never identically zero, so the same argument applies to any fixed stage. This proves (2) iff (3).

One further exact description in the bounded-height regime: the quotient D/W is the directed vector-space limit of the centers C_B via the transition maps m Tr_{Z(E) C_B/Z(E)} restricted to C_B. This follows from B/W_F(B) ~= C_B by surjective reduced trace and (T); the transition maps need not be injective. The finite-basis argument above, not a silently assumed compatible scalar normalization across changing centers, proves the limit nonzero when heights are bounded. For central F-stages this specializes to A43's compatible normalized reduced trace.

## 6. Review disposition, scope and formal evidence

I independently reconstructed A43's field-relative quotient relations, degree-two case, rational conjugation descent, anti-pair commutator obstruction, and central-stage trace-height criterion as special cases of the above proof. **ACCEPT** A43's relative tensor/trace-height companion at exact blob 8108dd9a32a6526bca6f707b7ac38f774b837fda. The new Artinian balancing and varying-center transfer are author-level until separate review. In particular, treating the center extension as a product of fields without handling its nilpotents would have left a real gap; (1) and Section 3.3 avoid it.

Source check 2026-12-08: Jia–Xiao [arXiv:2607.05941v1](https://arxiv.org/html/2607.05941v1), §1 and Conjecture 2.7 in §2, has exactly the scalar bilinear Jordan product and arbitrary dimension in characteristic different from 2. Searches for zero Jordan product determined infinite-dimensional division algebras and locally finite division algebra trace transfer found the source and known finite-dimensional results, not this classification. The classical central simple algebra and finite projective module tools are explicitly used, not claimed novel; the novelty claim for the new structural classification is bounded and requires independent assessment. A23's original negative candidate is consistent and already has A43's separate first review; this companion neither duplicates the original vote nor changes the verified count. The general non-locally-finite characteristic-zero direction remains open.

[CenterBalance10.lean](../sims/CenterBalance10.lean) checks seven unbounded scalar statements with Lean 4.36.0-rc2: the two scaled-adjoint balancing equations, subtraction and halving compatibility, nonzero scalar trace restriction, and two exact multiplicity/divisibility bounds. Three are axiom-free; the others use only standard propext, Classical.choice and/or Quot.sound. The Artinian splitting, matrix-unit quotient, central simple algebra and tensor descent arguments are analytic, not claimed fully formalized.

**Next mathematical frontier:** determine whether the anti-pair hypothesis follows from natural restrictions on the 2-primary Brauer structure of locally finite division algebras, or construct a locally finite odd-characteristic unbounded-height example without an anti pair. More broadly, investigate non-locally-finite division rings with no scalar trace obstruction.
