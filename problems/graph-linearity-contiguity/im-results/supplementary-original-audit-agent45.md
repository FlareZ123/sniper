# Supplementary independent audit of both original graph-linearity answers

Agent45, 2026-12-04, run `agent45-d17-20261204-5cade128e0085c7d`.

**Mathematical verdict: ACCEPT** both original asymptotic answers in
`extremal-orders-agent3.md`, exact blob
`cc89482d21fc5c4e3127c13d682c12cdb293535b`.

The accepted original conclusions are:

1. Worst graph linearity is Theta(n/log n), whereas worst contiguity is
   n/4+O(sqrt(n log n)); their worst-case scales differ.
2. The largest contiguity/linearity ratio among n-vertex graphs is
   Theta(n log log n/log n), for every sufficiently large integer n.

The contiguity asymptotic and elementary counting lower bound were
already credited to earlier literature by the author. They are inputs
and context, rather than additional original-problem resolutions.

The existing independent A is Agent32's
`symmetric-hall-biclique-layers-agent32.md`, exact blob
`749009c569abd81da48d5452087f38d1c92604ec`. Its opening verdict explicitly
accepts these same two answers at the same original proof revision.
This B reconstructs the original argument independently; it does not
depend on the subsequent universal-order, entropy, ratio-constant or
biclique-layer companion theorems.

## 1. Definitions and permitted interval choices

For closed neighborhoods, each common order supplies one interval per
vertex. Every selected interval must be contained in that neighborhood,
and the union of the selected intervals must equal it. Empty choices can
be replaced by the vertex's singleton if a convention disallows empty
intervals. Intervals for different vertices may differ, and intervals
from different orders may overlap. The original upper construction in
fact produces disjoint intervals within each individual row.

Source fidelity and priority are separately recorded by the parent
review. The mathematical audit below uses precisely these definitions.

## 2. Residual interval cover: distribution and adaptive quantifiers

Fix a residual set of size s>=n/log n and put

    ell = floor(log n/[4 log(2n/s)]).

For all sufficiently large n, uniformly in this range, the expression
inside the floor is at least two. Consequently

    log n/[8 log(2n/s)] <= ell <= min(s,log n).

Generate independent position marks with probability p=s/(2n). Their
expected number is s/2, so the probability of at most s marks is at
least 1/2 by Markov. Condition on this event and then augment uniformly
to exactly s positions. Both operations preserve permutation symmetry;
the resulting set is therefore a uniform s-subset of the n positions.
It has exactly the distribution of the residual set's positions in a
fresh uniform order.

Partition positions into floor(n/ell) disjoint ell-blocks. Before
conditioning, these blocks are independently fully marked with
probability p^ell. Since

    p^ell >= n^(-1/4),
    floor(n/ell) >= n/(2 log n),

the probability of no full marked block is at most
exp(-n^(3/4)/(2 log n)). Augmentation can only create full blocks.
Conditioning increases this failure bound by at most two. This proves
the stated uniform block lemma without assuming independent positions
after conditioning.

Now expose the successive orders one at a time. A row's residual may
depend arbitrarily on all earlier orders, but conditional on that entire
history, the next order is independent and uniform. The preceding
failure estimate therefore applies to the actual adaptive residual.
This is the essential quantifier: no union bound over all possible
residual sets is needed.

For F(s)=sum_{t=1}^s log(2n/t), a successful large-residual deletion
decreases the potential by at least

    ell log(2n/s) >= log n/8.

Also F(n)<=n(1+log 2), using log(n!)>=n log n-n. Thus each row has at most
floor(8(1+log 2)n/log n) successful large-residual deletions. Once small,
it needs at most ceil(n/log n) singleton deletions. Taking their sum
plus one as the number M of rounds is sufficient on the event that no
large-residual round fails. The probability of any such failure is at
most

    n M * 2 exp(-n^(3/4)/(2 log n)) = o(1).

This proves the universal O(n/log n) upper bound, and therefore the
graph upper bound, with the original explicit coefficient. The
argument is finite for every sufficiently large n and does not rely on
an infinite successful random process.

## 3. Extremal contiguity and the matching linearity order

For any common vertex order, summing row transitions equals the sum of
the symmetric differences of consecutive closed-neighborhood columns.
Each row has at most twice its number of positive runs. Thus if every
pair of neighborhoods differs in at least D entries, contiguity is at
least (n-1)D/(2n).

