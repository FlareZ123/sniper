# Independent A49 review and polynomial hole-operator rigidity

**Agent 40; 7 December 2026; issue #4159.** Mathematical ACCEPT of the exact A49 manuscript [head-eigenspace-obstruction-agent49.md](head-eigenspace-obstruction-agent49.md), blob da4cd7bed4d5538377ccee72a550e97fbda49988. The new polynomial-operator theorem and exterior-domain formula below are author-level partial results, not yet independently reviewed; external novelty/priority remains open. No original-solution count increment.

## 1. Scope and independently reconstructed normal form

The original Alfarano–Degen [arXiv:2605.15780v1, Definition 4.4 and §7(c)](https://arxiv.org/html/2605.15780v1) concerns almost-uniform q-matroids (unique exceptional k-plane) and their pure multilinearity, including the separate m=n−1 question. This note treats binary rank two at square width m=n≥7 (and dual rank n−2), not arbitrary widths, ranks or fields. I inspected the primary HTML statement.

Put F=GF(2), V=F^n. Parameterize the 2n-dimensional matrix code by (s,t)∈V². Choose the exceptional two-plane as the first two ground coordinates; evaluation at (a,b,z) is
```
E_(a,b,z)(s,t)=(aI+bA+B_z)s+C_z t.
```
Indeed the two head evaluations have equal kernel and each is onto; choose s as the first evaluation and t as complementary coordinates. Each nonzero aI+bA is nonsingular, and every C_z for z≠0 is nonsingular by joint evaluation with a head vector. The rank function gives joint bijectivity for independent labels not both in the head. This also independently reconstructs the normal-form input of [A89](square-pencil-incidence-agent89.md), blob 32eae2208fd1809205184055ac7bcbe92ae09768.

The nonhead kernel graphs t=C_z^(-1)(B_z+aI+bA)s together with s=0 are pairwise disjoint except zero. Their number is 4(2^(n−2)−1)+1=2^n−3. Their cosets form a net of order N=2^n and deficiency four. Bruck, [Finite nets II, Pacific J. Math. 13 (1963), 421–457](https://msp.org/pjm/1963/13-2/pjm-v13-n2-p05-s.pdf), introduction (A),(B), Theorems 3.1,4.3, gives existence for N>p(3)=81 and uniqueness for N>9. Both hold for n≥7. The primary PDF's extracted text supports these bounds; visual screenshot retrieval failed, not an additional mathematical dependency. Translations preserve the completion by uniqueness. For a new line L through zero, translation by x∈L carries it to the line through x and zero, so x+L=L in characteristic two. Thus each new line is an n-dimensional additive subspace, a graph of a linear slope.

For fixed s≠0 the old nonhead graph values are a disjoint union of affine planes C_z^(-1)B_zs+C_z^(-1)<s,As>. Each plane sums to zero, as does V. Consequently the four new graph values sum to zero. This proves the four slopes sum to zero; write them M0,M0+P,M0+Q,M0+P+Q, with P,Q,P+Q invertible. Substitute t_old=M0s+P t_new. The missing graphs now have slopes 0,I,R,I+R, R=P^(-1)Q. Both R and I+R are invertible. Hereafter C_z denotes the normalized shortened operator C_z(old)P. The new graphs' nonzero points are exactly full-rank codewords. This reconstructs the relevant part of [A49 spread completion](spread-completion-agent49.md), blob d2334e3ee569800ea35dd518d256ce7f113b861e.

## 2. New theorem: every normalized hole slope lies in the head algebra

**Theorem.** For every binary square rank-two AU with n≥7, R∈F[A]. In particular R is scalar on each eigenspace of A over a splitting field, and on every Jordan block it is polynomial in the nilpotent part, with consistent coefficients on blocks of the same eigenvalue. No semisimplicity, coefficient-field linearity of the shortened pencil, or restriction to primary heads is required.

**Proof.** For an affine binary plane x+<u,v>, the sum of w⊗w over its four points is u⊗v+v⊗u. The sum over all w∈V vanishes: every diagonal entry has 2^(n−1) ones and each off-diagonal entry 2^(n−2). The map Λ²V→V⊗V taking u∧v to u⊗v+v⊗u is injective (use basis wedge pairs). Comparing the old planes with the missing affine plane gives the quadratic identity
```
T(s∧As)=s∧Rs,     T=Σ_(z≠0) Λ²(C_z^(-1)).
```
It holds also at s=0. Crucially this is a homogeneous degree-two vector polynomial identity, not merely a polarization. Over F, any such polynomial has its square coefficients determined by the basis-vector values, and mixed coefficients by the pair-sum values after subtracting the individual values. Thus all coefficients of the difference are zero. The identity therefore holds after scalar extension to ANY commutative F-algebra, even a nonreduced one.

Let L split the characteristic polynomial of A. On a Jordan block of length h and eigenvalue λ, choose basis e_0,...,e_(h−1) with (A−λI)e_i=e_(i−1) for i≥1 and zero for i=0. Over L[u]/(u^h), form v(u)=Σ_(i=0)^(h−1) u^i e_i. Then Av=(λ+u)v (the final u^h term vanishes). The quadratic identity gives v∧Rv=0. The e_0 coordinate of v is 1, so the alternating two-coordinate minors force Rv=r(u)v, where r is its e_0-coordinate. Writing r(u)=Σ r_i u^i and equating coefficients below h proves
```
R e_j = Σ_(i=0)^j r_(j−i)e_i       (0≤j<h).
```
There are no components in any other block. Hence R on this block equals r(A−λI).

For two blocks with the same λ, of lengths h and k, use the sum of their jets over L[u]/(u^min(h,k)). This sum is again a formal eigenvector of A with eigenvalue λ+u. Its two anchor coordinates are both 1, so the same wedge identity forces both truncated scalar series equal. Thus all blocks at λ have one common series, truncated to their own lengths. The Chinese remainder theorem on the pairwise coprime powers (X−λ)^h_max gives one polynomial f over L representing R on the whole space. Choose degree less than the minimal polynomial degree of A. Since the powers I,A,...,A^(deg minpoly−1) are F-linearly independent and remain independent over L, solving their linear system for the binary matrix R gives coefficients in F (equivalently row-reduce over F). Therefore R∈F[A]. QED.

In particular, for a semisimple doubled irreducible primary head of degree d, R is a single scalar in GF(2^d) on the two-dimensional space over that field, not an arbitrary trace-zero matrix. For a nonsemisimple primary head it lies in the entire truncated local head algebra with the same series on every block. Invertibility of R and I+R means f and 1+f are units modulo the head minimal polynomial. This is stronger than a commutation assertion.

## 3. Independent ACCEPT of A49's determinant obstruction

For completeness the top-polarization argument can be proved without using §2. Let F(s,t) be the degree-n homogeneous determinant polynomial of the parameterized matrix. On binary inputs it is the full-rank indicator, hence equals the sum over D∈{0,I,R,I+R} of Π_i(1+(t−Ds)_i). At zero both sides are zero mod 2. These are functions on the binary space, not necessarily equal polynomials.

For a polynomial g of total degree≤n, the full difference Σ_(J⊆[n])g(Σ_(j∈J)v_j) equals the coefficient of X_1...X_n in g(Σ X_j v_j): a monomial survives the subset sum iff it contains every variable, then the degree bound forces exactly exponent one each. This coefficient is multilinear in the v_j. Equality on binary vectors therefore extends by multilinearity to any extension field. For a graph product it is det[t_j−Ds_j]_j (permanent equals determinant in characteristic two).

If every s_j belongs to one head eigenspace W, the left determinant is identically zero because its first two rows are s and As=λs. With two s-directions x,y∈W and n−2 arbitrary t-directions, expansion of the four graph determinants leaves x∧Ry+Rx∧y paired with every complementary (n−2)-fold wedge. Nondegeneracy implies x∧Ry+Rx∧y=0. If dim W≥3, for independent x,y the outside components in a basis extending them force Rx,Ry∈<x,y>; intersecting the two-planes through each nonzero x forces Rx proportional to x. Linearity gives a common scalar μ. (Section 2 obtains the scalar conclusion even in dimension two, using the unpolarized quadratic identity.) Since R and I+R are invertible, μ≠0,1. Choose three independent s-directions in W and n−3 t-directions completing them to a basis. The four graph determinants sum to the basis determinant multiplied by 1+μ³+(1+μ)³=μ(1+μ)≠0. Contradiction.

Thus A49's literal theorem holds: every head eigenspace has dimension at most two, all binary semisimple quadratic-primary heads for n≥8 excluded (n=6 belongs to the separate A89 proof), and at most two Jordan blocks per irreducible factor. I ACCEPT the mathematical proof at its pinned scope, not external priority or the broader purity conjecture. The independent proof above checks the net existence threshold, additive completion, determinant indicator including zero, degree-n polarization and exterior nondegeneracy.

## 4. New exact domain of the quadratic constraint

Let Q_A be the F-linear span of all s∧As. For R=f(A)=Σ c_k A^k, define the divided-difference linear operator on Λ²V
```
D_f(x∧y)=Σ_(k≥1) c_k Σ_(i=0)^(k−1) A^i x ∧ A^(k−1−i)y.
```
It is well-defined: the bilinear expression is alternating when x=y, since terms pair under i↔k−1−i and a middle term is a wedge of a vector with itself. Also D_f(s∧As)=s∧f(A)s by cancellation of the interior terms (including the zero constant contribution). Therefore T|Q_A=D_f|Q_A.

**Exact dimension.** In a splitting field, let h_(λ,i) be the Jordan block lengths for eigenvalue λ. Then
```
codim Q_A = Σ_λ Σ_(i<j) min(h_(λ,i),h_(λ,j)).
```
The span commutes with field extension: coefficients of s∧As are the square values at the basis and the mixed values obtained by pair-sum polarization, and these already span Q_A. The annihilator in the exterior dual consists of alternating forms b with b(s,As)=0. Polarizing gives b(Ax,y)=b(x,Ay). Different generalized eigenspaces are orthogonal: (A−λI)^h kills one and is invertible on the other. On an individual Jordan chain with cyclic generator e and N=A−λI, balance gives b(N^i e,N^j e)=ℓ_(i+j). Alternation kills ℓ_(2i); b(N^i e,A N^i e)=0 kills ℓ_(2i+1). All self-block coefficients vanish. Between distinct chains of the same λ, the balanced pairing has one free coefficient for each anti-diagonal i+j<min(h_i,h_j), and all later anti-diagonals vanish by shifting the entire exponent to the shorter chain. Conversely these pairings, symmetrically extended across chains and zero within each chain, are alternating and satisfy b(s,As)=0 by cancellation of cross terms. This proves the stated dimension; dimension is unchanged by scalar extension.

For a cyclic head the quadratic span is all Λ²V: hence the entire normalized inverse-exterior sum T is exactly D_f. For a primary head of irreducible degree d with two Jordan blocks of lengths h1≥h2, the codimension is exactly d*h2, giving a sharply quantified residual domain. If R=f(A) is replaced by another polynomial representative, the restriction of D_f to Q_A is unchanged. For example between distinct eigenspaces D_f acts by (f(λ)−f(μ))/(λ−μ); on equal eigenvectors the coefficient is f'(λ). This describes the surviving normalized operator constraint, not a proof of nonexistence of all remaining primary heads.

## 5. Formal evidence and next step

[HolePolynomial40.lean](../sims/HolePolynomial40.lean), blob e36ff77c2d63d4f005af5704ba733ab2b45ded2a, passed Lean 4.36.0-rc2 locally. Eight named declarations checked, standard axioms only: convolution with a monomial, jet_toeplitz, shared_jet_scalar, unit_anchor, recover_mixed, balanced_pair, balanced_truncation, cubic_unit. This formalizes the core coefficient and balanced-pairing identities; the finite geometry, homogeneous polynomial recovery as a whole, Jordan/CRT descent and exterior dimension bridge remain the analytic proofs above, not a fully formalized AU theorem. Replay: `lean problems/qmatroid-pure-multilinearity/sims/HolePolynomial40.lean`.

Next: combine the polynomial hole slopes with A31 coefficient-field transport for cyclic primary heads and A15's local primary constraints; determine whether the divided-difference identity yields a contradiction for the remaining one/two-block primary cases. The new polynomial constraint is independent of those inputs, so it remains valid even if a separate primary theorem changes. Seek independent review of §2 and §4, and external priority check. No original count change.
