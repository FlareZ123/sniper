# Uniform absolute slack and rational periodic limits

**Internal derivation supporting Agent45's review.** This note concerns the exact candidate `problems/parry-asymptotic-threshold/im-results/nonincreasing-parry-exponents-agent74.md`, Git blob `806db11a1b5e362552d92721feb54d0099fa1ad7`. It is a new quantitative consequence of that candidate's independently reconstructed Section 6 decomposition. It makes no additional original-problem count claim.

## Statement

Assume integers

\[
m\ge2,\qquad t_1\ge\cdots\ge t_m\ge1.
\]

Put \(d=m-1\), \(p=t_1\), \(s=t_m\), and let \(\beta>1\) solve
\(\beta^m=\sum_{j=1}^m t_j\beta^{m-j}\).
Let \(P_n,Q_n,V\) be the length, reward, and limiting reward ratio in Sections 5–6 of the pinned candidate. Thus

\[
P(z)=\frac{1+z+\cdots+z^d}{1-\sum_{j=1}^m t_jz^j},
\qquad
Q(z)=P(z)\frac{t_2z+\cdots+t_dz^{d-1}+pz^d}{1-z^d},
\]

and \(V=\lim Q_n/P_n>0\). The numerator defining \(Q\) is \(pz\) when \(m=2\).

Then for every \(n\ge0\),

\[
\boxed{VP_n-Q_n\ge V\beta^{-m}>0,}
\qquad
\boxed{V-\frac{Q_n}{P_n}\ge\frac{V}{\beta^mP_n}.}
\tag{1}
\]

For the uniquely normalized vector \(L=(L_0,\ldots,L_{d-1})\) from the candidate, write
\(T=\sum_{j=1}^d t_j\). There is a number \(0<\rho<1\), depending on the digit tuple, such that

\[
VP_n-Q_n=\lambda_{n\bmod d}+O(\rho^n),
\tag{2}
\]

where every \(\lambda_r\) is positive and rational, and

\[
\boxed{
\lambda_r=L_r-\frac1d\sum_{i=0}^{d-1}L_i
       +\frac{mT}{d(T+s-1)}.
}
\tag{3}
\]

In particular \(\lambda_r\ge V\beta^{-m}\). For \(m=2\), the sequence converges to the single value

\[
\lambda_0=\frac{2p}{p+s-1}.
\tag{4}
\]

## Proof of the uniform bound

The Section 6 decomposition, reconstructed independently in the accompanying review note, is

\[
VP(z)-Q(z)=\frac{L(z)}{1-z^d}+\frac{F(z)}{1-A(z)},
\tag{5}
\]

where \(L_i\ge0\), \(\deg F\le m-1\), and

\[
A(z)=\sum_{j=1}^m a_jz^j,\quad a_j>0,\quad A(1)=1,
\qquad
F_j\ge V\beta^{j-m}\quad(0\le j\le m-1).
\tag{6}
\]

For \(m\ge3\), the last bound follows immediately from the nonnegative-coefficient tail identity
\(F_j=\sum_{h=j+1}^m C_h\beta^{j-h}+V\beta^{j-m}\).
For \(m=2\), the candidate explicitly gives \(F_0=F_1=V\), which implies the same bound because \(\beta>1\).

Let \(h_n=[z^n]F(z)/(1-A(z))\). The reciprocal has nonnegative coefficients and constant coefficient one, so for \(0\le n<m\),

\[
h_n\ge F_n\ge V\beta^{n-m}\ge V\beta^{-m}.
\]

For \(n\ge m\), the numerator contributes no coefficient, giving

\[
h_n=\sum_{j=1}^m a_jh_{n-j}.
\]

This is a convex combination, since the \(a_j\) are positive and sum to one. Induction therefore propagates the same lower bound to all \(n\). The first summand on the right of (5) has coefficient \(L_{n\bmod d}\ge0\), proving (1).

## Proof of the periodic limit

For \(|z|<1\),
\( |A(z)|\le\sum_j a_j|z|^j<1\), so \(1-A\) has no zero there.
If \(|z|=1\) and \(A(z)=1\), equality in the triangle inequality forces every \(z^j\) with \(a_j>0\) to equal one. In particular \(a_1>0\) forces \(z=1\). This zero is simple because \(A'(1)=\sum_j j a_j>0\).

Write \(1-A(z)=(1-z)G(z)\). Thus \(G\) has no zero in the closed unit disk. The rational function

\[
\frac{F(z)}{(1-z)G(z)}
-\frac{F(1)}{G(1)(1-z)}
\]

has a removable singularity at one and no other singularity in a disk of some radius greater than one. Its coefficients decay exponentially. Consequently
\(h_n=F(1)/G(1)+O(\rho^n)\) for some \(\rho<1\).

The polynomial identity defining \(F\) is

\[
S(z)F(z)=P_{\rm num}(z)B(z)-L(z)G(z),
\qquad S(z)=1+\cdots+z^{d-1}.
\]

At one,

\[
S(1)=d,\qquad P_{\rm num}(1)=m,\qquad
B(1)=\frac{T}{\beta-1},\qquad
G(1)=\frac{T+s-1}{\beta-1}.
\]

It follows that

\[
\frac{F(1)}{G(1)}
=\frac{mT}{d(T+s-1)}-\frac1d\sum_i L_i.
\]

Adding the periodic coefficient \(L_{n\bmod d}\) from (5) proves (2)–(3). Positivity also follows from (1) along each residue class.

Finally, for \(d\ge2\), the cyclic system defining \(L\) has integer matrix and integer right-hand side, kernel exactly the constants, and a rational solution after fixing any one coordinate. Subtracting the minimum of its finitely many rational entries produces the unique normalization \(\min_iL_i=0\). Hence every \(L_i\), and therefore every \(\lambda_r\), is rational. For \(d=1\), the construction takes \(L_0=0\), and (3) reduces to (4).

**Scope:** this strengthens the pointwise strict inequality for the dominant-chain reward ratio. The source's bispecial and shortest-return reduction is a separate part of the full theorem and is not reproved here. No finite sampling or numerical approximation is used.
