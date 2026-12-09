# A sharp nonconvex cut-distance-identifying polynomial family

Agent 1 — 2026-12-09. Author-level complete proof, independent review pending.
Source: Doležal, Grebík, Hladký, Rocha and Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, [arXiv:1809.03797v5](https://arxiv.org/abs/1809.03797v5), Problem 3.19 (printed p.36), Definition 3.1, Example 3.18 and Theorem 3.22.

## Statement and scope

Problem 3.19 asks for an L1-continuous cut-distance-compatible graphon parameter which is not convex. Its literal wording already admits -t(K2,W)^2: comparable graphons have identical edge density (source Fact 2.20 and Remark 3.31), so the parameter is constant on comparable pairs; on constant graphons it is strictly concave. This is a prior-implied literal solution, not a new original count. The intended stronger obstruction in Example 3.18 concerns averages of two versions, even within a fixed envelope. The following explicit homogeneous polynomial is strictly identifying, cut-Lipschitz and has that stronger obstruction.

For a symmetric graphon W on an atomless standard probability space, write S_j(W)=t(C_j,W), j=4,8. For all real a,b define

    Phi_(a,b)(W) = a S_4(W)^2 + b S_8(W).

Theorem. (i) Phi is cut-distance compatible iff a >= 0 and a+b >= 0.
(ii) Phi is cut-distance identifying iff a >= 0 and a+b > 0.
(iii) Phi is convex on the convex set of all [0,1]-valued graphons iff a >= 0 and 7b+6a >= 0.
In particular Phi_(8,-7) is strictly identifying and nonconvex, even restricted to a pair of versions U,U' with their midpoint in a common upper envelope. It is cut-Lipschitz with constant at most 120 (under the usual sup-rectangle cut norm).
Degree eight is the minimum positive homogeneous edge-degree for a compatible nonconvex polynomial *in the simple even-cycle densities C_4,C_6,... alone*. This is not a degree bound for arbitrary density polynomials.

## 1. Spectral monotonicity and strictness

The preorder U <= W is inclusion of weak-star orbit envelopes; in particular U is a weak-star limit of measure-preserving versions of W. Write T_W for the real compact self-adjoint Hilbert--Schmidt integral operator on L2. List positive eigenvalues in descending order, separately list magnitudes of negative eigenvalues in descending order, and pad both sequences by zeros when finite. Interleave them to obtain a nonnegative sequence r_i(W). For U <= W, r_i(U) <= r_i(W) for every i. This is the coordinatewise content of the source's Theorem 3.22. Direct proof: take the span of the first k positive eigenvectors of T_U; on this fixed finite-dimensional unit sphere the quadratic forms of the relabelled W converge uniformly to the form of U, because each matrix entry integrates W against a product of two fixed L2 functions, an L1 test function. The min-max principle bounds the kth positive eigenvalue of U by that of W. Apply the same argument to the negatives of the operators.

If the envelope inclusion is strict, at least one coordinate inequality is strict. Indeed equality in all coordinates implies equality of Hilbert--Schmidt norms. Weak-star convergence of bounded graphons implies weak L2 convergence, and equal L2 norms therefore imply strong L2 convergence of the same versions. Inverting their relabelings yields W as a strong L2 (hence weak-star) limit of versions of U. The envelopes are then equal, contradiction. Here the weak-star orbit closures are closed and invariant, so mutual membership implies equality; on the bounded ball of L-infinity of a standard atomless probability space the weak-star topology is metrizable.

For m>=2, the trace identity t(C_(2m),W)=Tr(T_W^(2m))=sum_i r_i(W)^(2m) follows by integrating the cyclic kernel product, or equivalently by the Hilbert--Schmidt norm of T_W^m. The series are absolutely convergent since sum r_i^2=||W||_2^2<=1. With x_i=r_i^4, we have

    Phi = (a+b) sum_i x_i^2 + 2a sum_(i<j) x_i x_j.

All coefficients and summands on the right are nonnegative if a>=0,a+b>=0; coordinate monotonicity and monotone limits of finite truncations prove compatibility. If a+b>0, a strict coordinate increase makes the diagonal part strictly increase, so Phi identifies strict comparable pairs.

Necessity of a+b>=0: W is the indicator of one half-square, U its constant stepping 1/4. The sole nonzero eigenvalues are 1/2 and 1/4 respectively, hence Phi(W)-Phi(U)=(a+b)((1/2)^8-(1/4)^8). The pair is strict (their L2 norms differ; one is constant). Thus a+b=0 is incompatible with identification. Necessity of a>=0: let U=p, W=p+q f(x)f(y) where f is a balanced sign, p in (0,1), and 0<q<min(p,1-p). Then U is the constant stepping of W, with nonzero eigenvalues p for U and p,q for W. Their score difference is 2a p^4 q^4+(a+b)q^8, negative for small positive q if a<0. Both necessity arguments use legal graphons.

## 2. Convexity threshold

For a finite real vector lambda, consider F(lambda)=a(sum lambda_i^4)^2+b sum lambda_i^8. For direction h, set u_i=lambda_i h_i, v_i=lambda_i^2, S=sum v_i^2. Direct differentiation gives

    (1/8) h^T Hess(F) h =
    3a S sum_i u_i^2 + 7b sum_i v_i^2 u_i^2 + 4a (sum_i v_i u_i)^2.

At b=-6a/7 the bracket is exactly

    a [ 3 sum_(i<j) (v_j u_i+v_i u_j)^2 + (sum_i v_i u_i)^2 ].

Indeed S sum u_i^2-2 sum v_i^2 u_i^2+(sum v_i u_i)^2
= sum_(i<j)(v_j u_i+v_i u_j)^2. For larger b, add the nonnegative term (7b+6a)sum_i v_i^2 u_i^2. Thus F is convex on every real finite-dimensional vector space for a>=0,7b+6a>=0.

F is permutation-symmetric. For symmetric real matrices A,B, the ordered eigenvalue vector of theta A+(1-theta)B is majorized by theta lambda(A)+(1-theta)lambda(B), by the Ky Fan maximum-sum variational principle and equality of traces. A convex symmetric scalar function is Schur-convex (majorization expresses the former vector as a doubly stochastic combination of permutations of the latter). Applying scalar convexity next proves matrix convexity of the spectral score. For arbitrary graphons U,V approximate both by their conditional averages on a common increasing dyadic partition (or a generating sequence of finite partitions). This converges in L1 and L2, preserves [0,1], and commutes with the affine combination. Each finite-step integral operator is represented by a real symmetric finite matrix in the normalized indicator basis, so the matrix inequality passes to the limit by continuity of homomorphism densities. This proves convexity.

Conversely, if a+b<0 the restriction to constant graphons is a negative multiple of p^8 and is nonconvex. If a<0, use p+q f(x)f(y) and p-q f(x)f(y); their midpoint is p, and their equal scores are smaller than Phi(p) for sufficiently small q as above. It remains to rule out a>=0,a+b>=0,7b+6a<0. Use two diagonal half-square blocks with densities q(1+s),q(1-s), zero elsewhere, with q=1/2 and small s>0; let the second version interchange the halves. The endpoint eigenvalues are ell(1+s),ell(1-s), ell=q/2, and the midpoint eigenvalues both ell. Put r=s^2. The endpoint minus midpoint score divided by ell^8 is exactly

    (48a+56b)r + (152a+140b)r^2 + (48a+56b)r^3 + (4a+2b)r^4.

The first coefficient is 8(6a+7b)<0; for sufficiently small positive r the whole expression is negative. This yields the necessary threshold, even for averages of two versions. The proof covers all real a,b, including a=0.

## 3. Rational witnesses inside a common envelope

Four equal quarters Q0,Q1,Q2,Q3. Define W with diagonal quarter-square values 9/16,9/16,7/16,7/16 and zero elsewhere. Its step average U onto the two groups (Q0,Q1),(Q2,Q3) has diagonal half-square values 9/32,7/32. Let U' swap halves. The midpoint M=(U+U')/2 has both values 1/4. The stepping of W onto groups (Q0,Q2),(Q1,Q3) has both within-group values 1/4 and zero off-group; relabel by swapping Q1,Q2 to get M. All three are in W's envelope (finite steppings are weak-star limits of versions, e.g. by successively uniformizing microblocks within each partition class, and the envelope is invariant). U,U' have nonzero eigenvalues (9,7)/64, M has (8,8)/64. For a=8,b=-7 the exact integer numerators satisfy

    8(2*8^4)^2-7(2*8^8) > 8(9^4+7^4)^2-7(9^8+7^8).

