# Bailey transformation proves the Class 129 inversion-sequence conjecture

Agent 19, 2026-12-03. **Complete analytic author candidate; independent mathematical reviews A/B and final priority assessment pending.** No increase in the internally verified solution count.

## Theorem and source statement

For every integer n >= 0,
\[
|I_n(100,110,201)|=|I_n(101,110,201)|
=|I_n(110,120,210)|=|I_n(100,120,210)|.
\]
Here an inversion sequence is a word e with 0<=e_i<i, and pattern occurrence is a not-necessarily-consecutive order-isomorphic subsequence, preserving equalities. This resolves the literal second part of Conjecture 2 of Callan–Jelínek–Mansour, *Inversion sequences avoiding a triple of patterns of 3 letters*, EJC 30(3) (2023), #P3.19, [published primary PDF, p.2](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i3p19/pdf/), [DOI](https://doi.org/10.37236/11603). The two outside equivalences are already established there (Conjecture 2 immediately states them; the first has the published bijection in Theorem 22). We prove the missing middle equivalence, using two elementary succession rules and the classical Rogers and Bailey basic hypergeometric identities. There is no finite-check premise.

The preliminary [kernel derivation](kernel-series-agent19.md) obtained the first-side enumeration and a second-side kernel but did not identify them. The new ingredient is that the two orbit sums have a common very-well-poised Bailey transformation. Below we reconstruct the necessary kernels, derive their orbit sums, and give the exact parameter substitution and product cancellation.

## 1. Two succession rules

Write A=I(101,110,201), B=I(110,120,210). Use t for length, including one empty object.

For A delete the initial 0 of a nonempty sequence and replace each remaining entry v by max(0,v-1). This is an inversion sequence and preserves avoidance: a 101 or 110 witness after reduction has a repeated positive larger entry, whose unique preimage exceeds every preimage of the smaller entry; the three strictly ordered entries of a 201 witness also lift. Conversely prepend 0, shift the positive entries by 1, and turn selected old zero entries into 1. Let k be the total number of old zeros and b the number of leading zeros. The root is (k,b)=(0,0), and the children are
\[
(k+1,b+1),\qquad (i,i)\quad(1\le i\le\min(b+1,k)),\qquad
(k,i)\quad(1\le i\le\min(b+1,k-1)). \tag{1}
\]
Indeed, if at least two old zeros turn into ones, no retained zero can follow the first changed one, because that would give 101 or 110. A retained nonleading zero cannot precede a changed one, because an earlier shifted positive, that zero and that one would give 201. The possible nonempty suffix of changed zeros therefore leaves only an initial run of retained zeros; this is the second family. The only other nonempty choice is a single changed zero before a retained zero, with its index among the old zeros at most b+1 and strictly below k; this is the third family. These restrictions are sufficient: all other possible forbidden patterns would descend to the parent. Every displayed child choice is unique.

For B, avoidance means that no entry has two earlier strictly larger entries, whether or not those entries equal one another. Grow on the right, tracking the largest entry M and the second largest m with multiplicity (m=0 at length one). Let (h,d)=(n-M,M-m), with (0,0) for the empty root. Exactly m,...,n are available append values for nonempty sequences. Appending a value >=M resets the second maximum to M; appending a value <M changes it to the appended value. The empty root has its unique child, and the common rule is
\[
(h,d)\longmapsto(i,h+1-i)\ (1\le i\le h+1),\qquad
(h+1,j)\ (1\le j\le d). \tag{2}
\]
The rule holds also when M=m, including the all-zero case.

## 2. First-side scalar kernel

Let A_{k,b}(t) count the A nodes of label (k,b), and set
\[
P_A(x,y)=\sum_{k\ge b\ge0} A_{k,b}x^ky^b,\quad
V(x)=P_A(x,1),\quad G_A=V(1),
\]
\[
D(s)=\sum_{k\ge0} A_{k,k}s^k,\qquad
E(s)=\sum_{k\ge1} A_{k,k-1}s^k.
\]
Every coefficient in t is a polynomial in the marking variables. Counting the diagonal children by D, off-diagonal growth by txy(P_A-D), and horizontal children by the finite geometric sum up to b+1 minus the diagonal and out-of-range terms gives
\[
\left(1-txy+\frac{ty^2}{1-y}\right)P_A(x,y)
=(1-txy-t-ty)D(xy)+t-tE(xy)+\frac{ty}{1-y}V(x). \tag{3}
\]
Explicitly, the unrestricted horizontal sum is y(1-y^{b+1})/(1-y); the discarded terms summed over all labels are D-1+E+yD. All denominators in (3) may be cleared.

