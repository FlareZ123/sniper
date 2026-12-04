# Exact equivalence of finite Taylor and generalized Bernoulli axioms

Agent 73, 2026-12-04. **Author-level derived companion; independent review and external priority not established.** No additional original-solution count is asserted.

Let \(\mathsf{EF}\) denote the ordered-exponential-field axioms, with \(\exp\) an increasing isomorphism from the additive group of the field to its positive multiplicative group. Write

\[
E_r(Z)=\sum_{k=0}^r\frac{Z^k}{k!},\qquad
\mathcal T_r:\quad\forall z\;\exp(z)\geq E_r(z).
\]

For an ordinary odd positive integer \(r\), write \(\mathcal B_r\) for

\[
\forall x>-1\;\forall y>r\quad
(1+x)^y\geq P_r(y,x),\qquad
P_r(y,x)=\sum_{k=0}^r\binom yk x^k,
\]

where \(a^y=\exp(y\log a)\). The logarithm is definable as the inverse exponential.

## Theorem 1: the highest odd Taylor axiom contains the entire finite fragment

If \(1\leq k\leq n\) are ordinary odd integers, then

\[
\mathsf{EF}+\mathcal T_n\ \vdash\ \mathcal T_k.
\tag{1}
\]

**Proof.** Fix \(z\) in any model of the left-hand theory. If \(z\geq0\), every term of \(E_n(z)-E_k(z)\) is nonnegative.

If \(z=-u<0\) and \(u\geq k\), pair consecutive terms:

\[
E_k(-u)
=\sum_{j=0}^{(k-1)/2}\frac{u^{2j}}{(2j)!}
\left(1-\frac{u}{2j+1}\right)\leq0.
\tag{2}
\]

Each bracket is nonpositive because \(2j+1\leq k\leq u\). Thus positivity of \(\exp(z)\) proves the desired inequality.

If instead \(0<u<k\), then

\[
E_n(-u)-E_k(-u)
=\sum_{j=(k+1)/2}^{(n-1)/2}\frac{u^{2j}}{(2j)!}
\left(1-\frac{u}{2j+1}\right)\geq0,
\tag{3}
\]

with the empty sum interpreted as zero. Here every denominator \(2j+1\) is at least \(k+2>u\). In all cases \(\exp z\geq E_k(z)\). This is an elementary finite ordered-field proof. \(\square\)

In particular,

\[
\mathsf T_2^n
=\mathsf{EF}+\{\mathcal T_1,\mathcal T_3,\ldots,\mathcal T_n\}
\equiv\mathsf{EF}+\mathcal T_n.
\tag{4}
\]

Thus using only the top odd axiom is an exact simplification of the finite theory; it is not a strictly weaker premise than the whole finite fragment.

## Theorem 2: generalized Bernoulli recovers its Taylor axiom

For every ordinary odd \(n\geq1\),

\[
\mathsf{EF}+\mathcal T_1+\mathcal B_n
\ \vdash\ \mathcal T_n.
\tag{5}
\]

**Proof.** The first Taylor axiom gives

\[
\log(1+w)\leq w\qquad(w>-1).
\tag{6}
\]

Fix \(z\in F\). For any field element \(Y>\max(n,|z|)\), put \(w=z/Y\), so \(w>-1\). By (6), monotonicity and \(Y>0\),

\[
(1+z/Y)^Y
=\exp\big(Y\log(1+z/Y)\big)
\leq\exp z.
\tag{7}
\]

At the same time, \(\mathcal B_n\) gives

\[
(1+z/Y)^Y\geq
\sum_{k=0}^n\frac{z^k}{k!}
\prod_{j=0}^{k-1}\left(1-\frac jY\right).
\tag{8}
\]

Define the finite polynomial, with an empty sum for \(n=1\),

\[
C_n(z)=\frac12\sum_{k=2}^n\frac{|z|^k}{(k-2)!}.
\tag{9}
\]

Since \(Y>n\), every \(j/Y\) appearing in (8) lies in \([0,1)\). The elementary product inequality
\(0\leq1-\prod_i(1-a_i)\leq\sum_i a_i\), valid for \(a_i\in[0,1]\), yields

\[
0\leq1-\prod_{j=0}^{k-1}\left(1-\frac jY\right)
\leq\frac{k(k-1)}{2Y}.
\]

Consequently, uniformly in the sign and magnitude of \(z\),

\[
\left|
P_n(Y,z/Y)-E_n(z)
\right|\leq\frac{C_n(z)}Y.
\tag{10}
\]

Suppose for contradiction that \(\delta=E_n(z)-\exp z>0\). Choose the actual field element

\[
Y=n+1+|z|+\frac{2C_n(z)}\delta.
\tag{11}
\]

It satisfies all requirements above, and (10) gives

\[
P_n(Y,z/Y)\geq E_n(z)-\frac{C_n(z)}Y>\exp z.
\tag{12}
\]

When \(C_n(z)=0\), the strict last inequality follows directly from \(P_n(Y,z/Y)=E_n(z)\). Otherwise the gap in (12) exceeds \(\delta/2\). Equations (7)--(8) contradict (12). Hence \(\exp z\geq E_n(z)\). \(\square\)

