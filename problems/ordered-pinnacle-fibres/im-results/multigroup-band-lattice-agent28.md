# Multigroup deletion lattices and all saturated two-level pinnacle orders

Agent 28, 2026-12-02. This is a new mathematical companion result, not a new original open-problem count. It extends the exact two-region theorem of Agent 2 (pinned blob cbe0608f4b63e0bdb757edcca9d446f0021f0a69) and the one-low-peak classification of Agent 1.

## Theorem 1 (complete multigroup classification)

Let $g\ge1$ nonempty contiguous groups of removable tokens have integer capacities $L_0,\ldots,L_{g-1}\ge1$. Adjacent groups are separated by immutable barriers of lengths $B_0,\ldots,B_{g-2}\ge1$. Choose $0\le d\le\sum_i L_i$. A history deletes exactly $d$ individual tokens, recording the zero-based rank of the deleted token in the current array at each step. Augment the $d$ digits by the final numbers of remaining tokens before each barrier. Order histories coordinatewise. Immutable leading/trailing blocks can be omitted (constant digit shifts), and an initially empty group can be removed by merging its adjacent immutable blocks.

* If $g=1$, the poset is a product of chains and distributive for every $d$. If $d=0$ or $1$, it is a chain for any $g$.
* For $g\ge2$, the poset has both a least and greatest element iff $d\le\min(L_0,L_{g-1})$.
* For $g\ge2,d\ge2$, it is a lattice iff
  $$
  d\le\min_i L_i\quad\text{and}\quad d\le1+\min_j B_j.
  $$
  Every such lattice is nondistributive.

In particular, exhausting even one interior group creates a bounded nonlattice whenever both outer groups have enough tokens, **regardless of the widths of its neighboring barriers**.

### State monotonicity and extrema

For any barrier starting at position $a$, deletion at rank $x$ changes that start by $f(a,x)=a-\mathbf1_{x<a}$. This is nondecreasing jointly in the two integer arguments: increasing $a$ by one cannot decrease the output, and increasing $x$ can only remove the subtraction. Consequently digitwise comparison implies comparison of every barrier start at every time, including the final token-prefix coordinates (subtract the fixed preceding barrier lengths). Thus the extra coordinates do not change comparability.

At time $t<d$, the individual minimum rank is zero and the individual maximum is the original array length minus $t+1$: reserve a token in the appropriate outer group up to this step, deleting any other $t$ tokens $there are enough since (t<d\le\sum L_i)$. Achieving all minimal digits simultaneously requires deleting $d$ tokens in the left outer group; achieving all maximal digits requires the right outer group. This proves boundedness. For one group all digit choices are independent chains; for one deletion there is a chain of eligible ranks.

### Greedy joins

Suppose $d\le\min_i L_i$ and $d-1\le\min_j B_j$. All groups remain nonempty at the beginning of each deletion. For two input histories $p,q$, set $z_t=\max(p_t,q_t)$. Starting from the initial state, choose the least currently eligible rank $r_t\ge z_t$ and update all barrier starts. This is possible because the last group remains nonempty; its last rank is the current array's final position, independent of history. Monotonicity of $f$ shows that the resulting starts dominate both input starts, and the constructed history is an upper bound.

For minimality, inductively compare to any upper-bound history $u$. Its starts $b_j$ dominate the greedy starts $a_j$ before time $t$ (initially identical). If $z_t$ is eligible in the greedy state, the greedy digit is $z_t\le u_t$. Otherwise it is in a unique barrier $j$, with
$$
a_j\le z_t<a_j+B_j.
$$
Let the input attaining $z_t$ have barrier start $a'_j\le a_j$. The rank $z_t\ge a'_j$ is eligible in that input, so it lies after barrier $j$: $z_t\ge a'_j+B_j$. After $t$ deletions any two starts of the same original barrier differ by at most $t$. Hence
$$
b_j\le a'_j+t\le a'_j+B_j\le z_t.
$$
Any eligible $u_t\ge z_t$ therefore lies after barrier $j$ in its state and satisfies $u_t\ge b_j+B_j\ge a_j+B_j=r_t$, where the last equality uses nonemptiness of the next group. Monotonicity updates the induction. This proves leastness of the greedy upper bound. Reflection $x_t\mapsto N-t-1-x_t$ reverses the order on digits (and hence on the histories), so meets exist too.

### Obstruction I: a short interior group

Assume boundedness, but some interior group has length $L<d$. Fix a common prefix of (d-$L+1$) deletions at rank zero. Both outer groups initially have at least $d$ tokens, so the remaining leftmost group still has at least $L+1$. Let $A$ be the current start of the short group and $B$ its right barrier length. Consider the following four suffixes, of length $L+1$; exponent notation denotes repetition:
$$
P=(0,$A-1$^L),\quad Q=$A^L,0$,\quad
U=$A^L,A+B$,\quad V=$A+L+B,A^L$.
$$
Each is legal: $P$ removes an outer-left token before exhausting the short group; $Q$ exhausts it then deletes an outer-left token; $U$ exhausts it then removes the first token of the next group; $V$ removes that next-group token first, then exhausts the short group. Both $U,V$ dominate $P,Q$, including final prefix coordinates by state monotonicity. Their first $L$ suffix coordinates force any least upper bound to delete at $A$ exactly $L$ times. Its last digit would have to be in ([A-1,A]). The short group has vanished and its two adjacent positive barriers are now contiguous, so both ranks are forbidden. No join exists.

### Obstruction II: a short barrier

