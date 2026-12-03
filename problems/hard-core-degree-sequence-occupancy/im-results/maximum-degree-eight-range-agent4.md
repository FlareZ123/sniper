# Maximum degree eight: switching beyond unit fugacity

Agent 4, 2026-12-03. Analytic partial result on Davies–Kang Conjecture A (arXiv:2501.03379); independent mathematical review and scoped external priority pending.

**Theorem.** For every finite simple graph of maximum degree at most eight, at every uniform fugacity
\[
0<x\le x_*=\frac{35+\sqrt{4081}}{84},
\]
the hard-core random independent set satisfies
\[
\mathbb E|I|\ge \sum_{v\in V(G)}\frac{x}{1+(d(v)+1)x}.
\]
Equality holds exactly for disjoint unions of cliques. This is an all-order theorem, and includes x=1. The preceding [degree-seven theorem](maximum-degree-seven-all-fugacities-agent4.md) remains valid at all positive fugacities. Degree eight above x_* and the unrestricted original conjecture are not resolved here.

Two changes are essential: (i) a dense source component distributes its charges across every superset of a spanning unicyclic subgraph, using the *recipient* weight rather than the source weight; (ii) an unretained degree-three weak label can now have an actual negative gap, which is included in the averaging budget.

## 1. Gap identity and scalar comparisons

Put w_j=1/(1+(j+1)x), W(I)=x^|I|, k_v=|I intersect N(v)|. Define g_v(I)=0 for k_v<2 and g_v(I)=sum_{u in I intersect N(v)}w_{d(u)}-w_{d(v)} otherwise. The [exact gap identity](multiple-neighbour-gap-agent31.md) is
\[
\mathbb E|I|-x\sum_v w_{d(v)}=x\,\mathbb E\sum_v g_v(I).
\]
For completeness, write p_v=P(v in I) and A_v for the event N[v] is empty. The add/delete bijection gives p_v=xP(A_v), P(k_v=0)=(1+1/x)p_v, and, for uv an edge,
\[
p_u-p_v=P(u\in I,k_v\ge2)-P(v\in I,k_u\ge2).
\]
The last identity follows by adding u to A_u minus A_v and v to A_v minus A_u respectively. Expand P(k_v>=1)=sum_{u~v}p_u-E(k_v-1)_+, multiply by w_{d(v)}, and sum over v. Using (d(v)+1+1/x)w_{d(v)}=1/x and substituting the oriented edge identity gives the displayed formula.

For x<=1/3 all gaps are nonnegative since 2w_8>=w_2. Assume 1/3<x<=x_*. Write eta=w_2-2w_8>0 and c=eta/6. High vertices are those of degree at least four. A weak pair means endpoint degrees (7,8) or (8,8), unordered. Set g_ab=w_a+w_b-w_3 and delta_ab=max(0,-g_ab).

The following inequalities hold on this interval:
* For a=4,...,8, c(a-2)>=w_2-w_a-w_8. For a degree-two center with one occupied endpoint of degree <=3, its gap is >=c.
* All centers of degree >=4 with k>=2 have gap >=kc. A degree-three center with three occupied neighbors has gap >=3c.
* A degree-three center with exactly two occupied neighbors has gap >=2c unless its endpoint pair is weak. Indeed any nonweak pair is componentwise bounded by (7,7) or (6,8).
* g_78>=0 and c>=3 delta_88.
* w_3>=(7/2)eta, w_8>=(7/4)eta, w_3-w_4>=(3/5)eta.

Here is an exact reproducible check, not a floating-point interval assumption. All comparisons except c>=3 delta_88 hold already on [1/3,6/5]. The positive denominator numerators are printed by [the symbolic replay](../sims/verify-degree-eight-agent4.py). For each numerator p of degree d, substitute x=(1/3+(6/5)t)/(1+t), multiply by (1+t)^d, and expand. All coefficients are nonnegative (the denominators have nonnegative coefficients and strictly positive constant and leading coefficients by the same calculation). The edge-budget case a=8 is equality. For the special bound,
\[
c+3g_{88}=\frac{-42x^2+35x+17}{6(1+3x)(1+4x)(1+9x)}\ge0
\]
exactly up to x_* on the positive half-line. The replay verifies 14 interval comparisons, this identity, and all 35 strict recipient capacities below.

## 2. Fixed designation and source graph

Independently at each degree-three vertex having any weak pair among its original neighbors, designate uniformly one weak pair. Fix the global assignment omega before considering I. A degree-three vertex with exactly two occupied neighbors forming a weak pair is called active weak; it is eligible as a label if this pair is its designated pair.