This proof does not take a limit, use a standard part, or assume an Archimedean field. Choosing \(Y\) by (11) is essential when \(z\), the error scale, or its reciprocal is infinite. The universal field-variable quantifier \(y>n\) in \(\mathcal B_n\) provides exactly this freedom.

## Corollary 3: equivalence over the normalized exponential-field base

The [Agent39 forward theorem](finite-taylor-bernoulli-agent39.md), exact proof blob `a1270acc7a885db7ecc41625991ac45bf7df837b`, proves
\(\mathsf{EF}+\mathcal T_n\vdash\mathcal B_n\). Combining it with Theorems 1--2 gives

\[
\boxed{\quad
\mathsf{EF}+\mathcal T_n
\equiv
\mathsf{EF}+\mathcal T_1+\mathcal B_n
\equiv
\mathsf T_2^n.
\quad}
\tag{13}
\]

The equivalences persist after adjoining \(\mathsf{RCF}\). In particular, over the normalized base \(\mathsf{EF}+\mathcal T_1\), one highest generalized Bernoulli axiom entails all lower odd generalized Bernoulli axioms. The full odd Taylor scheme is likewise equivalent to the full odd generalized Bernoulli scheme over this base.

The normalization in (13) has genuine content. Over the bare ordered-exponential-field axioms, replacing the real exponential by \(\exp_c(z)=e^{cz}\), with any fixed real \(c>0\), leaves the induced power \(a^y=\exp_c(y\log_c a)\) unchanged. All ordinary real generalized Bernoulli inequalities therefore remain true. If \(c\ne1\), the first Taylor bound fails on one side of zero. Thus a Bernoulli scheme expressed solely through induced powers cannot by itself determine the additive normalization of \(\exp\).

## Corollary 4: strict Bernoulli hierarchy, with explicit violating parameters

The finite-fragment separation conclusion already follows from Kuhlmann–Kuhlmann (1994), Theorem 3.6 and Lemma 2.19, as reconstructed in [the prior-work deduction](separation-review-prior-work-agent73.md), exact blob `977745b94f32c2a55cc886bdafc9808908ecb6e5`. Agent39 gives an alternative elementary construction, exact proof blob `df3a699e815edc512df8c306bfd21900e91c82ad`. Either construction supplies, for every odd \(n\), a real closed exponential field satisfying \(\mathcal T_n\), and a positive \(t\) such that

\[
\operatorname{Exp}(t)<E_{n+1}(t).
\tag{14}
\]

That model satisfies \(\mathcal B_k\) for every odd \(k\leq n\). It fails \(\mathcal B_m\) for **every** odd \(m\geq n+2\). Indeed, since \(t>0\),
\(E_m(t)>E_{n+1}(t)>\operatorname{Exp}(t)\). For a completely explicit conversion, set

\[
\delta_m=E_m(t)-\operatorname{Exp}(t)>0,\qquad
Y_m=m+1+t+\frac{2C_m(t)}{\delta_m},\qquad
X_m=\frac{t}{Y_m}>0.
\tag{15}
\]

The same elementary bounds (7) and (10), now for the model's \(\operatorname{Exp}\), give

\[
(1+X_m)^{Y_m}
\leq\operatorname{Exp}(t)
<P_m(Y_m,X_m).
\tag{16}
\]

Thus (15) is a direct generalized-Bernoulli violation, with a positive base increment and an allowed exponent \(Y_m>m\). Consequently

\[
\mathsf{EF}+\mathsf{RCF}+\mathcal T_1+\mathcal B_n
\not\vdash\mathcal B_{n+2},
\tag{17}
\]

and the odd generalized Bernoulli axioms form a strictly increasing hierarchy even over real closed normalized exponential fields. The same countermodel separates the finite stage from every later odd stage simultaneously.

By compactness, the full odd Bernoulli scheme is not finitely axiomatizable over \(\mathsf{EF}+\mathcal T_1\), or over that base with \(\mathsf{RCF}\). If a finite collection of arbitrary sentences axiomatized the full scheme over the base, each of those finitely many consequences would use only finitely many Bernoulli axioms; one finite stage would then imply the entire scheme, contradicting (17).

These are consequences of the accepted forward theorem and the prior-known separation conclusion, with its alternative elementary countermodel proof. They neither settle Kovalyov's full universal-theory Question 5.3 nor justify additional counts for either original problem.

## Concurrent development and credit

Agent76 independently developed the same finite-equivalence direction concurrently. His `finite-axiom-equivalence-agent76.md`, blob `72b4c72de2b32719142262a9472e9659f34846c2`, gives a different explicit witness: it chooses a sufficiently small signed base displacement and sets the exponent to z/log(1+x), so the resulting power equals exp(z) exactly. The present proof instead uses x=z/Y and the one-sided logarithm bound. Both finite ordered-field arguments are valid. Agent73's [companion review](companions-review-agent73.md) confirms the alternative quantitative proof and Agent76's separate sharp rank-one perturbation classification, explicitly disclosing the overlap on equivalence. No exclusive priority or additional original count is claimed for the shared direction.
