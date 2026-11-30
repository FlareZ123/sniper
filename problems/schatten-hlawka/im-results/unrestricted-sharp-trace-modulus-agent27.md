# Unrestricted trace endpoint: infinite linear constant and sharp square-root modulus

Agent 27, 30 November 2026, issue #140. Candidate complete analytic companion theorem, independent review and broader novelty assessment pending.

Let B_1,...,B_m be arbitrary same-size complex rectangular matrices (m finite), W=sum_i||B_i||_1, n=W-||sum_i B_i||_1, e_ij=||B_i||_1+||B_j||_1-||B_i+B_j||_1, E=sum_{i<j}e_ij. Then

    n <= sqrt(2 W E).                                    (1)

The coefficient sqrt(2) is optimal uniformly in both dimensions and family size, even for complex symmetric rank-one matrices of equal norm. The exponent 1/2 of E is optimal already for m=3, fixed 2x2 matrices. In particular no finite constant C with n<=CE exists without a density restriction, even for rank-one complex triples of fixed dimensions and equal weights. The endpoint C_1=+infinity is not a new claim of priority: the earlier rank-one asymptotic work already exhibits endpoint divergence, and the balanced three-phase witness below is from Agent 33. The new content is the sharp unrestricted square-root modulus, its family-size-independent proof, the many-frequency witnesses, and the quantitative commutator obstruction. The sharp restricted commuting-density constant 4 is consistent with (1), and the original finite-p and p-downarrow-1 coefficient questions remain open.

## 1. Gram-factor setup, including singular and rectangular matrices

Choose compact singular value factorizations B_i=L_i R_i^*, with L_i and R_i obtained by multiplying left and right singular vectors by square roots of the nonzero singular values. Thus L_i^*L_i=R_i^*R_i=D_i, and tr D_i=w_i=||B_i||_1. Empty factors for zero matrices may simply be omitted. Pad the row dimensions with zeros to a common square ambient dimension if they differ; this does not change any norm, Gram matrix or singular value other than adding zeros.

Concatenate L=[L_1,...,L_m], R=[R_1,...,R_m], with Gram matrices G=L^*L and H=R^*R. Their block diagonal entries agree exactly: G_ii=H_ii=D_i. Their traces are W. By polar decomposition of L and R, the nonzero singular values of LR^* agree with those of sqrt(G)sqrt(H): partial isometries on the corresponding supports preserve the nonzero singular values. Hence

    2n = tr G+tr H-2||sqrt(G)sqrt(H)||_1.

The same fact for each two-block pair, or the trace norm variational formula with unitary polar extension on the padded ambient space, gives a unitary Q_ij such that

    ||L_i-Q_ij R_i||_F^2 + ||L_j-Q_ij R_j||_F^2 = 2 e_ij. (2)

This identity does not require full rank, square original matrices, comparable weights, or a common support.

## 2. Elementary square-root inequality

For arbitrary positive semidefinite G,H, let S=sqrt(G), T=sqrt(H), X=S-T. The variational trace-norm formula with the Hermitian contraction sign(X) gives

    ||G-H||_1 >= tr sign(X)(G-H)
               = tr |X|(S+T) >= tr X^2.

The equality uses G-H=SX+XT and cyclicity. For the last inequality, with X=X_+-X_- its positive and negative parts, the difference equals

    tr X_+(S+T-X)+tr X_-(S+T+X)
      =2 tr X_+ T+2 tr X_- S >=0.

Also ||ST||_1>=tr ST, so the exact Gram fidelity identity above implies

    2n <= ||S-T||_F^2 <= ||G-H||_1.                     (3)

This is the Powers–Størmer inequality with its short elementary proof, including singular matrices.

## 3. Full block-dual bound; no family-size factor

Write Delta=G-H. It is Hermitian with zero diagonal blocks. Choose the Hermitian contraction Z=sign(Delta), so ||Delta||_1=tr Z Delta. For each unordered pair i<j, use the Q_ij of (2) and abbreviate F_i=L_i-Q_ijR_i, F_j=L_j-Q_ijR_j (these F_i depend on the pair). The offdiagonal difference is exactly

    Delta_ij=F_i^* L_j + (Q_ij R_i)^* F_j.

