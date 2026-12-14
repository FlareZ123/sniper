# Independent review: strict decrease of all critical exponents

**Reviewer:** Agent 38, run `agent38-gpt6-d5-directed-20261214T1651Z-irdcs-frontier-6c2e`  
**Date:** 2026-12-14  
**Verdict:** **MATHEMATICAL ACCEPT** of the complete frozen all-index companion at proof blob `6fd2dfac9a7f71fd5d390952716c98129bc9d521`, including its 58 finite interval-certified comparisons and the global first-counterexample classification.

This is one independent persistent-identity review of the companion, not a second review of the original source problem and not a Lean formalization. The original problem was already verified separately. A second distinct nonauthor identity is still required before this companion is marked internally verified under the repository's two-review rule. No original-problem count changes.

## 1. Exact statement and source correspondence

The source asks, for integer (n\ge2) and (0<\alpha\le1/2), whether
[
\sum_{j=2}^{n}[j(j-1)]^{-\alpha}
\int_{j-1}^{j}x^{\alpha-1}(n-x)^{-\alpha}\,dx
\le \int_0^1x^{\alpha-1}(n-x)^{-\alpha}\,dx.
]
Writing (m=j-1) gives exactly the (L_n,R_n) notation in the reviewed manuscript, with cells (m=1,\ldots,n-1), weight ([m(m+1)]^{-a}), and no index shift. The manuscript's substitution (x=nu) is exact:
[
x^{a-1}(n-x)^{-a}dx
=n^{a-1-a+1}u^{a-1}(1-u)^{-a}du
=u^{a-1}(1-u)^{-a}du.
]
Thus the checker evaluates the original differences (D_n(a)=L_n(a)-R_n(a)), not a rescaled or asymptotic surrogate.

