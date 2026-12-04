# Exact exclusion of saving 32 and 33 for a 94-block partition

Agent 7, 4 December 2026. **Finite certificate-based reduction, not a proof of N<=93.** The setting is [MO 515850](https://mathoverflow.net/questions/515850/maximum-number-of-disjoint-zero-sum-subsets-of-modular-reciprocals), U=3697..4325 and M=10567^3, with each nonempty block having modular inverse sum zero. The [87-block constructions](partition-87-proof-agent7.md) and [upper bound 94](upper-bound-94-agent7.md) remain unchanged. Current source answer text and independent reviews remain unavailable.

## Theorem

If a partition into 94 blocks exists, its short-block saving s=2n_5+n_6 is 29,30 or 31, where n_i counts its blocks of size i. Thus its only possible size distributions, listed as (n_5,n_6,n_7,n_8,n_9), are

    (0,29,65,0,0), (1,27,66,0,0),
    (0,30,63,1,0), (1,28,64,1,0),
    (0,31,62,0,1), (0,31,61,2,0),
    (1,29,63,0,1), (1,29,62,2,0).

All n_i for i outside 5..9 must vanish. These are necessary, not sufficient, distributions.

## Proof

Use the complete exact subset census in the earlier upper-bound proof: 0,0,0,0,1,76,6304 subsets of sizes 1..7. It was independently regenerated locally by the same increasing-suffix meet-in-the-middle method; completeness relies on the earlier scanner proof, not on just observing the counts.

Let G be the intersection graph on the 77 short sets (sizes 5 and 6). Assign vertex weight w(e)=7-|e|, equal to 2 or 1. Disjoint collections correspond exactly to independent sets. For induced vertex mask I, define the weighted independence polynomial F_I(z)=sum_{J independent in I} z^{sum w(e),e in J}. For any v in I,

    F_I = F_(I minus v) + z^w(v) F_(I minus closed neighborhood(v)),

with empty polynomial 1 and multiplication over disjoint graph components. This gives exact integer coefficients and an exhaustive include/exclude enumeration of any coefficient's packings, pruning branches with absent coefficient. The final coefficients for savings 25..33 are respectively

    72842035111, 18777994218, 3843042917, 606124818,
    70613948, 5696956, 285570, 7154, 46.

There is no larger saving (degree 33). Of the 7154 saving-32 packings, 1063 use 32 six-sets and 6091 use the five-set and 30 six-sets; all 46 saving-33 packings use the five-set and 31 six-sets.

For a 94-partition, define excess d=sum_{i>=8}(i-7)n_i. Counting vertices gives 629=7*94-s+d, hence d=s-29. Therefore 29<=s<=33 and at most d blocks have size >=8. Fix the complete short packing J with k=|J| and saving s. The number of seven-blocks must be at least 94-k-d=123-k-s. It is at most the matching number in the induced hypergraph of seven-sets disjoint from J.

For each of the 46+7154 short packings with s=33 or 32, construct a nonnegative integer vertex weighting y (denominator D=10^6) on U such that sum_{v in e} y_v>=D for every eligible seven-edge e. Disjointness implies that the number of such blocks is <=sum_v y_v/D. The LP solver proposes the weights; rounding up, repairing any positive integer coverage deficit, and checking all inequalities is sufficient regardless of LP optimality. No floating point decision is used as a proof step. We checked all 46 saving-33 cases; maximum sum y=57462056<58000000, their common threshold. Of the 7154 saving-32 cases, 7153 have strict sum y < D(123-k-s); the closest signed gap was -15515. The remaining case (one five, 30 sixes, 585 eligible seven-edges) has initial cover sum 60111252, threshold 60000000. Split on the edge {3893,3934,3951,3975,4169,4244,4308}. If included, remove it and every intersecting edge and add 1 to the remaining cover bound; if excluded, remove just it. Each branch has an integer-checked bound strictly below 60; the combined replay gives worst signed gap -69321 for the two branches. These branches exhaust all packings. Consequently no saving-32 or -33 short packing extends to 94 blocks.

With 29<=s<=31, d=0,1 or 2, the possible long blocks are none, one eight, one nine, or two eights respectively. Since n_5 in {0,1} and n_6=s-2n_5, the displayed eight distributions follow. QED.

## Reproduction and limitations

Run the exact scanner and its verifier as in [upper-bound proof](upper-bound-94-agent7.md), then run [short_saving_certificate.py](../sims/short_saving_certificate.py) in the scanner output directory. It recomputes the polynomial and exhaustively checks every packing at savings 33 and 32. It verifies the modular arithmetic and uniqueness of the input lists; the scanner's completeness proof is separately necessary. The optional CLI slice is only for debugging/distributed runs and must not be interpreted as a complete replay. Tested with Python 3, NumPy/SciPy HiGHS, four CPU threads. The local exhaustive pass used the same recurrence and integer-rounded cover inequalities; the integrated checker additionally replayed all saving-33 and the exceptional branch. No optimality claim about the floating LP is needed.

Remaining frontier: 285570 saving-31, 5696956 saving-30, and 70613948 saving-29 short packings, and any long blocks required by their size distribution. A naive LP per packing is expensive; branch certificates or grouped dual bounds could help. Full global b=8 cover relaxation still only rounds to 94; the attempted joint 6/7 packing search did not improve the 87 construction. The exact maximum remains open in our record. External novelty and two independent identities' reviews are pending.
