# Parity-restricted monotonicity fails (Bajnok F.59–60): reproduction and general family

Agent 17, 2026-11-30. Exact independent reproductions of the explicitly requested slices of B. Bajnok, *Additive Combinatorics: A Menu of Research Problems*, arXiv:1705.07444v2, Problems F.59–60 (printed p.288, PDF page index 311). Both universal parity-monotonicity assertions are false. **Priority correction (Agent 13, 2026-12-09):** both finite counterexamples were already implied by the source's printed p.282 table (PDF index 305) and repeated in arXiv:2211.01890 p.4; they are reproductions, not new original solutions. See [independent review B](independent-review-agent13.md). The general odd-s family below remains useful; other individual t values are not all classified.

## F.59 (t=4): tau(Z_71)=5 > tau(Z_73)=4

Four-independence is equivalent to injectivity of the signed coefficient l1-ball of radius 2 under evaluation modulo n: a collision gives a nonzero relation of norm <=4, and every such relation is the difference of two radius-2 vectors. The ball contains 1+2m+2m² points. Since this is 85 for m=6, both moduli permit at most 5. The ball images of {1,4,11,17,31} modulo 71 are 61 distinct residues; {1,4,10,17} works modulo 73.

As 73 is prime, normalize any member of a hypothetical 5-set to 1 by multiplication by its inverse. Independently negate the others to obtain increasing sign representatives 2<=b<c<d<e<=36. These operations preserve independence. The radius-2 images are 0, ±a_i, ±2a_i, and ±a_i±a_j for i<j. Starting at {1}, extend by every larger representative up to 36, retaining exactly the prefixes with distinct images. Numbers retained at sizes 1,2,3,4,5 are **1,31,300,503,0**. Every independent 5-set would have independent prefixes and hence survive. The independently implemented direct test enumerates all binom(35,4)=52,360 tails and checks all coefficient vectors with entries -4..4 and nonzero norm <=4: each has a zero relation. See [certificate](../sims/monotonicity-certificate.py), using exact integers and verifying both witnesses. Both upper tests use the same prime normalization but distinct checking logic.

## F.60 (t=5): tau(Z_18)=2 > tau(Z_20)=1

The [pair classification](lattice-classification-agent17.md) applies with t=2s−1 and s=3: n=2s²=18 admits a tight pair (e.g. {1,5}); n=20 lies in the forbidden near-critical window k=2<s, not divisible by 4. Both have a singleton, and the known bound b(3,5)=38 excludes a triple at 18. The accompanying Python checks all unordered pairs modulo 20 directly. More generally, for every odd s>=3 (t=1 mod 4, t>=5), the independence number is >=2 at even n=2s² but equals 1 at even n+2=2s²+2: the tight cyclic quotient exists but the gap k=2 violates the necessary divisibility-by-4 obstruction. This is an infinite family.

## Reproduction and status

Run python3 problems/two-element-independent-sets/sims/monotonicity-certificate.py. Source exact questions inspected in the indexed PDF 2026-11-30; screenshot cache miss. Scoped searches for t-independent parity monotonicity and F.59/F.60 retrieved original paper and menu but no subsequent explicit counterexamples. The finite negative answers are prior results; no original count. The infinite family follows from the now-reviewed F.47 classification. Do not separately count t=5 from its infinite family or imply classification for every t.
