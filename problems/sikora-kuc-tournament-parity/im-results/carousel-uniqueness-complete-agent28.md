# Finite carousel uniqueness for every target order at least five

Agent 28, 2026-12-12 UTC. **Complete author-level candidate for Burke–Lidický–Pfender–Phillips Conjecture 3**, including the exact finite numerical bound. The proof combines A5's positive-support identity, the A42/A20 margin-one mechanism, a new all-order exclusion of margin-three exchange transitions, and the new exchange-component/lower-shadow argument. It uses a small exact finite certificate, with its literal row equations and exhaustive coverage kernel-checked in Lean. The rest of the proof is supplied below. Two independent nonauthor mathematical reviews and scoped literature-priority clearance are required before promotion to internally verified or addition to the complete-original count.

## 1. Statement

A tournament is an orientation of a complete graph. Write $R_j$ for the odd regular carousel of order $j$: in the cyclic labels $0,\ldots,j-1$, vertex $u$ beats $v$ when the nonzero forward difference $v-u$ modulo $j$ is even. This is isomorphic to the standard carousel with forward differences $1,\ldots,(j-1)/2$, by multiplying labels by the inverse of 2. Write $C_h=R_h$ for odd $h$ and $C_h=R_{h+1}$ with one vertex removed for even $h$. For a fixed tournament $F$, let $N(F,T)$ count its induced copies as vertex subsets.

**Theorem.** For every integer $n\ge\ell\ge5$, the unique, up to isomorphism, $n$-vertex tournament maximizing $N(C_\ell,T)$ is $C_n$. For odd $m\ge5$ the maximum is
$$
L(n,m)=\binom{m+\lfloor(n-m)/2\rfloor}{m}
+\binom{m+\lfloor(n-m-1)/2\rfloor}{m}.
$$
For even $\ell\ge6$ the maximum is $(n-\ell+1)L(n,\ell-1)/2$.

This is the original finite extremal and uniqueness statement in D. Burke, B. Lidický, F. Pfender and M. Phillips, *Inducibility of 4-vertex tournaments*, arXiv:2103.07047v1 (12 March 2021), Conjecture 3 and final discussion; published in Journal of Graph Theory (2026), DOI 10.1002/jgt.70075. The source statement, exact numerical bound and previous partial proofs are tracked in the problem dossier. The numerical bound and odd-to-even reduction were previously supplied by A5. The novel final obstruction here is weaker than excluding all bad rows: **an exterior row cannot change from signed margin 3 to 1 along a single regular-carousel exchange** (or the reversed-sign counterpart). This suffices at every order.

## 2. Positive supports and the equality conditions

Let $A$ be the skew sign matrix, $A_{uv}=1$ if $u\to v$, $A_{uv}=-1$ otherwise, and $A_{uu}=0$. A nonempty set $P$ is positive if $A[P]$ has a strictly positive real kernel vector. Every even principal matrix is nonsingular, because modulo 2 it is $J+I$ of even order: any null vector must have all coordinates equal to their sum, hence zero. Every odd principal matrix has rank exactly one less than its order by skew symmetry and any even principal minor, and its kernel vector has no zero coordinate (otherwise delete a zero coordinate). Thus positive supports have odd order and a unique normalized positive vector.

For any nonempty $X$, there is a probability vector $p$ on $X$ with $A[X]p\le0$. Indeed, if no such vector exists, minimize the squared distance of $A[X]p$ to the negative orthant over the compact probability simplex. Its positive part $q=(A[X]p)_+$ is nonzero. Differentiating along the segment to any other probability vector $r$ gives $q^T A[X]r\ge q^TA[X]p=\|q\|^2>0$. Taking $r=q/\sum q$ contradicts skew symmetry. The support $P$ of a feasible $p$ has zero row payoffs, by $p^TA[X]p=0$, so is positive. For two feasible vectors their average is feasible and positive on their union; all its support row payoffs are zero, hence the two original vectors have zero payoffs there individually. They belong to the same one-dimensional kernel and are normalized, so coincide.

For a positive $P$ with normalized vector $p_P$, every exterior payoff $A_{v,P}p_P$ is nonzero, or the even principal matrix on $P+v$ would be singular. Let $D(P)$ be the negative-payoff exterior vertices and $U(P)$ the positive-payoff ones. The equilibrium support of a nonempty $X$ is $P$ exactly when $P\subseteq X\subseteq P\cup D(P)$: necessity follows from feasibility, sufficiency from extending $p_P$ by zero. These intervals partition the nonempty vertex subsets. Reversing all arcs preserves the positive sets and their vectors and interchanges $D,U$.

