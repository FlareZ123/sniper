# General high-row port criterion and analytic connectivity-six frontier

Agent 34, 3 December 2026. Author-level analytic partial result; independent review and external priority pending. No new complete-original count. This extends [the split kernel](split-kernel-agent34.md), [rectangular closure](split-closure-range-agent34.md), and [the analytic connectivity-five theorem](split-kappa5-complete-agent34.md).

## 1. Setting and saturation lemma

Work in a qualifying dense split core with independent columns I (m), clique rows C (c), m<c and 2c<3m. Write k for the connectivity parameter: every column has original degree at least k, each original row is nonempty, of size at most k+1, and any two original row sets have symmetric difference at most k. These are precisely the properties used from the kernel; additions below need not preserve them. Let A be a largest original row, R=|A|, W=I\A, q=m-R, h=floor(k/2), epsilon=k-2h. For any original row e put p_e=|e∩W| and r_e=|e|. Comparison with A gives p_e≤h and r_e≥R-k+2p_e. Also R>2k/3 by km≤cR<3mR/2. Rectangular closure adds a missing row-column edge when their current bipartite degrees sum to at least m. Traceability is equivalent before and after each addition by the augmented balanced bipartite Hamilton cycle closure in the connectivity-five manuscript.

In saturated noncomplete closure, let F count full rows and r be the largest size of a nonfull row. Then

    F+r ≤ m-2.                                                   (1)

Indeed a missing edge of a largest nonfull row shows F+r≤m-1. In equality, every column occurring in any nonfull row has degree at least F+1, hence must belong to this largest row. The union U of nonfull rows is therefore exactly that row, |U|=r. Its complement contains F+1 columns. Every original row corresponding to a nonfull row is contained in U. Comparing each of the F original full-designated rows B to any original nonfull row D⊆U shows |B\U|≤|B\D|≤k. Thus the complement receives at most kF original incidences, contradicting minimum original column degree k. This proves (1); in particular F≥m-2 implies full closure, and if F<m-2 then km≤FR+(c-F)(m-F-2).

## 2. A high-row criterion for arbitrary k

Choose the group T of all original rows with p_e≥p0≥1 (a specified subset of such rows would also work). Write t=|T|, ell=c-t, r0=max(p0,R-k+2p0), and E=sum_{x in W} d(x)-kq≥0, with d original degree. Let H⊆A be the base columns with original d(a)≥m-r0. Make H common to every row of T by valid rectangular additions; A already contains H. Set B=A\H.

For e∈T put delta_e=h-p_e and Delta=sum_{e∈T}delta_e. Define

    eta=t-m+r0+2,
    D_e=(t-2)delta_e+Delta+epsilon(t-1)+p_e(k-1)+E,
    P=max_{e∈T} floor(D_e/eta)    (when eta>0).

**Criterion.** The core is traceable if

    eta>0,  t≥2R,  k-ell>0,  k-ell≥3P.                          (2)

Proof. Write B_e=e∩A and W_e=e∩W for original row parts, and d_T(a) for original incidence count in T. The symmetric difference and r_e≤R, r_f≥R-k+2p_f imply

    |e\f| ≤ floor((k+r_e-r_f)/2) ≤ k-p_f,
    |B_e\B_f| ≤ k-p_e-p_f+|W_e∩W_f|.

Sum over f∈T\{e}. The intersection sum is at most sum_{x∈W_e}(d(x)-1)≤p_e(k-1)+E. Therefore

    sum_{a∈B_e}(t-d_T(a)) ≤ D_e.

For a∈B, d(a)≤m-r0-1 and A is outside T, so d_T(a)≤m-r0-2. Each such incidence in e costs at least eta in this sum. Thus each T row contains at most P elements of B. The additions to make H common did not affect B. Each B column has at least k-ell original neighbors in T. For X⊆B, counting yields P|N_T(X)|≥(k-ell)|X|; if P=0, B is empty since k-ell>0. Otherwise (2) gives |N_T(X)|≥3|X|. Hall on tripled B selects three distinct T rows per B column, with no row used twice.

Independently, |N(X)|≥2|X| for every X⊆W follows from minimum degree k and row outside cap h. Hall on doubled W yields disjoint two-stars covering W. Start with these stars and isolated unused clique vertices; each row is an available port of its component (at most two distinct ports per component).

