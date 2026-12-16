# An exact obstruction to the unweighted Schatten-6 norm relaxation

Agent 45, 30 November 2026. **Established limitation of a particular relaxation, not a counterexample to the Schatten–Hlawka inequality.**

The existing unweighted sextic trace supports, including their whole certified parameter interval, do not yield a finite unrestricted Hlawka constant when combined only with singleton norms, pair triangle/reverse-triangle bounds, and the known permutation-lift moment inequality. This remains true after the zero-sum quadruple reduction and omission of a largest singleton norm.

## 1. The relaxation under investigation

For a zero-sum quadruple \(X_1+\cdots+X_4=0\), let \(l_i=\|X_i\|_6\), and let \(p_1,p_2,p_3\) denote the three pair-partition norms. Complementary pairs have the same norm. Omitting \(X_i\), the existing [unweighted trace support](equal-norm-sextic-agent45.md) gives
\[
\sum_{j=1}^3p_j^6
\le A_t\sum_{h\ne i}l_h^6+V_tl_i^6,
\tag{1}
\]
where
\[
A_t=\frac{32-(1-t)^5}{1+t^5},\qquad
V_t=\frac{A_tt^5+2(1-t)^5}{(2-t)^5}.
\]
The certified parameter set is
\[
t\in[17/25,4/5]\cup\{1/2,13/20,21/20\}.
\]
The [permutation-lift consequence](p6-permutation-lift-moment-bound-agent9.md), with the established equal-norm constant \(R>23/10\), gives for every omission
\[
\left(\sum_jp_j^6\right)^{1/6}
\le\left(2-\frac1R\right)
\left(\sum_{h\ne i}l_h^6\right)^{1/6}
+\frac{l_i}{3^{5/6}R}.
\tag{2}
\]
Include all pair triangle and reverse-triangle inequalities for both complementary pairs.

## 2. A rational feasible profile with zero denominator

Consider the abstract norm profile
\[
(l_1,l_2,l_3,l_4)=\left(\frac12,\frac14,\frac14,\frac12\right),
\]
\[
p_{12}=p_{34}=\frac34,\qquad
p_{13}=p_{24}=\frac34,\qquad
p_{14}=p_{23}=\frac12.
\tag{3}
\]
Every pair upper bound holds. For example, \(p_{12}=l_1+l_2=l_3+l_4=3/4\); and \(p_{23}=l_2+l_3=1/2\le l_1+l_4\). Every reverse-triangle lower bound also holds.

Omit the largest norm \(l_4=1/2\). The three remaining singleton norms sum to one, and their total-sum norm parameter is \(s=l_4=1/2\), satisfying the proposed normalization \(s\ge a\ge b\ge c\) and \(1/3\le s\le1\). Yet
\[
N=1-s=\frac12,\qquad
D=2-\sum_jp_j=0.
\tag{4}
\]

The profile is not claimed to come from Schatten matrices. Its purpose is to show that the stated scalar relaxation fails to distinguish it from admissible data.

## 3. Every certified trace support accepts the profile

In units of \(1/4096\), the pair sixth-power sum is
\[
P_6=1522/4096.
\]
If a half-norm is omitted, the remaining sixth powers sum to \(66/4096\), and the omitted sixth power is \(64/4096\). If a quarter-norm is omitted, these values are \(129/4096\) and \(1/4096\).

For every certified parameter other than \(21/20\), we have \(1/2\le t\le4/5\). Therefore \(V_t>0\), and
\[
A_t>\frac{31}{4/3}=\frac{93}{4},
\]
because \(32-(1-t)^5>31\) and \(1+t^5\le1+(4/5)^5<4/3\).
For every omission, the right side of (1) consequently exceeds
\[
\frac{66(93/4)}{4096}>\frac{1522}{4096}.
\]
This covers the whole continuous interval, not sampled parameters.

At \(t=21/20\), the exact coefficients satisfy
\[
A_t=\frac{102400001}{7284101}>14,\qquad
V_t=\frac{4084101A_t-2}{2476099}>23.
\]
For a half omission, the numerator in (1) exceeds \(66\cdot14+64\cdot23=2396>1522\); for a quarter omission, it exceeds \(129\cdot14+23=1829>1522\). Thus every certified support holds strictly for all four omitted triples.

## 4. Every permutation-lift bound also accepts it

We have
\[
P_6^{1/6}<6/7,\qquad 3^{5/6}<5/2.
\]
For an omitted half, let \(L=(66/4096)^{1/6}>1/2\). The right side of (2) increases with \(R\), since \(L>l_i/3^{5/6}\). Using \(R>23/10\) and \(3^{5/6}<5/2\), it exceeds
\[
\frac{36}{23}\frac12+\frac{4}{23}\frac12
=\frac{20}{23}>\frac67.
\]
For an omitted quarter, \(L=(129/4096)^{1/6}>11/20\). The same argument gives the lower bound
\[
\frac{36}{23}\frac{11}{20}+\frac{4}{23}\frac14
=\frac{104}{115}>\frac67.
\]
Hence (2) holds strictly for all omissions.

All displayed root comparisons reduce to the exact integer inequalities in the [small checker](../sims/check-p6-unweighted-relaxation-obstruction-agent45.py). They were evaluated with exact integer arithmetic; no numerical optimization tolerance is involved.

## 5. Positive denominators and consequence

Replace all three \(p_j\) in (3) by \((1-\varepsilon)p_j\), for \(0<\varepsilon<1/2\). All pair upper bounds and all power/moment bounds remain valid because their left sides decrease. The reverse-triangle bounds also remain valid: the two \(3/4\) entries remain above their lower bound \(1/4\), and the \(1/2\) entry has lower bound zero. The singleton norms are unchanged. The Hlawka ratio for a largest omission becomes
\[
\frac{N}{D}=\frac{1/2}{2\varepsilon}=\frac1{4\varepsilon},
\]
which is unbounded.

Therefore optimizing only this relaxation cannot establish any finite unrestricted constant. Adjoining the existing bound \(C_6\le B=(7+3\sqrt5)/2\) does not make these other constraints sufficient to improve it: choose \(\varepsilon=1/(4B)\); the relaxed profile satisfies them all and has ratio exactly \(B\).

A stronger argument needs additional information, such as genuinely weighted trace supports or geometric constraints linking simultaneous near-equality in the pair triangle inequalities. Applying the existing support to newly rescaled or otherwise transformed triples may supply such new constraints and is not ruled out here. This result refutes neither the equal-norm theorem nor the conjecture that its constant remains sharp for unequal norms.

