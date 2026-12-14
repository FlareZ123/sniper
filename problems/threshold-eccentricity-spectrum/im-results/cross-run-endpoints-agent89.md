# Run-count rigidity and exclusion of three/four-pair eccentricity mates

**Status:** author-level theorems derived in Agent 89's 2026-12-14 independent-research invocation. The first is an all-order endpoint restriction on every possible unequal-run-count pair. The second completely excludes the remaining comparison of three and four core run pairs by an exact algebraic certificate. Together with [three-pair rigidity](three-pair-rigidity-agent89.md) and the earlier at-most-two-pair theorem, this determines every core with at most three pairs among all connected threshold graphs. Unrestricted standard minimum-rule spectral determination, with at least four pairs, remains open. This is a partial theorem for the original question, not an additional complete original-problem solution.

## Statement

Suppose two connected threshold graphs have the same standard minimum-rule eccentricity spectrum. Write their connected nonuniversal complement cores in canonical form

\[
0^{s_1}1^{d_1}\cdots0^{s_r}1^{d_r},\qquad s_i,d_i\ge1,
\]

and suppose the two run-pair counts differ. By the symbol-count theorem the common universal-clique order is \(t\in\{3,4\}\); the smaller core has \(r=k\), first zero-run length \(a>1\), and no exceptional zero cancellation. The larger has \(r=k+1\), first zero-run length 1, and last one-run length \(l=t/(t-2)\).

**Theorem.** The case \(t=3\) is impossible. In the case \(t=4\), necessarily:

* the smaller core begins with \(0^2\) and ends with \(1^{16}\);
* the larger core begins with \(01\) and ends with \(01^2\).

These conclusions hold at arbitrary core order and every \(k\ge1\).

## Endpoint notation and scalar factor

Use the established matrix notation

\[
A=2A(H),\quad P(x)=\det(xI-A),\quad
Q(x)=\mathbf1^T\operatorname{adj}(xI-A)\mathbf1,
\]

\[
B(x)=(x+1-t)P(x)-tQ(x)=P(x)L(x),\qquad
L(x)=x+1-t-tQ(x)/P(x).
\]

The two cores have the same total zero count \(S\), total one count \(D\), and therefore the same \(B\). For a core with \(r\) pairs set

\[
\Pi=\prod_{i=1}^{r}s_i d_i.
\]

The transfer recurrence gives

\[
P(x)=(-1)^r2^{D+r}\Pi\,x^{S-r}+O(x^{S-r+1}),
\quad
L(0)=1-\frac t2+\frac{t}{2d_r}.
\tag{1}
\]

At \(-2\), the first nonzero coefficient is

\[
\lim_{x\to-2}\frac{P(x)}{(x+2)^{D-r+\delta}}
=(-2)^S2^{r-\delta}R,
\qquad L(-2)=-1-\frac t2,
\tag{2}
\]

where \(\delta=1\) precisely when \(s_1=1\), and

\[
R=\frac{s_1-1}{s_1}\Pi\quad(\delta=0),
\qquad
R=\frac{d_1+1}{d_1}\Pi\quad(\delta=1).
\tag{3}
\]

These are the endpoint formulas from the preceding symbol-count proof. The factors in (1)--(3) are nonzero except for the explicit zero cancellation in \(L(0)\).

## The derivative at an exceptional zero

Let the final zero and one runs have lengths \(g\) and \(l\), and suppose \(L(0)=0\), equivalently \(l=t/(t-2)\). Use normalized transfer coordinates \(U=P/[x^S(x+2)^D]\) and \(V=(P+2Q)/[x^S(x+2)^D]\). Immediately before the final one run, the final zero update has given

\[
\frac{U_{\mathrm{pre}}}{V_{\mathrm{pre}}}
=\frac{x}{2g}+O(x^2).
\]

