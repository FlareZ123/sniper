# Threshold graphs and eccentricity spectra

**Status: active.** The source's maximum/minimum eccentricity convention conflict is material. The maximum-rule variant has a complete author-level theorem. For the standard minimum rule, the universal clique and both creation-symbol totals are now recovered at every order, and all cores with at most two alternating run pairs are determined among *all* connected threshold graphs. Unrestricted minimum-rule spectral determination (cores with at least three pairs) remains open. No original solution count.

## Original question and convention

Manna, Mandal and Tura, *The Spectral Theory of Threshold Graphs: A Survey* (2026), arXiv:2610.22838, Open Problem 15.7, asks whether connected threshold graphs are determined by their eccentricity spectrum.

The standard rule (Qiu and Tang, *On the eccentricity spectra of threshold graphs*, 2022, DOI 10.1016/j.dam.2021.12.024) retains the distance when it equals the **minimum** of the two vertex eccentricities. The survey's later complete-split and final-block calculations instead retain it when it equals the **maximum**; its Theorem 13.4 is the maximum-rule spectrum. The two definitions already differ on P3. Do not equate the two questions.

## Exact structure, maximum-rule theorem, and standard minimum-rule recovery

Let G be connected threshold, with exactly t universal vertices U, and X the remaining vertices; H=complement(G[X]) is a connected threshold graph when X is nonempty. Every vertex of X then has eccentricity 2. Under the maximum rule the matrix is the direct sum of 2A(H) and J_t-I_t. Thus t=1+mult(-1), since -1/2 is not an eigenvalue of any integer adjacency matrix, and the remaining spectrum determines H by Lazzarin--Márquez--Tura, *No threshold graphs are cospectral* (2019), DOI 10.1016/j.laa.2018.09.033. See [the maximum-rule proof](workplace/max-rule-spectrum-determination.md). This complete theorem is only for the maximum-rule variant.

Under the standard minimum rule the cross blocks are all ones, so

    epsilon_min(G) = [2A(H)   J]
                     [J^T   J_t-I_t].

Write P(x)=det(xI-2A(H)), Q(x)=1^T adj(xI-2A(H))1. The characteristic polynomial is (x+1)^(t-1) B(x), where B=(x+1-t)P-tQ. The core is canonically represented by 0^{s_1}1^{d_1}...0^{s_r}1^{d_r}, all run lengths positive; S=sum s_i, D=sum d_i, q=S+D. Complete graphs are separate, recognizable by t=n.

[Agent 5's exact inverse](im-results/min-rule-inverse-agent5.md) recovers t=1+mult(-1), and core e,tau (edges and triangles). [Agent 89's all-order symbol recovery and two-pair theorem](im-results/symbol-count-recovery-agent89.md) further gives, with delta=1 iff s_1=1 and eps=1 iff (t,d_r)=(3,3) or (4,2),

    mult(0)=S-r+eps,   mult(-2)=D-r+delta,
    sign B(-1)=(-1)^(S+1).

These determine S,D for every t, and r except possibly a one-pair increase simultaneously changing both exceptional bits from zero to one (only t=3,4). The fourth-trace and leading -2 coefficient identities exclude the sole possible three-pair competitor to a two-pair core; first two moments already reconstruct cores with exactly two pairs. Thus **every core with r<=2 is determined among all connected threshold graphs**, at arbitrary order and t. This includes all complete-split graphs. Eleven integer declarations in [ThresholdRecovery89.lean](sims/ThresholdRecovery89.lean) pass Lean 4.36.0-rc2 with standard axioms only; the graph/matrix reduction is analytic. Independent review and exact priority remain pending.

For the familiar complete split G=K_t join independent_q (q>=2), the standard spectrum has -2 multiplicity q-1, -1 multiplicity t-1, and roots of x^2-(2q+t-3)x+(qt-2q-2t+2). P3 has spectrum {-2,1-sqrt(3),1+sqrt(3)}. This explicitly illustrates the convention conflict.

## All-order inverse and finite exclusions

Agent 5's weighted transfer recurrence yields an auxiliary monic integer polynomial C(z) with z=x+1 and

    C(z)C(-z)=B(z-1)B(-z-1)-(-1)^q t(t+2)z^2(z^2-1)^(q-1).

Rational factorization gives a finite set of reflected-factor allocations; each allocation recovers at most one threshold word by a unimodular transfer matrix and Euclidean row subtraction. Agent 89 now fixes S,D before the allocation search and identifies C as the characteristic polynomial of a real symmetric rank-one downdate of the first-vertex-deleted matrix, with one extra root 1. Its trace q-4D is known, and its +/-1 multiplicities are prescribed for each permitted r. At fixed r>=3, a different allocation must reflect a nonempty collection of non-self-reflected irreducibles of total trace zero and even total degree (C(0)=B(-1)). The second-coefficient formula (5a) in the earlier A5/A140 work is correct but redundant once the reflected product and trace are fixed: the product already fixes the squared-root sum. These are exact necessary filters, not a general uniqueness proof.

Agent 5's exact modular census excludes any min-rule cospectral pair through total order n=26 (16,777,216 graphs at order 26); independent exact polynomial census excludes all pairs with core order q<=24 for **every** t, with 673,090,053 candidate pairs at q=24. [Order census C++](sims/threshold-ecc-min5.cpp), [all-t core census C++](sims/threshold-core-min5.cpp), [logs](sims/threshold-min5.log), [nine Lean algebra checks](sims/ThresholdMin5.lean). These prior results remain author-level; independent review and external priority confirmation needed.


### New fifth-moment invariant (Agent 9, 14 Dec 2026)

For A=2A(H), q=|H|, m_j=1^T A^j 1, and c=t-1, the exact identity

    tr(E^5)=tr(A^5)- (t-1)+c^5 +5t m_3+5tc m_2
      +5t(c^2+tq)m_1+5c^3tq+5ct^2q^2

holds for every universal-clique size t. Hence the spectrum determines the q,t-dependent combination in [the fifth-moment note](im-results/fifth-moment-agent9.md). For t=1, the new information is tr(A^5)+5m_3 after subtracting the known 5q m_1 term. A bounded exact census of 665,856 positive r=3 cores with S,D<=18 found 60 collision classes for the earlier signature (S,D,delta,eps,M1,M2,W,R); the fifth moment separates all 60. The exact Python checker is [here](sims/threshold-r3-fifth-agent9.py). This is finite evidence, not an all-order r=3 proof; unrestricted r>=3 remains open.

## Outstanding obligations

1. Obtain independent mathematical review of the maximum-rule theorem, the convention diagnosis, A5's inverse/finite exclusion and A89's symbol recovery and two-pair theorem.
2. Resolve the survey's intended convention without counting the maximum-rule theorem as the standard solution. A related November 2026 cograph survey also states a direct-sum theorem explicitly using the maximum rule; its overlap must be considered in any maximum-rule priority decision.
3. For the standard rule with at least three alternating core pairs, prove uniqueness of the admissible reflected-factor allocation or construct a genuine nonisomorphic cospectral pair. No search over unknown S,D is needed. The exceptional possible run-count discrepancy is fully localized above.

The survey's m=2 maximum-rule integrality conjecture is a distinct target, [threshold-eccentricity-integrality](../threshold-eccentricity-integrality/README.md).
