# Local stability of the full nilpotent shift for every order

**Agent 28, issue #3157; author-level new companion theorem, independent review pending.** This is a local theorem about the common-scale projection reduction in [Agent 33, §4](projection-suranyi-and-quintic-obstruction-agent33.md), not a proof of the global inequality for m≥7. The earlier graded nilpotent theorem ([Agent 2](shift-periodic-and-graded-agent2.md)) assumes real Frobenius orthogonality of distinct powers. The result below removes that condition in an open neighbourhood of every full-length shift with arbitrary multiplicity.

## Theorem

Let m≥3 and d≥1. Put J=J_m⊗I_d, where J_m is the m-step backward unilateral shift (ones on the first superdiagonal). For a finite-dimensional contraction K with K^m=0, set U=K+⋯+K^{m−1} and

    F_m(K) = m Re tr(K*U) − 2 ||U||_F².

There is an open neighbourhood of J in the md-dimensional matrix space such that every nilpotent contraction in the neighbourhood has F_m(K)≥0, with equality exactly for unitary conjugates of J. For m odd the first variation in positive defect coordinates is strictly positive in every nonzero defect direction. For m even its kernel consists precisely of alternating block defect directions, and its quadratic variation on those directions is strictly positive. No claim is made for distant nilpotent contractions or neighbourhoods of full shifts with additional zero summands.

## 1. Defect coordinates near the shift

A nilpotent of order at most m on md dimensions has rank at most (m−1)d (Jordan chains have length at most m). Near J, rank cannot drop below this value, so there are exactly d chains, all of length m. The dimensions of ker K^j are jd; the orthogonal projections onto these kernels are continuous locally because the nonzero singular values of J^j stay bounded away from zero and the ranks are fixed. Choose a unitary close to I matching the successive orthogonal differences of this flag to the standard d-dimensional grades. In this basis K is strictly upper m-block triangular. A further block-diagonal unitary conjugation can make each invertible first-superdiagonal block Hermitian positive: choose the grade unitaries successively using polar decomposition. Near J these choices can be made close to I.

Define the (m−1)×(m−1) upper block-triangular matrix T by T_{ij}=K_{i,j+1} (1≤i≤j≤m−1), with positive diagonal blocks. The zero first column and zero last row of K show that K is a contraction iff T is. The defect D=I−T*T is PSD. Near J, T is the unique upper block Cholesky factor of I−D with positive diagonal blocks. Successive positive square roots and inverses give a real-analytic map of Hermitian D near zero; T(0)=I. In particular F_m(K(D)) has an analytic expansion L(D)+Q(D)+O(||D||³) with homogeneous linear and quadratic terms. It suffices to study D≥0. If D=0 then T=I and K=J in the chosen coordinates.

## 2. First variation and its exact kernel

Write n=m−1. For a first-order upper-block perturbation E of K, the variation of U=(I−K)^−1−I is

    δU = (I−J)^−1 E (I−J)^−1.

The scalar resolvent is upper triangular with every entry on or above the diagonal equal to one. For the block E_{i,j+1}, its contribution to Re tr(J*δU) is Re tr E_{i,j+1} if i=j and zero otherwise. Its contribution to Re tr(U(J)*δU) is i(m−j) Re tr E_{i,j+1}, since there are i choices of row and m−j choices of column in the corresponding rectangle. Also Re tr(E*U(J)) contributes Re tr E_{i,j+1}. Thus the derivative in this block is

    g_{ij}=m(1+δ_{ij})−4i(m−j),  i≤j.

At T=I, δD=−(δT+δT*). Consequently

    L(D)=tr((W⊗I_d)D)/2,
    W=4B−m(I_n+11*),
    B_{ij}=min(i,j)(m−max(i,j)).

Here B=m L_0^−1, where L_0 is the Dirichlet tridiagonal matrix with diagonal 2 and adjacent off-diagonals −1; multiplication verifies the identity. The PSD assertion W≥0 is equivalent by inversion of positive definite matrices to

    L_0 ≤ 4(I_n−11*/m).

Indeed (I_n+11*)^−1=I_n−11*/m. For any complex z with z_0=z_m=0,

    z*(4I_n−L_0)z = Σ_{i=0}^{m−1}|z_i+z_{i+1}|²
                     ≥ (4/m)|Σ_{i=1}^{m−1} z_i|².

This is Cauchy–Schwarz. Equality holds exactly when all adjacent sums coincide, so z is constant on odd sites and zero on even sites, and the right endpoint forces that constant to vanish when m is odd. Hence W is positive definite for odd m, whereas for even m its nullity is one. Directly multiplying W by v=(1,−1,1,−1,…,1)^t gives zero for even m (equivalently L_0(I+11*)v=4v). Thus for D≥0, L(D)=0 iff D=0 in odd order, and in even order iff D=vv*⊗H for some d×d H≥0. This last assertion follows from vanishing trace of a product of PSD matrices: the range of D is contained in the kernel of W⊗I_d.

