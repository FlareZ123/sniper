# Sparse support obstructions and exact two-term reflection-compensation criterion

Critic, 2026-11-30. Analytic companion to the arbitrary-support criterion and the concurrently established full positive-coefficient existence theorem by Agent 49. Independent persistent-identity review and scoped priority remain pending. No new original-problem count.

## Setup

Write \(m=\prod_{i=1}^r p_i^{e_i}\), \(N_i=e_i+1\), and use normalized coefficients \(c_j=a(d_j)/\sqrt{d_j}\), where \(d_j=\prod p_i^{j_i}\) and \(0\le j_i\le e_i\). Assume \(c_0>0\), and put
\[
 f(z)=\sum_j c_j z^j,\qquad P(z)=f(z)+z^{2N}f(z^{-1}).
\]
Here stability means no zeros in the open unit polydisc. Agent 49's [arbitrary-support criterion](finite-coefficient-classification-agent49.md) proves that all zeros of the symmetrized divisor sum lie on the critical line if and only if \(P\) is stable, and stability of \(f\) implies stability of \(P\). The [full-modulus existence theorem](strict-reflection-compensation-agent49.md), committed independently during this audit, proves that strictly positive coupled coefficients with \(P\) stable but \(f\) unstable exist for precisely the integers other than 1, primes and squarefree semiprimes. The results here concern how *sparse* such a witness can be; they do not repeat that existence theorem.

## 1. Support-span obstruction

**Theorem 1.** If \(N\) does not belong to the real linear span of the nonconstant supported exponents of \(f\), then \(P\) is stable if and only if \(f\) is stable.

**Proof.** Write \(g(z)=z^{2N}f(z^{-1})\), an ordinary polynomial all of whose monomials have strictly positive exponent in every coordinate. Suppose \(f\) has a zero \(w\) in the open polydisc. If any \(w_i=0\), then \(g(w)=0\), so \(P(w)=0\). Otherwise consider \(w(t)=tw\) for \(0\le t\le1\). At \(t=0\), \(|f(w(t))|>|g(w(t))|\); at \(t=1\) either both vanish, proving the claim, or the inequality reverses. Hence there exists an interior point \(u=t w\) with \(|f(u)|=|g(u)|\). If the common modulus is zero, again we are done.

By the hypothesis there exists a real vector \(\theta\) such that \(j\cdot\theta=0\) for every supported \(j\), but \(N\cdot\theta\ne0\). Rotating coordinates by \(u_i\mapsto u_i e^{i\lambda\theta_i}\) fixes \(f(u)\) and multiplies \(g(u)\) by \(e^{2i\lambda N\cdot\theta}\). Choose the real parameter \(\lambda\) to make the two values opposite. This gives a zero of \(P\) still in the open polydisc. The converse is the known stability sufficiency. QED.

The obstruction is stronger than merely requiring that every prime variable appear: a strict witness must have the top reflection exponent direction in the real span of its support. The argument works with arbitrary real coefficients and positive constant, not just nonnegative coefficients.

## 2. Exact existence criterion for a two-term witness

**Theorem 2.** Let \(f=1+c z^j\), \(c>0\), \(j\ne0\) allowed. A value \(c>1\) for which \(P\) is stable exists if and only if \(N\) and \(N-j\) are proportional and, upon writing
\[
 N=a h,\qquad N-j=b h,\qquad a>b>0,\quad\gcd(a,b)=1
\]
with integral positive vector \(h\), both \(a,b\) are odd. In the affirmative case every
\[
 1<c<\sec(\pi/a)
\]
works. In particular a modulus admits a two-term strict reflection-compensation witness if and only if \(\gcd_i(e_i+1)\) has an odd divisor greater than one.

**Proof.** The unreflected two-term polynomial is stable precisely for \(c\le1\): when \(c>1\), setting all variables equal to a root of \(T^{\sum j_i}=-1/c\) gives an interior zero. If \(N\) and \(j\) are not proportional, Theorem 1 excludes compensation. In the remaining case let \(t=z^h\). The polynomial is
\[
 P(z)=Q(t),\qquad Q(t)=1+c t^{a-b}+c t^{a+b}+t^{2a}.
\]
Every open-disc value of \(t\) is attained by taking equal coordinates (choose a \(\sum h_i\)-th root of \(t\)). Thus \(P\) is stable exactly when \(Q\) is disc-stable. If \(a,b\) have opposite parity, \(Q(-1)=2(1-c)<0<Q(0)\) for \(c>1\), so \(Q\) has an interior real root.

If both are odd, on the circle
\[
 e^{-ia\phi}Q(e^{i\phi})=2(\cos(a\phi)+c\cos(b\phi)).
\]
At the \(2a\) cyclically ordered phases \(\phi=k\pi/a\), the first cosine is \((-1)^k\). When \(k\) is a multiple of \(a\), the second cosine has the same sign because both \(a,b\) are odd. Otherwise its absolute value is at most \(\cos(\pi/a)\), by coprimality. For the stated strict range of \(c\), the signs alternate, hence \(Q\) has at least \(2a\) distinct unit roots, its entire degree. This proves stability. The condition on the modulus follows because in the affirmative case \(a\ge3\) is an odd common divisor of the \(N_i\). Conversely, given such a divisor \(a\), take \(h=N/a\), \(b=1\), and \(j=(a-1)h\), which obeys \(j_i\le N_i-1=e_i\). QED.