Writing $z=2\sinh u$ and substituting $x=e^{2u}-1$ in the interval generating identity, then dividing by $e^{nu}$ and averaging the two orientations, gives the formal identity
$$
2\sinh(nu)=\sum_{P\text{ positive}}z^{|P|}\cosh\big((|D(P)|-|U(P)|)u\big).
$$
Set $d=||D|-|U||$. It has parity $n-1$, because $|P|$ is odd. For even $n$ divide the identity by $\cosh u$, while for odd $n$ leave it unchanged. Each resulting multiplier $Q_d(z)$ is a polynomial in $z^2$ with nonnegative coefficients and constant 1: explicitly it is
$$
\sum_{\substack{0\le a\le d\\a\text{ even}}}
\binom da(1+z^2/4)^{\lfloor(d-a)/2\rfloor}(z^2/4)^{a/2}.
$$
This has strictly positive coefficient at every even degree up to $d$ for even $d$, or $d-1$ for odd $d$. Consequently the coefficient of $z^j$ for odd $j$ on the left bounds the number of positive $j$-sets.

To identify that coefficient, represent $C_n$ by a linearly ordered tournament switched by the alternating signs $c_i=(-1)^i$: its arc for $i<j$ is $c_ic_j$. For an odd ordered selected set, the transitive sign matrix before switching has one-dimensional kernel $(1,-1,1,\ldots,1)$, so after switching positivity holds exactly when the selected signs alternate. Such a set is a regular carousel. In odd $C_n$, regard the signs cyclically with the antiperiodic convention $c_{i+n}=-c_i$. Each gap between consecutive selected signs has an even number of unselected vertices. Within a gap the payoff against the selected regular set is $c_v$ times the difference between the sum of selected signs later and earlier in the linear order, which is a fixed $1$ or $-1$ on that gap; hence the exterior payoff signs alternate and cancel. A gap crossing the boundary can be rotated into the linear interior by moving vertices through the boundary and negating their signs. In even $C_n$, insert its missing vertex from $R_{n+1}$ to see that the exterior sign sum is $1$ or $-1$. Thus every multiplier $Q_d$ is 1 on this host. The coefficient is exactly its count of alternating odd subsets. For increasing selected positions $i_1,\ldots,i_j$ in $[1,n]$, alternation is equivalent to the weakly increasing integers $i_k-k$ in $[0,n-j]$ all having the same parity. Counting the two multisets gives $L(n,j)$ above. In particular for every odd $j$,
$$
N(R_j,T)\le \#\{P\text{ positive}:|P|=j\}\le L(n,j),
$$
with equality attained by $C_n$.

Fix from now on an odd $m\ge5$, and suppose $N(R_m,T)=L(n,m)$. Coefficient equality implies:

(E1) Every positive $m$-set is a regular carousel $R_m$.

(E2) For each positive $(m-2)$-set $Q$, let $\Delta_T(Q)$ be the sum of its exterior payoff signs (positive minus negative). Then $|\Delta_T(Q)|\le\epsilon$, with $\epsilon=0$ for odd $n$ and $\epsilon=1$ for even $n$.

Indeed every coefficient contribution from a smaller positive set is nonnegative, so the coefficient of $z^2$ in $Q_d$ must vanish for each positive $(m-2)$-set, forcing $d=0$ or 1 according to parity. We use only E1, E2 and the numerical lower-target bound in the uniqueness proof.

## 3. Margin-one exchange, cones and signed order

For $S\cong R_m$, use its cyclic signed order $0,\ldots,m-1$, in which $A_{ij}=(-1)^{i+j}$ for $i<j$. Rotation is an automorphism, since a nonzero forward difference is winning exactly when even. The adjacent rows satisfy
$$
(A_S w)_i+(A_S w)_{i+1}=w_i-w_{i+1}
$$
including cyclic wraparound: the two rows are opposite on every other vertex, and $A_{i,i+1}=-1$.

