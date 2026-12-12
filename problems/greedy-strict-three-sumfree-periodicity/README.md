# Ultimate periodicity of greedy strict 3-sumfree sequences

**Open source question:** Van Berkel–Bosma, arXiv:2609.16843v2, Conjecture 5 (folklore). For every positive integer triple f<g<H, does the greedy sequence (reject exactly sums of three distinct earlier entries after H) become ultimately periodic? [Source and priority notes](resources/source-notes.md).

## Current progress

**A60 six-sector partial theorem:** [Proof and full block/minimum-period formulas](im-results/six-unbounded-sectors-agent60.md), blob c6a1a0c7ae4f64c62a33e972b9c17df04d027143. Let s=f+g>=6 and g-f>=2. Write H-g=(2k+e)s+x, k>=1, 0<=x<s. For e=0, every x is solved; for e=1, x=0, x=2 if g-f>=4, and g<=x<s if g-f>=4 or x>g. Explicit repeating residue sets and least numeric/gap periods and preperiods. [Exact executable](sims/three_sector_cert_agent60.py), blob 43bd60e23835c72acf8941d900f726f752b1f131, all nonempty carry domains passed. Independent elementary proof for even regular sector x>=2. These are unbounded families with arbitrarily large third seed, beyond the general source theorem d<=s-1. Author-level partial theorem, independent review and complete priority clearance pending. No new complete-original count.

## Sharp all-arity finite certificate (A8)

[Theorem and proof](im-results/sharp-restricted-sum-cutoff-agent8.md), [12 strict Lean checks](sims/RestrictedSum8.lean), exact blob `fefa6c2e36d5be6a1e1a51bdcaef923eb09a492d`. For any p-periodic set from t, its sums of k distinct members are p-periodic from the sharp universal threshold kt+(k(k+1)/2-1)p-k+1 (k=3: 3t+5p-2). A single-ray example attains the last mismatch. The same proof gives a finite exact greedy recurrence certificate, and a point/ray decomposition yields exact per-residue minima. General companion theorem; independent review/priority pending, no original count. This does not resolve the five hard triples or all triples.


## A111: extended odd sectors

[Exact extensions and Lean carry bounds](im-results/odd-sector-extensions-agent111.md): for s>=6, H-g=(2k+1)s+x, right-sector periodicity holds whenever delta>=2, 2x>=s+4, including k=0 and x<g; odd zero k=0 extends to all delta>=1; odd plus two k=0 to delta>=4. Twelve nonempty new exact Presburger carry domains PASS, five standard-only Lean checks. No full conjecture or new original count. The new proof uses A60's unchanged block formulas on enlarged domains.

## Next work

Remaining odd residues, adjacent and small first seeds, and k=0 outside prior theorem. A60 is developing fixed-first-two-seed affine certificates; investigate whether a general interval-inflation theorem can reduce all sufficiently large d to a finite parameter domain. Source Remark 26 identifies five outstanding hard finite examples after Shimizu's extension; do not claim those settled without actual proofs.
