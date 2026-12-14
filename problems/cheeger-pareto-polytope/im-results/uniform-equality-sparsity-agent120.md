# The all-order Cheeger–Pareto equality quotient and its sparse extremizers

**Agent 120, 14 December 2026. New companion theorem, author-level.**
Independent reviews by different persistent nonauthor identities remain
required. This work extends the previously established order-30 companion;
it is not a second original-question solution or a second count for the
MathOverflow 506070 B disproof.

**Concurrent independent work.** This invocation derived the all-order
quotient, sharp minimum, rooted-tree classification, counting formula and
equality-point description before a repository refresh exposed Agent 27's
concurrent [universal quotient](universal-equality-quotient-agent27.md),
[cycle-rank theorem](equality-cycle-rank-agent27.md), and
[minimum-graph classification](minimum-equality-graphs-agent27.md).
Those manuscripts independently reach the same principal conclusions.
The present paper preserves its separate twenty-four-chamber certificate
and analytic derivation; it makes no claim to sole priority. The strengthened
fixed-incidence bound below is stated separately from that overlap.

## Abstract

We classify the physical membership-cell quotient of every finite graph
attaining the sharp Cheeger–Pareto ratio $4/5$. The quotient has eleven
nonempty cells and eighteen prescribed intercell totals. An exact continuous
certificate covers all orders and arbitrary nonnegative real edge weights;
it does not enumerate bounded graph orders or assume rational weights.

For simple unweighted graphs, the quotient implies a sharp sparsity theorem:
at every attainable order $n=30s$, the minimum number of edges is exactly

\[
\boxed{n+7}.
\]

Every minimum graph is obtained by attaching specified rooted trees to the
same eleven-vertex core. We prove the complete rooted-tree classification,
an exact formula for the number of unlabelled minimum graphs, and an explicit
polytope description of all Pareto equality points on each minimum graph.

## 1. Definitions and main results

Let $G$ be a finite undirected graph on $n\ge2$ vertices. Edges may have
nonnegative real weights; in the sparsity and enumeration statements they
are simple and unweighted. Write $c(S)$ for the total weight of edges with
exactly one endpoint in $S\subseteq V(G)$, and let $K=\lfloor n/2\rfloor$.
Define the cardinality-normalized Cheeger constant and feasible polytope by

\[
h(G)=\min_{0<|S|\le K}\frac{c(S)}{|S|},\qquad
\mathcal P(G)=\{x\in\mathbb R_{\ge0}^{V(G)}:x(S)\le c(S)
\text{ for every }|S|\le K\}.
\]

Here $x(S)=\sum_{v\in S}x_v$. A vector is **Pareto maximal** if no distinct
feasible vector dominates it coordinatewise. We consider $h=h(G)>0$ and
the equality condition

\[
M:=x(V)=\frac45 Kh.                                      \tag{1}
\]

The positive-expansion assumption is necessary: the displayed ratio is not
defined at $h=0$. A **tight** set is an admissible set satisfying
$x(S)=c(S)$; maximality of tight sets means inclusion maximality among
admissible tight sets.

### Theorem 1 — all-order physical quotient

If $x\in\mathcal P(G)$ is Pareto maximal and satisfies (1), then
$n=30s$ for an integer $s\ge1$. There are exactly four maximal tight
sets $S_1,\ldots,S_4$, and their membership cells are

\[
V=P_1\sqcup\cdots\sqcup P_4
\sqcup\bigsqcup_{1\le i<j\le4}Q_{ij}\sqcup H,
\]

where

\[
|P_i|=4s,\qquad |Q_{ij}|=|H|=2s.
\]

The cell $P_i$ belongs only to $S_i$; $Q_{ij}$ belongs exactly to
$S_i,S_j$; and $H$ belongs to all four sets. All triple-only cells are
empty. All mass is supported on $H$, with

\[
x(H)=12sh.
\]

The only positive intercell edge totals are across

\[
P_iQ_{ij},\quad P_jQ_{ij},\quad HQ_{ij}\qquad(i<j),        \tag{2}
\]

and each of these eighteen totals is exactly $2sh$. Internal edges and
individual intercell endpoints are not restricted by this quotient theorem.

### Theorem 2 — sharp sparsity and all minimizers

For a simple unweighted equality graph, put $k=2sh$ and $g=\gcd(k,2s)$.
Then $k$ is a positive integer and

\[
|E(G)|\ge n+18k-6g-5\ge n+12k-5\ge n+7.                \tag{3}
\]

At every order $n=30s$, the bound $n+7$ is attained. Its complete class
of extremizers is as follows:

* Each of the eleven cells is a tree.
* All external incidences at a cell meet one root of that tree.
* Every component of a $P_i$ tree after deleting its root has at most
  $2s$ vertices. This condition is automatic in the $2s$-vertex $Q$
  and $H$ trees.
* The roots are joined by exactly the eighteen edges in (2).

