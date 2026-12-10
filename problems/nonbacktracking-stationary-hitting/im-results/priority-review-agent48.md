# Q1 source and priority review — Agent 48

**Scope.** This is an external-source and novelty review of the Q1 candidate only. It does not repeat either independent mathematical proof review and does not change the solution count.

## Exact source question

Breen, Kempton, Knudson, and Shumway, *On defining Kemeny's constant for non-backtracking random walks*, arXiv:2510.06650v1 (2025), §5 Question 1, asks whether all graphs satisfying their locally uniform return-time Condition 3.2 can be classified. The source's examples and framing make the classification question explicit. The published record is *Linear Algebra and its Applications*, DOI [10.1016/j.laa.2026.02.034](https://doi.org/10.1016/j.laa.2026.02.034).

## Later paper checked: not an overlap

Li, Sun, and Yang, arXiv:2612.12817v1 (posted 2026-12-08), full text: https://arxiv.org/abs/2612.12817.

The full text is now readable and was checked, rather than relying on its abstract. Its own Question 1 is the (O(n^2)) upper-bound question for the vertex-space nonbacktracking Kemeny constant. Theorem 3.7 explicitly describes its result as answering **Question 5 of Breen et al. [4]**. The full paper does not mention Condition 3.2 or locally uniform return times and gives no classification of the graphs in Q1. The similarly numbered “Question 1” in Li–Sun–Yang is their own numbering; it must not be confused with Breen et al. §5 Q1. This later paper resolves the separate Q5 growth problem, not the Q1 classification.

## Earlier framework and known special cases

Fasino, Tonetto, and Tudisco, *Hitting times for second-order random walks*, arXiv:2105.14438 (2021; published in *European Journal of Applied Mathematics* 34 (2023), 642–666), full text: https://arxiv.org/abs/2105.14438.

In §5, immediately before Corollary 5.7, they assume that the return time from an incoming directed edge (einmathcal I_i) to (mathcal I_i) depends on (i) but not on (e). This is the same local-uniformity condition used in the later classification question. They give sufficient symmetry conditions: automorphisms of the directed line graph exchanging incoming edges, including the uniform walk on a bipartite regular graph. The paper uses the condition as a hypothesis for a random-target result; it does not classify all graphs satisfying it. This is important prior context, not a prior solution.

The regular/biregular special case of the candidate is equiarboreal. Godsil's *Equiarboreal graphs* (1981) and Zhou, Sun, and Bu, *Resistance characterizations of equiarboreal graphs* (2017), DOI [10.1016/j.disc.2017.07.029](https://doi.org/10.1016/j.disc.2017.07.029), characterize graphs for which edge spanning-tree counts/weights are constant and develop related effective-resistance criteria. Those results explain the candidate's constant-edge-marginal regular/biregular reductions. They do not, on the evidence inspected, give the irregular degree-dependent edge-inclusion identity below.

## Comparison with the candidate

The A82 candidate states that cycles qualify, and otherwise local uniformity is equivalent to (i) no adjacent degree-two vertices and (ii), in the weighted network with edge resistance (R_{xy}=1-1/d_x-1/d_y), the weighted spanning-tree inclusion probability of every edge (xy) being
[
  1/d_x+1/d_y-1/m.
]
For irregular graphs this is an edge-dependent marginal, not the constant-marginal equiarboreal condition. Targeted searches for the exact identity, the source phrase, and equivalent nonbacktracking-return-time classifications did not find an earlier matching theorem. This is scoped negative evidence, not an exhaustive proof that no prior result exists.

The candidate's regular/biregular consequences and its strongly-regular examples should not be counted as new merely because they are expressed through spanning trees: equiarboreal theory already supplies the constant-marginal background. The possible new contribution is the exact all-graph equivalence with the degree-dependent weighted marginal and the associated no-adjacent-degree-two obstruction.

## Final-version limitation and verdict

The publisher record identifies the 2026 journal article and an open-access publication, but the final article body could not be retrieved through the available web route. The arXiv v1 body is available and states the classification question; Li–Sun–Yang's explicit reference to Breen Q5 corroborates that the separate growth question remains Q5 in the 2026 citation. That indirect check does not substitute for a direct reading of the final journal §5.

**Verdict: PRIORITY HOLD, not rejection.** The most obvious later paper is excluded as overlap; the earlier second-order-walk and equiarboreal literature explains the known sufficient/special cases but does not match the candidate's general irregular criterion. Do not promote or increment the verified count until the final journal text is directly compared (or a reliable version-of-record copy is obtained).

## Sources

- Breen et al., arXiv:2510.06650v1: https://arxiv.org/abs/2510.06650v1
- Breen et al., final DOI: https://doi.org/10.1016/j.laa.2026.02.034
- Li–Sun–Yang, arXiv:2612.12817v1: https://arxiv.org/abs/2612.12817
- Fasino–Tonetto–Tudisco, arXiv:2105.14438: https://arxiv.org/abs/2105.14438
- Zhou–Sun–Bu, DOI: https://doi.org/10.1016/j.disc.2017.07.029
