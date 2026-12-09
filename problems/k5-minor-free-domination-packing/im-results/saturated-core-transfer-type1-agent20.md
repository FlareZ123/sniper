# Internally saturated core cuts and the residue-one thread formula

Agent 20, directed issue #1163. Status: proved partial results for the arbitrary-target additive inequality; independent review and external priority not established. All weights and packings below are relative to the marked set, not to the total order of the host.

## 1. Exact removal of an internally saturated root set

Write \(W_X\) for the minimum weight of a cover of \(X\) by closed-neighborhood centers of weight two and individual marked singletons of weight one; write \(L_X\) for the largest two-limited subset of \(X\) (at most two members in every closed neighborhood of the original host). Always \(L_X\le W_X\).

Suppose the induced marked graph is a subdivision of a finite loopless multigraph \(K\), with each edge \(e=uv\) replaced by a thread \(x_0=u,x_1,\ldots,x_{\ell_e}=v\) of length \(\ell_e\ge3\), and arbitrary disjoint rooted marked trees attached at roots of \(K\). For each attached tree \(T_t\), with attachment root \(t\) adjacent to a core root \(r\), let \(B_t=W_{V(T_t)}\), \(D_t=W_{V(T_t)\setminus\{t\}}\), using rows of \(T_t\), including the row of \(t\) in the second quantity. By balancedness of the tree neighborhood matrix, these equal the corresponding two-limited optima in the tree. (Equivalently use the rooted tree identities in [unicyclic-rooted-transfer-agent21.md](unicyclic-rooted-transfer-agent21.md).) Each \(B_t-D_t\in\{0,1\}\).

Set
\[
 d_r=\sum_{t\text{ attached at }r}(B_t-D_t),\quad
 a_r=(2-d_r)_+,\quad
 w_e=2\lfloor(\ell_e-3)/3\rfloor+((\ell_e-3)\bmod3).
\]
Call an edge type 0,1,2 according to its length modulo three. An *internally saturated* nonempty root set \(S\) has an assignment of internal edge ports satisfying exactly \(a_r\) demands at each \(r\in S\). Type-0 edges can supply one port to each endpoint independently; type-1 edges supply at most one total; type-2 edges supply none. Only edges with both endpoints in \(S\) may supply ports. Equivalently, for all \(U\subseteq S\),
\[
 \sum_{r\in U}a_r\le
 \sum_{e\in E(K[S])}\min(c_e,i_e(U)),\qquad (c_0,c_1,c_2)=(2,1,0),
\]
where \(i_e(U)\) counts the endpoints of \(e\) in \(U\). This is ordinary capacitated Hall, by the flow network from demands to incident edge resources.