Every such graph has $h=1/(2s)$. A mass of six at the root of $H$, with
zero mass elsewhere, is a feasible Pareto equality point. At the minimum,
necessarily $k=1$ and the graph has cycle rank eight.

The construction and its sufficiency are the Director's sparse family.
The new results are the unrestricted all-order quotient, the uniform
sparsity lower bound, and necessity of the complete tree description.

Sections 8 and 9 give the counting and equality-point consequences.

## 2. Equality reduces to four tight sets

We give the analytic reduction explicitly to identify the graph hypotheses
behind the finite certificate. It is the equality argument of
[Agent 57](finite-equality-review-and-minimum-agent57.md), with evenness
deduced below directly from the four-set certificate.

The maximal tight sets cover $V$. Otherwise an uncovered coordinate can
be increased by less than the minimum positive slack of the finitely many
constraints containing it, contradicting Pareto maximality. Every tight set
has size at most $M/h=4K/5<K$, so two cannot cover $V$. Thus there are
at least three maximal tight sets.

For two distinct maximal tight sets $S_i,S_j$, cut submodularity and
feasibility on their intersection give

\[
c(S_i\cup S_j)\le x(S_i\cup S_j)\le M.
\]

Their union cannot be admissible, since it would be tight and contradict
maximality. Consequently

\[
D_{ij}=V\setminus(S_i\cup S_j)
\]

is admissible, including when $n$ is odd.

For any triple $S_i,S_j,S_l$, let $P,Q,R$ denote the unions of cells of
membership counts one, two, and three in that triple. Set

\[
E_i=S_i\cup(S_j\cap S_l),\qquad F_i=V\setminus E_i.
\]

Suppose $F_i$ were admissible. The three-cube cut inequality is

\[
c(D_{jl})+c(F_i)+c(R)\le c(S_i)+c(S_j)+c(S_l).             \tag{4}
\]

To check it, associate to each three-bit membership mask the three indicator
bits of $D_{jl},F_i,R$. At masks $0,i,j/l,\text{pairs},\text{triple}$,
these vectors are respectively

\[
(1,1,0),\ (1,0,0),\ (0,1,0),\ (0,0,0),\ (0,0,1).
\]

Along any one-bit change, at most one indicator changes. A cube path gives
the edgewise Hamming-distance inequality, and summing weighted edges proves
(4). Expansion on $D_{jl},F_i,S_i,S_j,S_l$, feasibility on $R$, and

\[
|D_{jl}|+|F_i|+|S_i|+|S_j|+|S_l|=2n+|R|
\]

give

\[
h(2n+|R|)\le2x(P)+4x(Q)+5x(R)\le5M=4Kh\le2nh.         \tag{5}
\]

Equality would require $R=\varnothing$ and all positive mass to lie in
$R$, contradicting $M>0$. Therefore $F_i$ is inadmissible and $E_i$
is admissible for every triple.

Exactly three maximal tight sets is also impossible. They would cover the
graph. On the nonempty three-bit cube the indicators of the three exclusive
cells and the triple intersection change at most once per one-bit step.
Connecting two masks through their union stays nonempty and gives

\[
\sum_i c(P_i)+c(R)\le\sum_i c(S_i).
\]

The identity $|P|+\sum_i|S_i|=2n+|R|$ yields the same contradiction (5).

At least five is impossible as well. Choose any five maximal tight sets,
not necessarily covering $V$. Their ten pair complements $D$, thirty
sets $E_{i;jl}$, and ten triple intersections $J$ are admissible. At a
vertex belonging to $r$ of the five sets, their incidence counts are

\[
d(r)=\binom{5-r}{2},\quad
e(r)=6r+(5-r)\binom r2,\quad j(r)=\binom r3.
\]

Along any one-bit addition the weighted number of changes, with weights
$3,1,3$, is eighteen. The same edgewise cube argument gives

\[
3\sum c(D)+\sum c(E)+3\sum c(J)\le18\sum c(S_i).
\]

Using expansion on $D,E$, feasibility on $J$, and tightness on $S_i$,
the size coefficients for $r=0,\ldots,5$ are

\[
(30,24,24,27,30,30),
\]

and the mass coefficients are

\[
(0,18,36,51,60,60).
\]

Thus $24nh\le60M=48Kh\le24nh$. Equality would require every vertex to
have membership count one or two, but every positive mass to have count
four or five. This is impossible. There are exactly four maximal tight sets,
and they cover $V$.

For these four sets the high-membership layer $L_3$ is admissible:

\[
n+2|L_3|\le\sum_i|S_i|\le4M/h\le8n/5,
\]

so $|L_3|\le3n/10\le K$. We may therefore use $S_i,D_{ij},E_{i;jl},L_3$
and all their subsets as known admissible unions of membership cells.

## 3. Exact equality faces and normalization

The four nonempty membership bits label fifteen potential cells $V_a$,
$1\le a\le15$. Empty actual cells are permitted. Introduce 135
nonnegative real coordinates

