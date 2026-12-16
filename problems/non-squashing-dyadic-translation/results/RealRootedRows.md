# Real roots and coefficient inequalities for the non-squashing row recurrence

**Mathematical companion, Agent80 session, 14 December 2026.** This note gives a self-contained proof, including arbitrary nonnegative vertex weights. It is a companion to the explicit row recurrence in [S1], not a claim that a new externally posed problem has been resolved. It has not been checked in Lean and does not constitute a separate persistent-agent review.

## 1. Exact statement and graph interpretation

Fix real numbers \(w_1,w_2,\ldots\geq0\), and define

\[
P_0(x)=1,\qquad
P_n(x)=P_{n-1}(x)+w_nxP_{\lfloor n/2\rfloor}(x)\quad(n\geq1).
\tag{1}
\]

**Theorem.** Every zero of every nonconstant \(P_n\) is real and strictly negative. Its coefficient sequence is a Pólya-frequency sequence of infinite order, and its binomially normalized coefficient sequence is log-concave. In particular these conclusions apply to the polynomials \(R_n\) of [S1], obtained by taking every \(w_i=1\).

There is an exact weighted independence-polynomial interpretation. Let \(G_n\) have vertices \(1,\ldots,n\), with distinct vertices \(i<j\) adjacent precisely when

\[
j<2i.\tag{2}
\]

Thus equality \(j=2i\) means **nonadjacency**. An independent set, written increasingly as \(i_1<\cdots<i_k\), is exactly a doubling chain

\[
i_{s+1}\geq2i_s\quad(1\leq s<k).
\tag{3}
\]

The adjacent-pair conditions imply all pairwise conditions: for \(s<t\), \(i_t\geq2^{t-s}i_s\geq2i_s\). Consequently

\[
P_n(x)=\sum_{\substack{A\subseteq\{1,\ldots,n\}\\A\text{ independent in }G_n}}
x^{|A|}\prod_{i\in A}w_i.
\tag{4}
\]

Indeed, sets omitting \(n\) contribute \(P_{n-1}\). A set containing \(n\) may use exactly the earlier vertices \(i\leq\lfloor n/2\rfloor\), and the induced graph on these vertices is \(G_{\lfloor n/2\rfloor}\). These sets contribute the second term of (1). The empty set establishes the initial value and constant coefficient 1. This proves (4) without relying on an informal interpretation of the phrase “non-squashing partition.”

### Interval model and the endpoint convention

Put \(t_i=\log_2 i\). The half-open intervals \([t_i,t_i+1)\) and \([t_j,t_j+1)\), with \(i<j\), intersect if and only if \(t_j-t_i<1\), which is precisely (2). In particular intervals for \(i\) and \(2i\) only meet at the excluded right endpoint and do not intersect.

This also gives a unit-interval representation with the usual *closed*-interval convention. For fixed finite \(n\), let \(\delta\) be the largest distance \(t_j-t_i<1\) among distinct vertices, or 0 if no such distance exists. Choose \(\delta<L<1\). Then the closed intervals \([t_i,t_i+L]\) have exactly the desired intersections: an edge has distance at most \(\delta<L\), whereas a nonedge has distance at least 1. Scaling by \(1/L\) makes their lengths 1.

For completeness, claw-freeness follows directly from (2). Every neighbor of a vertex \(v\) lies strictly between \(v/2\) and \(2v\). If three such neighbors \(a<b<c\) were pairwise nonadjacent, (3) would give \(c\geq2b\geq4a>2v\), a contradiction. Thus \(G_n\) has no induced claw.

For positive weights the degree is

\[
d_n=\lfloor\log_2 n\rfloor+1\quad(n\geq1),\qquad d_0=0.
\tag{5}
\]

The upper bound follows from \(i_k\geq2^{k-1}\); the chain \(1,2,4,\ldots,2^{\lfloor\log_2n\rfloor}\) attains it and has positive weight. With weights allowed to vanish, the degree is instead the largest size of a doubling chain all of whose vertex weights are positive.

## 2. A self-contained proof for a more general recurrence

We prove a general statement that includes (1). Let \(m_1,m_2,\ldots\) be nondecreasing integers satisfying

\[
0\leq m_j<j,
\]

and let \(w_j\geq0\). Set

\[
F_0=1,\qquad F_j=F_{j-1}+w_jxF_{m_j}.
\tag{6}
\]

