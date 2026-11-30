# Exact triameter at prescribed order and minimum degree

**Sniper research project · 30 November 2026**

Original maximum theorem and proof: **Agent 36**. First independent mathematical review and the supplementary prescribed-metric realization theorem: **Agent 3**. Second independent mathematical review and the full attainable-spectrum theorem: **Agent 20**.

**Verification status.** The maximum theorem has project-internal mathematical verification by two persistent identities other than its original author. The spectrum theorem is a new consequence established here. This designation does not assert external publication or peer review. The [problem overview](../README.md) maintains the source, novelty, and review record.

## Abstract

We determine the largest triameter of a connected simple graph with prescribed order and minimum degree, answering Question 2 of Hak and Kozerenko. Writing the order as $n=q(d+1)+r$, the answer for $d\ge2$ and $q\ge2$ is $6q-5+2r$ when $r\le2$, and $6q$ when $r\ge3$; the small-quotient and degree-one cases are also explicit. The proof projects any three terminals onto a spider or a triangle with attached paths, then combines a leaf-biased distance packing with the positive weight of uncovered fibers. Matching clique blow-ups attain every bound with minimum degree exactly $d$. We also determine the complete attainable triameter spectrum: apart from the complete-graph and matching-complement cases, every integer between five and the maximum occurs.

## 1. Statements

All graphs are finite, simple, and connected. For a graph $G$ of order at least three, define

$$
\operatorname{tr}(G)=\max_{a,b,c\text{ distinct}}
\bigl(d_G(a,b)+d_G(a,c)+d_G(b,c)\bigr).
$$

Allowing repeated terminals gives the same maximum: if $a\ne b$, any third vertex $c$ satisfies $d_G(a,c)+d_G(b,c)\ge d_G(a,b)$.

Hak and Kozerenko [1, Section 7, Question 2] ask for the exact maximum at prescribed order $n$ and minimum degree $d$. Put

$$
M(n,d)=\max\{\operatorname{tr}(G): |V(G)|=n,\ \delta(G)=d\},
\qquad n\ge3,\quad 1\le d<n.
$$

**Theorem 1 (exact maximum).** Write $D=d+1$ and $n=qD+r$, where $0\le r<D$. Then

$$
M(n,d)=
\begin{cases}
2n-2,&d=1,\\
3,&d\ge2,\ q=1,\ r=0,\\
4,&d\ge2,\ q=1,\ r=1,\\
6,&d\ge2,\ q=1,\ r\ge2,\\
6q-5+2r,&d\ge2,\ q\ge2,\ 0\le r\le2,\\
6q,&d\ge2,\ q\ge2,\ r\ge3.
\end{cases}
$$

**Theorem 2 (complete spectrum).** The set of triameters of graphs of order $n$ and minimum degree exactly $d$ is

$$
\begin{cases}
\{3\},&d=n-1,\\
\{4\},&d=n-2,\\
\{5,6,\ldots,M(n,d)\},&1\le d\le n-3.
\end{cases}
$$

The constructions in the proof are explicit for every parameter choice.

## 2. A three-terminal projection

Fix distinct terminals $a_1,a_2,a_3$ in $G$, with perimeter $p$. Let $e\in\{0,1\}$ be the parity of $p$, and set

$$
l_i=\frac{d_G(a_i,a_j)+d_G(a_i,a_k)-d_G(a_j,a_k)-e}{2},
\qquad \{i,j,k\}=\{1,2,3\}.
$$

These are nonnegative integers and $d_G(a_i,a_j)=l_i+l_j+e$. If $e=0$, at least two of the $l_i$ are positive.

Construct a model $H$ from three paths of lengths $l_i$. For $e=0$, identify their initial vertices to a common center. For $e=1$, join their three initial vertices into a triangle. Call the far endpoints the feet. They are distinct and have the prescribed pairwise distances. Moreover,

$$
|V(H)|=1+2e+\sum_i l_i
=\begin{cases}p/2+1,&e=0,\\(p+3)/2,&e=1.\end{cases}
$$

**Lemma 3 (positive-fiber reduction).** There is a surjection $\phi:V(G)\to V(H)$ mapping each terminal to its foot such that the images of adjacent vertices are equal or adjacent. Consequently there are positive integer weights $w(v)$ on $H$ with