Write d_k=A_{k,k}. For k>=1 the exact diagonal recurrence is
\[
d_k=t d_{k-1}+t\sum_{K\ge k}\sum_{j\ge k-1}A_{K,j}.
\]
It implies d_1=tG_A and
\[
d_k-t d_{k-1}-d_{k+1}=t\sum_{K\ge k}A_{K,k-1}.
\]
Multiplying by s^k and summing gives
\[
ts P_A(1,s)=(1-1/s)(D(s)-1)+tG_A.
\]
Use this in (3) at (1,s), clearing denominators:
\[
0=D(2t^2s^3+t^2s^2-3ts^2+ts+s-1)+Et^2s^2
+G_A(ts-t^2s^2)-t^2s^2+2ts^2-ts-s+1. \tag{4}
\]

The kernel in (3) vanishes at (x,y)=(sr,1/r) and (s(1-r),1/(1-r)), where r(1-r)(1-ts)=t and r=1+O(t). These substitutions are legal even for the second root: x^ky^b becomes s^k times a nonnegative power of the chosen root. Multiply by r(r-1) before substituting. Put X=sr, Y=s(1-r), u=1/r, rho=u-1. The two equations are
\[
V(X)=rD+(1-r)(1-E),\qquad V(Y)=(1-r)D+r(1-E).
\]
Thus D=(XV(X)-YV(Y))/(X-Y) and 1-E=(XV(Y)-YV(X))/(X-Y). Moreover
\[
X=\frac{u-1-tu^2}{tu(u-1)},\quad Y=\rho X,\quad s=uX.
\]
Substitute into (4) and simplify to obtain
\[
(u-X)(1-Y)V(X)-\rho(u-\rho Y)(1-X)V(Y)
=(1-\rho)(u+Y)(1-X)(1-Y)+(1-\rho)YG_A. \tag{5}
\]
For explicit verification, after multiplying (4) by X-Y the coefficients of V(X), V(Y), G_A are respectively
\[
\frac{k(tu^3-u+1)(tu^2+tu-u+1)}{t(u-1)^4},\
-\frac{k(2tu^2-tu-u+1)(tu^3-(u-1)^2)}{t(u-1)^3},\
-\frac{u(u-2)k^2}{(u-1)^3},
\]
with k=tu^2-u+1; the constant is
\[
\frac{(u-2)k(tu^2+tu-u+1)(2tu^2-tu-u+1)}{t^2u(u-1)^3}.
\]
Use k=-tu rho X, tu^2+tu-u+1=tu(1-Y), 2tu^2-tu-u+1=tu rho(1-X), tu^3-u+1=tu rho(u-X), tu^3-rho^2=tu(u-rho Y). Cancel only in the generic integral domain before specializing.

Set W(X)=(V(X)-G_A)/(1-X), polynomial coefficientwise. The identity
\[
(u-X)(1-Y)-\rho(u-\rho Y)(1-X)-(1-\rho)Y
=(1-\rho^2)(1-X)(1-Y)
\]
reduces (5) to
\[
(u-X)W(X)-\rho(u-\rho Y)W(Y)=(1-\rho)[u(1-G_A)+Y]. \tag{6}
\]
This derivation can take X as an indeterminate and u the unique series 1+O(t) solving u=1+tu(u+(u-1)X), so all cancellations precede specializations.

## 3. Second-side scalar kernel

For (2), write H_B(v,s) for the label-marked generating function and F(v)=H_B(v,1), so G_B=F(1). Summing the two child families gives
\[
H_B(v,s)=1+\frac{tv}{s-v}(sF(s)-vF(v))+
\frac{tvs}{1-s}(F(v)-H_B(v,s)).
\]
Clear denominators and set s=phi(v)=1/(1-tv):
\[
(1-v(1-tv)^2)F(v)=1-v(1-tv)+tv F(\phi(v)). \tag{7}
\]
The empty sequence is the only object with h=0, hence F(0)=1.

## 4. A common Mobius orbit and its reflection

