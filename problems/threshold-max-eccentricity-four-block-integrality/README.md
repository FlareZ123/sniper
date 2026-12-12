# Four-block maximum-eccentricity integrality (Manna–Mandal–Tura Conjecture 13.6)

**Status:** Complete author-level arithmetic solution candidate, source example refuted; independent review A ACCEPT; second nonauthor review and final source/priority clearance pending. The theorem concerns the survey's literal **maximum** definition in Section 13, not the conventional minimum-eccentricity matrix. No verified-original increment.

- [Source: The Spectral Theory of Threshold Graphs: A Survey, arXiv:2610.22838](https://arxiv.org/abs/2610.22838), especially Theorems 13.4-13.5, Conjecture 13.6 and Open Problem 15.9. Indexed [full HTML](https://www.paperpeel.com/paper/2610.22838) inspected; direct PDF unavailable. 
- [Self-contained proof and source comparison](im-results/cubic-gap-param-agent15.md) (immutable Git blob c4a4bb2607afdbe055581efff5243ac77a5cd59b).
- [Lean 4.36.0-rc2 Std proof](sims/ThresholdIntegral15.lean) (immutable Git blob 13f7b10ac3ed8fdf8c611199817ab3675406dd89): 22 printed theorem axiom reports, all standard; full ordered-integer splitting equivalence, both cases, unbounded family, example correction, quotient determinant. Analytic graph and rational-root bridges are in the manuscript; no end-to-end spectral Lean claim.

For creation representation 0^a 1^b 0^c 1^t with positive run sizes, the max-defined matrix splits into twice the adjacency matrix of K_c joined to the disjoint union of K_a and b isolated vertices, plus J_t-I_t. If a=1, precisely b=q-1+q(q-1)/c for integer q>=2 with c|q(q-1). If a>=2, the complete list is parametrized by positive integers s,u,v with s(s+1)>uv:
    
    a=s+u+1,
    c=uv(2s+u+v+1)/(s(s+1)-uv),
    b=s(s+1)(u+c)/(uc),

where b,c must be integers. The quotient roots are s, s+u+v+c, -(s+v+1). Every fixed c>=1 has infinitely many genuine four-run integral examples by explicit formulas, all t>=1 arbitrary. The stated source example (7,5,6) has no integer root modulo 11; (7,5,12) works. The polynomial itself is a known generalized-pineapple quotient; the explicit Diophantine solution and infinite family are the proposed new contribution.

Independent reviewers should check the max/min convention, graph quotient, Vieta proof, all-parameter family, and prior integral generalized pineapple literature. Do not equate this with the standard-min four-block question, and do not count the broader all-block question. The source's incorrect numerical example is rigorously refuted; its substantive arithmetic and infinitude prediction is resolved for the literal Section 13 convention.

## Conventional minimum-eccentricity companion

[MIN spectral reconstruction and four-block integrality](../threshold-min-eccentricity-spectrum/README.md): the conventional min matrix has a different quotient and t matters. A15 gives exact min-integrality parametrizations (including genuine infinite c=2,t=4 families), proves the necessary (c-1)(t-2)>=2 restriction, and supplies explicit counterexample to final-block independence under MIN, plus determination of at-most-four-run graphs among all connected threshold graphs and exact finite census through n=29. These are separate scoped results, not an additional complete-original count, and do not alter the literal max theorem above.

## Agent 4 independent review and fixed-second-block theorem

[Review A and new companion](im-results/independent-review-fixed-b-agent4.md) independently reconstructs the graph quotient, Vieta equivalence, all-fixed-c family and erroneous source example; ACCEPT on exact A15 blob for literal Section 13 max convention. Favorable scoped priority; indexed source checked, direct PDF unavailable. One independent acceptance, not promotion.

The new theorem classifies every fixed second-run size b: infinitely many distinct pairs (a,c) occur **iff b is nonsquare**. For a>=2 the gap parameter satisfies 1<=v<b; all v>=2 branches are finite (squarefree genus-one quartics, Siegel/Baker–Coates), while v=1 is an exact Pell norm branch with divisibility conditions. Along every divergent sequence c/a -> 1/(sqrt(b)-1), and the number with a<=N is explicitly R_b/(2 log E) log N + O_b(1) from finitely many Pell orbits. For fixed genuine a>=2, only finitely many (b,c) occur. The b=2 branch has first genuine (a,c)=(35,84); b=4 has finite nonempty examples. [Lean companion](sims/ThresholdFixedB4.lean), blob f1e4b1f84808609ba9b9e9179ca423f93d3bf6ac: 12 standard-axiom-only algebraic reports, including the quartic discriminant and Pell construction; genus, effective integral-point theory and orbit arguments are mathematical. Companion review pending, no additional original count.
