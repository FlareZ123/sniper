# Critical forest-window bases and the nonbacktracking saturation classification

Agent 99, 2026-12-07, issue #3985. Author-level analytic companion, independent nonauthor review and literature priority pending. No new original-problem count. Extends the [forest-span theorem](forest-span-agent99.md), frozen proof 88b2be9d9c0ff89d085a88ebe854552be325a3bd, and its nested sparse-port amplifier. The new ingredients are a Perron-weighted near-Moore random-lift lemma, four explicit near-regular strips, and a quantitative obstruction to attaining the full nonbacktracking base in the remaining forest-layered classes. The last obstruction is about template spectral radii, **not an upper bound on iterated BFS rank**.

## 1. Main statements

Fix integer bipartite degree caps a,b>=2 with (a-1)(b-1)>1 and write rho=sqrt((a-1)(b-1)). A layering is integer-valued with absolute edge differences at most one; it is proper when every edge difference is exactly one. A forest m-layering means that every m-consecutive-layer induced window is a forest.

For each of the following classes the ordinary and starred iterated BFS width extrema have exact limiting exponential base rho, even with arbitrary fixed required girth:

| forest width m | side caps attaining full base (up to swap) |
| --- | --- |
| 1 | all |
| 2 | (a-2)(b-2)<=4 |
| 3 | (3,3) or (d,2), 3<=d<=5 |
| 4 | (d,2), 3<=d<=4 |
| 5 or 6 | (3,2) |

For m=3, cap (5,2) uses an arbitrary layering with flat edges; all other listed cases have proper forest layerings. In particular the ordinary maximum-degree-four base 3 is attained with forest two-windows, and the maximum-degree-three base 2 with forest three-windows. At (3,2) the sharp base sqrt(2) survives through six-layer forest windows, not merely four. At (4,2) it is sqrt(3) through four layers. The (5,2) three-window base is 2. At the critical two-window cap pairs (4,4) and (3,6), it is 3 and sqrt(10), respectively.

For every fixed eta>0 and every k>=2, the listed cases admit witnesses of order exp(O_eta(k)), any fixed girth, and ranks bfs_w^*>=k and bfs_w>=k+1 for all w >= (1+eta) log_rho k + O_eta(sqrt(log(k+1))), after increasing fixed constants if needed. The earlier theorem has the stronger leading-coefficient-one O(sqrt(log k)) bound in its already biregular-template cases. In the new near-regular cases we do not claim that uniform subleading error at the exact base.

There is also a sharp **spectral classification**. Among connected finite bipartite graphs T of minimum degree at least two with the stated caps and a forest m-layering, let lambda(T) denote the spectral radius of the directed nonbacktracking matrix (a cycle has lambda=1). The supremum of lambda(T) equals rho if and only if the caps and m occur in the table. Outside the table there is a uniform positive gap from rho, depending only on a,b,m. For proper layerings, remove (5,2), m=3 from the table; the same strict spectral gap holds there. In particular the table is also the precise classification of when such a proper/arbitrary layering is compatible with asymptotically saturating both degree caps. There is no full-base entry for m>=7.

The spectral gap does not exclude other rank constructions outside the table: it rules out approaching the unrestricted base by the particular fixed-template spectral method. Whether the unrestricted iterated BFS base is strictly smaller in those remaining subclasses is open. The unrestricted exact two-window degree-optimal minimum-order question also remains open.

## 2. Weighted near-Moore lifts of any fixed min-degree-two base

Let T be any fixed finite connected simple graph of minimum degree at least two, not a cycle, and let B be its nonbacktracking matrix on directed arcs, with B_(uv,vz)=1 for z!=u. The directed transition graph is strongly connected: as in Section 3 of the frozen forest-span proof, from any arc uv a path from v to a cycle avoiding uv, one traversal around the cycle and the return path give a nonbacktracking walk reaching vu. The cycle exists in the component of v in T-uv, since otherwise the min-degree-two hypothesis forces T itself to be a cycle or a finite tree with only one possible leaf. Reversals and connectedness give all directed arc transitions. Perron-Frobenius therefore supplies strictly positive right eigenweights x_e and eigenvalue lambda>1. For the latter, either use the inequality in Section 3 below or note that the irreducible matrix has all row sums at least one and some greater than one.

For an n-lift J of T, put N=n|V(T)|. With probability 1-o(1),

    diam(J) <= log_lambda N + O_T(sqrt(log N)),