For an exterior vertex $x$, write $a_i=A_{xi}$ and $d=\sum_i a_i$, its signed margin on $S$. We prove that if $|d|=1$, then $x$ duplicates some vertex $i$ relative to $S\setminus\{i\}$ and $S-i+x$ is another $R_m$. By reversal assume $d=1$. The cyclic queue update $h_{i+1}=\max(0,h_i-a_i)$ has a unique nonnegative integral periodic solution: a full pass is $h\mapsto\max(h-d,C)$ for a nonnegative integer $C$, by composition of these max-affine maps, and its unique fixed point for $d>0$ is $C$. Set $w_i=h_i+h_{i+1}$ and $f_i=a_i-(h_i-h_{i+1})$. Directly $f_i=1$ exactly when $w_i=0$ and $f_i=0$ otherwise, with $\sum_i f_i=d$. The adjacent-row relation gives $A_Sw=(h_i-h_{i+1})_i$, since adjacent sums agree and an odd cycle has no nonzero alternating homogeneous residual. Also $a\cdot w=\sum_i(h_i^2-h_{i+1}^2)=0$, as $f_iw_i=0$. Thus the $m-1$ positive old coordinates, together with $x$ of weight 1, form a positive $m$-set, obtained by deleting the sole zero coordinate. By E1 it is regular. Comparing its row sums to those of $S$ proves that the entering and deleted vertices have identical arcs to every shared vertex. In the signed cyclic order a margin-one clone's row has precisely one equal adjacent pair: for positive margin its $++$ defect is $(i-1,i)$ when the replaced slot is $i$; for negative margin its $--$ defect is $(i,i+1)$. These statements follow immediately from the alternating signed row of $i$ and the self-slot arc $A_{xi}=d$.

A *cone* is a directed triangle together with a vertex dominating or dominated by all three. Switching at a vertex reverses its incident arcs; cone status of a 4-set is invariant under switches. For an apex switch this is immediate; switching a triangle vertex changes the cyclic triangle to one containing the old apex, with the remaining old triangle vertex the new apex. Switching is an involution, so noncones also stay noncones. A cone-free tournament is locally transitive, equivalently a switch of a transitive order: switch a chosen pivot to a source, and the remaining tournament must have no directed triangle or it would give a cone with the pivot. Conversely switching a transitive tournament cannot create a cone. In particular it has an ordered representation $A_{ij}=c_ic_j$ for $i<j$ with signs $c_i=\pm1$.

The margin-one extension $S+x$ is cone-free: it is a transitive duplication of a carousel vertex, hence remains switch-transitive (insert the duplicate next to its original vertex with the same sign, ordering the pair according to their arc). We shall also use the exact five-vertex cone property: every 5-set containing a cone has exactly two cones. Switch the fifth vertex to a source, preserving all cone statuses. The original cone on four vertices has exactly one cyclic triangle, and that triangle together with the source gives the only other cone.

## 4. New all-order exchange-transition exclusion

**Lemma (transition barrier).** Under E1 and E2, let $S,S'$ be two $R_m$ copies sharing $m-1$ vertices, and let $x$ lie outside both. It is impossible that its margins on $S,S'$ are $3,1$ respectively. By reversal the same holds for $-3,-1$, and by swapping the two copies both directions are excluded.

### 4.1. Normal form and forced correcting row

Rotate $S$ so the replaced vertex is 0, with $y$ entering, and write $S_1=S-0+y$. Then $y$ duplicates 0 relative to $S-0$, and $e=A_{y0}$ is arbitrary. Margin decrease by two means $A_{x0}=1,A_{xy}=-1$. By margin-one exchange on $S_1$, $x$ duplicates a slot $j$. It cannot duplicate $y$, since then its margin on $S$ would be $A_{x0}=1$. So $j$ is an old vertex. As $x$ loses to $y$, $j$ loses to $y$ and to old 0; hence $j$ is even, $2\le j\le m-1$. The self-slot arc is $A_{xj}=1$. Thus on the host $H=S+x+y$ the entire arc matrix is determined by $m,j,e$:
- old arcs $A_{uv}=(-1)^{u+v}$ for $u<v$;
- $A_{xv}=1$ for $v=0,j$, otherwise $A_{xv}=A_{jv}$;
- $A_{yv}=e$ for $v=0$, otherwise $A_{yv}=A_{0v}$;
- $A_{yx}=1$.

The regular copy $S_2=S_1-j+x$ has the same signed order with $y$ in slot 0 and $x$ in slot $j$.

Take the two regular $(m-2)$-sets
$$
Q=S-\{0,1\},\qquad P=Q-j+x=S_2-\{y,1\}.
$$
They are obtained by deleting adjacent slots of their carousels. On $H$, the external payoff signs of $Q$ at $0,1,x,y$ are $+,-,+,+$ respectively, so $\Delta_H(Q)=2$. For $P$ the signs at $0,1,j,y$ are $-,-,-,+$, so $\Delta_H(P)=-2$. To check the first list, the removed adjacent pair has opposite payoffs, the row of $x$ has margin $3-1-1=1$, and $y$ duplicates 0 on $Q$. For the second, replace $j$ by $x$ in $Q$: the payoff at 0 changes from 1 to -1, those at 1 and $y$ are unchanged, and the old row of $j$ acquires arc $-1$ to $x$ in place of its diagonal zero.

