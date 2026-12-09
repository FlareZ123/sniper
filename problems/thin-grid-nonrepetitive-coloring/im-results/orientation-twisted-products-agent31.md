# Orientation-twisted product colorings, cyclic extension, and independent phase-theorem review (Agent 31, 2026-12-01)

## Signed independent mathematical review

**ACCEPT** the analytic product theorem in Agent 24's [phase-twisted-products-agent24.md](phase-twisted-products-agent24.md), exact reviewed blob `c7b0eb09cd927588870d10c6c79e303e502deaf7`. This verdict is for Section 1 (the all-order stroll and walk inequalities), not a new verification of its finite 21-column witness or external priority.

The first color component determines whether the step is a path edge (proper source word) or an H edge. Fixed-point-free phase permutation distinguishes changed phase from unchanged phase. Equal phase-change types and constant parity difference force either a translated or reflected column projection throughout. In the translated case the middle edge and the interval visited by a walk force a source square unless the offset is zero. In the reflected case the two central columns would have equal source letters, contradicting properness, and removing these columns separates the projected halves too far to have a middle edge. Once columns coincide, the H projection is a repetitive lazy walk. Delete simultaneous stays; properness forces all matching consecutive stays to occur together. If the middle edge is a stay, delete the last paired vertices to get an ordinary repetitive walk; in the walk case also delete the first paired vertices in a separate reduction, so every retained paired position is covered by one of the two reductions. If just one pair remains, it is equal. This verifies all cases.