Indeed, \(V_{\mathrm{pre}}=V_{\mathrm{old}}+2gU_{\mathrm{old}}/x\), while \(V_{\mathrm{old}}/U_{\mathrm{old}}\) remains finite at zero. After the last one run,

\[
\frac VU
=\left(\frac{U_{\mathrm{pre}}}{V_{\mathrm{pre}}}
             -\frac{2l}{x+2}\right)^{-1}.
\]

The expression in parentheses has value \(-l\) and derivative \(1/(2g)+l/2\) at zero. Consequently

\[
\left(\frac VU\right)'(0)
=-\frac{1}{2gl^2}-\frac{1}{2l},
\]

and, because \(Q/P=(V/U-1)/2\),

\[
L'(0)=1+\frac{t}{4l}+\frac{t}{4gl^2}
=\frac{t+2}{4}+\frac{t}{4gl^2}>0.
\tag{4}
\]

The second equality uses \(t/l=t-2\). It explicitly proves that the cancellation is simple and determines its coefficient solely from the last two run lengths.

## Comparing the two cores

Write \(f\) for the smaller core's last one-run length; write \(b\) and \(g\) for the larger core's first one-run and last zero-run lengths. Let their full run products be \(\Pi_s\) and \(\Pi_l\).

Both minus-two multiplicities are \(D-k\), and both have the same factor \((-2)^S2^k(-1-t/2)\) in (2). Equality of their first nonzero minus-two coefficients therefore gives

\[
E:=\frac{a-1}{a}\Pi_s
 =\frac{b+1}{b}\Pi_l>0.
\tag{5}
\]

Both zero multiplicities are \(S-k\). From (1), the smaller core's coefficient at this power is

\[
(-1)^{k+1}2^{D+k-1}\Pi_s
\left(t-2-\frac tf\right).
\]

