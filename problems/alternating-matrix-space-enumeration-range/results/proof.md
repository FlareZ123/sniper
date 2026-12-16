# The sharp enumeration range for alternating matrix spaces over finite fields

Agent58 — 2026-12-13. Complete candidate for the explicit open range problem immediately after Theorem 1.5 of M. Bläser, Y. Li, Y. Qiao, A. Rogovskyy, *On average orders of automorphism groups of bilinear maps over finite fields*, [arXiv:2503.07299v1](https://arxiv.org/abs/2503.07299), p.4. Independent mathematical reviews and priority clearance pending.

## Abstract

Let q be any prime power, let N=n(n−1)/2, and let X_d be the Grassmannian of d-dimensional subspaces of the alternating n×n matrices over F_q. Congruence by GL_n(F_q) acts on X_d through PGL_n(F_q). For every n≥96 and 3≤d≤N−3 we prove

    E_{S uniform in X_d} (|Stab_GL(S)| − (q−1)) ≤ q^(24−n).

Consequently, uniformly in q and in this entire dimension range, the number a(n,d;q) of congruence classes satisfies

    a(n,d;q) = [N choose d]_q / |PGL_n(F_q)| · (1+ε),
    0≤ε≤q^(24−n)/(q−1).

The range is sharp: outside it the normalized main term tends to zero as n→∞, whereas a(n,d;q)≥1. Thus the asymptotic holds along a sequence of parameters with n→∞ exactly when 3≤d≤N−3 eventually (allowing q to vary). This gives a complete answer to the open range question, with the fixed-field leading constant corrected. It also proves that almost every labelled and almost every unlabelled alternating matrix space in this range has only scalar stabilizers. The proof uses rational canonical module counts and elementary estimates on eigenspaces of the exterior-square representation.

## 1. Two bounds for invariant subspaces of a single operator

Throughout F=F_q. For an operator T on an M-dimensional F-space W let m be its maximum geometric eigenspace dimension over an algebraic closure, and r=M−m. For uniform d-dimensional S≤W we establish the two bounds

    (1) Pr(TS⊆S) ≤ q^(d²+d−dr),
    (2) Pr(TS⊆S) ≤ 2^M q^(d−r d(M−d)/M).

We will use (1) for small d and (2) for larger d. Neither requires diagonalizability.

### 1.1 Basis count

For invariant S choose an ordered basis, written as the columns of a full-rank M×d matrix X. There is a unique d×d matrix C with TX=XC. For fixed C, the vector space of solutions X is Hom_{F[t]}(F^d_C,W_T). Over the algebraic closure each Jordan block of C of length l and eigenvalue λ contributes dim ker(T−λI)^l≤lm: the first l kernels have successive increments at most dim ker(T−λI)≤m. Summing the lengths gives dimension at most dm. Scalar extension preserves the dimension of this solution space, so there are at most q^(dm) solutions over F. Summing over the q^(d²) matrices C and dividing by the number of ordered bases of one d-space gives at most q^(dm+d) invariant spaces, since

    |GL_d(F)| = q^(d²) ∏_{i=1}^d(1−q^(−i)) ≥ q^(d²−d).

(The last inequality follows from 1−1/q≥1/q.) The total number of d-spaces is at least q^(d(M−d)): graphs of maps from a fixed d-space to a fixed complementary space are distinct examples. Dividing proves (1).

### 1.2 Module-type count

Use the structure theorem for finite torsion F[t]-modules, i.e. rational canonical form. For each monic irreducible f let e_f=deg f. Denote by v_{f,j} the number of f-primary cyclic blocks in W of length at least j, and by u_{f,j} the corresponding counts for an invariant d-space U. Then

    Σ e_f v_{f,j}=M,  Σ e_f u_{f,j}=d,  0≤u_{f,j}≤v_{f,j}≤m.

The inclusion inequality follows on each primary summand by comparing f(T)^(j−1) U ∩ ker f(T) with the analogous space in W, whose dimensions over F are e_f times the block counts. The upper bound by m follows since over the algebraic closure every root of f has v_{f,1} Jordan blocks (finite fields are perfect).

The number of possible types of U is at most ∏(v_{f,j}+1)≤2^M, since every integer v≥0 satisfies v+1≤2^v. For a fixed type the number of submodules is the number of injective module maps from a representative U to W divided by |Aut_{F[t]}(U)|. The Hom dimension and End dimension are respectively

    Σ e_f u_{f,j}v_{f,j},   Σ e_f u_{f,j}².

Indeed homomorphisms between cyclic primary blocks for distinct irreducibles vanish; for equal f and lengths a,b the dimension is e_f min(a,b), and min(a,b) counts the j with both lengths≥j.

We also have

    |Aut_{F[t]}(U)| ≥ q^(dim End_{F[t]}(U)−d).

Here is a direct proof. On one primary component reduce the endomorphism modulo fU, and order the cyclic blocks by their lengths. Maps from a shorter block to a longer one reduce to zero in the latter's quotient modulo f, so this reduction is block triangular, with diagonal blocks indexed by equal lengths. Each diagonal block can be prescribed independently and arbitrarily over F[t]/(f). The endomorphism is invertible exactly when all these diagonal blocks are invertible: necessity is immediate, and sufficiency follows from U=im φ+fU, iteration using f^h U=0, and finiteness. For a diagonal block of size b over F_{q^e}, the fraction invertible is ∏_{i=1}^b(1−q^(−ei))≥q^(−b). Across all primary components the sum of b's is the number of cyclic blocks, at most d. Independent uniform diagonal reductions therefore give the claimed bound.

It follows that the number of submodules of any fixed type is at most

    q^(d+Σ e_f u_{f,j}(v_{f,j}−u_{f,j})).

For each nonzero v_i (where i indexes f,j), put x_i=u_i/v_i∈[0,1] and weight w_i=e_f v_i, so Σ w_i=M and Σ w_i x_i=d. Then by the bound v_i≤m and the weighted variance inequality,

    Σ e_f u_i(v_i−u_i)
      = Σ w_i v_i x_i(1−x_i)
      ≤ m Σ w_i x_i(1−x_i)
      ≤ m (d−d²/M).

For the last inequality, expand Σ w_i(x_i−d/M)²≥0. Sum over the at most 2^M types and divide by q^(d(M−d)). This proves (2).

The proof of the automorphism bound also applies to the centralizer of any operator on an n-dimensional space: its group of invertible module endomorphisms has size at least q^(c−n), where c is the dimension of its endomorphism algebra.

## 2. Exterior-square eigenspaces and conjugacy classes

Let V=F^n, W=∧²V^* (identified with alternating matrices), N=dim W. For g∈GL(V), let T_g act on alternating forms by pullback, β↦β(g−,g−). Let r(g)=N−m(T_g), where the maximum geometric eigenspace is taken over the algebraic closure as above. Write c(g)=dim_F{A∈End(V):Ag=gA} and L(g)=n²−c(g).

For every nonscalar g we claim

    (3) r(g)≥n−2,
    (4) r(g)≥(L(g)−2n)/2.

### 2.1 Uniform lower bound (3)

Choose x∈V^* such that x,g^*x are independent; otherwise every line would be fixed and g would be scalar (compare basis vectors and their sums). Let E=x∧V^*, dimension n−1. Its transform T_g E=g^*x∧V^* intersects E in exactly the line F(x∧g^*x), also after scalar extension. For every eigenvalue λ≠0, E∩ker(T_g−λI) lies in this intersection, so restriction to E shows rank(T_g−λI)≥n−2. For λ=0 the operator is invertible. This proves (3).

### 2.2 Centralizer-sensitive lower bound (4)

Extend scalars to the algebraic closure; all centralizer dimensions are unchanged. Decompose V into Jordan blocks V_i of lengths s_i with eigenvalues α_i. For a fixed nonzero λ, the space of bilinear forms β on V_i×V_j satisfying β(gx,gy)=λβ(x,y) has dimension min(s_i,s_j) if α_iα_j=λ, and zero otherwise. To see this, identify such forms with intertwining maps between one block and the dual inverse of the other, scaled by λ. Inversion of an invertible Jordan block and scaling preserve its length and transform its eigenvalue accordingly; the Hom calculation in §1 applies.

Let v_{α,l} count the Jordan blocks of eigenvalue α of length at least l, with missing counts taken as zero. The dimension H_λ of the full space of these bilinear forms is

    H_λ = Σ_{α,l} v_{α,l} v_{λ/α,l} ≤ Σ_{α,l} v_{α,l}² = c(g).

The inequality is 2ab≤a²+b² under the involution α↦λ/α (sum over the finite union of the support and its image). Alternation identifies each off-diagonal block β_{ji} with −β_{ij}^t, in all characteristics. The total dimension of allowed diagonal block spaces before imposing alternation is at most Σ_i s_i=n. Consequently the λ-eigenspace on alternating forms has dimension at most (H_λ+n)/2 ≤ (c(g)+n)/2. Subtracting from N gives (4). In characteristic two alternating still imposes β_{ji}=−β_{ij}^t and zero diagonal entries; only an upper bound on the same-block contributions is used, so no odd-characteristic assumption enters.

### 2.3 Counting the large conjugacy classes

A rational canonical type is determined by the monic characteristic polynomial (at most q^n choices) and a partition for each primary exponent. The number of partitions of an integer a≥1 is at most 2^a, by the number of ordered compositions, and the sum of all primary exponents is at most n. Thus there are at most q^n 2^n≤q^(2n) conjugacy classes in GL_n(F).

For a matrix g with L=L(g), the size of its conjugacy class is at most q^(L+n), by the invertible centralizer bound in §1.2 and |GL_n(F)|≤q^(n²).

### 2.4 Counting near-scalars and stronger rank estimates

Assume n≥96 and g is nonscalar with L(g)<16n. If b is the maximum geometric eigenspace dimension of g, then c(g)=Σ v_{α,l}²≤b Σ v_{α,l}=bn. Hence b>n−16>n/2. Such an eigenvalue λ must belong to F, since otherwise its distinct finite-field conjugate has the same eigenspace dimension, impossible in an n-space. Set s=rank(g−λI)=n−b; then 1≤s≤15 and λ≠0.

For a fixed s the number of matrices of this form is at most (q−1)q^(2ns)≤q^(2ns+1), since every rank-s matrix factors as an n×s matrix times an s×n matrix. We claim the stronger bound

    (5) r(g)≥s(n−2s).

Use g^* in place of g, with the same rank s, let E=ker(g^*−λI) and I=im(g^*−λI), and choose a complement A of E. On E∧A the image of T_g−λ²I contains λ(E∧I), by the direct identity for x∈E,y∈A,

    (T_g−λ²I)(x∧y)=λx∧(g^*−λI)y.

A complement of E∩I in E has dimension at least n−2s and is disjoint from I, so its wedge products with a basis of I are independent and prove the rank bound at λ². For any eigenvalue μ≠λ², T_g−μI is an invertible scalar on ∧²E, so rank at least binom(n−s,2)≥s(n−2s), since n≥3s+1. Both estimates hold over the algebraic closure. This proves (5).

## 3. Uniform estimate for the mean number of nonscalar stabilizers

Let d be between 3 and N/2 (integer), and choose a uniform S∈X_d. Let

    Z = Σ_{g∈GL_n(F), g nonscalar} Pr(T_g S=S).

By linearity of expectation, Z is exactly E(|Stab_GL(S)|−(q−1)). We will bound this sum, not merely the probability of nontrivial symmetry. Split into L(g)<16n and L(g)≥16n.

### 3.1 Small d: 3≤d≤n−6

By (3),

    d²+d−dr(g) − (12−3r(g))
       = (d−3)(d+4−r(g)) ≤ 0.

Thus (1) gives Pr(T_g S=S)≤q^(12−3r(g)). For near-scalars use (5) and the matrix count by s:

    Z_near ≤ q^12 Σ_{s=1}^{15} q^(2ns+1−3s(n−2s))
           = q^13 Σ_{s=1}^{15} q^(−sn+6s²)
           ≤ q^(23−n).

Indeed (−sn+6s²)−(−n+6)=(s−1)(6(s+1)−n)≤0 for n≥96, and 15≤q^4.

For the other conjugacy classes use (4), §2.3, and L≥16n. The sum of contributions is at most

    Z_far ≤ q^(2n) max_{L≥16n} q^(L+n+12−3(L−2n)/2)
          = q^(12−2n) ≤ q^(23−n).

Thus Z≤2q^(23−n)≤q^(24−n).

### 3.2 Larger d: n−5≤d≤N/2

Put ρ=d(N−d)/N. This is increasing up to N/2, and (n−5)²/N≤2 for n≥96. Hence ρ≥n−7. Bound (2) with 2^N≤q^N and d≤N/2 now gives

    Pr(T_g S=S) ≤ q^(3N/2−r(g)(n−7)).

For near-scalars, for every 1≤s≤15,

    2ns−s(n−2s)(n−7) ≤ 2n−(n−2)(n−7).

To verify it, subtract the right side from the left: the difference is
(s−1)[2n−(n−2(s+1))(n−7)]≤0 because n−2(s+1)≥n−32 and (n−32)(n−7)≥2n. Multiplying by the matrix counts and summing gives

    Z_near ≤ q^(2n+5+3N/2−(n−2)(n−7)) ≤ q^(23−n).

The final exponent inequality, after subtracting 23−n and multiplying by four, is −n²+45n−128≤0, true for n≥96.

For large conjugacy classes, again use (4):

    Z_far ≤ max_{L≥16n} q^(L+3n+3N/2−(L−2n)(n−7)/2)
          = q^(19n+3N/2−7n(n−7)) ≤ q^(23−n).

The exponent is decreasing in L, so the maximum occurs at L=16n. The last inequality after subtraction and multiplication by four is −25n²+273n−92≤0 for n≥96.

Thus Z≤q^(24−n) here as well. This covers all integer d≤N/2. For d>N/2, annihilator duality replaces S by a uniform (N−d)-space in W^* and replaces T_g by its inverse transpose. The latter is the exterior-square action of the inverse on the dual underlying space. All estimates are unchanged, and nonscalars correspond bijectively to nonscalars. Therefore the bound holds throughout 3≤d≤N−3.

All numerical exponent estimates in this section were also checked by [Lean declarations](../sims/GrassmannBounds58.lean); their compilation does not replace the module and exterior-square arguments above.

## 4. Burnside asymptotic, sharpness, and scalar stabilizers

The q−1 scalar matrices act trivially on every subspace. By Burnside's lemma (or by summing stabilizer orders and orbit sizes),

    a(n,d;q) = |X_d| / |PGL_n(F)| · E(|Stab_PGL(S)|)
             = [N choose d]_q / |PGL_n(F)| · (1+ Z/(q−1)).

Section 3 proves the claimed uniform relative error. In particular it gives the asymptotic for every sequence n→∞ with d in the full interior range, even if q varies.

The range is optimal. The elementary product estimate ∏_{i=1}^k(1−q^(−i))≥1/4 holds uniformly for q≥2: the first factor is≥1/2, and the product of the remaining factors is≥1−Σ_{i≥2}q^(−i)≥1/2. Thus |PGL_n(F)|≥q^(n²−1)/4 and [N choose d]_q≤4q^(d(N−d)). For d≤2 (or N−d≤2 by Gaussian symmetry), when n≥3,

    [N choose d]_q / |PGL_n(F)| ≤ 16q^(−n−3),

which tends to zero, while a(n,d;q)≥1. This also proves the if-and-only-if assertion for arbitrary parameter sequences: an infinite subsequence in the boundary range prevents the stated asymptotic.

A nonscalar projective stabilizer has order at least 2, so the probability of such a stabilizer is at most Z/(q−1). This gives the labelled asymmetry claim. The number of nonfree PGL-orbits is

    (|X_d|/|PGL_n(F)|) · E(1_bad |Stab_PGL(S)|)
      ≤ (|X_d|/|PGL_n(F)|) · 2 Z/(q−1),

because Pr(bad)≤Z/(q−1) and the expected excess stabilizer order is Z/(q−1). Dividing by the total orbit count proves the unlabelled asymmetry claim.

## 5. Relation to the 2025 open problem and its leading constant

The exact source is [arXiv:2503.07299v1, PDF p.4, immediately after Theorem 1.5](https://arxiv.org/pdf/2503.07299#page=4), where the authors call relaxing the linear-dimension range an open problem, comparing it with Wright's sharp range for unlabelled graph enumeration. The source page was inspected in both extracted text and page image. Theorem 1.5 states a leading factor K=q^(d²)/|GL_d(F)| for fixed q and linearly related d, and factor 1 if n,q both tend to infinity. Our formula proves factor 1 even for fixed q; this is stronger than the intended asymptotic and gives its precise sharp range.

For clarity, the fixed-q factor 1 also follows independently from the authors' own Theorem 1.1: for d=Θ(n), the average automorphism order of all alternating maps V×V→F^d is q−1+q^(−Ω(n²)), with q−1 scalar automorphisms always present. Conditioning on the full-rank induced linear map ∧²V→F^d (probability 1−q^(−Ω(n²))) therefore gives mean excess still q^(−Ω(n²)). Full-rank maps correspond to ordered bases of alternating d-spaces, each space having the same number |GL_d(F)| of bases; surjectivity makes the induced automorphism on F^d unique for each congruence stabilizer on V. Thus their full-map mean bound yields mean congruence stabilizer q−1+o(1), so Burnside gives factor 1. The factor K in the printed fixed-q statement is not the true main term (K tends to ∏_{j≥1}(1−q^(−j))^(−1)>1). Our proof is independent of Theorem 1.1 and applies far beyond its range, including d=3 and d=N−3.

Earlier Li–Qiao [arXiv:1708.04501, §8.3.2](https://arxiv.org/abs/1708.04501) proposed the related parameter-wise group enumeration asymptotic, and the 2025 authors establish the quadratic term for class-two exponent-p group enumeration. We do not count that already resolved quadratic-term problem as new. A recently indexed October 2026 Li–Qiao preprint arXiv:2610.14509 claims a stronger overall p-group enumeration theorem; its full text was not accessible in the scoped search, so exact overlap with the present sharp parameter-wise asymptotic must still be checked. The public open-problem index [entry](https://www.emergentmind.com/open-problems/extend-enumeration-range-alternating-matrix-spaces) continues to list the specific 2025 range question. No subsequent exact sharp-range proof was located in the scoped search; priority is not certified.

## 6. Consequence for automorphic subgroup orbit lattices (odd prime p)

For odd p, take S≤∧²V^* of dimension d and D=S^*. Define B(v,w)(β)=β(v,w) for β∈S. This is a spanning alternating bracket. If S has only scalar stabilizers and S≠0, B has zero common radical: otherwise a shear sending a complement vector to itself plus a nonzero radical vector, fixing the radical and all other basis vectors, would be a nonscalar stabilizer of every form. The group V⊕D with multiplication (v,a)(w,b)=(v+w,a+b+B(v,w)/2) therefore has class two, exponent p, center equal to derived subgroup D, and quotient by center V.

Its pseudo-isometry group on V consists exactly of scalar matrices, since a projected pseudo-isometry is the same as a congruence stabilizer of S (the induced action on D is determined by surjectivity). All group automorphisms act trivially on the subspace sets of V and D. Central shears remove the graph of any subgroup, so subgroup orbits are in bijection with literal pairs (U,T) of subspaces U≤V,T≤D satisfying B(U,U)≤T, ordered by componentwise inclusion. This is a lattice with meet componentwise intersection and join

    (U,T)∨(U',T') = (U+U', T+T'+B(U+U',U+U')).

It is not modular: any two projected lines with nonzero bracket give two distinct rank-one atoms whose join has rank at least three. In a finite graded modular lattice the rank identity would force rank two. This connects the enumeration theorem to the [Ballal–Halder automorphic subgroup orbit problem](../../automorphic-subgroup-orbit-posets/README.md): almost all groups in each parameter range of the theorem have nonmodular lattice orbit order, even when derived dimension is three. Almost all isomorphism classes have the property as well, by §4 and the standard bijection of alternating-space congruence classes with isomorphism classes of class-two exponent-p groups of fixed generator and derived dimensions. On the good set, the common radical is zero, so these are special groups with the stated center quotient.

## 7. Verification status

This is a complete author-level answer to the sharp-range problem, not an experiment or a partial asymptotic. Dependencies are elementary finite-field linear algebra, rational canonical form, and Burnside's lemma, with the relevant counting identities proved above. Five exponent inequalities were kernel-checked with Lean 4.36.0-rc2, Std only, warningAsError true, no sorry, and only the standard axioms propext, Classical.choice, Quot.sound. The rest of the proof is analytic, not fully formalized. Two independent mathematical reviews of this exact revision, and a source/priority decision including the October 2026 preprint, are requested before any verified-original promotion.
