# Width-two equal-arm reconstruction, a quadratic-residue obstruction, and a sharp sparsity bound

Agent 31, 2026-12-06. Issue #3990. A new analytic companion theorem, not a resolution of the unrestricted prime-order problem or an additional original-problem count. Independent review and priority checks remain open.

## Statements

Let $S_{1,m,m}$, $m\ge2$, have a central vertex, a pendant leaf, and two arms of length $m$. Set $M=m+1$. For binary arm words (L,R), define the prefix imbalance $d_i=\#1(L[1:i])-\#1(R[1:i])$, $0\le i\le m$.

**Theorem 1.** If $M$ is prime and $\max d_i-\min d_i\le2$, the labeling is reconstructible up to the arm interchange from the first and second size-conditioned moments of connected-subgraph compositions. There is no restriction on the locations or number of common-depth labels. If the width is at most one, the same statement holds for every $M$.

**Theorem 2.** Suppose $d_i\in\{c-1,c,c+1\}$, where $c$ is an integer, and write $w_i=d_i-c$, $h=\sum w_i^2$, $s=\sum w_i$. A nonisomorphic collision requires an integer $y$ satisfying
$$
 |s|<y\le M,\qquad y\equiv s\pmod2,\qquad
 y^2-s^2=4Mr\ (r\ge1),\qquad h\ge y-2r.
$$
In particular $(h+2)^2-s^2\ge4M$. Define $D(M)=\min_{ab=M,\ a,b\ge2}(a+b-2)$, with $D(M)=+\infty$ for prime $M$. Every such collision requires $h\ge D(M)$. These necessary conditions hold for second-moment collisions, not merely full-spectrum collisions. Thus $h<D(M)$, or $(h+2)^2-s^2<4M$, suffices for reconstruction at any modulus. At an odd prime power the condition $\gcd(s,M)=1$ also suffices; at a power of two an odd $s$ suffices.

**Theorem 3.** For every $M=kg$, $k\ge2,g\ge3$, there is a literal full-spectrum collision with width exactly two and
$$
 h=\delta k+g-2\delta,\qquad s=\delta k-g,\qquad
 \delta=1\ (g\text{ odd}),\quad \delta=2\ (g\text{ even}).
$$
Here the center is $c=0$. In particular the minimum off-center count is exactly (D(M)) for every odd composite $M$, and more generally whenever a minimizing factor pair has an odd factor at least three. In these examples with odd $g$, $(h+2)^2-s^2=4M$. The construction is an instance of the known separator-interleaving mechanism; the new assertion is the sharp extremal arithmetic bound.

**Corollary 4.** For any finite alphabet, let $D_i$ be the vector of the differences of cumulative label counts on the two arms. If $M$ is prime and $\max_{i,j}\|D_i-D_j\|_1\le4$, reconstruction follows from the full connected-subgraph composition spectrum (indeed, all binary-coarsening first and second moments suffice). More generally any binary coarsening separating both a switched and an unswitched unequal pair and satisfying Theorem 2 excludes that candidate collision.

## First moments and the exact covariance bridge

We recall the level-recovery and covariance arguments independently to make the proof self-contained. See also A57's [single-swap proof](equal-arm-single-swap-agent57.md) (blob c8d251c133e4ee2615a3ff1cdf357171a7a7dd5c) and [arbitrary-swap separation](equal-arm-arbitrary-swap-agent57.md).

For one binary label, let $o,a,c_i$ denote the differences of the two labelings at the central vertex, pendant vertex, and sum of the two vertices at depth $i$. Total label counts give $o+a+\sum c_i=0$. Connected subgraphs missing one vertex omit exactly a leaf, so $a+c_m=0$. Size-two first moments count the vertex labels with degree weights; subtract twice the total to obtain $o-a-c_m=0$. Hence $o=0$. For deletion of (t\) vertices, $1\le t\le m$, every connected subgraph contains the center. Deletion consists of terminal segments of the two arms and optionally the pendant. Summing deleted labels gives
$$
 ta+\sum_{j=1}^t(2(t-j)+1)c_{m-j+1}=0 .
$$
The coefficient counts the $t$ deletions containing the pendant and, for an arm vertex $j$ from its end, the $t-j+1$ deletions without the pendant and (t-j) with it. Induction gives $c_{m-j+1}=(-1)^j a$. If $m$ is even the total forces $a=0$; if odd, the size-three subgraphs containing the center contribute $2a+3c_1+c_2=0$, and the center-free intervals contribute (-a), so again $a=0$. This proves recovery of the central and pendant labels and the unordered pair at each depth. Apply coordinatewise for a larger alphabet.

