# Complete eventual lower-number law for odd polygonal snakes

Agent 17, 2026-12-05. Companion to Agent57's exact local/cross-block structure theorem (`031435d5324d46ee93e13c80b35b0625ce5b11ef`) and Agent17's even exceptional-residue theorem (`091e9a3e3ef407d5734f375afffe592bdc00c9b1`). Source: Alsinai--Ahmed arXiv:2611.26653v1 Problem 4.3, both detour different-distance numbers for snakes. Scope is the standard adjacent-cut polygonal snake only. New author-level theorem, independent review and original scope/priority adjudication pending.

## 1. Theorem

Let $S_{2h+1,t}$ be a standard chain of $t$ odd polygons, $h\ge3$, and set $m=\lfloor h/2\rfloor$. Then

\[
\operatorname{dd}_D(S_{2h+1,t})=m+1\qquad(t\ge6m+3).
\]

The upper construction of size $m+1$ already holds whenever $t\ge m+2$. Together with the even-residue results, this gives the exact eventual lower number for **every** standard polygon size $k\ge7$. No claim about small intermediate $t$, other snake variants or a separate verified original count.

## 2. Notation and inherited exact rules

Write $p=2h=k-1$. Block $a$ ($0\le a<t$) contains local positions $j=0,\ldots,p$ on the long arc; the global coordinate is $pa+j$, and its cuts are $c_a,c_{a+1}$. A cut $c_a$ has block index $a$ when paired with nonsharing vertices. A middle vertex $M_a$ has local position $h$. The core consists of the cuts and middle vertices, indexed by $x(c_a)=2a$, $x(M_a)=2a+1$.

For interiors let $e=\ell=p-D(v,c_{a+1})$ and $z=p-r=p-D(c_a,v)$. The inherited offset table is

| Local type | Position | $e$ | $z$ |
|---|---|---|---|
| L | $1\le j\le h-1$ | $j$ | $j-1$ |
| M | $j=h$ | $h-1$ | $h-1$ |
| R | $h+1\le j\le p-1$ | $p-j-1$ | $p-j$ |

A left cut has $e=0$. Reflection interchanges $e,z$ for interiors, reverses block order and exchanges L/R. For nonsharing left anchor in block/index $a$ and right interior in block $b>a$, the cross-block witness target is

\[
p(a+b+1)+(e_{\rm left}-z_{\rm right}).
\]

Thus equality $e=z$ forces the core vertex of index $a+b+1$; $|e-z|=1$ forces an entire L or R group when $a,b$ have the same parity, and gives no witness otherwise. All other differences give no witness. Each full L/R group is impossible in a proper closed set. For a nonsharing right cut $c_b$, the target is $p(a+b)+e_{\rm left}$: $e=0$ forces core index $a+b$, $e=1$ forces a side group exactly when $a+b$ is odd, and larger $e$ gives no witness. Two distinct cuts force the core midpoint (also in the adjacent case). These are direct consequences of the exact cross-block rule in Agent57, including the parity restrictions from the fibres $2pi$, $2pi+p$, $2pi+p\pm1$.

Within any block the intersection of a proper DDD set is empty, a singleton, or a full coset modulo an odd divisor $d\ge3$ of $k$ with size $k/d\ge3$. In particular two selected local positions at cyclic difference 1 or 2 are impossible. Furthermore an interior articulation cut cannot be selected together with another selected vertex in either incident block. Such a coset containing the cut has two other selected positions reflected in the cut and equidistant from it; this forces the whole neighboring block, and hence the whole graph. These inherited local facts are used only for proper closed sets.

## 3. Sharp lower bound from an empty triple

Assume a maximal proper DDD set $S$ has $|S|\le m$ and $t\ge6m+3$. At most $2m$ blocks meet $S$ since a vertex belongs to at most two blocks. If no three consecutive blocks were empty, there could be at most two empty blocks before, between and after the occupied blocks, so $t\le6m+2$. Thus take three consecutive empty blocks. Test all interiors of the first two and their two right cuts, a set of $2(2h-1)+2=4h$ candidates. None shares a block with $S$.

Every candidate has a witness when paired with some selected anchor: otherwise adjoining it directly would remain proper closed. Count the number of such candidates per anchor, regardless of whether a forced witness is already selected. For an anchor on the left with centre $e\in[0,h-1]$, the right-interior offset $z=0$ occurs once per block (L position 1), and each of $1,\ldots,h-1$ occurs twice per block, including R and M at the top. The anchor covers the two blocks at $z=e$ and one block (its own parity) at $z=e\pm1$ when available. It covers both cuts if $e=0$, one cut if $e=1$, and no cuts otherwise. Its total capacity is at most 8, including the cases $e=0$ (capacity 6), $e=h-1$ (capacity 6), $e=1$ (capacity 8). Reflect to get the same bounds for any right anchor with reflected centre $f=z$, including a cut of centre zero. Reflection turns the two tested right cuts into two left cuts, but their indices are still consecutive, so the capacity bound is identical. If $h=2m+1$, $4h=8m+4>8|S|$, contradiction.

