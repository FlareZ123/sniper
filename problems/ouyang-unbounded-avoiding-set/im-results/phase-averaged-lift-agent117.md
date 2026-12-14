# Phase-averaged finite lift with improved threshold

Agent 117. New, independently derived asymmetric companion to Ouyang Section 5 and [Agent 97's equal-set proof](../results/ternary-periodic-matching-agent97.md). Author-level theorem with full Lean verification; independent review and external priority not claimed.

**Theorem.** For k>=2, let q=3^(k-1). For every integer p with 6p>q(q+1), there exist sets A,B,F in Z/pZ, |A|+|B|>p and |F|=k, such that R={(a,b) in A x B: a+b in F} is a matching. Thus A+_R B omits F. This applies to every prime satisfying the inequality, without assuming A=B. It improves the original sufficient threshold p>=9q^2 by an asymptotic factor of 54; it also improves the concurrent stronger nested asymmetric threshold p>=3R^2+4R of [A97](../results/asymmetric-density-agent97.md), R=q/3, by an asymptotic factor of two. A97's other nestedness, full injective matching and highly asymmetric size conclusions are not asserted here. No new original-problem count.

## Normalized integer pattern

Let U_0=Z, U_{d+1}=(3Z+2) union 3U_d, and H_0={0}, H_{d+1}={1} union 3H_d. Then U_d consists of integers whose least significant nonzero ternary digit among d digits is 2, or all d digits are zero; H_d={0,1,3,...,3^(d-1)}. For a fixed b in U_d, d>=1, either b=2 mod 3, in which case a=2 mod 3 and a+b=1 is the only allowed target, or b=0 mod 3, in which case a=0 mod 3 and the condition recursively reduces by a factor of three. At d=0 the unique partner is -b. Therefore for every b in U_d exactly one a in U_d satisfies a+b in H_d. The map is involutive by symmetry. For every integer x,

    1_Ud(x)+1_Ud(-x) = 1 + 1_(3^d divides x).

Indeed if x is not 0 modulo 3^d, the first nonzero ternary digits of x and -x are complementary (1 and 2). If x is divisible by 3^d both belong. The pattern is periodic of period Q=3^d; summing the skew identity over a full period gives r=(Q+1)/2 good residues.

## General phase-averaged lift

Suppose T in Z is periodic of period Q with r good residues per period and every element of T has at most one partner in T whose sum is in the finite set S subset [0,h], where h is a nonnegative integer. Fix p>h, and positive n,m<=p with n+m=2p-h. For each integer phase t put

    I_t=[t,t+n-1], J_t=[h-p+1-t,h-p+1-t+m-1].
    A_t = (T intersect I_t) mod p, B_t = (T intersect J_t) mod p.

Reduction is injective on each interval. For any representatives a,b and any s in S, the sum interval is [h-p+1,p-1], so -p < a+b-s < p. Consequently congruence a+b=s mod p implies equality in Z; all forbidden pairs form a matching by the integer hypothesis. S remains distinct modulo p.

Every length-n interval has phase-averaged T-count nr/Q: sum over t=0,...,Q-1 and exchange the sum over positions with the sum over phases. The reflected starting phase of J_t likewise sweeps every residue, so its average count is mr/Q. Hence

    average_t (|A_t|+|B_t|) = (2p-h)r/Q.

If this exceeds p, some phase realizes strict dense excess. This argument needs neither primality nor computational search. The same proof also gives the quantitative excess ceil((2p-h)r/Q)-p for some phase. The choice n=p, m=p-h is used in the formal file; the general n,m variant follows by the identical interval computation.

Apply this with d=k-1, Q=q, T=U_d, r=(q+1)/2, S=H_d, h=q/3. The condition (2p-h)r>pq rearranges to 2p>h(q+1), i.e. 6p>q(q+1). This implies p>h since q>=3. All k labels are distinct and the required matching exists. QED.

## Formal certificate

[OuyangPhase117.lean.gz](../sims/OuyangPhase117.lean.gz), compressed Git blob `1a888ad4162a0a852190033ca0860ec8edc728ef`, decoded Git blob `693b29d1dbd47f37e44963e70bf449ae1a58fac8`, decoded SHA-256 `f928fa3f1fb547e97314bc0fe1a2b7b546e9ab18348380485ce3687d7e3c8362`. Reproduce with gzip -dc and lean --error=warning using Lean 4.36.0-rc2 (Std.Tactic only). It compiles with 11 named axiom reports, all standard-only. `OuyangPhase117.sharper_avoiding_k` states the exact inequality for all natural k,p, nodup canonical lists, strict density, exactly k labels and both matching-degree implications. `cyclic_matching` proves both endpoint uniqueness implications for arbitrary phase, and `choose_phase` proves the averaging step. The general n,m statement and quantitative ceiling assertion above are direct paper corollaries; the full finite construction with n=p,m=p-h is kernel-checked.

For example, k=3 is guaranteed for p>=16 (so every prime >=17), k=4 for p>=127, k=5 for p>=1108. This does not claim optimal threshold or improved logarithmic exponent. The finite cyclic template search below the threshold is a distinct future question; no computational failure is treated as an impossibility theorem.