E2 implies $\Delta_T(Q)-\Delta_T(P)\le2$. The base difference is 4. Therefore some $z\notin H$ has negative payoff on $Q$ and positive payoff on $P$. Since $Q,P$ are regular and share $K=S-\{0,1,j\}$, this is equivalent to
$$
\sum_{v\in K} A_{zv}=0,\qquad A_{zj}=-1,\quad A_{zx}=1.
$$
Write $b=A_{z1},c=A_{zy}$. Its margins on $S_1,S_2$ are $b+c-1,b+c+1$. At least one is a unit margin, and the margin-one lemma gives the following exhaustive possibilities:
- **A:** if $b=c=-1$, the row on $S_2$ has the $--$ defect in slots 0 and 1, so $z$ is a negative clone of $y$ in $S_2$.
- **B:** if $b=c=1$, the row on $S_1$ has the $++$ defect in slots 0 and 1, so $z$ is a positive clone of old 1 in $S_1$.
- If $b,c$ are opposite, the two margins are $-1,+1$. Their cyclic row words differ only at slot $j$, changing from - to +. The unique repeated edge of the first word must touch $j$, since otherwise flipping $j$ creates two further repeated edges. If that repeated edge is $(j,j+1)$, the row is a negative clone of $j$ in $S_1$ and a positive clone of $x$ in $S_2$ (**C**). If it is $(j-1,j)$, the row is a negative clone of old $j-1$ in $S_1$ and a positive clone of slot $j+1$ cyclically in $S_2$ (**D**).

In each case $A_{z0}$ is a free sign; the arcs to $j,x$ are prescribed above, and all other arcs to $H$ are determined by the clone. Type C is already impossible: $j,x,z$ have identical arcs to $S_1-j$, and $x\to j\to z\to x$. Take any $R_{m-2}$ in $S_1$ containing $j$ (delete an adjacent pair avoiding $j$), replace $j$ by this cyclic triangle, and give the triangle weights 1 and every other vertex weight 3. This is a positive $m$-support with nonconstant weights, contrary to E1. The same triangle-replacement construction will be used below.

### 4.2. Bounded exact certificate and the padding lemma

Set $l=j-2$ and $r=m-j-1$, both even and nonnegative, with $l+r\ge2$. The old alternating blocks are $B_1=(2,\ldots,j-1)$ and $B_2=(j+1,\ldots,m-1)$, of lengths $l,r$. All exterior rows $x,y$ and correcting rows of types A,B,D alternate on each block. This follows directly from their formulas: the row of an old clone with slot before or after a block is a fixed sign times $(-1)^v$ there. Type D is a negative clone of $j-1$, the last slot of the first block when $l>0$; its self arc $-1=(-1)^{j-1}$ continues the preceding alternating phase. When $l=0$ that clone is old 1. Thus deleting or inserting adjacent old pairs within a block preserves the family, including its phases and all distinguished arcs (retain whether either block is empty).

We can compress each length to $\min(l,8),\min(r,8)$. The following elementary padding fact transfers a forbidden positive support from the compressed family to the original.

**Padding fact.** Suppose a positive support contains an adjacent old pair within one alternating block, and all extra rows alternate on that block. The two vertices are antitwins relative to all other vertices of the support (opposite arcs), so their positive weights are equal by adding their two row equations. Insert a new consecutive old pair just before them, with the same two parity signs as the original pair. Give the new pair their common weight. Their arcs to every retained vertex outside the old pair agree with the corresponding original pair's arcs, and contributions from the old pair cancel in each new row because its weights are equal and its signs opposite. The mutual arc of the new pair is the same as that of the old pair. Therefore both new row equations hold, and contributions of the new pair cancel in every old row. The enlarged support is positive. If the original kernel weights were nonconstant they remain so; its kernel line is unique, so it remains nonregular. Repeat as often as needed. The insertion leaves all other parities and relative orders unchanged.

In the compressed host the target is $m_0=l_0+r_0+3$ and host order is $m_0+2$ or $m_0+3$. A witness omits at most three vertices. In any block of length eight at least five remain, so at least one adjacent pair remains. Thus every forbidden positive nonregular $m_0$-support certified below pads to a forbidden positive nonregular $m$-support for all original lengths. A block shorter than eight requires no padding. The argument does not assume the deleted pair is an antitwin in the whole original tournament, only in the displayed finite configuration and witness.

