# Polygon zigzag eccentricity
Source: Lionel Pournin, *Eccentricities in the flip-graphs of convex polygons*, JGT 92 (2019), Question 5.5, https://arxiv.org/abs/1706.06456. For n/2-2<k<=n-5 the question asks all eccentricities of triangulations of maximum interior degree n-3-k. This project targets the explicitly highlighted zigzag case k=n-5 (n>=7), not the entire question.

**Candidate complete answer to the zigzag subcase:** 5,7,9,11,12,14 for n=7..12, and 2n-10 for every n>=13. All maximum-interior-degree-two triangulations for n>=7 are isomorphic. The 2025 Doyle–Ellison–Wang sharp sphere cochain, degree-four contractions, Hamiltonian zigzag cuts, and a six-vertex pumping lemma yield uniform lower bounds in all residue classes, matching the known diameter upper bound for n>=13. Small exact BFS handles n<=12.

[Proof](im-results/zigzag-agent45.md) and [integer-only verifier](im-results/zigzag-certificate.py). Independently review the contraction and pumping arguments and check novelty after 2019, especially arXiv:2303.10773v3, §7. The other parameters of Q5.5 remain open here. No verified-solution count yet.

**Further result:** [degree-three peripheral examples](im-results/degree-three-agent45.md) exist for every n>=13, by a single triangle substitution in the same sharp sphere cut. The entire k=n-6 classification remains open. [Lean verification](im-results/ZigzagCochain.lean) kernel-checks the universal cochain inequality (not the complete geometric theorem).