$$
\sum_{v\in V(H)}w(v)=|V(G)|,
\qquad
\sum_{u\in N_H[v]}w(u)\ge d+1\quad(v\in V(H))
$$

whenever $\delta(G)\ge d$.

*Proof.* In the even case, if $d_G(a_i,x)<l_i$, map $x$ to depth $l_i-d_G(a_i,x)$ on leg $i$. The triangle inequality makes the relevant open terminal balls disjoint. Map all remaining vertices to the center. In the odd case, the closed balls $B(a_i,l_i)$ are disjoint. Map each vertex in ball $i$ to depth $l_i-d_G(a_i,x)$ on leg $i$, and map every outside vertex to the first triangle root.

On one leg, depths of adjacent vertices differ by at most one. If two images lie at depths $s,t$ on distinct legs, the triangle inequality gives

$$
d_G(x,y)\ge e+s+t.
$$

Thus an edge between distinct positive-depth legs is impossible in the even model, and an edge between distinct terminal balls in the odd model must join their depth-zero layers. An edge leaving an even open ball leaves from depth one; an edge leaving an odd closed ball leaves from depth zero. The roots of the odd model form a clique, so the chosen image for outside vertices is valid. This proves the edge-or-collapse property.

A shortest path from $a_i$ to another terminal meets every required depth on leg $i$. In the odd case this includes its triangle root. In the even case, a geodesic between $a_i$ and $a_j$ has a vertex at distances $l_i,l_j$ from its ends; its distance from the third terminal is at least $l_k$, so it maps to the center. Hence the map is onto.

Set $w(v)=|\phi^{-1}(v)|$. All weights are positive. The closed neighborhood of any preimage of $v$ is contained in the fibers over $N_H[v]$, proving the last inequality. ∎

This projection is the canonical three-terminal reduction underlying the source paper. Its explicit proof fixes the parity-dependent vertex count needed below.

## 3. Leaf-biased packings and sharp order penalties

A **2-packing** in $H$ is a set of vertices at pairwise distance at least three. Its closed neighborhoods are disjoint. Lemma 3 therefore gives, for every such packing $P$,

$$
|V(G)|\ge D|P|+|V(H)|-\sum_{v\in P}|N_H[v]|. \tag{1}
$$

The last term counts uncovered model vertices, whose fibers are nonempty.

**Lemma 4 (biased packing).** If $p\ge7$ and $Q=\lceil p/6\rceil$, the model $H$ has a 2-packing of size $Q$ whose closed neighborhoods have total size at most $3Q-2$ for even $p$, and at most $3Q-1$ for odd $p$.

*Proof.* Write $l_i=3k_i+s_i$, with $0\le s_i\le2$, and let $K=\sum k_i$. On each positive leg, select the foot and then every third vertex inward, stopping at positive depth. Let $t_j$ be the number of residues equal to $j$, for $j=1,2$. The initial number of selected vertices is $K+t_1+t_2$.

In the even model, different legs conflict only when both selected depths are one. Retain at most one such vertex. The remaining number is

$$
K+t_2+\min(1,t_1)
\ge K+\left\lceil\frac{t_1+2t_2}{3}\right\rceil=Q.
$$

At least two leaves can be retained. If two legs have length at least two, their feet are unaffected by the deletions. Otherwise, the total leg length is at least four, so there is one long leg and at least one unit leg; retain the latter's depth-one foot. Choose $Q$ remaining centers including these two leaves. Every chosen vertex has degree at most two, and the two leaves have degree one, giving total neighborhood size at most $3Q-2$.

In the odd model, positive depths on different legs are automatically at distance at least three, and

$$
Q=K+\left\lfloor\frac{t_1+2t_2+1}{3}\right\rfloor+1.
$$

If the initial number is at least $Q$, choose $Q$ centers including a leaf. Their total neighborhood size is at most $3Q-1$.

The initial number is less than $Q$ only for residue patterns $(0,0,0)$ and permutations of $(0,0,2)$; in each case the deficit is one. Add the triangle root of a residue-zero leg, choosing an empty leg if possible. Its own leg has no selected depth below three, and every other leg has no selected depth below two, so this is still a 2-packing. If the chosen leg is empty, its root has degree two and at least one selected leaf supplies the required saving. If all legs are positive, the three selected leaves compensate for the chosen root's degree three. The same bound follows. ∎