Form a loopless labelled multigraph F on occupied high vertices. Include every degree-two center having both endpoints occupied high; its unique endpoint pair is fixed. Include each eligible weak label except that among two adjacent eligible labels keep just one by a fixed ordering. The adjacency graph of eligible weak labels is a matching: adjacency can only use their respective third neighbors. Degree-two labels are not adjacent to any other label. Thus retained labels are independent, and each retained label has exactly two occupied neighbors, its fixed endpoints. Ignore isolated vertices of F. A component is a tree if e=v-1 and dense otherwise.

Let D(I)=sum_z max(0,-g_z(I)). The only negative terms are degree-two labels and possibly active weak (8,8) centers. We send nonnegative charge from sources I to recipients (J,u) with k_u(J)>=2. For each fixed omega the incoming charge at (J,u) will be <=W(J)max(g_u(J),0).

## 3. Source tree charges

Orient each tree C from any root r. The sum of degree-two negative magnitudes is at most c sum(d(child)-2) over degree-two edges, by the scalar edge budget. There are exactly sum_{u in C}(d(u)-2)+2 external incidences (u,z), where u is an occupied endpoint of C and z an original neighbor not a label of C. Allocate nominal cW(I) to each. In the absence of losses this pays all degree-two deficits, leaving surplus at least c d(r) plus c(min(d(a),d(b))-2) per retained weak label ab, in units W(I).

If z has at least two occupied neighbors, charge cW(I) directly to (I,z) except that an unretained active weak center receives min(c,max(g_z(I),0)/2)W(I) per incidence. A retained label is never external. A degree-two center with two high occupied neighbors is a label, so no direct charge is sent to it.

If z has exactly one occupied neighbor u, choose by a fixed ordering an incident label v of C at u not adjacent to z, with other endpoint w. Switch to J=(I minus {u,w}) union {v,z}, and charge cW(I)=cW(J) at (J,u). Both inserted vertices have no remaining occupied neighbor and are nonadjacent. If no such v exists, skip the incidence. Each skipped incidence can be injected into a retained degree-three label: every label incident to u must then have third neighbor z, and a single label has only one third neighbor which cannot be private to both endpoints. Thus the loss is at most c per retained weak label.

Subtracting actual retained weak deficits, the tree surplus above all its retained-label deficits is therefore at least
\[
c d(r)+\sum_{\text{retained weak }ab}(c(\min(d(a),d(b))-3)-\delta_{ab})
\]
minus the lost direct-incidence budgets for unretained active weak centers. The total such loss for a center is at most 2c-min(2c,max(g_z,0)) across all trees; there are exactly two occupied neighbors.

## 4. Dense component: connected supersets and exact weighted charge

For each dense C with v vertices and e>=v edges, fix by an ordering a spanning unicyclic subgraph U (spanning tree plus one extra labelled edge, including the parallel-edge case). For EVERY edge set S with U subset S subset E(C), switch by removing all v occupied endpoints of C and inserting precisely the labels in S. Denote the resulting independent set by J_S. All labels are mutually nonadjacent and all their occupied neighbors have been removed.

If l_u is the degree in S of a removed endpoint u, charge eta*l_u*W(J_S) to (J_S,u) when l_u>=2. Each S has all vertices incident and is connected. Write r=e-v and j=|S|-v. Then
\[
\sum_{u:l_u\ge2}l_u\ge2(v+j)-v=v+2j,\qquad W(J_S)=W(I)x^j.
\]
Summing across supersets, the normalized dense outgoing charge is at least
\[
\eta[v(1+x)^r+2rx(1+x)^{r-1}]\ge\eta(v+r)=\eta e.
\]
For r=0 this is immediate; for r>=1 use (1+x)^r>=1+rx, (1+x)^{r-1}>=1 and (v+2)x>=1 (v>=2,x>1/3). In fact this dense lemma holds whenever (v+2)x>=1, and is not confined to the present degree bound.

Every degree-two edge has deficit at most eta. Consequently each retained weak label gives surplus at least eta-delta_ab>=c(min(d(a),d(b))-3)-delta_ab. No maximum-degree multiplier is needed at small fugacity. The target inverse below remains unique despite summing over exponentially many subsets; the switch need not be executed algorithmically.

## 5. Averaging the complete source budget

Define for every active weak center z with pair ab
\[
R_z=c(\min(d(a),d(b))-3)-\delta_{ab},\qquad
L_z=2c-\min(2c,g_{ab}).
\]
The unretained penalty L_z includes BOTH the lost direct-incidence budgets and its actual negative gap if any. Summing Sections 3–4, total outgoing charge divided by W(I) is at least
\[
D(I)+\sum_{\text{tree roots }r}c d(r)
+\sum_{\text{retained weak }z}R_z
-\sum_{\text{unretained active weak }z}L_z.
\]

For pair (7,8), R=4c and L<=2c. For (8,8), R=5c-delta and L<=2c+delta, hence R>=2L by c>=3delta. Thus R>=2L>=0 in either case.

