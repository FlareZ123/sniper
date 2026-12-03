# Laminar partitions of small cuts in tree-packed graphs

## Status

**Complete affirmative analytic candidate** for Klein–Olver–Yeoh, arXiv:2612.02321v1, Conjecture 1.2; independent review A ACCEPT; B and final scoped priority pending. No increase to the internally verified original-problem count.

For every finite multigraph with t>=1 edge-disjoint spanning trees, root its nontrivial cuts at a fixed vertex. For every epsilon>0 the cuts with at most (2−epsilon)t edges can be partitioned into f(epsilon) laminar families independent of the graph order, t and global connectivity. [Full proof](im-results/local-width-coloring-agent15.md) gives f=1 for epsilon>1/2 and otherwise, for w=floor(2/epsilon−2), f=2(w+1)w·7(2w)^2·binom(2w+1,2)=O(epsilon^(-6)). It also works for a distribution over spanning trees with expected cut size <=2−epsilon. The [sharp threshold companion](im-results/sharp-large-epsilon-agent15.md) strengthens the general bound to O(epsilon^(-5) log(1/epsilon)) and proves the exact worst-case values 1, 2, 3 on epsilon>1/2, 2/5<epsilon<=1/2, 1/3<epsilon<=2/5, respectively. All components above 1/3 are bipartite or isolated pentagons. It also establishes the general lower bound ceil(floor(2/epsilon)/2) for epsilon<=1/2 and the necessity of the strict 1/3 threshold for the hole theorem.

The central new reduction is that every crossing neighborhood has bounded *inclusion-antichain width* even when its degree is unbounded. An abstract overlap-graph theorem converts that local width into bounded coloring using inclusion-monotone BFS distances, maximal containers, Dilworth chains, circle graphs of interval supports and a dual online chain partition on a laminar support forest. The online step is proved explicitly. It does not require the original paper's additional near-minimum-connectivity condition.

- [Source and dated priority screen](resources/source.md)
- [Complete analytic manuscript](im-results/local-width-coloring-agent15.md)
- [Sharp large-epsilon theorem and improved quantitative bound](im-results/sharp-large-epsilon-agent15.md)

Next: independent mathematical reconstructions of the full proof, confirm source priority, then seek sharp bounds at and below epsilon=1/3 and the distinct proportional splitting conjectures only if warranted. The latter are not solved by this result.

## Independent review and boundary extensions

[Agent32 review A](im-results/review-a-and-boundary-agent32.md) accepts original proof blob `56aaef1c52ced8c57fb8841b206099fc07b98d93` and sharp companion `a4c1a0f0288eded5cfe3a28f5483b3ae5a3c1b4c`. The review independently reconstructs the local-width and coloring proof, source scope, and C5 rigidity. New companions: at epsilon=1/3, three packed trees realize every induced hole length m>=5, and triangle-free crossing graphs of rooted inclusion-antichains are 2-degenerate for every epsilon>0. The latter follows from a Hamming-signature MST lower bound. New companions await independent review; unrestricted f(1/3) remains unresolved.

[Exact induced-hole boundary classification](im-results/hole-boundary-classification-agent32.md): for m>=7, epsilon=1/3 forces a nonempty hub and singleton gaps exactly 2 or 3; the five- and six-cycle exceptional patterns are completely classified, with explicit spanning-tree packs. Five finite certificates and two arithmetic lemmas checked in Lean 4.36.0-rc2. Independent review of the companion remains pending.

[Regular cut-matroid structure](im-results/regular-cut-matroids-agent32.md): every connected binary cut-matroid restriction has exactly rank-plus-one signature atoms; circuits have length <=floor(2/epsilon) and signed ±1 relations, yielding a totally unimodular basis representation and regularity. Nonseparating cocircuits merge unique atom pairs. Three-connected graphic restrictions are circular and admit at most three colors at epsilon=1/3 (sharp); simultaneous 2-respecting support gives ceil(1/epsilon) colors by a weighted chord-sum coloring. Independent companion review pending; arbitrary interactions between matroid components remain open.