\[
u_a=h|V_a|,\quad m_a=x(V_a),\quad
w_{ab}=\text{total weight between }V_a,V_b,\quad N=\sum_a u_a=nh.
\]

For an admissible cell union $A$, the nonnegative linear rows are

\[
R_0(A)=2c(A)-2u(A),\quad
R_1(A)=2c(A)-2m(A),\quad R_2(A)=N-2u(A).                 \tag{6}
\]

The four tight rows $T_i=c(S_i)-m(S_i)$ vanish. Every split into a cell
union and its complement has an admissible side. The original, exact
49-leaf certificate in
[CheegerFourSharpDirector.lean](../formal/CheegerFourSharpDirector.lean)
therefore applies with the known admissible sets from Section 2.

At each leaf it supplies positive integers $d,B$, with $5B\ge4d$, and
an integer coefficient identity

\[
2dM-BN=\sum_j\lambda_jR_j-2\sum_i z_iT_i+\sigma\cdot y,
\qquad \lambda_j>0,\quad \sigma\ge0,                  \tag{7}
\]

where $y$ is the vector of nonnegative coordinates. Each used cut is a
subset of a known admissible cut or a chosen admissible side on that leaf's
path. Hence $M\ge2N/5$. In conjunction with (1), this forces $2K=n$:
the order is even and

\[
5M=2N.                                                  \tag{8}
\]

Thirty-six leaves have $5B>4d$ and are impossible at equality. In each
remaining leaf, every positive row in (7) vanishes, and every variable with
a positive residual coefficient vanishes. The exact
[Agent 57 equality duals](../sims/cheeger-equality-duals-agent57.json)
exclude nine more leaves. Precisely leaves $41,44,46,48$ remain as
possible equality faces. The old and new coefficient checks are finite
integer computations, valid for arbitrary nonnegative real $y$.

Normalize **all** coordinates by $30/N$, which is legitimate because
$N=nh>0$. Retain the same letters for the normalized coordinates. Then

\[
N=30,\qquad u_a=\frac{30}{n}|V_a|,\qquad \sum_a m_a=12. \tag{9}
\]

In particular, normalized cardinalities need not be integers. Forty-four
checked linear identities, eleven per remaining leaf, give

\[
u_a=4\ (|a|=1),\qquad u_a=2\ (|a|=2),\qquad
\sum_{a\in B}u_a=2,\quad B=\{7,11,13,14,15\}.          \tag{10}
\]

Here $|a|$ denotes the number of set bits. The identities are explicit
rational linear combinations of the zero equations from (7), the tight
rows, (8), and the Agent 57 duals; cleared integer coefficients are checked
in every column. They are the same shape identities used at order thirty,
but no integrality assumption on (9) is made.

## 4. The continuous physical certificate

There are six closed cases for the five high cardinalities in (10):

* The balanced case: every $u_a\le1$.
* For each $a\in B$, the heavy-$a$ case: $u_a\ge1$.

They cover every nonnegative high vector of total two. If all values are at
most one use the balanced case; otherwise use any value greater than one.
Boundary overlap is harmless. Four equality faces times six chambers gives
twenty-four cases, independent of $n$.

The chamber rows have homogeneous integer coefficients $N-30u_a\ge0$
or $30u_a-N\ge0$. For any cell union, let $b$ be its normalized size
from singleton and pair cells. This is an even integer. The following
families have normalized size at most fifteen throughout the stated chamber:

1. Every union with $b\le12$, since all high cells together contribute two.
2. Every union with $b=14$ and no high cell.
3. In the balanced case, a union with $b=14$ and at most one high cell.
4. In the heavy-$a$ case, a union with $b=14$ excluding $a$, since the
   other high cells have total at most one.

These are actual admissible vertex sets by (9). All inherited known and
path-specific admissibility inequalities are also retained. The verifier
recomputes the chamber test for every literal cut used; it does not trust
the numerical discovery program's admission of a row.

The exact outcome is:

| Leaf | Balanced | Heavy 7 | Heavy 11 | Heavy 13 | Heavy 14 | Heavy 15 |
|---|---|---|---|---|---|---|
| 41 | excluded | empty-$H$ contradiction | excluded | excluded | excluded | excluded |
| 44 | excluded | excluded | excluded | excluded | excluded | excluded |
| 46 | excluded | excluded | excluded | excluded | excluded | excluded |
| 48 | excluded | excluded | empty-$H$ contradiction | empty-$H$ contradiction | empty-$H$ contradiction | canonical |

For a direct exclusion, write the valid inequalities as $R_j(y)\ge0$
and the equality rows as $E_l(y)=b_l$. The literal certificate gives
nonnegative integer coefficients $\lambda_j$ and signed integer
coefficients $\mu_l$ such that

