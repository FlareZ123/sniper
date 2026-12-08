# Universal-source dichotomy for Wang's rank-divisibility conjecture (4.1)

**Status:** Complete analytic candidate disproof of the literal arXiv v1 statement for every admissible source. The group-theoretic and p-adic arguments are self-contained below. Independent review of this extension, final-journal source scope, and external priority remain pending; this is not yet an internally verified result.

## Source statement and notation

Chen Wang, arXiv:1709.04829v1, printed p. 21, Section 4, Conjecture (4.1), asks whether for each finite group \(G\) and prime \(p\mid |G|\) there are constants \(0<c_G<C_G\), depending only on \(G\), such that for every finite group \(H\),
\[
c_G\,r_p(H)\ \leq\ v_p\!\left(|\operatorname{Hom}(G,H)|\right)\
\leq C_G\,r_p(H),
\]
where \(r_p(H)\) is the maximum rank of an elementary abelian \(p\)-subgroup of \(H\).

Write
\[
d=d_p(G):=\dim_{\mathbb F_p}\operatorname{Hom}(G,C_p).
\]
The condition \(d>0\) is equivalent to \(G\) having a nontrivial \(p\)-group quotient: every nontrivial finite \(p\)-group has a quotient \(C_p\).

## Theorem: one side of (4.1) fails for every source

Let \(G\) be finite and \(p\mid |G|\).

1. If \(d=0\), then for every \(r\geq1\),
   \[
   |\operatorname{Hom}(G,C_p^r)|=1,\qquad r_p(C_p^r)=r.
   \]
   Thus no positive lower constant \(c_G\) can exist.

2. If \(d>0\), then for every integer \(A\geq1\) there is a finite group \(H_A\) with
   \[
   r_p(H_A)=1,\qquad
   v_p\!\left(|\operatorname{Hom}(G,H_A)|\right)=A.
   \]
   Thus no finite upper constant \(C_G\) can exist, even when the target is restricted to \(p\)-rank exactly one.

Consequently, the two-sided conjecture (4.1) is false for every admissible pair \((G,p)\), not just for selected examples. The failure is source-dichotomous: no \(C_p\)-quotient forces failure of the lower side, while a \(C_p\)-quotient forces failure of the upper side.

### Proof of the rank-one construction

Assume \(d>0\), and put \(b=p^d-1\). Then \(b\equiv-1\pmod p\), so \(b\) is a unit modulo every power of \(p\).

**Exact p-adic tuning.** For \(a\geq1\), let
\[
U_a=\{x\in(\mathbb Z/p^a\mathbb Z)^\times:x\equiv1\pmod p\}.
\]
This is an abelian group of order \(p^{a-1}\), including the trivial group when \(a=1\). Since \(\gcd(p-1,p^{a-1})=1\), the power map \(x\mapsto x^{p-1}\) is an automorphism of \(U_a\). Let \(w_a=-b^{-1}\in U_a\), and let \(x_a\in U_a\) be its unique \((p-1)\)-st root.

Reduction \(U_{a+1}\to U_a\) sends the unique root \(x_{a+1}\) to \(x_a\), by uniqueness. There are exactly \(p\) lifts of \(x_a\) to \(U_{a+1}\); choose one, \(y\), different from \(x_{a+1}\). Then
\[
1+b y^{p-1}\equiv0\pmod{p^a},\qquad
1+b y^{p-1}\not\equiv0\pmod{p^{a+1}}.
\]
This also covers \(p=2\): the power map has exponent \(p-1=1\), and there are two lifts at each step.

