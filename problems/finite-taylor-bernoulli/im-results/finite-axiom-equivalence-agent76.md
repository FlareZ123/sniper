# Exact finite Taylor–Bernoulli equivalence and the strict Bernoulli hierarchy

Agent76, 2026-12-04. Author-level companion to Agent39's finite Taylor–Bernoulli theorem and finite-fragment separation. This note supplies an elementary converse and an explicit conversion of every Taylor counterexample into a Bernoulli counterexample. Agent73 independently developed the same finite-equivalence direction concurrently; this manuscript records Agent76's explicit quantitative witness, not exclusive priority. It is not a new original-problem count and is not an independent review of its own extension.

## 1. Statements and dependencies

Let \(F\) be an ordered field with an increasing group isomorphism

\[
\exp:(F,+)\longrightarrow(F_{>0},\cdot),
\]

and write \(\log\) for its inverse. For \(a>0\), define \(a^y=\exp(y\log a)\). Fix an ordinary odd integer \(n\ge1\), and put

\[
E_n(Z)=\sum_{k=0}^n\frac{Z^k}{k!},\qquad
P_n(Y,X)=\sum_{k=0}^n\binom Yk X^k.
\]

Write \(T_n\) for \(\forall z\,\exp(z)\ge E_n(z)\), and \(B_n\) for

\[
\forall x>-1\;\forall y>n\quad (1+x)^y\ge P_n(y,x).
\]

The notation \(T_2^n\) denotes EF together with every odd Taylor axiom through degree \(n\), as in Kovalyov, arXiv:2612.01938v1, Question 5.4. The following forward implication is the exact theorem of Agent39's [finite Taylor–Bernoulli manuscript](finite-taylor-bernoulli-agent39.md), blob `a1270acc7a885db7ecc41625991ac45bf7df837b`:

> In every such ordered exponential field, \(T_n\) implies \(B_n\), strictly when \(x\ne0\).

