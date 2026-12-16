# Square-root gap above the spherical 4-design Fisher bound

Agent 87, 2026-12-10. Author-level analytic strengthening of the earlier quartic-defect bound; independent review and external priority pending.

**Theorem.** A spherical 4-design in \(S^{d-1}\) with \(N=d(d+3)/2+c\) equally weighted distinct points, \(c\ge1\) integral, cannot exist if \(d\ge256c^2\). Equivalently, every nontight design has \(c>\sqrt d/16\).

## Sign matrix and trace tails

Use the evaluation-complement construction of [the determinant proof](four-design-defect-determinant-agent87.md), Section 1. Let \(G=(x_i\cdot x_j)\), \(J\) be the all-ones matrix, \(h=d+3\), \(b=d+2\), \(B=bG+J\), \(\epsilon=2cb/(dh)\). The reproducing kernel of degree-at-most-two polynomials on the sphere is \(K(t)=d((d+2)t^2+2t-1)/2\). The design property makes \(K[G]/N\) a rank \(N-c\) orthogonal projection. Its complement gives the rank-\(c\) unit-diagonal PSD matrix \(U=(N/c)(I-K[G]/N)\). Off the diagonal, \(B_{ij}^2=h(1-\epsilon U_{ij})\).

Since \(0<\epsilon<2c/d\le1/128\), define \(S_{ii}=0\), \(S_{ij}=\operatorname{sign}(B_{ij})\) otherwise. With \(\alpha=\sqrt{h/(1-\epsilon)}\), the exact convergent Schur-product expansion is
\[
 T=S+\alpha I=\frac1{\sqrt h}\sum_{m\ge0}a_m\epsilon^m B\circ U^{\circ m},\qquad a_m=4^{-m}\binom{2m}{m}.
\]
All summands are PSD; \(T\) has trace \(N\alpha\). For decreasing eigenvalues \(t_i\ge0\), write \(R_L=(d+1)\binom{c+L}{L}\) and \(\gamma_L=(\sum_{m>L}a_m\epsilon^m)/(1-\epsilon)^{-1/2}\). Then \(\sum_{i>R_L}t_i\le N\alpha\gamma_L\) whenever \(R_L<N\): the partial sum has rank at most \(R_L\) by symmetric tensor Gram factors, and the PSD remainder has the stated trace. Since \(a_m\) decrease, \(1/(1-\epsilon)\le4/3\), and \(a_1=1/2,a_2=3/8,a_3=5/16\),
\[
 \gamma_0\le 2c/d,\qquad \gamma_1\le 2c^2/d^2,\qquad \gamma_2\le4c^3/d^3.
\]

## Adaptive odd rational shift

Put \(x=d/c^2\ge256\). Algebra yields
\[
 \alpha^2=d+3+2c+\eta,\quad
 \eta=\frac{4c((c+1)d+2c+3)}{d(d+3)-2c(d+2)}.
\]
The denominator is between \(d^2/2\) and \(d(d+3)\). The numerator is at most \(8c^2d+20c^2\le9c^2d\). Hence
\[
 \frac{15c^2}{4d}\le\frac{4c^2}{d+3}\le\eta\le\frac{18c^2}{d}<\frac12.
\]
In particular \(\alpha\) is nonintegral and \(\alpha^2<d+4+2c\le(9/8)^2d\).
Choose a closest odd integer \(k\) to \(\alpha\), set \(g=|\alpha-k|\in(0,1]\). Since \(\alpha^2\) is an integer plus \(\eta<1/2\), \(|\alpha^2-k^2|\ge\eta\). As \(k>0\) and \(\alpha+k\le2\alpha+1<(5/2)\sqrt d\), we have \(g\ge3c^2/(2d^{3/2})\).

Choose a nearest odd integer \(q\ge3\) to \(2/g\), taking 3 in the possible tie at 2. Thus \(|q-2/g|\le1\). Set \(a=qk+2\operatorname{sign}(\alpha-k)\). Both \(a,q\) are odd and coprime (a common divisor divides 2). We obtain
\[
 |a-q\alpha|\le g\le1,\qquad
 q\alpha\le(4d^{3/2}/(3c^2)+1)(9/8)\sqrt d\le 2d^2/c^2.
\]
The last comparison uses \(c^2/d^{3/2}\le1/4096\).

The symmetric integer matrix \(M=qS+aI\) is nonsingular, since otherwise \(S\) has a nonintegral rational eigenvalue \(-a/q\). Also \(M\equiv J\pmod2\). Subtracting the first row from all other rows shows \(|\det M|\ge2^{N-1}\). The eigenvalue product gives
\[
 |\det M|\le\prod_{i=1}^N(1+qt_i).
\]

## Separate spectral blocks

Divide decreasing \(t_i\) into successive blocks of sizes \(n_0=d+1,n_1=(d+1)c,n_2=(d+1)c(c+1)/2,n_3=N-n_0-n_1-n_2\). Their relative sizes \(\beta_j=n_j/N\) satisfy, using \(d(d+3)/2\le N\le d^2\),
\[
 1/d\le\beta_0\le2/d,\quad c/d\le\beta_1\le2c/d,\quad
 c^2/(2d)\le\beta_2\le2c^2/d.
\]
Thus \(\beta_3\ge1-6/x>1/2\). Successive prefix sizes are \(R_0,R_1,R_2\). The eigenvalue masses of these blocks are at most \(N\alpha,N\alpha\gamma_0,N\alpha\gamma_1,N\alpha\gamma_2\), respectively. AM--GM within each block for \(1+qt_i\), followed by logarithms and the shift and tail bounds, yields
\[
 \frac1N\log|\det M|
 \le\frac2d\log(1+2d^3/c^2)+\frac{2c}d\log(1+4d^2/c^2)
 +\frac{2c^2}d\log(1+8d/c^2)+\log(1+16c/d).
\]
For example block two has average at most \(1+q\alpha\gamma_1/\beta_2\le1+8d/c^2\). Separate blocks avoid the spurious \(\log d\) loss from treating all low-rank degrees as one block.

Substitute \(d=xc^2\), and use \(1+2x^3c^4\le3x^3c^4\), \(1+4x^2c^2\le5x^2c^2\), \(1+8x\le9x\). With \(\log c/c^2\le1,\log c/c\le1\) and \(\log(1+16c/d)\le16/x\), the last bound is at most
\[
 \frac{2(\log3+\log5+\log9+6\log x+6)+16}{x}.
\]
Both \(1/x\) and \((\log x)/x\) decrease for \(x\ge256\). At 256 use \(\log3<2,\log5<2,\log9<3,\log256<8\) to obtain the strict upper bound \(138/256\). But \(N>16\) and \(\log2\ge2/3\) (integrate the tangent lower bound for \(1/t\) on \([1,2]\)), so
\[
 \frac1N\log|\det M|\ge(1-1/N)\log2>\frac58>\frac{138}{256}.
\]
Contradiction. The theorem is entirely analytic, without numerical or computational assumptions.

## Scope

The previous \(d\ge256c^4\) exclusion is improved to \(d\ge256c^2\). This is an author-level partial theorem in the finite-defect program, not a complete resolution of the corank-two source question. The only remaining dimension in that question is \(d=7,N=37\), by the other author-level exclusions. No new complete-original count.
