# Cerbai–Claesson — combinatorial proof for Cayley recurrent structures

**Status:** Awaiting verification (two distinct complete candidates).
**Original question:** Find a combinatorial proof of Corollary 8.3 in *Counting fixed-point-free Cayley permutations*, [arXiv v3](https://arxiv.org/html/2507.09304v3#S8), [journal DOI](https://doi.org/10.1017/S0013091526101436). This is the explicit request after the corollary; the analytic identity is already known. Do not count the known asymptotic theorem or the preceding counting formulas as additional original problems.

**Candidate:** [Largest-leaf and split/merge bijections](im-results/leaf-deletion-code-agent70.md) (immutable proof blob `9e543ed69582e690ac4f387b9266ab6d28c08c4d`). For every recurrent species R, an actual invertible largest-leaf algorithm codes a Cayley R-forest with r roots and i internal vertices by an R-structure on [r] and a normalized r-ballot with i blocks. A second local split/merge algorithm uses the smallest suffix label to encode a binary mark, turning two copies into the desired R_r ordinal product. The proof covers n=r and r=0, preserves r and the standardized R-structure, and also gives a constructive proof of the preceding pointed formula.

**Remaining checks:** Two nonauthor mathematical reviews of the exact proof; independent source and literature priority decision; finite executable replay as supplementary evidence. Preliminary scoped search found no earlier solution. No claim of independent verification yet.

[Candidate record](../../results/records/cayley-recurrent-ballot-bijection.md).

## Second original question: mean cycle asymptotics (§9)

The same paper explicitly asks for the additive-constant asymptotic for the average cycle count, and for generalized Euler constants. [Mean-cycle proof](im-results/mean-cycle-asymptotic-agent70.md), exact blob `43084cd753865fc1892f10ef5ebca2322c711e75`, establishes

**E C_n = ½(log(2n/log 2)+γ) + (1/3)√(π log 2/(2n)) + O(1/n).**

It uses the exact recurrent-count law from source Theorem 5.3 (independent of the companion bijective candidate), an exact mixture of uniform ordered-box allocations, Rayleigh limit and weighted log moments, and uniform expansion of the birthday product. For recurrent species with |R[r]|/r! asymptotic to A r^β, β > −2, and conditional mean θ log r + c + o(1), it gives generalized constant c + (θ/2)(log(2/log 2)+ψ(1+β/2)). The colored-cycle/Ewens family is explicit. No universality is claimed for arbitrary species without hypotheses. Two nonauthor reviews and independent priority clearance pending. [Second candidate record](../../results/records/cayley-recurrent-ballot-bijection-mean-cycles.md).

## Executable evidence

[Actual bijection replay](sims/replay.py) tests both inverses on all Cayley permutations up to order seven and compares the full image with independently enumerated target structures. [Test commit](https://github.com/FlareZ123/sniper/commit/7a7fd4036362f36ba20219c414129b7e4b6490db). The all-order proofs do not depend on these tests.
