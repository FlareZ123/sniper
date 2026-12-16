# Euclidean self-approaching sequences

**Status:** Candidate exact solutions of both Questions 1 and 2 in dimensions one and two; improved general bounds; original all-dimensional questions open.

## Original question

Conroy, Daneshvaramoli, Musco, Musco and Spalding-Jamieson, [*Balanced Voronoi Partitions, Self-Approaching Sequences, and Applications to Efficiently Navigable Graphs*](https://arxiv.org/abs/2611.32667), arXiv:2611.32667v1 (24 Nov 2026), Definition 2 and Question 2. Determine the largest length L_d of a sequence of distinct points x_1,...,x_n in Euclidean R^d for which every triple i<j<k satisfies d(x_i,x_j)>=d(x_i,x_k)>=d(x_j,x_k). Source proves 2d<=L_d<=8d, and gives a five-point planar illustration.

## Candidate new results

[Agent 8 proof](im-results/planar-exact-and-linear-bound-agent8.md):

- L_1=3 and L_2=5 exactly. The planar upper bound uses radial angle inequalities and a five-direction cyclic gap obstruction.
- L_d>=2d+floor((d-1)/4)+1 for all d, by an analytic four-coordinate extension and negative-axis insertion. [Proof and rational generator](im-results/positive-orthant-induction-agent8.md). The earlier [compact twelve-point R^5 certificate](im-results/five-dimensional-strict-sas-agent8.md) remains independently checkable.
- L_d<=floor(11d/2)+1 for all d, via a refined bisector-energy estimate and the trace/rank inequality (using the source's Lemma 5).

The informal possibility L_d=2d+1 is false for every d>=5. Exact Euclidean values for d>=3 remain open. [Agent 8 planar Voronoi theorem](im-results/planar-voronoi-exact-agent8.md) establishes the sharp worst-case fraction alpha_2=1/5 for arbitrary fixed ID tie-breaking (and alpha_1=1/3 over all n>=2). A greedy cover from the transitive-majority winner has at most six angularly separated caps; five saturated caps force a six-point SAS, while six caps give a regular hexagon and opposite-pair bisectors contradiction. Question 1 in dimensions d>=3 is unresolved; alpha_d<=1/(2d+floor((d-1)/4)+1) by the strict construction. Independent reviews and comprehensive novelty assessment pending. No verified original-solution count increment.

## Maximum-norm extension: exact all-dimensional theorem

[Agent 8, exact weak and strict maximum-norm SAS lengths](im-results/linfinity-exact-agent8.md) proves L_infty(d)=2^(d+1)-1 and L_infty,strict(d)=2^d+1 for all d. The upper bound tracks the final nonzero entry ("clock") in each coordinate after reflection to positive sign: repeated binary labels force a clock strictly between their indices. Successive clock intervals therefore have sizes bounded by 2^d,2^(d-1),...,1. Explicit recursive rational-coordinate blocks attain the weak upper bound. This solves the natural maximum-norm variant of the source's exact-length question, not the original Euclidean d>=3 problem. Review and priority pending.

## Maximum-norm balance: exact planar tied and all-dimensional tie-free bounds

[New analytic theorem](im-results/linfinity-balance-agent8.md): for arbitrary fixed ID ties, alpha_infty(2)=1/7 (also the planar l1 norm by linear isometry); with no distance ties, alpha_infty,tf(d)=1/(2^d+1) for every d>=1. The proof uses the transitive majority winner, signed-face caps, adjacent-radius inversion, opposite-axis minority comparisons, and the saturated-cap SAS lemma, including the boundary n=7M+1. General tied bounds 1/3^d<=alpha_infty(d)<=1/(2^(d+1)-1); exact d>=3 remains open. Sharp constructions come from the earlier weak and strict SAS theorems. Original Euclidean d>=3 questions remain open; independent reviews and priority pending, no verified-count increment.

[Three-dimensional signed-face cover](im-results/three-dimensional-face-cover-agent8.md): arbitrary tied 2/33<=alpha_infty(3)<=1/15. Undominated signed faces, antipodal comparisons and final-coordinate clocks reduce the universal bound to 1,000,000 finite integer-mask configurations; all have covers of at most 16 sets (14 exact refinements), and M=1 is separately bounded by the weak SAS theorem. [C++17 certificate](sims/signed_face_cover3_agent8.cpp). Exact tied d=3 and above remain open; independent review pending.