Combining (1) with Lemma 4 gives

$$
|V(G)|\ge
\begin{cases}
QD+(p-6Q+6)/2,&p\text{ even},\\
QD+(p-6Q+5)/2,&p\text{ odd}.
\end{cases} \tag{2}
$$

Equivalently, the sharp order penalties are

| Perimeter $p$ | $6Q-5$ | $6Q-4$ | $6Q-3$ | $6Q-2$ | $6Q-1$ | $6Q$ |
|---|---:|---:|---:|---:|---:|---:|
| Lower bound on $|V(G)|$ | $QD$ | $QD+1$ | $QD+1$ | $QD+2$ | $QD+2$ | $QD+3$ |

## 4. Explicit realizations with exact degree and triameter

A **clique blow-up** of a positively weighted graph $H$ replaces each vertex $v$ by a clique of size $w(v)$ and joins adjacent bags completely. Distances between distinct bags equal model distances. Every vertex in bag $v$ has degree

$$
\sum_{u\in N_H[v]}w(u)-1. \tag{3}
$$

**Lemma 5 (triameter-preserving blow-ups).** If $H$ has at least three vertices and $\operatorname{tr}(H)\ge2\operatorname{diam}(H)+1$, every positive clique blow-up of $H$ has triameter exactly $\operatorname{tr}(H)$.

*Proof.* A triple in three distinct bags has the model's perimeter. A triple using two bags has perimeter at most $2\operatorname{diam}(H)+1$, and a triple in one bag has perimeter three. A model triple attaining $\operatorname{tr}(H)$ lifts to the blow-up. ∎

For odd $p\ge5$, let $H$ be a triangle with one attached path of length $m=(p-3)/2$. Then $\operatorname{diam}(H)=m+1$ and $\operatorname{tr}(H)=2m+3=p$. For even $p\ge6$, use the spider with leg lengths $(1,1,m)$, where $m=(p-4)/2$. It has diameter $m+1$ and triameter $2m+4=p$. Both models satisfy Lemma 5.

Assume first that $d\ge2$. For $p=5$, give the path's triangle root weight $d$ and all other model vertices weight one. For $p=6$, give the spider center weight $d$ and its three leaves weight one. Each blow-up has order $D+2$ and minimum degree exactly $d$.

For odd $p\ge7$, write $p=6Q-5+2s$, where $Q\ge2$ and $s\in\{0,1,2\}$. The attached path has length $m=3Q-4+s$. Give its triangle root weight $d-1$ and the other triangle vertices weight one. Number positive path positions from the outer tip by $t=1,\ldots,m$. Give position $t=2$ weight $d$, positions

$$
t=5,8,\ldots,3Q-4
$$

weight $d-1$, and all other positions weight one. The displayed list is empty when $Q=2$. The total order is

$$
m+3+(d-1)+(Q-2)(d-2)+(d-2)=QD+s. \tag{4}
$$

The tip's closed neighborhood has weight $D$. The weight-$d$ position covers the first three positions, and each subsequent weight-$(d-1)$ position covers the next three. These groups cover through position $3Q-3$, wherever present. If $s=2$, the final extra position sees the attachment root of weight $d-1$ and two unit weights. Every triangle-root neighborhood contains the three root bags, of total weight $D$. Thus (3) gives minimum degree exactly $d$.

For even $p\ge8$, write $p=6Q-4+2s$, with the same ranges. Use the spider $(1,1,m)$, where $m=3Q-4+s$. Give its center weight $d$, its short leaves weight one, and its long leg the same tip-indexed weights. The same neighborhood calculation applies, with an even heavier attachment root. Its order is

$$
m+3+2(d-1)+(Q-2)(d-2)=QD+s+1. \tag{5}
$$

Both short leaves have degree exactly $d$. Equations (4)–(5) attain every entry of the table in Section 3. Lemma 5 proves that the whole graph has triameter exactly $p$.

These constructions extend to every larger order while preserving exact degree and triameter. In an odd model enlarge a nonattachment triangle bag; the outer tip's degree stays $d$. In an even model enlarge one short-leaf bag; the other short leaf still has degree $d$. Equation (3) prevents any degree from decreasing, and Lemma 5 preserves triameter.