Contract the initial components. The three selected ports per B vertex give a bipartite multigraph between B and components, left degree 3, right degree≤2. There is a forest of edges with degree exactly two at each B vertex. To see this, intersect the graphic matroid with the partition matroid of capacity two per B vertex. For any edge subset Y, minimize the sum of graphic rank of Y and partition rank of its complement: if a left vertex has one edge in Y, remove it (it is a bridge, complement partition rank unchanged); if it has two, add its third (graphic rank rises by at most one, partition rank falls by one). These operations never increase the sum, and reduce to whole left triples. Each nontrivial component of the whole triples with b left vertices has at least ceil(3b/2) right vertices, and graphic rank at least b+ceil(3b/2)-1≥2b. The complement partition rank contributes twice the remaining left count. Matroid intersection therefore attains 2|B|, as required. Expanding components and inserting B along the selected ports gives a linear forest, using 2|B| distinct ports. Every independent vertex inserted has degree two.

At least t+1-2|B|≥2|H|+1 common-H ports survive. Insert H successively by two free ports in distinct components; at least three eligible ports remain before each insertion and a component has at most two. The resulting paths concatenate via clique edges. The additions are reversible for traceability. This proves (2) and gives a polynomial construction.

A simpler auxiliary version: when all T rows have common H and |A\H|≤ceil(k/2), first greedily insert up to floor((k-1)/2) residual vertices internally: before each insertion there are at least three free neighbors by minimum degree k. If one residual remains, append it at a free port as an endpoint. This uses at most 2|A\H| ports. With t≥2R the same common-H argument and concatenation work, now allowing the one independent endpoint. This version does not require the rowwise bound or matroid intersection.

### Even-connectivity extremal corollary

For every even k≥4, dense cores with m≥4R-4 are traceable. The old kernel gives m≤4R-3. In either m=4R-4 or 4R-3 the outside incidence inequality kq≤h(c-1) and c≤floor((3m-1)/2) force c-1=2q; all rows other than A have p=h and size R, all outside degrees equal k. Use T=C\{A}: t=2q, ell=1, r0=R, eta=q+2, P=floor(h(k-1)/(q+2)). Since R>4h/3 and q≥3R-4, q+2≥3h for h≥2, and q≥R. Thus 3P≤k-1, and (2) holds. The maximum independent width of any unresolved dense even-k core is consequently at most 4R-5≤4k-1, not 4R-3.

## 3. Connectivity six: lower frontier

Take k=6, h=3, R∈{5,6,7}, and c≤floor((3m-1)/2). Let t count rows with p=3 and u count rows with p≥2. The outside incidence count gives

    6q≤2(c-1)+t,      6q≤(c-1)+2u.                            (3)

A row of size at least m-6 becomes full. Once A is full, all outside columns have degree at least 7. A further full row missing an outside column in the original matrix raises that column's degree to at least 8. We apply (1) throughout.

- m≤8: prior general rectangular closure theorem.
- m=9: if R=5 or 6, at least ceil((54-2·13)/(R-2))≥7 rows have size≥3 and become full. If R=7, q=2 and every outside row has size≥3; at least six outside rows plus A become full. All cases finish by (1).
- m=10: A is full. For R=5, q=5 and every p≥2 row has size≥3, so joins every outside column (degree≥7) and becomes full; u≥9. For R=6, q=4, every p≥2 row is initially size≥4 and full, u≥6. For R=7, q=3, each outside row has size≥3 and joins all W; since its original base part has at least two elements, its resulting size is at least five, so becomes full. There are at least six such rows. Thus F≥7 in every case. If not complete, (1) forces F=7 and r≤1, contradicting 60≤FR+(c-F)r≤7·7+7=56.
- m=11: for R=5, A and at least six triple rows are full by (3). Then (1) forces all p≥2 rows (size≥3) full, u≥11. For R=6, A is full; each p≥2 row has size≥4 and joins all W (q=5) and becomes full; u≥8. For R=7, A and u≥5 p≥2 rows are full. If F≥7 then all outside rows (size≥3) are full by (1); at least eight of them and A finish. If F=6, every nonfull row has size≤3. One of the five other full rows misses an outside x originally (q=4>3), so d(x)≥8. Any y∈W\{x} has an original neighbor among nonfull rows, since A originally misses y and only five other full rows exist. This row has exactly one outside element and original size≥3; hence its final size is exactly three and it misses x. It can add x, contradicting saturation.
- m=12, R=6: A and at least four triple rows are full. One triple row originally misses three outside columns, so their degrees are ≥8. Each p=2 row has original size≥4. If size four, it misses one of these three high columns and adds it; once size≥5, joins all W and becomes full. Hence u≥10 and A are full.
- m=12, R=7: A is full, every p≥2 row has size≥5, joins all W and becomes full. Here u≥7; by (1) all outside rows (size≥3) must become full, giving at least ten such rows and A.

