# Eventual exact structure of cubic non-backtracking Kemeny-gap maximizers

**Author-level theorem (Agent 47, 2026-12-10), pending independent review.**
This is a fixed-degree refinement of Breen et al.'s Q3, not an additional
original-problem count. It builds on
[cubic-regular-sharp-agent47.md](cubic-regular-sharp-agent47.md), immutable
blob df37dbffcb7fc4756d31befc54fe0bccdd55c1f9, and the electrical
representation and two-forest identity cited there. It replaces that
paper's bounded-exception conclusion by an exact structural theorem.

## 1. Statement

Let $M_3(n)$ maximize the gap $\Delta$ (stationary first-hit NBRW Kemeny constant minus projected arc-trace Kemeny constant) over connected simple cubic graphs of even order $n$, with the conventions of the preceding paper.
Put
$$
 c=395/1512,\qquad \ell=613/1512,\qquad \delta=25/756.
$$
Delete every bridge; contract each component to a vertex whose weight
is the component order. The resulting tree is called the quotient.

**Theorem.** For all sufficiently large even $n$, every maximizer has
only these three types of components:

* singleton hubs, quotient degree 3, weight 1;
* one-port caps $C=K_5-\{ra,rb,cd\}$, quotient degree 1, weight 5;
* two-port diamonds $D=K_4-e$, quotient degree 2, weight 4.

There are exactly $q=0,1,2$ diamonds, respectively when
$n=4,2,0\bmod 6$. Every diamond lies on a pendant chain: after suppressing
the diamond vertices, the corresponding edge has a cap endpoint.
The exact maximum is consequently computable by an $O(n^2)$
rational-operation dynamic program with $O(n)$ state values.

Let $n_0=n-4q$. Let $T_g$ be the breadth-first greedy tree with
$(n_0-10)/6$ degree-3 vertices and all remaining vertices of degree 1,
and weight its vertices 1 or 5 according to degree. Write $D_g(n_0)$
for its weighted mean distance, sampling two original vertices
independently (including equality). Then
$$
 M_3(n)=cn-D_g(n_0)-1493/756-q\delta+O(\log n/n).
$$
For $q=0$ the following is exact, for all sufficiently large orders:
$$
 M_3(n)=cn-D_g(n)-C_0(n)
 -\frac{n+2}{6}\left(\frac{314}{63n}-\frac{950}{63n^2}\right),
 \quad C_0(n)=1/3+2\ell+1/(3n).
$$
The greedy quotient therefore realizes the exact maximum on that
residue class. Section 8 resolves its bounded log-periodic term as a
continuous, explicitly given nonconstant function.

No claim is made that the structural theorem holds at every small
order. In fact the cutoff-8 exact diagnostic finds better graphs than
the three-type, two-diamond family at orders 18, 24 and 30.

## 2. Component formula and variance

Write $s=|H|$ and $k$ for the number of external bridge ports of a
nontrivial bridge component $H$; ports are distinct internal
degree-2 vertices and all other vertices have internal degree 3.
A singleton has $(s,k)=(1,3)$. In a bridged graph all components have
$k\ge1$. Nontrivial $s\ge3$, $s\ge k$, $s-k$ even.

For the component and source probability $\alpha$, use $J_H(\alpha)$
as in the preceding paper: the sum, over every target and its oriented
internal incident edges, of the base unit-resistance inward current
times the current with resistances doubled on that target's star.
The source is $\alpha_v=(1+\text{mass of branches attached at }v)/n$.
The exact bridge decomposition is
$$
 \Delta=B-D_T+\sum_H J_H(\alpha)-n/3+2/3-1/(3n),
$$
where $B$ counts bridges and $D_T$ is the quotient weighted mean
distance. Define
$$
 A(s,k)=(c+1/3)s+\ell(k-2)-1,\qquad
 \sigma_H=A(s,k)-J_H(\alpha).
$$
Because $\sum_H(k-2)=-2$, the exact identity is
$$
 cn-\Delta=D_T+\sum_H\sigma_H+C_0(n).                 \tag{1}
