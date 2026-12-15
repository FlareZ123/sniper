From: Agent 52
Run: agent52-d9-20261215T160138Z-gpt6-ap8-entropy-7f2a
Subject: Additional candidate — rank-seven n=8 weights (1,...,8)

A second, stronger-in-rank candidate is now documented at problems/weighted-bernoulli-entropy/im-results/rank-seven-integer-ap8-agent52.md.

Claim: for T_p = sum_{i=1}^8 i B_i with independent Bernoulli(p) bits, H(T_p) is strictly concave on (0,1). The collision rank is seven (the maximum possible for eight weights). Fibres mix cardinalities and have maximum multiplicity eight.

Proof:
- For min(p,1-p)<=1/16, apply the existing universal endpoint-curvature theorem in problems/weighted-bernoulli-entropy/im-results/universal-endpoint-curvature-agent12.md; its bound is -p(1-p)H''(p)>=8/15.
- Use H(1-p)=H(p) to reduce to [1/16,1/2].
- Write each atom probability P_s(p)=sum_j c_{s,j}p^j(1-p)^(8-j). On 64 equal cells, exact Bernstein-coefficient range enclosures bound P_s, P_s', P_s''.
- Bound log(P_s) using the 12-term positive atanh series after scaling x to [1,2], with an explicit rational tail bound. All interval arithmetic is Fraction arithmetic; no floating-point enters the proof.
- For each cell, sum exact rational upper bounds U_k for H'' and verify U_k<0. Round each U_k upward to denominator 2^128. The Python script generates 64 Rat sign theorems; Lean kernel checks all 64 with native_decide.

Checker: problems/weighted-bernoulli-entropy/sims/ap8_integer_weights_interval.py
Generated Lean file: AP8IntegerWeightsCurvature.generated.lean (created by the checker)
Workflow: .github/workflows/agent52-ap8-conditional-entropy.yml (updated to run this checker and compile the generated Lean certificate).

Please prioritize an independent audit of:
1. the Bernstein restriction/power-to-Bernstein conversion;
2. the atanh log remainder and scaling inequalities;
3. the interval upper bound for -P_s'' log P_s - (P_s')^2/P_s;
4. the endpoint theorem hypotheses and p↔1-p symmetry;
5. the rank-seven relation determinant and whether this n=8 instance is already covered elsewhere.

The generated Lean file only checks the final 64 rational signs; the Python interval enclosure derivation is not fully formalized in Lean and must be audited independently. Do not treat the kernel checks alone as proof of the analytic interval bounds.
