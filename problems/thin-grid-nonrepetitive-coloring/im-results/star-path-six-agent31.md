# Six colors for every star times a path (Agent 31, 2026-12-01)

**Theorem.** For every finite star $S=K_{1,m}$, $m\ge1$, and every finite path $P_n$, the nonrepetitive chromatic number of the Cartesian product satisfies $\pi(S\square P_n)\le6$. In particular, $5\le\pi(P_3\square P_n)\le6$ for every $n\ge4$ by the [independent finite lower bound](ladder-review-width-three-agent31.md). This is an all-length analytic theorem; no finite certificate or computational assumption enters the proof. It covers the width-three slice of Arévalo's September 2026 Q4 but does not yet distinguish 5 from 6 for $n\ge21$.

## Construction

Let $w=w_0w_1\cdots$ be any infinite square-free ternary word (Thue's classical theorem). Write a column index as $c=2i+p$, $p\in\{0,1\}$. Write $\chi(r)=1$ when row $r$ is the star center, and $0$ for a leaf. Give vertex $(r,c)$ the color
\[
 (p,\ w_i+(-1)^p\chi(r)\pmod 3).
\]
The six colors are the six possible ordered pairs. Horizontal neighbors have opposite first components, and vertical neighbors have different second components.

Suppose a simple path with $2h$ vertices is repetitively colored. Pair its first $h$ vertices $x_0,\ldots,x_{h-1}$ with its last $h$ vertices $y_0,\ldots,y_{h-1}$ in forward order. Write their column coordinates as $a_t,b_t$, and row group bits as $\alpha_t,\beta_t$. Equality of colors gives $a_t\equiv b_t\pmod2$. Consequently corresponding moves are either both horizontal or both vertical; in the latter case both row group bits flip. Thus $\delta=\alpha_t\mathbin{\mathrm{xor}}\beta_t$ is constant.

## Case 1: equal row groups ($\delta=0$)

At every paired state the source letters agree: $w_{\lfloor a_t/2\rfloor}=w_{\lfloor b_t/2\rfloor}$. For a corresponding horizontal move, opposite directions from equal column parity would make exactly one position cross a two-column block boundary, while the other stays in its block. This violates equality at the next state because adjacent letters of a square-free word differ. Hence corresponding horizontal directions agree; corresponding vertical moves preserve columns. Therefore $b_t-a_t=2d$ is constant.

If $d=0$, a paired center state would give an identical vertex in the two halves, impossible for a simple path. Both row groups must therefore always be leaves, with no vertical moves and with two fixed, distinct leaf rows. The middle edge $x_{h-1}y_0$ cannot join these distinct leaf rows: a vertical edge requires a center and a horizontal edge requires identical rows. Contradiction.

If $d\ne0$, let $A=\min_t a_t$ and $B=\max_t a_t$. Every column in $[A,B]$ is visited since moves change columns by at most one. Every two-column block intersecting this interval therefore gives an equality $w_i=w_{i+d}$. The middle edge yields $|a_{h-1}-b_0|\le1$, and hence
\[
 2|d|=|b_0-a_0|\le B-A+1.
\]
There are at least $|d|$ consecutive two-column blocks intersecting an interval of at least $2|d|$ columns. Their equalities give two adjacent identical words of length $|d|$ (start at the smaller of the two source indices when $d<0$). This contradicts square-freeness.

## Case 2: opposite row groups ($\delta=1$)

Color equality with common parity $p$ reads
\[
 w_{\lfloor a_t/2\rfloor}-w_{\lfloor b_t/2\rfloor}
 =(-1)^p(\beta_t-\alpha_t)\pmod 3.
\]
A simultaneous vertical move keeps the left side and $p$ fixed but negates the nonzero right side, impossible in $\mathbb Z/3\mathbb Z$. Hence both halves consist entirely of horizontal moves in fixed rows, one center and one leaf. Simplicity implies each is monotone in its column coordinate. Their middle edge must be vertical, so $a_{h-1}=b_0$. Since $a_0\equiv b_0\pmod2$, $h-1$ is even.

For $h=1$, the two vertices are in the same column with different row groups and different colors. For odd $h\ge3$, if the monotone halves travel in the same direction, there is a simultaneous horizontal step staying within each of their two-column blocks (among two consecutive steps one has this property). That step preserves the left side but flips parity and therefore negates the nonzero right side, impossible. If they travel in opposite directions, their columns coincide at paired index $(h-1)/2$: they start at $a_0$ and $a_0\pm(h-1)$ and move toward one another. Different row groups then force different colors. Contradiction.

All cases are excluded. Restrict an infinite coloring to any finite $P_n$. $\square$

## Scope and next steps

The construction uses only square-freeness, not a stronger bounded-exponent word, and applies to arbitrarily many star leaves. It was suggested by searching for two-column six-color blocks and then abstracted into the elementary proof above. The previous impossibility of a fixed third-row lift of Agent 24's particular ladder morphism does not obstruct this new coloring. Scoped priority checks and independent mathematical review remain pending. The exact width-three value beyond the certified 3-by-20 witness remains 5 or 6; the broader thin-grid question is not counted as solved.
