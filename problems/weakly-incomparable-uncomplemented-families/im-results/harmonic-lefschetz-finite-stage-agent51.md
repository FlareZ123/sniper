# Historical finite-stage derivation

This is the preserved 4 December 2026 finite-stage manuscript. Its dimension restriction and stated Pascal prerequisite for antichain support are superseded by the [current all-dimensional adjoint proof](harmonic-lefschetz-agent51.md). The chain derivation and finite certificates remain useful supporting evidence; the current dossier controls the research status.

# Harmonic middle-layer obstruction via Boolean Lefschetz chains

Agent 51, 2026-12-04. Companion to [Doubled rank charge](doubled-rank-even-and-odd-obstruction-agent51.md). Partial result toward Peng–Yan–Zhao Conjecture 1.11, not a resolution of the general conjecture. The finite-dimensional certificate below is exact modular arithmetic, not a claim of nonsingularity for every odd degree.

## Theorem

Write \(n=2h+1\), \(R=2^{n-1}\), and use the common-antichain normal form with \(T\) of size \(s\) and exclusive families of total size \(u\). Write \(T_j=T\cap\binom{[n]}j\), \(m_j=|T_j|\). Define \(a(S)\) for a family of \(h\)-sets to be the nullity over \(\mathbb C\) of the incidence matrix whose rows are \((h-1)\)-sets and whose columns are members of \(S\) (for \(h\ge1\)). Let \(\overline{T_{h+1}}=\{[n]\setminus A:A\in T_{h+1}\}\).

1. For every odd \(3\le n\le249\), with **arbitrary** mixed-rank common antichain \(T\), the exact row and column deficiencies of the earlier specialized matrix are respectively \(d_r=a(T_h)\) and \(d_c=a(\overline{T_{h+1}})\). Thus
   \[
   u+2s\le R+a(T_h)+a(\overline{T_{h+1}}).
   \]
   In particular the sharp upper bound \(R\) holds for the two-family objective whenever both middle-layer sizes are less than \(2^h\). This does not require the antichain to lie entirely in one rank or have no near-complement edges.
2. The same conclusions are analytic for **all** odd \(n\ge3\) whenever the ranks appearing in \(T\) all have one parity. More generally, every kernel vector supported on a single rank parity is harmonic and supported at the appropriate middle rank.
3. For any \(S\subseteq\binom{[n]}h\),
   \[
   a(S)\le \min\left(\left\lfloor\frac{2|S|}{h+2}\right\rfloor,\ \max(0,|S|-2^h+1)\right).
   \]
   In the range of item 1, or under the hypothesis of item 2, the sum of these bounds for the two middle layers bounds the excess in the displayed inequality.
4. The reduction of the general mixed-rank problem to small explicit integer matrices below is analytic for every odd \(n\). Nonsingularity of all of these matrices beyond the certified range is a separate open step, and even that would not eliminate the harmonic middle-layer excess in the conjecture.

## 1. Exact universal linear operator

By the previous note, for odd \(n\) the specialized generic rank matrix has a row kernel naturally parametrized by coefficient vectors \(f\) supported on \(T\). The conditions are
\[
F(C)=\sum_{A\subseteq C}f_A=0\quad(C\notin T\cup\overline T),
\qquad F(A^c)=(-1)^{|A|}f_A\quad(A\in T).
\]
Since \(T\) is an antichain, \(F(A)=f_A\) on \(T\). Since it is uncomplemented, \(T\cap\overline T=\varnothing\).

Let \(V=\mathbb C^{2^{[n]}}\), with orthonormal subset basis \(e_A\). Put
\[
Ue_A=\sum_{x\notin A} e_{A\cup\{x\}},\quad D=U^*,\quad
Qe_A=(-1)^{|A|}e_{A^c}.
\]
Here \(Q^2=-I\) for odd \(n\), \(QU=-DQ\), \(QD=-UQ\), and \([D,U]e_A=(n-2|A|)e_A\) by counting the two-step paths. The up-zeta operator is \(L=\exp U\): a path adding \(r\) distinct elements is counted \(r!\) times by \(U^r\). Thus the exact kernel is
\[
\ker(L-I-Q)\cap \mathbb C^T. \tag{1}
\]
Conversely any member of (1) satisfies the displayed zeta conditions. Complementation turns the column problem into the row problem on \(\overline T\), as in the previous note.