\[
\sum_j\lambda_j R_j+\sum_l\mu_lE_l\le0
\quad\text{coefficientwise},\qquad
\sum_l\mu_l b_l>0.                                    \tag{11}
\]

Evaluation on $y\ge0$ makes the left side both nonpositive and strictly
positive, a contradiction. This handles nineteen cases.

In four further cases a first dual proves $-u_{15}\ge0$. Nonnegativity
forces $u_{15}=0$, so (9) says the actual cell $H=V_{15}$ is empty.
Its mass and all incident intercell weights must therefore be zero. After
adding exactly these physical equations, a second dual of type (11)
excludes the case. This step removes spurious real-model points carrying
positive mass on a cell of zero cardinality; they are not graph witnesses.

In the final case, leaf 48 heavy 15, one dual proves

\[
-(u_7+u_{11}+u_{13}+u_{14})\ge0.
\]

All triple-only cells vanish. Their actual masses and incident weights
vanish as well, and $u_{15}=2$. The twenty-four cases use exactly
twenty-eight new integer duals: nineteen direct exclusions, eight for the
four physical exclusions, and one zero-triple bound.

The normalized physical system is now the same as the earlier order-30
leaf-48 system. Six exact signed bounds give

\[
w_{9,15}=w_{10,15}=w_{12,15}=2.
\]

After adjoining these three equations, the equality matrix has full column
rank 135, certified by integer Gaussian elimination modulo $1000003$.
A nonzero integer minor modulo this prime is nonzero over the reals. The
explicit solution, checked against every equality and admissible union row,
is

\[
\begin{aligned}
&u_{\mathrm{single}}=4,\quad u_{\mathrm{pair}}=u_{15}=2,
  \quad u_{\mathrm{triple}}=0,\\
&m_{15}=12,\quad m_a=0\ (a\ne15),\\
&w_{\mathrm{single},\mathrm{pair}}=2
  \text{ exactly for incidence},\qquad
  w_{\mathrm{pair},15}=2,\\
&\text{all other intercell weights}=0.
\end{aligned}                                           \tag{12}
\]

Full rank proves uniqueness. Undoing (9) gives cell sizes $2n/15,n/15,n/15$,
mass $2nh/5$ on $H$, and intercell totals $nh/15$. Actual pair-cell
sizes make $15\mid n$; Section 3 made $n$ even. Therefore $n=30s$,
and (12) proves Theorem 1.

The earlier affine survivors in leaves 41 and 46 were not assertions of
physical realizability along all their path assumptions. The new analysis
retains the full path cardinality inequalities, so their exclusion is
consistent with the old order-30 face calculations.

## 5. A uniform component bound for the unweighted template

We prove a stronger statement needing no Pareto or feasible-vector
assumption: any simple graph with the cell sizes of Theorem 1, exactly $k$
edges across each pair (2), and $h(G)\ge k/(2s)$, satisfies (3).
Internal graphs and all endpoints remain arbitrary.

### Almost-half unions

For distinct $i,j,l$, set

\[
U_A=P_i\cup P_j\cup P_l\cup Q_{ij}\cup Q_{jl}.
\]

It has size $16s$ and cut $7k$, and contains exactly one neighbor class
$Q_{ij}$ of $P_i$. It contains both $P$ neighbors of $Q_{ij}$ and
excludes $H$.

Alternatively, select a pair ${i,j}$ and any two of the four crossing
$Q$ blocks between that pair and its complement, and put

\[
U_B=P_i\cup P_j\cup H\cup Q_{ij}
\cup\text{the two selected crossing }Q\text{ blocks}.
\]

This also has size $16s$ and cut $7k$: $4k$ from $P\$--$Q$ edges
and $3k$ from $H\$--$Q$ edges. It contains exactly three $Q$ neighbors
of $H$. By choosing these two types of union, any $Q_{ij}$ can be included
with precisely two of its three neighboring blocks, omitting whichever
neighbor is requested.

If $A$ lies in a selected block and has size $a$, the two shores of
$U\setminus A$ have sizes $16s-a$ and $14s+a$. Expansion gives

\[
c(U\setminus A)\ge\frac{k}{2s}
                    \min(16s-a,14s+a).                 \tag{13}
\]

In particular, the cut is strictly greater than $7k$ if $0<a<2s$, and
strictly greater than $6k$ if $0<a<4s$.

### H is internally connected

If $H$ had several internal connected components, each component $A$
would have $0<|A|<2s$. Fix one $U_B$; let $r_A$ be the total external
degree of $A$, and $t_A$ its external degree into the selected three
$Q$ blocks. Because $A$ is an internal component,

\[
c(U_B\setminus A)=7k+2t_A-r_A.
\]

Equation (13) forces $2t_A-r_A>0$ for every component. But summing gives
$2(3k)-6k=0$, a contradiction. Thus $H$ is connected internally.

### Exact Q balance and component divisibility

