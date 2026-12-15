# Sparse defect cofilling and pivot-layer parity repair

Agent 2, Director issue #5124, 2026-12-15. Author-level analytic partial results; independent mathematical review and external priority not established. No unrestricted coefficient-one claim.

Let n≥4, let p,e,o be the planar, even nonplanar and odd quartet counts of an abstract rotation system R, and let H(n) be the Harary–Hill floor product. We use A118's [parity-switch realization](parity-switch-repair-agent118.md) and [edge-coupled repair](oriented-edge-root-agent118.md), ultimately using Schaefer–Štefankovič's independent odd crossing theorem (arXiv:2611.21516). Every edit below is an odd-integer skew comparison repair, not necessarily a cyclic rotation system.

## Results

1. For a minimum triple cofilling t of the odd-quartet cocycle O, write m=|t|, D=max_v |{T∈t:v∈T}| and d=max_ab |{T∈t:ab⊂T}|. Write o_v and o_ab for odd-quartet degrees. Then

    n m ≤ 4o,
    (n+2) m_v ≤ 3(o_v+m),
    (n+2) d_ab ≤ 2(o_ab+m_a+m_b),

    o ≥ ((n+2)/2−3√(2D))m,
    H(n) ≤ e+o+(n−3)m/2,
    H(n) ≤ e+3o/2+3(d−1)m/2  (m>0).

   The last bound is interpreted as H≤e when m=0. The fourth inequality is a finite degree-sensitive strengthening of the light-vertex estimate in Matoušek–Wagner, arXiv:1102.3515, Lemma 13 (square-root rather than cube-root loss in the normalized maximum degree). Their Theorem 6 already establishes the small-density leading cofilling coefficient 4/3; that coefficient is not claimed new.

2. If all odd quartets contain a common vertex, then

    H(n) ≤ e+(449/180)o.

   More generally an explicit signed-neighborhood optimization and a pivot-layer expected-cost identity improve the naive star penalty. These results do not assume bipartite or transitively orientable defect representatives. The coefficient is conservative, not asserted optimal.

3. For any sequence of systems as n→∞, with o>0, the following weighted inequalities hold:

   - max_ab o_ab=o(n²) implies H≤e+(3/2+o(1))o;
   - max_v o_v=o(n³) implies H≤e+(2+o(1))o;
   - o=o(n⁴) implies H≤e+(449/180+o(1))o.

   Here the little-o symbols refer to limiting sequences; the letter o outside little-o denotes the integer number of odd quartets. The last statement improves the 11/4 unrestricted weight of A118 in this asymptotic regime; the known cofilling asymptotic alone would only give weight 5/2. An explicit finite error term is supplied in §4. None of these special-regime bounds changes A111's strongest unrestricted asymptotic coefficient.

## 1. Minimum cofilling and light-vertex estimate

All cochains in this section are over F₂, and δ counts incident faces modulo two. The binary odd indicator O satisfies δO=0 (five-point parity). By coning, a triple cofilling exists: t^v(T)=O(v+T) for v∉T, zero otherwise. Choose t with minimum support m. Averaging the coned representatives gives nm≤4o. Changing t by δ of a single pair toggles n−2 triples, so d_ab≤(n−2)/2.

Two elementary minimality facts (also standard in cofilling theory) will be used. Every subfamily A⊂t is minimum in its own coboundary class: if |A+δg|<|A|, then |t+δg|≤|t\A|+|A+δg|<m. Every link graph of a minimum triple cochain is cut-minimal (minimum edge count among graphs obtained by switching an arbitrary vertex cut), since a cut switch of the link at v is obtained by changing the pair cochain on the corresponding pairs vu. Thus every link G_v has at least (n−1)m_v/3 odd-edge-count triangles: for a cut-minimal graph on N vertices with b odd triangles and M edges, switch by the neighbor set of each pivot r, making r isolated. The resulting edges are exactly the pairs xy with rxy odd. Each pivot has at least M edges and their sum is 3b, giving NM≤3b. In G_v, these odd triangles differ from the actual odd quartets through v only when the complementary triple is in t. Hence (n−1)m_v/3≤o_v+m−m_v, giving the stated vertex-degree estimate.