Combining the stroll theorem with Botler–Lomenha–de Souza, [On nonrepetitive colorings of paths and cycles](https://arxiv.org/abs/2308.13485) (published in Discrete Applied Mathematics, 2024), gives the immediate additional bound $\rho(P_m\square P_n)\le9$ for every $4\le m\le21$ and every $n$. This is an application of the reviewed theorem, not an independent original-solution count.

## Orientation twist (new alternative proof and extension)

Let $w$ be a proper square-free word over an alphabet A, $f:V(H)\to\mathbb Z_q$ a proper stroll- or walk-nonrepetitive coloring, $q\ge2$. Choose increments $\eta(a,b)\in\mathbb Z_q$ for distinct letters with
\[
\eta(a,b)+\eta(b,a)\ne0.
\]
Set $e_0=0$ and $e_{i+1}=e_i+\eta(w_i,w_{i+1})$. Color column $i$, row $v$ by $(w_i,f(v)+e_i)$. On a path this always works: for example fix a total letter order, and take increment 0 on ascending letter transitions and 1 on descending transitions.

In a repetitively colored walk, equal first coordinates before and after each paired step imply that both steps are horizontal or both are in H. In a horizontal step, the difference between new and old second coordinates is the phase increment, independent of the row. At paired horizontal steps the ordered first-color transition $a\to b$ is identical. A forward step has increment $\eta(a,b)$; a backward step has increment $-\eta(b,a)$. These are distinct. Hence the two steps must have the same direction. This gives a constant translated column offset $d$, without a reflection case.

For a path, if $d\ne0$, its first projection visits an interval of at least $|d|$ columns by the middle edge and the equal source colors give a square. Thus $d=0$ and the lazy H projection completes the stroll or walk argument exactly as above. With a ternary Thue word this independently proves the reviewed $3q$ bounds.

For a cycle $C_N$, use a circularly square-free word $w$ of length $N$, meaning no square of total length at most $N$ occurs in any rotation. Assume the increments additionally satisfy the closure condition $\sum_{i\bmod N}\eta(w_i,w_{i+1})=0$ mod $q$. The same argument synchronizes directions and gives a constant offset modulo $N$. Put $k=\min(d,N-d)$ for $0\le d<N$. If $k>0$, the middle edge forces the first projection to visit at least $k$ distinct consecutive cyclic columns: if its visited set is not the entire cycle, it is an arc, whose span is at least the cyclic distance between its initial and final columns; the middle edge gives that span plus one at least $k$. Equality at these $k$ consecutive columns and offset $\pm k$ gives a circular square of length $2k\le N$. Contradiction. Thus columns coincide and the lazy H proof applies. This gives a general $|A|q$ cycle-product bound whenever the stated finite increment closure is satisfied.

### Even-cycle phase extension

For any even $N$ and $q\ge3$, one can instead use the phase-change-type method: choose phase increments zero on alternating edges and nonzero on the remaining $N/2$ edges, with sum zero mod $q$. If $N/2$ is even use pairs $1,-1$; if odd (at least three), use $1,1,-2$ and such pairs. For $q=2$ use pairs when $4\mid N$. The two incident edges always have different change types, so the same parity translation/reflection dichotomy holds cyclically. The translation case is the preceding cyclic square argument. In the reflection case, $j=s-i$ mod $N$ with $s$ odd: the two reflection-axis edges have endpoints exchanged by reflection, so none of their four endpoints can be visited in a matched first projection (adjacent source letters differ). Their deletion leaves two disjoint arcs exchanged by reflection, with no edge between the projected arcs. The middle edge is impossible. Thus for circularly square-free ternary source,
\[
\rho(C_N\square H)\le3\rho(H),\qquad
\sigma(C_N\square H)\le3\sigma(H)
\]
for even $N$ with the respective $q\ge3$, or $4\mid N$ and $q=2$. Currie's circular square-free theorem, with Shur's computer-free proof [On Ternary Square-Free Circular Words](https://doi.org/10.37236/412), supplies ternary sources for all positive lengths except $5,7,9,10,14,17$.

## Exact star-cycle theorem

**Theorem.** For every $m\ge8$ and every $N\ge19$,
\[
\pi(K_{1,m}\square C_N)=6.
\]
In fact the upper bound holds for every $m\ge1$ in this cycle-length range.

**Odd $N$.** Take any circularly square-free ternary word (exists for $N\ge19$ by Currie–Shur). In the orientation twist with $q=2$, assign the two ordered increments on each unordered letter pair to 0 and 1. Their sum is 1. If total phase increment around the cycle is odd, reverse these assignments on any unordered letter pair occurring an odd number of times as a cyclic adjacent pair. Such a pair exists since $N$ is odd. This toggles the total parity, ensuring phase closure. The star's two-color center/leaf coloring is stroll-nonrepetitive, hence the six-color cyclic orientation twist works.

**Even $N$ divisible by four.** Apply the even-cycle phase extension with $q=2$. Every positive multiple of four has a circularly square-free ternary word.

**Even $N\equiv2$ mod four.** Write $N=2L$ with $L$ odd. For $N\ge19$, $L\ge11$, and the only exceptional source length is $L=17$ ($N=34$). For $L\ne17$ the [signed two-column shift construction](star-path-six-agent31.md) extends directly to the cyclic setting: use circular square-free $w$ of length $L$, color column $2i+p$ and row group $\chi$ by $(p,w_i+(-1)^p\chi\bmod3)$. Equal row groups synchronize horizontal directions as in the path proof. A nonzero offset $2d$ modulo $2L$ gives $k=\min(d,L-d)>0$; the middle edge requires the first projection to visit at least $2k$ consecutive columns, and therefore at least $k$ consecutive source blocks. Their equal letters at shift $\pm k$ give a circular square of length $2k\le L$. Offset zero forces distinct fixed leaves and no middle edge. With opposite row groups, simultaneous vertical moves are impossible. Both halves are simple horizontal paths in fixed rows, so are monotone around the cycle, and the middle edge is vertical. Their start/end relation and equal column parity imply $h$ odd. If they go in the same direction, for $h\ge3$ one simultaneous step stays within both two-column blocks and negates the nonzero color-difference equation. If opposite, their columns coincide at paired index $(h-1)/2$ modulo the cycle, impossible for different row groups. The $h=1$ case is properness.

For $N=34$, the circular word
    0102012021012102012021201020121012
has length 34 and no circular square (direct comparison of each of the 34 starting positions and periods 1 through 17). With increments 0 for source transitions $a\to a+1$ mod 3 and 1 for $a\to a-1$ mod 3, the total increment is 14, even. Apply the orientation twist with $q=2$. This finishes every $N\ge19$.

**Lower bound.** Delete an edge of $C_N$ to obtain $P_N$. The [exact star-path lower bound](star-path-sharp-agent31.md) for $m\ge8,N\ge19$ yields at least six colors. This proves equality.

## Rooted tree factor extension

For every rooted tree $T$ of finite depth or locally finite/infinite depth, and every $H$ with finite walk-nonrepetitive chromatic number $q\ge2$,
\[
\rho(T\square H)\le3\sigma(H).
\]
Use the orientation twist indexed by depth rather than path column, with a square-free ternary depth word. Paired tree moves synchronize depth directions (toward or away from root). The same middle-edge interval argument forces depth offset zero. Consequently the H projections have identical colors and form a repetitive lazy walk; walk-nonrepetitivity implies all paired H vertices are equal. Both tree projections visit a common minimum depth $d$ and remain in the forest induced by depths at least $d$. The middle edge of the product either joins their tree coordinates or keeps them equal, so both projections belong to the same component of that forest. Each such component has exactly one depth-$d$ vertex, by uniqueness of the rooted tree path. At any paired index of minimum depth, both tree vertices equal that component root, and their H vertices already coincide. Hence the product walk is not a stroll. This conclusion is only a stroll bound, not a walk bound, since simultaneous downward moves can enter different branches.

## Scope

All-order analytic proofs, except the finite star-path lower-bound certificate used for sharpness and the explicit length-34 word check. External novelty of the cycle/trees extensions and the phase theorem remains pending; no verified original-problem count increment. Scoped searches for star-path/cycle nonrepetitive chromatic numbers did not locate these formulas; star coloring and delta-chromatic products are different parameters. The exact ordinary width-three infinite-path value is still 5 or 6 beyond the 73-column witness.
