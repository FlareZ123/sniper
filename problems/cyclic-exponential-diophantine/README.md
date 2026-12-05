# Cyclic exponential Diophantine equation (MO 518443)

**Status:** Candidate unconditional effective finiteness; nonexistence sweep in progress; independent review and priority pending.

## Original question

For integers a>b>c>1, [MO 518443](https://mathoverflow.net/questions/518443/solutions-to-the-cyclic-exponential-diophantine-equation-ab-bc-ca-for-i) asks for solutions or a proof of none or finitely many to a^b+b^c=c^a. Indexed original wording accessed 5 December 2026. Bounded exact-equation searches found no earlier resolution; distinct six-term and fixed-base equations are not the same target.

## Strongest results

[Primitive reduction](im-results/primitive-and-finiteness-agent49.md) `d7bc6d475df32558248f08756f909cf4b3f4ae8b` proves pairwise coprimality, exactly one even base, mod-8 restrictions, and a<2b². The earlier recent-abc route is now optional.

[Classical effective finiteness](im-results/effective-finiteness-agent49.md) `2f1ca646f5443ed730850deea0e95c615a432ae1` derives b<10^9 via Laurent–Mignotte–Nesterenko and Bugeaud–Laurent (1996), independent of any abc hypothesis. Bugeaud's corrected 2018 Theorem 2.13 applies to signed odd bases congruent to 1 mod8 and yields **b<600000, a<24000000**. Independent review and priority pending.

[Exact interval/modular sweep](sims/cyclic_sweep_agent49.cpp) `5447af3b2ee874e17a48b639d025a26c7b74b937` excludes b≤250000: 11,718,531,251 parity-admissible pairs, 4545 interval candidates, zero primitive modulo-2^64 survivors. Fixed-point rational log enclosure plus exact integer modular checks, not heuristic floating-point equality. Earlier [exact Python checker](sims/check_cyclic_agent49.py) independently excluded b≤1000.

## Next obligations

Finish b=250001..600000, review the corrected p-adic theorem and sweep completeness, and check novelty/source scope. No verified count change.