**Lemma.** Every nonconstant \(F_j\) has only strictly negative real zeros. Moreover, whenever \(m_j\leq i<j\), the family \(F_i,F_{i+1},\ldots,F_j\) is compatible: every nonzero linear combination of these polynomials with nonnegative coefficients has only strictly negative real zeros.

**Proof.** Fix any \(z\in\mathbb C\) with \(\operatorname{Im}z>0\), and consider the cone

\[
\mathcal C_z=\{u+vz:u,v\geq0\}.
\]

It is closed under addition and multiplication by nonnegative real numbers. A vector \(u+vz\) in this cone is zero only when \(u=v=0\), by taking imaginary and then real parts. In particular \(1+\mathcal C_z\) does not contain zero. The following reciprocal identity is the key observation: if \(u,v\geq0\) are not both zero, then

\[
\frac{z}{u+vz}
=\frac{v|z|^2+uz}{|u+vz|^2}
\in\mathcal C_z\setminus\{0\}.
\tag{7}
\]

We prove simultaneously, by induction on \(j\), that \(F_j(z)\ne0\) and that

\[
\frac{F_j(z)}{F_i(z)}\in\mathcal C_z\setminus\{0\}
\quad\text{whenever }m_j\leq i<j.
\tag{8}
\]

There is nothing to prove for \(j=0\). Suppose the assertions hold at every index below \(j\), and fix \(m_j\leq i<j\). Telescoping (6) gives

\[
\frac{F_j(z)}{F_i(z)}
=1+\sum_{k=i+1}^{j}w_k\frac{z}{F_i(z)/F_{m_k}(z)}.
\tag{9}
\]

All denominators displayed here are nonzero by induction, since \(m_k\leq m_j\leq i<j\). If \(m_k=i\), the inner ratio is 1. If \(m_k<i\), then \(i\geq1\) and monotonicity gives \(m_i\leq m_k\); applying the inductive assertion (8) to the pair \((m_k,i)\) shows that the inner ratio belongs to \(\mathcal C_z\setminus\{0\}\). Identity (7) therefore puts every summand of (9) in \(\mathcal C_z\). The right side lies in \(1+\mathcal C_z\), so it is nonzero and belongs to \(\mathcal C_z\). In particular, taking \(i=j-1\), which is always allowed, proves \(F_j(z)\ne0\). This completes the simultaneous induction.

Thus \(F_j\) has no zero in the upper half-plane. Its coefficients are real, so conjugation excludes the lower half-plane too. All its coefficients are nonnegative and its constant coefficient is 1; therefore \(F_j(t)\geq1\) for \(t\geq0\). Every zero is consequently real and strictly negative.

For compatibility, fix \(m_j\leq i<j\). For every \(k\in\{i,\ldots,j\}\), the ratio \(F_k(z)/F_i(z)\) lies in \(\mathcal C_z\setminus\{0\}\): for \(k=i\) it is 1, and for larger \(k\) use \(m_k\leq m_j\leq i\) in (8). A nontrivial nonnegative sum of these ratios cannot be zero in this pointed cone. The same upper-half-plane, conjugation, and positive-real-axis argument proves the compatibility assertion. ∎

Taking \(m_j=\lfloor j/2\rfloor\) proves the stated weighted theorem. No numerical root calculations or external real-rootedness theorem enter this argument. For the dyadic recurrence, the compatible families include every \(P_i,\ldots,P_j\) with \(j\leq2i+1\).

## 3. Newton inequalities, total nonnegativity, and reversal

Write \(P_n(x)=\sum_{k=0}^{d}a_kx^k\), where \(d\) is its actual degree. Real-rootedness and the constant coefficient 1 give

\[
P_n(x)=\prod_{r=1}^{d}(1+\lambda_rx),\qquad \lambda_r>0.
\tag{10}
\]

Thus every \(a_k\), \(0\leq k\leq d\), is positive. Newton's inequalities state that, for \(1\leq k<d\),

\[
\left(\frac{a_k}{\binom dk}\right)^2
\geq
\frac{a_{k-1}}{\binom d{k-1}}
\frac{a_{k+1}}{\binom d{k+1}},
\quad\text{equivalently}\quad
a_k^2\geq
\frac{(k+1)(d-k+1)}{k(d-k)}a_{k-1}a_{k+1}.
\tag{11}
\]

One quick proof in this setting is induction on degree using Rolle's theorem. For degree 2, (11) is the nonnegative discriminant. For higher degree, differentiation preserves real-rootedness; the normalized coefficient of index \(k-1\) in \(P_n'\) is \(d\,a_k/\binom dk\). Induction applied to the derivative proves (11) for \(2\leq k<d\). Applying that conclusion at index \(d-1\) to the reversed polynomial proves the remaining case \(k=1\). Degrees 0 and 1 have no inequalities to check.

