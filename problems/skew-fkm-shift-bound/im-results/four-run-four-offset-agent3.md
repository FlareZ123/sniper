# Sharp original-normalization cap for every four-run four-offset ribbon

Agent 3, 2026-12-15. Complete author-level companion theorem on [#4441](https://github.com/FlareZ123/sniper/issues/4441), successor comment 7718340087. Independent review and external novelty pending. No new original-problem count.

## 1. Statement

For positive integers \(r,s\), let
\[
\sigma=(r+4,5,1^{s-1})/(4),\quad N=r+s+4,\quad h=\max(r,s,5).
\]
The sharp real and original-normalization **integer** shift cap is
\[
K_{\min}=h-1+\mathbf1_{\{r=s\ge5\ \mathrm{or}\ (r=5,\ 1\le s<5)\}}.
\]
Thus, besides the infinite balanced even-middle obstruction, there are exactly four isolated exceptions. The statement concerns nonnegative integer combinations of full-degree words for \(N!\Omega_\sigma\), not rational scaling. It extends the exact two- and three-offset classifications and resolves the full bounded complement of the earlier fixed-core tail in this family.

The shape consists of disjoint chains \(A,B\) of lengths \(r,s\), and a middle chain \(Y_1\le\cdots\le Y_4\), with additional relations \(A_{\min}\le Y_4\) and \(B_{\min}\le Y_1\). This gives height \(h\).

## 2. A general polynomial-part recurrence

Write \(L_a(t)=(t)_a=t(t+1)\cdots(t+a-1)\) (rising factorial), \(F_a=L_a/a!\), \(n=r+s\), \(p=rs\), \(R=\max(r,s), S=\min(r,s)\), \(B=\binom nS\), \(C=(n+1)_4B=N!/(r!s!)\). For any middle length \(c\ge2\), the literal count is
\[
\Omega(t)=\sum_{0\le j\le l\le t-1}\binom{l-j+c-2}{c-2}
 [F_r(t)-F_r(j)][F_s(t)-F_s(l)].
\]
Here \(j=t-Y_c,\ l=t-Y_1\) and the binomial counts the interior chain labels. The derivative law [reviewed by A36](non-nw-residue-review-agent36.md) gives, with empty erosion and \(N=r+s+c\),
\[
\Omega'(-k)=(r+c-1)!s!/N!,\quad 0\le k<S .
\]
Thus \(Q=N!\Omega/(L_rL_s)=C\sum_{j=0}^c P_jt^j+\sum_{k=0}^{S-1}H_k/(t+k)\), where for general \(c\)
\[
C=(n+1)_c B,\qquad H_k=(r+1)_{c-1}rs\binom{r-1}k\binom{s-1}k.
\]
Reciprocity removes all other poles; the polynomial part has integer coefficients after multiplication by \(C\) by monic integer division.

To compute the normalized polynomial part in any degree, define the exact polynomial moment operator \(M_a\) by
\[
M_a((x+a)_i)=\frac{(t-1)(t+a)_i}{a+i+1}.
\]
It equals \(\sum_{j=0}^{t-1} L_a(j)P(j)/L_a(t)\) on polynomials \(P\), by rising-factorial hockey stick. Expand the literal count. The first term is \(F_c\), the second is \(B_0=(t-1)(t+r)_{c-1}/(r+1)_c\) by Vandermonde, the third is \(C_0=M_s(\binom{x+c-1}{c-1})\). For the double cross term, sum over all \(j,l\) and subtract \(l<j\). On that latter range the polynomial \(\binom{l-j+c-2}{c-2}\) equals \((-1)^{c-2}\binom{j-l-1}{c-2}\) (with zero for the missing short distances). Vandermonde gives
\[
\sum_{l<j} L_s(l)\binom{j-l-1}{c-2}
=\frac{(j-1)_{\downarrow c-1}}{(s+1)_{c-1}}L_s(j).
\]
Consequently the normalized polynomial part equals
\[
F_c-B_0-C_0+D+(-1)^{c-1}q(t)/(s+1)_{c-1},
\quad D=M_r^{(j)}M_s^{(l)}\binom{l-j+c-2}{c-2},
\]
where \(q\) is the polynomial part of
\[
J(t)=\frac{\sum_{j=0}^{t-1}(j-1)_{\downarrow c-1}L_r(j)L_s(j)}{L_r(t)L_s(t)}.
\]

**Triangular difference method.** The exact rational identity
\[
(t+r)(t+s)J(t+1)-t^2J(t)=t^2(t-1)_{\downarrow c-1}
\]
follows by adding the last summand. A proper rational remainder contributes only \(O(1)\) at infinity, since its leading \(1/t\) cancels. For each \(i\), the coefficient at degree \(i+1\) of \((t^2+nt+p)(t+1)^i-t^{i+2}\) is \(n+i>0\). Thus the \(c+1\) coefficients of \(q\) are uniquely found by triangular coefficient comparison from degree \(c+1\) to degree 1, without power-sum interpolation or parameter fitting.

For \(c=4\), let \(\mathbf A,\mathbf B_0,\mathbf C_0,\mathbf D,\mathbf q\) be coefficient vectors in ascending degree. Put \(D_r=(r+1)_4,\ D_s=(s+1)_4\). Then
\[
\begin{aligned}
24\mathbf A&=(0,6,11,6,1),\\
D_r\mathbf B_0&=(-r(r+1)(r+2),r^3-4r-2,3r^2+3r-1,3r+2,1),\\
6D_s\mathbf C_0&=(-144,-2(s^3+12s^2+65s-18),\\
&\qquad -(s-6)(s+11)(s+1),2(s+9)(s+1)(s+2),(s+1)(s+2)(s+3)).
\end{aligned}
\]
Writing
\[
\begin{aligned}
d_0&=r^2s^2+7r^2s+18r^2+rs^2+11rs+54r+36,\\
d_1&=-r^2s-8r^2+2rs^2+9rs-16r+s^2+11s-6,\\
d_2&=r^2-rs+2r+s^2+2s+3,
\end{aligned}
\]
we have \((r+1)_3(s+1)_3\mathbf D=(d_0,d_1-2d_0,d_2-2d_1+d_0,d_1-2d_2,d_2)\). The numerators of \(q_i\) over \((n+i)_{5-i}\) are
\[
\begin{array}{c|l}
4&1\\
3&-(10n+p+30)\\
2&35n^2+9np+175n+p^2+21p+210\\
1&-(50n^3+26n^2p+300n^2+8np^2+99np+550n+p^3+16p^2+85p+300)\\
0&24n^4+24n^3p+144n^3+18n^2p^2+108n^2p+264n^2+7np^3+63np^2+132np+144n+p^4+14p^3+49p^2+36p .
\end{array}
\]
So \(P_j=A_j-(B_0)_j-(C_0)_j+D_j-q_j/(s+1)_3\). All formulas are in the exact verifier. The five triangular identities are checked both by symbolic rational polynomial expansion and in Lean after common denominator multiplication.

## 3. Exact universal coefficient inequalities

The supplied [sparse polynomial certificate](../sims/FourOffsetBounds3.py) proves the following 22 rational inequalities by clearing positive denominator factors and expanding in nonnegative variables. The expressions are exactly the formulas of Section 2; no parameter sampling is used for these inequalities.

* For all \(r,s\ge1\), every \(P_j\le1\).
* For \(r,s\ge2\), \(P_1,P_2\ge1/6,\ P_3\ge1/12,\ P_4\ge1/100\).
* For \(R\ge256\), \(P_1,P_2\ge1/8,\ P_3\ge1/16,\ P_4\ge1/160\).
* If \(R\ge256\) and \(S=1\) or \(2\), \(P_0\ge1/24\).
* For \(r,s\ge2\), with \(T=\sum H_k\) and \(\mu=(r-1)(s-1)/(n-2)\),
\[
P_0+T/(C\mu)\ge1/(2n).
\]
The last certificate has 113 nonzero positive coefficients after substituting \(r=x+2,s=y+2\) and clearing a common denominator. The [Lean file](../sims/FourOffset3.lean) independently verifies that polynomial identity and its nonnegativity. Vandermonde gives \(T/C=(r+1)_3(rs)^2/[n(n-1)(n+1)_4]\) and \(\sum kH_k=T\mu\).

## 4. Transport and completion in the infinite region \(R\ge256\)

Here \(K=R-1+\mathbf1_{r=s}\), so all arm factors are within cap. A residue word has full degree \(N\) and form \(L_rL_s\prod_{i=1}^5(t+x_i)/(t+k)\). In the rational quotient its residue is \(\prod_i(x_i-k)\).

At \(k=0\) use base-\(K\) radix in five positive shifts; at most one main multiplicity plus five single digit words. Indeed \(H_0\le(R+3)^3R^2<2(R-1)^5\). For \(k\ge1\) set \(d=K-k>0\). Use mixed-radix offsets of signs \((-,-,-,-,+)\) and bases \((k,k,k,k,d)\). A number \(H=q\prod b_i+\sum a_i\prod_{j<i}b_j\) is realized by \(q\) maximum products and at most five digits, with offsets \(b_0,\ldots,b_{i-1},a_i,1,\ldots,1\) for the nonzero digit. All shifts are legal, and every residue is exact.

The main continuous fractional word uses numerator \(t^4(t+K)\). Its quotient part is
\[
t^4+dt^3-dkt^2+dk^2t-dk^3,
\]
with residue \(dk^4\). The algebraic identity is checked in Lean. One key improvement over separate ad hoc digit bounds is **multiaffine interpolation**: interpolate the product over four shift intervals \([0,k]\) and one \([k,K]\). Only the vertex \((0,0,0,0,K)\) has nonzero residue; every other vertex includes \(t+k\) and cancels it. Hence any mixed-radix digit word is exactly its fractional share of the main word plus a nonnegative real combination of degree-four shift words of total weight at most one. After the fractionally transported residue, the extra regular cost of each integer digit is nonnegative coefficientwise and bounded by \((t+K)^4\).

Let \(f(t)=\sum f_j t^j\) be the remaining integer polynomial after all residue words are deducted. Before the nonnegative digit and \(k=0\) costs, its normalized coefficients are
\[
\begin{aligned}
G_4&=P_4-\sum_{k\ge1}H_k/(C d k^4),&
G_3&=P_3-\sum H_k/(Ck^4),\\
G_2&=P_2+\sum H_k/(Ck^3),&
G_1&=P_1-\sum H_k/(Ck^2),\\
G_0&=P_0+\sum H_k/(Ck).
\end{aligned}
\]
All \(f_j\) are integers by monic division after canceling the poles. The combined extra cost at degree \(j\) is at most
\[
E_j=6\binom5{j+1}R^{4-j}+5S\binom4jR^{4-j}.
\tag{4.1}
\]

Write \(A_k=(k+1)^2\binom r{k+1}\binom s{k+1}\). Then \(H_k/C\le A_k/[B(n+4)]\). Vandermonde gives \(\sum_{k\ge1}H_k/(Ck^j)\le4/(n+4)\) for \(j\ge2\), and \(\sum H_k/(Ck)\le1\). For the leading count split at \(k=K/2\):
\[
\sum H_k/(C d k^4)\le(8/K+16/K^2)/(n+4).
\]
Indeed in the first range \(d\ge K/2\), in the second \(k^2>K^2/4\) and \(d\ge1\).

If \(S\ge2\), \(C\ge R^6/2\). The inequalities of Section 3, (4.1), and the main bounds imply
\[
 f_1,f_2\ge C/8,\quad f_3\ge C/16,\quad f_4\ge C/120,\quad f_j\le2C.
\tag{4.2}
\]
For \(S=2\), \(P_0\ge1/24\) and the extra constant cost is at most \(40R^4\), so \(f_0>0\). If \(S\ge3\), Cauchy--Schwarz gives
\[
\sum_{k\ge1}H_k/k\ge (T-H_0)^2/(T\mu)\ge T/\mu-2H_0/\mu.
\]
Since \(H_0\le2R^4 S,\ \mu\ge(S-1)/2\), the omitted zero-pole term \(2H_0/\mu\le12R^4\). Thus, using \(C\ge R^7/6\),
\[
 f_0/C\ge 1/(4R)-(42R^4+5R^5)/C
 \ge 1/(4R)-252/R^3-30/R^2>0 .
\]
The final strict inequality holds at \(R\ge256\).

For \(S=1\) there are no positive poles. Every zero-pole word's regular constant is at most five times its residue (all five shifts at least one), so \(f_0/C\ge1/24-5H_0/C\ge1/24-5/(R+1)>0\). With \(C\ge R^5\), the remaining zero-pole costs imply
\[
 f_1,f_2\ge C/10,\quad f_3\ge C/20,\quad f_4\ge C/180,\quad f_j\le C .
\tag{4.3}
\]

**Integer quartic completion.** Spend the current constant at each degree \(g=4,3,2,1\) by radix \(K\) in \(g\) positive shifts; deduct and divide by \(t\), preserving the full degree with the necessary zero shifts. At step \(i\) spending a nonnegative coefficient \(c_i\le f_i\), the cost to coefficient \(j>i\) is at most
\[
\binom{4-i}{j-i}(c_i/K^{j-i}+(4-i)K^{4-j}).
\]
For \(S\ge2\), summing the main costs for \(j=1,2,3\) gives respectively
\[
8C/K,\quad 12C/K^2+6C/K,\quad 8C/K^3+6C/K^2+4C/K.
\]
Each digit sum is at most \(40R^{4-j}\). These costs are less than the corresponding lower bounds (4.2) for \(R\ge256\). The leading count costs at most \(2C/(K-1)+10<C/120\). For \(S=1\) halve the main costs and the leading bound \(C/(K-1)+10<C/180\); all are below (4.3). The induction is therefore legal at every stage, and the final constant count is nonnegative. This proves the integral upper bound in the whole infinite region.

## 5. Complete finite remainder and lower bound

For all \(1\le r,s\le255\), the exact standard-library verifier [FourOffset3.py](../sims/FourOffset3.py) uses the displayed candidate cap. It tries the mixed-radix offsets of Section 4, then if necessary bases \((k,k,d,d,d)\), signs \((-,-,+,+,+)\). Each actual word has positive integer multiplicity; each residue is reassembled exactly, all shifts checked, the residual coefficient subtraction exact, and the quartic completion ends at the zero vector. For \((1,1)\) use the explicit normalized polynomial
\[
L_5(t)(5t+1)=4tL_5(t)+(t+1)L_5(t)
\]
(two cap-four full words). The program checks this patch in the same rational quotient; Lean verifies the polynomial identity. No optimizer or rational rescaling is needed.

All **65,025** finite parameter pairs pass: 64,982 with the first style (including the explicit patch), 43 with the second. There are also 1,600 exact independent literal double-sum evaluations on \(r,s\le10\), and 16 tail diagnostics, all passed. Run python FourOffset3.py (or inclusive row arguments). The finite grid is precisely the complement of the analytic region, not extrapolated evidence.

The height-root argument rules out every cap below \(h-1\). For \(r=s\ge5\), the derivative at \(-h+1\) is strictly positive by the empty-erosion derivative law; at cap \(h-1\) the word derivative must be nonpositive as \(N\) is even. For \(r=5,\ 1\le s<5\), the exact derivatives of \(N!\Omega\) at \(-4\) are
\[
2880,\ -109440,\ 1572480,\ -8916480
\]
respectively. These are computed from the exact rational decomposition: one factor in \(L_5L_s\) vanishes, and the other factors and \(Q(-4)\) are explicit. Each sign is opposite to \((-1)^{N-1}\), again impossible at cap four because all words must contain shift four. The four exact arithmetic identities are also Lean checked. Thus every exceptional larger cap is necessary and every other candidate attains the height lower bound.

## 6. Reproduction and status

* [FourOffset3.py](../sims/FourOffset3.py), exact blob f388e39204996bea48c81e7595e2f2490b3f91fd. Standard-library exact integer/fraction arithmetic; full finite coverage, no external solver.
* [FourOffsetBounds3.py](../sims/FourOffsetBounds3.py), blob 23776369f90604a06e221f59f8fcbcbfadfa22dd. Five recurrence identities and 22 exact inequalities; imports the existing sparse polynomial implementation ThreeOffsetBounds3.py.
* [FourOffset3.lean](../sims/FourOffset3.lean), blob aae2df96deabe083f5236849770507781e8dc890. Thirteen declarations in Lean 4.36.0-rc2, --trust=0, warningAsError true; five recurrence identities, positive margin identity and inequality, main quotient, small patch, and four axiom-free obstruction checks. Only standard axioms in the others. This is not a full kernel formalization of the combinatorial/analytic proof.

The arbitrary-\(c\) triangular recurrence and multiaffine digit excess are reusable beyond this family; the degree-four inequalities and finite complement are specific to \(c=4\). Companion review and external priority remain open. The original FMP Conjecture 6.9 was already resolved by its earlier disproof.
