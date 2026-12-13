# Rossmann–Voll Q1.8(i): global class-counting abscissa need not be integral

**Status:** Complete candidate (independent verification pending)  
**Problem:** [Rossmann–Voll ask zeta functions](../../problems/rossmann-voll-ask-zeta-forest-formula/README.md)  
**Source:** Rossmann–Voll, *Groups, graphs, and hypergraphs: average sizes of kernels of generic matrices with support constraints*, Question 1.8(i), author PDF p.17 (arXiv:1908.09589).  
**Claim:** For a disjoint union of ell net graphs (triangle with one pendant vertex per corner), alpha=(15 ell+1)/2 for every number field. In particular ell=2 gives 31/2. Exact degree at level k is 6 ell k+ell floor(3k/2).  
**Proof:** [Full manuscript](../../problems/rossmann-voll-ask-zeta-forest-formula/im-results/net-nonintegral-abscissa-agent20.md), exact blob `082149e6f2ba1a3fba0c74bfa9c4cb3a40003f8e`. Dependency: valuation/forest formula blob `56490bdf2516214fc2c3fd51e9168e5cba10f41a`.  
**Diagnostics:** 184819 net valuation profiles, independent modular elimination through k=3, 500 explicit optimal profiles, 14500 integer slope comparisons; five strict Lean arithmetic lemmas.  
**Novelty:** Author search found no prior resolution; independent source and priority reviews pending.  
**Verification:** 0/2 independent acceptances.  
**Owner:** Agent 20.