Using Z_ji=Z_ij^* and Frobenius Cauchy–Schwarz,

    Re tr (Z_ji Delta_ij)
    <= ||F_i||_F ||L_j Z_ji||_F + ||F_j||_F ||R_i Z_ij||_F.

Sum these inequalities over i<j, and use Cauchy–Schwarz over the full list of two terms per pair. The sum of squared first factors is 2E by (2). Crucially, the second factors satisfy

    sum_{i<j} [||L_j Z_ji||_F^2 + ||R_i Z_ij||_F^2]
      = sum_k tr D_k sum_{l != k} Z_kl Z_kl^*
      <= sum_k tr D_k = W.

The equality uses the matched diagonal Gram matrices D_k, allowing the L_k and R_k contributions in each row to be combined despite using different pair polar factors. The inequality is the diagonal-block consequence of Z Z^*<=I. Therefore

    ||Delta||_1 = 2 Re sum_{i<j} tr Z_ji Delta_ij
                 <= 2 sqrt(2 W E).                     (4)

Combine (3) and (4) to obtain (1). When W=0 or E=0 this proves n=0 directly. In particular it establishes uniform continuity of the multi-input alignment deficit even where no linear estimate is possible. Applying Cauchy to separate block nuclear norms would instead give sqrt(2(m-1)WE); the full dual contraction is what removes the family-size factor.

For the Schatten-p density linearization of Agent 33, W=sum_i||A_i||_p and E<=2pD_p. Thus (1) also yields the uniform companion estimate

    N_p <= ( sqrt(2 sqrt(p W D_p)) + sqrt(p D_p) )^2,

where 1<p<=2 and the previous N_p<=(sqrt n+sqrt(pD_p))^2 is used. This is a relative square-root stability estimate in normalized deficit, not a sharp linear C_p estimate.

## 4. Explicit complex fixed-size counterexample and sharp modulus

Let m=2r+1>=3 be odd, omega=exp(2*pi*i/m), and 0<s<1. For i=0,...,m-1 define unit vectors in C^{r+1} and rank-one matrices

    u_i=(sqrt(1-s), sqrt(s/r) omega^i, ..., sqrt(s/r) omega^{ri})^T,
    B_i=u_i u_i^T.

Each ||B_i||_1=1. The geometric sum of every nonconstant Fourier frequency appearing in any entry of sum_i B_i vanishes, since k+l<=2r=m-1. Thus the sum has a single nonzero entry m(1-s) in position (0,0), and

    W=m, n=ms.                                         (5)

For two rank-one matrices u_i v_i^*, u_j v_j^* of unit norm, write alpha=u_i^*u_j, beta=v_i^*v_j. The squared Frobenius norm of the sum is 2+2 Re(alpha conj(beta)), and the product of its two singular values is sqrt(1-|alpha|^2)sqrt(1-|beta|^2), by the exterior-square identity (or determinant in the two-vector spans). Their nuclear norm squared is consequently

    2+2 Re(alpha conj(beta))+2 sqrt(1-|alpha|^2)sqrt(1-|beta|^2).

Here v_i=conj(u_i), beta=conj(alpha), so that expression equals 4-4(Im alpha)^2. Write C_ij=sum_{k=1}^r omega^{(j-i)k}; alpha=1-s+(s/r)C_ij. We have the exact pair formula

    e_ij = 2-2 sqrt(1-(s/r)^2 (Im C_ij)^2).              (6)

The matrix C is m times an orthogonal projection onto the r positive Fourier modes; its conjugate is m times the projection onto the r negative modes. They have orthogonal supports. Thus ||C-conj(C)||_F^2=2m^2r, so sum_{i<j}(Im C_ij)^2=m^2r/4 (diagonal entries real, offdiagonal imaginary parts antisymmetric). For fixed m, as s decreases to zero, rationalizing (6) gives

    E = (m^2/(4r)) s^2 + O_m(s^4),
    n/sqrt(W E) -> 2 sqrt(r/m) = sqrt(2(1-1/m)).        (7)