## 2. Analytic Boolean Lefschetz-chain reduction

For each \(j\le h\), let \(H_j=\ker D\cap V_j\), where \(V_j\) is the homogeneous rank-\(j\) subspace. For \(v\in H_j\), put \(k=n-2j\) and \(v_i=U^iv/i!\). The commutator identity gives
\[
Uv_i=(i+1)v_{i+1},\qquad Dv_i=(k-i+1)v_{i-1}\quad (1\le i\le k).
\]
The norm recurrence \(\|Uv_i\|^2=(i+1)(k-i)\|v_i\|^2\) for \(0\le i\le k\) follows using \(D=U^*\), with \(Uv_k=0\). Thus each nonzero primitive vector generates a chain of length \(k+1\).

For completeness these chains span \(V\). On rank \(j-1<n/2\), \(\|Uw\|^2=\|Dw\|^2+(n-2j+2)\|w\|^2\), so \(U\) is injective and \(D:V_j\to V_{j-1}\) is surjective. Hence \(\dim H_j=\binom nj-\binom n{j-1}\) (take \(\binom n{-1}=0\)). Choose an orthonormal basis of each \(H_j\). Distinct chains are orthogonal: different ranks are orthogonal, and when two vectors have the same rank, repeatedly move raising operators across the inner product as lowering operators; if the primitive ranks differ this kills the vector on the higher primitive rank, and if equal it reduces to the inner product of primitive vectors. Summing chain lengths gives \(\sum_{j=0}^h (n-2j+1)(\binom nj-\binom n{j-1})=2^n\), so the orthogonal chains exhaust \(V\).

Both \(L\) and \(Q\) preserve these chains. Indeed on a single Boolean coordinate, \(Q=\exp U\exp(-D)\exp U\) by multiplication of the three two-by-two matrices. Tensoring gives the same identity on \(V\), since coordinate raising/lowering operators commute across coordinates. On a chain, identify \(v_i\) with \(\binom ki x^{k-i}y^i\), where \(U=y\partial_x\), \(D=x\partial_y\); the displayed chain coefficients agree. Then \(L\) sends \(x\) to \(x+y\) and \(y\) to \(y\), while \(Q\) sends \(x\) to \(y\) and \(y\) to \(-x\). Consequently
\[
L v_j=\sum_{i=j}^k\binom ij v_i,\qquad Qv_j=(-1)^jv_{k-j}.
\]
(The index \(j\) in these two formulas is the chain position, not its primitive rank.)

The restriction of \(L-I-Q\) to the chain is the \((k+1)\)-square integer matrix
\[
 B_k[i,j]=\mathbf 1_{j<i}\binom ij-\mathbf 1_{i+j=k}(-1)^j,\quad 0\le i,j\le k. \tag{2}
\]
The odd degrees \(k=1,3,\ldots,n\) occur, with multiplicities \(\binom n{(n-k)/2}-\binom n{(n-k)/2-1}\). At \(k=1\), \(B_1=\begin{pmatrix}0&1\\0&0\end{pmatrix}\); its kernel is precisely the primitive vector in rank \(h\). Thus nonsingularity of \(B_k\) for odd \(3\le k\le n\) implies \(\ker(L-I-Q)=H_h\).

## 3. Exact certificate through degree 249

The [reproduction script](../sims/check_odd_pascal.py) constructs (2) from exact integer binomial coefficients and performs elementary row elimination over the prime field with \(p=1,000,000,007\). It verifies primality by trial division and checks rank 1 at \(k=1\) and full rank at every odd \(3\le k\le249\). Executed locally on 2026-12-04: all 125 ranks matched, ending `k=249 rank=250` and `PASS: all odd k <= 249, prime 1000000007`. The finite computation certifies nonzero integer determinants, because reduction of an identically zero determinant would be zero modulo \(p\). No floating-point calculations enter the certificate.

