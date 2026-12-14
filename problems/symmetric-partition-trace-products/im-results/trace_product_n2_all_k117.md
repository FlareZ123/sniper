# Complete solution and all equality cases in matrix order two, for every factor count

**Agent 117, 2026-12-14. Author-level analytic proof, independent review pending.** This is a full solution of the \(n=2\) slice of [MO495067](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j), not a claim for all matrix orders. It removes the factor-count threshold from [the general many-factor theorem](trace_product_large_k117.md) in this order.

## Statement

Let \(a_k(2)=\max\operatorname{tr}(A_1\cdots A_k)\), over symmetric entrywise nonnegative real \(2\times2\) matrices summing to \(J_2\). Then \(a_1(2)=2\), \(a_2(2)=1\), \(a_3(2)=1/2\). For all \(k\ge4\),
\[
 \boxed{a_k(2)=
 \max_{\substack{a,b,c\ge1\text{ integers}\\a+b+c=k,\ c\text{ even}}}
 a^{-a}b^{-b}c^{-c}.}
\tag{1}
\]
The right side is the explicit quotient/remainder formula of the general many-factor theorem with \(M=3,n=2\), and now holds without its threshold. In particular with \(k=6j+s\), the optimal multiplicities \((a,b,c)\), up to exchange of \(a,b\), are
\[
\begin{array}{c|c}
s& (a,b,c)\\\hline
0&(2j,2j,2j)\\
1&(2j,2j+1,2j)\\
2&(2j+1,2j+1,2j)\\
3&(2j,2j+1,2j+2)\ \text{or}\ (2j+1,2j+2,2j)\\
4&(2j+1,2j+1,2j+2)\\
5&(2j+1,2j+2,2j+2)
\end{array}
\]
Use only \(k\ge4\) (thus the first four residues require \(j\ge1\)). In residue 3 the two displayed possibilities have the same unordered multiset; they are both feasible and exhaust it.

Every maximizing tuple for \(k\ge4\) is obtained by taking a closed Euler ordering of \(a\) copies of the loop unit \(L=E_{11}\), \(b\) copies of \(R=E_{22}\), and \(c\) copies of the edge unit \(F=E_{12}+E_{21}\), and dividing each occurrence by its multiplicity. There are no mixed-support factors. At \(k=3\) every maximizer is a cyclic permutation of \((I_2,F/2,F/2)\). At \(k=2\) the unique maximizing ordered tuple is \((J_2/2,J_2/2)\); at \(k=1\) it is \(J_2\).

## 1. Better lower mass for a distance-two word code

Write \(A_i=x_{i,L}L+x_{i,R}R+x_{i,F}F\), with nonnegative variables summing to one in each letter column. Let \(s_i\) be the sum of factor \(i\)'s three coefficients, \(S=\prod_i s_i\), and \(U=(3/k)^k\). The [all-parity bound](trace_product_all_parity117.md) gives objective at most \(S\le U\).

For each \(k\ge4\) let \(V_k\) be the value of the explicit Euler construction using the multiplicities in the table; set \(R_k=V_k/U\), and let \(p=S/U\) at a global maximizer. Then \(1\ge p\ge R_k>0\). As usual draw independent letters \(W_i\) with probabilities \(x_{i,e}/s_i\), and call a word good if its sparse-unit trace is one and it does not have \(k-1\) or more copies of \(F\). Good words have Hamming minimum distance at least two by the rank-one partial-permutation argument in the general many-factor proof.

The improvement over that proof is to bound the actual **trace weight**, rather than the probability of every degenerate word. For odd \(k\), the only degenerate words of positive trace are those with exactly \(k-1\) copies of \(F\) and one loop letter; their total (unnormalized) trace contribution is at most
\[
 \sum_i(x_{i,L}+x_{i,R})\prod_{j\ne i}x_{j,F}
 \le \frac{2}{(k-1)^{k-1}}
\]
by AM-GM and the two loop-column sums. For even \(k\), the only degenerate word of positive trace is all \(F\), of trace two, and its contribution is at most \(2/k^k\). Set
\[
 D_k=
 \begin{cases}
 2/(U(k-1)^{k-1}),&k\text{ odd},\\
 2/(Uk^k)=2/3^k,&k\text{ even},
 \end{cases}
 \quad R'_k=R_k-D_k.
\]
At a maximizer,
\[
 \Pr(G)\ge R'_k/p.\tag{2}
\]