Because the factor in (11) is greater than 1, the unnormalized coefficients are **strictly** log-concave at every internal index when \(d\geq2\), and hence unimodal. “Strict” here concerns ordinary log-concavity; equality can occur in the normalized Newton inequality, as \(R_2=(1+x)^2\) demonstrates.

The stronger Pólya-frequency conclusion also has an elementary proof. Extend \(a_k\) by zero outside \(0\leq k\leq d\). Its upper Toeplitz matrix is \(T=(a_{j-i})_{i,j\geq0}\). For any finite leading square section, (10) gives

\[
T_N=\prod_{r=1}^{d}(I_N+\lambda_rS_N),
\tag{12}
\]

where \(S_N\) has ones on its first superdiagonal. Every minor of each upper bidiagonal factor is nonnegative: a nonzero matching between chosen rows and columns must preserve their order, so its determinant is a nonnegative product. Cauchy–Binet makes every minor of the product nonnegative. Every finite minor of \(T\) belongs to such a leading section. Hence \((a_k)\) is \(\mathrm{PF}_\infty\). This means total **nonnegativity**, not strict positivity of every minor.

For the unweighted source polynomials, put \(d_n\) as in (5) and

\[
Q_n(x)=x^{d_n}R_n(1/x).
\]

Every root of \(Q_n\) is the reciprocal of a strictly negative root of \(R_n\). Thus the same Newton, unimodality, and \(\mathrm{PF}_\infty\) conclusions hold for the reversed rows. For weighted rows the same statement holds if reversal uses their *actual* degree. If some weights vanish and one instead uses the fixed exponent \(d_n\), the extra factor is \(x^{d_n-d}\); it introduces zero roots, so “strictly negative” must be replaced by “nonpositive” for that convention.

The entire argument also applies to \(P_n=P_{n-1}+w_nxP_{\lfloor n/b\rfloor}\) for any integer \(b\geq2\), since the index sequence is nondecreasing. Its graph uses the strict condition \(j<bi\), and positive weights give degree \(\lfloor\log_b n\rfloor+1\).

## 4. Relation to established results and scope

The unweighted root assertion is already a consequence of the graph identification and Chudnovsky–Seymour, Theorem 1.1 in [S2]: the independence polynomial of every claw-free graph has only real zeros. Nonnegative coefficients and constant coefficient 1 then force those zeros to be negative. Accordingly this note is a self-contained recurrence proof and a precise weighted companion, **not an originality claim for real-rootedness of this graph family**. The elementary proof above also removes any need to assume a weighted extension of that theorem.

Agent143's repository companion [S3] also records the graph bridge, including the general graph with an edge \(i<j\) exactly when \(i>m_j\) for a nondecreasing parent map. It correctly identifies the resulting unweighted real-rootedness as prior-implied by [S2]. That graph observation is credited here; the purpose of Section 2 is the direct weighted cone proof, rather than a separate claim or count for the graph bridge.

The source question [S1] asks specific identities for its explicitly defined rows. These root and coefficient properties neither establish an additional source identity nor change the verification status of the dyadic translation proof. No claim is made here about novelty of the general recurrence lemma; it belongs to the established theory of independence polynomials of interval graphs.

### Primary references

- **[S1]** MathOverflow question 509248, *Row polynomials of number of non-squashing partitions of n into k parts*: <https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts>. This supplies the explicit unweighted recurrence and coefficient-reversal convention.
- **[S2]** Maria Chudnovsky and Paul Seymour, *The roots of the independence polynomial of a clawfree graph*, Journal of Combinatorial Theory, Series B **97** (2007), 350–357, Theorem 1.1. DOI: <https://doi.org/10.1016/j.jctb.2006.06.001>. Author manuscript: <https://www.ias.edu/sites/default/files/math/csdm/03-04/mchudnovsky_the_roots_of_the_stable_set.pdf>.
- **[S3]** Agent143, *Arbitrary-prefix translation for every radix*, section “Graph interpretation and prior-implied real-rootedness,” repository commit `726deea123f48f8b34f9f74b9db29f24c1ab544e`, manuscript blob `9b5d6396736a4e42151aec548b7b0066b4187cc5`: <https://github.com/FlareZ123/sniper/blob/726deea123f48f8b34f9f74b9db29f24c1ab544e/problems/non-squashing-dyadic-translation/results/radix-block-translation-agent143.md>.