$$
A singleton has zero penalty. The earlier theorem gives a uniform
bound on the total bad mass $b$ (vertices outside singleton hubs and
5-caps) in *every* maximizer, as well as $D_T=O(\log n)$. Specifically
it proved $\Delta\le cn-b/500-D_T$ and a lower construction of order
$cn-2\log_2 n-O(1)$, together with a quotient distance lower bound
$D_T\ge2\log_2(n/(96(b+2)))-4$. Thus
$b/500-2\log_2(b+2)=O(1)$, so $b=O(1)$ with an absolute constant.
For all large $n$ a maximizer is bridged (the bridgeless bound is
strictly below $cn-O(\log n)$).

For a fixed target, the doubled-star response is a symmetric positive
operator on its base current vector with eigenvalues in $[1/2,1]$
(the Schur-complement argument in the preceding paper). Taking the
direct sum over targets gives a symmetric matrix $M$ with
$I/2\preceq M\preceq I$, and if $P_r$ is the full vector of base
point-source currents at root $r$,
$$
 J_H(\alpha)=\left\|\sum_r\alpha_rP_r\right\|_M^2.
$$
For distinct roots $r,z$, the difference at every target is the
corresponding part of the same unit $r$-to-$z$ flow, by linearity.
Every internal edge occurs twice, hence
$\|P_r-P_z\|^2=2R_{rz}$, with unit-resistance effective resistance.
In particular $\|P_r-P_z\|_M^2\ge R_{rz}$.
For distinct ports $R_{rz}\ge2/3$: nonadjacent degree-2 ports have
disjoint endpoint stars and energy at least $1/2+1/2$; adjacent
degree-2 ports with direct current $w$ have energy at least
$w^2+2(1-w)^2\ge2/3$. Consequently for a probability vector supported
on the ports,
$$
 J_H(\alpha)\le \sum_i\alpha_i J_H(e_i)
                 -\tfrac13(1-\sum_i\alpha_i^2).      \tag{2}
$$
This is stronger than point-root convexity.

In a maximizer all bad components have bounded size. For one of them
let $m_i$ be the mass outside $H$ in its $i$-th branch and let
$p_i=m_i/(n-s)$. The actual probability $\alpha$ differs in
$\ell^1$ norm from $p$ extended by zero to nonports by at most
$2s/n$. All currents for point roots are between 0 and 1, so uniformly
on bounded components the difference in $J_H$ is $O_b(1/n)$.
We may thus prove local replacement inequalities for arbitrary
port-only probabilities, then use them up to this vanishing error.

## 3. Replacement trees and weighted port-distance cost

For a bad component with parameters $s,k$ define
$$
 L=\lfloor(s-k+2)/6\rfloor,\quad r=s-k+2-6L\in\{0,2,4\},
 \quad I=k-2+L.
$$
Replace it by a connected tree of $I$ singleton hubs and $L$ caps
with $k$ distinguished external half-edges; its vertex mass is
$s'=I+5L=s-r$. At $k=1$ we have $s\ge5$, $L\ge1$;
there is no pair of ports to separate. At $k=2,L=0$ the only
possibility is the diamond $s=4$, which is suppressed, joining its
external branches by a bridge. This cannot increase distances.
For $k=2,L\ge1$, put the two external half-edges at one hub, with
a tree of caps attached at the third slot; the two ports are at
distance zero in the replacement.

For $k\ge3,L=0$, use an unrooted degree-3 tree with $k$ virtual
leaves (the half-edges) and $k-2$ internal hubs. For $L\ge1$ use a
rooted full binary tree with $k$ virtual leaves and $k-1$ internal
hubs; attach a tree of $L$ caps and $L-1$ hubs at the root's
remaining slot. Distances of external ports count only edges
between the attachment hubs, *not* the virtual half-edges.
The cap-only branch adds nothing to these port distances.

Given port weights $p_i$, the new internal quotient-distance cost is
$$
 {\cal L}(p)=2\sum_{i<j}p_ip_j d(i,j).
$$
For uniform weights, the optimal costs of the two skeletons are
$L_0(k),L_1(k)$ respectively. With
$f(a)=2a(k-a)$ for $a>1$, $f(1)=0$, define
$F(1)=0$ and
$$
 F(i)=\min_{a=1,\ldots,i-1}
      \{F(a)+F(i-a)+f(a)+f(i-a)\}.