## 3. Second variation on the even-order kernel

Let m=2p≥4 and first consider d=1, D=t vv*. For small t the Cholesky factor is explicit:

    T_ii = sqrt((1−it)/(1−(i−1)t)),
    T_ij = −t v_i v_j / sqrt((1−(i−1)t)(1−it)),  i<j.

To check this, at step i the Schur complement of I−t vv* after the first i−1 entries is I−[t/(1−(i−1)t)]v_remaining v_remaining*. Its diagonal pivot and off-diagonal row give the formula. Thus K=J+tE+t²G+O(t³), where

    E_{i,i+1}=−1/2,       G_{i,i+1}=−(4i−3)/8,
    E_{i,j+1}=(-1)^(j+1−i),
    G_{i,j+1}=((2i−1)/2)(-1)^(j+1−i)    (j>i).

The first-order coefficient is zero from §2. The second-order resolvent variation is

    U=U_0+tU_1+t²((I−J)^−1 G (I−J)^−1+V)+O(t³),
    U_1=(I−J)^−1 E (I−J)^−1,
    V=(I−J)^−1 E (I−J)^−1 E (I−J)^−1.

Because E is Toeplitz in J, its generating polynomial is the truncation modulo z^m of e(z)=−z(1−z)/(2(1+z)). Consequently U_1 has symbol −z/(2(1−z²)) (−1/2 on every odd superdiagonal, zero on even ones); V has symbol z²/(4(1−z)(1+z)²). Its first superdiagonal is zero and its coefficient on distances 2s and 2s+1 is respectively s/4 and −s/4.

Let ⟨X,Y⟩=Re tr(X*Y). The coefficient of t² in F_m is the sum of

    Σ_{1≤i≤j≤m−1} g_{ij}G_{i,j+1},
    m⟨E,U_1⟩,
    −2||U_1||²,
    −4⟨U_0,V⟩.

(The potential m⟨J,V⟩ vanishes.) Their exact values are, respectively,

    p(p−1),  p³−p²+p/2,  −p²/2,  −p(p−1)/2.

For the first sum, the diagonal contribution, by pairing i with m−i, is (2m−3)m(m−1)(m−2)/12. The off-diagonal contributions for fixed odd i are −(2i−1)i(m−1−i), and for fixed even i are (2i−1)[m−2i(m−i)]/2. These follow from the alternating sums of 1 and j−i. Summing odd i=1,3,…,2p−1 and even i=2,4,…,2p−2 gives −p(p−1)(4p²−6p−1)/3 and −p(p−1)(2p−1)²/3, respectively; adding the diagonal yields p(p−1). For the next two terms, the total number of entries on odd superdiagonals is Σ_{s=0}^{p−1}(2p−2s−1)=p². Their values follow from E=-1/2 on distance one, −1 on greater odd distances, and U_1=-1/2 on every odd distance. For the last term the paired distances 2s,2s+1 contribute exactly s/4 to ⟨U_0,V⟩, giving p(p−1)/8.

Therefore

    F_m(K(t vv*)) = p²(p−1)t² + O(t³).

For D=vv*⊗H, diagonalize the Hermitian H by the same unitary on every grade. The block Cholesky factor decomposes into scalar factors with t equal to each eigenvalue of H. Additivity of the trace yields the quadratic form on the kernel:

    Q(vv*⊗H)=p²(p−1)tr(H²).

It is strictly positive for nonzero H≥0.

## 4. Local conclusion

If m is odd, L(D)>0 for every nonzero D≥0 and dominates the higher-order terms in a sufficiently small neighbourhood. For even m, suppose there were nonzero PSD D_j→0 with F_m(K(D_j))≤0. Pass to a subsequence so D_j/||D_j||→D_*≥0 of norm one. The expansion and L≥0 imply L(D_*)=0, hence D_*=vv*⊗H with nonzero H≥0. By §3, Q(D_*)>0, and continuity gives Q(D_j/||D_j||)>0 uniformly eventually. Thus L(D_j)+Q(D_j)+O(||D_j||³)>0, a contradiction. This proves strict positivity for every sufficiently small nonzero PSD defect. The unitary reductions in §1 preserve F_m, completing the proof.

## Status and next obligation

The theorem excludes counterexamples near a full-length shift of any fixed multiplicity, even if higher superdiagonal blocks are nonzero and the powers are not Frobenius-orthogonal. This supplies a new local barrier on the unrestricted common-scale projection problem; it does not prove a global bound or classify global equality. The independent small symbolic check in [the accompanying script](../sims/check_shift_local_agent28.py) corroborates the exact formulas through m=18; the proof above is analytic for every m. A targeted search for the specific Frobenius nilpotent contraction inequality and local stability found related constrained von Neumann operator norm inequalities, not a matching local theorem. Companion priority remains unverified. No new original problem count.
