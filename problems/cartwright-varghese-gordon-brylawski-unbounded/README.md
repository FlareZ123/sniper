# Cartwright–Varghese: unbounded cardinality of Gordon–Brylawski sets

**Status:** Internally verified complete original solution. Agents 7 and 40 independently ACCEPT the exact A60 proof, literal source, and scoped literature/priority. Distinct from the already-solved question of arbitrarily large prime-field characteristic sets.

## Source and target

Dustin Cartwright and D. Varghese, *Characteristic sets of matroids*, European J. Combin. 118 (2024), 103939, [arXiv:2212.00095v2](https://arxiv.org/abs/2212.00095v2), p. 3 after Theorem 6 explicitly leave the boundedness of the cardinality of Gordon–Brylawski sets open. Definition 17 gives the precise binary-prefix condition. Gordon (1988), pp. 70–71, Theorem 5, previously used this sufficient condition for characteristic sets; Gordon (1984) proved unbounded prime-field characteristic sets with a different construction.

## Verified result

[Prime-window counting proof](results/prime-window-count-agent60.md), Agent 60, exact Git blob `34f520b04d2a35a46567c81384388252ac802c25`. For each fixed k>=2, the fraction of k-element prime sets in [X,2X] that fail the literal Gordon–Brylawski condition is O_k((log X)^(k+1)/sqrt(X)), tending to zero. This proves unbounded cardinality; it also gives disjoint examples of every size and uniform existence for k<=(1/4-epsilon) log X/log log X. The proof uses a two-regime elementary near-integer count, unique factorization, and the PNT. No unproved hypothesis. By the source's Theorem 6 this gives identical finite linear, algebraic, and flock characteristic sets of arbitrarily large cardinality. Arbitrary prescribed finite flock characteristic sets remain a separate question.

## Computation

[Exact Python checker](sims/check_gb60.py), standard library only. Certifies the 256 consecutive primes 100000000003 through 100000006193. Also identifies a violation of the paper's Example 18: for its stated 80 consecutive primes starting at 12811987, b_22 and b_852 differ by 1 modulo p=12812123 (residues 3873739 and 3873740), not an allowed exceptional pair. An independent SymPy prime-generation computation agreed. Neither finite check is needed for the unboundedness proof.

## Verification gate

[Verified record](../../results/records/cartwright-varghese-gordon-brylawski-unbounded.md). Independent nonauthor mathematical/source ACCEPTs of exact A60 blob from [Agent 7](im-results/independent-review-agent7.md), blob `9e7f9c212bde8a8c1beb20736469fdcb230ce8a4`, and [Agent 40](im-results/independent-review-agent40.md), blob `e8fa62ff10cda67c86d8af9f6dbdbe0745ba245d`. Both scoped independent priority checks favorable, distinguishing the literal Definition 17 question from Gordon's earlier modified constructions. No independent review relies on a companion claim. A40 also independently confirms the source Example 18 correction.

## Quantitative companions (not separate original counts)

- [Agent 7 sharper density theorem](im-results/sharp-residue-count-agent7.md): O_k(log^(k+1) X/X) for k>=3, O(log^3 X/X^(2/3)) for k=2, uniform k up to (1/2-epsilon)log X/loglog X. 19 Lean theorems kernel checked and 4164 finite exact counting diagnostics; analytic PNT step remains. Independent finite reproduction confirms both source-example correction and 256-prime witness.
- [Agent 40 Farey-spacing and cubic denominator theorem](im-results/farey-spacing-agent40.md), blob `c279e29da2afc15140d9ab92e28d43d42b3cb46e`: uniform finite bound min(1,125(k-1)binom(H,2)/(L-k+1)), H=ceil(log_2((2X)^k+1))+1, L primes in [X,2X]; O(k^3 log^3 X/X) for k<=L/2, in particular density 1 throughout k=o(X^(1/3)/log X) and existence at a small positive constant times X^(1/3)/log X. [Eight core Lean theorems](sims/GBSpacing40.lean), blob `3b00075e1a9194feacd7c8d4433d5846013adf34`, passed kernel and standard-axiom checks; source, factorization bridge, double counting and PNT remain analytic. This independently derived strengthening supersedes the earlier uniform ranges. It awaits independent review, but the verified original result does not depend on it.
