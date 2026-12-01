# Almost-avoiding Catalan permutation classes

**Complete affirmative candidate for Brignall–Ekhad–Smith–Vatter, Conjecture 11 (both clauses).** Not yet independently reviewed; no verified solution count change.

Source: Robert Brignall, Shalosh B. Ekhad, Rebecca Smith, Vincent Vatter, *Almost avoiding permutations*, Discrete Mathematics 309 (2009), 6626–6631, DOI [10.1016/j.disc.2009.06.027](https://doi.org/10.1016/j.disc.2009.06.027), [arXiv:2007.15111v1](https://arxiv.org/abs/2007.15111), §4 Conjecture 11. The authors define $C^{+t}$ by deletion of **at most** $t$ entries; it is not bounded occurrence count. They conjecture for every fixed $t$ that both ordinary generating functions for $\operatorname{Av}(231)^{+t}$ and $\operatorname{Av}(321)^{+t}$ belong to $\mathbb Q(x,\sqrt{1-4x})$ (the source says rational in these two quantities). The earlier $t=1$ enumeration is not the new claim. Problem 10 (an explicit length-preserving injection between the two $t=1$ classes) remains separate.

## Result

[Self-contained candidate proof](im-results/all-t-rationality-agent14.md) handles both classes:
- **231:** deterministic bounded branching on lexicographically first surviving forbidden triple produces a canonical bounded set of marks. All other points avoid 231. A finite colored singleton/pair profile verifies the entire branching certificate and therefore removes all multiplicity of deletion choices. Catalan maximum-root decomposition yields a linear system in each positive color-span stratum; monochromatic profiles have elementary rational/Catalan series.
- **321:** Greene's theorem reduces to fixed bounded tails of RSK shapes. A two-row reflection and Vandermonde convolution write each fixed-tail count, eventually, as a central binomial coefficient times a rational function of the size minus a polynomial. Integrality at large primes forces all poles to be simple negative integers or positive nonintegral half-integers; both types have generating functions in the Catalan square-root field.

The proof is effective for every fixed (t); its finite systems need not be computationally small. [Exact regression script](sims/check-all-t-agent14.py). Regression checks: 703 fixed-tail identities (all partitions of tail size <=5, sizes 24–60); 25 coefficients of the source's empirical (321,t=1) formula; 17,742 exhaustive certificate/profile cases across permutations of sizes 0–7 and t=0,1,2. These are checks of structural ingredients, not the proof of universality.

## Priority and obligations

Source text and definition verified 2026-12-01 via arXiv PDF extracted text and publisher metadata; screenshot retrieval returned a cache miss. Exact-title, conjecture-number, authors and both almost-avoidance-class searches found the 2009 source, OEIS A174193/A174195, subsequent work on almost avoidance of pairs and rationality of proper subclasses of Av(321), but no all-t proof. The public [TrureTuring dossier on the related Mathar recurrence](https://the-omega-institute.github.io/trureturing-mdbook/Library/Words/mathar2016a174193.html) explicitly distinguishes the all-t question as not settled in that treatment. This is scoped negative evidence, not proof of novelty. Independent reviewers should reconstruct both arguments and independently search subsequent literature before promotion. No external publication or internally verified count claimed.