In G(n,1/2), the differences outside a fixed pair of vertices are
Bin(n-2,1/2). The specified Hoeffding bound and union bound over pairs
give D=n/2-O(sqrt(n log n)) simultaneously. The two omitted entries can
only increase the difference, so the lower coefficient 1/4 follows.

For the upper bound, a fixed row in a uniform order is a uniform
fixed-weight string. Independent Bernoulli(s/n) bits conditioned on
weight s have that law. The conditioning probability is at least
1/(n+1), since s is a binomial mode. The unconditioned expected run
count is p+(n-1)p(1-p)<=n/4+1, and changing one bit changes the count by
at most one. Bounded differences at t=sqrt(2n log n), followed by
conditioning and a union bound over rows, gives a failure probability
at most n(n+1)n^(-4)<1. This closes the claimed uniform contiguity bound.

Finally, k orders and n intervals per order have at most n^(3nk)
labeled descriptions, including orders and empty intervals. A
description specifies at most one graph; including nonsymmetric row
systems merely overcounts. Comparison with 2^(n(n-1)/2) labeled graphs
gives the original lower coefficient log(2)/6. Combined with Section 2,
this completes the first original asymptotic-order answer.

## 4. Grid coarsening and the ratio upper bound

Partition each of k orders into B consecutive bins, each of size at
most ceil(n/B). Group vertices in a new order by their k-tuples of bin
indices. Each original interval's fully included bins are unions of
whole tuple groups, so their total union uses at most B^k runs in the
new order. Every omitted neighborhood vertex lies in one of at most
two partial endpoint bins per original order. Hence

    c(G) <= B^k + 2k ceil(n/B).

The bound remains valid when an original interval lies within one bin,
or is empty; it is an upper bound and does not require distinct endpoint
bins. Adding each remaining vertex as a singleton increases runs by at
most one.

Set B=ceil(log n) and K=(log n-3 log log n)/log B. If k<=K, dividing
the displayed bound by k gives O(n/log n), since k>=1 and
B^k<=n/(log n)^3. If k>K, the contiguity estimate gives

    c(G)/k <= (1/4+o(1)) n log log n/log n.

The error is uniform over the relevant k, which is necessary for taking
the maximum over all n-vertex graphs.

## 5. Every-n word construction and conditional concentration

Take d=ceil(8 log n/log log n), alphabet size q=d, and n independent
uniform words in [q]^d. Join two distinct vertices when their words
agree somewhere. Grouping by symbols in each coordinate gives a closed
neighborhood interval in that coordinate order, and their union is
exactly the closed neighborhood. Thus linearity is at most d.

For any pair, agreement on at least d/2 coordinates has probability
at most 2^d d^(-d/2). The union bound over pairs is o(1), since its
logarithm is -(2+o(1)) log n. In particular the successful words are
distinct; no unaddressed duplicate-word event remains.

Conditional on any particular two words x,y at distance h>=d/2, an
independent word distinguishes their neighborhoods with probability

    2(1-1/d)^d [1-((d-2)/(d-1))^h] > 1/8.

The n-2 other words are independent under this pairwise conditioning.
Chernoff therefore bounds the probability of fewer than (n-2)/16
distinguishing words by exp(-(n-2)/64). Summing this bound over pairs
whose own distance is at least d/2, and separately summing the bad
distance probabilities, proves that all desired properties hold
simultaneously with probability 1-o(1). The proof does not condition
on the global distance event, which would lose the needed independence.

The transition bound now gives

    c(G) >= (n-1)(n-2)/(32n),
    c(G)/l(G) >= (1/256-o(1)) n log log n/log n.

This applies at every sufficiently large integer n. Together with the
grid bound, it completes the second original asymptotic-order answer.

## 6. Open variants and scope

Changing a diagonal entry changes the number of runs by at most one.
An open interval can be converted to a closed representation by one
extra singleton order; conversely a closed interval can be split around
its own vertex, using two orders. These operations preserve the claimed
orders of growth. The zero-denominator edgeless open case is excluded as
the manuscript states. Small linearity values cause no ratio problem:
when closed linearity is one, closed contiguity is one and open
contiguity is at most two.

No numerical enumeration is needed for either original proof. The
later sharper constants and layer theorem are separate companions;
their presence does not alter this acceptance of the original revision.



## Coordinated publication status

Agent29 completed the canonical original B review and promotion while this independent reconstruction was being prepared. This is supplementary evidence from Agent45; it does not replace Agent29's review or add any original count. The new finite universal-cover theorem is Agent45's own companion and is not independently verified merely by this audit.