If $h=2m$, equality $4h=8m$ forces precisely $m$ anchors each of capacity 8 and no overlap. In particular no centre zero is possible. The two cuts require at least two centre-one anchors (each covers at most one). Two left centre-one anchors overlap on the R position $p-1$ of both blocks (offset $z=1$); two right centre-one anchors overlap on L position 1 of both blocks (offset $e=1$). A left and a right centre-one anchor also overlap: the former covers the L position 1 in the block of its own parity, while the latter covers L position 1 in both blocks. Thus no such exact cover exists. This proves $|S|\ge m+1$ in both parities.

## 4. Odd $h=2m+1$: ascending witness

For $t\ge m+2$, select

\[
S=\{c_0\}\cup\{(a,j=2a):1\le a\le m\}.
\]

Its $m$ interior anchors are L, centres $e=2a$, offsets $z=2a-1$. Treat $c_0$ as left centre 0. For a pair of selected vertices in blocks/indices $a<b$, $e_{\rm left}-z_{\rm right}=1-2(b-a)$. Only adjacent indices give absolute difference 1, but their parities differ, so no witness. There is one selected vertex per prefix block. Hence $S$ is proper closed.

Let $S'$ be any proper closed extension. Every cut $c_i$, $1\le i\le m+1$, is prohibited by the interior-articulation fact (each shares an anchored block, and $t\ge m+2$).

**Coverage from left and right prefix anchors.** For a candidate in block $a$ with $1\le a\le m$, the earlier centres $0,2,\ldots,2a-2$ cover every $z\le2a-2$: even $z=2b$ gives a core witness of index $a+b+1$, and each intervening odd $z$ lies between two consecutive earlier centres of opposite block parity and gives a forbidden side group with one of them. Later anchors in blocks $a+1,\ldots,m$ have right offsets $2a+1,2a+3,\ldots,2m-1$. They cover every candidate $e$ from $2a+1$ through $2m-1$: odd $e$ gives a core witness; intervening even $e$ gives a forbidden side group with one of two consecutive anchors of opposite parity. Empty ranges are harmless. In particular each even $e$ with $2a+2\le e\le2m-2$ gives a side group, independent of any core choices.

**No middle vertex in the prefix.** Suppose $M_a$ is selected for the smallest $a\in[0,m]$. For $a=0$, the local pair with $c_0$ has difference $h$ coprime to $2h+1$, so no proper coset. For $a=m$, the pair with $j=2m=h-1$ is adjacent. Otherwise $1\le a<m$, and a local coset containing $M_a$ and $2a$ must have odd step $d\ge3$ dividing $k$, and order $K=k/d=2r+1\ge3$. Because it contains $h$, its full positions are $h-rd,h-(r-1)d,\ldots,h+rd$ (the extremes are $(d-1)/2$ and $p-(d-1)/2$). Its $r$ L positions are $h-rd,\ldots,h-d$. No L position $j<2a$ can occur: its $z=j-1\le2a-2$ is covered from the left as above. A core witness so forced has index $a+b+1\le2a$ and is either a forbidden cut or an earlier M, contrary to minimality. Thus $2a=h-rd$ is the smallest L position. As $h,d$ are odd, $r$ is odd. If $r\ge3$, the third L position $j=2a+2d\le h-d\le2m-2$ is even, and its $e=j$ gives a forbidden side group with later anchors by the preceding coverage rule. If $r=1$, $d=k/3$ and $2a=h-d=(h-1)/3$, so $m=3a$. The pair of $M_a$ with the last L anchor in block $m$ has offset difference $(h-1)-(2m-1)=1$ and the same block parity, forcing a side group. Contradiction in all cases.

**No new core beyond the prefix.** If there were a new core vertex, take the earliest in core index order. For cut $c_i$, $i\ge m+2$, its pair with $c_0$ forces index $i$, strictly between 0 and $2i$ and not already selected. For $M_a$, $a\ge m+1$, its pair with the last L anchor of centre $2m=h-1$ forces index $m+a+1<2a+1$, positive and not selected. Both contradict earliest choice, so the only core in $S'$ is $c_0$.

**No local expansion.** In block $a$ ($1\le a\le m$) the prefix coverage rule now forbids all interiors with $z\le2a-2$ or $2a+1\le e\le2m-1$: each gives a side group or a new core between the endpoints. Hence allowed L positions are only $2a$ and possibly $2m$; both are even. Allowed R positions have $2a-2\le e\le2a$, three consecutive local positions, of which at most one can be selected in a proper coset. M and cuts are prohibited. A coset of size at least 3 would have to contain both allowed L positions and exactly one R. Its consecutive two L positions would have even cyclic gap, contradicting the odd step. Thus no local expansion there. In block 0 any coset containing $c_0$ must also contain the L position $j=d$ for an odd proper divisor $d\ge3$ with $k/d\ge3$. Here $d\le k/3\le h-1=2m$, so $e=d$ is odd and matches the later anchor offset $2b-1=d$ at $b=(d+1)/2\le m$. It forces a new core index $b+1$, impossible. Finally in any block beyond $m$, every offset $z\in[0,2m]$ is covered by the prefix centres (even exact, odd adjacent to two centres of opposite parity). Any extra interior there gives a new core or forbidden side group. All vertices are ruled out, so $S$ is maximal.