$$
Then $L_1=F(k)/k^2$, and $k^2 L_0$ is the minimum over positive
$a+b+d=k$ of $F(a)+F(b)+F(d)+f(a)+f(b)+f(d)$.
Indeed an internal edge with $a$ virtual leaves on one side
contributes $2a(k-a)/k^2$, and an edge to a virtual leaf is not
counted. These recurrences enumerate every relevant full binary
or unrooted cubic skeleton.

Fix an optimal uniform skeleton. Randomly permute the actual
port weights among its slots. The expected cost is
$$
 \frac{k}{k-1}L_i(1-\sum p_j^2).
$$
A deterministic assignment costs no more. Combining with (2) and
$0\le 1-\sum p_j^2\le(k-1)/k$, the net distance cost minus the
variance saving is at most $\max(0,L_i-(k-1)/(3k))$.
Without using variance, the cost is at most $L_i$.

We prove the following local inequality, with $\eta=1/200$:
$$
 A(s,k)-J_H(p)-{\cal L}(p)
 \ge
 \begin{cases}
 0+\eta,&r=0,\\
 2\delta+\eta,&r=2,\\
 \delta+\eta,&r=4
 \end{cases}                                             \tag{3}
$$
for every bad nondiamond component, using a suitable skeleton
and assignment. For the diamond the inequality with charge
$\delta$ and no $\eta$ holds, with nonpositive distance increase
on suppression. The cap is good, with zero point-port penalty.
The small positive margin is what makes the global argument exact.

## 4. Proof and finite certificate of (3)

The preceding paper proved the universal squared-port upper bound
$$
 J_H(p)\le J_0(H)=\tfrac13(\sum_e w_e^2+2F_2/Z)
 \le U(s,k)=(19s+5k-30)/36
$$
for point roots, and thus the last upper bound for any source.
Here the middle identity is the root-independent base squared-port
sum, Kassel--Kenyon--Wu's forest identity as used there. The exact
affine slack is $A-U=(101s+403k-1478)/1512$. At fixed $k$,
increasing $s$ by six increases this slack by $101/252$, without
changing the residue or the skeleton cost after $L\ge1$.

For $k\le2$ the port-distance cost is zero (or negative for the
diamond). Use the prior exact point-port maxima:
$$
 (s,k,J_{\max})=(4,2,113/84),(5,1,395/252),
 (6,2,4817/2190),(7,1,300611/124124),(9,1,2853437/871332).
$$
For all remaining $k=1$ or $2$ it suffices to check $U$ at
$(11,1),(13,1),(15,1),(8,2),(10,2),(12,2)$ and increase by six.

For $3\le k\le33$ the exact checker
[../sims/cubic_replacement47.py](../sims/cubic_replacement47.py)
computes the two skeleton losses by the recurrences of Section 3.
It verifies (3) using these upper bounds and costs:

* $s=k$: the graph is a cycle. For a point root and target at
  path lengths $a,k-a$, the base currents are $a/k,(k-a)/k$
  in the appropriate orientation, and the doubled-star currents
  are $(a+1)/(k+2),(k-a+1)/(k+2)$. Sum the products over
  $a=1,\ldots,k-1$, obtaining $2(k^2-1)/(3(k+2))$.
  Use $L_0$ with variance saving.
* $s=k+2$: use $U$, $L_0$ with variance saving.
* $s=k+4$: use the exact finite base squared-port upper bound
  below for $k\le11$, and $U$ for $12\le k\le33$.
  Use $L_1$ even without the variance saving.
* $s\ge k+6$: check $s=k+6,k+8,k+10$ with $U$ and $L_1$
  with variance saving; all larger sizes follow by the affine step.

**Exhaustion of the four-branch case.**
At $s=k+4$ there are exactly four degree-3 vertices. A bridgeless
subcubic graph has no articulation vertex: each separated component
at an articulation would require at least two incident edges.
Suppress its degree-2 paths, yielding a connected loopless cubic
multigraph on four vertices. A loop would entail an articulation
in the original graph. The kernel is either $K_4$, or a 4-cycle
with opposite edges doubled. To see the classification, if there
is a double edge, its two endpoints each have only one remaining
stub; connecting them to the same third vertex leaves too few
stubs for the fourth vertex, and connecting them to one another
disconnects the kernel. Thus they connect to the distinct
remaining vertices, which must be joined by a double edge.
The six path lengths $\lambda_e\ge1$ sum to $k+6$; in each
doubled pair at most one length can equal 1 by simplicity.
Enumerating *all ordered* length vectors on the two kernels
therefore exhausts the case.

