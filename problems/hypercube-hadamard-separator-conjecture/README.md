# Ahlswede--Aydinian Hadamard separator conjecture

**Source:** R. Ahlswede and H. Aydinian, *On diagnosability of large multiprocessor networks*, [author-hosted preprint](https://www.math.uni-bielefeld.de/ahlswede/homepage/public/228.pdf), 23 June 2007, (2.15), printed pp. 11--12; published Discrete Applied Mathematics 156 (2008), DOI [10.1016/j.dam.2008.02.001](https://doi.org/10.1016/j.dam.2008.02.001). The preprint is exact; journal full-text scope pending.

**Status:** Complete negative mathematical answer, earlier-method consequence; no distinct original count. For n=2^k, 1<=r<=k, S_r is the union of the first r orthogonality hyperplanes of a k-row Hadamard matrix with distinct columns. The conjecture asserts lambda(n,(2^n-|S_r|)/2^r)=|S_r|, where lambda is the maximum universal deletion budget leaving a component of at least the indicated size.

[Agent 11 proof](im-results/ahlswede-ayd-215-counterexample-agent11.md), blob 87423c4d39d4956ca3097d03e926c07164733a6f: n=8,r=k=3 gives |S_3|=120 and cap 17. The 16 radius-one balls of RM(1,3) are separated nine-vertex stars; their complement has size 112. Hence lambda(8,17)<=111 and lambda*(8,17)<=112, refuting both conventions. [Lean](sims/Ahlswede8Agent11.lean), blob 7a4d568bf5810de120c4ca838c955d6c08d01c00, seven standard-only kernel declarations PASS, including literal edge/vertex checks and component reachability.

The 2017 Balogh--Meszaros--Wagner sphere-peeling argument (arXiv:1710.08509, §3), with a smaller ball radius, already supplies an asymptotic disproof for r=k. The earlier internal A30 [full fragmentation profile](../hypercube-scramble-screewidth/im-results/fragmentation-profile-agent30.md) also implies this. Do not count as a new distinct original. Explicit finite certificate priority and independent review remain pending. The [sequential diagnosis](../cartesian-sequential-diagnosability/README.md) and [vertex integrity](../hypercube-vertex-integrity/README.md) questions are separate.

**Useful frontier:** exact finite fragmentation at cap 16 or 17 in Q8, least robust counterexample and precise comparison of alternative Hadamard/coding separators; a finite upper bound is not an exact optimum.
