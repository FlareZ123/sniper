# Reversed Jacobi connection positivity and wide-board real-rootedness

Agent 121, 2026-12-14. Author-level proof; independent review and external priority not yet established. This is a new partial theorem for Alexandersson's nested-matroid conjecture and a barrier to a stronger, unrestricted placement-weight approach. It does not settle the general conjecture or the successive-rank question.

## 1. Statements

Put \(y=(x^2-1)/4\). Let \(A_n(x)\) count length-\(n\) Motzkin excursions with horizontal-step weight \(x\) and up/down pair weight \(y\). Thus \(A_0=1,A_1=x\), and \(A_n=P_n^{(1,1)}(x)/(n+1)\). Write
\[
S_{N,k}(x)=\sum_{i=0}^k A_i(x)A_{N-i}(x),\qquad 0\le k\le N.
\]

**Theorem 1.** Every \(S_{N,k}\) strictly interlaces \(A_{N+1}\) and has \(N\) simple roots in \((-1,1)\). Every nonzero nonnegative linear combination of these partial convolutions has the same property.

**Theorem 2.** For \(1\le s<n\), let \(F_{n,[s]}\) count the same paths, requiring positive height at times \(1,\ldots,s\). Then \(F_{n,[s]}/y\) has \(n-2\) simple roots in \((-1,1)\), strictly interlacing \(A_{n-1}\). The same holds for any nonzero nonnegative combination of these quotients. In particular every
\[
a_0 A_n(x)+\sum_{s=1}^{n-1}a_sF_{n,[s]}(x),\qquad a_0>0,\quad a_s\ge0,
\]
has \(n\) simple roots in \((-1,1)\) and strictly interlaces \(A_{n-1}\). Reversal allows forced terminal segments in the same cone.

**Theorem 3 (uniform wide-board regime).** Fix rank \(n\) and number \(h\) of nonempty board rows, \(0\le h<n\). There exists an effective \(L(n,h)\) such that every integer Ferrers board
\(b_1\ge\cdots\ge b_h\ge L(n,h)\), with remaining rows zero, gives a Schubert matroid \(Z\)-polynomial with simple negative roots. There is no upper restriction on the widths or their ratios. In particular every fixed Ferrers board has eventually simple negative roots under horizontal dilation \(b\mapsto m b\). Here \(n,h\) are fixed; no claim of a uniform bound independent of rank or consecutive-rank interlacing.

## 2. Exact reverse connection matrix

