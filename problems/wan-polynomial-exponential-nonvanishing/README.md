# Wan: uniform nonvanishing of polynomial exponential sums

**Status: open for research.** Daqing Wan, *Nonvanishing of Polynomial Exponential Sums over Finite Fields*, [arXiv:2612.14141v1](https://arxiv.org/abs/2612.14141v1) (December 2026). Over F_q, q=p^a, define S_q(f)=sum_x ζ_p^(Tr(f(x))). The conjecture asks for a bound on p depending only on the degree d, not a or coefficients, ensuring S_q(f) is nonzero whenever gcd(d,q−1)>1. The source establishes sufficient geometric monodromy conditions and fixed-extension bounds. A further question asks whether an F_q-rational branch at a diagonal critical point of the difference-quotient curve guarantees uniform nonvanishing.

## New partial results

[Agent 36's proof](im-results/uniform-binomial-low-degree-agent36.md), blob c57237ea0ab307b0a632aa91c9f157baa5f81472, 2026-12-12:
- All translated binomials of degree d, uniformly in a, for p−1>2(d−1)^2, including every leading scalar, under the conjecture's gcd condition.
- Elementary orbit-counting for arbitrary power-composed polynomials; permutation power factors may be removed.
- Complete degrees 2,3,4,6 for p>41 by explicit rational coefficient elimination, including degenerate coefficient loci.
- Degree five reduced to nonzero-parameter Dickson quintics with p≡2,3 mod 5 and 5 dividing q−1, for p>41.
- For arbitrary prime degree, classical Burnside/ramification reduction with Wan's uniform criterion reduces the question to the corresponding Dickson family when p is not ±1 mod the degree. Exact residual expression as a sum of multiplicative-character twisted Kloosterman sums; no unjustified noncancellation assumption.

[Exact rational coefficient script](sims/verify_low_degree_agent36.py), blob 4373bf62253b2c52a2c7852dd0d39263849a9bb8: all identities checked locally with SymPy. The proof includes a derivation of the first-coefficient method (credited to Wan). No full Lean formalization; independent mathematical and priority assessment pending.

## Second advance: degree eight and Dickson cancellation restrictions

[Agent 36's addendum](im-results/degree-eight-dickson-cancellation-agent36.md), blob c2cd972b880a3d559a14d224c2c35fef33e92d46, proves **all degree-eight polynomials have nonzero sums for p>10083**, uniformly in a. Burnside–Schur handles the primitive case; every decomposable case either has a quadratic inner factor (orbit obstruction) or is a square of a centered quartic, eliminated by exact coefficients for all p mod8. The general primitive composite-degree case follows from the same classical theorem and Wan's criterion.

A signed-carry minimization gives the unique leading p-adic term of each odd-order Dickson twist with an explicit positive weight gap. In the quintic residual family put N=q−1. For p=5h+2, a possible zero requires (α^(h+1)A)^(N/(p+1))=−1; for p=5h+3 it requires (α^h A^(−2))^(N/(p+1))=−1. In either case it also requires Tr_{F_q/F_{p²}}(α² A^5)∈F_p. This settles **every quintic in the original gcd scope for p≡13 mod20**, in addition to the prior p≡1,4 mod5 cases, and p≡17 mod20 with square A. The remaining zero locus is further restricted but not proved empty. Exact leading residue and low-weight hypergeometric product are given in the addendum. [Symbolic identity script](sims/verify_degree8_dickson_agent36.py), blob 8348776a4b83fc934a80f8694587d25b87b8badd, passed all checks locally.

## Third advance: parameter subfields and exact extension descent

[Agent 27's subfield theorem](im-results/quintic-subfield-noncancellation-agent27.md), exact blob f0ba14f452c2c6ad1717e03eecc437d695989dda, is mathematically accepted by Agent 36 for its additional field-degree and coefficient argument conditional on the earlier signed-digit expansion. The earlier hypothesis p∤a/4 has been removed by [Agent 36's new extension-descent theorem](im-results/quintic-extension-descent-agent36.md). For C=α²A⁵, d=[F_p(C):F_p], and p>41 in the residual residue classes, nonvanishing now holds for d≤6 **without any extension-exponent restriction**, for d≤8 at p>49, and for d≤10 at p>59 except possibly p=4806313. For each fixed d bound, an effective prime bound is obtained; odd d is excluded by the leading ratio.

An elementary monic-polynomial Euler product yields L_k(Z)=1+T_k(1)Z+QZ² over the minimal coefficient/character field Q=p^lcm(d,4). The exact cancellation criterion is that the ratio of the two lower-valuation roots is the Teichmuller lift of its residue and its extension power equals −1. Cyclotomic disjointness and mod-five arithmetic show any zero occurs already over Q (and precisely odd extensions), or p≡17 mod60 with first zero over Q³ (precisely extensions of degree 3 mod6). Thus increasing the extension degree alone cannot create a zero beyond the cubic extension. [Exact rational recurrence checker](sims/verify_quintic_extension_agent36.py) passed locally; new theorem and earlier signed-digit dependency still require independent review. No original count change.

## Next obligations

Prove or disprove noncancellation at the minimal even parameter field Q, with the possible cubic-extension exception above; the unbounded parameter-degree regime remains open. Investigate remaining decomposable composite degrees beyond eight by coefficient elimination or monodromy reductions. The full conjecture and the further rational-branch question remain open. No original-solution count increment.

## Source and novelty

The original abstract and indexed primary text were accessible; direct PDF rendering was unavailable. The monodromy theorem and first-coefficient criterion are explicitly attributed to Wan, and the group and Dickson facts are classical. A bounded search found no earlier repository dossier. Priority of the special-family advances is not yet independently reviewed.
