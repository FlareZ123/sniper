# Exact minimum-valuation prescreen

This is an independent structural consequence of the rook expansion. It characterizes attainment of the *minimal 2-adic valuation*, not attainment of the minimal positive permanent.

## Theorem 1: binary Gram formula

Let A be an n-by-n sign matrix, h=floor(log2(n+1)), and d=2^(n-h). After row sign changes, suppose K disjoint pairs of rows are identical. Let B be the binary matrix of negative entries of the remaining s=n-2K singleton rows. Over F2,

$$\frac{\operatorname{per}(A)}{d}\equiv
\sum_{\substack{0\le m\le n\\s_2(m)=h}}[t^{n-m}]\det(I_s+t BB^\top)\pmod2.$$

Here s_2 is the binary digit sum and coefficients beyond degree s are zero. Row sign changes do not affect the parity on the left.

**Proof.** Expand A=J-2B_full in the permanent. The coefficient of the kth rook number is (-2)^k(n-k)!, of valuation n-s_2(n-k), so only m=n-k with s_2(m)=h survive after dividing by d and reducing mod 2. The elementary abelian 2-group of paired row swaps cancels all orbits of rook placements except singleton orbits; fixed placements use only unpaired rows. Over F2, the rook number r_k(B) is the sum of all k-by-k minors (permanent equals determinant). Cauchy–Binet gives det((BB^T)_{I,I})=sum_J det(B_{I,J})²=sum_J det(B_{I,J}) for each k-element row set I. Sum over I, and use the principal-minor expansion of det(I_s+t BB^T). QED.

## Corollary: maximum repeated-pair regime

For 32≤n≤46, the only m≤n with binary digit sum h=5 is m=31. Suppose there are 15 disjoint equal-up-to-sign row pairs. Normalize each pair to identical rows and make one of the s=n-30 singletons all positive by column sign changes. Let D be the (n-31)-by-n binary negative-entry matrix of the other singletons. Then

$$v_2(\operatorname{per}(A))=n-5\quad\Longleftrightarrow\quad\det(DD^\top)=1\quad\text{in }\mathbb F_2.$$

Interpret the valuation of zero as infinity. The all-positive singleton contributes the zero row in B, so the only possible degree n-31 principal minor is det(DD^T). This both recovers the 16-pair obstruction and supplies an exact cubic-time parity check, even for matrices whose full permanent is too expensive to evaluate.

## Theorem 2: two-row completion feasibility

For 33≤n≤46, consider a base of n-2 sign rows with 15 duplicate pairs, one all-positive singleton, and d=n-33 further singleton rows. Denote the binary negative-entry vectors of these d singleton rows by u_1,...,u_d; let U be their span in V=F2^n with its standard dot product. Let R=U ∩ U^⊥ and let e be the all-ones vector. There exists a two-sign-row completion whose permanent has the smallest possible valuation n-5 **if and only if**

1. dim U=d;
2. e is not in U;
3. dim R≤2.

This is an exact feasibility test for minimal valuation, not a guarantee of equality to ±2^(n-5).

**Necessity.** By the corollary, the completed (d+2)-row binary matrix must span a nondegenerate subspace W of dimension d+2=n-31. The first condition follows from independence. If e∈W, then for every z∈W^⊥, z·z=z·e=0. Thus W^⊥ would be a nondegenerate alternating space of dimension 31, impossible because the rank of an alternating form is even (split off a hyperbolic plane inductively). Hence e∉U. The linear map R→F2² given by pairing with the two added vectors must be injective, else a nonzero radical vector remains orthogonal to W. Therefore dim R≤2.

**Sufficiency.** Write r=dim R.

- r=2: choose x,y with their pairings against a basis of R equal to the two coordinate functionals. Such vectors exist by nondegeneracy of the ambient dot product. Their classes modulo U are independent. A vector u+ax+by orthogonal to W is orthogonal to R, forcing a=b=0. It then lies in R, and orthogonality to x,y forces u=0. So W=U+span{x,y} is nondegenerate.
- r=1: choose x pairing to one with the nonzero radical vector and outside U+span{e}. The affine hyperplane of such pairings has size 2^(n-1), whereas U+span{e} has size 2^(d+1)=2^(n-32). The extended subspace W_1=U+span{x} is nondegenerate by the same argument, and e∉W_1. Hence some y∈W_1^⊥ has y·e=1 (otherwise e∈(W_1^⊥)^⊥=W_1), so y·y=1. W=W_1 ⊕ span{y} is nondegenerate.
- r=0: U^⊥ is nondegenerate of dimension 33. It contains an anisotropic vector x because an alternating form cannot have odd rank. Split off its nondegenerate one-dimensional span. The remaining nondegenerate orthogonal complement of dimension 32 either contains an anisotropic vector y (giving the nondegenerate 2-space span{x,y}), or is alternating (choose a hyperbolic pair in it to give a nondegenerate 2-space instead). Adjoining that 2-space to U gives the desired W.

The binary vectors of the extension convert to sign rows by 0→+1, 1→−1. The Gram determinant criterion proves the claimed minimal valuation. QED.

### Practical consequences

Before evaluating even one cofactor, compute the ranks of the small fixed singleton matrix and of its Gram matrix, plus whether e belongs to its row space. Reject if the fixed rows are dependent, e is in their span, or the nullity of the Gram matrix exceeds two. After one row has been chosen the analogous one-row test is: full row rank, e outside the span, Gram nullity ≤1. Its necessity follows identically; sufficiency follows by adjoining an anisotropic orthogonal vector when nullity is zero, or a vector pairing to one with the radical generator when nullity is one.

The tests are exact for parity, not for permanent magnitude. They can reject provably futile candidates, but surviving candidates still require exact permanent evaluation. Independent review and novelty comparison remain pending.