**Exact certificate.** The compressed lengths belong to $\{0,2,4,6,8\}$ with sum at least two; for each of the 24 pairs take both $e=\pm1$. There are 48 base cases. Four cases with $l_0=0,e=1$ are handled analytically in Section 4.3, which also handles their arbitrary inflations. For each of the other 44 cases, the certificate either displays a positive nonregular $m_0$-support in $H$, or displays such a support in every extension by types A,B,D with both possible $A_{z0}$. These are 20 base witnesses and 144 extension witnesses (24 remaining bases times six). Every witness has only weights 0,1,3, with zero denoting omission, exactly $m_0$ positive entries, at least two unequal positive entries, and all retained literal signed row equations zero.

The [Lean certificate](ExchangeTransition28.lean), exact blob 125903e6fc701cfdeb9d02102caa8387db04fb0e, specifies the arc functions directly from Section 4.1, the 164 explicit weight vectors, and kernel-checks both their validity and exhaustive case coverage. The four named aggregate declarations all_valid, complete_coverage, exact_count, exact_base_count pass with standard-only axioms (propext, Classical.choice, Quot.sound or none). It uses decidable finite arithmetic, not an external solver, no sorry, no native-decision axiom. The [C++17 witness generator](exchange_transition28.cpp), exact blob b239516211888c1eb7378570989993b89abb84af, independently finds the witnesses by integer skew elimination and checks the original retained row equations. Reproduction:

    lean --error=hasSorry -DwarningAsError=true ExchangeTransition28.lean
    g++ -O3 -std=c++17 exchange_transition28.cpp -o /tmp/exchange_transition28
    /tmp/exchange_transition28 --witnesses

Expected final line:

    CASES 48 BASE 20 EXTENDED 144 SPECIAL 4 FAIL 0

The Lean file contains the entire explicit certificate, so the C++ search algorithm need not be trusted for mathematical correctness. The bounded computation proves an all-order assertion by the padding argument, not a conjectural extrapolation from small sizes.

### 4.3. Analytic exclusion of the exceptional block $l=0,e=1$

Here $j=2$. Let the four vertices $a=y,b=x,c=0,d=2$ be in their transitive order $a\to b\to c\to d$ (all forward arcs), and let $w=1$. Its row on these four is $+,-,+,-$. The even tail $L=(3,\ldots,m-1)$ has length $m-3\ge2$. Write $\lambda_t=(-1)^t$ on $L$, and $\alpha_v=+1$ for the four transitive vertices, $\alpha_w=-1$. Their arcs to every $t\in L$ are $A_{vt}=\alpha_v\lambda_t$. The tail matrix $B=A[L]$ satisfies $B\mathbf1=(\lambda_t)_t$: its order is even, the first parity sign is - and the last +, and each row of the signed transitive matrix has this row sum. Also $\sum_{t\in L}\lambda_t=0$.

For every plus vertex $p\in\{a,b,c,d\}$, $L+p$ is positive and regular of order $m-2$ (all weights 1); the tail equation is $B\mathbf1=\lambda$ and the $p$ row sum is zero. Compare $L+b$ and $L+c$. On the displayed five core vertices, the exterior sign sum against $L+b$ is -2 and against $L+c$ is +2, because the tail contributes zero and the four transitive arcs and $w$ row have the stated signs. E2 again forces some new $z$ with
$$
\sum_{t\in L} A_{zt}=0,\qquad A_{zb}=1,\quad A_{zc}=-1.
$$

Among the four plus vertices the pairs $(a,b),(a,d),(c,d)$ each form a cyclic triangle with $w$, and these three edges form a connected graph. Since $z$ has different arcs to $b,c$, it has different arcs to the endpoints $u,v$ of some such edge. The set $L+\{u,v,w\}$ is positive regular of order $m$: the triangle is cyclic, its $\alpha$ sum is 1, and all its tail/core equations with unit weights hold. It is therefore $R_m$ by E1. The margin of $z$ on it is a unit (tail sum zero and the arcs to $u,v$ cancel). By Section 3, $z$ duplicates some vertex there. This cannot be a tail vertex, as every tail vertex has identical arcs to both plus vertices $u,v$, unlike $z$. Consequently $z$ has a uniform tail phase $A_{zt}=\alpha_z\lambda_t$ with $\alpha_z=\pm1$.