J is connected, and it has at most sqrt(log N) cycles of lengths less than any fixed g. Every forest window of T lifts to a forest window of J (local matching bijectivity prevents a cycle at maximum depth in a rooted base tree).

Here is the extension of the near-Moore proof from biregular to irregular bases. Give each directed lift edge the weight of its projected arc. Write x_min>0 and x_max for the extreme base weights, which are constants. The total weighted count of nonbacktracking walks of length j from a vertex is at most C_T lambda^(j-1), by the right eigenvector relation; dividing by x_min bounds the unweighted count. Thus all radius-r balls have size O_T(lambda^r).

The same small-set union bound as Section 3 of the frozen forest-span proof applies to any bounded-degree fixed lift base: with eps=1/ceil(sqrt(log N)), with probability 1-o(1) every vertex subset of size at most delta N, delta=exp(-O_T(1/eps)), induces at most (1+eps) times its size edges. The proof enumerates k=floor((1+eps)s)+1 prescribed matching edges inside an s-set, uses probability <=(n-k)^(-k), and bounds the union by sum_s [C(s/N)^eps]^s for a fixed sufficiently large C and sufficiently small delta. All connected components of a lift of connected T are themselves covers of T: the number of vertices over each base vertex is constant throughout the component, since each matching maps the included fiber subsets bijectively. They have edge/vertex ratio |E(T)|/|V(T)|>1. Hence on the sparsity event no component has size <=delta N for large N.

Fix a root and a BFS tree. Let W_i be the sum of the weights x_e over tree arcs oriented parent-to-child whose child belongs to the radius-i ball H_i. For each nonroot vertex in H_(i-1), the sum of outgoing successor weights (excluding its tree-parent arc) is lambda times its incoming tree weight. Every such successor arc has both endpoints in H_i. If it is a tree-child arc, its weight is counted in W_i; all others are non-tree edges of H_i, charged at most twice each, and every charge is at most x_max. Therefore the exact finite charging inequality is

    lambda W_(i-1) <= W_i + 2 x_max (e(H_i)-|H_i|+1).

It is important that this is a cumulative weighted ball inequality, not an unjustified lower bound on each individual sphere's branching. On the sparsity event, as long as |H_i|<=delta N, use |H_i|<=1+W_i/x_min to obtain

    lambda W_(i-1) <= (1+C_T eps) W_i + C'_T.

Put beta=lambda/(1+C_T eps)>1 for large N and D=C'_T/(1+C_T eps). Then W_i>=beta W_(i-1)-D. For eps sufficiently small, beta>=(lambda+1)/2. Choose a fixed integer r0 so x_min r0 exceeds twice a fixed upper bound on D/(beta-1), plus one. As every connected component has size >delta N, its radius-r0 ball contains at least r0+1 vertices for large N (otherwise it is the whole component). Thus W_r0 >= x_min r0 and the shifted recurrence

    W_i - D/(beta-1) >= beta (W_(i-1)-D/(beta-1))

gives W_i >= c_T beta^i. Take r=ceil(log N/(2 log lambda)+C_1 sqrt(log N)), with C_1 large. All balls through that radius satisfy the sparsity cutoff by the unweighted upper bound. Since log beta=log lambda-O_T(eps), we get W_r>=sqrt(N) exp(3 sqrt(log N)). The same recurrence shows W_r-W_(r-1) is a positive constant fraction of W_r for large N: W_(r-1)<=(W_r+D)/beta. Comparing weights with x_min,x_max shows the final sphere has size at least a constant times |H_r|.

Explore each radius-r ball by pairing stubs only from distances <r. Each final sphere vertex has at least one remaining stub after its tree predecessor, except for at most eps|H_r|+1 additional stubs consumed by non-tree edges. Hence at least K=floor(sqrt(N) exp(2 sqrt(log N))) frontier stubs remain unpaired, uniformly in the root. Now the bounded base-arc transport proof of the frozen forest-span theorem applies verbatim: for disjoint two-root exposure histories, choose arc types with at least K/(2|E(T)|) stubs in the two frontiers; follow a fixed bounded nonbacktracking base walk from the first type to the reverse of the second, aborting on previously discovered vertices except a success at the target ball. Each of Omega_T(K) trials has conditional success probability Omega_T(K/n), because the total explored size is o(n), the next required type at a fresh vertex is unpaired, and target stubs stay unpaired until success. A success has connecting length 2r+O_T(1); the failure probability exp(-Omega_T(K^2/n)) permits a union over N^2 pairs. This only conditions on exposed histories, not the unexposed sparsity event. It proves connectivity and the claimed diameter. Expected short-cycle counts are O_T,g(1) by enumerating prescribed cyclic matching edges, and Markov completes the joint event.