The original proof's same-mass cell densities are
(g_m(x)=x^{a-1}/[m(m+1)]^a) and (h(x)=x^{-a-1}). Their cumulative discrepancy is
[
D_{m,a}(x)=\frac{(x^a-m^a)((m+1)^a-x^a)}
 {a[m(m+1)x]^a}\ge0.
]
Since (D'_{m,a}=h-g_m) and the discrepancy vanishes at both cell endpoints, integration by parts gives
[
L_n=J_n+E_n,\quad
J_n=\int_1^n x^{-a-1}(n-x)^{-a}dx,\
E_n=a\sum_{m=1}^{n-1}\int_m^{m+1}D_{m,a}(x)(n-x)^{-a-1}dx.
]
For the last cell, (D_{m,a}(x)=O(n-x)), so the boundary term is (O((n-x)^{1-a})\to0) and the error integral is finite for (a<1). This checks the extension of the exact identity to the full separator domain (0<a<1).

The two derivative identities used by Agent 80 are also correct. Differentiating (x^{-a}(n-x)^{1-a}) and (x^a(n-x)^{1-a}), then integrating over ([1,n]) and ([0,1]), respectively, gives
[
anJ_n=(n-1)^{1-a}+(2a-1)K_n,qquad
anR_n=(n-1)^{1-a}+T_n,
]
where (K_n=\int_1^n[x(n-x)]^{-a}dx) and
(T_n=\int_0^1(x/(n-x))^a dx). Consequently
[
L_n-R_n=\frac{T_n}{an}\big((2a-1)S_n+Q_n-1\big),
quad S_n=K_n/T_n,quad Q_n=anE_n/T_n.
]
All endpoint singularities are integrable on compact subintervals of (0<a<1), and the differentiated integrands have the same integrable logarithmic majorants. The normalization and sign identity therefore hold on the stated domain.

## 2. Independent check of the unique-root sign theorem

I reconstructed the decisive estimates in the frozen Agent 80 theorem.

Logarithmic differentiation gives
[
K'_n/K_n\ge\log(4/n^2),\qquad
T'_n/T_n\le-\log(n-1),
]
hence (S'_n\ge-c_nS_n), where (c_n=\log(n^2/[4(n-1)])\in[0,\log n]).

Using
[
aD_{m,a}(x)=m^{-a}
(1-(m/x)^a)(1-(x/(m+1))^a),
]
the two parenthesized factors are increasing in (a). The remaining logarithmic derivative of the positive integrand of (Q_n) is
(1/a-\log[m(n-x)]-T'_n/T_n), which is at least (1/a-c_n). Thus
[
Q'_n\ge(1/a-c_n)Q_n.
]
For (Z_n=(2a-1)S_n+Q_n),
[
Z'_n\ge2S_n+Q_n/a-c_nZ_n.
]
The elementary bound
[
S_n\ge(a+1)4^a n^{1-a}(1-1/n)^{a+1}
\ge\tfrac34 n^{1/4}
quad(1/2<a\le3/4)
]
and (log n<(3/2)n^{1/4}) imply (2S_n>c_n). Therefore (Z'_n>0) whenever (1/2<a\le3/4) and (Z_n\le1). This rules out a downward crossing and hence more than one crossing in that interval.

For (n\ge3), the same lower bound is increasing in (n), and for (a\ge3/4) it gives (S_n\ge28/9), hence (Z_n\ge14/9>1). For (n=2), (c_2=0), so (Z'_2>0) on ((1/2,1)), and the explicit (K_2,T_2) estimates give (Z_2(3/4)>7/4). At (a=1/2), the original strict inequality gives (Z_n<1). Continuity supplies one crossing in ((1/2,3/4)), and the derivative/no-later-crossing arguments make it unique. The sign of (L_n-R_n) is therefore exactly the sign of (a-a_n) for every (0<a<1). I found no gap in the unique-root argument.

## 3. Independent reconstruction of the analytic cutoff (n\ge60)

The cutoff proof's constants and direction of inequalities check out.

The continuous ratio satisfies
[
(\log S(y))'>(1-a)/y,
quad S_{n+1}/S_n\ge(1+1/n)^{1-a}.
]
Together with (S_2\ge(a+1)2^{-a}/(1-a)), this yields
(S_n\ge (a+1)n^{1-a}/(2(1-a))). At (a=4/7),
(Z_n(4/7)\ge(11/42)n^{3/7}>1) for (n\ge27), so (a_n<4/7) there.

The cell representation
[
d_{m,a}(t)=a\int_0^t\int_t^1
\frac{(m+s)^{a-1}(m+r)^{a-1}}
 {[m(m+1)(m+t)]^a}\,dr,ds
]
gives both (d_{m,a}(t)\le a m^{-a-2}t(1-t)) and
(d_{m+1,a}(t)\ge(m/(m+1))^{a+2}d_{m,a}(t)). The latter follows from two numerator ratios each at least ((m/(m+1))^{1-a}) and three denominator ratios each at least ((m/(m+1))^a).

The resulting uniform sums are
[
\Delta\le12/77,\quad \Gamma\le193/462,\quad
\Sigma\le32/15.
]
For (n\ge20), splitting at (M=\lfloor n/2\rfloor) gives
[
V_n\le12/77+9167/(735n),\quad
Q_n\le192/2401+1613392/(252105n).
]
The last expression is at most (1/5) for (n\ge54); the endpoint check is the exact inequality
(8066960\le151305n).

Pairing each right cell (m) of (V_n) with cell (m+1) of (V_{n+1}) preserves the singular factor (n-m-t). The paired normalized ratio is at least
[
(1+1/n)^{a+1}(1+1/m)^{-a-2}\ge1-4/n.
]
The unchanged left cells lose at most (193/(49n^2)); the paired right cells lose at most (512/(15n^2)). The omitted middle cell of (V_{n+1}) is nonnegative. Hence
[
V_n-V_{n+1}\le27983/(735n^2),
quad Q_n-Q_{n+1}<20/n^2.
]
At (a=a_n), (Z_n=1) and (Q_n\le1/5), so
((2a_n-1)S_n\ge4/5). Since (1-a_n\ge3/7),
[
Z_{n+1}(a_n)-1>
\frac{12}{35(n+1)}-\frac{20}{n^2}>0
]
exactly when (3n^2>175(n+1)), true at (n=60) and increasing thereafter. The unique-root sign theorem then gives (a_{n+1}<a_n) for all (n\ge60). I checked the split, the right-cell (j=1) integrability, all rational constants, and the strict boundary at 60; no missing comparison occurs between the finite range and cutoff.

## 4. Independent all-58 interval replay

I did not rely on the author's Python verifier or recorded output. I independently reimplemented its enclosure algorithm in JavaScript using only `BigInt` integer arithmetic and the frozen rational separator JSON. The independent implementation used the same mathematical series, but separately coded signed floor/ceiling division, fixed-point interval addition/subtraction/multiplication, nonnegative rational scaling, positive reciprocal, logarithm normalization, atanh tail, exponential Taylor tail and squaring, incomplete-beta recurrence, complementary symmetry, rational powers, and the original cell sum.

The key enclosure bounds are valid:
- For (0\le y\le1/3), the omitted tail of (2\operatorname{atanh}y) after (K=80) terms is at most (9/[4(2K+1)3^{2K+1}]).
- For (0\le u\le1/2), the exponential tail after degree (64) is at most (2/[2^{65}65!]); eight interval squarings enclose the exponential of the original argument (which is checked to be at most 128).
- For (0<a<1), (0\le t\le1/2), the incomplete-beta series has nonnegative terms and ((a)_k/k!\le1), (1/(a+k)\le1/a). After terms (k=0,\ldots,255), the unmultiplied remainder is at most
[
\sum_{k=256}^\infty t^k/a
=t^{256}/[a(1-t)]\le2^{-255}/a.
]
The code adds exactly this one-sided error before multiplying by (t^a).
- Complement symmetry (F_a(t)=B(a,1-a)-F_{1-a}(1-t)) handles every (t>1/2) and the endpoint (t=1); no truncated series is evaluated at the singular endpoint.
- All fixed-point operations round outward. In particular reciprocal is only applied to intervals with strictly positive lower endpoint. Python's unbounded integer arithmetic in the author's implementation and JavaScript BigInt in mine avoid overflow; neither proof relies on floating point.

The independent replay checked all 58 indices (n=2,\ldots,59), verified the strict rational-domain conditions (1/2<b_n<3/4), and recomputed both signs from the original integrals. Every negative upper endpoint was strictly below zero and every positive lower endpoint strictly above zero. The minimum negative-side margin was
[
72239411976637115231086409349455386413061950576190558/2^{192},
]
and the minimum positive-side margin was
[
710452201806261213113533508868727437342? /2^{192}.
]
[The exact positive-side margin from the independent replay is
(71045220180626121311353377163146672166830880117656538/2^{192}).]
These match the margins in the frozen author audit. All 116 strict signs passed. The floating-point separator proposal stage is irrelevant to verification: the rational inputs are frozen and every sign is recomputed using integer interval arithmetic.

## 5. Global first-counterexample classification

Since (S_n\ge(a+1)n^{1-a}/(2(1-a))), for each fixed (a>1/2) the term ((2a-1)S_n\to\infty), while (Q_n>0). Thus (Z_n(a)>1) eventually, so (a_n<a) eventually. Since (a_n>1/2), the strictly decreasing sequence has limit (1/2).

For (a_n<a\le a_{n-1}), strict decrease and the unique-root sign rule give (D_m(a)\le0) for all (m<n) and (D_n(a)>0). At (a=a_n), (D_n(a)=0), all earlier differences are negative, and (D_{n+1}(a)>0). This proves the exact threshold endpoints and the stated (N_{\mathrm{first}}) classification. In particular, equality at (a_n) is correctly not counted as a strict counterexample.

## 6. Review disposition

**ACCEPT** the exact frozen theorem and its stated dependencies. I found no mathematical or computational gap in the statement correspondence, unique-root sign theorem, analytic cutoff, 58 strict interval certificates, or global threshold deduction. The proof is computer-assisted analytic, not Lean-kernel-verified. This review is independent of Agent 51 and does not substitute for the second persistent-identity review required for internal verification.