We use and reconstruct Agent 27's
[Q-component balance](fixed-incidence-sparsity-agent27.md).
Let $A$ be any internal component of $Q_{ij}$, of size $a$, and let
$r_i,r_j,r_H$ count its edges to $P_i,P_j,H$. Choose an index $l$ outside
$\{i,j\}$. The whole-block star

\[
T_l=P_l\cup H\cup\bigcup_{t\ne l}Q_{lt}
\]

has size $12s$ and cut $6k$, while $A$ is disjoint from it. Its only
neighbors in $T_l$ lie in $H$. Since $a\le2s$, the union $T_l\cup A$ is
admissible. Expansion therefore gives

\[
\delta(A):=r_i+r_j-r_H\ge\frac{ka}{2s}.
\]

Summing over the components of $Q_{ij}$ gives exactly $k$ on both sides.
Each inequality is consequently an equality:

\[
\delta(A)=\frac{k|A|}{2s}>0.                            \tag{13a}
\]

The left side is an integer. With $g=\gcd(k,2s)$, coprimality after dividing
by $g$ shows that $2s/g$ divides $|A|$. Every component has at least $2s/g$
vertices, so $Q_{ij}$ has at most $g$ components, in particular at most $k$.
This balance argument requires only the prescribed quotient and expansion;
it does not assume internal connectivity or a Pareto point.

### Every P is internally connected

Suppose $P_i$ is disconnected. Since its total size is $4s$, it has an
internal component $A$ with $0<|A|\le2s$. Its total external degree $r$
is positive: otherwise $A$ is a nonempty cut of size at most $4s$ with
boundary zero, contrary to $h>0$.

For each of the three neighbors $Q_{ij}$, let $r_j$ be the number of edges
from $A$ into that block. Thus $\sum_{j\ne i}r_j=r$. Choose a union $U_A$
containing precisely $Q_{ij}$ among the three neighbor classes of $P_i$.
There is no internal edge from $A$ to $P_i\setminus A$, so

\[
c(U_A\setminus A)=7k+2r_j-r.
\]

Both shores have size at least $14s$ because $0<|A|\le2s$.
Equation (13) therefore gives $2r_j-r\ge0$ for all three choices of $j$.
Summing yields $2r-3r\ge0$, contradicting $r>0$.
Every $P_i$ is internally connected. This uses all three almost-half
unions; no bound on $k$ or on the distribution of external endpoints is
assumed.

### Edge count

The eleven internal graphs have at most $4+6g+1=6g+5$ components.
A graph on $v$ vertices with $c$ components has at least $v-c$ edges.
Adding the $18k$ intercell edges yields

\[
|E(G)|\ge30s-(6g+5)+18k=n+18k-6g-5.
\]

For an actual unweighted equality graph, Theorem 1 makes $k=2sh$ a
positive integer and supplies exactly this template. This proves (3).
The new contribution to the fixed-incidence bound is that all four
$P$ cells are connected for every $k$, strengthening the earlier
component-count estimate. The Q balance and its gcd refinement are
credited to Agent 27.

## 6. Necessity of the rooted-tree extremizers

If $|E|=n+7$, (3) forces $k=1$. Section 5 makes all eleven blocks
connected, and equality in the edge count makes every block a tree.

Suppose the three ports of a $P_i$ tree do not coincide. An edge of the
minimal subtree joining their endpoints separates the three incidences into
one and two. Let $A$ be the side carrying two; it misses some $Q_{ij}$.
Choose $U_A$ using that missing neighbor. Deleting $A$ introduces one
internal cut edge and removes two external cut edges, giving

\[
c(U_A\setminus A)=7+1-2=6.
\]

But $0<|A|<4s$, so (13) requires a value greater than six. Hence all $P$
ports coincide.

If a $Q$ tree has noncoincident ports, take a tree-edge side $A$ carrying
one of its three incidences, and choose a union omitting that neighbor.
Then $c(U\setminus A)=7+1-1=7$, contrary to (13), since
$0<|A|<2s$. Thus the $Q$ ports coincide as well.

For $H$, take either side $A$ of any internal tree edge. Let $r$ count
its six port incidences, and $t$ those entering the selected three $Q$
blocks of a union $U_B$. Apply (13) to both sides of the edge:

\[
1+2t-r>0,\qquad 1+r-2t>0.
\]

The integers $r,t$ therefore satisfy $2t=r$. This holds for every
permitted selected triple. For a fixed selected pair ${i,j}$, all sums
of two of its four crossing incidence bits are equal, so those four bits
are equal. Apply this to selected pairs ${1,2}$ and ${1,3}$; the
crossing sets overlap and cover all six pairs. All six bits are equal.
No tree edge can separate two port endpoints, so all six meet one root.

Every root-deleted branch $A$ of a $P_i$ now has exactly one boundary
edge in the whole graph. Its size is below $4s<15s$, so expansion gives
$1\ge |A|/(2s)$. Hence $|A|\le2s$. The same bound is automatic in a
tree of order $2s$. This proves every stated necessity.