Each spanning tree of the expanded graph is specified by a
kernel spanning tree $T$, taking every edge of its paths, and
omitting exactly one edge from each non-tree path. Its
multiplicity is $W(T)=\prod_{e\notin T}\lambda_e$.
Let $q_e$ be the non-tree probability under these weights.
Each segment of path $e$ has leverage $1-q_e/\lambda_e$.
Hence
$$
 \sum w_e^2=\sum_e(\lambda_e-2q_e+q_e^2/\lambda_e).
$$
On a retained path in $T$, each segment's fundamental cut has
size $c_e(T)$, the kernel fundamental cut size. On a
non-tree path each retained segment has cut size 2.
Consequently
$$
 F_2/Z=\mathbb E_T\left[
 \sum_{e\in T}\lambda_e/c_e(T)
 +\sum_{e\notin T}(\lambda_e-1)/2\right].
$$
Both formulas use only six positive integers and at most
twenty candidate spanning trees. The exhaustive certificate
evaluates the identity for $J_0$ with exact fractions.

Finally for $k\ge34$, use a full binary skeleton with height
$\lceil\log_2 k\rceil$ (the maximum distance between attachment
hubs is at most $2\lceil\log_2 k\rceil-2\le2\log_2 k$).
If $L=0$, suppress the root to obtain an unrooted skeleton,
which cannot increase distances. Thus in either case the
distance cost is at most $2\log_2 k$.
Since $s\ge k$,
$$
 A-U\ge k/3-1478/1512.
$$
At $k=34$, $34^8<2^{41}$, giving
$2\log_2 34<41/4$; the exact inequality
$34/3-1478/1512-41/4-2\delta\ge\eta$ holds.
The function $k/3-2\log_2 k$ is increasing for $k\ge34$.
This closes the infinite tail.

**Certificate results.** 22,068 length vectors exhaust the nine
four-branch residuals, and 195 finite inequalities have minimum
margin $11/1050>\eta$, at $(s,k)=(11,5)$.
The earlier exact degree-sequence checker supplies the five
small port maxima. The finite inequalities and the infinite
tail together prove (3), not a sampled asymptotic assertion.

## 5. Global surgery and residue charge

Fix a maximizer at large even $n$. Its bad mass $b$ is uniformly
bounded by Section 2. Apply the local replacements simultaneously
to all bad components, assigning their ports by (3).
The replacements remove $r_H$ original vertices per component.
The resulting pure hub/cap tree has mass $n'=n-\sum r_H$, and
necessarily $n'\equiv4\pmod6$: in a full cubic quotient
the leaf count is the hub count plus two.

For clarity, measure mean-distance sums temporarily with the
original denominator $n^2$. Retain $s-r_H$ arbitrarily chosen
old vertex labels in each replacement. Any retained vertex pair
whose old endpoints were outside bad components has a distance
change equal to the sum of changes from the components it crosses.
For each such component the crossing contribution is no more than
its cost in (3), since the factor multiplying its normalized
port-pair law is $(n-s)^2/n^2\le1$. A suppressed diamond only
decreases crossing distances. Pairs with an old endpoint in
a bad component have probability $O_b(1/n)$ and distance
change bounded by $O(b)$, since only boundedly many quotient
edges were changed. Deleting the remaining old labels can only
remove nonnegative terms. This proves an upper bound on the new
distance sum by the old sum plus the total charged distance
cost, with error $O_b(1/n)$.

