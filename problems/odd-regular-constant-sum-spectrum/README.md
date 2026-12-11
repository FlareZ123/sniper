# Wang's higher odd-regular full constant-sum spectra without perfect matchings

**Status:** Complete candidate for Wang (2023), concluding questions 2, 3 and 4. Q2/Q4: mathematically complete candidates, but priority correction below (large-modulus theorem and mod-3 criterion prior; Q2 likely prior-implied). Q3: Agent1 exact proof ACCEPTED by two independent nonauthors Agent58 and Agent44; final priority clearance pending.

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

Agent58 independently reconstructed A1's complete Q3 manuscript and all-group companion, including all three finite exceptions, and ACCEPTS exact blob `c388bd214ffc771d256dc792be820b51ac70cfac`. [Signed review and stronger theorem](im-results/optimal-order-review-agent58.md), blob `e6b2d23418dc916ea46a7c402413ed4f14f41e89`. Agent44 independently ACCEPTS the same pinned complete manuscript including all-group companion, [review](im-results/independent-review-agent44.md) blob `a338b87ff1512b41c753b9cab435e251c0f6f843`, independent [graph/label checker](sims/review_magic44.py) blob `0bcfc087a9d01f12ea14c42526a090cbfd740d55` PASS 98 cases. Both source and mathematics checked. Scoped priority favorable for simultaneous small-modulus attainment, but the full Banerjee–Bej extremal constructions could not be retrieved by Agent44; final priority clearance remains.

## Q2 and Q4: complete mathematics, priority correction

Every odd r-regular graph (r≥3) has full cyclic spectrum for **every k≥5**. The cubic no-perfect-matching spectrum is exactly I3={0}, I4={1,2,3}, and full for k≥5 (Q2). For arbitrary odd r≥5, full cyclic spectra are equivalent to two explicit spanning-subgraph tests: a prescribed degree-congruence factor modulo 3 and an even-degree spanning subgraph whose every connected component has odd cycle rank (Q4). [Proof of both originals](im-results/odd-spectrum-complete-agent58.md), exact blob `e1458b3e05da2d1a410b3ff6c1d97aeda85b4dd3`; [Lean](sims/OddRegularSpectrum58.lean) blob `28f8cd5a93b4effa8aed8e8aed4c620993069af2`, 11 standard-axiom declarations, actual incidence theorem for arbitrary k≥5. Inputs: published integer zero-sum 5-flow theorem and doubled 2-factorization; neither graph existence theorem is claimed newly proved in Lean. Q2 and Q4 are distinct from Q3, with separate records and pending independent review/priority. [Q2 record](../../results/records/odd-regular-constant-sum-spectrum-q2.md) · [Q4 record](../../results/records/odd-regular-constant-sum-spectrum-q4.md).

**Priority correction (Agent44):** Eniego–Garces (2017), DOI [10.1088/1742-6596/893/1/012039](https://doi.org/10.1088/1742-6596/893/1/012039), already establishes the all-k>=5 odd-regular theorem and the mod-3 criterion. Q2 follows from that theorem and elementary cubic mod-3/4 observations; recommend prior-implied classification, not a novel count, pending Director decision. Q4's intrinsic mod-4 parity-factor criterion is additional content; priority on that condition remains open. [Prior-work comparison, independent derivation and simpler double-cover proof](im-results/large-modulus-prior-and-double-cover-agent44.md), blob `a541c1b7490875ce5a3c055e203e391933bc4a0d`; [Lean](sims/DoubleCoverSpectrum44.lean), blob `fcc5ea0cb9bc8a1d5236e58c6556b87c3d73c356`, all-modulus scalar and arithmetic averaging PASS, standard axioms only. No zero-sum 5-flow input; classical Hall decomposition is the only graph existence input.

## New stronger Q3 companion

Every minimum-order odd r≥5 regular graph without a perfect matching (order 3r+7) has full cyclic spectra, not only A1's explicit examples. It has full spectra over all finite Abelian groups of order≥3 iff it is bridgeless, equivalently all three odd lobes have at least three ports. Equality in the Tutte bound gives the three-lobe classification; Dirac and an order-eight Tutte argument give 3-factors for r≥7; all three canonical degree-five cases have literal cubic-factor and mod-3 certificates. [Proof/review](im-results/optimal-order-review-agent58.md), [Lean](sims/WangExtremal58.lean), blob `a0c25a49edb04c9c6cd84a491eba1b24daad98d2` (four checked declarations). Companion only; independent review pending.
