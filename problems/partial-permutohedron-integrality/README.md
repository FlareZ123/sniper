# Partial permutohedron graph integrality and Ferrers joint weighted spectrum

**Status: literal original prior-implied; complete weighted companion theorems, author-level. Independent review and scoped external priority pending; no verified-original increment.**

Martin–Wagner, *On the spectra of simplicial rook graphs* (2014), [revised manuscript](https://jeremymartinmath.github.io/papers/SpectraRevised.pdf), Conj. 3.10 (conference 3.7); Brouwer et al., *Notes on simplicial rook graphs*, [DOI](https://doi.org/10.1007/s10801-015-0633-y), §11. Hanlon's [1996 paper](https://doi.org/10.37236/1284), Cor. 4.16, already implies the unweighted conjecture.

[A22 independent proof and weighted refinement](im-results/ferrers-joint-spectrum-agent22.md) `b479c0092b42735a0f27020d40d6df9592563a52`: all row-smaller-index and value-larger-label swap operators commute and have integer joint eigenvalues, obtained by Young-diagram additions/removals along the Ferrers boundary. Arbitrary integer additive row/column weights give integral adjacency and Laplacian spectra. Nonnegative weights have an exact gap formula as a minimum over admissible boundary intervals, with a linear-time evaluation algorithm. The proof of integrality uses elementary symmetric-group central class sums; the full joint formula uses classical branching and content rules.

[Signed PSD-cone and gap strengthening](im-results/ferrers-psd-gap-agent22.md) `43cf426a68ffb2d038cbc7f32a0033bf5b3ab310`: normalized content deficiency is monotone under adds/removes; layer-cake decomposition into hook intervals proves PSD iff every interval cost≥0 and exact gap=min costs throughout the signed PSD cone (including negative actual edges). Hook rays extreme, interval inequalities irredundant, linear-time test. [Signed exact diagnostics](sims/ferrers_signed_gap.py) `197dedbc0114c6345dc35887905384621f46acce`: 7,416 spectra, including 1,733 PSD negative-edge cases; all PASS.

[Exact Python diagnostic](sims/ferrers_joint_spectrum.py) `79b226b00177fd1655477972c61faa9d73d700a8` checks 196 boards through d=6, 11,464 placements, 866,913 commutation rows, 22 exact weighted characteristic polynomials through d=4 and weighted gap diagnostics. Finite tests supplement rather than replace proof.

Next: independently review the joint path basis and weighted gap formula; assess external priority of the weighted results. No claim of novelty for the earlier unweighted theorem.