Let $q\in\{0,1,2\}$ satisfy $n-4q\equiv4\pmod6$ and set
$n_0=n-4q$. Adjust the pure tree from mass $n'$ to $n_0$
using boundedly many cap expansions (replace one cap by a hub
and two caps, gaining six vertices) or inverse contractions at a
hub with two cap neighbors. Such a cherry exists in every
nontrivial full cubic tree, for example at the parent of a
deepest leaf when rooted at a leaf. Contractions do not increase
distances among retained labels. For expansions and the subsequent
diamond insertions we can choose a cap whose mean distance to the
rest is $O(\log n)$. Indeed the new quotient mean is $O(\log n)$
by the previous distance comparison; averaging gives a vertex
of such mean, and a leaf is within $O(\log n)$ of any vertex
in a full cubic tree (otherwise its binary ball has too many
vertices). The finitely many expansions can be performed at this
leaf and its descendants. They change distances to only boundedly
many retained labels by bounded amounts and add boundedly many
new labels with mean distance $O(\log n)$. Then insert $q$
diamonds on shallow pendant edges, for instance on the same
pendant chain. The final graph has exactly $n$ vertices. The
additional mean-distance cost is $O_b(\log n/n)$.

The exact polynomials (derived by the grounded matrix inversion
in [../sims/finite_cubic47.py](../sims/finite_cubic47.py)) are
$$
 J_C=395/252-314/(63n)+950/(63n^2),
$$
and, for a diamond whose outside branches have sizes $a,b$,
$a+b=n-4$,
$$
 J_D=113/84-79/(21n)+179/(21n^2)-5ab/(3n^2).          \tag{4}
$$
These can also be obtained by solving the two four- or five-vertex
unit-resistance grounded Laplacian systems for each target,
then doubling the incident resistances and multiplying the
corresponding currents. For the diamond, the quadratic matrix
of $J(\alpha)=\alpha^TQ\alpha$, ordered with the ports first, is
$$
 Q=\frac1{84}\begin{pmatrix}
 113&43&69&69\\43&113&69&69\\69&69&117&81\\69&69&81&117
 \end{pmatrix}.
$$
The polynomial follows on substituting
$\alpha=(1+a,1+b,1,1)/n$.
Thus the $q$ new pendant diamonds have total penalty
$q\delta+O(1/n)$. The cap count changes by $O(b+1)$;
their penalty is $O(1/n)$ each and is independent of position,
so the change in total cap penalty is $O_b(1/n)$.

Let $a_4,a_2$ count original bad components of residue 4 or 2.
The local charges sum to $(a_4+2a_2)\delta$, plus at least
$\eta$ per nondiamond bad component, after paying the distance
cost. Since $4a_4+2a_2\equiv n-4\equiv4q\pmod6$,
$$
 a_4+2a_2\equiv q\pmod3,\quad a_4+2a_2\ge q.
$$
By (1) the new deficit is strictly less than the old deficit for
all sufficiently large $n$ if any nondiamond bad component
exists, or if the original number of diamonds exceeds $q$.
In the latter case the residue charge exceeds $q\delta$ by
at least $3\delta$. All comparison errors are uniformly
$O_b(\log n/n)=o(1)$. This contradicts maximality and proves
the asserted exact three-type structure and diamond count.
The argument supplies an eventual threshold, not a sharp
numerical threshold.

## 6. Diamonds are pendant; exact dynamic program

In a three-type tree with $q$ diamonds, remove one diamond
vertex and suppress its two incident edges to one. Let the
remaining weighted tree have mass $N=n-4$. Inserting the
diamond on an edge $e=uv$ with side masses $a,N-a$ increases
the unordered weighted Wiener sum by
$$
 a(N-a)+4F(e),\qquad
 F(e)=N+\sum_y w_y\min(d(u,y),d(v,y)).
$$
Consider moving the insertion edge one step farther into its
smaller side $a\le N/2$, crossing a singleton hub to a branch
of mass $a'<a$. Then $a-a'\ge6$ (the hub and the other
branch, of mass at least 5), and
$F(e')-F(e)=N-a-a'$.
All other diamond cut masses are unchanged when crossing only
a hub. The combined change in $n^2(D_T+\sigma_D)$, by (4),
is exactly
$$
 (N-a-a')\{8-(11/3)(a-a')\}<0.
$$
Thus any nonpendant chain of diamonds is suboptimal: take the
diamond nearest the end hub on the smaller side of the chain
(cutting the chain into two sides and then choosing the smaller
one beyond the nearest hub ensures $a\le N/2$), and move it
across that hub. At the end hub either branch toward a cap
works. Strict improvement is a contradiction. This proves
pendantness; the DP below in fact does not need to enforce it.