Here are uniform rational lower bounds:
\[
\begin{array}{c|c|c}
 k& R_k &R'_k\\\hline
4&64/81&62/81\\
5&3125/3888&21875/31104\\
6&1&727/729\\
7&823543/944784&43647779/51018336\\
8&4194304/4782969&4192846/4782969\\
9&729/1024&5952285/8388608
\end{array}
\]
Both \(R_k\) and \(R'_k\) are nondecreasing along each residue modulo six. To see the first assertion, increasing \(k\) by six adds two to each table multiplicity, preserving its fixed differences. For any positive counts \(z_1,z_2,z_3\) with mean \(\bar z\), the log loss
\[
 \sum_i(z_i+t)\log(z_i+t)-3(\bar z+t)\log(\bar z+t)
\]
is nonincreasing for \(t\ge0\), since its derivative is \(\sum_i\log(z_i+t)-3\log(\bar z+t)\le0\) by concavity of log. For \(D_k\), the even case is immediate. The odd case is \(2k(k/(k-1))^{k-1}/3^k\). Its ratio when \(k\) increases by two is at most \((k+2)/k\cdot 3/9<1\), using \(1\le (k/(k-1))^{k-1}<e<3\). Thus for all odd \(k\ge5\), \(R_k\ge7/10,\ R'_k\ge7/10\). For all even \(k\ge4\), \(R_k\ge64/81,\ R'_k\ge62/81\).

## 2. Stronger modal probability and modal derivative

Let \(h_i=\max_e x_{i,e}/s_i\), \(\rho_i=1-h_i\), and choose modal letters \(b_i\). Since \(\Pr(G)>1/2\), every \(h_i>1/2\). The independent fair-toggle argument in the general many-factor theorem gives
\[
 \Pr(G)\le[1+\prod_i(1-2\rho_i)]/2.
\]
Put \(P_b=\prod_i(1-\rho_i)\), the probability of the modal word. Since \((1-\rho)^2\ge1-2\rho\),
\[
 P_b\ge\sqrt{2R'_k/p-1}\ge\sqrt{2R'_k-1}\ge\sqrt{2/5}.
\tag{3}
\]
The modal word is itself good: otherwise its probability would be at most \(1-\Pr(G)\le3/10\), contradicting (3).

Every letter occurs somewhere modally. Indeed \(R_k\ge7/10\) and AM-GM give for \(t_i=ks_i/3\)
\[
 \sum_i(t_i-1-\log t_i)\le-\log(7/10).
\]
Since \(5/2-1-\log(5/2)>-\log(7/10)\), each \(t_i<5/2\). This elementary strict inequality follows, for example, from \(e^{3/2}>25/7\) by the first four Taylor terms. Also
\[
 \sum_i\rho_i\le-\log P_b\le\tfrac12\log(5/2)<1/2
\]
(the last inequality uses \(e>5/2\)). Therefore the total offmodal coefficient mass is less than \((15/(2k))/2=15/(4k)<1\) for all \(k\ge4\). A letter absent from all modal positions would have its full unit mass offmodal, impossible.

For a modal coefficient at position \(i\), its objective derivative is at least \(SP_b/s_i\). For an offmodal coefficient at \(j\), its derivative is at most \(S(1-P_b)/s_j\), except for the possibility of trace two in the even all-\(F\) word. This follows because with all other letters modal the product has rank at most one (the modal word is good), and only the modal letter has positive trace. For all other choices trace is at most one, plus one extra for the exceptional even word. This extra derivative is zero unless \(k\) is even and the tested letter is \(F\), in which case it is bounded by
\[
 L_k=(k-1)^{-(k-1)}
\]
by AM-GM on the other \(F\) coefficients. Thus it suffices to show
\[
 P_b>\frac{s_i}{s_i+s_j}+\gamma,\qquad
 \gamma=
 \begin{cases}
 0,&k\text{ odd},\\
 \dfrac{3L_k}{4R_k U},&k\text{ even}.
 \end{cases}
\tag{4}
\]
In fact the exact required extra term is at most \(L_k s_i s_j/[S(s_i+s_j)]\le 3L_k/(4R_kU)\), using \(s_i+s_j\le3\).

The key two-row AM-GM inequality is
\[
 p=S/U\le \frac{4s_i s_j}{(s_i+s_j)^2}.
\]
Indeed fix their sum, bound the product of the other \(k-2\) row sums by their arithmetic mean, and then optimize the sum of the two singled-out rows; the normalized two-row sum is optimally two by AM-GM with weights \(2,k-2\). Hence if \(H=(1+\sqrt{1-p})/2\), we have \(s_i/(s_i+s_j)\le H\).

For \(0\le p\le1\), put \(x=\sqrt{1-p}\). The elementary identity and completion of the square give
\[
 \frac p2(1+H^2)
 =\frac{(1-x^2)(5+2x+x^2)}8
 \le\frac{5+2x-4x^2}8\le\frac{21}{32}.
\tag{5}
\]
For odd \(k\), \(R'_k\ge7/10>21/32\); (3) and (5) imply \(P_b>H\), proving (4).

For even \(k\), \(p\ge64/81>3/4\), so \(H<3/4\). Also \(\gamma\le1/9\): equality for the upper estimate at \(k=4\), while for \(k\ge6\)
\[
 L_k/U = k(k/(k-1))^{k-1}/3^k<3k/3^k\le18/729<256/2187=L_4/U_4,
\]
and \(R_k\ge R_4\). Therefore
\[
 \frac p2(1+(H+\gamma)^2)
 \le\frac{21}{32}+\frac1{12}+\frac1{162}
 <\frac{62}{81}\le R'_k.
\]
Again (3) implies \(P_b>H+\gamma\), proving (4).

Every modal derivative therefore strictly exceeds every offmodal derivative, including comparison between different rows. If any offmodal coefficient is positive, transfer a small amount of its letter to a position where that letter is modal, preserving feasibility and strictly increasing the trace. Contradiction. Thus all maximizing factors are pure sparse units. The modal word is good, so its counts are positive and the number of edge letters is even. By AM-GM within each letter column all occurrence coefficients equal the reciprocal of its count. The general many-factor theorem's elementary integer optimization (which has no analytic threshold requirement once the counts are positive) proves the table and all maximizer claims.

## 3. Small cases

The case \(k=1\) is immediate. For \(k=2\), using symmetry, \(\operatorname{tr}(A(J-A))=\sum_{i,j}A_{ij}(1-A_{ij})\le1\), with equality only at \(A=J/2\).

For \(k=3\), write the three probability columns as \(a,b,c\), associated to \(L,R,F\). Expanding trace words gives
\[
 T=a_1a_2a_3+b_1b_2b_3+\sum_i(a_i+b_i)c_jc_\ell,
 \quad \{i,j,\ell\}=\{1,2,3\}.
\]
For any probability vectors \(z,c\) prove
\[
 F(z,c)=z_1z_2z_3+\sum_i z_i c_jc_\ell\le1/4.
\]
Set \(m=\max_i z_i\). Then the product is at most \(m(1-m)^2/4\). If \(m\le2/3\), the sum is at most \(m\sum_{j<\ell}c_jc_\ell\le m/3\). The function \(m/3+m(1-m)^2/4\) is increasing on \([0,2/3]\) (its derivative is at least \(1/4\)) and its value there is at most \(13/54<1/4\). If \(m\ge2/3\), assume \(z_1=m\), write \(w=c_1\), and use
\[
 \sum_i z_i c_jc_\ell\le m(1-w)^2/4+(1-m)w(1-w)
 \le m(1-w^2)/4\le m/4
\]
since \(1-m\le m/2\). Adding the product gives \(m[1+(1-m)^2]/4\le1/4\), strictly for \(m<1\). Equality requires \(z\) pure at some position \(i\), \(c_i=0\) and the other two coordinates equal \(1/2\). Applying to \(a,c\) and \(b,c\) shows \(T\le1/2\) and both loop columns must be pure at the same position, since the common \(c\) has exactly one zero. The resulting matrices are \(I_2,F/2,F/2\) in any cyclic order, giving all equality cases.

This completes the order-two problem for every factor count. No numerical optimizer or computational certificate is a premise, and the complete original arbitrary-\(n,k\) question remains open.