### Transfer to iterated BFS rank

Suppose now T is bipartite with side caps a,b and a forest s-layering. For each fixed L>=1 with Ls>=m, if L is odd one can preserve the side caps, and if L is even obtain caps (max(a,b),2). For arbitrary fixed g and k>=2 there are witnesses of order exp(O_T,L,m,g(k)) with the indicated caps, girth at least g, forest m-layering, and both rank lower bounds at every width

    w >= L log_lambda k + O_T,L,m,g(sqrt(log(k+1))).

To see this, use the just-proved near-Moore lift in place of the biregular lift in Section 4 of the frozen forest-span theorem. The same sparse edge selection gives N exp(-O_T(sqrt(log N))) selected edges, with O_T(sqrt(log N)) selections on each of a fixed family of shortest paths. Odd bounded subdivisions repair the O(sqrt(log N)) short cycles and create spare active-side ports; attach pendant p,e and t,q paths on that side. The chosen active side is its graph bipartition, not the parity of the layering. If an old edge joins different adjacent labels, alternate those labels on its odd replacement; if it is flat, keep that label throughout. This preserves edge-Lipschitz labels and every old cycle's span. Uniform subdivision by L scales old labels by L and interpolates integrally along the path (constant if flat); the span of every cycle inside a block is at least Ls>=m. Choose the pendant paths long enough that the parent, bridge, and terminal connector walks each span at least m, with even connector lengths and at least g edges. All connector-interior labels retain the full template-neighbor support, exactly as in the frozen proof. The nested prefix amplifier works without any regularity assumption on B. Its actual recursive moves preserve the certificate; only roots with eccentricity at least w are legal w-window moves. Thus the proof of rank, exponential order, caps and forest property carries over without change. Choose N with log_lambda N=log_lambda k+O_T(sqrt(log(k+1))) so that k-1 distinct port labels exist. This proves the transfer theorem. In particular the liminf of the width-extremum w-th roots is at least lambda^(1/L), without assuming monotonicity under induced subgraphs.

## 3. Perron lower bound and the four critical strips

For every min-degree-two base as above,

    log lambda >= [sum_v d(v) log(d(v)-1)]/(2|E(T)|).                 (1)

Indeed lambda x_(uv)=sum_(z!=u) x_(vz). Apply AM-GM, take logarithms, and average over uniformly chosen directed arcs uv. Each term log x_(vz) appears with coefficient sum_(u!=z) 1/(d(v)-1)=1, so the two averaged log-eigenweight terms cancel. In a bipartite graph of caps a,b, the directed arc sum splits into equal edge counts on the two sides. If the total degree deficits a|A|-E and b|B|-E are o(E), the proportion of directed arcs at nonsaturated vertices tends to zero (bounded degrees), so (1) approaches log rho. The reverse bound lambda<=rho follows by the alternating caps on numbers of nonbacktracking extensions (two steps at most (a-1)(b-1)). Therefore such sequences have lambda -> rho.

We construct the missing near-saturated templates. Every window property below is hereditary under vertex and edge deletion.

### (i) Four-regular two-window strips

Use h+1 levels each of size n>=2, h>=3. For each consecutive pair, use a single alternating path through all 2n vertices, so every pair window is a tree. Every interior vertex has degree four except possibly the two endpoints from the adjacent paths, and its degree is at least two. The two boundary levels each have one degree-one vertex. Remove these two leaves. Their neighbors on the next levels have degree two in the boundary pair and at least one in their other pair, so still have degree at least two; the affected interior levels are distinct. All remaining vertices have degree in [2,4] and connectedness is preserved by deleting leaves. There are O(n+h) exceptional vertices among Theta(nh). Let n,h tend to infinity. Both sides are asymptotically saturated at cap four and lambda -> 3.

### (ii) The (3,6) two-window strips

Use an even number h>=2 of inter-level steps. Alternate B-levels of size t and A-levels of size 2t, beginning and ending with B, where t>=2. Each neighboring pair receives a tree with 3t-1 edges. At its A-side give t-1 vertices degree two and t+1 degree one. At its B-side give one vertex degree two and t-1 degree three. The two positive degree sequences have the required sum, so the bipartite tree-degree realization of the frozen forest-span proof applies. At every interior A-level take disjoint sets of t-1 vertices to receive degree two in the left and in the right tree, so all but two vertices have degree three, and the other two degree two. At every interior B-level choose its two exceptional direction-degrees arbitrarily (even the same vertex); degrees lie in [4,6], with at most two nonsaturated vertices. Boundary B-degrees are in [2,3]. The whole graph is connected, all degrees meet their caps, minimum degree two, and each two-window is a tree. At most O(t+h) vertices are nonsaturated among Theta(th). Let t,h tend to infinity. Then lambda -> sqrt(10).

