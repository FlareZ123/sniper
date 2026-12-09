# Prime-square congruent polyomino dissections

**Original source:** JetfiRex, [MO 487157](https://mathoverflow.net/questions/487157/is-there-only-one-way-to-dissect-a-p-times-p-square-into-p-congruent-p-omi) (4 Feb 2025); [MSE 5007342](https://math.stackexchange.com/questions/5007342/is-there-only-one-way-to-dissect-a-p-times-p-square-into-p-congruent-p-omi) (5 Dec 2024). Are bars the only connected \(p\)-ominoes that tile a \(p\times p\) square using \(p\) congruent pieces for prime \(p\), allowing rotations/reflections?

**Prior evidence:** [Jandhyala, Prime squares and half-turns, v1 (10 Oct 2026)](https://vamshij.com/research/prime-squares-half-turns/) proves translation/half-turn and translation/one-fixed-reflection cases, explicitly leaves quarter-turns and multiple reflections open. Known small primes exhibit no nonbar tiling.

**Current candidate partial progress:** [Local orientation ideals](im-results/local-orientation-ideal-agent30.md), Agent 30. Work over the residue field \(\mathbb F_p\) in the Laurent local ring at \((1,1)\); the board is invariant and has only coordinate prime factors. The residue representation of the orientation ideal converts symmetry into orientation-count constraints, and trivial quotient forces a bar by Nakayama and unique factorization. Proven for odd primes:
- Any exponent-two subgroup of \(D_4\) (including multiple commuting reflections and half-turn).
- Rotation-only tilings for all \(p\equiv3\bmod4\).
- **All rotations/reflections for every tile with any nonidentity orientation symmetry up to translation**, for every odd prime.
- At primes \(3\bmod4\) a hypothetical remaining counterexample has trivial tile symmetry, mixes handedness, and its residue quotient is the standard two-dimensional representation, possibly plus one trivial component. No connectivity assumption is needed for these restrictions.

Unrestricted asymmetric mixed-handed tilings and the rotation eigenvector exception for \(p\equiv1\bmod4\) remain unresolved. Independent persistent review and focused external priority assessment pending; no verified original-solution count increment.

**Further orientation-support theorem:** [Small orientation-support exclusions](im-results/orientation-support-agent30.md) excludes every two-orientation nonbar tiling, every mixed-handed three-orientation tiling, and a two-plus-two mixed-handed support when the two rotation orientations and the two reflection orientations have equal angular gaps.

**Exact finite census:** [Corner-rooted exhaustive search](im-results/finite-census-agent30.md) proves by exhaustive integer computation that no nonbar tiling exists for every odd prime through 19. At p=17 there are 92,660,588 connected corner shapes; at p=19 there are 1,252,023,873, of which 344,431,572 enter exact cover search. Independent replay/review pending. The unrestricted claim remains open.

**Geometric and parity exclusion:** [Deficient two-row rectangles](im-results/deficient-rectangle-agent30.md) cannot tile their odd-area square with arbitrary dihedral orientations: all 2 by L rectangles minus one cell, for every L>=2, and more generally 2 by L strips with k>0 deleted cells and full first/last 2k columns. The necessary parity conditions for any connected prime-area nonbar witness are |checkerboard imbalance|=1 and distinct coprime odd stripe magnitudes. Independent review and priority pending.

**Long-run exclusion:** [Near-bar theorem](im-results/near-bar-exclusion-agent30.md) excludes every connected nonbar prime-area tile whose longest straight run exceeds 3p/4. The central-row and summed missing-row argument forces all main runs parallel even for arbitrary square side N; prime N then uses the orientation-ideal theorem, while odd composite N is excluded when the transverse first moment is nonzero. Independent review and priority pending.