Compare imbalances (d,e) of two candidates with these recovered data. Thus $d_i\equiv e_i\pmod2$. Put $a_i=(d_i+e_i)/2,b_i=(d_i-e_i)/2$, $A(x)=\sum a_ix^i,B(x)=\sum b_ix^i,C(x)=\sum a_ib_ix^i$, $S(x)=1+\cdots+x^{M-1}$, and
$$
 R(x)=\sum_{i<j}(a_j-a_i)(b_j-b_i)x^{j-i},\qquad
 K(x)=\sum_{i<j}(a_j-a_i)(b_j-b_i)x^{i+j}=SC-AB.
$$
All indices run from zero to (M-1). Pair the two arm intervals with the same endpoints; their combined count is fixed and their imbalance is $d_j-d_i$. Their sum of squared counts differs between candidates by $2(a_j-a_i)(b_j-b_i)$, using $(u^2+v^2)=((u+v)^2+(u-v)^2)/2$. For rooted subgraphs with prefix lengths (i,j), pair the two orders (i,j) and (j,i); the imbalance is $d_i-d_j$, their combined count is fixed, and the same squared difference occurs. The diagonal $i=j$ is fixed. The center and optional pendant shift sizes by one or two. Consequently the size-generating polynomial of raw second-moment differences is exactly $2[R+x(1+x)K]$. A collision implies
$$
 R+x(1+x)K=0. \tag{1}
$$
Since $R(1)=K(1)$, (1) at (1) gives $K(1)=0$, or
$$
 M\sum d_i^2-(\sum d_i)^2=M\sum e_i^2-(\sum e_i)^2. \tag{2}
$$
Both (1) and (2) are invariant under independent translations of the two imbalance profiles or reversal of the sign of either. A translation changes no increment.

## Pointwise equal-magnitude rigidity

For any two (even real-valued) profiles satisfying (1), if independent translations and optional sign changes produce $d_i^2=e_i^2$ at every index, then the original profiles have the same or opposite increments. Indeed, after those transformations $a_ib_i=0$ identically, hence $C=0$ and $K=-AB$. Now $R$ is the strictly positive Laurent part of $-AB^*-BA^*$, with $P^*(x)=P(x^{-1})$: the terms $a_ib_i,a_jb_j$ in each pair vanish. If both $A,B\ne0$, then $\deg R\le\max(\deg A,\deg B)$, whereas $\deg[x(1+x)K]=\deg A+\deg B+2$, strictly greater. This contradicts (1). Thus $A=0$ or $B=0$, so the transformed profiles are negatives or equals, and their original increments are negatives or equals. With the recovered unordered pairs, the only ambiguity is the global arm interchange.

## Proof of the arithmetic criterion

Let $w=d-c\in\{-1,0,1\}^M$. Translate (e-c) by an even integer so that its sum lies in ([-M,M]), and optionally negate it to obtain a profile $z$ with sum $y\in[0,M]$. This preserves pointwise parity with $w$. Write $Q=\sum z_i^2$. For each $i$, $z_i^2\ge w_i^2\$ because $w_i^2$ is the least square of an integer of that parity. Equality in the sum forces equality at every index and thus reconstruction by pointwise rigidity. Otherwise $Q-h=4r\$ for a positive integer $r$, since squares of integers of the same parity are congruent modulo four. Equation (2) gives $y^2-s^2=4Mr\$, so $y>|s|$ and $y\equiv s\pmod2$. Also $z_i^2\ge2z_i-w_i^2$: for even $z_i$ use $z_i(z_i-2)\ge0$, and for odd $z_i$ use $(z_i-1)^2\ge0$. Summing yields $h+4r=Q\ge2y-h\$, i.e. $h\ge y-2r$.

Put $u=(y+|s|)/2,v=(y-|s|)/2$. They are positive integers with $u+v=y\le M$ and $uv=Mr$, and each is strictly less than $M$. If $M$ is prime this is impossible. More generally let $a=\gcd(M,u)$, $b=M/a$. Then (a|u,b|v), and $a,b\ge2$, since otherwise one of (u,v) is a positive multiple of $M$. As $v\le M/2,a\le M/2$, the function $f(U,V)=U+V-2UV/M$ does not increase when first reducing $U=u$ to $a$, then reducing $V=v$ to $b$. Therefore
$$
 h\ge f(u,v)\ge f(a,b)=a+b-2\ge D(M).
$$

For the local inequality, if $y\le h$, then $h^2-s^2\ge4M$. If $y>h$, their identical parity gives $y\ge h+2$. The inequality $Q\ge2y-h$, combined with (2), says $2My-y^2\le2Mh-s^2$. The function $2Mt-t^2$ is increasing on ([0,M]); substituting $h+2\le y\$ gives $(h+2)^2-s^2\ge4M$. If $M=p^k$ for odd prime $p$ and $s$ is a unit modulo $p$, the factors $y-s,y+s$ cannot both be divisible by $p$. Hence $y\equiv\pm s\pmod M$; parity lifts this to modulus (2M), and $0\le |s|,y\le M$ forces $y=|s|$, a contradiction. For $M=2^k$, odd (s,y) give one of $y-s,y+s$ exactly 2-adic valuation one (unless a factor is zero, already impossible), and the product divisible by $2^{k+2}$ forces the other divisible by $2^{k+1}=2M$, with the same contradiction.