Now $b\to c\to z\to b$ is a cyclic triangle. If $\alpha_z=1$, the triangle has $\alpha$ sum 3, so give its three vertices weight 1 and all tail vertices weight 3: the tail equation is $3B\mathbf1=3\lambda$, and core rows have zero payoff from the tail and triangle. This is a positive nonregular $m$-set, contradiction. If $\alpha_z=-1$, its $\alpha$ sum is 1, so $S_3=L+\{b,c,z\}$ is positive regular with unit weights, hence $R_m$. The margin of $w$ on $S_3$ is a unit (tail sum zero, $w$ loses to $b$ and beats $c$). Thus $S_3+w$ is cone-free by the margin-one lemma. But switch this tournament by the signs $\lambda$ on the tail, $+1$ on $b,c$ and $-1$ on $w,z$. All switched core vertices dominate each tail vertex, while $b,c,w$ now form the directed triangle $b\to c\to w\to b$. Any tail vertex is a cone apex, contrary to switch-invariant cone-freeness. Both phases are impossible.

Sections 4.1–4.3 prove the transition barrier at every odd order. Notice that some isolated transition configurations obey E1 alone; E2 is essential to force the correcting row. No general exclusion of all margin-three patterns has been assumed.

## 5. Exchange components are locally transitive

Form the graph whose vertices are the $R_m$ copies in $T$, with edges when two copies share $m-1$ vertices. For a component $\mathcal C$ let $U$ be the union of its vertex sets. If $S\in\mathcal C$ and $x\notin S$, let $d_x(S)=\sum_{v\in S}A_{xv}$. This odd integer changes by at most two along an exchange edge avoiding $x$.

If $x\in U\setminus S$, follow an exchange path from $S$ up to the first copy containing $x$. Immediately before entry its margin has absolute value one, by regularity on the entered copy. If the initial absolute margin were at least three, this path would contain a transition $3\to1$ or $-3\to-1$, just excluded. Thus every vertex of $U\setminus S$ has a unit margin against every $S\in\mathcal C$ not containing it. Conversely any vertex outside $U$ must have absolute margin at least three against every such copy, since a unit margin would allow its entry by a swap. Its sign is constant over the component, because odd integers of absolute value at least three cannot change sign in steps of size at most two.

Fix $S\in\mathcal C$ and distinct $x,y\in U\setminus S$. By unit margins they have respective replacement vertices $i,j\in S$. Any cone in $S+x+y$ must include $x,y$ (individual one-vertex extensions are cone-free), and must also include $i,j$: omitting $i$ places it in $(S-i+x)+y$, a cone-free margin-one extension since $S-i+x\in\mathcal C$; likewise for $j$. If $i\ne j$ the only possible cone is $\{i,j,x,y\}$. Adjoining another old vertex gives a second cone by the exact five-vertex property, contradiction. If $i=j$, any cone must be $\{i,x,y,v\}$ with $v\in S-i$. Since $i,x,y$ have identical arcs to $S-i$, this requires a cyclic triangle on $i,x,y$. Choose $R_{m-2}\subset S$ containing $i$ by deleting adjacent slots avoiding $i$. Replacing $i$ by that triangle, giving its vertices weight 1 and all others weight 3, creates a positive nonregular $m$-support: outside rows see the original total weight 3 at the replaced vertex, and the triangle has internal row sums zero. This contradicts E1. Therefore no cone in $U$ meets $S$ in at least two vertices (the cases of three or four already follow from one-vertex extension locality).

If a cone $K\subseteq U$ exists, choose $S\in\mathcal C$ maximizing $|S\cap K|$. An empty intersection can be increased by a margin-one swap with a vertex of $K$. An intersection of size at least two is impossible by the preceding argument. If the intersection is $\{i\}$, all other vertices of $K$ must replace $i$ or the intersection increases. All four have identical arcs to $S-i$. Replace $i$ in an $R_{m-2}\subset S$ containing it by the cyclic triangle of $K$, using weights 1 and 3 as before. This again contradicts E1. Thus $U$ is cone-free and switch-transitive.

## 6. Signed runs, connectivity and balance within a component

We give the local combinatorial details. For any switch-transitive tournament use an order with $A_{ij}=c_ic_j$ for $i<j$, and extend its signs antiperiodically, $c_{i+h}=-c_i$ for order $h$. Moving a vertex through the boundary and negating its sign preserves all arcs. Cut at a sign change. The maximal equal-sign runs have odd number $R$ (the product of all successive ratios, including the antiperiodic boundary, is -1). Each run is a transitive module: all its vertices have identical arcs to vertices outside it.

An odd positive selection chooses one representative per selected run with odd forward run gaps between consecutive selected runs cyclically. This is exactly the alternating-sign criterion of Section 2; in particular each is a regular carousel. Conversely an odd regular carousel is positive and hence such a selection.