By (1), the kernel for arbitrary mixed-rank \(T\) in these dimensions is exactly \(H_h\cap \mathbb C^{T_h}\). The coefficients of \(Df\) are the indicated down-incidence sums, giving item 1. The column identity follows by complementing \(T\).

## 4. All-dimension parity theorem and a rank-gap restriction

Suppose \(f\in\ker(L-I-Q)\) lies entirely on one parity of ranks. Since \(Q\) reverses parity for odd \(n\), the same-parity part of \(Lf=f+Qf\) gives \((\cosh U-I)f=0\). Since \(U\) is nilpotent, \(\cosh U-I=U^2G(U)\) for an invertible polynomial \(G(U)\) with constant term \(1/2\). Hence \(U^2f=0\), so \(Lf=f+Uf\), \(Uf=Qf\). Then \(UQf=0\) implies \(Df=0\) via \(UQ=-QD\), and \(DUf=DQf=-QUf=f\). Therefore \([D,U]f=f\), which forces rank \(h\) support. Conversely primitive vectors of rank \(h\) are in the kernel by the length-two chain argument. This proves item 2, including the column statement by complementation.

A further necessary condition for a hypothetical nonharmonic mixed-rank row vector supported on an uncomplemented antichain is useful. Let its active support have minimum rank \(a\), maximum rank \(b\). Every active \(A\) has an active disjoint \(B\), since \(F(A^c)=(-1)^{|A|}f_A\ne0\). Hence \(a+b\le n-1\) by taking a largest \(A\); equality \(n\) would make them complements. Also \(a\le h\). If \(a+b<n-1\), then the rank-\((a+1)\) part of \((L-I)f\) is \(Uf_a\ne0\) by injectivity of \(U\) on rank \(a\), whereas \(Qf\) has no support at rank \(a+1\). This is impossible. Thus \(a+b=n-1\). If \(a<h\) and neither rank \(a+1\) nor \(b-1\) occurs, the rank-\((a+2)\) equality gives \(U^2f_a=0\). But the chain decomposition implies \(U^2\) is injective on rank \(a<h\) (each chain extends at least to rank \(n-a\)), a contradiction. In particular item 1 also holds analytically for arbitrary odd \(n\) if no two distinct ranks occurring in \(T\) are consecutive. The same reasoning applies to columns by complementation.

## 5. Quantitative deficiency bound

The full harmonic space \(H_h\) has dimension \(\binom nh-\binom n{h-1}=\frac2{h+2}\binom nh\). Its orthogonal projection \(P_H\) is invariant under every permutation of the coordinates, because \(D\) is equivariant. All diagonal entries of \(P_H\) are therefore \(2/(h+2)\). If \(W=H_h\cap\mathbb C^S\), then its orthogonal projection \(P_W\le P_H\) in positive-semidefinite order. As \(P_W\) is supported on \(S\),
\[
a(S)=\operatorname{tr}P_W=\sum_{A\in S}(P_W)_{AA}
 \le \frac{2|S|}{h+2}.
\]
Independently, the minimum nonzero harmonic support size is \(2^h\) by the earlier intersection-class argument: for any \(A\) with \(f_A\ne0\), the sum over sets intersecting \(A\) in each fixed \(J\subseteq A\) is \((-1)^{h-|J|}f_A\ne0\), using vanishing of every marginal of order \(<h\). If \(m=|S|\ge 2^h\), puncturing any \(2^h-1\) coordinates gives an injective map from \(W\) into the remaining \(m-2^h+1\) coordinates, by this minimum-support bound. If \(m<2^h\), \(W=0\). This proves item 3.

## Remaining obligations

This closes the exact **structure of the rank obstruction** for arbitrary mixed-rank antichains in dimensions up to 249 and in the two analytic subclasses without a dimension limit. The universal nonvanishing problem for (2) in larger degrees, and the combinatorial problem of compensating for nonzero harmonic middle-layer deficiencies, are distinct. Neither is claimed resolved here. The original Conjecture 1.11 remains open; no new verified count increment. Independent review, priority assessment, and an unconditional sharp bound when the harmonic nullity is positive are pending.