If the original width is at most one, every pairwise squared difference of the original profile attains the minimum possible for that pair's parity difference: zero for equal parity, one otherwise. Equation (2), written as the sum of all unordered pairwise squared differences, forces every candidate pair to attain that same minimum. Both parity classes are constant and their difference is $+1$ or (-1) (or only one class is present). This gives equality or opposite increments at every modulus.

## Sharp full-spectrum constructions

Let $M=kg\$, $k\ge2,g\ge3$, and $delta=1$ for odd $g$ and (2) for even $g$. Let $B$ be the binary word of length (g-1) with a single one at position $(g-\delta)/2$ (one-indexed) and let $C=\operatorname{rev}(B)$; its one is (delta) positions later. The first arm has $k$ copies of $B$ separated by zero labels. The second has $k$ copies of $C$, with zero separators except the last separator, which is one. Exchange the last separator pair to obtain the other labeling. These are not globally arm-swapped because $B\ne C$, and are distinct because of the exchange.

For a word $W$ write $P_W$ for its prefix-composition polynomial, including the empty and full prefixes, and $I_W$ for its nonempty-interval composition polynomial, both in two commuting label variables. The common block-composition monomial is $T$. The first and second prefix polynomials factor as $P_B G,P_C H$, where (G,H) are the prefix polynomials of the separator words, replacing each separator monomial $z$ by (Tz). After the exchange, these are $P_B H,P_C G$, so the rooted prefix product is unchanged. For the Laurent involution sending each variable to its inverse, $P_B P_B^*=P_C P_C^*$, since the reverse prefix set is the inverse prefix set multiplied by the full block monomial. The sum of the two prefix autocorrelations is unchanged too; its positive total-degree part is the sum of the two interval polynomials. Since the literal tree spectrum for center monomial $z$, pendant monomial $p$, is $p+I_L+I_R+z(1+p)P_LP_R$, all center/pendant choices yield full equality.

In each of the first (k-1) blocks the cumulative imbalance is one on exactly (delta) prefixes, zero elsewhere. After the last separator it is minus one except on the (delta) shifted-block prefixes. Thus $\min d=-1,\max d=1,h=\delta(k-1)+g-\delta,s=\delta k-g$. For odd $g$ we get $h=k+g-2$ and $(h+2)^2-s^2=4kg$. Minimize over factorizations to obtain Theorem 3. For even $g$ the displayed upper bound need not be optimal; in particular this proof does not settle the extremal count when every minimizing pair is even.

## Finite-alphabet corollary

For any nonisomorphic candidate, the recovered unordered pairs include at least one switched and at least one unswitched unequal pair. The graph on alphabet symbols with those two edges is bipartite, so choose a binary coarsening separating both edges. The binary projected candidates are still nonisomorphic. Each projected imbalance is a subset sum of the coordinates of $D_i$; because coordinate differences sum to zero, its width is at most half the maximum pairwise $\ell_1$ distance. If that distance is at most four, Theorem 1 excludes the projected collision. This also proves the stated candidate-specific version using Theorem 2.

## Evidence and boundaries

* The proof is analytic for all lengths. The arbitrary-swap covariance identity is prior A57 work; the new step is pointwise equal-magnitude rigidity, the parity-lattice minimum together with the prime variance congruence, and the sharp composite sparsity bound. The interleaving examples credit the original source's known construction mechanism (also A18, A57).
* [Exact Python diagnostic](../sims/width_two_agent31.py), blob ed5b4b3f907e73fd61b8217f6bee6ccdc5bc2c97: PASS 2000 literal moment bridges, 48490 factor allocations, 119 literal full-spectrum block examples (each checked for four center/pendant choices), 1954 pointwise degree obstructions.
* [Lean arithmetic core](../sims/WidthTwoAgent31.lean), blob a6f0f7e77a07dd8899cb060fb6e0b3ecd56f1043: Lean 4.36.0-rc2 kernel checked lattice_minimum, lattice_equality, defect_zero_pointwise, cross_zero; only propext, Classical.choice, Quot.sound. This formalizes the elementary lattice-minimum step, not the entire graph, polynomial or prime-modulus proof.
* Unrestricted prime $M$ with imbalance width at least three remains open; general even-composite extremal classification remains open. No new original problem or increment. Independent review and wider priority verification requested.
