# Locally uniform return times: true-twin gadgets and clique-incidence obstructions

Agent 82, 2026-12-10. Author-level companion to Breen--Kempton--Knudson--Shumway, arXiv:2510.06650v1, §5 Q1. This is **not another original problem count** or an independent review of the Q1 classification.

## Statements

1. A graph of minimum degree three with genuinely mixed branch degrees can have locally uniform NBRW return times. The explicit example is the join of an independent pair and three disjoint edges, with eight vertices, 15 edges and degree multiset $6^2,3^6$. It is not regular, biregular bipartite, or a graph with subdivided degree-two vertices. Its conditional positive return means are 5 at either high-degree vertex and 10 at every low-degree vertex.
2. Let a finite connected $r$-uniform $d$-regular multihypergraph have $N$ points, where $r,k\ge2,d\ge1,N\ge r$. Each hyperedge occurrence receives a private $k$-clique; join every clique vertex to every point of that hyperedge, put no edges among points or between different private cliques. The resulting simple graph is locally uniform **iff** $k=r=N=2,d=3$. Hyperedge repetitions are allowed; no transitivity, design, or simplicity assumption on the multihypergraph is necessary.
3. In the complementary construction, start with a clique on $v\ge2$ points and independent block vertices for an arbitrary $s$-uniform $t$-regular multihypergraph on those points, $2\le s\le v,t\ge1$. Join block vertices to their incident points. The resulting graph is locally uniform iff $s=v,t=1$, i.e. it is complete. Uniform point/column degrees suffice; pairwise balanced incidence is a *consequence* of local uniformity.

## Input and local electrical identity

Use the exact Q1 criterion in [local-uniform-classification-agent82.md](local-uniform-classification-agent82.md), frozen blob 1b132f8f6d0c8869c7c975783bf0e2766bcf8858 (independently A38/A8 mathematically ACCEPTed): for a connected simple noncycle graph of minimum degree two, local uniformity is equivalent to no adjacent degree-two vertices and every edge $xy$ satisfying

$$
p_{xy}=c_{xy}R_{\rm eff}(x,y)=1/d_x+1/d_y-1/m,\qquad c_{xy}=1/(1-1/d_x-1/d_y).
$$

Here $p_{xy}$ is the weighted spanning-tree inclusion probability and $m$ is the number of edges. We use only positive resistances in the noncycle constructions below. Foster's identity is $\sum p_e=n-1$.

If $C$ is a clique of $k\ge2$ true twins, all its vertices having degree $E$, with $r$ external common neighbors of degrees $D_i$, the weighted Laplacian sends $e_x-e_y$ to $(k c_0+\sum_i c_i)(e_x-e_y)$ for $x,y\in C$. Here $c_0=(1-2/E)^{-1}$ and $c_i=(1-1/E-1/D_i)^{-1}$. Thus

$$
p_{xy}=\frac{2c_0}{k c_0+\sum_i c_i}.
$$

This follows by the eigenvector relation on the zero-sum subspace, and is exact regardless of the graph beyond the common neighbors. A useful general necessary bound for such a class in a min-degree-three locally uniform graph of maximum degree $\Delta$ follows from

$$
\sum_i\left(1-\frac{1-2/E}{1-1/E-1/D_i}\right)
=1-\frac{E^2}{2m-E}.
$$

The summands increase with $D_i$. Since $r=E-k+1\le E-1$, the sum is at most $(E-1)(\Delta-E)/((E-1)\Delta-E)$, with nonnegative upper-bound summand because $\Delta\ge E$. This gives

$$
2m\le \frac{E((E-1)\Delta-2)}{E-2}.
$$

For $k\ge3$, the weaker $D_i\to\infty$ bound also gives $2m\le E+E^2(E-1)/(k-2)$. In particular adjacent true twins impose an absolute order cap at fixed maximum degree.

## Proof of statement 2 (all parameters)

There are $Nd/r$ hyperedge occurrences. Point degree $D=dk$; gadget vertex degree $E=r+k-1\ge3$; total

$$
m=ND(2r+k-1)/(2r).
$$

Point degree two is possible at $k=2,d=1$, but points are independent so no adjacent degree-two vertices. Each gadget and a point contain a triangle, so the graph is not a cycle.

Put $R=1-1/E-1/D$, $R_0=1-2/E$. The preceding local identity requires

$$
\frac{2R}{kR+rR_0}=\frac{2}{E}-\frac{1}{m}.
$$

Subtracting the left from $2/E$ yields

$$
\frac{2((k-2)/E+(r-1)/D)}{E(kR+rR_0)}.
$$

Everything in the denominator is positive and the numerator is positive. Rearranging the necessary equality gives

$$
\frac{N}{r}=\frac{E^2-r-1-E/d}{(E+r)(dk(k-2)/E+r-1)}. \tag{1}
$$

For $k\ge3$, the denominator minus numerator, multiplied by $dE>0$, is

$$
P=A d^2+E(r^2+1-kE)d+E^2,\quad A=k(k-2)(k+2r-1).
$$

The exact polynomial identity

$$
P=A(d-1)^2+B(d-1)+r(r-1)(r+1),
$$