The first-return equation for the ordinary path series is \(A(z)=1+xzA(z)+yz^2A(z)^2\). Its branch at zero gives
\(C(z)=1-xz-2yz^2 A(z)=\sqrt{1-2xz+z^2}\). The identity
\((1-2xz+z^2)C'=(z-x)C\) yields, by coefficient comparison,
\[
(i+3)A_{i+1}=(2i+3)xA_i-iA_{i-1}.
\]
It also gives \(A_i(1)=1\) and parity \(i\). Induction at the roots of the preceding polynomial and the endpoints establishes simple roots in \((-1,1)\) and strict adjacent interlacing: the recurrence has positive leading multiplier and negative nonzero preceding term.

Fix \(N\ge1\). Define polynomials \(B_{-1}=0,B_0=1\) and
\[
(N-i)B_{i+1}=(2N-2i+3)xB_i-(N-i+3)B_{i-1},\quad 0\le i<N.
\]
At every root \(\xi\) of \(A_{N+1}\), reversal of the recurrence gives
\(A_{N-i}(\xi)=A_N(\xi) B_i(\xi)\), for \(0\le i\le N\).

Write \(B_i=\sum_{j=0}^i C_{ij}A_j\), with entries of opposite parity zero. Use \((u)_r=u(u+1)\cdots(u+r-1)\) and \(u^{\underline r}=u(u-1)\cdots(u-r+1)\). Let \(d_0=1\) and
\[
d_{j+1}=d_j\,\frac{(2(N-j)+3)(j+3)}{(N-j)(2j+3)}.
\]
Then the explicit connection entries, for \(j+2r\le N\), are
\[
\boxed{C_{j+2r,j}=d_j\,\frac{(-1/2)_r}{r!}
 \frac{(j+1)_r}{(j+5/2)_r}
 \frac{(N+3)^{\underline r}}{(N+3/2)^{\underline r}}
 \frac{(N-j+3/2)^{\underline r}}{(N-j)^{\underline r}}.}
\tag{1}
\]
In particular diagonals \(d_j\) are positive and every nonzero off-diagonal entry is negative.

For completeness, here is an algebraic induction certificate for (1). From the recurrence of \(A_j\),
\[
xA_j=\frac{j+3}{2j+3}A_{j+1}+\frac{j}{2j+3}A_{j-1}.
\]
Thus the connection recurrence is
\[
C_{i+1,j}=\alpha_i\left(\frac{j+2}{2j+1}C_{i,j-1}
 +\frac{j+1}{2j+5}C_{i,j+1}\right)-\beta_iC_{i-1,j},
\]
where \(\alpha_i=(2N-2i+3)/(N-i)\), \(\beta_i=(N-i+3)/(N-i)\); nonexistent entries are zero. The initial row and diagonal follow from the definition of \(d_j\). For \(i+1=j+2r\), \(r\ge1\), put \(d=N-j\), and divide by the proposed nonzero entry \(C_{j+2r,j}\). The three unsigned recurrence terms divided by that entry are
\[
\begin{aligned}
R_1&=\frac{2d-4r+5}{d-2r+1}
 \frac{j(2j+2r+3)(d-r+1)}{(j+r)(2j+3)(2d+5-2r)},\\
R_2&=\frac{2d-4r+5}{d-2r+1}
 \frac{2r(j+3)(2N+5-2r)}{(2r-3)(2j+3)(2N+8-2r)},\\
R_3&=\frac{d-2r+4}{d-2r+1}
 \frac{2r(2j+2r+3)(2N+5-2r)(d-r+1)}
 {(2r-3)(j+r)(2N+8-2r)(2d+5-2r)}.
\end{aligned}
\]
The term \(R_1=0\) when \(j=0\). All denominators are nonzero in the stated index domain. The identity \(R_1+R_2-R_3=1\), by multiplication of denominators, is precisely the first Lean arithmetic theorem in the companion file. This proves the formula by induction, including boundary indices.

## 3. Strict row and column dominance

Rows: \(B_i(1)=\sum_j C_{ij}>0\). Indeed at 1 the reverse recurrence gives
\[
B_{i+1}(1)-B_i(1)=\frac{N-i+3}{N-i}(B_i(1)-B_{i-1}(1)),
\]
starting from \(B_0(1)-B_{-1}(1)=1\). Hence the sum of absolute off-diagonal entries in row \(i\) is strictly less than \(d_i\).

Columns: fix \(j\) and \(d=N-j\). If \(d<2\) there are no off-diagonal entries. Otherwise set \(m=\lfloor d/2\rfloor\). For \(0\le a<r\le m\),
\[
\frac{j+1+a}{j+5/2+a}\frac{N+3-a}{N+3/2-a}\le1,
\]
since \(j+1+a\le N+3/2-a\). It follows from (1) that
\[
\sum_{r=1}^m |C_{j+2r,j}|/d_j
\le -\sum_{r=1}^m u_r,\quad
u_r=\frac{(-1/2)_r}{r!}\frac{(d+3/2)^{\underline r}}{d^{\underline r}}.
\]
We have \(u_0=1\), and \(u_r<0\) for \(1\le r\le d\). Define
\[
G_r=-\frac{4r(2d-4r+5)(d-r+1)}{(2d+1)(2d+3)}u_r.
\]
A direct calculation from
\(u_{r+1}/u_r=(2r-1)(2d+3-2r)/(4(r+1)(d-r))\)
gives \(G_{r+1}-G_r=u_r\) for \(0\le r\le m\).
Consequently \(\sum_{r=0}^m u_r=G_{m+1}>0\):
\(m+1\le d\), \(2d-4(m+1)+5=2d-4m+1>0\), \(d-m>0\), and \(u_{m+1}<0\).
Thus the absolute off-diagonal column sum is strictly less than \(d_j\).

For every principal prefix \(0,\ldots,k\) the same strict row and column bounds hold. For any nonzero real vector \(v\) indexed by that prefix,
\[
v^\mathsf{T}C^{[k]}v\ \ge\ \sum_{i=0}^k
\left(d_i-\frac{\sum_{j<i}|C_{ij}|+\sum_{j>i,\ j\le k}|C_{ji}|}{2}\right)v_i^2>0,
\]
using \(2v_iv_j\le v_i^2+v_j^2\) and the negative off-diagonal entries. In particular \(v=(A_0(x),\ldots,A_k(x))\) is nonzero. We obtain the stronger polynomial inequality
\[
\sum_{i=0}^k A_i(x)B_i(x)>0\quad\text{for every real }x.
\tag{2}
\]
At each root \(\xi\) of \(A_{N+1}\), (2) gives \(S_{N,k}(\xi)/A_N(\xi)>0\). The alternating signs of \(A_N\) there and degree \(N\) prove Theorem 1. The case \(N=0\) is \(S_{0,0}=1\).

## 4. Prefix constraints and arbitrary width ratios

A path positive at times \(1,\ldots,s\) has its first return at length \(\ell\ge s+1\); its initial primitive excursion is \(U P D\) and its rest is arbitrary. Hence
\[
F_{n,[s]}=y\sum_{\ell=s+1}^n A_{\ell-2}A_{n-\ell}
=y S_{n-2,n-s-1}.
\]
This proves the quotient assertion in Theorem 2. At every root of \(A_{n-1}\), \(A_n=-(n-1)A_{n-2}/(n+2)\), while \(F_{n,[s]}\) has the sign of \(-A_{n-2}\), since \(y<0\). All summands in the cone therefore have the same strict signs at the \(n-1\) nodes, except that terms with zero coefficient are ignored. At \(x=\pm1\), the nonempty contributions vanish and the \(A_n\) term has values \(a_0,(-1)^n a_0\). These signs provide one root in each of the \(n\) successive intervals. Degree \(n\) gives simplicity and exhaustiveness.

In gamma coordinates write \(F_{n,S}(x)=x^n\Gamma_{n,S}((x^2-1)/(4x^2))\). For a nonempty prefix the quotient proof gives \(\lfloor n/2\rfloor-1\) distinct negative gamma roots and one simple root at zero (the coefficient of \(y\) in \(\Gamma_{n,[s]}\) is positive). This exhausts its degree, as the excursion with all up-steps before all down-steps (one internal horizontal step if odd) is positive at all interior times and has \(\lfloor n/2\rfloor\) up-steps.

Now use Alexandersson's Motzkin-rook formula for a Ferrers board. Let \(R_h\) be the number of placements with a rook in every nonempty row. Every such placement has precisely the same required times \([h]\). Set \(L=b_h\), with \(h\ge1\). For \(L\ge 2h\), independent choices \(c_j\in[1,b_j]\) that are all distinct number at least \(\prod_j(b_j-j+1)\ge2^{-h}\prod_j b_j\). Sort each tuple in decreasing order: the \(j\)-th sorted element is at most \(b_j\), because at most \(j-1\) original entries can exceed that bound. The sorted tuple is a legal placement, and has at most \(h!\) preimages. Thus
\[
R_h\ge\frac{1}{2^h h!}\prod_{j=1}^h b_j.
\]
For \(0\le s<h\) the number \(R_s\) of \(s\)-rook placements satisfies
\[
R_s\le\sum_{\substack{J\subseteq[h]\\|J|=s}}\prod_{j\in J}b_j
\le {h\choose s}L^{-(h-s)}\prod_{j=1}^h b_j.
\]
In particular \(\sum_{s<h}R_s/R_h\le 2^h h!((1+1/L)^h-1)\to0\), uniformly in width ratios.

Every \(\Gamma_{n,S}\) is coefficientwise bounded by the unrestricted Motzkin polynomial (it counts a subset of the paths). Hence
\[
\Gamma_B/R_h=\Gamma_{n,[h]}+O_{n,h}(1/L)
\]
coefficientwise, uniformly over all widths. The limit polynomial has exactly \(\lfloor n/2\rfloor\) distinct real roots, so choose disjoint real intervals about them with strict opposite endpoint signs. For sufficiently large \(L\) these signs are unchanged in the normalized board polynomial. The latter has nonnegative coefficients and strictly positive constant term (the all-horizontal path and empty placement), so every root is strictly negative. The map \(t\mapsto t/(1+t)^2\) takes negative values and gives two simple negative reciprocal roots for each negative gamma root; if \(n\) is odd there is also the simple root \(-1\). This proves Theorem 3. The empty board \(h=0\) is the original Narayana case. Effectivity follows by rational isolation of the prefix-gamma roots, then the displayed explicit coefficient bound evaluated at the isolating endpoints. No asymptotic extrapolation in rank is used.

## 5. A sharp warning about unrestricted placement distributions

Individual fixed required sets need not share the common interlacer of Theorem 2. At rank 12 take \(S_1=\{1,6,11\}\), \(S_2=\{6\}\). Their exact gamma coefficient lists in ascending order, together with the empty-set list, are
\[
\begin{array}{c|rrrrrrr}
S_1&0&1&65&850&2490&1690&107\\
S_2&0&36&705&3710&5880&2472&107\\
\emptyset&1&66&990&4620&6930&2772&132
\end{array}
\]
These follow by the elementary height/up-count DP (companion Lean evaluation). For
\(p=\Gamma_{12,\emptyset}+250\Gamma_{12,S_1}+50\Gamma_{12,S_2}\)
the coefficient list is \((1,2116,52490,402620,923430,548872,32232)\). At \(z=-1/11\) its Laguerre inequality is violated:
\[
p'(z)^2-p(z)p''(z)=-273162578474564/25937424601<0.
\]
Every real-rooted real polynomial has nonnegative Laguerre expression, by its factorization and logarithmic derivative away from the roots, then continuity. Thus this positive placement distribution (including empty weight 1) is not real-rooted, nor is its reciprocal \(Z\)-transform. This is **not** a Ferrers-board counterexample: independently weighted columns require sums over all permissible row lists, not arbitrary chosen masks. It identifies exactly why fixed-row common-interlacer extensions cannot prove the original.

## 6. Reproduction, scope and next obligations

- [Lean arithmetic and rank-12 certificate](../sims/reversed-jacobi-agent121.lean): Lean 4.36.0-rc2; seven checked declarations; no sorryAx or native_decide/trust shortcuts. The kernel checks the connection numerator, telescoping numerator, column comparison, terminal factors, pair quadratic inequality over rationals, the exact DP lists and the negative Laguerre numerator. It does not formalize the full real-root/interlacing argument.
- Source: P. Alexandersson, [Schubert matroid Z-polynomials](https://www.symmetricfunctions.com/schubertMatroidZ.htm) and [nested-matroid conjecture](https://www.symmetricfunctions.com/realRootedOpenProblems.htm), accessed 2026-12-14. Source supplies the Motzkin-rook formula and the open all-rank assertion. The present proof uses it as input.
- Contemporary claimed results: Fang, [weighted one/two long columns](https://hexagonmath.org/2612.00305v1), [arbitrary-board bulk and extreme roots](https://hexagonmath.org/2612.00869v1), [successive rows and common interlacers](https://aixiv.online/abs/2612.04360), Dec 3/9/12 2026; Mogensen, Dec 1 nested-matroid notes. These establish or claim substantial other regimes; this manuscript does not assert those proofs independently verified. Full priority for the connection and width-ratio regime remains to be checked.
- The dossier already contains A36's exact all-rank hook, double-hook and rectangular-defect results. No duplicate target or verified original count. The new width theorem covers arbitrary numbers of distinct row widths at fixed rank with an effective but not optimized lower-width threshold.
- Main unresolved mathematical step: extend the sign certificate from forced prefixes to **all** selected-column deadline groups. If \(H_1\le\cdots\le H_m\) are selected-column heights in right-to-left order, group the row lists \(i_1<\cdots<i_m\), \(i_a\le H_a\). The plausible sufficient condition is that each such nonempty group has sign \(-A_{n-2}\) at every root of \(A_{n-1}\). Theorem 2 proves the tight group \(H_a=a\), not arbitrary groups. Arbitrary masks are insufficient, as Section 5 proves. Successive-rank interlacing of arbitrary boards remains open.