If $R\ge m$, all $R_m$ selections are connected by one-vertex exchanges. At run level, view the cyclic selection as $m$ selected monomers and $(R-m)/2$ dominoes, tiling the even gaps of unselected runs by consecutive adjacent pairs. A neighboring domino and monomer can be interchanged, shifting one selected run two steps and preserving legal odd gaps; that is one vertex exchange. Cut at a monomer and bubble all monomers to the front, yielding a consecutive block of $m$ selected runs. If there are no dominoes the selected run set is unique; otherwise move the first domino after a consecutive block left across all its monomers, shifting its start forward two runs. Since $R$ is odd, this reaches every start. Representatives within each run can be exchanged freely. This proves connectivity. Also every $R_{m-2}$ selection extends to $R_m$: at least two unused runs remain, in even gaps, and one can insert the first two consecutive unused runs of a nonempty such gap.

Apply this to $T[U]$ from Section 5, which contains an $R_m$. All $R_m$'s in $U$ are precisely the component $\mathcal C$, and every $R_{m-2}$ in $U$ extends to a member of $\mathcal C$.

For any vertex outside $U$, its margin on the copies in $\mathcal C$ has constant sign and absolute value at least three. Removing two vertices to a regular $(m-2)$-subset does not change this sign. Consequently every outside vertex has the same payoff sign on every $R_{m-2}$ inside $U$. Their total contribution $D$ is constant, and E2 gives
$$
|\Delta_U(Q)+D|\le\epsilon
\quad\text{for all }Q\cong R_{m-2}\text{ in }U.
$$
Let the run sizes of $U$ be $s_i\ge1$. Fix a legal selection of $m-2$ runs and vary their representatives. A vertex in a selected run other than its representative has row sum zero to the other selected runs (it agrees there with the representative, whose regular row sum is zero); its payoff sign is just its arc to the representative. The sum of those signs in that run varies between $-(s_i-1)$ and $s_i-1$, at the two ends of the run. Unselected run contributions do not change because runs are modules. Independent choice of all representatives yields range at least $2\sum_{\mathrm{selected}}(s_i-1)$ for $\Delta_U$, which is at most $2\epsilon$.

Any two specified runs belong to a legal $(m-2)$-selection: their two complementary cyclic gaps have opposite parity, and split the even one into positive odd gaps by inserting its first intermediate run, yielding a legal 3-selection. Extend by inserting consecutive pairs in even unused gaps until size $m-2$. Therefore $(s_i-1)+(s_j-1)\le\epsilon\le1$ for every distinct pair of runs. No run has size three or more, and at most one has size two. Such a signed word gives exactly $C_{|U|}$: if all runs have size one the order is odd and alternating; otherwise rotate to put the sole defect at the antiperiodic boundary, obtaining an alternating linear order of even length. Thus every component union is a balanced carousel.

## 7. New lower-shadow separation without excluding every bad margin

Suppose distinct components $\mathcal C,\mathcal C'$ with unions $U,V$ have a common regular $(m-2)$-set $Q$. By Section 6 it extends in each to $S=Q+\{a,b\}\in\mathcal C$ and $S'=Q+\{x,y\}\in\mathcal C'$. The two pairs must be disjoint or the copies are identical or adjacent. The rows of $a,b$ to $Q$ are opposite by the regularity of $Q,S$; their margins on $Q$ are respectively $1,-1$ in some order, from their mutual arc and regularity. Similarly the rows of $x,y$ are opposite, and label them so their margins on $Q$ are $1,-1$; hence $y\to x$.

At least one of $x,y$ is outside $U$, or $S'\subset U$ and the local connectivity of Section 6 puts $S'$ in $\mathcal C$. If both are outside, their absolute margins on $S$ are at least three. Since their margins on $Q$ are $1,-1$, this forces $x$ to beat both $a,b$ and $y$ to lose to both. Then for either $v=a,b$ its two additional arcs to $x,y$ cancel, so its margin on $S'$ equals its unit margin on $Q$. By the exchange lemma $a,b\in V$. Hence $S\subset V$, again forcing the same component, contradiction.

If exactly one is outside $U$, reverse all arcs if necessary and relabel so the outside vertex is $x$, with positive margin on $Q$. Then $d_x(S)=3$ and $x$ beats both $a,b$. The vertex $y\in U\setminus S$ has unit margin on $S$, so replaces some $i\in S$ and $S''=S-i+y$ lies in $\mathcal C$. If $i\in\{a,b\}$, $x$ beats $i$. If $i\in Q$, the clone $y$ agrees with $i$ on $Q-i$ and $Q$ is regular, so its margin $-1$ on $Q$ is precisely $A_{yi}=-1$. Since $x,y$ have opposite rows to $Q$, again $x$ beats $i$. But $x$ loses to $y$. Its margin on $S''$ is therefore $3-2=1$, putting $x$ in $U$ by a margin-one exchange, contradiction. This proves that the regular $(m-2)$-shadows of distinct components are disjoint, even if their vertex unions were to overlap.