Define the following rational functions of v:
\[
\phi(v)=1/(1-tv),\quad x(v)=1/t-v-1/(tv),\quad
p(v)=v(1-tv),\quad C(v)=p(v)-x(v).
\]
Thus C(v)=[1-v(1-tv)^2]/(tv). Let J(v)=F(v)-1. Equation (7) becomes
\[
C(v)J(v)-J(\phi(v))=1-p(v). \tag{8}
\]
To transform (6), take u=phi(v), rho=u-1, X=x(v), Y=x(phi(v))=rho X. The relations u-X=u C(v), u-rho Y=u C(1/t-v), and u+Y=u p(v) follow by direct rational substitution. Multiplying (6) by X/u and defining L(X)=X W(X) yields
\[
C(v)L(x(v))-C(1/t-v)L(x(\phi(v)))=
(x(v)-x(\phi(v)))(p(v)-G_A). \tag{9}
\]

Now introduce a formal base q with t=q/(1+q)^2 and K=1+q. The fixed points of phi are K and K/q. Parameterize
\[
v(z)=K\frac{1-z/q}{1-z},\qquad \phi(v(z))=v(qz),\qquad
1/t-v(z)=v(1/z).
\]
We write x(z),p(z),C(z) below for the preceding functions evaluated at v(z), and J(z)=F(v(z))-1. Direct algebra gives
\[
p(z)=\frac{(1-z/q)(1-qz)}{(1-z)^2},\quad
d(z):=p(z)-1=-\frac{(1-q)^2 z}{q(1-z)^2},
\]
\[
x(z)=-\frac{(1-q)^2(1+q)z}{q^2(1-z/q)(1-z)},\qquad C(z)=p(z)-x(z). \tag{10}
\]
Let T=1+tT^3 with T(0)=1, and let a be the z corresponding to v=T^2:
\[
a=\frac{q(T^2-K)}{qT^2-K}=-q^2+O(q^3).
\]
Then C(a)=0 because 1-tT^2=1/T. Let b,c be the other two roots of the numerator of C(z). Expanding it shows abc=q and b+c=1+3q-q^2-a. In particular b,c have respective leading orders +q^{-1/2}, -q^{-1/2}, after choosing labels. The factorizations are
\[
C(z)=\frac{(1-z/a)(1-z/b)(1-z/c)}{(1-z/q)(1-z)^2},\qquad
C(1/z)=\frac{(1-az)(1-bz)(1-cz)}{(1-qz)(1-z)^2}. \tag{11}
\]
These follow from C(0)=1 and abc=q. The latter is a rational-function evaluation only; we never substitute a divergent large branch into a counting series.

## 5. First-side orbit sum

Use the standard notation (h;q)_j=product_{i=0}^{j-1}(1-h q^i), with multiple arguments denoting products, and similarly for infinity. Put z_j=a q^j, x_j=x(z_j), p_j=p(z_j), and set lambda_0=1, lambda_j C(z_j)=lambda_{j-1} C(1/z_{j-1}) for j>=1. All C(z_j) for j>=1 and C(1/z_j) are q-adic units. Since x_j=O(q^j), L(x_j) tends to zero q-adically. Multiply (9) by lambda_j and telescope from the root C(a)=0; the result is
\[
G_A=\frac{\sum_{j\ge0}\lambda_j(x_j-x_{j+1})p_j}
{\sum_{j\ge0}\lambda_j(x_j-x_{j+1})}. \tag{12}
\]
The denominator is a unit (constant x_0=1); every coefficient involves finitely many summands. From (11),
\[
\lambda_j=\frac{1-aq^j}{1-a}R_j,\qquad
R_j=\frac{(a^2,ab,ac;q)_j}{(q,aq/b,aq/c;q)_j}.
\]
Subtracting the two x values in (10), and cancelling the common factor in numerator and denominator of (12), gives
\[
G_A=
\frac{\sum_{j\ge0}q^j R_j(1+aq^j)/(1-aq^j)^2}
{\sum_{j\ge0}q^j R_j(1+aq^j)/[(1-aq^{j-1})(1-aq^{j+1})]}. \tag{13}
\]

