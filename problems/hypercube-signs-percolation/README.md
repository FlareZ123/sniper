# Hypercube signs-model extremality

**Status:** open unrestricted Conjecture 6.2 and Problem 6.3; exact all-dimensional cut-supported subclass solved (candidate, independent review and priority pending).

Source: Balister–Johnston–Savery–Scott, *Improved bounds for 1-independent percolation on Z^n*, [arXiv:2206.12335v2](https://arxiv.org/abs/2206.12335), [published manuscript p.28](https://tomjohnston.co.uk/papers/improved-bounds-for-1-independent-percolation.pdf#page=28). Conjecture 6.2 asks whether, for p>0.55, the independent vertex-signs model minimizes connectivity on Q3 over all 1-independent bond laws with every edge marginal >=p. Problem 6.3 asks for the analogous large-p result on Qn, n>=3. The authors give computational evidence and report disconnected models at p<0.516. Scoped current search found no general solution.

[Exact cut-supported rigidity and sharp phase diagram](im-results/cut-supported-all-dimensions-agent49.md). Every cut-supported 1-independent law with positive edge correlations has an explicit real or imaginary Fourier product parametrization, proved from 198 disjoint-pairing relations on Q3 and gluing to all dimensions. For N=2^n, n>=3, t=2p-1, the usual signs law uniquely minimizes connectivity in this class iff t>tan^2(pi/(2N)); below and at that switch, an explicitly optimized imaginary branch gives strictly smaller connectivity. For Q3 the switch p=0.5197830649..., so the conjectured bound follows for all cut-supported laws throughout p>0.55. [Exact finite rank certificate](sims/cube_cut_certificate.py) passes locally.

Remaining key gap: control non-cut laws (positive probability of odd closed-edge parity on a cycle). No verified original-count increment.