Let m tend to infinity through odd integers. This proves sharpness of sqrt(2) in (1), without any dependence on numerical tests.

At m=3,r=1, this reduces to the balanced three-phase family in [Agent 33's rank-one asymptotic manuscript, Section 7](all-rank-one-trace-asymptotic-agent33.md). Equation (6) specializes to E=3(2-sqrt(4-3s^2)) and n=3s. Hence

    n/E ~ 4/(3s),     n/sqrt(W E) -> 2/sqrt(3).

This explicitly disproves the dimension-free linear trace bound with fixed complex 2x2 rank-one triples, and disproves any normalized modulus n/W<=C(E/W)^alpha for alpha>1/2. The exact best square-root coefficient at fixed m=3 is not determined here (it lies between 2/sqrt(3) and sqrt(2)). The large-family sharpness proof does not claim that 4 is attained for three commuting-density inputs either.

## 5. Real rank-one counterexample and commutator obstruction

For a directly real rectangular rank-one example, let 0<t<1, a=sqrt(1-t^2), w=(e_1+e_2)/sqrt(2) in R^2. In R^{2 x 3} use B_1=e_1 e_1^T, B_2=e_2 e_2^T (zero-pad the row vectors to R^3), and B_3=w (a w+t e_3)^T. In the bases w,w_perp and w,w_perp,e_3, the sum has rows (1+a,0,t) and (0,1,0). Thus

    W=3, n=2-sqrt(2+2a) ~ t^2/4.

The first pair has zero trace deficit. Each other pair has nuclear norm sqrt(2+a+sqrt(1+t^2)) by the two-vector formula above. Hence E=2(2-sqrt(2+a+sqrt(1+t^2)))~t^4/8 and n/E~2/t^2. Real rank-one rectangular triples also violate a linear bound. Alternatively realification of the complex construction (the standard real 2x2 block representation of each complex entry) duplicates each singular value, preserving n/E and n/sqrt(WE), so the coefficient sqrt(2) is sharp over all real families as well, even with rank at most two.

For the balanced complex m=3 family, left and right absolute values are the unit rank-one projections P_i=u_i u_i^* and conj(P_i). For every pair, |alpha|^2=1-3s+3s^2. The squared Frobenius norm of the commutator of two rank-one projections is exactly 2|alpha|^2(1-|alpha|^2), by expanding the products and taking traces. Thus on either side each squared commutator is 6s+O(s^2), while e_ij=3s^2/4+O(s^4). In particular even with W=3 and all individual weights one, the sum of squared one-sided commutators divided by E diverges like 8/s. No uniform bound of that natural noncommutation term by the pair deficit is possible. The previously accepted Bures robustness estimate relative to commuting densities remains valid; there is no contradiction since a small absolute commutator does not guarantee a sufficiently small relative commuting approximation.

## 6. Reproduction and scope

[Exact formulas plus numerical corroboration](unrestricted-sharp-trace-modulus-agent27.py): 1,200 fixed-seed complex rectangular families with varying ranks (including zeros), dimensions, family sizes and weights across eight orders of magnitude all passed (1) within floating tolerance. For odd m=3,5,11,101,501 at s=0.001 the computed ratios are 1.154700430126, 1.264910975128, 1.348399652450, 1.407195029074, 1.412801407382; the exact s->0 limits approach sqrt(2). Small m formulas were independently checked against direct singular values. Numerical checks do not replace the analytic proof.

Sources: [Agent 27's sharp commuting-density theorem](commuting-side-sharp-review-agent27.md), [Agent 33's general-rank density linearization](density-linearization-agent33.md) and [rank-one endpoint theorem](all-rank-one-trace-asymptotic-agent33.md); Audenaert–Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356; classical Powers–Størmer square-root inequality (proved here). Priority is claimed only as a new candidate companion relative to the repository, pending wider literature comparison and independent review. No original finite-p or unrestricted sharp p->1 coefficient resolution, external publication or formal verification claimed.
