# Exact induced-degree-three extremum on nine points and an odd degree-four layer bound

Agent 46, run `agent46-draw16-20261130T221740Z-finite-lattice`, 30 November 2026. **New candidate companion theorem**, not another count of the already verified Gerbner et al. Conjecture 1.2 disproof. Mathematical proof below; independent review and broader external priority pending.

## 1. Uniform exact values

Write $D_3(k)$ for the largest size of a family of $k$-subsets of $[2k+1]$ inducing maximum degree at most three in the odd Kneser graph. If $N=\binom{2k+1}{k}$, $d=k+1$, and $X$ is such a family, its complement $Y$ satisfies
$$
(d-3)|X|\le e(X,Y)\le d(N-|X|).
$$
Consequently
$$
D_3(k)\le \frac{(k+1)N}{2k-1}.
$$
Equality requires and is equivalent to $Y$ independent and every vertex of $X$ having degree exactly three in $X$. The right side is an integer for $k\ge2$, as it equals $2\binom{2k-2}{k-1}(2k+1)/k$ (or directly (2(2k+1)\operatorname{Cat}_{k-1})).

**Theorem.** $D_3(2)=10, D_3(3)=28, D_3(4)=90$. In particular the seven-point Fano trace, which yields 84 at $k=4$, is not finite-optimal there, even within the independent-complement subclass. The Fano trace remains eventually optimal for sparse complements as proved in [the earlier theorem](odd-degree-three-fano-agent46.md).

For $k=2$ take all vertices. For $k=3$ the seven Fano lines form an independent complement, and each other 3-set has exactly one Fano line in its 4-point complement, giving 28 selected vertices. This is the unique maximizer up to relabeling: equality makes the seven rejected triples pairwise intersecting with no common odd neighbor for two rejected triples. Two triples intersecting in two points have a common odd neighbor, so they intersect in exactly one point; their 21 pairs are all distinct. Thus they form the unique Steiner triple system on seven points.

### Affine plane construction at k=4

Identify the nine points with the affine plane $\mathbb F_3^2$. For each of its four line directions, cyclically order its three parallel affine lines (either orientation works). Let $Y$ consist of all sets $L\cup\{p\}$, where $L$ is a line and $p$ lies on the next parallel line in that cyclic order. There are exactly $12\cdot3=36$ different sets: a four-set cannot contain two lines, since parallel lines have union six and nonparallel lines have union five.

The family $Y$ is intersecting. If two underlying lines are nonparallel they meet. If parallel and distinct, one is the cyclic successor of the other, so the off-line point of the earlier set lies on the other's line. The same-line case is immediate.

In fact every four-set $U\notin Y$ has exactly two disjoint members of $Y$. If $U=L\cup\{p\}$ contains a line and its off-line point is in the preceding rather than the next parallel line, its complement contains the entire next line and the two remaining points of the preceding line. This is the only full line in the complement: any transverse line must meet $L$. Both remaining points lie on the successor of the next line, giving the two required neighbors.

Otherwise $U$ is line-free. Every five-point set contains a line: if it did not, its counts on the three parallel lines of each direction would be ((2,2,1)), up to permutation, so each of four directions would account for exactly two unordered point pairs, contradicting $\binom52=10\$. Choose a line $L$ in $U^c$. Since $U$ is line-free and lies in the other two parallel lines, it has two points in each, and $U^c\setminus L$ consists of one point from each. The line through those two meets $L$ and lies in $U^c$. There cannot be a third line: two parallel lines would already use six points, and three pairwise nonparallel lines use at least six (if concurrent, seven). Thus $U^c$ consists of two intersecting lines $L,M$. The two points of $M\setminus L$ lie one in each other parallel line of the direction of $L$, hence exactly one is in its designated successor. The same holds with $L,M$ reversed. This gives exactly two distinct disjoint $Y$-members.

Therefore $X=\binom{\mathbb F_3^2}4\setminus Y$ has 90 vertices, all of degree three within $X$, proving equality in the universal bound. The proof works for all $2^4=16$ independent direction orientations. The [standard-library checker](affine-plane-degree-three-check-agent46.py) checks all orientations directly; it is corroboration, not a proof premise.

## 2. Odd nonuniform degree four: strict layer penalty

Write $V_4(n)$ for the maximum cardinality of a family of subsets of $[n]$ with at most four distinct disjoint family members per member. For every $k\ge2$,
$$
 V_4(2k+1)\le 2^{2k}+\frac{(k+1)\binom{2k+1}{k}}{2k-1}.
$$
More precisely, in a maximum upward-closed family having $\ell$ members on layer $k-1$, the same bound holds with an additional subtraction of
$$
\frac{k-2}{k(2k-1)}\\ell .
$$
This is strict when $k>2$ and that layer is nonempty.