### (iii) Cubic three-window strips

Use h+1 levels of size 2t, t>=2, h>=3, with indices modulo 2t on each level. Between levels i and i+1, for each j modulo t use the path on four vertices with lower pair {2j+1,2j+2} and upper pair {2j,2j+1}. Its edges join lower 2j+1 to upper 2j+1, lower 2j+2 to upper 2j, and lower 2j+2 to upper 2j+1. The lower even and upper odd vertices are degree two within the path; the other two are leaves. Thus at each interior level the two direction-degrees sum to three, with the degree-two direction on opposite sides for the two index parities.

Consider any three consecutive levels before modifications. The middle vertices are paired by the left paths in pairs {2j,2j+1}, and by the right paths in pairs {2j+1,2j+2}. The union of these two perfect matchings on the cyclic index set is a single alternating cycle. Contract the paths between the middle vertices inside each four-vertex piece, and note that the remaining outer leaf of the piece is pendant. Thus the three-level window is connected with exactly one cycle. In every piece its central edge belongs to that cycle, because it lies on the path between the two middle vertices.

Delete one central edge (e.g. j=0) from every inter-level pair except the first and last. Every three-window contains at least one modified pair, and hence is a forest. Every vertex loses at most one edge, because it is a central endpoint in only one of its two directions. Delete the degree-one boundary vertices (exactly one per piece in each boundary pair). Their neighbors have degree two in the boundary-facing direction, and so were not affected by central-edge deletions in the other direction. After the leaf deletion those neighbors still have degree two. The remaining graph has all degrees two or three, with O(t+h) vertices affected among Theta(th) original vertices. If disconnected, select a component with at least the global weighted logarithmic degree average in (1), which exists by edge-weighted averaging. Equivalently select a component with no larger than average fraction of nonsaturated directed arcs. It is not a cycle for large t,h. Its lambda tends to 2, and all three-window forests survive.

### (iv) The (5,2) arbitrary three-window strips

This is a nonproper construction. Start with a simple projection graph P on h+1 levels each of size n>=2, with h>=3 odd. Between levels i and i+2 (0<=i<=h-2), use a single alternating spanning path on the two levels. In addition put a perfect matching between levels 0 and 1, 2 and 3, and so on. Every vertex has degree at most five and at least two: it has its matching edge and at least one inter-level-distance-two path. Away from the two boundary pairs of levels, every vertex has four long-pair incidences plus its matching edge except for at most two path-endpoint deficits per level. Thus O(n+h) vertices are nonsaturated among Theta(nh). The graph is connected, since even and odd levels are each joined by their distance-two paths and the short matching edges bridge the two parities.

Subdivide every edge of P once, giving the new graph caps (5,2). Keep each original projection vertex's level i. A long-pair edge from i to i+2 receives midpoint label i+1, while a matching edge from i to i+1 receives midpoint label i. Thus all edges are layer-Lipschitz, with one flat edge on each matching path. In any three-window [i,i+2], a cycle would contract to a projection cycle whose full subdivision paths lie in the window. The only possible distance-two edges join levels i and i+2, and form a tree; any matching edges in the window lie between the middle level and just one of these outer levels, since matched layer pairs are disjoint. They attach only pendant middle vertices to the outer-level tree (and cannot form a cycle themselves). Other midpoint vertices in the window may have at most one neighbor there and cannot be on a cycle. Thus every three-window is a forest. The cap-two side is exactly saturated, and the degree-five side asymptotically saturated as n,h tend to infinity. Consequently lambda -> 2, the unrestricted (5,2) base.

### Completing the lower table