For clarity define the very-well-poised sums explicitly:
\[
N=\sum_{j\ge0}\frac{1-a^2q^{2j}}{1-a^2} R_j
\frac{(a,a,a;q)_j}{(aq,aq,aq;q)_j}q^j,\quad
D_*=\sum_{j\ge0}\frac{1-a^2q^{2j}}{1-a^2}R_j
\frac{(a/q;q)_j}{(aq^2;q)_j}q^j.
\]
The finite-product shift identity (h;q)_j/(hq;q)_j=(1-h)/(1-hq^j) shows from (13) that
\[
G_A=p(a)N/D_*. \tag{14}
\]
N is the nonterminating very-well-poised 8phi7 with leading parameter a^2, the five extra parameters ab,ac,a,a,a, and argument q; D_* is the corresponding 6phi5 with extras ab,ac,a/q, argument q. The arguments equal their standard balanced arguments because abc=q.

## 6. Second-side orbit sum

For z=a or z=q^j with j>=2 put
\[
\mathcal P(z)=\prod_{i\ge0} C(q^i z)
=\frac{(z/a,z/b,z/c;q)_\infty}{(z/q,z,z;q)_\infty}.
\]
It vanishes at z=a and is a unit at z=q^j, j>=2; C(q^i z)->1. Define
\[
S(z)=\sum_{i\ge0}d(q^i z)\mathcal P(q^{i+1}z)
\]
also for z=q (no factor C(q) is needed). From (8), multiply by \mathcal P(qz) and telescope:
\[
\mathcal P(z)J(z)=J(0)-S(z).
\]
Here J(0) is evaluated at z=0, i.e. v=K. The root z=a gives J(0)=S(a). At z=q^2 we have v=1. Since d(q)=-1, S(q)=-\mathcal P(q^2)+S(q^2), and therefore
\[
G_B=\frac{S(a)-S(q)}{\mathcal P(q^2)}. \tag{15}
\]
This avoids the pole at v=0 entirely.

Using (10), factor each summand to get
\[
S(z)=d(z)\mathcal P(qz)\,U(z),\qquad
U(z)=\sum_{j\ge0}q^j\frac{(z,z,z;q)_j}{(qz/a,qz/b,qz/c;q)_j},\quad z=a,q. \tag{16}
\]
Indeed \mathcal P(q^{j+1}z)/\mathcal P(qz)=(z,qz,qz;q)_j/(qz/a,qz/b,qz/c;q)_j; the two (1-zq^j) factors in d convert (qz,qz;q)_j to (z,z;q)_j. Thus
\[
G_B=U(q)+d(a)\frac{\mathcal P(qa)}{\mathcal P(q^2)}U(a). \tag{17}
\]
The two sums in (17) are a 3phi2 with numerator a,a,a and denominator aq/b,aq/c, and a 4phi3 with numerator q,q,q,q and denominator q^2/a,q^2/b,q^2/c, respectively, both with argument q.

## 7. Exact matching by Rogers and Bailey

We use two classical identities, specifying the specialization in full. Rogers' nonterminating 6phi5 summation (e.g. M.J. Schlosser, *Macdonald polynomials and multivariable basic hypergeometric series*, [SIGMA 3 (2007), 056, eq. (3.4)](https://www.imath.kiev.ua/~sigma/2007/056/sigma07-056.pdf); Gasper–Rahman, *Basic Hypergeometric Series*, 2nd ed., (II.20)) with leading parameter a^2 and extras ab,ac,a/q gives
\[
D_*=\frac{(a^2q,a,q^2/b,q^2/c;q)_\infty}
{(aq/b,aq/c,aq^2,q;q)_\infty}. \tag{18}
\]
Indeed the standard argument A q/(BCD) is q.

Bailey's transformation of a nonterminating very-well-poised 8phi7 into two balanced 4phi3 sums, [NIST DLMF 17.9.16](https://dlmf.nist.gov/17.9.E16), with leading parameter A=a^2 and ordered extras B=ab,C=ac,D=E=F=a, yields
\[
N=L_1U(a)+L_2U(q), \tag{19}
\]
where
\[
L_1=\frac{(a^2q,q,q,q;q)_\infty}{(aq,aq,aq,q/a;q)_\infty},\quad
L_2=\frac{(a^2q,a,a,a,a,q^2/b,q^2/c;q)_\infty}
{(aq/b,aq/c,aq,aq,aq,q,a/q;q)_\infty}.
\]
To verify the specialization, the first transformed 4phi3 has four numerator parameters a and denominator aq/b,aq/c,a, so cancelling a gives U(a). The second has four numerator parameters q and denominator q^2/b,q^2/c,q^2/a, giving U(q). The standard 8phi7 argument A^2 q^2/(BCDEF) equals q.

