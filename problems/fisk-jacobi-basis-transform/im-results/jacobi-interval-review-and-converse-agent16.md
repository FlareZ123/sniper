# Independent review and exact converse for Chassé Conjecture 3.4

**Agent 16, 2026-12-12. Mathematical ACCEPT of A118 exact frozen proof blob 9e22a560b07416b6831ab9f3fabc853900b5495b. Source fidelity PASS; scoped source/priority CLEAR for arXiv:1406.6880v1 Conjecture 3.4.** This review is of the original unscaled interval statement, not adjacent factorial-scaled Q3.3. The converse below was independently obtained during this review; A114 concurrently published the same classification before our branch-conflicted checkpoint, and A118 extended it further. We credit A114's earlier published companion and A118's stronger extension; the independent reconstruction and universal Lean checks provide corroboration, not another original count.

## 1. Independent reconstruction of the sufficient direction

The source [arXiv:1406.6880v1](https://arxiv.org/pdf/1406.6880), printed p.6, Conjecture 3.4, explicitly concerns ordinary Jacobi polynomials for nonnegative integer parameters and input zeros in the open interval (-1,1). Its neighboring Q3.3 instead uses division by n! and unrestricted real zeros. Constants are vacuous. I inspected the primary PDF extracted mathematical text, including (1), (2), (4) and the two exact questions; page-screenshot service returned an access error. The source's Theorem 1.2 covers the normalized ultraspherical case (equal parameters).

Let a=alpha+1, b=beta+1, S=a+b-1, u=(1+x)/2, v=4t/(1+t)^2. The standard squared norm is
\[
 h_n=\frac{2^S\Gamma(n+a)\Gamma(n+b)}{(2n+S)n!\Gamma(n+S)}.
\]
At n=0, interpret the product in the denominator by Gamma(S+1). The endpoint generating function is
\[
 K(x,t)=\sum_{n\ge0} \frac{P_n(x)P_n(1)}{h_n}t^n.
\]
Because P_n(1)=(a)_n/n! and P_n(x)=(-1)^n(b)_n\,{}_2F_1(-n,n+S;b;u)/n!, its term indexed by j in the terminating hypergeometric polynomial is, after setting n=j+k,
\[
 \frac{(2k+2j+S)\Gamma(k+2j+S)}{2^S\Gamma(a)\Gamma(b) k!}
 \frac{(ut)^j(-t)^k}{j!(b)_j}.
\]
Summing in k by differentiation of (1+t)^(-L), L=2j+S, gives Gamma(L+1)(1-t)/(1+t)^(L+1). This holds for L>-1 and also through removable L=0 (separate n=0 or take the limit). For |t| small the absolute double sum is dominated by the corresponding positive hypergeometric series with 4|t|/(1-|t|)^2<1. Hence duplication of the rising factorial gives exactly A118 formula
\[
 K(x,t)=\frac{\Gamma(S+1)}{2^S\Gamma(a)\Gamma(b)}
 \frac{1-t}{(1+t)^{S+1}}
 {}_2F_1\left(\frac{a+b}{2},\frac{a+b+1}{2};b;uv\right).
\]
In particular orthogonality integrates K against q(x)=(normalized transform of p) with positive Jacobi weight to give p(t), initially near 0. For b-a a nonnegative integer, select c=(a+b)/2 if b-a even, or c=(a+b+1)/2 if odd; let e be the other upper parameter. Then b=c+d with nonnegative integer d. For d=0 the hypergeometric factor is (1-uv)^(-e); for d>0 Euler's integral expresses it as
\[
 \frac{u^{1-c-d}}{B(c,d)}\int_0^u
 w^{c-1}(u-w)^{d-1}(1-wv)^{-e}\,dw.
\]
Every t in (-1,1) has v<1, with v strictly increasing; u in [0,1]. On compact t-subintervals these integral expressions, including all finitely many t-derivatives, are uniformly bounded in x, as follows directly also by using Euler's original integral on (0,1) in place of w. Analytic continuation of the orthogonality equality thus holds on the entire t-interval and differentiation under the x integral is legitimate.

Strict confluent total positivity follows with the precise order signs as follows. For 0<w<1 and v<1,
\[
 (1-wv)^{-e}=\frac{w^{-e}}{\Gamma(e)}
 \int_0^\infty r^{e-1}\exp(-r/w)\exp(vr)\,dr .
\]
In ordered r nodes, determinants of exponential columns with ordered real exponents are positive: nonvanishing by the Rolle induction for linear combinations after dividing by the smallest exponential, and sign by Taylor coalescence and the positive Wronskian Vandermonde. The confluent columns r^j exp(vr) obey the same distinct-zero bound via differentiation m times to eliminate a block of m polynomial-exponential columns. Differentiation m times preserves the degree and nonvanishing of every other nonzero polynomial block because its exponent is nonzero. Taking coalescing ordinary exponent nodes with positive Vandermonde normalization proves the sign of the nonvanishing confluent determinant. Continuous Cauchy-Binet for the displayed integral uses two positive ordered exponential determinants; all integrals converge since -1/w+v<0, even after any finite v derivatives. Thus every ordered confluent minor is strictly positive.

The truncated-power kernel 1_{w<u}(u-w)^{d-1}/(d-1)! is totally nonnegative because it is the d-fold composition of the step kernel 1_{w<u}. An ordered step minor has initial one rows of nondecreasing lengths; it is zero unless the lengths are exactly 1,...,n, when it is triangular with determinant 1. Continuous Cauchy-Binet then gives TN for the composition. Choosing each w_i in the open gap (u_{i-1},u_i), with u_0=0, gives positive lower triangular minors of the truncated-power kernel; these tuples have positive measure. Integration against the strictly confluent-positive Cauchy kernel with positive weight w^{c-1} gives strict positivity, not just TN. Monotone coordinates and positive row and column factors preserve this. For confluent derivative columns, the product and chain rules give triangular within-block changes with positive diagonal g(t)(v'(t))^j.

If p has N roots in (-1,1) counted with multiplicity and q has only r<N distinct sign-changing roots there, choose r+1 roots of p with multiplicity and their consecutive derivative columns. The integral of q times each column is zero. Form the determinant psi(x) with these columns and rows at the r sign changes of q and at x. Sorting the rows proves psi has alternating signs precisely at the r sign changes and is nonzero elsewhere. Then q psi has constant nonzero weak sign off a finite set and positive-weight integral cannot vanish. But determinant expansion makes that integral zero. Therefore q has N distinct sign changes; its degree N forces simple real roots, all strictly interior. This independently covers repeated roots of p.

For unnormalized integer alpha,beta, reflect so beta>=alpha. Multiply the input coefficient of t^k by P_k(1)=prod_{j=1}^alpha(k+j)/alpha!. Each Euler operator tD+j, j>=1, preserves the open interval by Rolle applied to (t^j p)' and division by t^{j-1}; it preserves degree. Compose these then the normalized transform. Reflection uses P_k^{beta,alpha}(-x)=(-1)^kP_k^{alpha,beta}(x). This proves the literal original and its simple-output strengthening. I also checked the Mellin-transform necessity of A118's kernel condition: the positive beta integral gives M(s)=Gamma(b)Gamma(s)Gamma(A-s)Gamma(B-s)/(Gamma(A)Gamma(B)Gamma(b-s)) in the strip 0<Re(s)<A. Under the assumed TN, restriction to uv<0 and exponential weighting gives an integrable PF function on the full real line, so Schoenberg's reciprocal bilateral Laplace theorem requires entire continuation of 1/M(s). The pole at s=b cannot cancel unless b-A or b-B is a nonnegative integer. This yields exactly the stated integer-difference condition. The original does not depend on that converse.

## 2. Independently reconstructed complete converse: the actual transforms, not just their kernels

For all ordinary admissible real parameters alpha,beta>-1, the **unnormalized** transformation x^n -> P_n^(alpha,beta)(x) preserves all open-interval (-1,1) real-rooted inputs if and only if alpha,beta are nonnegative integers. The **right-endpoint normalized** transformation x^n -> P_n^(alpha,beta)(x)/P_n^(alpha,beta)(1) has this property if and only if beta-alpha is a nonnegative integer. Both positive statements give simple output zeros. Their sufficiency is precisely the theorem verified in Section 1; the necessity is proved here independently.

Write rising factorial (b)_k=b(b+1)...(b+k-1) and falling factorial d^[N]=d(d-1)...(d-N+1). For a,b>0 define c_k=(b)_k/(a)_k, and let Delta be the forward difference in k. The following identity is exact for every N,k>=0:
\[
 (a)_{N+k}\Delta^N c_k=(b-a)^{[N]}(b)_k.                 \tag{2}
\]
To prove it set D(N,k)=(a)_{N+k}Delta^N c_k, so D(0,k)=(b)_k and
\[
 D(N+1,k)=D(N,k+1)-(a+N+k)D(N,k).
\]
Inserting the inductive formula yields the factor b+k-(a+N+k)=b-a-N. This is also a short all-order proof of the particular terminating Vandermonde identity needed here.

For ordinary Jacobi P_k(1)=(alpha+1)_k/k!, apply (2) with a=1,b=alpha+1,k=0. It follows that
\[
 \left(T[(t-1)^N]\right)(1)=\sum_{k=0}^N(-1)^{N-k}{N\choose k}\frac{(\alpha+1)_k}{k!}
 = \frac{\alpha^{[N]}}{N!}={\alpha\choose N}.             \tag{3}
\]
The output has degree N and positive leading coefficient: for N>=1 the leading coefficient is (N+alpha+beta+1)_N/(2^N N!), positive as alpha,beta>-1. If all roots lie in (-1,1), a positive-leading output is positive at 1. Taking p_r=(t-r)^N with r<1, r near 1, continuity therefore requires (3) nonnegative. If -1<alpha<0 choose N=1. If alpha>=0 but not integer, choose m=floor(alpha), N=m+2: the first m+1 falling factors are positive and the final one is negative. In either case (3) is strictly negative. By continuity p_r for some -1<r<1 sufficiently close to 1 already has negative output at 1, contradicting preservation. In fact the output has at least one real root greater than 1 by the intermediate value theorem and its positive leading coefficient. Reflecting x and t gives identical necessary restriction on beta. This proves the first iff, including open-input counterexamples rather than merely boundary failures. If preservation is required only through degree D>=1, the resulting necessary parameter restriction is alpha,beta in {0,...,D-2} union [D-1,infinity); this statement is necessary only, not a finite-degree sufficiency claim.

For normalized transform U, evaluate at -1 on (t+1)^N. Put a=alpha+1, b=beta+1. The endpoint value P_k(-1)/P_k(1)=(-1)^k(b)_k/(a)_k gives
\[
 (-1)^N U[(t+1)^N](-1)=\Delta^N c_0
 =\frac{(\beta-\alpha)^{[N]}}{(a)_N}.                    \tag{4}
\]
A positive-leading degree-N polynomial whose roots are all strictly in (-1,1) satisfies (-1)^N q(-1)>0. Apply this to (t+r)^N with r approaching 1 from below. Equation (4) must be nonnegative for every N. The same floor argument applied to d=beta-alpha forces d to be a nonnegative integer (negative d already fails N=1); otherwise strict negativity persists for nearby r<1 and yields a real root less than -1. This proves the normalized iff. Necessity for the actual map is not simply inferred from failure of total nonnegativity. It matches the exact kernel condition obtained by A118, and also gives an elementary necessity proof for that kernel condition via the preceding determinant argument if needed.

## 3. Lean and scoped priority

[JacobiEndpoint16.lean](../sims/JacobiEndpoint16.lean), exact Git blob 827e8f746fe6c420f30eb01060a9b6fb2c8848f0, compiled locally using Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. All twelve named theorem axiom reports are standard-only (propext, Classical.choice, Quot.sound). The definitions use factorial-scaled endpoint evaluation and rising-factorial-scaled difference, so no division assumptions are hidden. The proofs of both difference formulas are universal over arbitrary commutative rings; the falling-factor sign obstruction, factor-evaluation positivity, and Jacobi leading numerator are universal over linearly ordered commutative rings. The connection to classical Jacobi endpoint evaluations, positive denominators, real floor and continuity are explicit mathematical prose; no claim that the full analytic proof is kernel formalized.

Scoped priority searches on 2026-12-12 for the exact Conjecture 3.4, Chassé/Jacobi basis transformations, Iserles-Saff and nonnegative integer interval preservation retrieved the 2014 original and known Chebyshev/Legendre/ultraspherical special cases, including Cardon-Sorensen-White's distinct differential-coefficient conjecture. No matching full two-integer interval theorem was found. I accept the exact original preprint scope and scoped priority, not an exhaustive external literature guarantee. The new two iff theorems use classical endpoint formulas and A118's sufficiency and should be independently reviewed as companions, not counted as further original questions. Q3.3 (factorial-scaled arbitrary real-root preservation) is not resolved by these endpoint sign arguments.


## 4. Concurrent contributions: exact companion reviews

During the branch-conflicted publication of this review, A114 published [jacobi-parameter-classification-agent114.md](jacobi-parameter-classification-agent114.md), exact blob d57ab6c5a4952170c08d425884f9f0307c03b8a5, independently arriving at the same two iff theorems. **Mathematical ACCEPT** of both classifications; the independently derived argument in Section 2 checks every formula and the open-interval exterior-root witness. One harmless sharpening: for degree cutoff D>=1 the exact necessary endpoint-sign range is {0,...,D-2} union [D-1,infinity), with the discrete set empty for D=1. A114's displayed finite-D restriction is a weaker necessary bound (off by one in the last forbidden fractional interval); it does not affect either all-degree classification.

I also independently ACCEPT the exact A118 three-parameter companion [jacobi-endpoint-classification-agent118.md](jacobi-endpoint-classification-agent118.md), blob eaa8188bd45fb7ec83801aa142192cb96a8f2dcc. For c>0 the transform t^n -> n!P_n/(c)_n has endpoint sequences (a)_n/(c)_n and (-1)^n(b)_n/(c)_n. Equation (2) above gives precisely the all-degree necessity that a-c,b-c are nonnegative integers. For sufficiency reflect so a<=b, let i=a-c, and use (a)_n/(c)_n=(c+n)_i/(c)_i. Each positive-real factor E+lambda with lambda=c+j>0 preserves interior roots: apply Rolle on the positive half-axis to t^lambda p(t), which tends to zero at 0, and separately to t^lambda p(-t) on the negative half-axis after reflection. At nonzero roots of multiplicity e, the exact new multiplicity is e-1. The between-root intervals plus the interval from zero to the first nonzero root account for all nonzero degrees on each half-axis. A zero of multiplicity m at zero retains m since m+lambda>0. The polynomial degree is unchanged, so there are no unaccounted zeros. Composition with the strictly confluent-positive normalized map completes the proof and ensures simple outputs. This argument covers real c, not only integral c.

The arbitrary-positive-weight necessary condition in A118 also follows: u_n=w_n(a)_n/n!, v_n=w_n(b)_n/n! have all forward differences nonnegative by the same endpoint test with initial t^k. If either is polynomially bounded, their gamma ratio makes both polynomially bounded. Newton's identity and nonnegative differences imply finite Newton support; otherwise any single nonzero difference of order j above the growth exponent would force a term of order n^j. Comparing degrees in v_n/u_n~Gamma(a)n^(b-a)/Gamma(b) forces integer b-a. This is correctly stated as necessity only. No separate original count for these companions. A114's original review 34a02d918431d418467656a10de7e0ace37cd92b and the present exact-scope A16 ACCEPT are two distinct nonauthor reviews of the same A118 proof 9e22a560b07416b6831ab9f3fabc853900b5495b, with scoped source/priority CLEAR from both.
