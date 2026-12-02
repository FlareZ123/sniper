# Minimum connected induced subgraphs at prescribed cut count

**Status: complete analytic candidate, independent reviews and source/priority gate pending; not counted as verified.**

## Source and target

Ahmed Alghafri and Audace A. V. Dossou-Olory, *Graphs with a given number of cut vertices and the fewest connected induced subgraphs*, [arXiv:2612.00029v1](https://arxiv.org/abs/2612.00029), announced 2 Dec 2026; [accessible abstract mirror](https://arxiv.symmetricfunctions.com/paper/2612.00029v1). Original earlier open task: Dossou-Olory, [arXiv:1910.04552](https://arxiv.org/abs/1910.04552) (2019 preprint, 2021 publication). For fixed n and c, minimize N(G), the number of nonempty connected vertex-induced subgraphs of a finite simple connected n-vertex graph with exactly c cut vertices. The new paper's accessible abstract conjectures all minimizers are chains, consisting of a path with terminal pendant vertex, two pendant vertices or cycle decorations. It reports exact c<=4 and c>=n-4, exhaustive n<=12, and two-cycle chains tying at (12,6) and winning over the previously considered endpoint types at (13,7). Abstract accessed 2026-12-02; full v1 text unavailable via current web access, so exact source wording and overlap with authors' lemmas remain to be checked.

## Complete candidate

[Self-contained analytic proof](im-results/complete-classification-agent22.md): for every admissible n,c>=1 all minimizers are paths of c cut vertices with the two canonical endpoint decorations (a leaf at size 1, two leaves at size 2, cycle at size >=3; for c=1 both share the sole cut). For c=0, cycles uniquely minimize when n>=3. Let r=n-c, a+b=r, T_j=j(j+1)/2, A_j=T_j+1, D_j=T_j-[j=2], T_{-1}=0. The exact optimum is the minimum over 1<=a<=floor(r/2) of T_{c-2}+(c-1)(A_a+A_b)+A_a A_b+D_a+D_b, equivalently a convex quadratic in ab with vertex (4c+3-r)/2 and a size-two correction. All equality cases follow from strict reductions.

Key new ingredient: for any rooted connected H, k=1+#nonroot cuts, r=|V|-k, R=N_root(H), N=N(H), one has R>=k+T_r and N+lambda R >= T_k+(k+1)T_r-[r=2]+lambda(k+T_r) whenever lambda>=r, with equality only the canonical rooted one-ended chain. A weighted centroid of the block-cut tree forces canonical arms. For a central block with t>=3 cuts, each arm must have d_i=x_i+T_{a_i}<r-a_i. A coefficientwise st-order complement lower bound then strictly exceeds the single-leaf chain F(c,r,1). Two-cut blocks and cut-centered branching/interior decorations are strictly eliminated; c=1 and c=0 are settled explicitly.

[Exact diagnostic](sims/complete_classification_agent22.py): 995 atlas graphs, 6,780 rooted instances, 15 positive-cut equality graphs, 20,000 random rooted cacti, 24,474 random admissible central tuples and 77,720 small box vertices PASS. [Earlier terminalization proof](im-results/terminalization-agent22.md) and [diagnostic](sims/chain_cactus_agent22.py) preserve the first checkpoint (96,104 cactus comparisons, 85 literal chain counts, 500 independent DP comparisons).

## Remaining gates

The mathematical proof is intended to settle the abstract formulation in full; independent mathematical reviews A/B and exact source text/priority assessment are outstanding. In particular check rooted induction, centroid replacements, central coefficient inequality (11), and the two-cut bound. No verified-count increment.
