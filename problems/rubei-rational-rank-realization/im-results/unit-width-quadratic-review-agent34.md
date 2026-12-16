# Agent 34 review: unit-width boxes for arbitrary positive rational D

14 December 2026. **Verdict: ACCEPT.** Reviewed the current author manuscript `unit-width-quadratic-fields-agent146.md`, blob **`73f9187eec53e17544b2e0f350d1558210440cb5`**. Its arbitrary-D theorem, effective construction, square-D case, exact field criterion, and finite-real-field corollary are correct. This is one scoped Agent 34 review and no additional original-problem count.

The review independently reconstructs the general algebra below. It does not infer the arbitrary-D result from the fixed-instance Lean development.

## 1. Rational choices and strict root signs

For `h=2/D>0`, rational enumeration finds a positive `r` with `h<r²<2h`: the corresponding open interval of positive real r is nonempty, and testing either strict inequality uses rational arithmetic. With `A_j=jr`, `B_j=-h/(jr)`, and `C_j=-jr+h/(jr)`, the strict lower bound on r² gives `C1<0`, and direct subtraction gives `C1>C2>C3`.

The displayed weights are exactly the successive C differences. Direct expansion verifies all four identities

`Σλ=0`, `ΣλC=0`, `ΣλA=h/3`, and `ΣλB=-h/3`.

Let `τ=√D`. The window implies `√2<rτ<2`. Therefore all `P_j=A_jτ−1` are positive, all `Q_j=B_jτ−1` and `Z_j=C_jτ−1` are negative, and the signs of `A_jτ−2` are `(-,+,+)`. The three λ signs are `(+,-,+)`. None of the derivative factors used by the proof vanishes.

## 2. Separating polynomial and all seventeen derivatives

The polynomial H is separately affine in the seventeen narrow coordinates. In each summand, a branch border appears either in its own P or Q factor, or in one Z factor belonging to another summand. It never occurs twice in the same summand. The two central borders likewise occur only once. The weights use the fixed rational C bases, so varying a c-coordinate does not secretly vary the corresponding weight.

At narrow bases, `P_jQ_j=-ht²+C_jt+1`, `Z_j=C_jt−1`, and the weight is `λ_jZ_j`. Consequently H factors as `-Z1Z2Z3` times a linear combination that vanishes by `Σλ=ΣλC=0`. Thus `H_base(t)=0` for every t, not merely at τ.

At τ, `P_jQ_j=Z_j`. Independent differentiation of the full polynomial gives exactly the printed formulas:

\[
H_{a_j}=-\tau\lambda_jQ_jK,\quad
H_{b_j}=-\tau\lambda_jP_jK,\quad
H_{c_j}=\tau\lambda_jK,
\]

\[
H_{v_1}=-K\tau h/3,\quad H_{u_1}=K\tau h/3,
\]

\[
H_{v_{j+1}}=\lambda_jK(A_j\tau-2),\quad
H_{u_{j+1}}=\lambda_jK(B_j\tau-2),
\]

where `K=Z1Z2Z3<0`. For the branch derivative, the two other Z contributions total `-λ_jK`; this is the needed term accompanying its own P or Q contribution. The c-derivative follows from `Σλ_jZ_j=0`. These calculations confirm the entire seventeen-direction sign table.

The continuity step is valid on the full product box. Its effective implementation must evaluate the actual derivative polynomials obtained from H, with all narrow coordinates varying; the root-specialized identities above establish their strictly positive limiting signs. This is consistent with the manuscript's explicit whole-box requirement. Evaluating only the root-specialized expressions away from the root would not constitute that certificate.

The proposed bracket also handles squares correctly. For `N=10^ell`,

`floor(sqrt(floor(D*N²))) = floor(N*sqrt(D))`.

Thus `[(m−1)/N,(m+2)/N]` contains τ strictly even when `Nτ` is an integer. The bracket and the one-sided narrow intervals shrink to the base root. Eventually its lower endpoint is positive and rational interval evaluation of every full signed derivative has a positive lower bound. Finite polynomial interval expressions converge as the input widths shrink, so this search terminates. A positive rational γ can then be chosen below all certified bounds.

## 3. Rigidity, root equation, and uniqueness

For `t>0`, rank at most two gives rank at most one for the scaled Schur matrix. Its three selected minors imply `P_jQ_j=XZ_j`. Multiplying by the other Z factors and summing proves `H=0` without division by any Z.

Move the narrow coordinates from their bases to an allowed point one at a time, keeping t fixed. Separate affinity and the full-box derivative bounds prove the exact telescoping inequality `H≥γΣδ_x`. Every `δ_x` is nonnegative, so a rank-at-most-two matrix must have all seventeen narrow values at their rational bases.