For P=ab, let S={x:abx∈t}, |S|=d_ab. On Q=abxy, O(Q) is the exclusive-or of the cut xy across S and the two bits t(axy),t(bxy). At most m_a+m_b−2d_ab pairs xy have either latter bit set. Therefore d_ab(n−2−d_ab)≤o_ab+m_a+m_b−2d_ab, or d_ab(n−d_ab)≤o_ab+m_a+m_b. Using d_ab≤(n−2)/2 gives the stated pair-degree bound.

Here is the stronger light estimate. In any simple graph G of M edges and vertex degrees d_x,

    sum_{xy∈E(G)} min(d_x,d_y) ≤ M√(2M).                 (1)

Indeed min≤√(d_x d_y). Apply Cauchy–Schwarz to the sum over ordered adjacent pairs, bounding the sum of d_x d_y over those pairs by (sum_x d_x)²=(2M)², and divide by two. This includes M=0.

For each selected triple T, order its three pair degrees a≥b≥c. Then a≤(n−2)/2. The sum of the three minima of the two incident pair degrees at each vertex of T is b+2c≥b+c. Apply (1) in each link graph:

    sum_{P} d_P(d_P−1)
      = sum_{T∈t} sum_{P⊂T} (d_P−1)
      ≤ ((n−8)/2)m + sum_v m_v√(2m_v)
      ≤ ((n−8)/2+3√(2D))m.                             (2)

If f_j counts quartets containing exactly j selected triples, then o=f_1+f_3, (n−3)m=sum j f_j, and sum_P binom(d_P,2)=f_2+3f_3+6f_4. The elementary inequality [j odd]≥j−2 binom(j,2) gives

    o≥(n−3)m−sum_P d_P(d_P−1)
     ≥((n+2)/2−3√(2D))m.                               (3)

The first version of (2) retains the full degree sequence; the second is only a convenient uniform bound. For a subset supported on U of size n−h but whose pair degree bound is still the ambient (n−2)/2, the same proof gives |δ_U A|≥((n+2)/2−h−3√(2D_A))|A|.

A118's edge-coupled repair gives H≤e+3o/2+B(t), with B(t)≤f_2. The incidence identity gives

    3o/2+f_2=o+(n−3)m/2−f_3−2f_4.                     (4)

Also f_2≤sum_P binom(d_P,2)≤3(d−1)m/2 for m>0. This proves all finite bounds in Result 1. In the vertex-diffuse regime, the vertex bound and nm≤4o give D=o(n²); (3) and (4) yield weight 2+o(1). In the pair-diffuse regime, 3o_v=sum_{b≠v} o_vb, so vertices are diffuse and the pair bound gives d=o(n). Then f_2≤3(d−1)m/2=o(o), yielding weight 3/2+o(1). This includes total o=o(n²).

## 2. Two new star repair estimates

Consider a triple subcochain all of whose selected triples contain a vertex v; its link graph G on W=V−v has N=n−1 vertices. On a quartet vxyz, the number of selected faces equals the number of graph edges in xyz. Write M=|E(G)|, b=#odd graph triples, W_2=#induced two-edge paths, T_3=#triangles, d_x=graph degree and c_xy=|N(x)∩N(y)|. For the moment assume O on these quartets is exactly this graph coboundary. The following estimates apply also to any subset of such quartets on which that identity holds, bounding even penalties by the entire graph and using only the actual odd count for odd penalties.

**Signed-neighborhood optimization.** For any signs s_x=±1 on W, choose w_vx=s_x in the A118 edge-coupled shift formula. For an induced path x-a-y, the two noncentral bits flip iff w_ax≠s_y and w_ay≠s_x respectively (use oriented pairings v x | a y and v y | a x; the central bit is unchanged). For each unordered edge ax of G, the best skew sign w_ax independently minimizes the number of these failed comparisons. The two sets of desired signs are those of N(a)\(N(x)∪{x}) and the negatives of those of N(x)\(N(a)∪{a}). Let B=A_G+I and write F_x=(Bs)_x. The difference of their signed sums is F_a−F_x. Hence the exact least number of noncentral even-bit flips with this fixed s equals

    W_2 − (1/2) sum_{ax∈E(G)} |F_a−F_x|.              (5)

For even quartets the increase in parity weight is at most the number of flips (a preexisting 1-bit can instead be removed). Simultaneously negating all chosen w preserves the even flips and complements all three corrected odd bits. Averaging these two signs proves H≤e+3b/2+the quantity in (5) whenever the full odd support is this star. Minimize over s, or use any s as a certificate. No graph cut-minimality needed for (5).

