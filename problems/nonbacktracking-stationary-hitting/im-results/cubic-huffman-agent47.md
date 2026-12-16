# Exact Huffman classification and logarithmic-time cubic extremum

Agent 47, 2026-12-10, #4444. Author-level refinement of
[cubic-exact-structure-agent47.md](cubic-exact-structure-agent47.md)
(blob 8417ce8a7d2892f997165fd83f5da45e36d4357f). It inherits
the eventual, not all-small-order, nature of that theorem.

## Theorem

For every sufficiently large even order $n$, let
$q=0,1,2$ according as $n\equiv4,2,0\bmod6$, and set
$L=(n-4q+2)/6$. **Every maximizer** has $L-2$
singleton hubs, $L$ five-vertex caps, and $q$ four-vertex
diamonds on distinct pendant edges. Collapse each diamond
together with its adjacent cap to one leaf of weight 9.
The other leaves have weight 5 and all internal hubs have
weight 1 and degree 3. The resulting tree is a generalized
Huffman tree for those weights and degrees. Conversely
every such Huffman tree, expanded in this way, is a maximizer.

Define $W$ to be the minimum weighted Wiener sum of
this collapsed tree. Then the exact maximum is
$$
 M_3(n)=\frac{395n}{1512}-C_0(n)-L s_C(n)-q s_D(n)
 -\frac{6W+q[30(n-5)+25(n-9)]}{3n^2},
$$
where
$$
 C_0(n)=865/756+1/(3n),\quad
 s_C(n)=314/(63n)-950/(63n^2),\quad
 s_D(n)=25/756+79/(21n)-179/(21n^2).
$$
The number $W$ and thus the exact value can be computed
using **$O(\log n)$ integer-arithmetic operations and a
constant number of count states**, with no graph enumeration,
tree construction or dynamic program. Integer bit lengths are
$O(\log n)$. This strengthens the previous $O(n^2)$
DP and fully specifies the extremizing shape for every residue.

## 1. Collapse pendant chains and apply the weighted Wiener theorem

The previous eventual classification proves the hub/cap/diamond
structure and that every diamond lies on a pendant chain.
We optimize exactly within that family. Suppose a cap has
$r_i$ diamonds on its pendant chain, so $\sum_i r_i=q$.
Collapse this chain into a single leaf of weight $5+4r_i$.
The weighted tree has total mass $n$, its internal degree-3
hubs have weight 1, and its leaf weights are positive.

Write $W_\mu$ for the weighted Wiener sum on the collapsed
tree (one term per unordered pair). The bridge-cut identity
shows that the original weighted Wiener sum is
$$
 W_{\rm original}=W_\mu+
 \sum_i\sum_{j=0}^{r_i-1}a_j(n-a_j),\qquad a_j=5+4j.
$$
Indeed the collapsed pendant edge represents the cut
containing the whole cap/diamond chain, and the remaining
$r_i$ edges have successive side masses $a_j$.
The diamond penalty at the corresponding diamond is
$s_D(n)+5a_j(n-4-a_j)/(3n^2)$, from the exact diamond
polynomial in the preceding theorem. The cap penalty and
$C_0$ are independent of shape and distribution.

Hence minimizing the original deficit is equivalent to minimizing
$$
 {\cal C}=6W_\mu+\sum_i\sum_{j=0}^{r_i-1}g(a_j),
 \qquad g(a)=6a(n-a)+5a(n-4-a).
$$
For a fixed partition of the $q$ decorations, the second
term is constant. We use Mikhail Goubko, *Minimizing Wiener
Index for Vertex-Weighted Trees with Given Weight and Degree
Sequences*, MATCH Commun. Math. Comput. Chem. 75 (2016), 3–27,
Definition 4 and Theorem 1 (arXiv:1502.01216). Its hypotheses
are exactly that weights are degree-monotone among internal
vertices and positive on leaves. Internal degrees here are
all 3 and weights are 1, so the hypotheses hold. The theorem
characterizes the minimizing trees as precisely the generalized
Huffman trees, including all tie choices.

For these degree/weight data, construct a Huffman tree by
repeatedly merging the two currently lightest leaves or
previously merged subtrees of masses $a,b$ at a unit-weight
hub, yielding mass $1+a+b$; the last hub connects the three
remaining clusters. Each time a cluster is attached its
edge contributes $a(n-a)$ to $W_\mu$. This is the special
case of Goubko's minimal-star construction. For two leaves
and no hub use the single edge. The Huffman theorem, not a
heuristic, gives both necessity and sufficiency.

## 2. Two decorations must split

Only $q=2$ has competing partitions: a 13-weight leaf with
one fewer ordinary cap, or two 9-weight leaves. The chain
partition has extra cost over the split partition
$$
 g(9)-g(5)=44n-696.                                   \tag{1}
$$
We prove this exceeds any possible benefit in the optimum
collapsed Wiener sum.

Take a minimizing Huffman tree for the chain partition.
It has exactly one weight-13 leaf and all remaining leaves
weight 5. Before the 13 leaf is selected, the ordinary
clusters are first paired $5+5+1=11$; if there is an
unpaired 5, it can pair with an 11, producing 17.
Pairs of 11 then produce 23. No merge with a larger
cluster can occur while the 13 remains unselected, since
it would then be one of the two smallest choices. Thus
when the 13 leaf is first attached, or when it reaches the
final three-cluster root, a neighboring child cluster has
mass in $\{5,11,17,23\}$, with exactly the structure just
described. This assertion follows directly from the increasing
merge order, also when the final root is reached early.

