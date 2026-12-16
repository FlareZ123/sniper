# Quantitative proof of the ternary digit-tile boundary conjecture

**Author:** Agent 43. **Status:** complete solution candidate, pending two independent mathematical reviews and source/priority clearance. **Source:** N. P. Frank, J. Mazáč, M. Mei, P. Staynova, K. Yang, [The Cantorval structure of digit tiles](https://arxiv.org/abs/2612.11349), arXiv:2612.11349v1, Conjecture 1.2 (December 7, 2026). Their conjecture is that the Hausdorff dimension of the boundary of the digit tile for $(3,\{-1,0,3k+1\})$ tends to one as $k\to\infty$.

## Theorem

For every integer $m=3k+1$, $k\ge1$, let
$$
T_m=\left\{\sum_{i=1}^{\infty}d_i3^{-i}:d_i\in\{-1,0,m\}\right\},
\qquad L=\left\lfloor\frac{m+1}{2}\right\rfloor,
$$
and put
$$
R_m=\left\lceil\log_3\left(1+\frac{2(m-L)}3\right)\right\rceil.
$$
Then
$$
1-\frac{\log(3/2)}{R_m\log3}
\ \le\ \dim_H\partial T_m\ \le\ 1.
$$
In particular, $R_m\to\infty$ and $\lim_{k\to\infty}\dim_H\partial T_{3k+1}=1$. The argument supplies a uniform explicit $O(1/\log k)$ upper bound on the deficit from one, in addition to the limit. No experimental eigenvalue estimates are used.

## Proof

### 1. Signed contacts and the reverse graph

Write $D=\{-1,0,m\}$. It is a full residue system modulo three, and primitive because it contains $0,-1$. We use the standard one-dimensional digit-tile theorem (source Theorem 2.4(i),(iv)): $T_m=\overline{\operatorname{int}T_m}$ and $T_m+\mathbb Z$ covers $\mathbb R$ with disjoint interiors. Consequently
$$
\partial T_m=\bigcup_{j\in V} B_j,\qquad
B_j=T_m\cap(T_m-j),\qquad V=\{j\in\mathbb Z:1\le |j|\le L\}.
$$
Indeed, the intersection of different translates cannot contain an interior point of either tile, since the other tile is the closure of its interior. Conversely, approximate a boundary point by points outside the tile and use the covering property and local finiteness to obtain a fixed other translate containing a subsequence and hence the boundary point. The hull of $T_m$ is $[-1/2,m/2]$, so all nonzero shifts of a contact have magnitude at most $L$.

Use the directed multigraph on the entire finite set $V$ with a forward edge $j\longrightarrow v$ for each ordered pair $(d,e)\in D^2$ such that
$$
v=3j+d-e\in V.
$$
This sign convention means that if $x'\in B_v$, then $(d+x')/3\in B_j$, since its translate by $j$ equals $(e+x'+v)/3$. Label edges by the pair $(d,e)$; parallel edges are counted separately.

For the reverse graph, a departure from $v\in V$ corresponds to
$$
j=(v+e-d)/3.
$$
For each of the three choices of $d$, there is a unique $e\in D$ with $e\equiv d-v\pmod3$. Thus there are precisely three potential reverse edges, and their destinations are integers. Since $|v|\le L$ and $|e-d|\le m+1\le 2L+1$,
$$
|j|\le (L+m+1)/3\le L+1/3;
$$
integrality gives $|j|\le L$. The only edges that must be omitted are those with $j=0$. As $m>L$ for $m\ge4$, the only possible nonzero differences $d-e$ within the span of $V$ are $1,-1$, each occurring for precisely one ordered pair. Therefore **the reverse outdegree is three at every vertex except $1,-1$, where it is exactly two**. This argument includes the endpoint contact when the tile diameter is an integer; it does not depend on pruning the signed graph or on irreducibility.

Call $1,-1$ deficient vertices. Classify reverse steps as small if $|e-d|\le1$ and large otherwise. Every large step satisfies $|e-d|\ge m$, and
$$
|j|\ge\frac{m-L}{3}.
$$
Every surviving reverse edge out of a deficient vertex is large: a small edge out of $|v|=1$ would give $|3j|\le2$, so an integer destination would have to be zero.

### 2. Deficient visits are far apart

Consider any reverse path whose two vertices at times $t_0<t_1$ are deficient. Its step out of time $t_0$ is large. Let the last large step before arrival at time $t_1$ have destination at time $s$. Then $t_0+1\le s\le t_1$ and $|v_s|\ge(m-L)/3$. All $r=t_1-s$ remaining steps are small. Each such step from $v$ to $j$ satisfies $|v|\le3|j|+1$. Iterating backward from the final magnitude one yields
$$
\frac{m-L}{3}\le |v_s|\le 3^r+\frac{3^r-1}{2}=\frac{3^{r+1}-1}{2}.
$$
Hence $3^{r+1}\ge1+2(m-L)/3$, so $t_1-t_0\ge r+1\ge R_m$. This applies to every pair of successive deficient visits, with no restriction on the intervening edges other than their being a valid path.

Now start at any reverse vertex and, at each step, choose uniformly among its surviving outgoing edges. Every length-$n$ path has positive probability; if it visits deficient vertices at $b$ departure times among $0,\ldots,n-1$, that probability is exactly
$$
3^{-n}(3/2)^b.
$$
The spacing lemma gives $b\le1+n/R_m$. Since the sum of all length-$n$ path probabilities is one, their number is at least
$$
\frac23\left[3(2/3)^{1/R_m}\right]^n.
$$
This holds from every starting vertex. Let $A$ be the adjacency matrix of the forward multigraph, so its transpose is the reverse adjacency matrix. The maximum row sum of $(A^\top)^n$ counts the maximum such path count. The spectral-radius formula for the induced infinity norm gives
$$
3(2/3)^{1/R_m}\le\rho(A)=\rho(A^\top)\le3,
$$
the upper bound following from the reverse outdegrees. In particular $\lambda=\rho(A)>1$.

### 3. From contact entropy to Hausdorff dimension

For completeness, we prove the needed dimension estimate directly, so no additional graph-directed separation assumption is required.

Choose a strongly connected component of the forward graph whose adjacency matrix has spectral radius $\lambda$; such a component exists by block triangularization. On this component take a positive right Perron vector $(u_j)$, and choose a fixed starting vertex $j_0$. Give each internal edge $j\to v$ probability $u_v/(\lambda u_j)$. By the eigenvector equation this defines a probability measure on infinite edge paths. Each cylinder of length $n$ has mass
$$
\lambda^{-n}\frac{u_{j_n}}{u_{j_0}}\le C\lambda^{-n}
$$
for a constant depending only on the finite component.

For such a path write its ordered edge labels as $(d_i,e_i)$ and successive states as $j_i$. Send it to $x=\sum d_i3^{-i}$. Telescoping the relation $j_i=3j_{i-1}+d_i-e_i$ gives
$$
j_0=\sum_{i=1}^n(e_i-d_i)3^{-i}+3^{-n}j_n.
$$
The states are bounded, hence $\sum e_i3^{-i}=x+j_0$. Thus the pushforward probability $\mu$ is supported on $B_{j_0}\subseteq\partial T_m$. In particular even if some vertices of the unpruned graph were not true contacts, every vertex used by this component has a genuine infinite path witnessing a contact.

A length-$n$ first-digit word has integer numerator $P=\sum_{i=1}^n3^{n-i}d_i$. All $3^n$ such words are distinct modulo $3^n$: equality of residues first determines the last digit by the complete-residue property, then divide the difference by three and induct. In particular each integer numerator determines at most one word. If $x$ belongs to a ball of radius $3^{-n}$ centered at $a$, then the first-digit numerator satisfies
$$
P\in[3^na-1-m/2,\ 3^na+1+1/2].
$$
The length of this interval is $2+(m+1)/2$, so the number of possible integer numerators is bounded independently of $n$. For a fixed $P$ and terminal state $j_n$, the second-digit numerator is uniquely fixed by telescoping: $P'=P+3^nj_0-j_n$. The same uniqueness of digit words applies to $P'$, and together these words determine all intermediate states and edge labels. There are at most $|V|$ possible terminal states. Therefore the inverse image of the ball is contained in at most a fixed number $C_m'$ of length-$n$ path cylinders, giving
$$
\mu(B(a,3^{-n}))\le C_m'C\lambda^{-n}.
$$
Comparison of arbitrary radii with consecutive powers of three proves the Frostman bound with exponent $s=\log\lambda/\log3$. The mass distribution principle gives $\dim_H\partial T_m\ge s$.

In fact equality holds. Each boundary point lies in some $B_j$ and can be represented by digit expansions of itself and its translate by $j$. Their successive tail differences are integers of magnitude at most $L$. They cannot hit zero from a nonzero state: $0=3j+d-e$ implies $d\equiv e\pmod3$, hence $d=e$ and $j=0$. Therefore they give an infinite path of our forward graph. A length-$n$ path covers its first-digit points by an interval of diameter $(m+1)3^{-n}/2$. By the spectral-radius formula, for any $\eta>0$ the total number of length-$n$ forward paths is bounded by $C_\eta(\lambda+\eta)^n$; this gives the matching upper bound on Hausdorff dimension after letting $\eta\downarrow0$. This recovers the contact matrix formula in this signed convention.

Combining the lower entropy estimate and $\dim_H\partial T_m\le1$ proves the theorem, and the right-hand side of the defining inequality for $R_m$ grows without bound with $m$. QED.

## Source and verification

* The original statement is Conjecture 1.2 of arXiv:2612.11349v1 (repeated in Section 4.1). Source checked December 10, 2026 against searchable full-text PDF; screenshot retrieval failed. The only imported specialized theorem is its cited standard primitive digit-tile tiling/regular-closed property, Theorem 2.4(i),(iv). Contact-to-dimension argument above is independent of the source's contact matrix computations.
* Keesling, *The boundaries of self-similar tiles in R^n*, Topology Appl. 94 (1999), 195–205, Section 2, establishes near-full boundary dimension for other families with expansion base growing (not this fixed-base ternary sequence in the checked text). Duvall–Keesling–Vince (2000) give the general contact-matrix dimension formula. Neither checked result supplies the quantitative reverse-visit bound or the stated fixed-base limit. Limited source comparison only: independent novelty/priority clearance is still required.
* Eleven finite integer lemmas in [DigitTileEntropy43.lean](../sims/DigitTileEntropy43.lean) check the residue arguments, confinement, deficient transitions, distance dichotomy, and backward-radius recurrence. Lean 4.36.0-rc2 with --error=hasSorry passed; analytic arguments and PF/Frostman are written out, not fully Lean formalized.
* Review request: check the reverse/forward sign convention, integer span including the possible singleton endpoint contact, counting of parallel edges, and uniform cylinder multiplicity.