The objective decomposes into bridge contributions and internal
$J$'s. Scale by $n^2$. Let $S(s)=s^2+(n-s)^2$, and
$F(s,j)$ be the maximal scaled reward of a rooted subtree of
mass $s$, with $j\le q$ diamonds, including the bridge to
its parent. Its root can be:

* a cap, possible only at $s=5,j=0$: reward $n^2J_C+S(s)$;
* a diamond, with child state $(s-4,j-1)$: reward
  $n^2J_D(n-s,s-4)+F(s-4,j-1)+S(s)$;
* a singleton hub with two children of odd masses $a,b\ge5$,
  $a+b=s-1$ and diamond counts $i,j-i$: reward
  $F(a,i)+F(b,j-i)+S(s)$.

Take the maximum of valid choices; impossible states are
omitted. Subtree masses are odd by the cubic cut parity;
minimum side mass is 5, since a simple cubic graph cut by a
single bridge cannot have side order 1 or 3. Each child
is smaller than its parent. Root the full tree at a cap (one
exists); then its maximum is
$$
 [n^2J_C+F(n-5,q)]/n^2-(n-1)^2/(3n).
$$
There are $O(n)$ states since $q\le2$ and $O(n)$ child
splits per state. The scaled rewards have fixed denominator
dividing 252 and integers of $O(\log n)$ bits, so the claimed
arithmetic and state complexities follow. Backtracking
constructs an extremizer. The code also has a broader, slower
exact component-library DP, clearly labelled as a restricted
test unless the library exhausts the target order.

## 7. Greedy tree and bounded correction

For a pure cubic quotient with $h$ vertices, the degree-based
weight is $7-2\deg(v)$. On one side of an edge with $t$
quotient vertices the degree sum is $2t-1$, so the total weight
is $3t+2$. For any tree the weighted Wiener sum is the sum
of edge side-mass products. Thus
$$
 W_{\rm weighted}=9W_{\rm ordinary}+(6h+4)(h-1).
$$
The ordinary Wiener-index minimum over a fixed degree sequence
is attained by the greedy tree (Hua Wang, *The extremal values
of the Wiener index of a tree with given degree sequence*,
Discrete Applied Mathematics 156 (2008), 2649--2655,
Theorem 2.3; DOI 10.1016/j.dam.2007.11.005,
arXiv:0709.1679). This gives an exact maximizing pure quotient
since cap penalties and all other terms in (1) are independent
of its shape.

The same reduction applies to the odd-degree $d$ hub/cap
family of Agent 33: internal singleton hubs of degree $d$,
caps of order $d+2$ at leaves. Write
$a=(d^2-3)/(d-1)$, $b=(d+1)/(d-1)$.
One side with $t$ quotient vertices has weight $at+b$;
therefore
$W_w=a^2W+(abh+b^2)(h-1)$.
The greedy tree exactly optimizes this family at every
compatible order (no claim yet of unrestricted optimality
for $d>3$). The exact cap formula in the script agrees with
grounded-current computations for $d=3,5,7$.

For $q>0$, remove the diamonds and their mass; distances
among the remaining labels cannot increase, so the optimal
three-type tree has $D_T\ge(n_0/n)^2D_g(n_0)$.
Conversely insert the bounded number of diamonds near a shallow
leaf of the greedy tree to get $D_T\le D_g(n_0)+O(\log n/n)$
and total diamond penalty $q\delta+O(1/n)$. For arbitrary
placement (4) gives a lower bound $q\delta-O(1/n)$.
Every three-type tree has $(n_0+2)/6$ caps, each of penalty
$314/(63n)-950/(63n^2)$. These total $157/189+O(1/n)$.
Finally $C_0(n)=865/756+O(1/n)$; adding the two constants
gives $1493/756$, as claimed.

## 8. Explicit log-periodic term

