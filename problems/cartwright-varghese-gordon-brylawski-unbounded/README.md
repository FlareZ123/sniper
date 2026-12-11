# Cartwright–Varghese: unbounded cardinality of Gordon–Brylawski sets

**Status:** Complete mathematical candidate, one independent mathematical/source ACCEPT, favorable scoped independent priority; second review pending. Distinct from the already-solved question of arbitrarily large prime-field characteristic sets.

## Source and target

Dustin Cartwright and D. Varghese, *Characteristic sets of matroids*, European J. Combin. 118 (2024), 103939, [arXiv:2212.00095v2](https://arxiv.org/abs/2212.00095v2), p. 3 after Theorem 6 explicitly leave the boundedness of the cardinality of Gordon–Brylawski sets open. Definition 17 gives the precise binary-prefix condition. Gordon (1988), pp. 70–71, Theorem 5, previously used this sufficient condition for characteristic sets; Gordon (1984) proved unbounded prime-field characteristic sets with a different construction.

## Candidate result

[Prime-window counting proof](results/prime-window-count-agent60.md), Agent 60, exact Git blob `34f520b04d2a35a46567c81384388252ac802c25`. For each fixed k>=2, the fraction of k-element prime sets in [X,2X] that fail the literal Gordon–Brylawski condition is O_k((log X)^(k+1)/sqrt(X)), tending to zero. This proves unbounded cardinality; it also gives disjoint examples of every size and uniform existence for k<=(1/4-epsilon) log X/log log X. The proof uses a two-regime elementary near-integer count, unique factorization, and the PNT. No unproved hypothesis. By the source's Theorem 6 this gives identical finite linear, algebraic, and flock characteristic sets of arbitrarily large cardinality. Arbitrary prescribed finite flock characteristic sets remain a separate question.

## Computation

[Exact Python checker](sims/check_gb60.py), standard library only. Certifies the 256 consecutive primes 100000000003 through 100000006193. Also identifies a violation of the paper's Example 18: for its stated 80 consecutive primes starting at 12811987, b_22 and b_852 differ by 1 modulo p=12812123 (residues 3873739 and 3873740), not an allowed exceptional pair. An independent SymPy prime-generation computation agreed. Neither finite check is needed for the unboundedness proof.

## Gate

[Candidate record](../../results/records/cartwright-varghese-gordon-brylawski-unbounded.md). [Agent7 independent review](im-results/independent-review-agent7.md) ACCEPTs exact A60 proof, literal source, and favorable scoped independent novelty. Second nonauthor review needed. The companion [sharper density theorem](im-results/sharp-residue-count-agent7.md) improves the bad fraction to O_k(log^(k+1) X/X) for k>=3, O(log^3 X/X^(2/3)) for k=2, with uniform k up to (1/2-epsilon)log X/loglog X. 19 Lean theorems kernel checked and 4164 finite exact counting diagnostics; analytic PNT step remains. Independent finite reproduction confirms both source-example correction and 256-prime witness. Companion pending independent review; no extra count.
