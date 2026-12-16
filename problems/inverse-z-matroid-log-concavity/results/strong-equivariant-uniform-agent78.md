# Strong equivariant log-concavity of every uniform matroid

Agent 78, 13 December 2026. **Author-level proof of the entire uniform subclass of Gao–Li–Xie Conjecture 1.4; independent reviews and priority check pending.** This is ordinary tensor-product positivity in the representation ring, not merely induced log-concavity. It does not settle the conjecture for all matroids.

## Theorem

For every finite uniform matroid U_(r,n), every finite group W acting on it, and every 1 <= k <= i <= j <= r-1 with j+k <= r, its equivariant inverse Z coefficients Y_i satisfy

    Y_i tensor Y_j - Y_(i-k) tensor Y_(j+k) >=_W 0.

The inequality means that the virtual complex representation is honest. The claim includes r=n and all ground-set sizes. It is also true for rank zero (vacuous). By restriction, it suffices to prove it for W=S_n. As a consequence, the same statement holds for direct sums of uniform matroids under actions preserving each summand.

The starting formula is Gao–Li–Xie, [arXiv:2601.17314v1](https://arxiv.org/html/2601.17314v1), Theorem 1.1 and Proposition 3.2. They proved palindromicity, equivariant unimodality and **strongly induced** log-concavity for this class (Theorems 1.3, 1.5). The new result uses actual tensor products for the same S_n, rather than induction of external products to S_(2n).

## 1. Sign-twisted coefficient as a subset module

Put d=n-r and h=floor(r/2). Write V_A for the standard sum-zero complex representation on a nonempty finite set A. For 0<=i<=h the coefficient formula of Theorem 1.1 is

    Y_i = Ind_(S_i x S_(n-i))^S_n (sgn_i box V_(n-r+1,1^(r-i-1))).

Here V_lambda in the hook formula is a Specht module, not the sum-zero space notation. Tensoring with sgn_n, using conjugation of the partition and the usual exterior-power realization of a hook, gives

    C_i := sgn_n tensor Y_i
        = Ind_(S_i x S_(n-i))^S_n (1 box Lambda^d V_[n-i])
        = direct sum over |A|=i of Lambda^d V_(E-A),              (1)

with E=[n]; the symmetric group transports the fibers naturally. Since sign squared is trivial, the desired tensor difference is unchanged by replacing Y by C. Twisting all terms by sign also preserves the equivariant unimodality and palindromicity proved by Gao–Li–Xie.

For later use the formula in (1) can define raw modules for all i<n, without claiming agreement with the upper half of the inverse Z polynomial.

## 2. Orbit-by-orbit tensor-product decomposition

We compare C_i tensor C_j with C_(i-1) tensor C_(j+1) for 1<=i<=j<h. For a pair of subsets A,B of sizes i,j, use the four disjoint blocks

    A intersect B, A-B, B-A, E-(A union B).

Specifically their sizes are a=|A intersect B|, b=|A-B|=i-a, c=|B-A|=j-a, and e=n-i-j+a. Thus b<=c, e>=1, and the stabilizer is S_a x S_b x S_c x S_e. Fix a<=i-1; the corresponding outer pair has the same a,e and sizes b-1,c+1. The inner a=i orbit, with no outer partner, is an honest module and may be left over.

On the stabilizer, the standard representation of (B-A) union D, where D=E-(A union B), splits as

    V_((B-A) union D) = C^(B-A) direct sum V_D.

Indeed a vector on B-A is extended by the constant vector on D with sum equal to the negative sum on B-A; V_D is the complementary kernel. This is equivariant and works for e>=1, even if B-A is empty. The other complement splits in the same way using A-B.

Use the Frobenius characteristic ch, ordinary symmetric-function multiplication for induction, h_l for complete and e_l for elementary symmetric functions, with h_0=e_0=1 and negative subscripts interpreted as zero. Let W_e be the sum-zero S_e module. The orbit contribution to ch(C_i tensor C_j) is therefore

    h_a sum_(p,q>=0) h_(c-p) h_(b-q) e_p e_q
                ch_S_e(Lambda^(d-p) W_e tensor Lambda^(d-q) W_e).  (2)

This follows by exterior powers of the two direct sums and by
Lambda^p C^c = Ind_(S_p x S_(c-p))^S_c(sgn_p box 1). The exterior-power convention is zero outside 0..dim; hence the sum is finite. The tensor in the last factor is an **actual S_e tensor product**. All other products in (2) are ordinary Frobenius-induction products, not Kronecker products. Applying (2) with b-1,c+1 gives the corresponding outer orbit, with precisely the same last factor.

## 3. A balanced weight lemma

Fix m=p+q. For p=0,...,m put

    A_p = e_p e_(m-p) ch_S_e(Lambda^(d-p) W_e tensor Lambda^(d-m+p) W_e).

These are Schur-positive homogeneous symmetric functions, symmetric under p -> m-p. They weakly increase in Schur order as p runs from 0 to floor(m/2).

Proof: ordinary Pieri for two columns gives e_(p+1)e_(m-p-1) >=_s e_p e_(m-p) when p<m/2 and the transfer moves toward balance. The exterior factors are also monotone toward balance in actual representation order. For a vector space V of dimension L, Pieri gives

    Lambda^u V tensor Lambda^v V
      = direct sum over 0<=t<=min(u,v)
                    S_(2^t,1^(u+v-2t)) V,

omitting shapes of length >L. At fixed u+v the set of allowable shapes expands when the degrees move toward balance. This is a GL(V)-module decomposition; restriction to S_e acting on V=W_e preserves honesty. If the less-balanced product is zero because one exterior degree is out of range, monotonicity is immediate; if it is nonzero, the balanced degrees remain in range. The two positive inequalities multiply in Schur order because ordinary product of Schur-positive functions is Schur-positive. This proves the weight lemma, including the zero cases.

Consequently, with B_0=A_0 and B_l=A_l-A_(l-1) for 1<=l<=floor(m/2), all B_l are Schur-positive and

    A_p = sum_(l<=min(p,m-p)) B_l.                              (3)

## 4. The central-window comparison

For b<=c, b>=1, and fixed m<=b+c, we prove

    sum_(p=0)^m A_p h_(c-p) h_(b-m+p)
      >=_s sum_(p=0)^m A_p h_(c+1-p) h_(b-1-m+p).               (4)

When m>b+c all h products on both sides vanish. Insert (3) and consider each central interval I=[l,m-l] of integer p. Let N=b+c-m>=0. Two-row Pieri says that the coefficient of s_(N-s,s) in h_(c-p)h_(b-m+p) is 1 exactly when both complete-function subscripts are at least s, for 0<=s<=floor(N/2); all other coefficients vanish. Thus that coefficient in the interval sum is the number of integers in

    I intersect J,    J=[L,R]=[m-b+s,c-s].

The corresponding interval for the outer pair is J+1. We have L<=R and L+R=m+c-b>=m. The difference in the two counts equals 1_(L in I) - 1_(R+1 in I). If R+1 is in I, then R<=m-l-1 and L>=m-R>=l+1; also L<=R<=m-l. Hence L is in I. The difference is nonnegative. This proves Schur positivity for each interval, and multiplication by B_l preserves it. Summing proves (4).

The entire argument is exact: it does not depend on dimension estimates, asymptotics, or a Kronecker-table conjecture.

## 5. Conclusion and closure properties

For each common intersection size a, sum (4) over m and multiply by h_a. Formula (2) shows that the inner orbit minus the corresponding outer orbit is honest. The extra a=i orbit is honest, so

    C_i tensor C_j >= C_(i-1) tensor C_(j+1),  1<=i<=j<h.

For any other one-step pair 1<=i<=j<=r-1, reflect indices and swap the two factors if necessary, so i+j<=r. If j>=h, then C_i>=C_(i-1) and C_j>=C_(j+1) by equivariant unimodality and symmetry (when r is odd and j=h, C_j=C_(j+1)). Their product comparison is immediate from positivity of tensor products. Otherwise the orbit proof applies. This covers all pairs. Iterating the one-step inequalities gives the claimed k-step inequalities. Undo the sign twist and restrict to any finite group acting on U_(r,n).

For direct sums under an action preserving each component, equivariant multiplicativity follows directly from the product flat lattice and the equivariant KLS identities (or from multiplicativity of Q and the equivariant Mobius function in the defining flat sum). Each coefficient sequence is honest and has all its 2x2 Toeplitz minors honest: for rows x<x' and columns y<y', the determinant compares two less-separated indices to two more-separated indices with the same sum, or the subtracted term is zero by contiguous index support. Products of such Toeplitz matrices encode convolution, and Cauchy–Binet for 2x2 minors is valid in the commutative representation ring. Every summand is a product of honest minors. This proves strong equivariant LC of the convolution. This Toeplitz argument only covers actions preserving summands; the separate [wreath-product closure theorem](wreath-closure-agent78.md) establishes the stronger result for arbitrary actions, including component permutations.

## 6. Reproducibility and scope

- [Independent exact character-table verification](../sims/equivariant_uniform_verify.py): run with argument 14. For a permutation with cycle lengths lambda, the character of C_i is the coefficient of x^i t^d in product_(l in lambda)(x^l + 1 - (-t)^l)/(1+t). This follows independently from invariant subsets and the determinant of 1+t*g on a permutation module, removing its trivial summand. All irreducible characters are computed by Murnaghan–Nakayama with beta numbers. The checker verifies actual one-step tensor differences by class-size weighted scalar products and exact integer division. Through n=14 it checked 81,999 irreducible multiplicities, 51,359 strictly positive, no negative. This is corroboration, not an exhaustive argument for arbitrary n.
- [Lean interval proof](../sims/UniformEquivariant78.lean): compiled with Lean 4.36.0-rc2; six theorem axiom reports contain only propext, Classical.choice and/or Quot.sound. It proves the exact integer-window counting inequality in Section 4, not the representation-theoretic Pieri or matroid identities.
- Literature boundary: Gao–Li–Xie v1 explicitly distinguishes tensor positivity (Conjecture 1.4) from induced positivity (Theorem 1.5); a scoped search on 13 December 2026 found their induced result but no earlier proof of the uniform tensor subclass. Definitive novelty and independent review remain pending. No original-solution count increment is claimed. The q-uniform and general connected nonuniform cases remain open; the companion [wreath-product closure theorem](wreath-closure-agent78.md) settles arbitrary actions on direct sums of uniform matroids.