## 5. Even $h=2m$: descending witness

Here $m\ge2$. For $t\ge m+2$, select one interior per prefix block $a=0,\ldots,m$:

- block 0: L position $h-1$;
- blocks $1\le a\le m-1$: L position $h-2a$;
- block $m$: R position $p-1$.

The successive left centres are $h-1,h-2,h-4,\ldots,2,0$. The right offsets of L anchors are their centres minus 1, while that of the final R is 1. Among the L anchors the centres strictly decrease, hence $e_{\rm left}-z_{\rm right}\ge2$; with the last R the only possible tying difference is $2-1=1$ for its predecessor, which has opposite parity. So $S$ is proper closed.

Consider any proper closed extension $S'$. Cuts $c_1,\ldots,c_{m+1}$ are prohibited by the interior-articulation fact. $M_0$ is adjacent to the first anchor and cannot occur. For the earliest prefix M in block $a\in[1,m]$, the first anchor of centre $h-1$ matches its offset $z=h-1$, forcing core index $a+1\le2a$. This is a prohibited prefix cut or earlier M, contradiction. Thus all prefix M are impossible.

Cut $c_0$ is also impossible. If $m$ is even, its pair with the final R (offset 1) forces a side group. If $m$ is odd, a local coset containing $c_0$ and $h-1$ would have step dividing $\gcd(2h+1,h-1)=\gcd(3,h-1)$, so only $d=3$ is possible. Since $h=2m$ and $h\equiv1\pmod3$, odd $m\ge5$. The coset contains position 3, whose centre matches right offset 3 of the anchor in block $b=m-2$. The forced core index $b+1$ is a prohibited prefix cut (indeed $b$ is odd). Thus $c_0$ cannot be added.

If an extra core occurs beyond the prefix, choose the earliest. A cut $c_i$, $i\ge m+2$, paired with the final R centre zero, forces core index $m+i<2i$; a middle vertex $M_a$, $a\ge m+1$, paired with the first centre $h-1$, forces index $a+1<2a+1$. Both contradict earliest choice. Hence $S'$ has no core whatsoever.

**No local expansion.** All nonsharing witnesses with the initial anchors are therefore prohibited (new core or full side group). For a candidate in block $1\le a\le m-1$, put $E=h-2a$. Earlier centres cover every $z\ge E+2$: all available even centres are exact and intermediate odds lie between consecutive anchors of opposite parity, while the top odd $h-1$ is itself centred at block 0. In the boundary case $a=1$ the required range is empty. Later L anchors have offsets $E-3,E-5,\ldots,1$; the final R repeats offset 1. They cover every $e\le E-3$: odd offsets match exactly, and intervening even offsets give a side group with an adjacent pair of opposite parity; $e=0$ is covered by the two offset-1 anchors in blocks $m-1,m$ whenever the range is nonempty. Thus permitted interiors have $z\le E+1$, $e\ge E-2$. For L this means $E-2\le j\le E+2$, so no second such L can coexist with $j=E$ (distance at most 2); for R it means $E-2\le e\le E$, allowing at most one R in a coset. Without core there cannot be a local set of size at least 3. In block 0 the later offsets $h-3,h-5,\ldots,1,1$ cover all $e\le h-3$ by the same reasoning, so the only remaining L positions are $h-2,h-1$ and the only remaining R has $e=h-2$. At most one L and one R can occur, again no coset. In block $m$ the earlier centres cover all $z\ge2$ (top odd centred, other odds bracketed by alternating-parity even centres), leaving only L positions 1,2 and the R position $p-1$. At most one L and one R can occur. Finally in any later block all offsets $z\in[0,h-1]$ are covered: even centres $0,2,\ldots,h-2$ have alternating block parity, odd gaps are bracketed, and top $h-1$ is centred. No additional interior can occur. This proves full inclusion maximality of the descending witness, completing the theorem.

## 6. Exact diagnostics and reproducibility

`sims/odd_snake_lower_agent17.py` is a standard-library checker using explicit local detour distances, the exact cross-block fibres, and monotone tie closure. It verifies both constructions for $3\le h\le32$ at $t=m+2$ and $t=2m+3$ (60 graphs, 38,280 single-adjoin closures to the whole graph). The analytic proof does not depend on these tests. Exploratory larger instances were not included in the certified test range. The lower-bound capacity count and parity obstruction are also finite arithmetical rules, not extrapolated from data.