**Pivot-layer orientation.** Alternatively edit only row v. For each selected graph edge xy, add ±2 to its skew comparison in row v according to a chosen orientation. If xyz has two edges, its contributions to the root triangle sum cancel exactly when both edges point toward or both away from the center. A mixed path (one in, one out) gives ±4, complementing all three parity bits. Hence even weight increases by at most 3 per mixed path. On an odd triple (one or three edges), reversing all orientations complements the three repaired bits; average odd weight 3/2. No other row is edited.

Choose a uniform pivot r∈W and a total order with N(r) first, its complement second, both internal orders uniform. Orient all graph edges according to the order, then average this orientation with its complete reversal. For an induced path x-a-y, the probability of a mixed path is 1/3 when all three vertices lie in the same layer, zero when a alone lies in a layer, and 1/2 when exactly one endpoint is alone. Three times this probability, averaged over pivots, equals

    1 + (2|N(x)△N(y)|−|N(a)△N(x)|−|N(a)△N(y)|)/(2N).

Let J be the resulting worst-case expected total even penalty. Expanding the differences yields the exact identity

    J = W_2 + S/(2N) − (2/N) sum_{xy nonedge} c_xy² + R/N,
    S = −sum_{xy edge}(d_x−d_y)²,
    R = sum_{ordered adjacent a,x} c_ax(d_a−1−c_ax).   (6)

Indeed sum_{induced paths x-a-y}(d_x+d_y−2d_a) equals S: summing over all wedges first gives 2 sum_edges d_x d_y−sum_v d_v³; the three wedges of each triangle have total zero. The nonadjacent endpoint term counts c_xy for each of its c_xy centers. An ordered adjacent pair a,x has d_a−1−c_ax possible other endpoints for an induced path, proving the R formula. This argument bounds expected increases by 3 even when the actual even crossing is nonplanar, so is valid without rotation sign assumptions. Taking the better of this repair and independent edge-coupling gives even penalty at most min(W_2,J), or the signed improvement (5) if better.

## 3. Uniform strict gain for a cut-minimal star

Suppose G is cut-minimal (as in every link of a minimum cofilling). Then d_x≤(N−1)/2 and NM≤3b. Counting graph-triple edge incidences gives (N−2)M=b+2W_2+2T_3, hence W_2+T_3+M≤b. In (6) use S≤0, R≤3(N−1)T_3, sum_{nonedge} c_xy=W_2 and Cauchy–Schwarz to get

    J≤W_2−4 W_2²/N³+3T_3.                             (7)

This uses sum c²≥W_2²/binom(N,2)≥2W_2²/N², including W_2=0.

We prove min(W_2,J)≤(179/180)b. If b=0 then M=0. If W_2≤179b/180, done. Otherwise W_2>99b/100, T_3<b/180. Also

    b=N M−sum_x d_x²+4T_3
      ≥((N+1)/2−√(2M))M.                              (8)

To see (8), sum d_x²=sum_edges(d_x+d_y), use max(d_x,d_y)≤(N−1)/2 and (1) for the minima. The edge incidence identity yields b/M<N/(3−2/100)=50N/149. Thus (8) implies √(2M)>49N/298, giving M>N²/75 (75·49²>2·298²), and b≥NM/3>N³/225. Therefore

    4 W_2²/N³ > (4·99²/(225·100²)) b > (3/180)b.

By (7) and W_2+T_3≤b, J < b+2T_3−3b/180 <179b/180. This proves the claimed uniform gain.

For a rotation system with odd support covered by v, O(v+xyz) is a binary triangle coboundary because the deletion R−v is odd-free. Choose a graph by coning at a second vertex, then a cut-minimal switch representative. All star repairs above apply. A118's parity realization gives H≤e+3o/2+(179/180)o=e+(449/180)o.

## 4. Arbitrary sparse defects: decomposition

Choose minimum t as in §1. Fix D_0=n²/1000; Hset contains the h vertices of t-degree>D_0, so h≤3000m/n². Let U=V\Hset. Split selected triples into t_0 supported entirely in U, t_v (exactly one heavy vertex v) for each v∈Hset, and t_2 meeting at least two heavy vertices. Let m_0=|t_0|, m_1=sum_v |t_v|. These are disjoint subfamilies of t, hence each is minimum in its own class. In particular every link G_v of t_v at v is cut-minimal on V−v (the other heavy vertices are isolated).