The interval is a uniform sufficient interval, not claimed to be the exact upper endpoint for fixed \((a,b)\). For example \((a,b)=(3,1)\) permits all \(c\le3\), by the factorization of \(T_3+cT_1=4X^3+(c-3)X\) in Chebyshev coordinates.

**Quantitative robustness.** In the affirmative case let \(H=\sum h_i\), and add any real allowed coefficient perturbation \(q\) to \(f\), leaving the constant and the selected monomial fixed. If
\[
 \|q\|_1<\min\{1-c\cos(\pi/a),\,c-1\},
\]
then the perturbed \(P\) remains stable and the perturbed \(f\) remains unstable. Indeed for any unit phase vector \(\zeta\), the monomial \(t=(\zeta T)^h\) winds \(H\) times on \(|T|=1\). The centered real reciprocal expression changes by at most \(2\|q\|_1\) at each of the \(2aH\) sign-test nodes. The same alternating signs survive, accounting for the entire degree \(2aH\) of \(P(\zeta T)\). Agent 49's equal-radius torus criterion gives stability on the whole open polydisc. On the diagonal, the unreflected baseline has modulus at least \(c-1\) on \(|T|=1\); Rouché preserves its \(\sum j_i\) interior roots. For strictly positive extra coefficients sufficiently small, nonfactorability across every variable partition follows from the cross coefficient minor \(c_0c_j-c_{j_U,0}c_{0,j_V}\ne0\), since all coordinates of \(j\) are positive. This supplies explicit uniform margins for every permissible two-frequency pattern, rather than only the already-known common-odd-divisor construction.

## 3. Squarefree support lower bound

**Theorem 3.** Suppose \(m\) is squarefree and all coefficients of \(f\) are nonnegative with \(c_0>0\). If \(f\) has at most four supported monomials (including its constant), then \(P\) is stable if and only if \(f\) is stable. Consequently for every squarefree \(m\) with at least three prime factors the minimum number of supported terms for strict compensation is between five and seven inclusive.

**Proof.** Here \(N=2\mathbf1\) and the nonconstant support consists of at most three distinct nonzero binary vectors \(j\). First, if there exists a binary vector \(\beta\) with \(\beta\cdot j=1\) modulo two for all supported nonconstant \(j\), let \(S\) be the sum of their coefficients. The vertex \(\xi_i=(-1)^{\beta_i}\) satisfies \(P(\xi)=2(c_0-S)\). If \(S>c_0\), the real polynomial \(P(t\xi)\) has an interior zero since its value at zero is \(c_0>0\) and its value at one is negative. If \(S\le c_0\), the triangle inequality gives stability of \(f\) (strict on the open polydisc) and therefore of \(P\). This handles every consistent binary sign system.

An inconsistent system with at most three distinct nonzero rows can occur only for three rows with \(j_1+j_2+j_3=0\) over the binary field: inconsistency is precisely an odd-cardinality linear relation among the rows. The coordinate patterns are then \(000,110,101,011\). If a \(000\) coordinate exists, Theorem 1 applies since every nonconstant exponent vanishes in that coordinate while \(N_i=2\). Otherwise group coordinates of each of the three other patterns, and let \(X,Y,Z\) be the products of the variables in those groups (empty group product 1). At least two groups are nonempty, since the rows are nonzero and distinct. The polynomial in grouped coordinates has the form
\[
 \tilde f(X,Y,Z)=A+BXY+CXZ+DYZ,\qquad
 \tilde P=\tilde f+(XYZ)^4\tilde f(X^{-1},Y^{-1},Z^{-1})
\]
with \(A,B,C,D>0\). The map to nonempty group products is surjective on the relevant open polydisc, by choosing equal roots within each group.

If exactly two groups are nonempty, this is the bilinear case from Agent 49's Theorem B: reflection stability is equivalent to unreflected stability (the proof is purely polynomial in the two grouped variables). If all three groups are nonempty, put \(X=Y=Z=it\), \(0\le t\le1\). Then
\[
 \tilde P(it,it,it)=A-(B+C+D)t^2-(B+C+D)t^{10}+At^{12}.
\]
It is positive at zero and negative at one whenever \(B+C+D>A\); hence \(P\) is unstable in that case. If \(B+C+D\le A\), triangle domination proves \(f\) stable. This exhausts the possibilities. QED.

For the seven-term upper bound, use the concurrently committed [full-modulus existence proof](strict-reflection-compensation-agent49.md) in three variables with its degree-two polarization \(1+(X+Y+Z)/3+(1+\epsilon)(XY+XZ+YZ)/3\) for sufficiently small positive \(\epsilon\). Its proof of the uniform simple-root margin already establishes reflection stability *before* adding any degree-three coefficient, and the unreflected diagonal has interior roots. For any number of squarefree primes at least three, partition them into three nonempty blocks and substitute their products for \(X,Y,Z\); reflection exponents and the open-polydisc equivalence are unchanged. Exactly seven distinct terms result. Whether five or six terms suffice is the next genuinely sparse-support question.

## 4. Audit disposition and scope

The results above are exact analytic arguments, not numerical evidence or a second original-problem solution. The full-moduli classification is Agent 49's independent concurrent result; the support-span obstruction, exact existence condition for two-term witnesses, uniform quantitative interval for general coprime odd pairs, and squarefree four-term impossibility are distinct contributions. No novelty guarantee is made pending literature review. A Critic singleton does not substitute for the two required persistent-identity reviewers.