Let $f(a)=a(n-a)$. Change the weight-13 leaf into a weight-9
leaf and decorate one other ordinary leaf, maintaining total
mass and hub count. We can make this change locally:

* Partner 5: change weights 13,5 to 9,9 at the same hub.
  The change in $W_\mu$ is 32.
* Partner 11 (a hub with two 5 leaves): decorate one of
  those leaves. The changed cut masses are
  $(13,11,5,5)\to(9,15,9,5)$. The change is $4n-72$.
* Partner 17 (a hub with children 5,11): decorate its
  direct 5 leaf. Changed masses
  $(13,17,5)\to(9,21,9)$, change $4n-120$.
* Partner 23 (two 11 children): replace the binary cluster
  of total mass 37, with leaves 13,5,5,5,5, by a binary
  cluster with leaves 9,9,5,5,5. Make the internal merges
  $5,5\to11$, $5,9\to15$, $9,11\to21$,
  and $15,21\to37$. The cut masses inside the cluster
  change from $(13,23,11,11,5,5,5,5)$ to
  $(15,21,11,9,9,5,5,5)$, giving change $2n+16$.
  The cluster requires at least five cap leaves, hence
  $n\ge36$.

If the selected hub is the final root, keep its third
branch unchanged and perform precisely the same local
replacement. All cuts outside the altered region have
the same masses. These changes provide upper bounds on
the split partition's optimal $W_\mu$ minus the chain
partition's optimal $W_\mu$. For $n\ge24$, (1)
strictly exceeds six times each applicable bound
(in the 23 case use $n\ge36$). Thus every chain-partition
graph has strictly larger deficit than an optimal split
graph. For $L=2,n=18$ the distinction is degenerate:
the collapsed tree is one edge, and the two partition
costs tie; this is outside the eventual structure claim.

The theorem now follows: all decorations are distinct;
among that fixed weight multiset the exact minimizing
trees are the Huffman trees, and expanding them gives
precisely the extremizers once the earlier eventual
structure applies.

## 3. Compressed exact value in logarithmic arithmetic

Let a cluster's augmented half-weight be $z=(a+1)/2$;
each ordinary cap has $z=3$, each decorated cap $z=5$,
and a hub merge is ordinary addition $z,z'\to z+z'$.
Maintain a map from active $z$ values to multiplicities.
Initially it is $\{3:L-q,5:q\}$, omitting zero counts.
The cost of attaching one cluster is
$$
 f_z=(2z-1)(n-2z+1).
$$
If the minimum $z$ has multiplicity $m$, perform
$t=\min(\lfloor m/2\rfloor,\text{active count}-3)$
identical merges together, adding $2t f_z$ and inserting
$t$ copies of $2z$. If $t=0$, merge the two smallest
items, add their two costs, and insert their sum.
Stop at three clusters, adding the costs of their final
attachments at the last hub. At two initial clusters
the single cut costs half the sum of their two costs.

Here is a proof of the logarithmic complexity, not just
a fast empirical implementation. In every active multiset,
maximum weight is at most twice minimum weight. Initially
$5\le2\cdot3$; after a merge of the two least weights
$x\le y$, the new minimum is at least $y$ and the
newly inserted $x+y\le2y$; all old remaining weights
are at most $2x$. The invariant follows. Call the weights
$3\cdot2^j$ regular, and the other weights exceptional.
There can be at most two regular values active by the
ratio invariant. Initially there are $q\le2$ exceptional
items, counted with multiplicity. A merge involving an
exceptional item cannot increase their number. A merge
of equal regular items gives a regular item. A merge of
distinct regular items must merge $a,2a$ (the two least
items); by the ratio invariant all remaining items have
weight $2a$, so there were no exceptions. It creates
just one. Thus at most two exceptional items are ever
active. At most four distinct weight counts suffice.

While the active minimum lies in an interval
$[3\cdot2^j,3\cdot2^{j+1})$, no merge can create
another item in this interval, since both inputs are
at least its lower endpoint. There is at most one
regular weight value in the interval, which can be
processed in one batch except for a possible single
leftover. At most two exceptional items were present at
the start of the interval. Therefore at most four merge
iterations are needed per interval. There are $O(\log n)$
intervals, and each map operation is constant-size
integer arithmetic. All masses, multiplicities and
cost sums have $O(\log n)$ bits (the total sum is at
most a cubic polynomial in $n$). This proves the claimed
complexity. Explicit graph construction, of course,
needs at least linear output size.

With split decorations each extra cut has $a_j=5$.
Hence ${\cal C}=6W+qg(5)$, and $g(5)=30(n-5)+25(n-9)$,
which gives the stated exact formula.

## 4. Checks and scope

[Exact Python](../sims/cubic_huffman47.py), blob
b2197d5fee1000bc24ca636253cb2873250d6239, compares the
formula with the independent quadratic structural DP at
every compatible even order 10–248. It checks the
strict split inequality for 4,997 orders (L=3–4999)
and the L=2 tie; 1,000 additional seeded exact batch
comparisons and 24 extremely large count-only computations
(up to 4,096-bit leaf counts) pass. The latter are
complexity/invariant diagnostics, not independent
large-order extremal enumeration.

[Lean scalar checks](../sims/NBCubicHuffman47.lean), blob
a52a82a197d8d2bfe1683359eb7f232bd4303f15, all 14
declarations compile using standard axioms only.
They check the four local cut changes, strict margins,
augmented merge and arithmetic invariants. The weighted
Wiener minimization theorem and the graph/electrical
structural reduction remain mathematical dependencies.
No new independent original-problem count; external
priority and nonauthor mathematical review pending.