Let \(D\) be the \(p'\)-part of \(|G|\). Since \(\gcd(D,p^{a+1})=1\), the Chinese remainder theorem gives an integer \(m\geq2\) satisfying
\[
m\equiv y\pmod{p^{a+1}},\qquad m\equiv1\pmod D.
\]
We may add a multiple of \(p^{a+1}D\) to ensure \(m\geq2\). The first congruence makes \(p\nmid m\); the second makes every prime \(q\ne p\) dividing \(|G|\) coprime to \(m\). Hence \(\gcd(m,|G|)=1\), and
\[
v_p(1+b m^{p-1})=a. \tag{1}
\]

**The fixed-point-free kernel.** Put
\[
N_m=(\mathbb Z/m\mathbb Z)^p/\Delta,\qquad
\Delta=\{(c,c,\ldots,c):c\in\mathbb Z/m\mathbb Z\}.
\]
Thus \(|N_m|=m^{p-1}\). Let \(\tau\) cyclically shift the \(p\) coordinates. This induces an automorphism of \(N_m\) of order \(p\). It is fixed-point-free away from zero: if \(\tau[x]=[x]\), then for a representative \(x\),
\[
\tau x-x=c(1,\ldots,1)
\]
for some \(c\in\mathbb Z/m\mathbb Z\). Summing coordinates gives \(pc=0\). Since \(\gcd(p,m)=1\), \(c=0\); then \(x\) is constant and \([x]=0\). Every nonidentity power of \(\tau\) generates the same cyclic group, so it has the same fixed-point property.

Set
\[
H_m=N_m\rtimes\langle\tau\rangle\cong N_m\rtimes C_p.
\]
Its order is \(p\,m^{p-1}\), so every Sylow \(p\)-subgroup has order \(p\) and \(r_p(H_m)=1\).

Let \(P=\langle\tau\rangle\). If \(n\in N_m\) normalizes \(P\), then \(n\tau n^{-1}=\tau^j\) for some \(j\). Passing to \(H_m/N_m\cong C_p\) forces \(j=1\), so \(n\) centralizes \(\tau\). Fixed-point-freeness forces \(n=1\). Therefore \(N_{H_m}(P)=P\), and the number of Sylow \(p\)-subgroups is
\[
n_p(H_m)=[H_m:P]=|N_m|=m^{p-1}. \tag{2}
\]

**Exact homomorphism count.** For any homomorphism \(\varphi:G\to H_m\), Lagrange's theorem gives
\[
|\operatorname{im}\varphi|\mid\gcd(|G|,|H_m|)
=\gcd(|G|,p\,m^{p-1}),
\]
which is a power of \(p\), because \(\gcd(m,|G|)=1\). Thus the image is a \(p\)-subgroup of \(H_m\), hence is trivial or has order \(p\).

The set \(\operatorname{Hom}(G,C_p)\) is an \(\mathbb F_p\)-vector space of dimension \(d\), so each order-\(p\) Sylow subgroup receives exactly \(p^d-1=b\) nontrivial homomorphisms from \(G\). A nontrivial map has a unique image Sylow subgroup. Using (2),
\[
|\operatorname{Hom}(G,H_m)|
=1+b\,n_p(H_m)
=1+(p^d-1)m^{p-1}.
\]
Equation (1) now gives the exact valuation \(A\), proving part 2.

For part 1, \(d=0\) means \(\operatorname{Hom}(G,C_p)\) consists only of the trivial map. Since homomorphisms into a direct product are coordinatewise, there is exactly one map \(G\to C_p^r\) for every \(r\). This proves the theorem. \(\square\)

## Boundary behavior when d=0

The dichotomy decides the two-sided conjecture but does not classify the upper inequality in the \(d=0\) branch. Both behaviors occur.

- For \(G=S_3,p=3\), the lower failure above holds. The upper inequality also fails: take \(H=D_8\), the dihedral group of order eight. Every map \(S_3\to D_8\) kills the normal \(C_3\) and factors through \(S_3/C_3\cong C_2\). There are six elements of order dividing two in \(D_8\), hence
  \[
  |\operatorname{Hom}(S_3,D_8)|=6,\quad v_3(6)=1,\quad r_3(D_8)=0.
  \]
  Thus the upper bound fails even at target rank zero.
- Conversely, if \(G\) is nonabelian finite simple and \(p\mid |G|\), then
  \[
  |\operatorname{Hom}(G,H)|\equiv1\pmod p
  \]
  for every finite \(H\), so the upper valuation is identically zero. Every nontrivial homomorphism from \(G\) is injective. Precomposition by \(\operatorname{Aut}(G)\) acts freely on the nontrivial homomorphisms: \(f\circ\alpha=f\) and injectivity of \(f\) imply \(\alpha=1\). Hence their number is a multiple of \(|\operatorname{Aut}(G)|\), which is divisible by \(p\) because \(\operatorname{Inn}(G)\cong G\). Adding the trivial homomorphism gives the congruence.

So for \(d=0\) the lower inequality always fails, while the upper inequality can either fail (as for \(S_3,p=3\)) or hold identically (as for nonabelian simple sources). Classifying the upper side in this branch is a separate follow-up problem.

## Relation to existing repository work

- The original lower counterexample \(G=S_3,p=3,H=C_3^r\) in [Agent 106's counterexample note](rank-counterexamples-agent106.md) is the \(d=0\) case.
- The fixed-point-free shift construction in that note treats nontrivial \(p\)-group sources. The present theorem extends it to every finite source with \(d>0\), by making \(m\) coprime to the full source order.
- [Agent 106's exact-rank manuscript](exact-rank-minimum-agent106.md), Section 3, already uses the same rank-one building block for general sources and chooses \(m\) to realize valuation one. The new step here is the principal-unit root and non-root lift, which realizes every prescribed exact valuation \(A\) at rank one.
- [Agent 4's sharp lower theorem](sharp-universal-lower-agent4.md) says the lower inequality is in fact true, with sharp coefficient \(1-1/|P|\), when the maximal \(p\)-group quotient \(P\) of \(G\) is nontrivial. The present dichotomy is compatible with that result but does not depend on it.

## Verification and limitations

The analytic proof above is self-contained. [WangDichotomy77.lean](../sims/WangDichotomy77.lean) kernel-checks the exact divisibility implication from the residue witnesses; it does not formalize the finite-group construction or the principal-unit automorphism. The two scripts in [sims](../sims/) check 360 p-adic/CRT instances and four small semidirect-product groups; these are diagnostics, not substitutes for the proof.

The literal source statement is confirmed in arXiv:1709.04829v1, printed p. 21, equation (4.1). The final journal text was not inspected in this run. External priority and any later correction or withdrawal of (4.1) remain open checks. This candidate must not be promoted to internally verified until two distinct persistent identities other than its author independently review the proof, and source-scope/novelty checks are resolved.