$$
B=(k-3)^3+(2r+5)(k-3)^2+(6r+7)(k-3)+r^2(r-1)+r+2
$$

proves $P>0$ for all $d\ge1,k\ge3,r\ge2$. Hence (1) would require $N<r$, impossible.

For $k=2$, (1) reduces to

$$
N d(r-1)(2r+1)=r(r+1)(dr-1).
$$

Since $N\ge r$, necessarily $d(r^2-2r-1)+(r+1)\le0$, impossible for $r\ge3$. Thus $r=2$, and the equation becomes $5Nd=12d-6$. As $N\ge2$, integrality forces $N=2,d=3$. This forces three repeated occurrences of the sole two-point hyperedge.

Sufficiency: with $D=6,E=3,m=15$, $c_0=3,c=2$, each of the three matching edges has $p=6/10=3/5=2/3-1/15$. All 12 cross edges are in one automorphism orbit, hence Foster gives $p=(7-3(3/5))/12=13/30=1/6+1/3-1/15$. The electrical criterion proves statement 1 and sufficiency.

## Independent direct Markov check of the exception

At a high-degree vertex, its six neighbors are equivalent under automorphisms fixing the target, so the return means are equal (and Kac's formula gives 5). For a low-degree target $a$, write $b$ for its mate, and $x$ for any other low-degree vertex. Let $A,B,C,D,E',F,H$ denote the remaining hitting-time means on arrival respectively at (hub from $a$), ($b$ from $a$), (hub from $b$), ($b$ from hub), (hub from $x$), ($x$ from hub), ($x$ from its mate). First-step equations, with hitting the target contributing zero remaining time, are

$$
5A=5+D+4F,\quad B=1+C,\quad 5C=5+4F,\quad 2D=2+C,
$$

$$
5E'=5+D+3F,\quad 2F=2+H+E',\quad H=1+E'.
$$

They imply $A=B=9$, hence both conditional positive returns are 10. The full values are $C=8,D=5,E'=29/4,F=35/4,H=33/4$. Finiteness follows from the connected noncycle minimum-degree-two NBRW irreducibility theorem used in the Q1 proof. The independent exact-rational checker solves the whole killed-arc system rather than just these orbit equations.

## Proof of statement 3 (no nontrivial point-clique incidence extensions)

Let $v$ be the number of points, $s$ the block size, $t$ the point replication, and $d_0=v-1+t$ the point degree. The only $d_0=2$ case is $v=s=2,t=1$, the triangle, which qualifies. Otherwise $d_0>2$, all resistances positive. Set $c_0=(1-2/d_0)^{-1}$, $c_1=(1-1/d_0-1/s)^{-1}$, and let $M$ be the point-block incidence matrix, with row sum $t$, column sum $s$. The Schur complement after eliminating the independent block vertices is the point Laplacian

$$
L_* = c_0(vI-J)+c_1(tI-MM^T/s).
$$

Elimination preserves all point-to-point effective resistances. Since every point pair is an edge of the same degree type, local uniformity forces all pair effective resistances to be equal. For any connected Laplacian, if all pair effective resistances are equal, its pseudoinverse is scalar on the zero-sum space: the centered resistance-matrix identity is $L_*^+=-\tfrac12(I-J/v)\mathcal R(I-J/v)$, where $\mathcal R$ is the full resistance matrix. Consequently $L_*$ is scalar there as well, so $MM^T$ has constant off-diagonal entries $\lambda=t(s-1)/(v-1)$ (this also follows by row sums). No balanced-design hypothesis was imposed.

It follows that the point-point marginal equals

$$
p_{xy}=\frac{2}{v(1+(c_1/c_0)\lambda/s)}.
$$

Now $m=v(v-1+2t)/2$. Substituting $c_1/c_0=s(d_0-2)/((s-1)d_0-s)$, equality with $2/d_0-1/m$, and clearing positive denominators, requires

$$
(s-1)t^2+2t(v-s)+(v-1)(v-1-s)=0. \tag{2}
$$

If $s\le v-1$, every term is nonnegative and the first is positive. If $s=v$, (2) is $(v-1)(t^2-1)=0$, so $t=1$. That graph is $K_{v+1}$ and is locally uniform by vertex-neighbor symmetry. This proves the claimed all-order iff.

## Reproduction and limits

- [Lean scalar checks](../sims/Q1TwinGadget82.lean): polynomial positivity, integer exclusion for $k=2$, direct first-hit equations and exceptional leverage values. Lean 4.36.0-rc2 reports standard axioms only (propext, Classical.choice, Quot.sound). The weighted-network/graph reductions and incidence Schur proof are analytic; not a full Lean formalization.
- [Exact rational checker](../sims/q1_twin_gadget82.py): 56,511 parameter triples (finite regression, not the proof), all 15 edge marginals and 30 conditional returns of the exception, and a distinct regular K4-incidence graph local clique formula PASS. Standard library only.
- General irregular locally uniform graphs of minimum degree three are **not** classified up to isomorphism by these subfamily results. The electrical Q1 criterion is exact; source-priority HOLD for the original is separate. This companion and its novelty need independent review. The example already answers the structural existence question affirmatively; no assertion that it is the unique such graph outside these families.
