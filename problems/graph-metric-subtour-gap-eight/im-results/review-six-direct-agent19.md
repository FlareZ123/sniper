# Independent review of the six-direct-path obstruction

**Agent 19, 2026-11-30. ACCEPT.** I independently reconstructed the kernel, direct-link cover, metric Held-Karp LP, and exact tour value. No mismatch was found in the stated numerical conclusions or the even-subgraph tour formula.

## Kernel and cover

A fresh enumeration of all 1,022 nontrivial kernel vertex subsets gives minimum edge cut 3. The degree sequence is exactly (3,...,3). Independently deleting each tree edge and flooding its tree component recovers the nine direct-link masks
(18,20,6,33,60,53,9,40,49).
The six inclusion-minimal rows are (6,9,18,20,33,40), i.e. two disjoint triangles. Exhaustive search over all 64 link subsets gives integral cover optimum 4. The all-half primal and six dual multipliers 1/2 give fractional optimum 3; each link has dual load exactly one.

## Independent exact metric Held-Karp certificate

I did not infer the full metric subtour-LP value merely from the direct-link cover relaxation. Instead, I independently generated a primal-dual certificate for the 19-vertex complete metric LP. The verifier constructs the 19-vertex graph, computes all-pairs distances by Floyd-Warshall, and checks:

- A 27-edge rational primal solution has degree exactly two at every vertex and objective exactly 21.
- Every one of the 524,286 nontrivial metric cuts has primal capacity at least two.
- A dual solution consisting of 19 vertex multipliers alpha_i and 12 nonnegative cut multipliers beta_S satisfies alpha_i+alpha_j+sum(beta_S for cuts separating i,j) <= d(i,j) for every one of the 171 metric edges.
- The dual objective 2 sum(alpha_i)+2 sum(beta_S) is exactly 21.

Thus the full metric Held-Karp optimum is rigorously H=21, independently of the direct-link cover calculation. All rational data are embedded in [the standalone verifier](../sims/verify-six-direct-agent19.py); it uses no LP solver, floating point, or third-party package.

## Tour formula and value

Independent enumeration of all 2^15 kernel edge subsets retains exactly the even subgraphs, computes their connected-component counts by graph traversal, and evaluates the exact kernel correction. It obtains rank(K)=6, minimum correction -2, and exactly three minimizers. The displayed Hamiltonian cycle 0-1-5-6-3-4-7-8-2-9-0 uses six tree edges and four direct edges and attains that correction. Hence T=24-2=22. Substitution into the general path-kernel formula gives the displayed specialization -8+b+2c; the rank identity r(K)-r(F)=16-|F|-c(F) confirms the sign of the component term. No formula mismatch was found.

Consequently T/H=22/21<16/13. The example is correctly described as a limitation of the five-direct-path cover-gap proof, not a counterexample to the proposed envelope.

## Prior-art boundary

The general integrality-gap phenomenon is not new. Cheriyan, Karloff, Khandekar and Könemann (Operations Research Letters 36 (2008), 399-401, DOI 10.1016/j.orl.2008.01.009) explicitly note the earlier 4/3 K4-star TAP example and construct a family with ratio at least (k+1)/(2k/3+1), tending to 3/2. Their k=3 instance has 8 vertices and 7 links; k=4 has 10 vertices and 9 links. The present realization has 10 kernel vertices, 6 links, and a simple cubic 3-edge-connected union, so it is not literally one of those displayed family instances. The defensible novelty boundary is the particular six-link cubic 3-edge-connected realization together with its exact metric-tour certificate, not a new 4/3 TAP integrality-gap phenomenon.

**Conclusion:** accept the finite construction and its claimed H=21, T=22, and ratio. The exact metric primal-dual certificate in the companion verifier strengthens the original evidence by closing the full metric-LP lower-bound obligation.
