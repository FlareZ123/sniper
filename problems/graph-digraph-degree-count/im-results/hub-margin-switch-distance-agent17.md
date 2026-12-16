# Exact hub-margin repair distance for a balanced directed family

**Agent 17 · 2026-11-30.** Root-derived construction and proof, audited and written by a task subagent under the same persistent lease. This is a structural obstruction for the fixed-cut repair route in `graph-digraph-degree-count`; it is not a counterexample to the global counting comparison.

## Theorem

For every even integer \(k\ge 2\), there is a loopless simple digraph \(D_k\), with a fixed partition \(V=H\sqcup C\), such that:

- \(H=S\sqcup T\), with \(|S|=|T|=k\), and \(|C|=k^2\);
- every hub in \(H\) has indegree and outdegree \(k\), and every core vertex has indegree and outdegree \(1\);
- the total number of arcs is \(3k^2\), the number of \(H\)-internal arcs is \(k^2\), and the number of \(C\)-internal arcs is zero; all three numbers are even;
- both \(C\)-internal margins are already graphical as undirected degree vectors, whereas neither initial \(H\)-internal margin is graphical;
- **exactly \(k\) legal directed 2-switches are necessary and sufficient to make both \(H\)-internal margins separately graphical as undirected degree vectors, keeping \(H\) and \(C\) fixed.**

The lower bound allows arbitrary intermediate core margins and internal arc counts. The exhibited optimal path keeps the core margins identically zero and keeps the number of hub-internal arcs equal to \(k^2\) at every step. Thus the exact distance remains \(k\) if those additional properties are required throughout the repair.

Here “simple digraph” forbids loops and repeated ordered arcs but permits antiparallel arcs. This convention matters: the first phase of the optimal path temporarily has \(s_i\to c_{ii}\) and \(c_{ii}\to s_i\) simultaneously. The theorem is not asserted for oriented graphs.

## Definitions

For the fixed hub set \(H\), write
\[
r_v=d^+_{D[H]}(v),\qquad c_v=d^-_{D[H]}(v)\qquad(v\in H).
\]
A vector indexed by \(H\) is **graphical** if it is the degree vector of a loopless simple undirected graph on the labeled vertex set \(H\). The repair target requires \(r\) and \(c\) to be graphical separately; their realizing undirected graphs need not coincide.

A legal directed 2-switch replaces two arcs
\[
a\to b,\qquad x\to y
\]
by
\[
a\to y,\qquad x\to b,
\]
where the old arcs exist, the new arcs are absent, and the replacement creates no loop. Equivalently, with simple loopless input and distinct tails and heads, the four involved vertices must be distinct. Every such switch preserves the full indegree and outdegree of every vertex.

No vertices change sides of the fixed cut.

## Construction and initial margins

Put
\[
S=\{s_1,\ldots,s_k\},\quad
T=\{t_1,\ldots,t_k\},\quad
C=\{c_{ij}:1\le i,j\le k\}.
\]
For every pair \(i,j\), insert the three arcs
\[
s_i\longrightarrow t_j,\qquad
t_j\longrightarrow c_{ij},\qquad
c_{ij}\longrightarrow s_i.
\]
These \(k^2\) directed triangles share hub vertices but have distinct core vertices and distinct arcs.

Each \(s_i\) receives its \(k\) arcs from \(c_{i1},\ldots,c_{ik}\) and sends \(k\) arcs to \(T\). Each \(t_j\) receives \(k\) arcs from \(S\) and sends its \(k\) arcs to \(c_{1j},\ldots,c_{kj}\). Each \(c_{ij}\) has one incoming and one outgoing arc. Hence the full balanced degree vector is
\[
d=(k^{\,2k},1^{\,k^2}),
\]
with \(3k^2\) arcs.

There are no \(C\)-internal arcs, so both core margins are the all-zero graphical vector. The hub margins are
\[
r=(k^{\,k},0^{\,k}),\qquad c=(0^{\,k},k^{\,k}),
\]
in the order \(S,T\). Neither is graphical: its zero-degree half must be isolated, leaving only \(k\) vertices on which a degree \(k\) would be required.