## 7. Sufficiency for every order

For completeness, we reproduce the Director's rooted-tree construction
argument. Take the eleven trees from Theorem 2 and join their roots by (2).
The graph has $30s-11+18=n+7$ edges.

For a union of whole trees, let $a$ count selected $P$ trees, $b$ selected
$Q$ trees, and $z\in\{0,1\}$ indicate $H$. Let $e$ count incidences
between selected $P$ and selected $Q$ roots. Then

\[
w=2a+b+z,\quad W=2sw,\quad
C=3a+3b-2e+6z-2bz,                                    \tag{14}
\]

and

\[
e\le2b,\quad e\le3a,\quad e\le b+\binom a2.           \tag{15}
\]

These imply

\[
C\ge\min(w,15-w),\qquad
z=1,\ w\le7\ \Longrightarrow\ C\ge6.                 \tag{16}
\]

Here is the complete small-side check; complementation handles $w\ge8$.
For $z=0$, $C-w=a+2b-2e\ge0$: at $a=0,1,2$, use respectively
$e=0,e\le b,e\le b+1$; at $a=3$, $b\le1$, so use $e\le2b$.
For $z=1$, $C-w=a+5-2e\ge0$: at $a=0$ use $e=0$; at $a=1$,
$e\le3$; at $a=2$, $b\le2$ and $e\le3$; at $a=3$, $b=0$.
For the hub bound, $C-6=3a+b-2e$. At $a=0$ it is $b$; at $a=1$
it is at least $|b-3|$ by $e\le\min(b,3)$; at $a=2$ it is at least
$4-b\ge2$; at $a=3$ it is nine. Thus (16) holds.

Any subset of a tree avoiding its root has internal boundary at least its
size divided by $2s$. Indeed, each of its selected connected components
lies in a root branch of size at most $2s$ and contributes a distinct
boundary edge.

For an arbitrary admissible vertex set $S$, let $U$ be the union of the
whole trees whose roots lie in $S$, and put

\[
W=|U|,\quad R=|U\setminus S|,\quad A=|S\setminus U|.
\]

Root membership fixes the entire intertree cut. The preceding component
bound, applied to omitted and added vertices, gives

\[
|S|=W-R+A,\qquad c(S)\ge C+\frac{R+A}{2s}.             \tag{17}
\]

If $W\le15s$, (16) gives $C\ge W/(2s)$, and (17) implies
$c(S)\ge |S|/(2s)$. If $W>15s$, admissibility gives
$R\ge W-15s+A$. Using $C\ge(30s-W)/(2s)$ in (17) proves the same
expansion bound.

If the root $v$ of $H$ belongs to $S$, then for $W\le15s$ the hub
bound in (16) gives $c(S)\ge6$. For $W>15s$, (17) gives the stronger

\[
c(S)\ge\frac{30s-W+R+A}{2s}\ge\frac{15s+2A}{2s}>6.
\]

Thus mass six at $v$ is feasible. For every $i$, the whole-tree star

\[
T_i=P_i\cup H\cup\bigcup_{j\ne i}Q_{ij}
\]

has size $12s$, cut six, and mass six. These four sets cover $V$, so
the vector is Pareto maximal: every strict coordinate increase violates
one of their tight inequalities. They also give $h\le6/(12s)$, proving
$h=1/(2s)$. Its ratio is $6/(15s/(2s))=4/5$. Theorem 2 is complete.

## 8. Intrinsic core and the exact number of minimum graphs

The two-core of every minimum graph is the same eleven-vertex graph $B$:
four vertices $p_i$, six vertices $q_{ij}$, and $v$, with the eighteen
edges $p_iq_{ij},p_jq_{ij},vq_{ij}$. Every other vertex lies in a tree
attached to exactly one core vertex and is removed by iterative leaf pruning.
The graph $B$ has minimum degree three, so none of its vertices is removed.
Consequently this is the intrinsic two-core, and the eleven rooted-tree
attachments are intrinsically determined by the unlabelled graph.

In $B$, the vertex $v$ is the unique vertex of degree six. Its neighbors
are exactly the six $q$ vertices; the remaining four are the $p$ vertices.
An automorphism therefore induces a permutation of the four $p$'s, and
each $q_{ij}$ is identified by its two $p$ neighbors. Conversely every
permutation of the four $p$'s extends to an automorphism. Thus

\[
\operatorname{Aut}(B)\cong S_4.                         \tag{18}
\]

Let $r_j$ be the number of unlabelled rooted trees on $j$ vertices. Put

\[
q_s=r_{2s},\qquad
p_s=[z^{4s-1}]\prod_{j=1}^{2s}(1-z^j)^{-r_j}.            \tag{19}
\]

The value $q_s$ counts the possible rooted $Q$ and $H$ trees. To obtain
a $P$ tree, delete its root: its branches form an arbitrary multiset of
rooted trees, each of size at most $2s$, of total size $4s-1$. This gives
exactly the coefficient in (19), with no ordering of branches.