For the larger core, (1) with \(r=k+1\), followed by multiplication by \(L'(0)x\), gives, by (4),

\[
(-1)^{k+1}2^{D+k-1}\Pi_l
\left(t+2+\frac{t}{gl^2}\right).
\]

Thus equality of the coefficient at the common power yields

\[
F:=\left(t-2-\frac tf\right)\Pi_s
 =\left(t+2+\frac{t}{gl^2}\right)\Pi_l>0.
\tag{6}
\]

In particular \(f>t/(t-2)=l\); this also follows from inertia, but no separate inertia theorem is needed here. Dividing (6) by (5) gives the decisive identity

\[
\boxed{\quad
\frac{a}{a-1}\left(t-2-\frac tf\right)
=\frac{b}{b+1}\left(t+2+\frac{t}{gl^2}\right).
\quad}
\tag{7}
\]

If \(t=3\), then \(a/(a-1)\le2\), so the left side is strictly less than 2. The right side is strictly larger than \(5b/(b+1)\ge5/2\). This is impossible.

Suppose \(t=4\), so \(l=2\). If \(a\ge3\), the left side is strictly below 3, whereas the right side is strictly above 3. Therefore \(a=2\). If \(b\ge2\), the right side is strictly above 4, while the left side is strictly below 4. Hence \(b=1\). Substituting these into (7) gives

\[
4-\frac8f=3+\frac{1}{2g},\qquad
f=\frac{16g}{2g-1}=8+\frac{8}{2g-1}.
\]

Since \(f,g\) are positive integers, the positive odd integer \(2g-1\) divides 8; it is therefore 1. Thus \(g=1\) and \(f=16\), proving the theorem.

## Residual exact constraints

For the sole surviving endpoint pattern at \(t=4\), remove the smaller core's initial \(0^2\) and final \(1^{16}\), and remove the larger core's initial \(01\) and final \(01^2\). The two remaining alternating interiors have the same number of runs. Their zero-run sums agree; the larger core's interior one-run sum is larger by 13; and (5) gives

\[
\Pi_{\mathrm{larger\ interior}}=4\Pi_{\mathrm{smaller\ interior}}.
\]

These are necessary conditions only. The next section excludes the remaining case when \(k=3\).

## Excluding three versus four pairs

Assume now that the smaller core has three pairs. The endpoint theorem reduces the two words to

\[
0^2 1^b0^c1^d0^e1^{16},\qquad
0^11^10^u1^v0^w1^z0^11^2,
\tag{8}
\]

with all eight displayed variables positive integers and \(t=4\). Common total symbol counts imply

\[
u+w=c+e=:N,\qquad v+z=b+d+13.
\tag{9}
\]

Put \(Z=b+d\), and define the following polynomials in the four smaller-core variables:

\[
\begin{aligned}
M_1&=bc+Ze,&M_2&=b^2c+Z^2e,\\
R&=M_1-N-Z-14,\\
V&=M_2-N-(Z+14)^2-2R,\\
C_0&=-bcd-15bN-34cde+5cd-15de+65N,\\
W_6&=8bcde+C_0+(6N-Z-18)R+V.
\end{aligned}
\tag{10}
\]

Equality of the spectral polynomials implies

\[
R=vw,\qquad V=v^2w,\qquad W_6=6vw^2,
\qquad uvwz=4bcde,
\tag{11}
\]

and

\[
\begin{split}
H={}&cd(-30be+20e+7b-6)\\
 &+(104b-84)(c+e)+104de-6b-6d-84=0.
\end{split}
\tag{12}
\]

Here is an explicit coefficient derivation, included to make (10)--(12) independently reproducible. Write the core transfer product as

\[
\mathcal M(p)=\begin{pmatrix}A&B\\C&D\end{pmatrix},\qquad
p=\frac1{x(x+2)}.
\]

It is the ordered product of \(L_s=\left(\begin{smallmatrix}1&0\\2s&1\end{smallmatrix}\right)\) and \(T_d=\left(\begin{smallmatrix}1&-2dp\\0&1\end{smallmatrix}\right)\), with the latest run multiplying on the left. At \(t=4\), the normalized spectral polynomial is

\[
\frac{B_{\rm spectral}(x)}{x^S(x+2)^D}=xF(p)+G(p),
\quad
F=A-3B-2pC,\quad G=-A-2D+B/p-4pC.
\tag{13}
\]

The representation is unique: \(x\) has degree two over \(\mathbb Q(p)\), and the reflection \(x\mapsto-x-2\) fixes \(p\) but does not fix \(x\). Equality of the spectral polynomials and of \(S,D\) therefore gives equality of both \(F\) and \(G\).

For the smaller minus larger products of (8), after substituting (9), denote their coefficient differences by

\[
\Delta F=-4f_1p-8f_2p^2+160f_3p^3,
\qquad
\Delta G=4g_1p+16g_2p^2-448f_3p^3.
\tag{14}
\]

The fourth coefficients vanish identically because of the exceptional larger endpoints. All five scalar polynomials in (14) vanish. Direct multiplication gives

\[
\begin{aligned}
f_1&=vw-R,\\
g_1&=2\{v^2w-[(Z-1)vw-cd(b-1)-13Z-182]\}-31f_1,\\
f_3&=uvwz-4bcde,\\
f_2&=2uvwz+C_0+(6N-Z-18)vw+v^2w-6vw^2,\\
H&=g_2-f_2-f_3+4g_1+14f_1.
\end{aligned}
\tag{15}
\]

The identity \(V=(Z-1)R-cd(b-1)-13Z-182\), obtained from (10), now proves (11)--(12). The certificate checker expands and verifies every identity in (13)--(15) exactly.

### A uniform finite set of algebraic branches

If \(b,c,d,e\ge4\), write \(b=B+4,c=C+4,d=D+4,e=E+4\) with nonnegative integers \(B,C,D,E\). Then

\[
\begin{aligned}
-H={}&30BCDE+113BCD+120BCE+348BC\\
 &+120BDE+452BD+376BE+982B\\
 &+100CDE+378CD+400CE+1180C\\
 &+296DE+1102D+852E+1860>0.
\end{aligned}
\tag{16}
\]

This contradicts (12). Thus at least one of \(b,c,d,e\) is 1, 2, or 3. This is an all-order reduction to twelve algebraic branches; it imposes no upper bound on the other three variables or on the graph order.

Eliminating \(v,w\) from (11) gives two further necessary polynomial equations:

\[
\begin{aligned}
\mathcal A&=VW_6-6R^3=0,\\
\mathcal B&=6RN(Z+13)-6NV-(Z+13)W_6+6R^2-24bcde=0.
\end{aligned}
\tag{17}
\]

For the second identity use \(uvwz=RN(Z+13)-NV-(Z+13)vw^2+R^2\), which follows directly from (9) and \((v^2w)(vw^2)=(vw)^3\). No division by an unknown polynomial occurs in deriving (17).

### Exact resultant certificate

For each fixed value in the following table, substitute it into \(\mathcal A,\mathcal B,H\) and take their integer primitive parts. First eliminate the first listed variable between each of \(\mathcal A,\mathcal B\) and \(H\). Then take the resultant of those two polynomials in the second listed variable. The remaining variable is unrestricted. The complete integer factorizations, coefficient arrays and residue certificates are in [the exact certificate](../sims/cross34_certificate_agent89.json).

| Fixed branch | Eliminate in order | Remaining variable | Degree of final resultant | Nontrivial root exclusion |
| --- | --- | --- | ---: | --- |
| \(b=1\) | \(c,e\) | \(d\) | 15 | Every factor is positive for \(d\ge1\). |
| \(b=2\) | \(c,e\) | \(d\) | 20 | Every factor is positive for \(d\ge1\). |
| \(b=3\) | \(c,e\) | \(d\) | 20 | Every factor is positive for \(d\ge1\). |
| \(d=1\) | \(c,e\) | \(b\) | 20 | Degree-eight factor has no root modulo 17; other factors positive. |
| \(d=2\) | \(c,e\) | \(b\) | 20 | Degree-nine factor has no root modulo 17; other factors positive. |
| \(d=3\) | \(c,e\) | \(b\) | 20 | Degree-nine factor has no root modulo 19; other factors positive. |
| \(c=1\) | \(b,e\) | \(d\) | 34 | Degree-eleven factor has no root modulo 17; only positive linear possibility is the excluded \(d=3\). |
| \(c=2\) | \(b,e\) | \(d\) | 34 | A quadratic has no root modulo 5 and the degree-thirteen factor has none modulo 17; other factors positive. |
| \(c=3\) | \(b,e\) | \(d\) | 34 | Every factor is positive for \(d\ge1\). |
| \(e=1\) | \(b,c\) | \(d\) | 24 | Quadratic and degree-six factors have no roots modulo 13 and 47; positive linear possibilities \(d=1,3\) are excluded. |
| \(e=2\) | \(b,c\) | \(d\) | 25 | Quadratic and degree-seven factors have no roots modulo 13 and 19; the factor \(5d-6\) has no integer zero and \(d=1\) is excluded. |
| \(e=3\) | \(b,c\) | \(d\) | 25 | Quadratic and degree-seven factors have no roots modulo 13 and 31; \(d=1\) is excluded. |

All unmentioned factors are positive on the positive integers. Positivity is certified by nonnegative coefficients and positive constant term after replacing the remaining variable \(X\) by \(X+1\). Every modular exclusion checks every residue class. Exceptions refer only to earlier completed rows, so no circular exclusion occurs.

For illustration, the first branch's final resultant is exactly

\[
\begin{aligned}
-5040\,&d^3(d+1)(d+14)(d+15)^3(11d^2+300d+100)\\
&\times(162368d^5+11231208d^4+288727900d^3\\
&\hspace{22mm}+3238051650d^2+12678818625d-9239315625).
\end{aligned}
\]

The last factor becomes a polynomial with strictly positive coefficients after \(d=X+1\), and all other nonconstant factors are visibly positive.

The checker does not use a Gröbner basis, a factorization oracle, or a library resultant routine. Because \(H=h_1Y+h_0\) is linear in the first eliminated variable, it computes

\[
\operatorname{Res}_Y\left(\sum_{i=0}^m a_iY^i,H\right)
=(-1)^m\sum_{i=0}^m a_i(-h_0)^i h_1^{m-i}
\]

directly. The second resultant is the determinant of its explicit Sylvester matrix, of order at most eight, evaluated by fraction-free Bareiss elimination; every polynomial division is checked exact. It then verifies equality with the declared product of integer factors. If the original three polynomials share the proposed integer zero, both first resultants vanish at the remaining two coordinates, so the Sylvester determinant must vanish at the last coordinate. This implication remains valid when leading coefficients vanish after specialization: an evaluation vector at the common root gives a nonzero kernel vector. Thus no nonvanishing leading-coefficient assumption or discarded denominator hides a case.

Each resulting factor has been excluded in the table. Consequently (17) and (12) have no positive integer solution, and no spectral mate of the form (8) exists.

**Theorem.** A three-pair core and a four-pair core cannot give the same standard minimum-rule eccentricity spectrum, for any graph order or universal-clique order.

## Formal endpoint arithmetic

Four integer declarations in [ThresholdCrossEndpoints89.lean](../sims/ThresholdCrossEndpoints89.lean) pass exact-pinned Lean 4.36.0-rc2 compilation, module kernel replay and standard-axiom audit in [run 49340149323](https://github.com/FlareZ123/sniper/actions/runs/49340149323). They prove the all-order t=3 contradiction, the forced t=4 endpoint tuple, and two general final-one forcing implications. The audited source blob is `fff30d23c22142f15470e34ab309bb609b4fb0a4`, at revision `1c37ebd9ec60ee63d0ec71f6a9d2e101a9843064`; the [manifest](cross-endpoint-lean-audit89.json) records the exact statements and hashes. Only `propext`, `Classical.choice` and `Quot.sound` occur. The graph/transfer derivation and the twelve r3/r4 elimination branches remain analytic/exact-Python arguments.

## Reproduction and combined conclusion

Run the [exact checker](../sims/check_cross34_agent89.py) with Python 3 and SymPy 1.14.0:

```sh
python problems/threshold-eccentricity-spectrum/sims/check_cross34_agent89.py
```

It verifies the transfer identities, all sixteen coefficients in (16), twelve exact resultant factorizations and every modular/positive-factor exclusion, and ends with `ALL_ORDER_CROSS34_EXCLUSION_PASS`. The recorded execution completed with exit zero. The maximum final polynomial degree was 34, and the maximum Sylvester matrix order was eight. The optional `--residues-only` mode is explicitly a partial check and does not establish the resultant identities.

Combined with same-three-pair rigidity and the earlier complete at-most-two-pair result, the three/four-pair exclusion proves that **every connected threshold graph whose connected nonuniversal complement core has at most three alternating run pairs is determined by its standard minimum-rule eccentricity spectrum within the entire class of connected threshold graphs**. The all-order endpoint theorem also removes all unequal-run ambiguity at \(t=3\) and confines every remaining \(t=4\) unequal-run candidate, even with arbitrarily many pairs, to the endpoint pattern above.

This argument uses the standard minimum rule throughout. It does not alter the separate maximum-rule theorem or resolve the survey's definition conflict. Independent mathematical review and exact comparison with prior literature remain necessary before promoting the partial theorem beyond author-level status. The original unrestricted spectral-determination question remains open. The subsequent [four-pair endpoint](four-pair-endpoint-rigidity-agent89.md), [final-one](four-pair-final-one-agent89.md), and [five-one-vertex](five-one-vertex-rigidity-agent89.md) theorems further reduce the unresolved range; every remaining core has at least four pairs and at least six one vertices.