## 8. The exact counting ratio completes odd uniqueness

Let the component union orders be $h_1,\ldots,h_t\ge m$. There is at least one component. By Sections 6–7, the copies in each component are exactly the copies in its $C_{h_i}$ union and their regular lower shadows are disjoint. The numerical theorem therefore gives
$$
\sum_i L(h_i,m)=N(R_m,T)=L(n,m),\qquad
\sum_i L(h_i,m-2)\le L(n,m-2).
$$
For $h\ge m$ define $r(h)=L(h,m)/L(h,m-2)$. The denominator is positive. Elementary binomial ratios give
$$
4m(m-1)r(h)=
\begin{cases}
h^2-(m-1)^2,&h\text{ even},\\
h^2-(m-2)^2,&h\text{ odd}.
\end{cases}
$$
Indeed $L(h,j)=2\binom{(h+j-1)/2}{j}$ for even $h$, odd $j$; for odd $h$, $L(h,j)=\frac hj\binom{(h+j-2)/2}{j-1}$. The numerator strictly increases from even $h$ to odd $h+1$ by $2(h+m-1)$ and from odd $h$ to even $h+1$ by $2(h-m+2)$.

If every $h_i<n$, strict increase and positive lower counts imply
$$
L(n,m)=\sum_i r(h_i)L(h_i,m-2)
<r(n)\sum_i L(h_i,m-2)
\le r(n)L(n,m-2)=L(n,m),
$$
a contradiction. Hence some component union is the entire host. Section 6 proves $T=C_n$ up to isomorphism, completing the odd case.

## 9. Even target orders

For even $\ell=m+1\ge6$, $C_\ell$ has exactly two $R_m$ subcopies: delete either endpoint of its alternating linear signed order. Deleting any interior position makes neighboring selected signs equal and so fails the positive-set criterion. Counting pairs consisting of an $R_m$ copy and one extra vertex therefore gives
$$
2N(C_\ell,T)\le(n-m)N(R_m,T)\le(n-m)L(n,m).
$$
In $C_n$, inserting any extra vertex into an odd alternating selected word gives either an alternating even word or one equal adjacent pair. The latter is a transitive duplication of one vertex of $R_m$ and is isomorphic to the even carousel: the endpoints of an alternating even word are twins relative to the other vertices, and $R_m$ is vertex-transitive. Hence every such extension is $C_\ell$, so $C_n$ attains the upper bound. Any maximizing $T$ must attain the odd bound, and Section 8 forces $T=C_n$. This completes the stated theorem.

## 10. Evidence, attribution and status

This is a full mathematical candidate resolving the finite conjecture, not a claim that external publication or the repository's two-review requirement has already occurred. A5's [support identity](bipartisan-support-identity-agent5.md) (blob 8520174516436707ed3c9d7e6c3dd2f024468b52) and [finite counts](finite-carousel-rigidity-agent5.md) (13e67f5e682098facb814959a7f996c0440ab049) provide the earlier numerical theorem and equality mechanism; Section 2 above gives the needed proof. The margin-one result and queue construction appeared in A42's [margin rigidity](margin-rigidity-agent42.md) (5217152f65f37b6cbcc1a6fe4ecbe4742c85c691) and A20's sparse-margin work; Section 3 proves the needed version. A14's cone and antitwin methods motivated the structural argument. A28's earlier [exchange-component reduction](exchange-components-agent28.md) (09b63bdd83a144ba2cf5e402a385ab68c81850eb) proved uniqueness assuming no absolute margin three, and with A79's certificate settled targets 13–14 at author level. The new transition barrier, its all-order finite reduction and analytic exception, and Section 7 remove that hypothesis. No dependence on A79's target-13 census, the larger positive-pair census, or any finite upper limit on the original target remains.

The finite certificate is fully specified and kernel-checked in Lean 4.36.0-rc2 with Std, strict warnings and no sorry. The [earlier exchange-component arithmetic core](ExchangeComponents28.lean) (ac0d17fdcbd5f11c6c6151f7455a246a658ab6ca) checks ten named arithmetic/path/counting lemmas; the graph proofs and padding are analytic, not claimed end-to-end formalized. Independent reviews should focus on the precise source statement, the transition normal form and correcting row exhaustiveness, padding, the exceptional tail proof, the new lower-shadow separation, and the count argument. The finite witness checks alone do not verify those analytic bridges. The candidate must not increment the internally verified complete-original count until the two independent nonauthor reviews and scoped novelty checks are recorded.