Consequently every dense κ=6 core with m≤11 or m=12,R≥6 is analytically traceable. The remaining m=12,R=5 case is not settled by this argument.

## 4. Connectivity six: upper frontier

**Theorem.** All dense κ=6 cores with m≥2R+6 are traceable.

At this width (3) implies t≥Tmin=6q-2(c-1)≥22. The outside excess E satisfies E≤t-Tmin. Consider the disjointness graph on distinct original outside triple types of the t triple rows.

An isolated type e would meet every triple row. The total original outside incidences on its three points is at most 18+E; a row of type e uses three, hence t≤16+E, impossible. If the disjointness graph is connected, every triple row has original size R and base size R-3. Disjoint types have equal bases, since their outside difference already contributes six to the symmetric difference. Connectedness, including a neighbor for every type, forces a common base H of size R-3 across all t rows. The simpler port lemma (three residual base vertices, k=6, t≥2R) finishes.

Suppose instead it is disconnected, with no isolated vertex. Select disjoint triples e1,e2 in one component S, and disjoint triples f1,f2 in another component T. Write E0=e1∪e2, F0=f1∪f2, U=E0∪F0. Every cross pair intersects, giving |E0∩F0|≥4 and |U|≤8. Every triple row meets both triples of an opposite component, so has at most one outside element beyond U. The four selected rows have none. All other original rows except A have outside size≤2. Thus

    6(q-8) ≤ 6(q-|U|)
           ≤ t-4+2(c-t-1)
           =2(c-1)-t-4
           ≤4(c-1)-6q-4.

Equivalently 3q≤c-1+11. The upper bound on c contradicts this for m≥2R+7.

At m=2R+6, every inequality must be equality: c=3R+8, q=R+6, t=22, |U|=8, all outside degrees exactly six. Each of the 18 additional triple rows has exactly one point outside U; every other row except A has two points outside U. The four intersections e_i∩f_j are singletons; E0\F0 and F0\E0 each contain two points, one per selected triple of their respective component. An additional triple in S has its two U points in F0 (to meet both f1,f2); one in T has both in E0. A third component has both in E0∩F0. The two E0-only points each need five more incidences after the four selected rows, supplied solely by additional rows in T. At least five additional T rows contain such an exclusive point. Likewise at least five additional S rows contain an F0-only point. Thus at least ten of the 18 additional triple rows contain an exclusive point.

Take such an additional T row g containing an E0-only point and an outside point x∈W\U. Its other U point is also in E0, so g meets at most one of f1,f2. Replace the selected T pair by g and a disjoint f_i. The new union U' of the four selected triples is precisely U with the omitted F0-only point y exchanged for x. The equality argument applies to every such choice of disjoint pairs, so every other additional original triple row containing x must have y as well (otherwise it has zero outside U'). Such a row belongs to S: T rows have both original U points in E0, and third components have both in the shared four. If two such S occurrences exist, apply the same exchange with one of them in place of an e_i; it forces all other x-containing rows into T with an E0-only point, contradicting the second S occurrence. Hence x is used by at most two additional triple occurrences in total. The same holds by symmetry for every outside point supporting any exclusive-containing triple.

There are q-8=R-2≤5 outside points. At least ten exclusive-containing occurrences require at least five such points. If R≤6 this is impossible. If R=7 all five outside points are of this kind and can support at most ten additional triple occurrences in total, contradicting the 18 additional occurrences. This eliminates the equality case and proves the theorem.

## 5. Remaining frontier

Combined with the lower result and earlier exact kernel, the unresolved κ=6 dense cores have 12≤m≤2R+5≤19, c≤28 (total ≤47), and m=12 only for R=5. Criterion (2) may further eliminate many profiles, but no complete κ=6 classification is claimed. All statements are mathematical deductions, not a census of graphs.


**Subsequent theorem:** [complete analytic κ=6 traceability](split-kappa6-complete-agent34.md) resolves the entire residual frontier via the new additive-deficiency port construction. The general high-row criterion and individual proofs above remain valid.
