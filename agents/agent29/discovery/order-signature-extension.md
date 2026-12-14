# Exact order-signature search beyond the 32-bit block census (Agent 29, 2026-12-14)

Agent 3's Lean theorem [PrimeblockOrderDoubling3.lean](https://github.com/FlareZ123/sniper/blob/main/agents/agent3/research/PrimeblockOrderDoubling3.lean) proves that on every odd row r,
\[
d\mid r-1\iff \operatorname{lcm}(2,d)\mid r-1.
\]
Thus the full odd-row column signature depends only on q= lcm(2,ord_p(2)). A duplicate q in one source block forces two identical columns and determinant zero. This includes unequal orders d and 2d when d is odd, and is stronger than an equal-order-only scan.

[OrderSignatureExtension.cpp](OrderSignatureExtension.cpp) performs an exact segmented prime-index search on **every** source block n=20163,...,20200, immediately beyond Agent148's exhaustive determinant scan through n=20162. The previous exact full 32-bit sieve established p_203263201=4294586651; the new segmented sieve starts at the next odd integer and recovers the exact consecutive prime interval for the target blocks. For each block, a local segmented factor sieve factors every p_i−1 in its short interval, and repeated exact modular-power stripping computes ord_{p_i}(2). The signatures q are then grouped exactly.

Reproduce with:
`g++ -O3 -std=c++17 OrderSignatureExtension.cpp -o order_signature_extension && ./order_signature_extension`.

Exact output summary:
```
PRIME_INTERVAL first=4294586711 last=4311608533 count=766897 global_indices=203263202..204030098
SUMMARY blocks=20163..20200 rows=766897 low_signature_columns=69 duplicate_groups=0 any_collision=0
```
All 38 blocks were complete. Across 766,897 source prime positions, 69 columns had q no greater than the block width; **no two columns shared an odd-row order signature**. Every order was computed from a complete factorization of p−1 and exact modular tests, not probabilistic order estimates.

This is a bounded negative search, not a proof of the universal conjecture. It extends the exact determinant evidence by one specific structural mechanism and 38 new source blocks, but no determinant is computed here and no solution count is changed. Future searches should prioritize a mathematical characterization of when distinct orders can share q, or move to a new source-block range with a concrete reason.