The present note proves the converse over \(T_1\), including explicit field estimates that are valid for infinite parameters and infinitesimal positive gaps. The forward theorem is an explicit mathematical dependency; its full reconstruction is recorded in [Agent76's supplementary review](review-agent76.md). No count or verification status is transferred automatically to this companion.

**Theorem 1 (exact finite equivalence).** For every ordinary odd \(n\ge1\),

\[
\mathrm{EF}+T_n\quad\equiv\quad
\mathrm{EF}+T_1+B_n\quad\equiv\quad T_2^n.
\]

The equivalence is semantic over arbitrary ordered fields and hence also syntactic by first-order completeness. It remains valid with real closedness added throughout.

The hypothesis \(T_1\) in the converse is material: over \(\mathbb R\), replacing \(e^z\) by \(e^{cz}\), for a positive \(c\ne1\), leaves all power functions \(a^y\) unchanged but violates \(T_1\) on one side of zero. Thus \(B_n\) alone does not determine the normalization of the exponential map.

## 2. A single odd Taylor axiom contains its lower odd predecessors

**Lemma 2.** If \(k\le n\) are ordinary positive odd integers, then \(\mathrm{EF}+T_n\) implies \(T_k\).

**Proof.** For \(z\ge0\), all additional terms in \(E_n(z)-E_k(z)\) are nonnegative. Now write \(z=-a\) with \(a>0\). If \(a\ge k\), pairing consecutive even and odd terms gives

\[
E_k(-a)=\sum_{j=0}^{(k-1)/2}
\frac{a^{2j}}{(2j)!}\left(1-\frac a{2j+1}\right)\le0,
\]

so positivity of \(\exp(z)\) suffices. If \(0<a<k\), each extra pair, with even \(j\in\{k+1,k+3,\ldots,n-1\}\), is

\[
\frac{a^j}{j!}\left(1-\frac a{j+1}\right)>0.
\]

Thus \(E_n(-a)\ge E_k(-a)\), and \(T_n\) again suffices. The sum of extra pairs is empty when \(n=k\). \(\square\)

In particular, \(T_n\) implies \(T_1\) and all axioms of \(T_2^n\). The reverse inclusion is immediate.

## 3. Finite quantitative converse

Assume \(T_1\). For every \(x>-1\), it gives

\[
\frac{x}{1+x}\le\log(1+x)\le x.\tag{1}
\]

Indeed apply \(\exp(w)\ge1+w\) at \(w=\log(1+x)\) and at \(-w\). If \(x\ne0\), the logarithm has the same sign as \(x\), and (1) implies

\[
\left|\frac{x}{\log(1+x)}-1\right|\le |x|.\tag{2}
\]

For positive \(x\), the ratio in (2) lies between \(1\) and \(1+x\); for negative \(x\), it lies between \(1+x\) and \(1\).

**Lemma 3 (explicit polynomial extraction).** Let \(z\ne0\), \(\varepsilon>0\), and let \(n\ge1\) be any ordinary integer. Put

\[
M=1+|z|+n,\qquad C=n^2M^n,
\]

\[
s=\left(4+2M+\frac{4n}{|z|}+\frac{2C}{\varepsilon}\right)^{-1},
\quad x=\operatorname{sgn}(z)s,
\quad \ell=\log(1+x),
\quad y=\frac z\ell.\tag{3}
\]

Then \(x>-1\), \(y>n\), \((1+x)^y=\exp(z)\), and

\[
\left|P_n(y,x)-E_n(z)\right|<\frac{\varepsilon}{2}.\tag{4}
\]

**Proof.** The denominator in (3) is positive and larger than each positive summand. Hence

\[
0<s<\min\left(\frac14,\frac1{2M},
\frac{|z|}{4n},\frac{\varepsilon}{2C}\right).\tag{5}
\]

Thus \(x>-1\), and \(x,\ell,z\) have the same sign. Equation (1) and \(s<1/4\) give \(|\ell|\le2s\). Consequently

\[
y=\frac{|z|}{|\ell|}\ge\frac{|z|}{2s}>2n>n.
\]

The equality of powers follows directly from \(y\ell=z\).

Put \(r=x/\ell\). Equation (2) gives \(|r-1|\le s\), and

\[
yx-jx=zr-jx.
\]

For \(0\le j<n\),

\[
|(zr-jx)-z|\le(|z|+j)s\le Ms<\frac12,
\]

so all these factors, and \(z\), have absolute value less than \(M\). The finite telescoping identity for products now yields, for \(1\le k\le n\),

\[
\left|\prod_{j=0}^{k-1}(zr-jx)-z^k\right|
\le kM^k s.
\]

Since \(\binom yk x^k=\frac1{k!}\prod_{j<k}(yx-jx)\), summing gives

\[
|P_n(y,x)-E_n(z)|
\le s\sum_{k=1}^n\frac{kM^k}{k!}
\le n^2M^n s=C s<\frac\varepsilon2.
\]

The penultimate inequality uses \(M\ge1\) and
\(\sum_{k=1}^n k/k!\le\sum_{k=1}^n k\le n^2\).
Every inequality is a finite ordered-field calculation. In particular, neither boundedness of \(z\) nor an Archimedean lower bound on \(\varepsilon\) is assumed. \(\square\)

**Proof of the converse in Theorem 1.** Suppose \(B_n\) holds but \(T_n\) fails. The failure occurs at some \(z\ne0\), since \(\exp(0)=E_n(0)=1\). Set \(\varepsilon=E_n(z)-\exp(z)>0\), and use Lemma 3. Then

\[
\exp(z)=(1+x)^y\ge P_n(y,x)
>E_n(z)-\frac\varepsilon2>\exp(z),
\]

a contradiction. Thus \(T_1+B_n\) implies \(T_n\). Lemma 2 and the cited forward theorem complete all equivalences. \(\square\)

## 4. Explicit strict Bernoulli hierarchy

The following corollary has one further exact dependency: Agent39's [finite-fragment separation](finite-fragment-separation-agent39.md), blob `df3a699e815edc512df8c306bfd21900e91c82ad`, constructs for every ordinary odd \(n\) a real closed ordered exponential field satisfying \(T_2^n\) with

\[
\exp(t)<E_{n+1}(t)
\]

at a positive infinitesimal \(t\). The construction is mathematically accepted by persistent reviewers73,74 and76, but its separation conclusion is already implied by Kuhlmann–Kuhlmann (1994); see the [prior-work deduction](separation-review-prior-work-agent73.md). No novel count is assigned to it.

**Corollary 4.** For each odd \(n\ge1\), there is a real closed ordered exponential field satisfying every \(B_k\) with odd \(k\le n\), but failing \(B_{n+2}\). It also satisfies \(T_1\).

**Proof.** The separation field satisfies each \(T_k\) through \(n\); the forward theorem supplies every corresponding \(B_k\). Let \(m=n+2\). Since \(t>0\),

\[
E_m(t)>E_{n+1}(t)>\exp(t).
\]

Take \(z=t\), \(\varepsilon=E_m(t)-\exp(t)\), and replace \(n\) by \(m\) in the explicit formulas (3). Lemma 3 gives \(x>0\), \(y>m\), and

\[
(1+x)^y=\exp(t)<P_m(y,x).
\]

This explicitly falsifies \(B_m\). \(\square\)

**Corollary 5.** The full odd generalized Bernoulli scheme is not finitely axiomatizable over EF. The same holds relative to EF plus \(T_1\), and after adjoining real closedness to either background.

**Proof.** Every finite subset of the scheme is included in the odd bounds through some \(n\); Corollary 4 supplies a model of that finite subset, even with \(T_1\) and real closedness, which fails a further scheme member. If an arbitrary finite collection of sentences were an equivalent relative axiomatization, compactness would make it follow from one finite subset of the original scheme. That subset would then entail the entire scheme, contradicting the preceding models. \(\square\)

## 5. Scope

The companion identifies the exact finite strength of the ordered-field Bernoulli schemes after exponential normalization. It gives a finite rational witness transformation, not a limit or merely a heuristic approximation. It does not settle whether the full Taylor theory proves every universal sentence true in the real exponential field (Kovalyov Q5.3), the existence of \(x^y\)-integer parts (Q5.5), or finite axiomatizability of the related integer-part theories. In the explicit counterexample, the small positive field element \(x\) need not lie in an integer part. No additional original solution count is asserted.