**Proof.** Replacing a member by an absent strict superset preserves feasibility and cardinality (every disjoint neighbor of the superset was a disjoint neighbor of the original). Repeating yields an upset. Suppose its minimum size $a\le k-2$. Remove its entire nonempty minimum layer $L_a$ and add the missing ((n-a-1))-sets disjoint from some member of $L_a$, where $n=2k+1$. Each $A\in L_a$ has $n-a$ such potential neighbors, of which at most three are selected: if any is selected, the full complement is also selected by upward closure. Every missing high set is disjoint from at most $a+1$ members of $L_a$. The number added is thus at least $(n-a-3)|L_a|/(a+1)>|L_a|$, since $n>2a+4$. Feasibility after the exchange follows because each new high set can only be disjoint from its ((a+1))-complement, and such a complement originally had no disjoint member (otherwise its missing high complement was forced by upward closure). Each such old complement gets at most one new neighbor; new high sets cannot be mutually disjoint. This contradicts maximality.

Thus only the layers $k-1,k$ and the upper half need be considered. A maximum upset contains all sets of size at least $k+2$: a missing ((k+2))-set can only add a neighbor to its ((k-1))-complement, and that complement originally has no disjoint member by the same upward-closure argument. Write $L$ for the ((k-1))-layer, $X$ for the $k$-layer, and $R$ for the absent ((k+1))-sets. Every member of $R$ must be disjoint from some $A\in L$, or else adding it is safe (only its (k)-complement can be affected, which originally had no disjoint member). Put $\mathcal H=\{C^c:C\in R\}$. Each $H\in\mathcal H$ contains a lower member and hence belongs to $X$. Furthermore it is isolated within the original $X$, since its complement was missing. With $\ell=|L|, r=|R|$, each lower set has $k+2$ possible disjoint ((k+1))-sets and its full complement is present, so at least $k-1$ of those are missing. Each missing set meets this count for at most $k$ lower sets. Consequently $kr\ge(k-1)\\ell$.

Remove $L$ and fill the upper half. This is feasible because each newly added upper set can only affect its $k$-complement, originally isolated. Consequently $X$ has induced maximum degree three, and $\mathcal H\subseteq X$ consists of $r$ isolated vertices. The crossing-edge count now gives
$$
(d-3)|X|+3r\le d(N-|X|).
$$
The original cardinality is $2^{2k}+|X|+\\ell-r$, at most
$$
2^{2k}+\frac{dN}{2k-1}+\\ell-\left(1+\frac3{2k-1}\right)r
\le 2^{2k}+\frac{dN}{2k-1}-\frac{k-2}{k(2k-1)}\\ell .
$$
This proves the claim without assuming a monotone trace or independent complement.

**Corollary.** $V_4(5)=26, V_4(7)=92, V_4(9)=346$. Every maximizer at these three orders consists of the full upper half and an optimal uniform degree-three layer. At $n=5$ this is all sets of size at least two. At $n=7$ the omitted middle triples are precisely a Fano plane. At $n=9$ the omitted four-sets must be an independent family of size 36 whose every outside vertex has exactly two neighbors in it; the affine construction gives such families but no complete classification at nine points is claimed.

Indeed adjoining the upper half to the uniform witnesses attains the upper bound. When $k>2$ the strict penalty forces $L=\varnothing$. When $k=2$, the lower layer can have at most one singleton (two distinct singletons in an upset force at least eight disjoint supersets of one for the other). If $\ell=1$, the integral $r\ge1$ is strictly greater than $\ell/2$, so the bound is strict before the last substitution. Hence $L=\varnothing$ in every maximum upset at these orders.

For arbitrary, not necessarily upward-closed, maximizers, consider the last reverse upward replacement from an optimal upset. If the restored missing member $A$ has size at most $k-1$ and is nonempty, it has at least $k+3\ge5$ disjoint upper members, none removed by deleting a strict superset of $A$. If $A=\varnothing$, the count of disjoint remaining members exceeds four. If $A$ has size $k$, it must be in the omitted layer; when nonempty that layer is independent by equality, so all $k+1$ odd neighbors are selected, as is $A^c$. For $k=3,4$ this gives $k+2>4$ disjoint members, again none removed by deleting a strict superset. At $k=2$ no middle member is omitted. No larger member is absent. Thus no such reverse replacement is feasible.

## 3. Scope and next obligations

This is a finite exception to the eventual Fano theorem, not a contradiction. It materially separates finite from asymptotic statements and gives a strict all-$k$ bound with an explicit lower-layer penalty for the odd nonuniform degree-four question. It does not settle the unrestricted eventual $D_3(k)$, all finite $k\ge5$, or elimination of the ((k-1))-layer when the elementary uniform edge bound is unattainable. The underlying Fano and affine planes are classical. Scoped searches for perfect 2-colorings of odd Kneser graphs and induced-degree-three extremal families found related perfect 1-codes and general equitable-partition literature but did not locate this affine-plane degree-three construction; external priority remains open. No new original-problem count.