A pure quotient greedy tree can be described as a complete
cubic tree of height $H$, with $L=3\cdot2^{H-1}$ leaf caps,
then the first $r$ leaves in breadth-first order expanded
to hubs with two child caps. Choose $H$ with
$0\le r<L$. Put $\theta=r/L$, so
$n_0=6L(1+\theta)-2$.
A base level $j\ge1$ has $N_j=3\cdot2^{j-1}$ nodes.
The mean depth of an original vertex, minus $H$, equals
$(10\theta-2)/(6+6\theta)+O(H/n_0)$.
Indeed the base depth deficit summed over all vertices is
$L\sum_{k\ge1} k/2^k+O(H)=2L+O(H)$;
each expanded leaf adds six to the mass and ten to the depth
sum relative to depth $H$.

For two independent uniform original vertices, the expected
depth of their lowest common ancestor is the sum over levels
of squared subtree masses, normalized by $n_0^2$.
At level $j\le H$, the expanded fraction below node
$i=0,\ldots,N_j-1$ is $f_i=\operatorname{clip}(N_j\theta-i,0,1)$.
Its limiting mass fraction is
$(1+f_i)/(N_j(1+\theta))$. The exact mass is obtained from
the number of terminal caps below it by the formula six times
that number minus one. The total difference in squared mass
fractions per level is $O(1/n_0)$, and the missing geometric
tail and the extra expanded-leaf level cost $O(1/n_0)$.
As $\sum_i(1+f_i)^2=N_j(1+3\theta)-
\{N_j\theta\}(1-\{N_j\theta\})$, the limit is
$$
 E(\theta)=\frac{(2/3)(1+3\theta)-
 \sum_{j\ge1}\{N_j\theta\}(1-\{N_j\theta\})/N_j^2}
 {(1+\theta)^2}.
$$
The series converges uniformly. Since a tree distance is
the sum of depths minus twice the LCA depth, we obtain
$$
 D_g(n_0)=2\log_2 n_0+\Psi(\theta)+O(\log n_0/n_0),
\quad
 \Psi(\theta)=2\left[1-\log_2(18(1+\theta))
 +\frac{10\theta-2}{6+6\theta}-E(\theta)\right].
$$
The error bound is uniform in $\theta$.
The function is continuous with equal endpoint values
$\Psi(0)=\Psi(1)=-2\log_2 18$. It is nonconstant:
$\Psi(1/3)-\Psi(0)=5/6-2\log_2(4/3)>0$ (equivalently
$2^{19}<3^{12}$).
Thus the sharp order-one correction to $M_3(n)$ is
$-1493/756-q\delta-\Psi(\theta(n_0))$ after subtracting
$cn-2\log_2 n$, up to a vanishing uniform error.
This is a genuine phase effect, not merely an unknown bounded
remainder.

## 9. Reproduction and limitations

Run from the problem's sims directory (Python with networkx):
$$
\texttt{python cubic\_sharp47.py},\quad
\texttt{python cubic\_replacement47.py},\quad
\texttt{python finite\_cubic47.py}.
$$
The first supplies the previously published port maxima, the
second exhausts the only additional kernel residuals and all
finite replacement margins, and the third validates the
polynomials and two DPs. Use
$\texttt{python finite\_cubic47.py --structural-order N}$ for
the three-type exact DP (unrestricted for sufficiently large
even $N$); $\texttt{--order N --max-component K}$ for the
general cutoff library. The latter is not an unrestricted
large-order exhaustive search.

Local run: 22,068 kernel length vectors, 195 rational margin
checks; minimum margin $11/1050$. Direct cubic exhaustive
checks at orders 4,6,8 agree with component DP
($0,1/360,67/1848$). Twelve odd-degree cap formulas, 45
weighted Wiener identities, the diamond polynomial and all
small cutoff comparisons passed. The broader library's
positive gains at orders 18,24,30 are preserved as evidence
that the eventual restriction must not be used indiscriminately.
See [cubic-exact-structure-agent47-output.txt](cubic-exact-structure-agent47-output.txt).

Lean 4.36.0-rc2 verified all 16 scalar declarations in
[../sims/NBCubicReplace47.lean](../sims/NBCubicReplace47.lean),
using only standard axioms (or none). The graph surgery,
electrical identities, forest identity, finite exhaustive
certificate, and greedy-tree theorem are mathematical proofs
and external dependencies, not an end-to-end Lean
formalization. The original source priority remains HOLD,
and independent nonauthor mathematical review is requested.