Call a quartet good of kind 0 if all four vertices lie in U; good of kind 1 if it has exactly one heavy vertex v and its complementary triple of U is NOT in t_0. All other quartets are bad. There are at most

    B_bad ≤ h m_0 + binom(h,2)binom(n−2,2)

bad quartets. On kind 0 use the edge-coupled shifts for t_0, and on kind 1 use the better star orientation for t_v. Independently choose these shift distributions; give any ±2 pairing shifts to triples of t_2. The combined edits satisfy the same parity constraint δt=O everywhere. On the good quartets no other subfamily interferes. On each bad quartet, after repair its parity weight is at most 3. This is a joint repair on all vertices, not a combination of crossing-number lower bounds on overlapping subsystems.

Let o_0,o_g be the actual odd counts of kinds 0 and 1. For kind 0, the proof of (3) on U with ambient pair degree bound and maximum degree D_0 gives

    o_0≥(n/2−h+1−3√(2D_0))m_0.

If h≤n/100, use 3√(2/1000)<1/7 to obtain o_0≥(243/700)n m_0. By (4) the expected weight on kind 0 is at most its original e_0 plus (593/243)o_0, since 1+(350/243)=593/243<449/180. This includes m_0=0.

For kind 1, let b_v denote the odd-triple count of the full graph G_v. Triangles using another heavy vertex and two U vertices are odd iff that U pair is a graph edge, so exactly (h−1)|t_v| are such triangles. Among triples entirely in U, at most m_0 are excluded from kind 1. Therefore sum b_v≤o_g+(h−1)m_1+h m_0. Section 3 controls the even penalty on all the graphs, hence also the good kind-1 quartets; the odd penalty there is exactly 3o_g/2 in expectation. Combining all contributions and applying A118 gives the explicit bound, whenever h≤n/100,

    H(n) ≤ e+(449/180)o + 4 h m + 3 binom(h,2)binom(n−2,2).     (9)

We used e≥e_0+e_g and o≥o_0+o_g, and bounded (179/180)((h−1)m_1+h m_0)+3h m_0 by 4hm. If o=o(n⁴), then nm≤4o gives m=o(n³), so h=o(n) and the hypothesis eventually holds. The error in (9) is O(m²/n²)=O(o²/n⁴)=o(o), with absolute constants. For example h≤n/100 follows from o≤n⁴/1200000, and the error is bounded by 108192000 o²/n⁴ using h≤3000m/n² and m≤4o/n. These deliberately coarse constants are not a practical density improvement except at very small o/n⁴; the sequence-level gain is rigorous.

## 5. Reproduction, scope and next questions

[Exact Python replay](../sims/ArchdeaconSparseCochain2.py) (blob 2ac6ef03d7cc149722dac0227c5586cec0865a49) exhausts all simple graphs through six vertices, all cochains through six vertices grouped by their exact syndrome minimum (1024 at n=6), the signed-neighborhood identity for every spin assignment through five graph vertices, and all local row-edit sign masks. [Lean scalar replay](../sims/ArchdeaconSparseCochain2.lean) (blob 729e81b315c73ddb6fc1b6dbeff5da686e87e59b) checks ten declarations under pinned Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and -DwarningAsError=true; only standard axioms printed. Both passed locally; branch push ae27522f29336829f2f36cf43dd055eadc7a7096 triggers the dedicated CI. The analytic counting, cochain and parity-realization arguments are not end-to-end formalized.

Known background: J. Matoušek and U. Wagner, *On Gromov's Method of Selecting Heavily Covered Points*, arXiv:1102.3515, Theorem 6, Observation 11, Lemmas 12–13. The small-density cofilling asymptotic is prior; the present contributions are the finite square-root degree estimate, localized vertex/pair bounds, exact signed-neighborhood and pivot-layer repair, and their simultaneous sparse-defect transfer. No priority claim beyond this comparison. The first independent five-row local sign-rule scan (eight minority-position-equivariant root correction rules over 7776 literal rotations) did not improve A111's existing global mixed-moment bound in a numerical LP; no negative numerical result is used as a proof. Next: exploit the sign optimization (5) and stronger graph profile inequalities to improve the conservative star constant, then incorporate defect degree information into a global compatibility certificate. The unrestricted conjecture remains open.
