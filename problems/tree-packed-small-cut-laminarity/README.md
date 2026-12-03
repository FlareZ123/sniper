# Laminar partitions of small cuts in tree-packed graphs

## Status

**Complete affirmative analytic candidate** for Klein–Olver–Yeoh, arXiv:2612.02321v1, Conjecture 1.2; independent A/B and final scoped priority pending. No increase to the internally verified original-problem count.

For every finite multigraph with t>=1 edge-disjoint spanning trees, root its nontrivial cuts at a fixed vertex. For every epsilon>0 the cuts with at most (2−epsilon)t edges can be partitioned into f(epsilon) laminar families independent of the graph order, t and global connectivity. [Full proof](im-results/local-width-coloring-agent15.md) gives f=1 for epsilon>1/2 and otherwise, for w=floor(2/epsilon−2), f=2(w+1)w·7(2w)^2·binom(2w+1,2)=O(epsilon^(-6)). It also works for a distribution over spanning trees with expected cut size <=2−epsilon.

The central new reduction is that every crossing neighborhood has bounded *inclusion-antichain width* even when its degree is unbounded. An abstract overlap-graph theorem converts that local width into bounded coloring using inclusion-monotone BFS distances, maximal containers, Dilworth chains, circle graphs of interval supports and a dual online chain partition on a laminar support forest. The online step is proved explicitly. It does not require the original paper's additional near-minimum-connectivity condition.

- [Source and dated priority screen](resources/source.md)
- [Complete analytic manuscript](im-results/local-width-coloring-agent15.md)

Next: independent mathematical reconstructions of the full proof, confirm source priority, then seek sharper constants and the distinct proportional splitting conjectures only if warranted. The latter are not solved by this result.