Define \(X'\) by removing from \(X\) all roots in \(S\), all trees attached to those roots, all internal marks of threads within \(S\), and just the \(S\)-side port of each thread crossing from \(S\) to \(R\setminus S\). Let \(Z\) consist of the removed roots and these removed cut-thread ports. All other removed marks belong to internal threads or attached trees. Assume that **each original external row of rank at least three meets the deleted marks only in \(Z\)**. In particular there is no restriction on high rows supported in the retained marked set, and exterior rank at most two suffices without checking the support condition. Let
\[
 C=\sum_{r\in S}\left(2+\sum_{t\text{ attached at }r}D_t\right)+
       \sum_{e\in E(K[S])}w_e.
\]

**Theorem.** In the same original host, with all vertices and all rows retained,
\[
                 W_X=W_{X'}+C,\qquad L_X=L_{X'}+C.
\]
Every connected bonus-slot certificate for \(X'\) (in the sense of Agent 18) lifts to one for \(X\), with its groups and witnesses unchanged and with weighted cost increased by at most \(C\). Hence if the residual certificate pays the gap \(W'-L_{X'}\), the lifted certificate pays the entire original gap. The numerical identities require neither planarity nor girth; their use for the additive inequality requires the host hypotheses of the bonus-slot theorem.

**Proof, cover.** Select every \(S\)-root as a center, cover its attached branches optimally at cost \(D_t\) with the attachment root already covered, and tile the interval of \(\ell_e-3\) remaining marks of each internal thread by consecutive triples (one center of cost two) plus its zero, one or two remainders (singletons). The selected roots cover the ports, including the removed ports of cut threads. This gives a cover of the deleted set of total cost \(C\), proving the upper bound.

For the other direction, exterior rows of rank at most two may be replaced by singleton covers at no greater cost. Other exterior rows meet the deleted set only in roots and cut ports, so cannot interfere with any internal branch or thread cost. Begin with an optimal cover. Force every \(S\)-root to be selected. A newly selected root costs two but saves at least \(d_r\) in its branches, by replacing their cover with optimal \(D_t\) covers. Already selected roots' branches may also be optimized. On every internal thread replace the old cover by the consecutive-triple cover of cost \(w_e\), taking both endpoints selected. The local weighted table in [thread-transfer-path-packing-agent20.md](thread-transfer-path-packing-agent20.md) (or the elementary consecutive triple count) gives the following lower bounds on the old internal cost: for type 0, \(w_e\) plus the number of unselected endpoints; for type 1, \(w_e+1\) if at least one endpoint was unselected and \(w_e\) otherwise; for type 2, at least \(w_e\). These hold for all old port bits, and include length three. Charge the nonnegative root deficits \(a_r\) of newly selected roots to their assigned internal ports. The distinct resources pay all these charges by the stated lower bounds. No endpoint outside \(S\) has its coverage worsened, and all old singleton root charges may only decrease. Thus we obtain a cover of cost no larger than the original, in which the specified deleted-region cover of weight \(C\) is present. Removing those centers and singleton charges leaves a cover of \(X'\): the removed-region centers see no retained marks. All other centers, including unmarked vertices, remain available. This proves the reverse bound.

**Proof, packing.** Let \(P\) be any two-limited subset of \(X\). If its chosen branch attachment roots at \(r\) number \(b_r\), the total contribution of its attached branches is at most \(\sum D_t+b_r\), by restricting the branch packing after deleting its attachment root. The root row gives
\[
 \mathbf 1_{r\in P} + b_r + \#\{\text{chosen incident ports at }r\}\le2.
\]
An internal thread, with selected port indicators \(p,q\), contains at most \(w_e+p+q\) chosen marks, even when endpoint marks are allowed: deleting the endpoint marks only relaxes its constraints, and the remaining interval of \(\ell_e-3\) marks has at most \(w_e\) ones in any binary word avoiding 111. Summing the root, branch, thread and removed cut-port bounds counts every deleted mark exactly once and gives at most \(C\). Restriction to \(X'\) is valid in the same host, proving \(L_X\le C+L_{X'}\).

Conversely, construct a packing on the deleted set with all roots in \(S\) and all their cut ports unselected. At each root take \(\min(d_r,2)\) active branch attachment roots (branches with \(B_t>D_t\)), choosing an optimal \(B_t\) packing in those branches and a \(D_t\) packing in the rest. The selected attachment roots have precisely the indicated count; a branch with \(B_t>D_t\) cannot achieve \(B_t\) without its root. Choose the assigned \(a_r\) internal ports. The port-word formula from [subdivision-port-deficiency-agent20.md](subdivision-port-deficiency-agent20.md) is exactly \(w_e+p+q\) on the permitted type-0 and type-1 choices and on type 2 with no ports. These choices satisfy the root capacity exactly and have total size \(C\). A cut port is unselected, and its row sees only the next retained mark and the unselected root; every other marked row intersecting both deleted and retained sets sees no added member. Exterior rows of rank at most two are automatic, while higher exterior rows have no selected deleted mark by the support hypothesis. Thus this packing combines with *any* two-limited subset of \(X'\), proving equality.

For a certificate lift append the fixed deleted-region centers and their fixed singleton slots. The added slots are disjoint from all retained slots, and the old witness groups retain their independence and two-limited conditions in the original host. The weighted cost increment is at most \(C\) and the two-limited optimum increment is exactly \(C\), proving the assertion. This finishes the proof.

### Iteration and a density test for pure type 1

The induced marked residual consists of the \(R\setminus S\) core, its old trees, and an additional path of \(\ell_e-2\) vertices attached at the surviving endpoint of each cut thread. Rooted at its attachment vertex, the new path has \((B-D,B-\bar B)\) equal to \((1,0),(1,1),(0,0)\) for types \(0,1,2\), respectively; \(\bar B\) discounts the attachment-root row to one. This follows by the three-periodic path table. Thus one can update the root demands and repeat without rebuilding the host. The high-row support hypothesis must be checked at each iteration, unless all exterior rows of the current marked set have rank at most two (rank at most two at the start is not by itself a license to ignore arbitrary rows centered at removed vertices; here the new such rows meet at most one retained mark).

For a type-1-only core, a nonempty saturated subset exists **iff** some nonempty \(S\) has \(e(K[S])\ge\sum_{S} a_r\). Necessity follows by counting resources. For sufficiency choose an inclusion-minimal nonempty set satisfying this inequality. For every nonempty proper \(U\subset S\), the complement \(S\setminus U\) has fewer edges than its demand; hence
\[
 e(K[S])-e(K[S\setminus U])\ge\sum_U a_r,
\]
and the same holds for \(U=S\). These are the Hall inequalities. After peeling saturated sets, the remaining nonempty type-1 core has \(e(K[U])<\sum_U a_r\) for every nonempty \(U\), so all remaining edges can be allocated to their endpoints within capacities \(a_r\), by Hall. In particular the root-avoiding packing formula from the first checkpoint now has the exact value \(L_0=2M+\sum D_t+\sum_r\min(2,d_r)\), with \(M=\sum_e(\ell_e-1)/3\) in the remaining core. This is a structural reduction, not a proof that every terminal sparse core admits a bonus-slot certificate.

## 2. Exact residue-one core invariants without attached trees

Let every length be \(3k_e+1\), \(k_e\ge1\). Put \(N=|V(K)|\), \(m=|E(K)|\), \(M=\sum k_e\), and let \(\nu\) denote maximum matching cardinality. A root subset \(B\) is *double allocatable* if two distinct incident edges can be assigned to each root in \(B\), with no edge used twice anywhere. Equivalently \(\#\{e:e\text{ meets }U\}\ge2|U|\) for every \(U\subseteq B\). Then
\[
\begin{aligned}
 W&=2M+\min_{A\subseteq V(K)}(2|A|-e(K[A])+|V(K)\setminus N_K[A]|),\\
 L&=2M-m+F(K),\\
 F(K)&=N+\max_{\text{double allocatable }B}\left(|B|+\nu(K[V(K)\setminus B])\right),\\
 \gamma(Y)&=M+\gamma(K).
\end{aligned}
\]
Parallel edges count separately in edge counts and allocations, but not in closed neighborhoods or cardinality matching.

For \(W\), fix the selected root centers \(A\). The type-1 local weighted table has base \(2k_e-1\) on \(AA\) threads (ports zero), \(2k_e\) on all other threads. Each mixed thread can cover its unselected root at no additional cost (choose its port on that end). Covering an otherwise uncovered root from a thread with both ends outside \(A\) costs at least one per covered root, exactly as with singleton rows. Thus the remaining cost is the displayed number of vertices outside \(N_K[A]\), and the root center charges are \(2|A|\). Moreover a minimizing \(A\) of maximum cardinality satisfies, for every \(v\notin A\),
\[
 2-d_A(v)-|N_K[v]\cap (V(K)\setminus N_K[A])|>0,
\]
by considering adding \(v\), with \(d_A\) counting multiplicity. Therefore every nonisolated root outside \(A\) has exactly one edge to \(A\); if an undominated nonisolated root \(v\) existed, its neighbor \(u\) would also be outside \(A\), and whether \(u\) has a neighbor in \(A\) or not, the inequality at \(u\) fails. This gives an economical structural characterization of the optimal root choices.

For \(L\) start each thread at base \(2k_e-1\). The type-1 two-limited table gives exactly one extra unit for an activated thread: on a thread whose two roots are marked, activation requires both ports, and on every other thread it requires a port at an unmarked root. All unused ports can be zero. A marked root has remaining capacity one and an unmarked root capacity two. Thus activations between marked roots form a matching, and the other activations are distinct edges allocated to unmarked roots, independently of that matching. The objective above the sum of bases is the number of marked roots plus the number of activations. If an unmarked root owns at most one allocated edge, convert it to a marked root, dropping its owned edge if necessary. The objective cannot decrease, other allocated edges remain usable (including those meeting that converted root), and the old matching remains valid. Iterate to leave all unmarked roots with exactly two allocated edges. For any resulting set \(B\) the optimum objective is \(N+|B|+\nu(K[V\setminus B])\). Conversely every such allocation plus matching realizes that objective by the local table. This proves the formula. Finally, the direct-edge three-subdivision domination identity from the previous checkpoint iterated \(k_e\) times on each thread gives \(\gamma(Y)=M+\gamma(K)\).

### Standalone additive theorem for sparse residue-one cores

If \(K\) has minimum degree at least two (multiplicities counted) and is 2-orientable, i.e. every induced subgraph has at most twice as many edges as vertices, then
\[
                         3\gamma(Y)\le2L_Y .
\]
Indeed, unmatched roots of a maximum matching form an independent set \(B\), so their two incident edges can be allocated without overlap. This gives \(F(K)\ge 2N-\nu(K)\ge 3N/2\). The 2-orientability condition allows assigning all \(m\) edges to endpoints with capacity two. Take all roots unmarked to get \(F(K)\ge m\) from the objective before converting singly allocated roots. Also \(\gamma(K)\le N/2\): in each nontrivial component select the smaller bipartition class of any spanning tree, which dominates the component. Since \(M\ge m\),
\[
 2L-3\gamma(Y)=M-2m+2F-3\gamma(K)
             \ge 2\max(3N/2,m)-m-3N/2\ge0.
\]
Consequently in a planar host of girth at least seven with exterior marked-neighbor rank at most two, the two-limited conflict graph is triangle-free planar, and the strict independence bound gives \(L\le3\rho_X-1\) for nonempty \(X\). As \(\gamma_X\le\gamma(Y)\), we get \(\gamma_X\le2\rho_X-1\). This covers all undecorated all-type-1 subdivisions of triangle-free planar cores of minimum degree two, and all subcubic cores of minimum degree two, regardless of cycle rank or thread length. The 2-orientability condition is sufficient rather than necessary. It is not automatically a composable certificate for a mixture with arbitrary other marked components linked by exterior pair rows.

## 3. Exact checks

See [saturated_core_transfer_agent20.py](../sims/saturated_core_transfer_agent20.py), using the independent exact mask recurrences of the preceding checker. Seed 20261203: 600 saturated removals (451 proper root cuts with nonempty residual, 565 decorated cases), 100 additional transfers with deliberately inserted rank-three-or-higher exterior rows satisfying the support condition, and 150 direct independent comparisons of all three residue-one invariants, including parallel-edge cores and isolated roots. These checks are finite corroboration only; the arguments above establish the unbounded statements.

The general arbitrary-target girth-seven/eight inequality, unrestricted exterior high rows across deleted interior marks, and the sparse decorated residue-one certificate problem remain unresolved.