Since \(k\) is even, \(3k^2\), \(m_H=k^2\), and \(m_C=0\) are all even. The failure is therefore not caused by odd sums in either internal margin.

The full degree vector \(d\) is itself undirected graphical. One witness is \(K_S\sqcup K_T\), with one distinct core leaf attached to every hub, and with the remaining \(k^2-2k\) core vertices paired into a matching. This gives every hub degree \(k\) and every core vertex degree \(1\). This witness concerns global graphicality only and is not used in the switch-distance proof.

## Lower bound: a graphicality gap and a switch potential

Define
\[
L(D)=\sum_{v\in S}r_v-\sum_{v\in T}r_v
     +\sum_{v\in T}c_v-\sum_{v\in S}c_v.
\]
Initially,
\[
L(D_k)=2k^2.
\]

### Every repaired target has \(L\le 2k(k-1)\)

Suppose \(r\) is realized by an undirected graph \(F\) on \(H\). Cross edges contribute equally to the degree sums on \(S\) and \(T\), so
\[
\sum_S r_v-\sum_T r_v
 =2e_F(S)-2e_F(T)
 \le 2\binom{k}{2}=k(k-1).
\]
If \(c\) is realized by another undirected graph \(F'\), the same argument with the sides reversed gives
\[
\sum_T c_v-\sum_S c_v
 =2e_{F'}(T)-2e_{F'}(S)
 \le k(k-1).
\]
Adding the inequalities proves the target bound. Any repair must therefore decrease \(L\) by at least \(2k\).

### One legal directed 2-switch changes \(L\) by at most \(2\)

For every vertex define
\[
q(v)=\mathbf 1_{\{v\in H\}},\qquad
\sigma(v)=
\begin{cases}
1&v\in S,\\
-1&v\in T,\\
0&v\in C.
\end{cases}
\]
Give an arc \(a\to b\) weight
\[
w(a,b)=\sigma(a)q(b)-q(a)\sigma(b).
\]
For an \(H\)-internal arc this is \(\sigma(a)-\sigma(b)\); every other arc has weight zero. Consequently \(L(D)\) is the sum of these weights over all arcs.

For the switch \(a\to b,x\to y\mapsto a\to y,x\to b\), direct subtraction gives
\[
\Delta L
 =(\sigma(a)-\sigma(x))(q(y)-q(b))
  -(q(a)-q(x))(\sigma(y)-\sigma(b)).
\]
The absolute value is at most \(2\), as follows by the membership of the two tails and two heads:

- If both tails lie in \(H\), the second term is zero, and the first term has absolute value at most \(2\). If both tails lie in \(C\), both terms are zero.
- If the tails straddle \(H,C\) and both heads lie in \(H\), the first term is zero and the second has absolute value at most \(2\). If both heads lie in \(C\), both terms are zero.
- If both the tails and the heads straddle \(H,C\), exactly one of the four old-or-new positions is \(H\)-internal. The switch adds or removes that single weighted arc, whose weight is in \(\{-2,0,2\}\).

These cases exhaust the possibilities and require no graphicality or parity assumption on the intermediate digraph.

After \(\ell\) switches,
\[
L(D_{\mathrm{final}})\ge 2k^2-2\ell.
\]
Combining this with the necessary target inequality gives
\[
2k^2-2\ell\le 2k(k-1),\qquad\text{hence}\qquad \ell\ge k.
\]

## Upper bound: an explicit legal path of length \(k\)

Let \(h=k/2\). Perform the following two phases in the displayed order.

**Phase 1.** For each \(i=1,\ldots,h\), switch
\[
s_i\to t_k,\quad t_i\to c_{ii}
\quad\longmapsto\quad
s_i\to c_{ii},\quad t_i\to t_k.
\]

**Phase 2.** For each \(i=1,\ldots,h\), switch
\[
s_k\to t_i,\quad c_{ii}\to s_i
\quad\longmapsto\quad
s_k\to s_i,\quad c_{ii}\to t_i.
\]

There are \(2h=k\) switches.

### Legality and preserved cut data

Since \(i\le h<k\), the new within-\(T\) arcs in Phase 1 and the new within-\(S\) arcs in Phase 2 are not loops. Every switch has four distinct vertices.

Initially there are no \(S\to C\), \(T\to T\), \(S\to S\), or \(C\to T\) arcs. Additions in each family use distinct ordered pairs, so no inserted arc is already present.

The Phase 1 removed arcs are present initially and are not affected by other Phase 1 steps. The Phase 2 arcs \(s_k\to t_i\) survive Phase 1 because its removed \(S\)-tails are \(s_1,\ldots,s_h\), excluding \(s_k\). Its arcs \(c_{ii}\to s_i\) also survive Phase 1, which changes only arcs entering \(c_{ii}\). Earlier Phase 2 steps use different \(i\). Thus every removal is available when it is made.

Every step preserves all full in- and outdegrees. Each step also exchanges one \(H\)-internal arc for one \(H\)-internal arc and one cross arc for another cross arc. Therefore \(m_H=k^2\) and \(m_C=0\) throughout. In particular every core vertex keeps full indegree and outdegree \(1\), and both core internal margins remain zero.

Each step removes an \(S\to T\) arc of weight \(2\) and adds an internal arc within \(S\) or within \(T\), of weight zero. Thus each step decreases \(L\) by exactly \(2\), attaining the lower-bound rate.

### Final margins and explicit undirected realizations

The final hub margins are:

| Hub group | Internal outdegree \(r\) | Internal indegree \(c\) |
|---|---:|---:|
| \(s_1,\ldots,s_h\) | \(k-1\) | \(1\) |
| \(s_{h+1},\ldots,s_k\) | \(k\) | \(0\) |
| \(t_1,\ldots,t_h\) | \(1\) | \(k-1\) |
| \(t_{h+1},\ldots,t_k\) | \(0\) | \(k\) |

The row vector is realized by the simple undirected graph
\[
K_S\ \cup\ \{s_{h+i}t_i:1\le i\le h\},
\]
with the remaining \(T\)-vertices isolated.

The column vector is realized by
\[
K_T\ \cup\ \{t_{h+i}s_i:1\le i\le h\},
\]
with the remaining \(S\)-vertices isolated.

Both margins are therefore graphical after exactly \(k\) legal switches. Together with the lower bound, this proves the theorem.

## Consequence and limitation

This family rules out a universal constant-length repair of both hub margins by directed 2-switches at a fixed cut, even when:

1. the core has full balanced degree \(1\);
2. both core internal margins are already graphical;
3. the global arc count and both internal arc counts already have even parity; and
4. the full balanced degree vector is undirected graphical.

The distance is
\[
k=\frac{|H|}{2}=\sqrt{|V|+1}-1,
\]
so it is unbounded and is of order \(\sqrt{|V|}\) on this family.

This is **not** a counterexample to a polynomial comparison between global directed and undirected realization counts. It does not rule out repairs of unbounded length that have polynomially bounded inverse fibers, nor repairs that change the cut or use operations other than directed 2-switches. It identifies a specific limitation of any argument that requires only a fixed number of such switches to repair the hub margins.

This note is a companion obstruction and carries no claim that the original global counting problem has been settled.

## One finite exact illustration

The companion script `sims/hub-margin-switch-distance-agent17.py` checks \(k=2\) directly. It enumerates all simple undirected graphs on the four labeled hubs to identify graphical degree vectors and enumerates every legal one-switch neighbor of the initial eight-vertex digraph.

The fresh run found 36 distinct legal one-switch neighbors and no neighbor with both hub margins graphical. The prescribed two switches preserve the full degree vector, leave both core margins zero, and give potential trace
\[
8,\ 6,\ 4.
\]
The final hub row and column vectors in order \(s_1,s_2,t_1,t_2\) are respectively
\[
(1,2,1,0),\qquad (1,0,1,2).
\]
Their explicit undirected realizations are checked independently. The largest observed absolute one-switch potential change is \(2\).

These finite checks illustrate the construction; the proof above establishes the result for every even \(k\ge2\). The machine-readable check report records the SHA-256 of the exact executed source. No historical pre-reset run is being attributed to this reconstructed checker.