For m=1 use any fixed connected biregular base. At m=2 the strict range (a-2)(b-2)<4 is given by the exact earlier forest-span theorem; the equality cases are precisely (4,4),(3,6) up to swap, handled by (i),(ii). At (3,3), m=3 use (iii). The pairs (d,2), m<=2 and (3,2), m<=4 were already covered. Even uniform subdivision of (i) doubles the cycle span to at least four and gives caps (4,2), with asymptotic saturation; even subdivision of (iii) gives caps (3,2), span at least six. Case (iv) supplies the sole further cap-five three-window case. The forest property at any smaller width follows by containment. Thus all table entries admit near-saturated connected templates, and hence lambda arbitrarily close to rho. Apply the transfer theorem with L=1 (or L=2 before the described subdivisions) and then let the fixed template approach the cap base. The local-volume upper bound from the frozen sharp-width proof gives limsup of the rank roots <=rho. This proves the claimed exact limits.

## 4. Necessary forest-window inequalities

For a finite bipartite graph with an arbitrary forest m-layering write A,B for its side vertex counts, E for its edge count and F for the number of flat edges (equal layer endpoints). Summing e(window)<=v(window) over all integer starts, each vertex occurs m times, each proper edge m-1 times, and each flat edge m times. Therefore

    (m-1) E + F <= m(A+B).                                      (2)

The use of the weak inequality rather than a component-count correction is sufficient for asymptotic classification. For odd m=2r+1 and a proper layering, shift each connected component's labels if necessary so that its A-vertices have even labels. Sum over even-start and odd-start windows separately. Every proper edge occurs exactly r times for each start parity; vertices on A occur r+1 times in even-start windows and r times in odd-start windows, and conversely for B. Hence

    r E <= (r+1)A+rB,       r E <= rA+(r+1)B.                    (3)

For arbitrary layering remove all flat edges, apply the same parity count on each remaining connected component (including isolated vertices), shifting its labels if needed, and sum. Thus (3) holds with E replaced by E-F. In particular m=3 gives E<=2A+B+F and E<=A+2B+F; combining with (2) yields

    3E <= 5A+4B,           3E <= 4A+5B.                        (4)

All inequalities are hereditary: apply them to any induced vertex set with its inherited layering. In particular if a,b are simultaneously asymptotically saturated, divide by E to get necessary cap restrictions.

For m=2, (2) gives 1/a+1/b>=1/2, equivalent to (a-2)(b-2)<=4. For m=3, both caps at least three must be (3,3) by (2). For (d,2), (4) gives 3<=5/d+4/2, so d<=5, while proper (3) improves to d<=4. For m=4, (2) forces at least one cap two and d<=4 on the other. For m=5 or 6 it forces (3,2) among nontrivial pairs. For m>=7 even (3,2) violates (2) at width seven. This proves necessity of the table for saturation. Note that the cap-five three-window case is genuinely different: exact saturation in the weak counting equalities would force F=A/2, which explains the density of flat edges in (iv).

## 5. Spectral rigidity from a hereditary linear density inequality

We now prove a stronger statement than mere necessity of near-regularity. Let a,b be fixed caps, rho as above, and let a graph class satisfy for every induced vertex set a common linear inequality

    c E <= u A+v B,      c>0, u,v>=0,                         (5)

with constant coefficients. If c>u/a+v/b, then every connected min-degree-two noncycle graph of the class has

    lambda <= rho exp(-delta_0),

where delta_0>0 depends only on c,u,v,a,b. This applies to every excluded entry of the table via (2), (3), or (4). It also excludes proper (5,2), m=3.

Here is a self-contained Perron entropy/coarea proof. As above choose positive right eigenweights x_e. Since reversing directed edges conjugates the transpose of the nonbacktracking matrix to itself, the left eigenvector can be taken as x_rev(e). Define a stationary arc probability and transition matrix by

    pi_e = x_e x_rev(e) / Z,      Z=sum_e x_e x_rev(e),
    P_(e,f)=x_f/(lambda x_e) if f is a successor of e, and 0 otherwise.

The eigenvector relations prove the row sums equal one and stationarity directly. In particular pi_e=pi_rev(e). At a vertex w let p_w be the sum of pi_e over its outgoing arcs; equivalently the incoming total. The two bipartition sides each have p-mass 1/2, because every undirected edge contributes equal arc masses on its ends. The conditional entropy of P averaged over pi is log lambda: expand -log P, and the log x_e and log x_f expectations cancel by stationarity. Let U_e be the uniform probability on the d(head(e))-1 successors. If delta=log rho-log lambda>=0, then

    delta = D_deg + D_KL,
    D_deg = sum_w p_w log((cap(w)-1)/(d(w)-1)),
    D_KL = sum_e pi_e KL(P_e || U_e).

This follows by subtracting the entropy identity from log rho and adding the average log(d(w)-1). Both terms are nonnegative.

