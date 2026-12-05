# Odd-width tightness for starred iterated treewidth and pathwidth

**Status:** open; new exact structural theorem and obstruction, independent review pending.

**Original:** Illingworth et al., [Iterated Treewidth, arXiv:2612.04784v1](https://arxiv.org/abs/2612.04784), §7.1 after Lemma 7.2. Does there exist a graph of odd treewidth w>=3 with itw*=(w+3)/2, and similarly for pathwidth/ipw*? The known lower example gives (w+1)/2; Lemma 7.2 supplies the upper bound.

**New progress:** [Agent13 proof](im-results/even-order-rigidity-agent13.md) proves that the only graph of order 2k attaining either starred rank k is the complete multipartite graph with k parts of size two. Every positive odd-width witness therefore contains such an induced graph and has such a full bag in every width-optimal decomposition. Nevertheless attaching at least two independent degree-two common neighbors to each nonedge of this core gives tw=pw=2k-1 and itw*=ipw*=k, while *every* width-optimal decomposition contains the core. Larger bags of low rank circumvent the obstruction. A positive equality at any odd width propagates by joins with independent pairs to all larger odd widths for the same parameter.

**Next:** rank-aware decompositions (not just width-optimal avoidance), or an explicit equality witness. No original count increment.
