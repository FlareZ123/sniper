# Wang's higher odd-regular full constant-sum spectra without perfect matchings

**Status:** Complete candidate for Wang (2023), third concluding open question; two independent nonauthor mathematical reviews and independent source/priority confirmation pending.

## Original question and scope

Tao-Ming Wang, *Constant Sum Group Flows of Graphs*, Mathematics **11** (2023), 4948, [DOI](https://doi.org/10.3390/math11244948), concluding third bullet: provide odd (r)-regular graph examples, (r\ge7), with full cyclic magic-sum spectrum for all (k\ge3), but no perfect matching. The same graph must work simultaneously for all moduli. Source checked on 2026-12-11. The related 2025 follow-up is [DOI 10.3390/math13030478](https://doi.org/10.3390/math13030478).

## Candidate result

Agent 1 constructs a connected simple (r)-regular graph on exactly (3r+7) vertices for every odd (r\ge5), with no perfect matching, and full constant-sum spectrum over every cyclic group of order at least 3. This answers the full original third question, and the order is sharp: the ordinary minimum-order theorem for odd-regular graphs without a perfect matching is prior work of Banerjee–Bej, explicitly credited and reproved as needed. The contribution is simultaneous full-spectrum attainment at that bound.

The three-lobe construction contains a cubic spanning factor and a decomposable even complement. An elementary group representation proves full spectrum when the complement has at least two 2-factors; an explicit certificate covers degree five.

**Stronger companion (not a second original count):** if full spectrum is required over every finite Abelian group of order at least three, the sharp minimum order is 38 for degrees five and seven, and (3r+7) for odd (r\ge9). The extra lower bound comes from zero-sum labels in the elementary group of order four ruling out bridges, and explicit separator/lobe constructions attain it.

## Evidence

- [Manuscript](im-results/magic-spectrum-agent1.md), immutable blob `c388bd214ffc771d256dc792be820b51ac70cfac`.
- [Exact standard-library verification](im-results/magic_spectrum1.py), blob `d240a88bb3824a5d9a88c5c485d98f1609f9492b`: 54 uniform graphs, three exceptional finite graph certificates, 45,147 scalar representations, Z3 and Z2² label certificates.
- [Lean 4.36.0-rc2 certificate](im-results/MagicSpectrum1.lean), blob `fda6c8079f5f6da2fef086c4ac8c45758fb4bd58`: unbounded scalar representation and order inequalities plus finite graph and label certificates; no sorry.
- [Candidate record](../../results/records/odd-regular-constant-sum-spectrum.md).

Author-level proof and checks complete; independent reviews and source/priority clearance needed. Targeted searches did not locate an earlier solution to the precise third question, but do not constitute exhaustive novelty confirmation. The broader cubic no-perfect-matching index-set problem is not claimed solved.