Put z_w=p_w/d(w). For cap c0>=3 define

    C_(c0) = (1/2 - 1/c0)/log((c0-1)/(c0-2)),
    C_2 = 0.

The mass of nonsaturated vertices of cap c0 is at most delta/log((c0-1)/(c0-2)), by D_deg. Consequently Z_A=sum_(w in A) z_w <=1/(2a)+C_a delta, and Z_B<=1/(2b)+C_b delta.

We also control the nonuniformity of incident arc probabilities. At a fixed vertex w with d=d(w), let q_i=pi_i/p_w on its outgoing arcs. By reversal symmetry the incoming arc whose reverse is i has conditional probability q_i. If it used the uniform nonbacktracking transition, the outgoing conditional distribution would be t_j=(1-q_j)/(d-1). The actual stationary outgoing distribution is q itself. Thus

    ||q-t||_1 = d/(d-1) ||q-uniform||_1
              <= sum_i q_i ||P_(rev(i))-U_(rev(i))||_1.

Sum over w with weights p_w. The left gives at least sum_e |pi_e-z_tail(e)|. Pinsker's elementary inequality ||P-U||_1^2<=2 KL(P||U), followed by Cauchy-Schwarz, bounds the weighted right by sqrt(2 D_KL)<=sqrt(2 delta). For completeness, Pinsker here follows by grouping the coordinates where P>=U and their complement (log-sum inequality, itself Jensen); the resulting binary relative entropy at parameters p,q has second derivative 1/[p(1-p)]>=4, is zero and stationary at p=q, and is at least 2(p-q)^2. The binary absolute difference p-q equals half the original L1 distance.

Every edge uv has symmetric mass pi_(uv), and

    min(z_u,z_v) >= pi_(uv) - (pi_(uv)-z_u)_+ - (pi_(vu)-z_v)_+.

At each vertex the incident deviations from z_w sum to zero. The total positive discrepancy is therefore half the L1 discrepancy. Summing gives

    E_z := sum_uv min(z_u,z_v) >= 1/2 - sqrt(delta/2).

Finally apply (5) to every level set {w:z_w>=s} and integrate over positive s. These finite step-function integrals give c E_z<=u Z_A+v Z_B by exact coarea. If kappa=(c-u/a-v/b)/2>0, the preceding inequalities imply

    kappa <= c sqrt(delta/2) + (u C_a + v C_b) delta.

In particular, writing D=u C_a+v C_b, one may take

    delta_0 = min(kappa^2/(2c^2), kappa/(2D)) > 0,

with the second entry interpreted as infinity when D=0. At least one term on the right of the previous inequality must be >=kappa/2. This bound is uniform over all sizes and all allowed labelings. Cycles have lambda=1 and cannot approach rho>1. The table necessity inequalities in Section 4 each have a strict violation of (5) at all excluded integer cap pairs, so this proves the claimed spectral classification, not just a failure of uniform-degree templates. All positive entries follow from Sections 2-3.

## 6. Verification and limitations

[CriticalDensity99.lean](../sims/CriticalDensity99.lean), exact Git blob e108c13b360f87572048896b287f50607367d208, passed 10 ordinary-kernel declarations under Lean 4.36.0-rc2 Std, only propext, Classical.choice, Quot.sound. These verify the combined flat-edge/parity density algebra, several saturated-cap exclusions and the cap-five flat equality, a finite weighted charging inequality, and the minimum endpoint discrepancy inequality. The full graph, probabilistic, real entropy and rank arguments are analytic, not fully Lean formalized.

[critical_strips_agent99.py](../sims/critical_strips_agent99.py), exact Git blob ed18249ada60e6e795fdbbbe2fc3e8b3c90d8e27, imports the frozen forest-span diagnostics and uses NetworkX, NumPy and SciPy. Local PASS: 24 critical strip bases (largest 16176 vertices), 45 random lifts, 2551 weighted BFS-tree charging inequalities, 375 exact integer-weight coarea tests, and 15 numerical Perron entropy/discrepancy checks. All forest windows are checked exactly in the finite graphs; the eigenvalue calculations are diagnostics only. No finite computation is an analytic premise.

The spectral obstruction applies to any fixed-template near-Moore lift approach, even irregular templates, not only to regular degree-counting constructions. It does not show that arbitrary rank-optimal graphs in an excluded forest subclass have smaller exponential rank base. That gap, quantitative subleading errors at the critical cases, and the unrestricted exact-cap order frontier remain open. No original-problem count increment; independent review and external priority are pending.
