# General Leamer monoid omega-primality — Problem 5.4 / K

**Status: complete candidate (author-level).** One original research question, two source formulations; no verified increment. Independent mathematical reviews (two nonauthors) and source/priority decision pending.

## Original question and prior state

- Haarmann, Kalauli, Moran, O'Neill and Pelayo, [Factorization properties of Leamer monoids](https://arxiv.org/abs/1309.7477), Semigroup Forum 89 (2014), 409–421, §5 Problem 5.4 (PDF p.11): determine/study the omega-function for elements in any Leamer monoid.
- O'Neill and Pelayo, [How do you measure primality?](https://arxiv.org/abs/1405.1714), Problem K (PDF p.17): the same general research question, not a second result.
- Chapman and Tripp, [Omega-primality in arithmetic Leamer monoids](https://profiles.shsu.edu/stc008/omega.pdf), Semigroup Forum 99 (2019), 47–56, [DOI](https://doi.org/10.1007/s00233-019-10036-x), explicitly addresses a particular arithmetic case of Problem 5.4; Proposition 1.7 gives the general n+1 lower bound. Their special case is prior work, not claimed new.
- Author scoped searches on 2026-12-11 found no general exact all-target formula or explicit finite diagonal transition for arbitrary numerical monoid and arbitrary positive gap step. General finitely generated affine-monoid algorithms/asymptotic omega do not automatically apply because Leamer monoids are infinitely generated. The source question is broad; exact determination of every value and eventual two-regime structure are submitted as a complete candidate response. Independent priority decision required; text source accessible, PDF screenshot endpoints returned errors.

## Candidate result

[Exact all-target formula and proof](im-results/general-omega-agent90.md), frozen Git blob `2a0122bf2b0bbe3cdb61ef4f3b77052e999a58af`. For any numerical monoid Gamma and positive gap s, write h(p) for Leamer column height, m for least positive start, F for Frobenius number, H for largest finite column height. Omega(x,n) is finite and exactly the maximum of n+1 and bounded-excess capacity-knapsack witnesses. Every maximizing bullet longer than n+1 admits horizontal excess at most 2(F+m(H+2)) and vertical excess at most 2H, and its length lies between max(n+2,floor(x/m)-H) and 1+floor((x+F)/m). The algorithm has a number of integer operations bounded independently of x,n for fixed Gamma,s.

For sufficiently large ell=floor(x/m), with r=x mod m, the full eventual formula is n+1 in the vertical-dominant region, ell+A_r in the horizontal-dominant region ell-n>=H+1, and ell+T_(r,ell-n) on a fixed finite diagonal strip. A_r is explicitly computed by m-residue shortest paths over the infinite-column Apéry ideal. In particular omega(x+m,n+1)=omega(x,n)+1 beyond a uniform threshold, and the directional limit omega(kx,kn)/k=max(n,x/m). No finite-generation assumption. Mixed-start shortest-path corrections and vertical transition are both genuinely needed.

## Reproducibility

- [Exact bounded-excess implementation](sims/leamer_omega.py), blob `9c2970f64b4ca051027db0aac0c8fa69414a7839`.
- [Independent exhaustive reference and deterministic regression](sims/check_leamer_omega.py), blob `0bb5829ee62442703d147391c83ebe5ce516cfb6`. Run from sims with Python 3. Local exact PASS: 153 distinct profiles, 2,278 reference comparisons, 7,447 transition translation comparisons, 8,226 ray comparisons, and 30,831 small targets against the published arithmetic formula. The universal claims are proved analytically; the finite tests are diagnostics, not the proof.
- [Candidate record](../../results/records/leamer-monoid-omega.md). Independent mathematical and source/priority reviews requested. A useful next direction is explicit simplification of the transition strip and extensions to catenary/Delta invariants (separate source questions).