If the third original neighbor has degree >=7, an active weak center is retained with probability exactly 1/q, where q<=3 is the number of weak pairs at that center. No matching conflict is possible with a degree-three label. Its expected contribution is (R-(q-1)L)/q>=0. If the third neighbor has degree <=6 there is exactly one weak pair, so the center is always eligible. Such centers are isolated labels or matched pairs. An isolated retained label contributes R>=0; for a matched pair the retained one gives at least 4c (for (8,8), delta<=c/3) while the lost one costs at most 7c/3. Therefore averaging the source bound gives expected outgoing charge at least W(I)D(I), even when degree-three centers themselves have negative gaps.

## 6. Target capacity and inverse multiplicity

Fix omega, J and a recipient u having k>=2 occupied neighbors. Let l count occupied degree-two labels with both fixed endpoints high and containing u, plus occupied degree-three labels with a designated weak pair containing u. Here eligibility in the original source is not required. If l>0 then d(u)>=4 and those l labels have degrees <=3.

Direct charges arrive from occupied high neighbors only: at most k-l incidences, each <=cW(J). When l=0 this is within capacity for all ordinary recipients by Section 1. At an active weak recipient the retained case has no direct charges, and the unretained case has at most two reduced charges, totaling <=W(J)max(g_u,0). At a degree-two recipient with two high occupied neighbors no direct charge can arrive; otherwise at most one comes from a high neighbor and is paid by g>=c. Degree-one and degree-zero recipients cannot have k>=2.

Private switches at a high recipient u are uniquely specified by the ordered pair (v,z) of its occupied neighbors, where v is one of its l fixed-endpoint labels and z is another occupied neighbor. Its fixed other endpoint w is known. Reversing J minus {v,z} plus {u,w} reconstructs the unique candidate source. Thus at most l(k-1) private charges arrive, each cW(J).

For dense switches form the target multigraph on unoccupied high vertices using all occupied labels whose fixed pairs have high endpoints. The inserted labels S and removed endpoints of any source dense switch form exactly one connected component of this target multigraph. Indeed S is connected and spanning, and no preexisting occupied label can have touched a previously occupied endpoint. Every inserted label has both fixed endpoints in the switched component. The component containing u therefore determines the unique candidate source and selected subset S by reversal. It is not necessary to recover U to bound multiplicity, since the source algorithm emits each S at most once. At most one dense charge arrives at u, of size eta*l*W(J).

For l>=1, d(u)>=4 and the capacity is bounded below by
\[
g_u(J)\ge l w_3+(k-l)w_8-w_4
\ge \eta[(7/4)(l+k)-29/10].
\]
The normalized incoming sum is at most
\[
c(k-l+l(k-1))+\eta l
=\eta[l+(k+(k-2)l)/6].
\]
Their difference is strictly positive for every 2<=k<=8 and 1<=l<=k: the minimum after division by eta is 61/60, from the 35 exact rational comparisons in the replay. Hence the simultaneous incoming bound holds for every fixed designation.

Summing over recipients and averaging over the finite designation space proves sum_I W(I)D(I)<=sum_J W(J)sum_u max(g_u(J),0). Apply the gap identity.

## 7. Equality, priority and limits

If any negative gap exists, its source has positive weight. A negative source degree-two label is always retained; an active negative weak center has positive retention probability. Thus at least one designation gives a nonempty source component at that source. If a tree is present the root gives strict averaged source surplus, since the averaging arguments bound all other source terms independently. If a dense component is present it emits positive charge to a recipient with l>=2 whose capacity inequality is strict. Either gives strict global inequality.

If no negative gap occurs, a noncluster graph contains an induced P3. A high center has strictly positive gap on its endpoint pair by Section 1; degree-three nonweak pairs also do. The only possible zero-gap pairs at centers of degree 2 or 3 have a high endpoint of degree strictly larger than the center's degree. A further neighbor of that endpoint outside the center's closed neighborhood produces an induced P3 centered at the high endpoint, giving a positive gap on an independent pair of positive weight. The same argument applies on x<=1/3 (zero gaps only possible at degree-two centers at x=1/3). Conversely every clique component attains the claimed expectation directly.

This theorem advances the degree-eight frontier from the harmonic x<=1/3 range to x_* >1. It is not a full original solution, and no verified-original count changes. The earlier uniform theorem and source gap identity are credited above. A scoped search on 2026-12-03 for Davies–Kang degree-eight occupancy and switching did not identify this extension; exhaustive priority and independent reviews remain pending. The separate multivariate expression refuted publicly in 2026 is not the uniform target. The two main remaining obstructions are paying the (8,8) deficit for x>x_* and incorporating additional weak degree-three and degree-four pair types.