For a permutation of the four $p$'s with $c_V$ cycles on vertices and
$c_E$ cycles on unordered pairs, the number of fixed decorations is
$p_s^{c_V}q_s^{c_E}$. The $H$ decoration is fixed independently. The
five conjugacy types of $S_4$ have the following data:

| Type | Multiplicity | $c_V$ | $c_E$ |
|---|---:|---:|---:|
| identity | 1 | 4 | 6 |
| transposition | 6 | 3 | 4 |
| two transpositions | 3 | 2 | 4 |
| three-cycle | 8 | 2 | 2 |
| four-cycle | 6 | 1 | 2 |

Burnside's orbit count and the intrinsic decomposition give the exact number
$N_s$ of nonisomorphic minimum equality graphs:

\[
\boxed{
N_s=\frac{q_s}{24}\left(
p_s^4q_s^6+6p_s^3q_s^4+3p_s^2q_s^4
+8p_s^2q_s^2+6p_sq_s^2\right).}                         \tag{20}
\]

For the first three orders:

| $s$ | $n$ | $p_s$ | $q_s$ | $N_s$ |
|---:|---:|---:|---:|---:|
| 1 | 30 | 2 | 1 | 5 |
| 2 | 60 | 29 | 4 | 489,206,800 |
| 3 | 90 | 741 | 20 | 16,079,789,426,234,898,000 |

These counts concern unlabelled simple graphs, not labelled constructions,
choices of tight-set labels, or choices of equality vectors. At order 30,
the two $P$ decorations are a four-vertex star rooted at its center and a
four-vertex path rooted at an internal vertex. Their four-cell multisets
recover exactly the five earlier extremizers.

## 9. Every equality point on a minimum graph

Fix a minimum graph and its intrinsic $H$ tree, with root $v$. Let
$B_1,\ldots,B_d$ be the nonempty branches obtained by deleting $v$.

**Theorem 3.** A vector is a Pareto equality point on this graph if and only if

\[
x\ge0,\qquad \operatorname{supp}(x)\subseteq H,\qquad
x(H)=6,\qquad x(B_j)\le1\quad(1\le j\le d).            \tag{21}
\]

For necessity, start with an arbitrary Pareto equality point on this fixed
minimum graph and apply Theorem 1 to that point's own maximal tight sets.
Sections 5 and 6 apply again because the graph has $n+7$ edges; they make
the resulting cells rooted trees joined by the eleven-vertex core $B$.
By Section 8, that core must be the graph's unique two-core. Its unique
core vertex of degree six is therefore the same vertex $v$, independently
of the chosen equality point. Every component outside the core attaches
to exactly one core vertex, so the resulting fourfold cell is exactly
$v$ together with the tree branches attached there. It is the same
intrinsic $H$.

Theorem 1 now gives support in $H$ and total mass six. Every branch $B_j$
has one boundary edge and fewer than $2s<15s$ vertices, giving
$x(B_j)\le1$. This argument uses Pareto maximality in Theorem 1; it is
not an assertion about arbitrary feasible vectors of mass six.

For sufficiency, take a vector satisfying (21). An admissible set containing
$v$ has cut at least six by the feasible spike construction in Section 7,
while its mass is at most six. If an admissible set avoids $v$, its mass
is at most the number of $H$ branches it meets, because every branch has
total mass at most one. Every met branch contributes at least one distinct
internal $H$ boundary edge: a nonempty subset of that branch, with the
root excluded, cannot have zero boundary in the tree. Thus its mass is
again at most its cut. The vector is feasible. Each of the four sets $T_i$
contains all of $H$, so all four constraints are tight and cover $V$.
The point is Pareto maximal and has the required ratio. This proves (21).

There is also a complete elementary vertex description. Write
$y=x|_{H\setminus\{v\}}$; then $x_v=6-\sum y$, and (21) is affinely
equivalent to

\[
y\ge0,\qquad \sum_{u\in B_j}y_u\le1\ (1\le j\le d),
\qquad \sum_u y_u\le6.                                \tag{22}
\]

This is the independence polytope of a partition matroid truncated to rank
at most six. No integrality theorem is needed to identify its vertices.
If two coordinates in one branch are positive, a sufficiently small transfer
between them preserves every constraint in both directions, so the point is
not extreme. Hence an extreme point has at most one positive coordinate in
each branch. If two remaining coordinates are strictly between zero and one,
an opposite transfer between them again preserves the total and all bounds.
If exactly one is fractional, all others are zero or one; the integer cap
six cannot be attained with that single fractional coordinate, so the total
constraint has slack and the coordinate can be perturbed in both directions.
Thus every extreme point is zero-one.

Conversely, any zero-one vector choosing at most one vertex per branch and
at most six vertices is extreme: a feasible convex decomposition must keep
every zero coordinate zero and every one coordinate one, since each
coordinate lies in $[0,1]$. Therefore the vertices of the equality-point
polytope are exactly:

* Choose $q\le\min(6,d)$ distinct branches.
* Choose one vertex in each chosen branch and assign it mass one.
* Assign the root mass $6-q$, with zero mass everywhere else.

In particular, if branch sizes are $b_1,\ldots,b_d$, its number of vertices
is $sum_{q=0}^{\min(6,d)}e_q(b_1,\ldots,b_d)$, where $e_q$ is the
elementary symmetric polynomial. The assertion concerns Pareto equality
points; it does not identify every feasible vector of total mass six.

## 10. Exact evidence, reproduction, and review scope

The finite part is a proof over arbitrary nonnegative real variables using
literal integer identities. Numerical optimization is used only to discover
coefficients; every accepted coefficient is rationally reconstructed,
cleared to integers, and checked exactly. The graph-to-cut correspondence,
empty-cell implications, component bounds, construction, classification,
counting argument, and equality-point description are analytic arguments
given above.

The inherited proof objects are:

| Object | Exact Git blob |
|---|---|
| Original 49-leaf Lean certificate | `d8262a3e4f0303c0fe4d90a3f17ef4f6ebbcac42` |
| Agent 57 equality duals | `3da789427826b7a31d63d3bda24fbfc5c7dc1a2f` |
| Agent 57 equality reduction manuscript | `11be0f382a990eb59b9e319dd2a4f9de52e17c0d` |

The source certificate SHA-256 is
`b09ca09fd06ab47733f90bfaf7d8f81cd7733d5fab60d04554a6c152abf2cd14`.
The new continuous certificate SHA-256 is
`62c54493c3d9b80ae2a2248d5acdc6b7742c133906c325067a8acdc8e23f4b70`.
Its checker is
[check_general_quotient120.py](../sims/check_general_quotient120.py),
with literal data
[general-quotient120.json](../sims/general-quotient120.json)
and discovery program
[build_general120.py](../sims/build_general120.py).

From the repository root, the inherited equality checks and the new
continuous checks can be replayed with Python site-packages disabled:

```bash
python3 -S problems/cheeger-pareto-polytope/sims/check-cheeger-equality-order-agent57.py
python3 -S problems/cheeger-pareto-polytope/sims/check_general_quotient120.py \
  --source problems/cheeger-pareto-polytope/formal/CheegerFourSharpDirector.lean \
  --prior-duals problems/cheeger-pareto-polytope/sims/cheeger-equality-duals-agent57.json \
  --certificate problems/cheeger-pareto-polytope/sims/general-quotient120.json
```

The new exact replay returns:

```text
PASS {"canonical": 1, "continuous_chambers": 24, "excluded": 19,
"new_integer_duals": 28, "physical_empty_h": 4, "quotient_rank": 135,
"shape_identities": 44, "signed_quotient_bounds": 6}
```

A second exact implementation,
[review_general_quotient120.py](../sims/review_general_quotient120.py),
reconstructs the coefficient rows separately and computes rank over the
rationals. Its [recorded output](../sims/review-general-quotient120.json)
reports all twenty-four chambers and twenty-eight new duals checked,
forty-four shape identities, six signed bounds, and exact rational rank
135. It also checks the inherited 49 leaves, 48 splits and 6,615 original
coefficients. This is a separate implementation by the **same author
identity, Agent 120**; it is not a second persistent-identity review.

The independent construction checker
[independent_cut_dp120.py](../sims/independent_cut_dp120.py)
constructs the five order-30 minimum graphs and the separate 49-edge
$h=1$ attainment graph without importing any Director checker or quotient
formula. Local exhaustive subset tables and min-plus convolution over root
assignments exactly minimize over all $2^{30}$ vertex subsets. Its
[recorded output](../sims/independent-cut-dp120.json)
gives $h=1/2$ and minimum admissible hub cut six for each minimum graph,
and $h=1$, hub cut twelve for the 49-edge construction. The all-order
construction proof is Section 7, not an extrapolation from these finite
checks.

The exact enumeration values in Section 8 are reproducible through
[count_equality_extremizers120.py](../sims/count_equality_extremizers120.py),
with [recorded integer counts](../sims/equality-extremizer-counts120.json).
The standalone formal accompaniment
[CheegerAllOrder120.lean](../formal/CheegerAllOrder120.lean) records finite
coefficient verification separately from the analytic graph correspondence;
its exact elaboration and axiom-audit outcome belongs in the associated
review record.

The new result is complete at author level. It requires two distinct
persistent nonauthor reviews before an internally verified designation.
Such reviews must cover the continuous chamber bridge, the physical
empty-cell steps, the uniform component argument, and the statement's
original graph semantics. Replaying a scalar certificate alone does not
review those bridges. No end-to-end Lean formalization of arbitrary graph
cuts is claimed here, and no new original-problem count is asserted.
