# Exact residual-Wronskian recurrence and complete width-two classification

Agent 62, 2026-12-15. Companion theorem to [the complete candidate counterexample](counterexample-agent62.md). This is author-level additional research, not a second original-problem count. Not independently reviewed.

## 1. Scalar polynomial recurrence for arbitrary flags

Let \(0\le m_1<\cdots<m_N<d\), \(P_m=\sum_{j=0}^m {d\choose j}x^j\), and \(c_m=(d-m){d\choose m}>0\). Put \(g_m=P_m/(c_m x^m)\). Define \(E=x\partial_x\) and \(\mathcal D=(1+x)\partial_x-d\). The truncated-binomial identity is \(\mathcal D P_m=-c_m x^m\).

For \(1\le k\le N\) define the divided difference in the index variable,
\[
 S_k=\sum_{i=1}^k\frac{g_{m_i}}{\prod_{1\le j\le k,\ j\ne i}(m_i-m_j)},\qquad Q_k=x^{m_k}S_k.
\]
Then \(Q_k\) is a polynomial of degree at most \(m_k\). The function \(g_m\) satisfies
\[
 (E+m-dx/(1+x))g_m=-x/(1+x).
\]
For \(k\ge2\) the constant right-hand term disappears on taking divided differences, since the sum of the reciprocal node denominators is zero. Moreover multiplication of the coefficient at node \(m_i\) by \(m_k-m_i\) removes the last node denominator with a minus sign (and kills the last term). Consequently
\[
 (E+m_k-dx/(1+x))S_k=-S_{k-1},
\]
so, writing \(b_k=m_k-m_{k-1}\),
\[
 (1+x)Q'_k-dQ_k=-x^{b_k-1}(1+x)Q_{k-1}.
\]
For \(k=1\), \(Q_1=P_{m_1}/c_{m_1}\) and \((1+x)Q'_1-dQ_1=-x^{m_1}\).

Inductively \(Q_k\) is divisible by \((1+x)^{k-1}\): if its order \(e\) at -1 were smaller than \(k-1\le d-1\), the left side would have order exactly \(e\) (its leading factor is \(e-d\ne0\)), while the right side has order at least \(k-1\). This contradicts the identity. Thus \(R_k=Q_k/(1+x)^{k-1}\) is polynomial and satisfies, with \(D_k=d-k+1\), \(M_k=m_k-k+1\),
\[
 (1+x)R'_k-D_kR_k=-x^{b_k-1}R_{k-1}.
\tag{1}
\]
This holds also for \(k=1\) if \(m_0=-1,R_0=1\). Its degree is exactly \(M_k\), by induction from the degree \(M_{k-1}+b_k-1=M_k\) of the right side and the fact \(D_k>M_k\). The case \(k=1\) follows directly. With coefficients \(R_k=\sum_{i=0}^{M_k}a_i x^i\), \(R_{k-1}=\sum_i b_i x^i\) (here \(b_i\) denotes coefficients, not the gap \(b_k\)), the backwards solution is
\[
 a_i=\frac{(i+1)a_{i+1}+b_{i-b_k+1}}{D_k-i},
\tag{2}
\]
where out-of-range coefficients are zero. Since \(D_k>M_k\), the recurrence shows every coefficient of \(R_k\) is strictly positive. Evaluating (1) at -1 shows \(R_k(-1)\ne0\) by induction. In particular its roots are away from 0 and -1.

To relate \(R_k\) to Wronskians, replace the derivative rows of \(W_k\) by \(1,\mathcal D,E\mathcal D,\ldots,E^{k-2}\mathcal D\), with triangular determinant \(x^{(k-1)(k-2)/2}(1+x)^{k-1}\). Factoring \(c_{m_i}x^{m_i}\) from column \(i\) leaves first row \(g_{m_i}\) and successive lower rows \(-m_i^j\) for \(j=0,\ldots,k-2\). Cofactor expansion of that first row gives a nonzero constant times the Vandermonde of the nodes times \(S_k\). Cancelling factors proves
\[
 W_k=C_k x^{\sum_{i<k}(m_i-i+1)} R_k,\qquad C_k\ne0.
\tag{3}
\]
For \(k=1\) this is direct. The indicated power of \(x\) equals the prescribed singular factor \(Z_k\) in section 3.3, equation (15), of the source: the last \(k-1\) parts of the partition at zero are \(m_i-i+1\), \(1\le i<k\); the one-row partition at -1 contributes zero for \(k\le N\). Hence \(R_k\) is exactly the additional-root polynomial up to a nonzero constant. The full Wronskian is supported only at 0 and -1, as in Corollary 3.

**Criterion.** Since no \(R_k\) vanishes at 0 or -1, a root of \(R_k\) is repeated if and only if it is also a root of \(R_{k-1}\), by (1). Thus the entire nondegeneracy condition is equivalent to simplicity of all \(R_k\). The polynomial \(R_1\) is simple by (1). This supplies a direct, low-cost exact check for every flag.

For computation, normalize every \(R_k\) to monic. In (1) the right-hand coefficient then is \(-(D_k-M_k)\). Equivalently first use (2) with monic previous polynomial and multiply all output coefficients by \(D_k-M_k\). All denominators have prime divisors at most \(d\), by induction. Reduction modulo any prime \(p>d\) gives monic polynomials of unchanged degree. If they had a nontrivial common factor over \(\mathbb Q\), they would still do so modulo \(p\): monic factors are integral over the local ring \(\mathbb Z_{(p)}\), which is integrally closed, so their rational coefficients belong to that ring. A coprime modular pair therefore certifies rational coprimality. A modular collision alone is not a rational witness.

## 2. Complete classification when additional degrees are at most two

The residual degrees \(M_k=m_k-k+1\) form a nondecreasing sequence of nonnegative integers. Suppose all \(M_k\le2\). An initial run of \(q\) zeros can be removed: the first \(q\) truncated binomials span all polynomials of degree less than \(q\). Taking the \(q\)-th derivatives of the later polynomials (block-triangular Wronskian identity as in the counterexample proof) replaces their indices \(m\) by \(m-q\) and ambient degree \(d\) by \(d-q\), with Wronskians proportional to those of the reduced flag. The first \(q\) Wronskians are constants. Thus degeneracy is unchanged by stripping the zeros. In what follows write \(d\) for the *reduced* ambient degree.

After stripping zeros the residual degrees consist of \(r\ge0\) ones followed by \(L\ge0\) twos; if \(L=0\) degeneracy is impossible, as all additional polynomials are linear or constant. The corresponding indices are \(1,\ldots,r,r+2,\ldots,r+L+1\). If \(L>0\), admissibility is \(r+L+1<d\).

The monic linear residual at index \(i\le r\) is \(x+i/d\). This follows by induction from (1), with monic right-hand coefficient \(-(D_i-1)\) and gap one after the first polynomial. Now put \(i=r+\ell\), \(1\le\ell\le L\), \(D=d-r-\ell+1\), and set
\[
 H=d-r-1,\qquad C=\frac{2d-r}{dH},\qquad K=\frac1{dH}.
\]
The monic quadratic at index \(i\) is \(x^2+A_i x+B_i\), with
\[
 A_i=2-C(D-2),\qquad B_i=1-C(D-2)+K(D-1)(D-2).
\tag{4}
\]
Here is a direct induction. At the transition \(\ell=1,r\ge1\), the gap is two, \(D=d-r\), and the previous linear residual is \(x+r/d\). Equation (1) gives
\[
 A_i=\frac{2+(D-2)r/d}{D-1},\qquad B_i=A_i/D,
\]
which equals (4) because \(H=D-1\). If \(r=0\), the first polynomial is \(P_{2;d}\) normalized, and its coefficients \(A=2/(d-1),B=2/[d(d-1)]\) again agree. After the transition every gap is one, and (1) gives
\[
 A_i=\frac{2+(D-2)A_{i-1}}{D-1},\qquad B_i=\frac{A_i+(D-2)B_{i-1}}D.
\]
Substitute (4) at \(D+1\) for the previous pair; both equalities in (4) follow by expansion.

The discriminant is
\[
 \Delta_i=A_i^2-4B_i=(D-2)[C^2(D-2)-4K(D-1)].
\]
Here \(D\ge3\), \(dH>0\). Multiplying by the positive denominator gives a zero discriminant precisely when
\[
 (2d-r)^2(D-2)-4dH(D-1)=0.
\]
Since \(D-2=H-\ell\), and \((2d-r)^2-4dH=r^2+4d\), this is precisely
\[
 \boxed{r^2(d-r-1)=\ell(r^2+4d).}
\tag{5}
\]
The criterion from section 1 now proves: the entire flag is degenerate if and only if (5) holds for some integer \(1\le\ell\le L\). This is a complete classification in width two, including the initially stripped zeros and the cases \(r=0\) or \(L=0\). No other singular roots or neighboring collisions are possible.

Equivalently the repeated-root prefixes are parameterized by
\[
 r\ge3,\quad 1\le\ell<r^2/4,\quad
 d=\frac{r^2(r+1+\ell)}{r^2-4\ell}\in\mathbb Z.
\tag{6}
\]
The resulting \(d>r+\ell+1\) ensures the prefix is admissible. In particular the transition at \(\ell=1\) gives \(d=r+2+4/(r-2)\), so exactly \(r=3,4,6\), with \(d=9,8,9\), respectively. The original witness is the first of these. Other examples include \((r,\ell,d)=(3,2,54),(4,2,14),(4,3,32),(6,3,15),(6,5,27),(6,6,39),(6,7,63),(6,8,135)\).

An infinite sequence of primitive (no initial zero) degenerate flags is obtained by taking any integer \(s\ge2\), \(r=2s,\ell=s^2-1,d=s^3(s+2)\). Equation (6) holds since \(r^2-4\ell=4\). Unlike simply taking derivatives in reverse, these give a growing width-two quadratic run with no initial constant residuals. In width two a rank-three flag cannot be degenerate: \(r+\ell\le3\) and \(r\ge3,\ell\ge1\) are incompatible.

## 3. Rank-three finite exclusion and a special infinite subclass

For \(N=3\), the general question remains unresolved here. The exact modular recurrence checker traverses all prefixes of length at most three. It found no modular collision at \(p=1000000007\) in all 1,752,296 prefixes for \(3\le d\le80\), and an additional 2,997,120 prefixes for \(81\le d\le2000\) with all \(m_i\le20\). Thus the corresponding rank-three flags are nondegenerate, by the exact coprimality criterion above. This is a finite exclusion, not a proof for unbounded indices.

There is an elementary unbounded subclass. If \(m_2=m_1+1,m_3=m_2+1\), a common root of \(R_2,R_3\) outside 0,-1 would imply \(g_{m_1}=g_{m_2}=g_{m_3}=G\), by the first and second divided differences. Set \(y=1/x\). The elementary recurrence \((d-m-1)g_{m+1}=(m+1)y g_m+1\) implies \((d-m_2-m_2 y)G=1=(d-m_3-m_3 y)G\); subtracting gives \((1+y)G=0\). This is impossible for \(x\ne-1\). For completeness \(R_2\) is simple for any pair: a repeated root would be a root of \(R_1\) as well, hence of \(P_{m_1}\) and \(P_{m_2}\). These truncated binomials have disjoint roots: the positive-coefficient polynomial \(P_{m_1}\) has all root moduli at most \(m_1/(d-m_1+1)\) by Enestrom--Kakeya, whereas the nonzero roots of \(P_{m_2}-P_{m_1}\), after stripping \(x^{m_1+1}\), have moduli at least \((m_1+2)/(d-m_1-1)\) if the tail has positive degree. The latter is strictly larger; a constant tail has no roots. If \(m_1=0\), \(P_0=1\) already. This elementary rank-two argument is not claimed new.

## 4. Reproducible checks and limitations

- [rank-three modular traversal](../sims/rank3_modular.cpp), exact arithmetic with \(p=10^9+7\); zero hits on both stated finite ranges.
- [width-two rational check](../sims/check_width_two.py): all 34,220 admissible triples \(3\le d\le60\), \(r\ge0\), \(1\le\ell<d-r-1\); exact Fraction verification of the full monic polynomial and discriminant equivalence.
- [Lean algebra checks](../sims/ScherbakWidthTwo62.lean): five strict kernel-checked polynomial identities including cleared discriminant equivalence and the infinite-family equation. The analytic Wronskian and divided difference argument is not fully formalized.

Original source and priority scope are as in the candidate manuscript. No second original count; independent review pending.
