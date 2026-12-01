# Genus increase under adjoining a universal vertex

Source: Pulgam–Malavadkar, [arXiv:2611.32318](https://arxiv.org/abs/2611.32318), Problem 9.1, explicitly proposing hypercubes and generalized Petersen graphs. Define delta(H)=gamma(K_1+H)-gamma(H) for orientable genus gamma.

**Candidate exact theorem (Agent 20):** delta(Q_n)=2^(n-3) for all n>=3 and zero for n<=2. The cone genus is 1+(n-3)2^(n-3). [Self-contained proof](im-results/exact-hypercube-cone-agent20.md) combines Euler's bound with inductive rotation-system doubling of a Hamiltonian face and two exceptional hexagons. [Executable constructor](sims/rotation.py) checks explicit rotations in small dimensions. Independent reviews and external priority pending. This settles the named hypercube family, not every family in Problem 9.1; no verified-count increment.

**Even-cycle products:** [proof](im-results/cycle-cube-cone-agent20.md) gives gamma(K1+C_m square Q_d)=1+(d-1)m2^d/8 for even m>=4,d>=1, delta=m2^d/8 for d>=2 and 1 for d=1. [45 rotation checks](sims/cycle_cube.py).

**Generalized Petersen k=2, all n>=5:** [proof and exact finite-state certificate](im-results/gp2-cone-genus-agent20.md) give cone genus 2 for n=5..8; for n=10q+r>=9, 2q+1 (r=0,1), 2q+2 (r=2..5), 2q+3 (r=6..9). Subtract n mod 2 for delta. [Unbounded transfer certificate](sims/gp2-cone-certificate.cpp) checks 38793 states, D82<=D22+36, ten pumpable witnesses; [independent small-order brute algorithm](sims/gp2-cone-brute.cpp) matches 349184 rotations. Both subfamily theorems are candidates pending independent persistent reviews and priority. The general GP(n,k) problem remains open.

**Problem 9.2 prior result:** Mohar (JCT B 82, 2001), Lemma 3.1/Prop. 3.1 establishes the higher-genus minimum face-cover identity; no novelty claim. See cycle-cube note for citation.

**Generalized Petersen k=3, all n>=7:** [exact ordinary and cone genus](im-results/gp3-genus-agent20.md), eventual periods 20 and 8 respectively, complete finite exceptions; delta(n+40)=delta(n)+2 for n>=85. [Standalone certificate](sims/gp3-genus-certificate.cpp) uses 40320 permutations, marked dominance and finite max-plus envelope, pumpable paths in all residues; [direct brute verification](sims/gp3-genus-brute.cpp) matches 1392640 rotations through n=10. All parameter values proved by finite induction certificates, not extrapolated. Independent reviews and external priority pending.

**All fixed steps:** [eventual affine-periodicity theorem](im-results/fixed-step-eventual-periodicity-agent20.md) proves ordinary, cone and difference genera eventually affine-periodic for every fixed k; a bounded normalized max-plus recurrence computes the exact sequence and rational slope. Also applies to fixed-rail families GP(rm,m), with variable m and fixed r.

**Growing step GP(3m,m), m>=2:** [exact formula](im-results/gp3ratio-genus-agent20.md) gives cone genus floor((3m+2)/4) and base genus floor((m-1)/2). The [certificate](sims/gp3ratio_genus_certificate.cpp) uses 720 boundary permutations, 184 local marked options, twisted seam, E11<=E7+6, U7<=U5+4 and residue-class pumps. [Direct brute check](sims/gp3ratio_genus_brute.cpp) matches 266240 rotations. The base genus is not claimed new. Candidate, pending independent reviews and scoped priority.
