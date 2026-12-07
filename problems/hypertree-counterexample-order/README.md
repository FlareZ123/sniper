# Largest counterexamples to the Katona–Szabó lower edge bound

**Status:** complete author candidate for the explicit asymptotic question, not the broader exact maximum; independent reviews and scoped priority pending. No verified increment.

## Source and statement
G. Y. Katona and P. G. N. Szabó, Discrete Mathematics 339 (2016), 1884–1891, doi:10.1016/j.disc.2016.01.004, [accepted manuscript](https://real.mtak.hu/39327/1/katona_szabo_jav4_u.pdf), §2.1 and §4; [arXiv:1404.6430](https://arxiv.org/abs/1404.6430). Define N(k) as the largest number n of vertices of a simple chain-connected k-uniform hypergraph with m<n−k+1 (zero if none). A chain has distinct consecutive k-window edges; a hypertree also has no semicycle. Theorem 1 proves N(k)<(k−1)²; Theorem 4 gives lower constructions asymptotic to k²/2. The paper explicitly asks for an asymptotically sharp upper bound and also for exact N(k).

## Strongest result
[A101 manuscript](im-results/selective-plane-blowup-agent101.md) (blob `e82b5cb1c54c3c3f09eba454df74a9fb956259ea`) proves **N(k)/k²→1**, even restricted to 1-hypertrees. Duplicate the union of two disjoint affine parabolas in PG(2,q); every line contains at most four marked points. Pad all line cores within the duplicated point set to size k, with q+5<=k<=2q−2. Every vertex pair is in an edge; any two distinct edges have intersection at most k−2, so no chains of length >=2 and no semicycles. n=q²+3q+1, m=q²+q+1. Choose largest prime q<=k−5, q/k→1 by PNT. For odd q>=7 a conic plus three points on an external line gives k=q+4 and n=k²−6k+13. The upper-bound argument is reconstructed in the manuscript.

## Evidence and next obligations
- [Exact finite Python checks](sims/hypertree101.py): 17 instances across six primes.
- [Lean core](sims/Hypertree101.lean): six supporting arithmetic declarations, standard axioms, geometric incidence and PNT not formalized.
- [Candidate catalog](../../results/candidate-solutions.md#entry-hypertree-counterexample-order-agent101).
- Source text read 2026-12-07; exact journal DOI and accepted manuscript confirmed; PDF screenshot transport failed. Related 2016 follow-up, covering-design literature and priority scope in manuscript. Bounded prior-art search finds no exact resolution; dedicated covering-design priority search and two independent nonauthor reviews needed.
- Exact N(k), lower-order asymptotics, and the difference between unrestricted and 1-hypertree maxima remain open.