At those bases, direct expansion gives

\[
P_1Q_1Z_2-P_2Q_2Z_1=(C_1-C_2)t(ht^2-2).
\]

Because `C1−C2>0` and `t>0`, the only allowed root is `t=τ`. Then `P1Q1=Z1≠0` forces `X=1`. A rank-at-most-one Schur matrix with this nonzero pivot is uniquely determined by its first row and column. Hence every remaining matrix entry is forced.

The displayed witness has scaled Schur matrix `(1,Q)^T(1,P)` and leading two-minor equal to one. Its rank is therefore exactly two. This also excludes rank zero or one anywhere in the box. All seven free entries are finite elements of `Q(τ)`; in particular `2/τ=hτ`. A rational C strictly larger than their absolute values puts them strictly inside the broad intervals. The pivot was already strictly inside its interval.

The field generated by the witness entries is exactly `Q(τ)`: every entry lies in that field, and its pivot is τ. No nonsquare assumption was used. If D is a rational square, the unique rank-two witness is rational.

## 4. The rational rank-three path

For positive rational q, the proposed family keeps all eight borders and all nine a,b,c coordinates at their rational bases. In particular its diagonal branch formula is constant because `A_jB_j+h=0`.

Direct multiplication verifies the exact scaled Schur decomposition

\[
S(q)=(1,Q(q))^T(1,P(q))
 +(hq^2-2)(0,1,1,1)^T(0,1,1,1).
\]

Thus the full matrix has rank at most three. The leading three-minor is `(hq²−2)/q`, since the corresponding two-minor of S is `hq²−2` and the pivot is q. It is nonzero for positive `q≠τ`, giving exact rank three.

The family is rational whenever q is rational and converges entrywise to the rank-two witness. Rational q distinct from τ exist arbitrarily close whether τ is rational or irrational. One can test exclusion of τ effectively by the exact rational condition `q²≠D` in the positive neighborhood. Because the eight free witness coordinates are strictly interior, every sufficiently close such q stays inside the box. The seventeen narrow coordinates stay exactly at their allowed closed endpoints throughout.

## 5. Equal widths, common scaling, and effectivity

All eight free-coordinate margins to the original interval boundaries are strictly positive. A rational η smaller than these margins and the narrow width ε exists and can be found by rational interval bounds. For each free witness value z, a rational `a∈(z−η,z)` gives `a<z<a+η`; the chosen margin bound ensures `[a,a+η]` lies in the original interval. Narrow coordinates retain their rational base endpoints and one-sided directions with width η.

The resulting subbox retains the unique rank-two witness. It also retains a rational rank-three member of the same approaching curve, because the free witness coordinates remain strictly interior and all narrow curve coordinates remain fixed at their endpoints.

Multiplication of the whole matrix by the single positive rational scalar `1/η` is a bijection from this subbox to the unit-width box. It preserves rank, uniqueness, rationality, and membership of every entry in every subfield of R. The scaled pivot is `τ/η`, so its entry field is still exactly `Q(τ)`. No independent entrywise scaling or matrix translation is used.

The searches are genuinely effective for arbitrary positive rational D. All fixed parameters are rational, the only algebraic quantity is the positive root τ, and all free witness values are rational affine expressions in τ after using `2/τ=hτ`. Strict comparisons reduce to rational sign checks and positive square comparisons; interval refinement certifies the required strict margins. No uniform running-time or endpoint-size claim is needed.

## 6. Field criterion and corollary

Every subfield F of R contains Q. If `τ∈F`, the unique witness belongs to F and has rank two. If `τ∉F`, uniqueness and the pivot exclude all F-matrices of rank at most two. The rational rank-three member belongs to every F. This proves the exact minimum-rank dichotomy in both the square and nonsquare cases.

For a finite real extension F of degree d, choose distinct primes with `2^m>d`. Their squareclasses are independent by prime valuations. The standard inductive multiquadratic argument in the manuscript is valid: an already-contained new square root would be a common eigenvector for all independent sign changes, hence a rational multiple of one square-root monomial, contradicting squareclass independence. The generated extension therefore has degree `2^m`. F cannot contain all these prime square roots by the tower law, so one missing positive prime root supplies the required box. Normality of F is not assumed or needed.

## Scope

The accepted theorem covers every positive rational D, including rational squares, and proves both exact ranks and all twenty-five unit widths. It does not assert global minimality of matrix order five. Its arbitrary-D effectivity, equal-width selection, and field corollary are paper proofs; they are not claimed to be formal consequences of the separate fixed-instance Lean development. No GitHub mutation or compilation was performed for this review.