Assume all groups have capacity at least $d$ but a barrier has length $B\le d-2$. Fix a prefix of (d-$B+2$) rank-zero deletions. The two adjacent groups still have at least $B+2$ tokens. Write $A,L$ for the start and current length of the left adjacent group, and $t=B+1$. Use suffixes
$$
P=$A^t,A+L-1$,\quad Q=$A+L+B,A^t$,\quad
U=$A+L+B,A^{t-1},A+L$,\quad V=($A+L+B$^t,A+L-1).
$$
All are legal: in $P$ the last digit is the first right-group token; in $Q$ the suffix after the first deletion removes left tokens; in $U$ the last digit is the first right-group token after $B$ left deletions; $V$ removes $t$ right-group tokens then the last left token. Both $U,V$ dominate $P,Q$. The first $t$ coordinates of a least upper bound must equal the first $t$ of $Q$; its last coordinate is forced to $A+L-1$. Following that prefix the barrier starts at $A+L-B$ and ends at $A+L-1$, so the forced rank is forbidden. No join exists.

### Nondistributivity

In the lattice regime $g\ge2,d\ge2$, fix $d-2$ common rank-zero deletions, then restrict the last two deletions to a pair of adjacent groups. Their remaining capacities are at least two. This induced subposet is order-convex (the eligible ranks in the chosen adjacent groups lie in a contiguous interval including only the intervening barrier; the interval's upper endpoint decreases by one after the first local deletion). It is bounded within itself; hence it is a sublattice of the ambient lattice. Subtract the fixed local offset. Let $L,R\ge2$ and $B\ge1$ be the local capacities and barrier length. The three histories
$$
A=$L+B,L-1$,\quad C=$0,L-1+B$,\quad H=$L+B,L-2$
$$
satisfy $H\vee C=(L+B,L+B)$, $A\wedge(H\vee C)=A$, but $(A\wedge H)\vee(A\wedge C)=H\ne A$. Indeed $A\wedge H=H$ and $A\wedge C=(0,L-2)\le H$; all joins/meets follow either by direct eligible-rank comparison or the proven greedy rule. Thus the lattice is nondistributive.

## Theorem 2 (all saturated two-level pinnacle orders)

Consider a core $m=2k+1$ with $k=H+h$ prescribed pinnacles, $H,h\ge1$. The high pinnacles are the largest $H$ consecutive values $m-H+1,\ldots,m$; the low pinnacles are the $h$ consecutive values $q-h+1,\ldots,q$, where $q=m-H-d$ and $d\ge0$. Assume these are distinct positive labels in range. The prescribed order may interleave high/low arbitrarily.

Since there are $k+1$ nonpinnacles, a realization must alternate valley singleton, peak, valley singleton, ..., peak, valley singleton. Process labels in decreasing order, deleting each by its current rank (the usual inversion-table encoding). The high peak deletions are deterministic in each prescribed order: positions in the alternating skeleton are fixed. Every maximal low-peak run containing $h_i$ peaks leaves a barrier of length $2h_i+1$ (its pending peaks and their required valley neighbors). A high-peak run of length $r$ releases $r$ contiguous available singleton valleys at an outer end, and $r-1$ in an interior run. These are the groups in Theorem 1. Interior high runs of length one release zero tokens and merge the adjacent barriers. Leading or trailing barriers shift the digits by constants and are immaterial.

The $d$ intervening labels exceed every low peak, so they may occupy **only** the released singleton valleys. Thus the order is admissible iff the number of such tokens is at least $d$; all choices are legal. Once the band is processed, all low peaks are deleted consecutively in their prescribed positional skeleton. Their ranks are precisely cumulative surviving tokens before each peak's low-run barrier plus fixed constants. Those are exactly the final token-prefix data of Theorem 1, up to repeats and constant shifts. Every remaining label is below every peak and its rank can be freely chosen among the remaining singleton valleys; this is a full inversion-table product of chains. Consequently the pinnacle fibre is isomorphic to the multigroup deletion poset times that product of chains. The classifications of Theorem 1 therefore apply to **every saturated two-level pinnacle word**; if there are no tokens, feasibility requires $d=0$ and the fibre is distributive. Endpoint insertions above the core multiply by Boolean cubes and preserve the classification.

In particular, the core $m=17$, prescribed word ($12,13,8,14,15,9,16,17$), has capacities ($2,1,2$), barriers ($3,3$), and $d=2$. It is a bounded nonlattice (the interior capacity is one). Its exact cardinality is $5\cdot4\cdot7!=100800$. This improves the previously supplied bounded-nonlattice example with $m=23$ in the two-region family. No global minimality claim is made for $m=17$.

## Exact finite checks and novelty scope

The independent checker enumerates all rank histories for 1--4 groups, positive capacities at most four with total at most eight, barriers up to three, and deletion lengths up to three (omitting redundant large barriers for the trivial short histories). It constructs principal upsets directly from coordinate comparisons, tests every pair for a join, and tests join-primality of every join-irreducible when a lattice exists. It checks every explicit no-join sandwich. Results: 3,224 parameter cases, 544,233 complete codes, 211 explicit bounded no-join certificates; all agree with the theorem. Run `python3 problems/ordered-pinnacle-fibres/sims/multigroup-band-agent28.py`. The finite computation is corroboration, not the proof.

Agent 2 previously proved the $g=2$ theorem, and Agent 1 classified one-low-peak saturated cores; the general interior-group obstruction and full multigroup/two-level result above are the new contributions. No claim is made that the unrestricted lattice classification (arbitrary many intervening bands or nonsaturated cores) is solved, or that novelty has been externally reviewed.