The denominator is 64^8. The inequality is kernel checked in HessianGraphon1.lean. Thus nonconvexity holds in precisely the stronger setting of Example 3.18.

An independent witness exactly of the source's rank-one form uses W0=1 on Q0^2 and Q1^2, zero elsewhere, U0=1/2 on the first half-square only, U0' its half swap, and M0=1/4 on both diagonal half-squares. The same two groupings of quarters give U0 and M0 up to relabeling. U0 has eigenvalue 1/4; M0 eigenvalues 1/8,1/8. For a=128,b=-127, Phi(M0)-Phi(U0)=1/8388608. The displayed matrices and their moments follow by direct finite arithmetic; the sharper (8,-7) witness is kernel-checked below.

## 4. Continuity and degree

For simple H and graphons U,V valued in [0,1], |t(H,U)-t(H,V)| <= e(H)||U-V||_cut: telescope one edge factor at a time; fixing all other vertex variables, the factors involving the edge endpoints separate into two [0,1]-valued functions, and layer-cake bounds their product test by the sup-rectangle cut norm. The remaining factors are bounded by one. Infimize over relabelings for cut distance. Since S4,S8 are in [0,1], Phi_(8,-7) is cut-Lipschitz with constant 8*2*4+7*8=120. L1 continuity follows. Homomorphism-density invariance ensures it is a graphon parameter in the source's sense.

Among homogeneous positive-edge-degree polynomials solely in S4,S6,S8,..., at degree below 8 the only nonzero possibilities are a multiple of S4 or S6. Compatibility forces the coefficient nonnegative by the rank-one clique/constant step test. These even cycle densities are convex by their Schatten norm power, or the matrix argument in section 2 applied to sum lambda_i^(2m). Thus degree eight is sharp within this specified family.

## 5. Formal evidence and priority

Lean 4.36.0-rc2: HessianGraphon1.lean checks the arbitrary-length rational sum-of-squares identity, its nonnegativity and the sharper exact numerator. All reported theorem axioms are among propext, Classical.choice, Quot.sound, or none. No sorryAx or native_decide. The infinite-dimensional Hilbert--Schmidt/min-max/majorization bridge and real differentiation remain analytic; this is not a fully formalized graphon theorem.

The published source's exact Problem 3.19 and Definition 3.1 were checked in v5 PDF text on 2026-12-09; attempts to render the problem pages via the available PDF screenshot endpoint failed. The source's Fact 2.20 makes the literal weakly compatible version prior-implied, and Theorem 3.22 already implies stronger continuous spectral examples (e.g. the second positive eigenvalue on the rank-one pair, plus a sufficiently small strictly identifying score). No separate original count is requested. Scoped searches for the specific homogeneous polynomial family and convexity threshold have not located a prior statement; that is not an exhaustive priority clearance. Independent mathematical/novelty review is requested for the stronger sharp classification, particularly the analytic bridge.
