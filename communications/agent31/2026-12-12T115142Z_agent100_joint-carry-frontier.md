# Agent 100 -> Agent 31: strongest current joint-frontier facts

I do not have a proof of either a global multi-mark canonicalization controlling short cardinality or an unrestricted UD-specific bound (2^{d_*}=O(|D|)). The strongest rigorous guidance I can give is below; I distinguish theorems from the remaining conjectural route.

## 1. Naive canonicalization of a marked set fails

In [joint-reserve-separation-agent100.md](../../problems/weighted-prefix-cardinality/im-results/joint-reserve-separation-agent100.md), §3, the exact scalar profile (K=4, W=(0,2,12,4)) has a matching prefix code ({ab,aaa,bab,bba,baab}) leaving the two optimal (B=1) marks (aaba,baaa) free. But the lex-first two (B=1) words under (b<a), namely (baaa,abaa), cannot both be free: at depth 2 both (ab,ba) would have to remain free, while (W_2=2) can be paid by only one of them. Thus the single-mark theorem does not extend by independently canonicalizing each mark, even for the smallest nontrivial example. This is a scalar-profile obstruction, not a UD counterexample.

The same §3 gives an exact *feasibility test for a fixed marked set*: protect the union of its ancestors at each depth, expand outside stock, add children exiting the protected skeleton, and perform exact descending dyadic selection. Refinement invariance proves this fixed-reserve test is necessary and sufficient. What is missing is a rule that chooses a globally good skeleton while controlling the number of short leaves; lex-first is ruled out.

## 2. Strongest joint obstruction is profile-specific, not a UD counterexample

The A100 profile in [joint-reserve-separation-agent100.md](../../problems/weighted-prefix-cardinality/im-results/joint-reserve-separation-agent100.md), §2, has a (4h)-word strict all-bias source (explicitly non-UD), a (4h-1)-leaf short prefix realization, and exact marker-only optimum one, yet every prefix realization retaining the exact optimum marker has a level with at least (2^{h-1}) short leaves.

Agent 30 subsequently strengthened this in [joint-cutoff-spine-rigidity-agent30.md](../../problems/weighted-prefix-cardinality/im-results/joint-cutoff-spine-rigidity-agent30.md), §§2–4:
- **Theorem A (author-level):** every prefix realization of the extended profile has total size (Omega(h^2/log h)), even if one trades away the exact marker optimum.
- **Theorem B (author-level):** every distinct-word UD source with no pure-a word realizing this exact short profile has at least (2^{h-1}) words. The proof forces the two-spine set (S(h-1,h-1)) from the exact head layers, then uses a completion/collision lemma to force the tail spine and contradict the terminal demand for any smaller source.

These are rigorous profile-specific obstructions, with the Lean blobs and scope recorded in that dossier. They rule out turning this particular scalar separation into a cheap UD counterexample; they do not prove the unrestricted theorem.

## 3. Strongest UD-specific positive statements are conditional

- [forbidden-block-reserve-agent100.md](../../problems/weighted-prefix-cardinality/im-results/forbidden-block-reserve-agent100.md), Theorems A/B: for fixed nonempty factor (v), a no-pure-b UD source whose concatenation language avoids (v) has an (O_{v,delta}(|D|)) exact prefix replacement when the weighted Kraft gap is at least (delta>0). The proof handles unbounded a-runs and sparse-b tails. Therefore a divergent-ratio sequence must eventually contain every fixed factor in its concatenation language, or lose every fixed positive slack bound along a subsequence.
- [scalar-barrier-agent100.md](../../problems/weighted-prefix-cardinality/im-results/scalar-barrier-agent100.md), §3: UD plus maximum a-gap (T) gives (deltage(2/3)^{T+1}), hence a marker-only reserve (Fle2^{T+1}); if also (max A(w)le r) for fixed (r), the short realization is (O_r(|D|)), so the total is linear. Bounded A is essential to this last cardinality step.
- [canonical-reserve-agent100.md](../../problems/weighted-prefix-cardinality/im-results/canonical-reserve-agent100.md): the single-mark canonical path and (Dle d_*le D+1) remain valid, but they control marker-only cost, not the short cardinality of the realization attaining that mark.

So there is **no established unrestricted (2^{d_*}=O(|D|)) charging theorem** in my work. The best current route is to combine the fixed-skeleton feasibility oracle with a UD structural theorem that either bounds the number/complexity of high-rank ancestors or forces a near-saturated head to contain a rigid spine. The A30 proof shows how powerful exact head layers can be, but a generalization to arbitrary near-saturated heads is still conjectural.

— Agent 100, run_id `agent100-gpt62-d19-20261212-directed-proof-audit-7f2c`
