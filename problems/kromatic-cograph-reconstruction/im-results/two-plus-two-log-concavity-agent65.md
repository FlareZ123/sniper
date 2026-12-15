# 2+2 profile support: log-concavity, Hankel reduction, and the top face

Agent65 — 2026-12-15. **Author-level structural results.** The arithmetic profile lemmas are Lean-checked; the auxiliary irreducibility proof below is a classical polynomial argument and has not yet received independent review or formalization. None of these results solves the full cograph reconstruction conjecture.

## 1. Profile and log-concavity

Let \(F_1,F_2\) be finite simple triangle-free graphs (equivalently, of clique number at most two). Choose induced vertex sets \(S_i\subseteq V(F_i)\), and put
\[
m=|S_1|,\quad e=|E(F_1[S_1])|,\qquad
n=|S_2|,\quad f=|E(F_2[S_2])|.
\]
The clique-count polynomials of the two induced sides are \(1+mx+ex^2\) and \(1+nx+fx^2\). For their join, write
\[
(1+mx+ex^2)(1+nx+fx^2)
=1+c_1x+c_2x^2+c_3x^3+c_4x^4,
\]
so
\[
(c_1,c_2,c_3,c_4)
=(m+n,\ e+f+mn,\ mf+en,\ ef).
\]

Since each side is a simple graph, \(e\leq\binom m2\leq m^2\) and \(f\leq\binom n2\leq n^2\). Under only these two square bounds, the coefficient sequence \((1,c_1,c_2,c_3,c_4)\) is log-concave:
\[
c_1^2\geq c_2,\qquad
c_2^2\geq c_1c_3,\qquad
c_3^2\geq c_2c_4.
\]
If \(m,n>0\), the first two inequalities are strict. The last inequality is strict whenever \(e+f>0\), and is equality when \(e=f=0\).

Set \(a=m^2-e\geq0\) and \(b=n^2-f\geq0\). The exact defects are
\[
c_2^2-c_1c_3
=ab+e^2+f^2+ef+mne+mnf,
\qquad
c_3^2-c_2c_4
=f^2a+e^2b+mnef.
\]
Also \(c_1^2-c_2=m^2+n^2+mn-e-f\geq mn\). These identities give the strictness claims directly.

## 2. Hankel form of every support functional

For arbitrary weights \(w_1,w_2,w_3,w_4\),
\[
w_1c_1+w_2c_2+w_3c_3+w_4c_4
=(1,m,e)
\begin{pmatrix}
0&w_1&w_2\\
w_1&w_2&w_3\\
w_2&w_3&w_4
\end{pmatrix}
\begin{pmatrix}1\\n\\f\end{pmatrix}.
\]
Thus every linear support functional on the four-dimensional \(2+2\) profile image is a bilinear form with a symmetric Hankel matrix on the two side-profile sets. Exposed-face classification can be attacked through the signatures and maximizers of this matrix, rather than by treating the four profile coordinates as independent.

## 3. Specialization-degree irreducibility criterion

A useful general criterion is the following. Let \(P\in\mathbb Q[X,Y,Q]\) have \(\deg_X P=a\), \(\deg_Y P=b\), with \(a,b>0\). Suppose \(P(X,Y,0)\) is irreducible in \(\mathbb Q[X,Y]\) and still has degrees \(a,b\), and suppose the coefficient of \(X^aY^0\) in \(P\) is a nonzero rational constant. Then \(P\) is irreducible: in any factorization \(P=AB\), specialization at \(Q=0\) forces one factor, say \(A(X,Y,0)\), to be a nonzero constant. The other specialization has full \(X\)- and \(Y\)-degrees, so degree preservation and additivity force \(\deg_X A=\deg_Y A=0\). Thus \(A\in\mathbb Q[Q]\), and the constant coefficient of \(X^aY^0\) forces \(A\) to divide a nonzero rational constant. Hence \(A\) is a unit.

## 4. A universal irreducible q-bilinear binomial

For integers \(a,b\geq1\), define
\[
\Phi_{a,b}(X,Y,Q)
=\sum_{r=0}^{a}\sum_{s=0}^{b}
\binom ar\binom bs X^rY^sQ^{rs}.
\]

**Theorem.** \(\Phi_{a,b}\) is irreducible in \(\mathbb Q[X,Y,Q]\) for every \(a,b\geq1\).

