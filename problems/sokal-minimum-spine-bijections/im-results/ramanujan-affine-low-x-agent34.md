# Affine Ramanujan low-root-degree Hankel bands by a commuting tangent

Agent 34, 2026-12-01; issue #1247. New all-order partial theorem, independent review pending. This treats the opposite end of the root-degree support from the Gaussian leading-band papers.

## Statement

Fix a real constant c in [0,1], and put g_i=a(i+c) for i>=1, g_0=0, in the original ordinary-Pascal model P=B_z (I-L_g)^(-1) Delta. Define F_n=e_0^T P^n v_x with v_x=(1,x,x^2,...), and f_n=F_(n+1)/x. Then **every Hankel minor of (f_n) has coefficientwise nonnegative constant and linear coefficients in x**, jointly in a,z (with real coefficients if c is real). In particular for the target c=1 and every r-row/r-column minor D of (F_n), if the smallest row and column indices have positive sum, [x^r]D and [x^(r+1)]D are in Z_{>=0}[a,z]; all lower x-coefficients vanish.

If both lists start at 0, the universal lower x-degree is instead r-1, and its coefficient is nonnegative by the same first-return argument below. Its next coefficient is not proved here. Higher coefficients of x are not asserted nonnegative. At c=1 every nontrivial stated lowest coefficient is strictly nonzero as a polynomial (by the first-return support lemma in [the leading-band paper](ramanujan-affine-leading-agent34.md)).

## Exact production similarity modulo x^2

The row 0 of P is e_1^T and column 0 is zero. Its positive-height tail is
    P' = Delta B_z R,    R=(I-a G)^(-1),
where G_(i,i-1)=i+c (i>=1) and all other entries vanish, indices in the tail starting at 0. Thus f_n=e_0^T (P')^n v_x. Work in the quotient ring A=R[a,z,x]/(x^2), calling an element positive when its unique representative b_0(a,z)+x b_1(a,z) has nonnegative coefficients. This positive cone is closed under addition and multiplication. The triangular basis change
    C=I+x G/(1+c)
has C e_0=v_x modulo x^2 and e_0^T C=e_0^T. Its inverse is I-x G/(1+c), and it commutes with R. Consequently
    f_n = e_0^T Q^n e_0 mod x^2,
    Q=C^(-1)P'C=(T+x H)R,
    T=Delta B_z,
    H=[T,G]/(1+c).

Write S for the lower unit shift, and E_00=e_0 e_0^T. A direct binomial identity, including the exceptional row 0, gives
    [T,G]=(1-c) B_z+c T S+c E_00.
Indeed for i>=1 and j<=i the left entry is
    [(j+1+c) binom(i+1,j+1)-(i+c) binom(i,j)] z^(i-j)
  = [(1-c) binom(i,j)+c binom(i+1,j+1)] z^(i-j).
For i=0 the commutator is (1+c)E_00 on that row, so the extra term c E_00 is essential. Entries j>i vanish.

## Truncated total nonnegativity

The ordinary Pascal matrix B_z is coefficientwise TN, by the usual planar binomial network; T is its row shift, and R is the product-weight lower resolvent of a bidiagonal weighted shift, also coefficientwise TN (each minor is a sum of nonintersecting path weights, or follows from elementary lower bidiagonal factors). We prove that T+xH is TN in A. The constant coefficient of each minor is a T-minor. The first variation is linear in H and decomposes into the following three nonnegative parts:

* For B_z, use row multilinearity. Replacing row i of T by row i of B_z decreases its Pascal row index i+1 to i. This remains increasing or creates equal rows (zero determinant). Every resulting determinant is a Pascal minor with its original column list.
* For T S, use column multilinearity. Replacing column j by column j+1 of T preserves the ordering or creates equal columns. Every nonzero term is a T-minor.
* For E_00, a contribution occurs only if both index lists contain 0, in which case the cofactor is the positive-sign complementary T-minor.

All three prefactors (1-c)/(1+c), c/(1+c), c/(1+c) are nonnegative. By Cauchy-Binet Q is TN in A. All relevant matrix products are finite: Q is upper Hessenberg and row-finite.

For completeness the standard production-matrix implication is valid over this truncated positive cone. For any finite TN matrix Q, its output O with rows e_0^T Q^i is TN: induct on the largest row index, using O=[e_0^T; O_previous Q], Cauchy-Binet for minors avoiding row 0, and expansion along the first row otherwise (zero unless column 0 is included, then positive sign). Apply the same proof to Q^T. The moment Hankel is O (output of Q^T)^T and hence TN. For our infinite Q, truncate at a height greater than the largest total moment index under consideration. Because each forward step increases height by at most one, the finite truncation gives the exact desired moments and inherits TN. This proves the theorem without an order or gap restriction.

## Translation back to F and limitation at F_0

For n>=1, F_n=x f_(n-1). If at least one of the smallest indices is positive, decrease every index of that list by one; the original minor is x^r times an arbitrary f-Hankel minor. If both lists start at 0, expand its Schur complement at F_0=1:
    D=x^(r-1) det( f_(i+j-1)-x f_(i-1) f_(j-1) )_(i,j in the remaining lists).
At x=0 this is a shifted return Hankel minor, positive by the preceding constant-term proof. The rank-one subtraction in the linear term needs an additional argument.

There is a sharp structural obstacle to trying to absorb this subtraction into a universal linear-TN central factor by a subdiagonal similarity. Suppose more generally C=I+x W (mod x^2), W_(i,i-1)=h_i, h_1=1, with constants h_i independent of a,z, and demand C^(-1)P'C-x E_00 be TN in A for c=1. At a=0, P'=T. In the first k rows and columns the determinant of T has constant z^k (Pascal minor det=1 after scaling). In the derivative of the commutator, the inside-block commutator contributes zero (similarity preserves determinant), leaving only the superdiagonal boundary term x h_k at the last diagonal position. Its cofactor is z^(k-1). The subtraction at (0,0) has cofactor k z^(k-1). Thus the x coefficient is (h_k-k) z^(k-1), requiring h_k>=k.

At z=0, P'=Delta R and for i>=1 the linear coefficient in entry (i,0) is
    ((i+1)!)*((i+2)/2-h_i) a^i,
so nonnegative entries require h_i<=(i+2)/2. These bounds conflict for i>=3. This obstruction is to that similarity strategy, not to the Hankel positivity conjecture. Even the commuting similarity above is not known to be positive through higher x-orders; the proof explicitly uses x^2=0.

## Exact replay and status

[sims/check-affine-low-x-agent34.py](../sims/check-affine-low-x-agent34.py) independently evaluates 576 binomial commutator identities (c=0,1/3,1/2,1) and 369 arbitrary-index f-Hankel minors (c=0,1/2,1) by direct production recurrence, permutation determinant expansion, and exact rational coefficient arithmetic. Homogeneity permits z=1 for the latter checks. Both pass. These are diagnostics, not the proof of the unbounded theorem. This result is complementary to the exact highest-x and linear-a results, and does not resolve full joint coefficientwise HTP or establish an original verified-problem count increment.
