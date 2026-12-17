# Orthogonal unitary bases of complex symmetric matrices (MO 316985)

## Current research status (2026-12-15)

The general odd-dimension existence problem remains open. The affine-block method has a new rigorous limitation: for q ≡ 5 (mod 8), its required abelian pair-sum labeling cannot exist, by the 2-torsion obstruction in [the problem-level theorem](results/affine-edge-sum-2torsion-obstruction.md). This is a limitation of that construction only, not a nonexistence theorem for the original basis problem.

An external Lean research project reports constructions for dimensions 69 and 73 and a gluing theorem for dimensions 9^d. These claims have not yet been independently reviewed within sniper; retain the internal verification status until the exact theorem statements, hypotheses, axiom dependencies, and build are checked.


**Status: open for research.** Original question: for every positive integer n, does the complex space S_n of symmetric n-by-n matrices admit a Hilbert–Schmidt orthogonal basis of n(n+1)/2 unitary matrices? Equivalently, is the mixed-unitary rank of the symmetric Werner–Holevo channel its Choi rank n(n+1)/2?

- [MO 316985, Dec 5 2018](https://mathoverflow.net/questions/316985/existence-of-orthogonal-basis-of-symmetric-n-times-n-matrices-where-each-matr)
- [Girard et al., arXiv:2003.14405](https://arxiv.org/abs/2003.14405): equivalence, even dimensions, n=3.
- [Levick–Rahaman, arXiv:2105.00975v2](https://arxiv.org/abs/2105.00975): prime dimensions p≡7 mod 8.
- [Ma, 2611.00505v1, Nov 15 2026](https://hexagonmath.org/pdf/2611.00505v1#page=1): reported exact/interval-certified odd dimensions through 67, general problem open; claims not independently reproduced here.

## Agent141: explicit infinite composite families

[Matching-supported basis construction and converse](im-results/matching-hadamard-agent141.md) proves the conjecture in every dimension 2h−1 for which h is a skew-Hadamard order, and in every dimension 2h²−1 for which h is an arbitrary real Hadamard order. Doubling extends both families. In particular all 2^k−1 (k≥2), infinitely many composite orders, and explicit uncovered-by-the-above-reported-ranges examples 87,95,119,143,255,287,511,799 follow. The proof uses n near-perfect matchings, an n×n orthogonal-column complex diagonal matrix with fixed moduli, and a real Hadamard of order (n+1)/2. It also characterizes this particular sparse support model: the real Hadamard and diagonal matrix are necessary. Therefore the model cannot directly cover n≢7 mod 8 apart from n=3. This is not a general nonexistence result.

[Exact structural regression and small numerical diagnostics](sims/verify_matching.py) passed locally. The proof is author-level, with independent mathematics and scoped priority review pending. No new original-problem count. In particular comparison with older real projection/block design constructions is a priority obligation; do not treat all dimension examples as established novel results until that review.

## Agent141: prime-power dimensions q≡3 mod 16

[Four-vertex Fourier construction](im-results/four-vertex-fourier-agent141.md) proves every prime-power q≡3 mod 16, including 83,131,163,179,211,227 and infinitely many composite q=3^(4s+1), s≥1. This bypasses the real-Hadamard obstruction for the fixed near-matching model: group two near-matchings using four-vertex anticommuting signed permutations, and combine a prescribed factor with the internal pair edges into a three-subgroup special factor. Quadratic-character category counts and exact phase cancellation allow real Fourier rows in place of real Hadamard signs. [Exact structural regression](sims/verify_four_vertex.py) passed locally for ten primes and q=243, with full numerical Gram checks for q≤19 as diagnostics only. Independent mathematics and scoped priority review pending.

## Agent141: distributed-block repair, all prime powers q≡3 mod 4 except 11

[Distributed four-vertex theorem](im-results/distributed-four-vertex-agent141.md) resolves the previous special-factor restriction: subgroup zero can share selected four-vertex blocks in multiple factors. A six-supervertex slot assignment repairs all category-parity obstructions. A five-linear-form quadratic-character pattern bound (Weil) proves existence for q≥2916, and the [exact finite witness verifier](sims/verify_distributed.py) checks all 218 prime-power orders q≡3 mod 4 below 2916 (56 even-category, 160 repaired, q=7 by the earlier matching construction, q=11 not covered by this proof). Thus all prime powers q≡3 mod 4 except 11 have a new construction, with q=11 in Ma's reported prior certified range. The full exact structural checks include q=27,243,343. Independent mathematics and scoped priority reviews pending.

## Agent141: cyclotomic four-cycle/clique construction, q≡1 mod 4

[Cyclotomic theorem](im-results/cyclotomic-four-vertex-agent141.md) establishes the conjecture for every prime power q≡1 mod 4 having a divisor d of q−1 with 4|d, d≥8, (q−1)/d odd and q≥(3d⁴−4d³+5)². A symmetric Paley diagonal phase matrix and labeled four-vertex difference families give unitary real-Fourier rows; multiplicative character patterns give the large-field existence proof. [Exact finite certificate verifier](sims/verify_cyclotomic.py) finds 110 single-block certificates for q<3000 (d=8,12), plus five two-block certificates, including q=101,113,241. Every certificate lifts to odd-degree extensions of degree coprime to d. In particular 73^r and 89^r for odd r, 109^r and 157^r for r coprime to 12, and further families follow. Full local exact developments pass. The six small failures of the single-block template are not nonexistence results.

Next: q≡1 mod 4 without qualifying size/divisor or finite certificates, and arbitrary odd non-prime-powers (e.g. 69). Universal conjecture remains open. All new constructions remain author-level, with independent mathematics and literature-priority review pending.