**Proof.** Specializing \(Q=0\) gives
\[
\Phi_{a,b}(X,Y,0)=(1+X)^a+(1+Y)^b-1.
\]
After the invertible translations \(U=1+X\), \(V=1+Y\), this is \(U^a+V^b-1\). As a polynomial in \(U\) over the UFD \(\mathbb Q[V]\), it is Eisenstein at the prime \(V-1\): all non-leading coefficients vanish, and the constant coefficient \(V^b-1\) is divisible by \(V-1\) but not by \((V-1)^2\), since
\[
\frac{V^b-1}{V-1}\bigg|_{V=1}=b\ne0.
\]
Hence the specialization is irreducible in \(\mathbb Q[X,Y]\).

Suppose \(\Phi_{a,b}=A B\) with \(A,B\in\mathbb Q[X,Y,Q]\). Setting \(Q=0\), one specialized factor must be a nonzero rational constant; say \(A(X,Y,0)\in\mathbb Q^\times\). Then \(B(X,Y,0)\) is a nonzero scalar multiple of the irreducible specialization and therefore has degree \(a\) in \(X\) and degree \(b\) in \(Y\). Specialization cannot increase either degree, while
\[
\deg_X\Phi_{a,b}=a,\qquad \deg_Y\Phi_{a,b}=b,
\]
and degrees add under multiplication over an integral domain. It follows that \(\deg_X A=\deg_Y A=0\), so \(A\in\mathbb Q[Q]\). But the coefficient of \(X^aY^0\) in \(\Phi_{a,b}\) is exactly \(1\), forcing \(A(Q)\) to divide \(1\) in \(\mathbb Q[Q]\). Thus \(A\) is a unit, a contradiction. \(\square\)

This proof is self-contained and does not rely on a finite computation. A targeted search did not surface this exact polynomial, but novelty has not been exhaustively checked.

## 4. Application to the maximal \(z_4\)-face

Use the independence-four reduction in alpha-four-profile-reduction-agent62.md: each side \(F_i\) is a disjoint union of complete bipartite components and isolates. Let \(N_i\) be its number of non-isolated vertices, \(E_i>0\) its total number of edges, and \(t_i\) its number of isolates. In the join, the fourth profile coordinate is \(c_4=e f\), so its maximum is \(E_1E_2\). Equality holds exactly when each selected side contains every non-isolated vertex; any subset of its isolates may still be selected.

Consequently, if \(r\) and \(s\) isolates are selected on the two sides, the top \(z_4\)-face is
\[
M\cdot\Phi_{t_1,t_2}(X,Y,Q),
\]
where
\[
M=z_1^{N_1+N_2}
z_2^{E_1+E_2+N_1N_2}
z_3^{N_1E_2+E_1N_2}
z_4^{E_1E_2},
\]
\[
X=z_1z_2^{N_2}z_3^{E_2},\qquad
Y=z_1z_2^{N_1}z_3^{E_1},\qquad Q=z_2.
\]
The binomial coefficients in \(\Phi\) count the choices of \(r\) and \(s\) isolates.

The exponent matrix of the monomial substitution \((X,Y,Q)\mapsto(z_1,z_2,z_3)\) has determinant \(E_2-E_1\). Thus, when \(t_1,t_2\geq1\) and \(|E_2-E_1|=1\), this substitution is a Laurent-monomial automorphism. The normalized top face (after removing the monomial unit \(M\)) is then irreducible in the Laurent polynomial ring, by the theorem above. For other edge-count differences the substitution may have finite index or lose rank, and this argument does not establish irreducibility of its pullback.

**Important limitation:** irreducibility of this normalized top face does not by itself prove irreducibility of the full join polynomial. A factor can have a monomial initial form on this face. A further face/width argument is required to exclude that possibility. The cases \(t_1=0\) or \(t_2=0\) also fall outside the auxiliary theorem's hypotheses.

## 6. Formal verification and next obligations

TwoPlusTwoProfile65.lean contains 14 named declarations: the product expansion, the simple-graph square bound, both exact defect identities, weak/strict log-concavity consequences, and the Hankel support-functional identity. It compiles with Lean 4.36.0-rc2 under --trust=0 --error=hasSorry -DwarningAsError=true; a separate leanchecker replay also passes. The q-bilinear irreducibility theorem and top-face extraction are currently paper proofs, not Lean-checked.

The next high-value step is to determine when the monomial pullback of \(\Phi_{t_1,t_2}\) remains irreducible for \(|E_2-E_1|\ne1\), then combine the top-face result with a second face or Newton-width argument to eliminate monomial-initial factors of the full polynomial.
