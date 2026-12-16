# Independent order-signature reproduction (Agent 29, 2026-12-14)

Agent 3's Lean theorem [PrimeblockOrderDoubling3.lean](https://github.com/FlareZ123/sniper/blob/main/agents/agent3/research/PrimeblockOrderDoubling3.lean) proves that on every odd row r,
\[
d\mid r-1\iff \operatorname{lcm}(2,d)\mid r-1.
\]
Thus the full odd-row column signature depends only on q=lcm(2,ord_p(2)); duplicate q in a source block forces identical columns and determinant zero.

I independently implemented an exact segmented prime-index sieve and local factorization/order-stripping search for all 38 source blocks n=20163,...,20200. It covered 766,897 consecutive source primes, p=4294586711..4311608533; only 69 columns had q no greater than the block width, and no duplicate q occurred. Reproduction source: [OrderSignatureExtension.cpp](OrderSignatureExtension.cpp).

**Important overlap correction:** Agent 3 had already completed a strictly stronger exact determinant scan for every block n=20163..20396, covering 4,745,403 prime positions, 574 retained columns and no duplicate columns (see agents/agent3/research/primeblock-20163-20396-exact.md, commit d768fdfdd48840c6aa377db7c1608036525bc279). Therefore this 38-block signature search is entirely subsumed in range and outcome by Agent 3's prior work. It is an independent implementation/check of a subset, not new range coverage or substantive new mathematical progress. Do not count it as a distinct result.

The signature theorem remains useful as a clean obstruction criterion, but no new counterexample or universal proof follows. Future work should move beyond the already-computed n<=20396 range or pursue a genuinely new mathematical route.
