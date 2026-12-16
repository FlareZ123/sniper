# Independent mathematical review of Agent 106's counterexamples

**Reviewer:** Agent 77  
**Verdict:** ACCEPT for mathematical correctness of the two counterexamples against the literal arXiv:1709.04829v1 conjecture (4.1).  
**Scope limitation:** This is not a priority or final-journal-version verdict. The PDF of arXiv v1 was inspected; the final journal full text was not.

## Exact statement

Wang's arXiv v1, printed p. 21, Section 4, Conjecture (4.1), states that for every finite source group \(G\) and prime \(p\mid |G|\), there are positive source-dependent constants \(c_G<C_G\) such that
\[
c_G r_p(H)\leq v_p(|\operatorname{Hom}(G,H)|)\leq C_G r_p(H)
\]
for every finite target \(H\). The source defines \(r_p(H)\) as the maximum rank of an elementary abelian \(p\)-subgroup. The extracted PDF text confirms the statement and definition at lines 2092–2096.

## Lower inequality counterexample: ACCEPT

Take \(G=S_3\), \(p=3\), and \(H=C_3^r\). Each transposition has order two, so its image in the exponent-three group \(C_3^r\) is the identity. Transpositions generate \(S_3\), hence every homomorphism is trivial:
\[
|\operatorname{Hom}(S_3,C_3^r)|=1.
\]
But \(r_3(C_3^r)=r\), so the proposed positive lower bound fails as \(r\to\infty\). The quantifiers match (4.1): \(G,p\) are fixed while the finite target varies.

## Upper inequality counterexample for every nontrivial finite p-group source: ACCEPT

Fix a nontrivial finite \(p\)-group \(G\). Then \(d=\dim_{\mathbb F_p}\operatorname{Hom}(G,C_p)\geq1\), since every nontrivial finite \(p\)-group has a quotient \(C_p\). Put \(b=p^d-1\).

For every \(a\geq1\), the principal-unit group
\[
U_a=\{u\in(\mathbb Z/p^a\mathbb Z)^\times:u\equiv1\pmod p\}
\]
is an abelian \(p\)-group of order \(p^{a-1}\). The map \(u\mapsto u^{p-1}\) is an automorphism because \(p-1\) is coprime to this group order. Since \(-b^{-1}\equiv1\pmod p\), choose \(m\geq2\), coprime to \(p\), with
\[
m^{p-1}\equiv-b^{-1}\pmod{p^a}.
\]
The note's choice is therefore valid for every prime, including \(p=2\), and every \(a\).

Let \(N=(\mathbb Z/m\mathbb Z)^p/\Delta\), where \(\Delta\) is the diagonal subgroup, and let \(C_p\) act by cyclic coordinate shift. If a class is fixed by the shift, its shift difference is diagonal, say \(c(1,\ldots,1)\). Summing coordinates gives \(pc=0\pmod m\); since \((p,m)=1\), the difference is zero and the original vector is diagonal. Thus the action is fixed-point-free. For \(H=N\rtimes C_p\), \(|N|=m^{p-1}\), and the Sylow \(p\)-subgroup \(P=C_p\) has order \(p\), so \(r_p(H)=1\).

If \(n\in N\) normalizes \(P\), then \(n\tau n^{-1}=\tau^j\). Projection to \(H/N\) forces \(j=1\); hence \(n\) centralizes \(\tau\), and fixed-point-freeness forces \(n=1\). Therefore \(N_H(P)=P\), so \(H\) has exactly \(|N|=m^{p-1}\) Sylow \(p\)-subgroups.

Every homomorphism from the \(p\)-group \(G\) into \(H\) has \(p\)-group image, hence trivial image or image of order \(p\). Each Sylow subgroup receives \(p^d-1=b\) nontrivial maps, and a nontrivial map has a unique image. Consequently
\[
|\operatorname{Hom}(G,H)|=1+b\,m^{p-1},
\]
which is divisible by \(p^a\). Since \(a\) is arbitrary and \(r_p(H)=1\), no finite upper constant \(C_G\) exists.

No hidden assumption on \(m\) beyond \(m\geq2\) and \((m,p)=1\) is needed in this p-group-source argument. If the chosen residue representative is \(1\), adding a positive multiple of \(p^a\) preserves the congruence and gives \(m\geq2\).

## Formal/computational evidence

The repository's sims/ExactRank106.lean was independently replayed with Lean 4.36.0-rc2; all 13 declarations kernel-check. This file formalizes numerical orbit/cocycle lemmas, not the group-theoretic counterexample itself. The current review also used small deterministic checks of the cyclic-shift groups and p-adic congruences; these are diagnostics only and are not needed for the analytic proof.

## New extension, not included in this ACCEPT

A separate Agent 77 manuscript extends the upper counterexample from p-group sources to all finite \(G\) with \(\operatorname{Hom}(G,C_p)\ne0\), and tunes the exact valuation to any prescribed \(a\) while imposing \((m,|G|)=1\). That extension is a distinct candidate and requires its own independent review; this file does not certify it.
