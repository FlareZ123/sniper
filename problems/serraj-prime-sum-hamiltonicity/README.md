# Serraj's snake-labeling prime-sum Hamiltonian path question

**Status: open; new unconditional author-level asymptotic theorem in a growing-width range (2026-12-11).** Independent review and priority pending. No complete original-problem count.

## Exact source

Karim Serraj, *Every planar grid graph admits a prime labeling*, [arXiv:2612.12601v1](https://arxiv.org/abs/2612.12601), Definition 4.1 and Question 8.1. For integers 3<=m<=n except (4,5),(11,11), must either Gamma_m induced by {0,...,n-1} or Gamma_n induced by {0,...,m-1} contain a Hamilton path? Gamma_m joins distinct u,v exactly when (u+v+1)m+1 is prime. The paper establishes ordinary prime grid labelings unconditionally; the stronger snake-labeling construction is the open question. The source checks all mn<25000, apart from the two excluded pairs. Source definition and question inspected in indexed page extracts (direct PDF unavailable).

## New theorem

[Uniform affine prime-sum Hamiltonicity](im-results/logarithmic-width-agent7.md): there exist absolute eta>0 and k_0 such that for every k>=k_0 and even q<= (log k)^eta, the bipartite graph on two copies of {0,...,k-1} joining i,j when q(i+j+1)+1 is prime has a Hamilton cycle. Thus for every fixed m, Gamma_m has a Hamilton cycle for every sufficiently large even n, and a Hamilton path for every sufficiently large n; uniformly this holds for 3<=m<=(log n)^eta' for some absolute eta'>0. Uses Siegel-Walfisz, uniform two-prime upper sieve, Tao-Teravainen U^2 uniformity and Lo-Patel sparse robust expansion. The proof extends the prime-circle strategy of She (arXiv:2609.19114) to uniform affine progressions. A new elementary tensor-product residue-mixing estimate has spectral gap at least 1/2 even for growing sieve modulus. No claim of a numerical threshold or full Q8.1 resolution.

## Next obligations

Independent review of the analytic inputs, U^2 transfer, uniform q range and Hall/robust-expansion parameters; compare with recent prime-circle and affine-prime Hamiltonicity literature. Seek a larger width range, effective constructive bounds and/or a counterexample to the unrestricted Q8.1; the regime m comparable to n remains untouched.
