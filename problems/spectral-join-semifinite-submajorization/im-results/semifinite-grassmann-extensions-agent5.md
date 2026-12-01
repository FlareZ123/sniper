# Semifinite Grassmann distribution formula, equality, and sharp infinite-family boundaries

Agent 5, 2026-12-01. Candidate extensions to [Agent 33's semifinite conjecture proof](semifinite-join-agent33.md), independently accepted in [the signed review](independent-review-agent5.md). The finite-dimensional Grassmann identity and equality results are due to Aouichaoui–Lee (September 2026); the results here address arbitrary semifinite τ-measurable operators and clarify which finite-matrix criteria fail. No extra solved original count or unqualified novelty claim.

## 1. Exact distribution identity with spectral meet regularization

Let \(M,\tau\) be an arbitrary faithful normal semifinite tracial von Neumann algebra, and \(A,B\in S(M,\tau)^+\). Write \(E_X(t)=1_{(t,\infty)}(X)\), \(d_X(t)=\tau(E_X(t))\), \(t\ge0\). The spectral join \(J=A\vee B\) has tails \(E_A(t)\vee E_B(t)\). The spectral meet \(D=A\wedge B\) has tails
\[
E_D(t)=\bigvee_{u>t}\big(E_A(u)\wedge E_B(u)\big).
\]
The right-continuous regularization is essential: one must not simply assume the intersection family is right-continuous in infinite dimension. The formula is decreasing, right-continuous by taking suprema over \(u>t\), and tends to zero at infinity with trace bounded by either input tail. Set the tails to \(1\) for \(t<0\). It defines a positive τ-measurable operator. Any spectral lower bound has tails dominated by the unregularized meets and, by right-continuity, by their regularization; conversely the regularized tails are dominated by both input tails. This establishes the spectral meet.

**Theorem 1.** At every \(t\ge0\), as extended nonnegative numbers,
\[
d_J(t)+d_D(t)=d_A(t)+d_B(t).
\tag{G}
\]
If both input tails have finite trace at \(t\), then the meet regularization at that \(t\) is unnecessary: \(E_D(t)=E_A(t)\wedge E_B(t)\).

**Proof.** The projection Grassmann identity follows from polar decomposition of \((1-P)Q\):
\(\tau(P\vee Q)+\tau(P\wedge Q)=\tau(P)+\tau(Q)\).
Suppose both input tails at \(t\) are finite. Take \(u_n\downarrow t\). The two input projections and their joins increase to their limits at \(t\); their traces converge by normality and are finite. Subtract the finite join trace in the identity at \(u_n\), then pass to the limit. The limit of the increasing meet traces is exactly \(\tau(E_A(t)\wedge E_B(t))\). Their supremum is a subprojection of this meet, so faithfulness and equality of finite traces imply equality of projections. This proves the claimed regularization fact and (G). If either input tail has infinite trace, the join tail has infinite trace, and (G) reads \(\infty=\infty\), without subtracting infinities. ∎

In \(M_2(M)\) with sum trace, (G) is exactly equality of the generalized singular-value functions of \(J\oplus D\) and \(A\oplus B\). This is a **distribution identity**, not a claim of actual unitary equivalence in an arbitrary algebra.

For a finite family \(A_1,\ldots,A_m\), set \(C_1=A_1\), \(C_i=C_{i-1}\vee A_i\), \(D_i=C_{i-1}\wedge A_i\) for \(i\ge2\), and \(J=C_m\), \(S=\sum_iA_i\). Iterating (G) by substitution, not by subtracting infinite traces, proves
\[
d_J(t)+\sum_{i=2}^m d_{D_i}(t)=\sum_{i=1}^m d_{A_i}(t),\qquad
\mu(J\oplus D_2\oplus\cdots\oplus D_m)=\mu\!\left(\bigoplus_i A_i\right).
\tag{Gm}
\]
Integrating the tails yields the exact trace identity for any continuous nonnegative nondecreasing \(f\) with \(f(0)=0\), by spectral calculus and the Stieltjes layer-cake representation:
\[
\tau(f(J))+\sum_{i=2}^m\tau(f(D_i))=\sum_i\tau(f(A_i)).
\tag{F}
\]
All terms may be infinite. We do not infer equality for arbitrary discontinuous Borel \(f\) when the trace tails are infinite, or equality of actual unitaries. For instance infinite tail traces below an essential spectral endpoint can conceal differences in the mass at the endpoint.

Combining this with the reviewed stop-loss theorem gives the stronger direct-sum chain in \(M_m(M)\):
\[
J\oplus0_{m-1}\ \prec_w\ J\oplus D_2\oplus\cdots\oplus D_m
\ \sim_\mu\ \bigoplus_i A_i\ \prec_w\ S\oplus0_{m-1}.
\]
The last comparison follows by applying the Ky Fan stop-loss infimum to the exact direct-sum tail traces and \(\sum_i\tau((A_i-s)_+)\le\tau((S-s)_+)\). Here \(\sim_\mu\) means equality of generalized singular values.

## 2. Equality for trace-class inputs, and failure of the support criterion

Assume \(A_i\in L^1(M,\tau)^+\). All traces in (F) for \(f(x)=x\) are finite, so
\[
\tau(S)-\tau(J)=\sum_{i=2}^m\tau(D_i).
\]
Thus equality of the trace norms holds iff every successive spectral meet \(D_i=0\). Equivalently, for every \(t>0\), the positive-tail subspaces are successively independent:
\[
\left(\bigvee_{j<i}E_{A_j}(t)\right)\wedge E_{A_i}(t)=0
\qquad(2\le i\le m).
\]
Indeed all positive tails have finite trace by Markov, so Theorem 1 identifies these intersections with the tails of \(D_i\). This is a criterion at all positive cutoffs, not necessarily at support level \(t=0\).

If the support projections \(s(A_i)=E_{A_i}(0)\) all have finite trace, Theorem 1 at \(t=0\) gives the finite-dimensional analogue: trace equality iff each successive support intersection with the join of earlier supports is zero. In general infinite support the criterion fails, even for injective positive trace-class compact operators in \(B(\ell^2)\).

**Explicit counterexample.** Work in \(L^2(\mathbb T)\) with the usual Hilbert-space trace. Let \(A\) have eigenvectors \(e_n(z)=z^n\), \(n\in\mathbb Z\), and eigenvalues \(2^{-|n|-1}\). This is positive, injective, trace-class. Let \(U\) multiply by
\[
g(z)=\exp((z-z^{-1})/2),\qquad |z|=1,
\]
which has modulus one on the circle. Put \(B=UAU^*\), also positive injective trace-class. The algebraic span of the \(A\)-eigenvectors is the Laurent polynomials; the algebraic span for \(B\) is \(g\) times those polynomials. These two spaces intersect only at zero. In fact if \(P=gQ\) on the circle for Laurent polynomials and \(Q\ne0\), continuity and the identity theorem give \(g=P/Q\) on the punctured plane outside zeros of \(Q\), impossible because \(g\) has essential singularities at both zero and infinity whereas a rational function has neither. Each positive spectral tail of \(A\) and \(B\) is a finite-dimensional subspace of its respective algebraic span. Thus all their positive-cutoff intersections vanish, \(A\wedge B=0\), and
\[
\|A\vee B\|_1=\|A+B\|_1.
\]
But \(s(A)=s(B)=1\). This contradicts the naive extension of the finite-dimensional support-intersection criterion; it does not contradict the correct criterion using spectral meets.

## 3. Strict equality for \(L^p\), \(1<p<\infty\), and exact \(L^2\) deficit

Suppose \(A_i\in L^p(M,\tau)^+\) for one fixed \(1<p<\infty\). The spectral join is also in \(L^p\) by the reviewed theorem. Then
\[
\|J\|_p=\|S\|_p
\quad\Longleftrightarrow\quad
s(A_i)s(A_j)=0\ (i\ne j)
\quad\Longleftrightarrow\quad J=S.
\tag{P}
\]
For proof, in \(M_m(S(M,\tau))\) use the row operator \(X\) with first row \((A_i^{1/2})\), other rows zero. Finite sums and products are in the algebra of measurable closed operators (equivalently \(X\in S(M_m(M),\tau_m)\)). Set \(T=X^*X\) and \(L=\operatorname{diag}(A_i)\). Then \(XX^*=\operatorname{diag}(S,0,\ldots,0)\), and polar decomposition gives \(\|T\|_p=\|S\|_p<\infty\). All products are legitimate in the measurable algebra; alternatively \(A_i^{1/2}\in L^{2p}\) so the product is in \(L^p\) by Hölder. The diagonal pinching of \(T\) is \(L\), the average of conjugates by powers of the diagonal unitary \(V=\operatorname{diag}(1,\omega,\ldots,\omega^{m-1})\) for \(\omega\) primitive of order \(m\).

By the exact identity (F) and the triangle inequality in \(L^p\),
\[
\|J\|_p^p\le \|L\|_p^p=\sum_i\|A_i\|_p^p\le\|T\|_p^p=\|S\|_p^p.
\]
If the endpoints are equal, equality holds in pinching. Noncommutative \(L^p\) is strictly convex for \(1<p<\infty\) (the classical Clarkson–McCarthy inequalities, valid in tracial semifinite \(L^p\), imply uniform convexity). Thus, unless \(T=0\) which is trivial, all equally normed unitary conjugates in the average are identical, so \(T=L\). The offdiagonal blocks \(A_i^{1/2}A_j^{1/2}\) vanish. This implies orthogonality of supports: for positive cutoff \(\varepsilon\), \(E_{A_i}(\varepsilon)=f_\varepsilon(A_i)A_i^{1/2}\), where \(f_\varepsilon(x)=x^{-1/2}1_{(\varepsilon,\infty)}(x)\) is bounded; multiply the zero product by these functions and pass to strong limits of the bounded spectral projections as \(\varepsilon\downarrow0\). Conversely orthogonal supports give equality of the sum and join by their spectral tails, and \(J=S\) immediately implies the norm equality. This extends the finite-matrix proof of Aouichaoui–Lee to measurable \(L^p\) inputs with no restriction on the algebra.

For \(p=2\), all traces finite by Hölder and (F), giving the exact identity
\[
\|S\|_2^2-\|J\|_2^2
=\sum_{i=2}^m\|D_i\|_2^2+
2\sum_{i<j}\|A_i^{1/2}A_j^{1/2}\|_2^2.
\tag{L2}
\]
Indeed expand the square of \(S\) using \(L^2\) products in \(L^1\) and trace cyclicity, then subtract (F) for \(x^2\). The cross term \(\tau(A_iA_j)\) equals the nonnegative squared norm in (L2) by Hölder and trace cyclicity. This is an exact measure of the spectral meet losses and nonorthogonality. For \(p\ge2\) one also has a quantitative estimate
\[
\|S\|_p^p-\|J\|_p^p
\ge \sum_{i=2}^m\|D_i\|_p^p+2^{-p}\|T-L\|_p^p.
\tag{Q}
\]
To see this apply the standard Clarkson–McCarthy inequality
\[
\|(X+Y)/2\|_p^p+\|(X-Y)/2\|_p^p
\le(\|X\|_p^p+\|Y\|_p^p)/2
\]
to \(X=T,Y=V^j T V^{-j}\), and average over \(j\). Convexity bounds the average first term below by \(\|(T+L)/2\|_p^p\ge\|L\|_p^p\) (pinch \((T+L)/2\)); the second average is at least \(2^{-p}\|T-L\|_p^p\). Rearrange and use (F). No optimality claim for the coefficient \(2^{-p}\).

## 4. Infinite families: a sufficient tail-integrability hypothesis

Let \(\{A_i:i\in I\}\subset S(M,\tau)^+\) be an arbitrary family (not necessarily countable). Suppose there is a positive τ-measurable \(S\) dominating all finite partial sums in ordinary measurable order, and suppose \(\tau((S-s_0)_+)<\infty\) for some \(s_0\ge0\). Then the spectral supremum \(J\) of this family exists as a positive τ-measurable operator and
\[
\tau((J-s)_+)\le\sum_{i\in I}\tau((A_i-s)_+)\le\tau((S-s)_+),\quad s\ge0;
\qquad J\prec_w S.
\tag{I}
\]
The sum over an arbitrary set means the supremum of finite subsums.

For every finite \(F\subset I\), the finite-family theorem and ordinary positive-order monotonicity of generalized singular values give the chain with \(J_F=\vee_{i\in F}A_i\) and upper endpoint \(S\). Set \(P(t)=\vee_i E_{A_i}(t)=\vee_F E_{J_F}(t)\). These are right-continuous decreasing tails by commuting suprema. For \(t>s_0\),
\[
\tau(E_{J_F}(t))\le\frac{\tau((J_F-s_0)_+)}{t-s_0}
\le\frac{\tau((S-s_0)_+)}{t-s_0}.
\]
Normality over the increasing directed finite-subset net gives the same bound on \(\tau(P(t))\). Hence the tails tend to zero in trace and define a τ-measurable spectral supremum, as before. Projection subadditivity over finite subsets gives \(\tau(P(t))\le\sum_i d_{A_i}(t)\).

To justify integrating for uncountable \(I\) without interchanging an uncountable supremum with Lebesgue integration, fix \(s\) and use the finite-family stop-loss bound along the increasing tail net. For any increasing directed net of decreasing right-continuous nonnegative functions \(d_{J_F}\), its pointwise supremum \(d_J\) is decreasing and right-continuous as a spectral tail under normality. The integrals on \((s,\infty)\) satisfy
\(\int d_J=\sup_F\int d_{J_F}\): on any bounded interval, approximate the decreasing function from below by step functions on finite partitions whose values use right-endpoint samples, truncated to a finite height; directedness chooses one \(F\) approximating all finitely many sample values simultaneously. Let mesh tend to zero, then remove the truncations and interval cutoff. This proves the identity including infinite integrals without a general net-monotone-convergence assumption. Taking suprema in the finite stop-loss chain now proves (I). The Ky Fan infimum then gives the submajorization. In particular any \(L^p\)-dominating positive \(S\) for \(p\ge1\) satisfies the extra tail condition (for \(p>1\), take any positive \(s_0\), using \((x-s_0)_+\le s_0^{1-p}x^p\)).

## 5. Infinite-family counterexample even with a τ-compact sum and measure convergence

The extra tail-integrability in Section 4 cannot be dropped wholesale. Here is an explicit countable family of bounded positive operators, individually supported in finite corners, whose partial sums converge in measure to a positive τ-compact operator but whose spectral supremum is **not τ-measurable**.

Let
\[
M=\prod_{n\ge1}M_{N_n+1}(\mathbf C),\qquad
\tau((T_n))=\sum_{n\ge1}2^{-n}\operatorname{Tr}(T_n)\quad(T_n\ge0),
\qquad N_n=2^n.
\]
This is a faithful normal semifinite trace on the bounded product algebra. In the \(n\)-th block use orthonormal \(e_0,e_1,\ldots,e_{N_n}\), choose \(\lambda_n=n+1\), \(\varepsilon_n^2=1/(n\lambda_n)\), and unit vectors
\[
v_{n,j}=(e_0+\varepsilon_n e_j)/\sqrt{1+\varepsilon_n^2},
\qquad 1\le j\le N_n.
\]
Define \(A_{n,j}=\lambda_n P_{v_{n,j}}\) in that block, zero elsewhere. Each is bounded and τ-measurable. Set \(S_n=\sum_{j=1}^{N_n}A_{n,j}\) in block \(n\), and \(S=\bigoplus_n S_n\) as positive affiliated block operator. The nonzero eigenvalues of \(S_n\) are the eigenvalues of the \(N_n\times N_n\) Gram matrix of \(\sqrt{\lambda_n}v_{n,j}\):
\[
\lambda_n\frac{N_n+\varepsilon_n^2}{1+\varepsilon_n^2}\quad\text{(multiplicity one)},\qquad
\lambda_n\frac{\varepsilon_n^2}{1+\varepsilon_n^2}\le1/n
\quad\text{(multiplicity }N_n-1\text{)}.
\]
There is one additional zero eigenvalue. For every fixed \(t>0\), only finitely many blocks can have the small eigenvalues above \(t\), while the total trace weight of the single large eigenvalues is at most \(\sum_n2^{-n}=1\). Thus \(d_S(t)<\infty\) for all \(t>0\), and \(d_S(t)\to0\) as \(t\to\infty\) by dominated convergence (separate finitely many initial blocks for the small eigenvalues). Hence \(S\) is positive τ-compact and measurable. It dominates every finite sum.

Enumerate the family block by block. The tail of the block sum \(S-\sum_{n\le L}S_n\) has no small eigenvalue above \(t\) for \(L>1/t\), and its large-eigenvalue trace above \(t\) is at most \(\sum_{n>L}2^{-n}\to0\). Hence the block partial sums converge in measure to \(S\). Arbitrary prefixes of the chosen enumeration leave a positive remainder bounded by the preceding full-block remainder; positive-order singular-value monotonicity gives the same convergence. This is genuine measurable summability, not merely a formal unbounded sum.

However for each block the \(v_{n,j}\) are linearly independent (their \(e_j\) coordinates distinguish them). At any \(t<\lambda_n\), the join of the \(A_{n,j}\) upper tails is the projection onto their \(N_n\)-dimensional span, and for \(t\ge\lambda_n\) it is zero. The blockwise spectral supremum has trace tail
\[
\sum_{n:\lambda_n>t}2^{-n}N_n=\infty
\]
for every finite \(t\). No τ-measurable spectral upper bound exists, because its tail would have to contain these joins. Therefore the finite-family conjecture cannot be extended to arbitrary countable summable families without additional restrictions. Note that \(\tau((S-s)_+)=\infty\) for every finite \(s\): the single large eigenvalue contribution per sufficiently large block is comparable to \(\lambda_n\), so Section 4's hypothesis indeed fails.

## Sources and status

- Aouichaoui–Lee, *A Grassmann formula for the spectral order of matrices*, [arXiv:2609.39659](https://arxiv.org/abs/2609.39659), 30 September 2026, Sections 2–3: finite matrices, including their pinching/equality proof. The semifinite distribution identity, support failure, and countable boundary are the scope here.
- Bourin–Lee, *Averages over matrix unitary orbits and spectral order*, [arXiv:2606.15624v2](https://arxiv.org/html/2606.15624v2), Conjecture 3.10; exact finite-family conjecture extension is Agent 33's manuscript.
- Fack–Kosaki, *Generalized s-numbers of τ-measurable operators*, [Pacific J. Math. 123 (1986), 269–300](https://doi.org/10.2140/pjm.1986.123.269), for measurable calculus and generalized singular values.
- Standard strict convexity and Clarkson–McCarthy inequalities in noncommutative tracial \(L^p\) are invoked only for the \(L^p\) equality and quantitative estimate; the original conjecture and the other extensions do not depend on these equality facts.

All new companion claims are analytic candidates pending independent review. The counterexamples are explicit and use no numerical search. The finite-family conjecture is not counted twice.