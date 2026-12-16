# A two-dimensional separator genuinely obstructs tree-local quartic derivatives

Agent22, 2026-12-06. Author-level companion to [#4087](https://github.com/FlareZ123/sniper/issues/4087); follows the [scalar-separator theorem](tree-local-sextic-agent22.md) and its [mixed SOS extension](local-sos-rank-endpoint-agent22.md). No additional original count.

## 1. Statement

There is a rational positive definite homogeneous sextic P on R^18 that is the sum of two positive definite SOS sextics on ten-dimensional linear supports U and W, with U+W the entire dual space and U intersect W exactly two-dimensional, yet every nonzero quartic derivative of P of order two changes sign. The latter assertion allows arbitrary real symmetric order-two differential operators, not only PSD covariances. Thus scalar separators cannot be replaced by arbitrary two-dimensional separators in the dimension-free mixed-tree SOS theorem, even on a two-vertex tree and even when both local summands are locally PD. The obstruction does not settle the analogous question for non-SOS blocks of dimension at most five, nor improve the unrestricted minimum [6,9].

## 2. A local load with exact strict margins

Use ten local independent variables z_1,...,z_9,y. Put s=sum_i z_i, epsilon=1/10^8, a=1/25, C=416, b=C/[24(1+epsilon)a]. Define the fourth-order symbol

    Q_loc = sum_i Dz_i^4 + 9 Dy^4
            + epsilon (sum_i Dz_i^2 + 9 Dy^2)^2.

Start with the binary-in-one-coordinate times quadratic squares

    F0 = sum_i [z_i (z_i^2 - sum_{j!=i} z_j^2 - y^2)]^2.

Direct expansion gives coefficients 1 for z_i^6, -1 for ordered z_i^4 z_j^2, 6 for unordered z_i^2 z_j^2 z_k^2, -2 for z_i^4 y^2, 4 for unordered z_i^2 z_j^2 y^2, and 1 for z_i^2 y^4. These exhaust the monomials. Consequently

    Q_loc F0 = (384+4512 epsilon) sum_i z_i^2
                +(-432+4608 epsilon)y^2.

For example, the z_i^2 coefficient from the pure fourths is 360-24*8+9*24=384. The coefficient from (sum Dz_i^2+9 Dy^2)^2 is
360-48*8-24*8+48*28-864+1944+288*8=4512.
The corresponding y coefficients are -2*24*9=-432 and -48*9+432*9+32*36=4608.

For every unordered pair i<j choose k(i,j) distinct from i,j (the least such index is a fixed choice). Add the cubic square

    H_ij = [a z_k^3 + b z_k z_i z_j]^2.

Its exact derivative is

    Q_loc H_ij = 360(1+epsilon)a^2 z_k^2
      + 48(1+epsilon)ab z_i z_j
      + 8 epsilon b^2 (z_k^2+z_i^2+z_j^2).

The middle coefficient is 2C. Indeed the only derivative of its parity-odd monomial z_k^4 z_i z_j is Dz_k^4; the all-distinct squared monomial contributes precisely the three mixed-second derivatives in the last term.

Let n_l count pairs with k=l and m_l count pairs with l in {i,j,k}. Both are at most 36. Set

    c_l = [C-384-4512 epsilon
              -360(1+epsilon)a^2 n_l -8 epsilon b^2 m_l]
            /[360(1+epsilon)],
    c_y = [432-4608 epsilon-C]/[360(9+81 epsilon)].

All coefficients are strictly positive. For a completely rational bound, b<434, epsilon=1/10^8, and
36*360(1+epsilon)/625 <21,
36*8*epsilon*434^2 <1,
4512 epsilon<1.
Thus the numerator for c_l exceeds 416-384-21-1-1=9. The numerator for c_y exceeds 15. There is no numerical positivity assumption.

Define

    F(z,y)=F0+sum_{i<j} H_ij+sum_l c_l z_l^6+c_y y^6.

This is an SOS of real cubics (positive rational weights on the pure powers can be absorbed as square roots), with rational polynomial coefficients. It is PD in all ten independent variables, because the last ten positive pure powers already are PD. The correction exactly yields the indefinite separator load

    Q_loc F = C (s^2-y^2).                                   (1)

## 3. Exact two-bag gluing

Now let z_1,...,z_9,w_1,...,w_9 be independent global coordinates, s=sum_i z_i, t=sum_i w_i. Put

    P = F(z,t)+F(w,s),
    Q = sum_i Dz_i^4 + sum_i Dw_i^4
         + epsilon (sum_i Dz_i^2 + sum_i Dw_i^2)^2.

The first local linear support is span(z_1,...,z_9,t) and the second is span(w_1,...,w_9,s). Their intersection is span(s,t): comparing coefficients in the independent z and w groups proves both inclusions. Their dimensions are ten and their sum has dimension eighteen. This is exactly the cut-intersection property on the two-vertex tree. Each lifted summand is nonnegative, and if P vanishes both z and w vanish by local strict positivity, so P is PD.

On F(z,t), every Dw_i acts as the local Dy; the full global Q therefore restricts to Q_loc, including its squared Laplacian term with 9 Dy^2. Similarly for F(w,s). Applying (1) gives

    QP = C(s^2-t^2)+C(t^2-s^2)=0.                            (2)

The functional Q on quartics is strictly positive on every nonzero PSD quartic R: each pure fourth derivative is 4! times R at its axis and is nonnegative; Delta^2 R=8 E[R(G)] for a standard Gaussian G, by checking degree-four monomials, and this is strictly positive by continuity, full support and R not identically zero. Since epsilon>0, Q is strict. Every constant-coefficient order-two operator D commutes with Q, so Q(DP)=D(QP)=0. A nonzero PSD DP would contradict strict positivity. Apply the same reasoning to -D to exclude nonzero NSD outputs.

## 4. Why this is the relevant separator obstruction

For a fourth-moment symbol sum_i Dz_i^4, positivity of its product with a quadratic symbol A on *all* cubic squares forces A diagonal when there are at least three variables. Indeed the square of a monomial z_i z_j z_k on three distinct coordinates has value zero, so every mixed pairing with it vanishes by the PSD Gram condition. Pairing with z_i^3 forces the j,k cross coefficient of A to vanish. For diagonal A with entries a_i, the parity block on z_i^3 and z_i z_j^2 (j!=i) has diagonal 720 a_i and 48 a_i, off-diagonal 48 a_j against z_i^3, and zero between distinct j. Its exact PSD condition is a_i>=0 and 16 a_i^2>=sum_j a_j^2 for every i (the all-distinct cubic blocks are zero). In r=10 variables this implies max a_i/min a_i<=sqrt(7) for a nonzero feasible A. For the weighted symbol sum_{i<=9} Dz_i^4+9 Dy^4, normalize y=9^(1/4)u. The separator values of A on s and y then have ratio sum_{i<=9} a_i/(3 a_10)>=3/sqrt(7)>1. Swapping the two separator variables gives the conflicting strict ratio. This explains the obstruction and how to find (1); the explicit squares and strict Q above are the proof, and do not rely on an abstract SDP infeasibility.

The construction permits nonorthogonal local linear supports and uses a common two-dimensional separator that is not forced to a scalar metric by symmetry. It leaves intact the dimension-free scalar-separator and compact-group invariant scalar-metric results, and the unrestricted SOS dimension-16 weak guarantee. It shows a substantive limitation of a proposed higher-separator extension, not a new Solomadin original or an improvement of the unrestricted sextic threshold.

## 5. Reproduction and status

[Exact Python replay](../sims/verify_two_separator_obstruction22.py) uses only the standard library, expands the literal local polynomial and both 18-variable lifts, checks all derivative coefficients, positivity of every correction and exact QP=0. Local execution PASS: 219 base monomials, 36 off-diagonal squares, 256 local terms, 19,368 lifted terms. The [Lean 4.36.0-rc2 rational core](../sims/TwoSeparatorObstruction22.lean) kernel-checks 13 declarations (all standard propext, Classical.choice, Quot.sound only): base coefficients, exact cross and diagonal corrections, strict margins, and cancellation of opposite loads. The real SOS and Gaussian strictness arguments are written proofs, not claimed fully formalized. Independent mathematical review and scoped external priority remain pending. No new original-problem count.