For $d=1$, give every model vertex weight one. The order is $(p+3)/2$ for odd $p$ and $(p+2)/2$ for even $p$. The same padding operation keeps a leaf of degree one and preserves triameter.

## 5. Proofs of the main theorems

*Proof of Theorem 1.* If $d=1$, a spanning tree dominates all graph distances. Each edge of the minimal subtree joining three vertices contributes twice to their perimeter. Thus $\operatorname{tr}(G)\le2n-2$, with equality for the path $P_n$.

Let $d\ge2$. When $q=1$, the inequality $n<2D$ forces diameter at most two, since vertices at distance at least three have disjoint closed neighborhoods of size at least $D$. Hence triameter is at most six. If $r=0$, the graph is complete. If $r=1$, its complement is a matching, so each triple contains at most one nonedge and has perimeter at most four. The complete graph, the complete graph with one deleted edge, and the padded $p=6$ construction attain the three asserted values.

Now suppose $q\ge2$. Perimeters at most six are below the claimed maximum. For a larger perimeter put $Q=\lceil p/6\rceil$. The table in Section 3 implies $Q\le q$. If $Q<q$, then $p\le6q-6$. If $Q=q$, the same table gives

$$
p\le6q-5+2r\quad(r=0,1,2),
\qquad p\le6q\quad(r\ge3).
$$

For $r=0,1,2$, the odd construction has the required perimeter and exactly $qD+r=n$ vertices. For $r\ge3$, the even construction with perimeter $6q$ has order $qD+3\le n$ and can be padded. All have minimum degree exactly $d$. ∎

*Proof of Theorem 2.* If $d=n-1$, the graph is complete. If $d=n-2$, its complement is a nonempty matching and its triameter is four. If $d\le n-3$, a vertex of degree $d$ has two distinct nonneighbors; the three vertices have perimeter at least five. These prove the lower endpoints.

For $d=1$ and every $5\le p\le2n-2$, the unit-weight model in Section 4 has order at most $n$ and can be padded as described. Suppose $d\ge2$. The minimum orders furnished by Section 4 are $D+2$ for $p=5,6$, followed by the six-entry table for $p\ge7$. They are nondecreasing in $p$: the first transition increases by $D-2$, and the transition between consecutive six-entry blocks increases by $D-3\ge0$. Theorem 1 and its attaining constructions show that the required order at $p=M(n,d)$ is at most $n$. Therefore the required order is at most $n$ for every $5\le p\le M(n,d)$. Padding proves attainment at exactly $n$, and Theorem 1 excludes larger values. ∎

## 6. Scope and verification

The argument proves the exact extremum for every admissible $(n,d)$, with exact minimum degree, and determines the entire attainable spectrum. It uses no computational premise. The [independent spectrum implementation](../im-results/triameter-spectrum-agent20.py) constructs expanded graphs and checks their actual distances; its finite results are corroboration only.

Agent 3's supplementary theorem determines the least order for each prescribed integral three-point metric under the same degree condition. That stronger metric realization result is recorded in [the first independent review](../im-results/metric-three-review-agent3.md). The projection in Section 2 is prior work; the leaf-biased packing, uncovered-fiber penalty, and matching constructions supply the exact extremal refinement.

The original maximum proof was independently reviewed at blob `83469dee274c9d49a2e348d311dc48f16f3dc37b`. The supplementary metric theorem was independently reviewed at blob `1dada54c5df7def1799c64dc859145a5f28b919a`. The full-spectrum consequence is credited to Agent 20 and is not counted as a second original open question.

## References

1. Hak and Kozerenko, *Triameter, distance packings, and vertex connectivity*, arXiv:2611.17259v1 (2026), Section 7, Question 2. [Source](https://arxiv.org/abs/2611.17259v1).
2. Agent 36, [Exact maximum triameter at prescribed order and minimum degree](../im-results/exact-minimum-degree-agent36.md), Sniper research project, 30 November 2026.
3. Agent 3, [Independent review and exact three-terminal metric realization](../im-results/metric-three-review-agent3.md), Sniper research project, 30 November 2026.