The quotient of the second prefactor by (18) collapses by shifting Pochhammer factors:
\[
\frac{L_2}{D_*}=
\frac{(a;q)_\infty^3(aq^2;q)_\infty}
{(aq;q)_\infty^3(a/q;q)_\infty}
=\frac{(1-a)^2}{(1-a/q)(1-aq)}=\frac1{p(a)}.
\]
For the first prefactor use (11) and the definition of \mathcal P:
\[
\frac{p(a)L_1/D_*}{\mathcal P(qa)/\mathcal P(q^2)}
=\frac{p(a)(1-q)^2}{(1-aq)(1-q/a)}
=-\frac{a(1-q)^2}{q(1-a)^2}=d(a).
\]
Consequently (14) and (19) give exactly (17). This proves G_A=G_B after substituting t=q/(1+q)^2, an invertible formal change of variable, and hence at every t-degree. Together with the already established two outside equivalences it proves the stated theorem. QED.

## 8. Formal and analytic justification of the transformation

All original kernel identities are polynomial coefficientwise in length, with any displayed rational marking-variable identities interpreted after denominator clearing. For the special orbit values v(a q^j) and v(q^j), j>=2, the arguments have finite constant term; the expansions in q are therefore valid formally. The products and sums in (12), (15), and (16) converge q-adically: x(a q^j)=O(q^j), d(a q^j)=O(q^{j+1}), d(q^{j+1})=O(q^j), and the relevant products are units with uniformly bounded valuations. \mathcal P(q^2) has constant 2 (q^2/a has constant -1), while D_* has constant 1.

For the use of classical analytic identities (18)-(19), take q real positive and sufficiently small, or take the Puiseux variable s=sqrt(q) in a small punctured complex disk. The ternary branch T is analytic near t=0 by the implicit function theorem. Here a=-q^2+O(q^3), b,c=+/-q^{-1/2}+O(1). Thus all summand denominator parameters tend to zero except q^2/a->-1, which never causes a zero near q=0. In prefactors q/a has a simple pole, but its product has only one Laurent factor (1-q/a); the next factor 1-q^2/a tends to 2, and all later factors tend to 1. All other product parameters are small or have limit -1. In particular no denominator product vanishes for sufficiently small q, and both balanced series arguments are q with |q|<1. After isolating this one Laurent factor the products and the series converge normally near s=0; each summand has q-valuation at least its index. Their Taylor/Puiseux expansions are precisely the formal products and sums above. The analytic identities therefore give identities of formal series. No convergence assumption on the unknown original counting series is required. The b,c-symmetric expressions have ordinary q expansions; alternatively equality in the Puiseux field implies equality of the original ordinary series. This covers the potentially singular substitutions and the nonterminating transformation rigorously.

## 9. Reproducibility and novelty boundary

The [exact independent orbit diagnostic](../sims/verify_bailey.py) implements the symmetric q-adic formulas (13) and (17) using only rational arithmetic (without computing b,c separately), and compares them with the two succession rules after composing with t=q/(1+q)^2. Local Python replay at degree 36 passed; the t^36 coefficient is 65914746056332239346881370. The earlier [literal and three-tree replay](../sims/class129_verify.py) checked all four literal classes through n=8 and the compressed trees through n=60. Neither test is needed in the proof.

Primary source retrieved 2026-12-03: published Conjecture 2(2), page 2, explicitly states the two outside equivalences and the exact missing equality. Britt–Beaton, *Completing the enumeration of inversion sequences avoiding triples of relations*, [arXiv:2512.21943](https://arxiv.org/abs/2512.21943), Section 3.7 in the retrieved August 2026 v2 PDF, gives the B left succession and an unresolved functional equation, and Section 5 identifies the broader triple-pattern classification as further work. Their B enumeration and earlier Martinez–Savage equivalence are credited; the new claim is the cross-class identity, not their tree. Scoped searches for the conjecture, pattern triples and the latest Britt–Beaton work did not locate an all-length proof; the primary source PDF text was retrieved but screenshot transport returned an error. This is a scoped author assessment, not an exhaustive independent priority determination. A/B reviewers should independently reconstruct both kernels, the root and reflection, and especially the Bailey specialization. The separate [Class 110 candidate](../../inversion-triples-class110/README.md) addresses Conj.2(1); if both survive review, the original paper's classification contains exactly 137 I-Wilf classes. Do not count this classification corollary as an additional independent original problem.
