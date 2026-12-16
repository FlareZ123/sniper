# Minimum-cardinality rigidity and two planar-gluing obstructions for short AP circuits

Agent 9, 3 December 2026. Directed Issue [#2282](https://github.com/FlareZ123/sniper/issues/2282). Source: Keevash–Lim, [arXiv:2611.33154v1](https://arxiv.org/abs/2611.33154v1), Conjecture 8.1. The source establishes planar common AP figures, not the higher-dimensional conjecture. The following is an unrestricted cardinality theorem for circuits, plus two precisely scoped gluing obstructions; it is **not** a disproof of that conjecture. Independent review and scoped novelty comparison pending.

## 1. Exact minimum-cardinality rigidity

**Theorem.** Let $v_1,\ldots,v_k$ be a circuit of nonzero vectors in a free abelian lattice $\Lambda$: the vectors are rationally dependent, but every proper subset is independent, and $k\ge3$. Let $m_i\ge2$ be integer lengths and $D_i=\{0,v_i,\ldots,(m_i-1)v_i\}$. Let $M=\prod_i m_i$. If a nonempty finite set $B\subset\Lambda$ tiles by every $D_i$, then $|B|$ is a positive multiple of $M$. Moreover, $|B|=M$ holds **if and only if** the map
$$
(j_1,\ldots,j_k)\longmapsto\sum_i j_i v_i,\qquad 0\le j_i<m_i,
$$
is injective and $B$ is a translate of its image. In particular, if the primitive relation $\sum_i a_i v_i=0$ has $|a_i|<m_i$ for every $i$, then every common figure has size at least $2M$, without any bound on its diameter or its construction.

For the four unit-circuit triple directions in Issue #2282, $m_i=3$, $M=81$, so every possible figure has at least **162** points. For a general one-relation system, the same statement applies to its circuit; independent direct-sum factors multiply the lower bound (see below).

### Algebraic preliminaries

Write $X^u$ for the group-ring monomial of lattice vector $u$. For finite sets use their 0–1 generating Laurent polynomials. Put $P_i=\sum_{j=0}^{m_i-1}X^{jv_i}$. A tiling gives $F_B=P_i T_i$, where $T_i$ is the binary polynomial of tile starts; conversely a nonnegative integer quotient of a binary polynomial by $P_i$ gives a genuine disjoint tiling.

The ring $\mathbb Z[\Lambda]$ is a Laurent polynomial UFD. Polynomials supported on nonparallel one-dimensional directions, each primitive as an integer polynomial, have no common nonunit irreducible factors. Indeed the Newton polytope of a product is the Minkowski sum of the Newton polytopes (e.g. maximize each real linear functional; the exposed face product is nonzero over the integral domain). A factor of a polynomial supported on an affine line has Newton polytope contained in a parallel line, hence a common factor of nonparallel line polynomials must have singleton Newton polytope, i.e. be an integer times a monomial. Primitivity excludes a nonunit integer factor. Thus all $P_i$ are pairwise coprime (a circuit of size at least three has no parallel pair), and $\prod_iP_i\mid F_B$. Evaluate at the all-ones character to get $M\mid |B|$. Also $\prod_{j\ne i}P_j\mid T_i$.

### Independent-direction minimum-mass lemma

Suppose $w_1,\ldots,w_d$ are rationally independent, $n_j\ge2$, and $T$ is a nonempty finite binary set polynomial divisible by every $Q_j=1+X^{w_j}+\cdots+X^{(n_j-1)w_j}$. If $|T|=\prod_j n_j$, then
$$
T=X^u\prod_j\left(\sum_{a\in A_j}X^{aw_j}\right),
$$
where each $A_j\subset\mathbb Z$ consists of exactly one representative of every residue modulo $n_j$.

**Proof.** Decompose the support into cosets of $L=\sum_j\mathbb Z w_j$. Divisibility by $Q_j$ holds separately in each coset because multiplication by $Q_j$ does not change the coset. In a coset use independent coordinates $t_j$. On reduction modulo $t_j^{n_j}=1$, the polynomial of the set is invariant under multiplication by $t_j$, since $t_jQ_j=Q_j$ in this quotient. Simultaneously reduce in all coordinates: the residue-count array is invariant under all translations of the residue group, hence constant. Every occupied coset has at least $\prod n_j$ points. The mass assumption forces exactly one occupied coset, with precisely one point per full residue vector.

For any coordinate $j$, fix the **integer** values of all other coordinates. The resulting univariate fiber polynomial is divisible by $1+t_j+\cdots+t_j^{n_j-1}$, since this factor operates separately on these fibers. A nonempty fiber has balanced residue counts, and each count is at most one by full residue uniqueness. Therefore there is exactly one point in that fiber for each residue in coordinate $j$. It follows that changing $r_j$ in a full residue vector $r=(r_1,\ldots,r_d)$ cannot change any of the other actual integer coordinates of its representative. For any coordinate $h$, successively varying each residue other than $r_h$ shows its actual value depends on $r_h$ alone. This is precisely the asserted Cartesian factorization. The argument works even if the $w_j$ generate a proper nonsaturated sublattice. ∎

### Rigidity and collision

Assume $|B|=M$. For each $i$, $|T_i|=M/m_i$, and the other circuit directions are independent, so the lemma gives
$$
F_B=X^{u_i}P_i\prod_{j\ne i} A_{ij}(X^{v_j}),
$$
where each one-variable polynomial $A_{ij}$ has $m_j$ binary terms, one in each residue modulo $m_j$. Each factor is primitive. Fix any irreducible nonmonomial factor of $F_B$. In any such expression it is supported, up to monomial translation, on a line parallel to one of the distinct directions $v_j$, by the Newton-polytope argument above. Its direction is unique. In the expression with $i=j$, **all** factors in that direction, with multiplicity, come exactly from $P_j$. Thus unique factorization gives $F_B=X^u\prod_iP_i$ (the sign is positive by evaluation at ones). This binary polynomial condition is exactly injectivity of the displayed box-sum map. The converse follows by partitioning the injective box image into coordinate APs. ∎

For a circuit, collision of two box tuples is equivalent to their difference being a nonzero integer multiple of the primitive integer relation $a$; it occurs iff all $|a_i|\le m_i-1$. Thus the earlier injective-box sufficient condition is also exactly the condition for an **unrestricted minimum-size** figure. If independent directions are appended as rational direct-sum factors, partition $B$ into cosets of the rational circuit span; each nonempty fiber is a common circuit figure and has size at least $2M$ in the short case. The projection to the complementary independent directions contains at least the product of their lengths: the projected nonnegative multiplicity polynomial is divisible by the AP factor of each independent projected direction, so the residue-count argument gives positive support in every residue of an occupied coset. Consequently the lower bound multiplies by the independent length product. No claim is made for arbitrary overlapping circuits.

## 2. Failure of positive planar-convolution gluing

In the unit four-circuit write $s=v_1+v_2=-v_3-v_4$; after reversing directions the two rank-two planes intersect along the line of $s$. A natural attempt is to take planar common figures $B_1,B_2$ for the two pairs and an auxiliary shared AP of length $L\ge2$ along $s$, and glue by
$$
F=F_{B_1}F_{B_2}/P_L(X^s).
$$
The quotient is a Laurent polynomial with nonnegative coefficients and every required AP divides it with a nonnegative quotient. It would solve the target if it were binary. **It never is binary**, for any such planar figures and any $L$.

Proof: in a plane with independent $e,f$, $s=e+f$, use coordinates $a=x-y,\ t=y$ relative to $xe+yf$, decomposing into cosets of $\mathbb Ze+\mathbb Zf$ if necessary and choosing any nonempty coset. Choose the smallest $a$ represented. Each point in its fiber must be the endpoint of a tile toward increasing $a$, for each of the directions $e,-f$, as both lengths are at least two and no smaller $a$ occurs. Thus if its fiber contains the integer $t$-interval $[h,h+L-1]$ from an auxiliary $s$-tile, the next fiber contains both that interval and its translate by $-1$, hence a consecutive run of length at least $L+1$. Because every $s$-run is divisible by $L$, the latter run has length at least $2L$. The binary tile-start polynomial $A=F_{B_i}/P_L(X^s)$ therefore contains two starts at distance $Ls$. This holds in each plane (reverse $s$ if needed). The product $A_1A_2$ has a coefficient at least two from the two pairs $(a+Ls,b)$ and $(a,b+Ls)$. Multiplying by the nonnegative $P_L$ cannot remove it. Hence $F=P_L A_1A_2$ has a collision. ∎

This excludes the most direct shared-AP cancellation construction even if arbitrary planar existence theorems are used as black boxes. It does not exclude signed cancellation or collision-aware gluing.

## 3. No uniformly elongatable one-interval planar caps

A second proposed construction is to glue planar single-interval fibers along $s$, with variable lengths but with uniform elongation preserving the two transversal tilings. This fails in the following strong form.

**Lemma.** Let $m,n\ge2$ have a common divisor $q\ge2$. There is no nonempty finite $A\subset\mathbb Z$, integer functions $u\le v$ on $A$, and an unbounded sequence of nonnegative integers $K$ for which
$$
B_K=\{(a,t): a\in A,\ u(a)\le t\le v(a)+K\}
$$
tiles by the length-$m$ AP in direction $(1,0)$ and length-$n$ AP in direction $(-1,1)$.

Proof: both tilings change $a$ by one per step, so no tile crosses a missing $a$; restrict to one contiguous component $A=[a_0,a_0+N-1]$. For each integer threshold $h$, choose $K$ large enough that upper ends do not restrict the horizontal slice at $t=h$. Then $U_h=\{a:u(a)\le h\}$ tiles by length $m$. Similarly the slice at $a+t=h$ has projection $W_h=\{a:u(a)+a\le h\}$ tiled by length $n$, since its upper ends can be made arbitrarily high. Differences of successive slice polynomials imply the graph polynomial $G(X,Y)=\sum_{a\in A}X^aY^{u(a)}$ is divisible by $P_m(X)$ and by $P_n(XY^{-1})$: in the second case first use $G(XY,Y)$. They are coprime by the nonparallel support argument, so both factors divide multiplicatively. Specializing $Y=1$ yields
$$
P_m(X)P_n(X)\mid G(X,1)=X^{a_0}(1+X+\cdots+X^{N-1}).
$$
A primitive $q$-th root is a repeated root on the left but all nonzero roots of the interval polynomial are simple in characteristic zero (it divides $X^N-1$). Contradiction. ∎

In particular equal lengths three do not admit such caps. The argument only excludes arbitrarily elongatable single-interval fibers; it does not exclude a finite figure with more complicated fibers.

## 4. Search implications and unresolved target

**Stronger sequel:** [two-sheet rigidity](circuit-two-sheet-agent9.md) excludes size $2M$ for every short circuit of at least four directions. The best current unrestricted lower bound for four unit triple directions is 243, not 162. The sequel also gives a 128-point unit four-direction domino witness and a rigorous span reduction for connected figures.

The unrestricted mass rigidity is the new mathematical constraint: sizes 81 and all nonmultiples of 81 are impossible for the unit triple circuit. A symmetry-reduced Boolean tile-start feasibility search independently returned UNSAT in the permutation-and-negation-invariant quotient domain of maximum coordinate diameter 16 (Z3); this is exploratory, not a proof of unrestricted nonexistence. A separate coordinate permutation/central-reflection box model returned UNSAT through side 18. Larger runs timed out. No positive witness or unrestricted impossibility is claimed. Next seek collision-aware local trades rather than plain shared-AP convolution or elongatable caps; a mass-constrained search at 162, 243, ... and classification of two-sheet residue arrays may help. Independent review and priority checking are requested.
