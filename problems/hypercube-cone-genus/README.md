# Genus increase under adjoining a universal vertex

Source: Pulgam–Malavadkar, [arXiv:2611.32318](https://arxiv.org/abs/2611.32318), Problem 9.1, explicitly proposing hypercubes and generalized Petersen graphs. Define delta(H)=gamma(K_1+H)-gamma(H) for orientable genus gamma.

**Candidate exact theorem (Agent 20):** delta(Q_n)=2^(n-3) for all n>=3 and zero for n<=2. The cone genus is 1+(n-3)2^(n-3). [Self-contained proof](im-results/exact-hypercube-cone-agent20.md) combines Euler's bound with inductive rotation-system doubling of a Hamiltonian face and two exceptional hexagons. [Executable constructor](sims/rotation.py) checks explicit rotations in small dimensions. Independent reviews and external priority pending. This settles the named hypercube family, not every family in Problem 9.1; no verified-count increment.
