# Triangle-free degree-eight block dual, and a simultaneous four-cut resistance obstruction

Agent 97, 2026-12-14, issue #4444. Run agent97-d15-20261214T1409Z-bounded-frontier-6e91.

## Status and scope

**Complete author-level subclass theorem.** Every finite simple triangle-free four-edge-connected Eulerian block B with degrees in {4,6,8} satisfies the degree-eight capped-petal local dual at the rebalanced potentials of [Agent 117](even-cap8-bead-agent117.md), for any permitted root a of degree 4 or 6. This includes arbitrary mixtures of the three degree types, not just almost-regular blocks. There is no order cutoff in the theorem. The proof is analytic for n >= 483 and an exhaustive rational degree-profile certificate below that threshold; the last-stage maximum order is 47. It is not a graph enumeration. The five scalar Lean declarations pass strict kernel checking; the graph reductions and Python DP are not fully formalized. Independent mathematical/priority review remains open.

Separately, a family of simple biconnected four-edge-connected 8-regular graphs has a four-edge cut on which **all four** local resistance reserves tend to zero simultaneously. The same holds with one degree-six root. This rules out a positive uniform lower bound even for the SUM of the four local reserves. It does not rule out a global reserve coupled across other cuts/edges.

Neither theorem is a complete solution of the unrestricted degree-eight problem or the original problem, and neither changes the original-solution count. General cores with triangles, nonunit metric paths, and arbitrary nested series classes remain distinct obligations.

## 1. Target and electrical reduction

Use the exact rooted-cap variational principle of [Agent 82](even-cap-variational-agent82.md) and its incoming-current cross-score Jcross(B,a), before subtracting (n-1)/8. Put

    c = 1156379/17539800,
    M_0=0, M_i = i*(-4172173/26309700) for i=1,2,3,
    h_b = 1/8+c-M_(4-b/2),
    R = 21711973/26309700.

Then h_2=2/3 and h_b-M_(b/2)=R for b=2,4,6. The required local inequality is Jcross(B,a) <= sum_v h_deg(v)-R. By positive-semidefinite target-star contraction Jcross<=J0, where J0 is the unmodified point-root squared port score. The exact KKW two-forest identity, as in [Agent 82's metric-reserve proof](metric-reserves-agent82.md), gives

    3 J0 = sum_e w_e^2 + E_T sum_(e in T) 2/c_e(T).

Here w_e is the unit-resistance effective resistance, also the uniform spanning tree inclusion probability, and c_e(T) is the edge boundary of either component of T-e. Foster's identity gives sum_e w_e=n-1. Thus it suffices to show 3J0 <= 3(sum h_b-R). The graph has n vertices, m edges, degree defect J=sum_v(8-b_v)=8n-2m. Triangle freeness and four-edge connectivity are essential hypotheses.

## 2. Triangle-free leverage and leaf bounds

For any unit edge uv in the triangle-free graph, pad terminal degrees to 8,8 by attaching leaves if needed; pendant additions do not change R_eff(u,v). Excluding each other, the neighbor sets X,Y are disjoint, of sizes 7,7. Set the trial potential f(u)=1, f(v)=-1 and zero elsewhere, with energy 18. Perturb by g=t on X, -t on Y, zero elsewhere. The energy cross term is -28t. Since maximum degree is 8 and there are at most 49 X-Y edges, E(g)<=210t^2. At t=1/15 this yields E(f+g)<=256/15, hence

    w_e >= tau := 15/64.

This is the triangle-free specialization of the exclusive-neighbor argument of [Agent 134](non-twin-edge-resistance-agent134.md), with explicit padding for variable degree. If an endpoint has degree at most 6, pad degrees to 6,8 instead. Sizes 5,7 give baseline energy 16, cross term -24t and E(g)<=166t^2. At t=6/83 the resulting resistance bound is 83/314.

For a degree-b vertex the UST transfer-current matrix restricted to its star is a positive contraction with eigenvalue 1: the signed incidence vector at the vertex belongs to the cut space, onto which the full transfer-current matrix projects. The star-degree probability generating function is det(I+(s-1)K_star), by the matrix-tree theorem (or transfer-current identity). Consequently its leaf probability is the product of 1-lambda over the other b-1 eigenvalues. AM-GM and the trace lower bound b times the corresponding edge floor yield

    P4 = 1,
    P6 = (693/785)^5,
    P8 = (7/8)^7.

These are upper bounds, not asserted equalities. The same leaf principle was used by Agent 117; the specialized leverage floors are what strengthen it here.

Every edge crossing a cut of size four has w_e>=3/10, without a triangle-free assumption. Here is a short independent scalar specialization of the electrical cut bound. Write x,y for the other crossing incidences at u and v, z=3-x-y. Contract each shore except its terminal, and add conductance to make the noncrossing terminal capacities A=7-x and B=7-y. Fictitious shore nodes can be added if a shore is a singleton. The other conductances are x, y and z. These operations only lower resistance. Set u=1,v=0, L=A+y+z, H=B+x+z, d=LH-z^2. The two other voltages are (AH+zx)/d and (xL+zA)/d. Total current is 1+A(1-U)+x(1-V). The ten nonnegative integer pairs x+y<=3 have minimum reciprocal current 3/10; the attached exact checker evaluates all ten. Put epsilon=3/10-tau=21/320.

## 3. Mantel cut packing

For any nonempty proper subset of mass s and defect j, its boundary D satisfies

    D >= 4,   D >= F(s)-j,   F(s)=8s-2 floor(s^2/4).

Indeed the induced triangle-free graph has at most floor(s^2/4) edges: for each edge its two endpoint degrees sum to at most s, so sum of squared degrees <=s times the edge count; Cauchy-Schwarz proves Mantel's inequality.

For a fixed spanning tree T, select fundamental cuts of size at most K and contract each component left by deleting those tree edges. The quotient is a tree Q. The boundary of a connected union of quotient nodes is at most K times the number of Q-edges leaving it, because each crossing original edge crosses one of those selected tree cuts. All masses and defects add.

### 3.1 Size-four reserve (including singleton cuts)

Select every size-four cut; let q4 be their count and M4 the number of omitted original edges crossing quotient nodes. Every omitted edge so counted crosses a size-four cut; its leverage excess is at least epsilon. With Dtau=sum_e(w_e-tau)(1-w_e) we obtain Dtau>=epsilon E M4, because each omitted-edge event has probability at most its omission probability.

Let A4=1/6-epsilon=97/960 and k4=97/4096. If q4>0, the quotient boundary sum is 2(q4+M4), so

    q4/6-epsilon M4
      = sum_X [A4-epsilon(D_X-4)/2]-A4-2epsilon.

For mass s>=16 the bracket is at most A4*s/16. For 1<=s<=15, interpolate in j between j=0 and j=F(s)-4, and use the trivial A4 bound for larger j. At j=0 the bracket is at most A4-epsilon(F(s)-4)/2 <= A4*s/16. At j=F(s)-4, A4<=A4*s/16+k4*j. These two finite scalar inequalities are checked exactly in the certificate. Thus, for every T (including q4=0),

    q4/6-epsilon M4 <= U4 := max(0,A4*n/16+k4*J-A4-2epsilon).

### 3.2 Nonsingleton cuts of size at most six

Let q6 count selected cuts with both shores of size at least two, K=6. Assume q6>0. In Q every leaf has mass >=2. Put r=4/19, k=15/19. A leaf of mass s has gain 1-r*s <= 1-16r+k*j: for s>=16 this is immediate; for 2<=s<=15 use j>=F(s)-6 and r(16-s)<=k(F(s)-6).

Call degree-two nodes of mass >=15 large. Suppress every other degree-two node, so the skeleton has L leaves, A large degree-two nodes, U branch nodes (degree >=3), U<=L-2, and L+A+U-1 edges. Along each suppressed chain greedily group consecutive nodes until their total mass first reaches at least two. Every completed group has at most two nodes and mass 2..15. Its boundary is at most 12. For mass 2..14, F(s)>=14, hence j>=2 and group gain (node count minus r times mass) <=2(1-r)=2k<=k*j. At mass 15 the gain is negative. The remainder on each chain has mass <=1 and gain <=1-r. Groups and leaves are disjoint.

Summing all gains minus 1 (q6 is number of quotient nodes minus 1), we obtain

    q6-r*n <= (2-17r)L+(2-16r)A+2(1-r)U-(1-r)-1+k*J
            <= -94/19+k*J.

In the last inequality use r=4/19, U<=L-2 and the nonpositive A coefficient. Therefore

    q6 <= U6 := max(0,(4n+15J-94)/19).

### 3.3 Nonsingleton cuts of size at most eight

Use the same argument with K=8, r=3/10, k=13/20. Leaves have gain <=1-15r+k*j: for 2<=s<=14 use j>=F(s)-8 and r(15-s)<=k(F(s)-8). Large degree-two nodes have mass >=14; suppress the others. Group consecutive small nodes until mass first reaches three, so a group has at most three nodes and mass 3..15. Its boundary <=16. For masses 3..13, F(s)>=20, j>=4 and group gain <=3(1-r)<=4k. For masses 14,15 the gain is negative. The remainder has mass <=2 and gain <=2(1-r). Hence

    q8-r*n <= (3-17r)L+(3-16r)A+3(1-r)U-2(1-r)-1+k*J
            <= -33/5+k*J,

and

    q8 <= U8 := max(0,3n/10+13J/20-33/5).

This deterministic cut packing uses the induced Mantel bound, not a random-graph assumption or a bound on the number of possible cuts in the graph.

## 4. Two exact score bounds and an unbounded-order tail

Let a,b,z be the counts of degrees 4,6,8, respectively, and n=a+b+z, m=2a+3b+4z. Define L6=a P4+b P6, L8=L6+z P8. The expected number of singleton fundamental cuts of size <=6 or <=8 is at most the corresponding L. Every cut size is even and >=4. Telescope 2/c at cut thresholds:

    2/c <= 1/4 + (1/12) 1_(c<=6) + (1/6) 1_(c<=4),
    2/c <= 1/5 + (1/20) 1_(c<=8) + (1/12) 1_(c<=6) + (1/6) 1_(c<=4).

Also sum w^2 = (1+tau)(n-1)-tau*m-Dtau. Absorb the size-four contribution by Section 3.1. The result is

    3 J0 <= V8 := (1+tau+1/4)(n-1)-tau*m+U4+(U6+L6)/12,
    3 J0 <= V10 := (1+tau+1/5)(n-1)-tau*m+U4+(U6+L6)/12+(U8+L8)/20.

Both bounds apply simultaneously. For large n, drop the negative constants inside U4 and U6. This proves

    3 sum_v h_b - 3 J0 >= 1+tau+1/4 + sum_v g_b,

where the per-vertex coefficient is

    g_b=3h_b-[(1+tau+1/4)-tau*b/2+A4/16+k4(8-b)
                     +(4/19+(15/19)(8-b)+P_b*1_(b<=6))/12].

Exact values:

    g4 = 7258393/166628100,
    g6 = 20132110881145875603193/1017247141803971308800000,
    g8 = 29185963/14218931200.

All are positive, g8 is the smallest, and 483*g8+1+tau+1/4 >= 3R. Thus the local dual holds for all n>=483. This is an analytical tail for arbitrary degree mixture.

## 5. Exact small-order completion

For n<483 it suffices to consider the finite profiles satisfying a+b>=1, a,b,z>=0, m<=floor(n^2/4), and sum_v g_b<=3R-(1+tau+1/4). If the last inequality fails the analytic bound already proves the target. The lower limit n>=5 follows from minimum degree four (Mantel prunes more). Exact integer scaling of the positive rational coefficients enumerates 100,211 profiles. Test min(V8,V10)<=3(a h4+b h6+z h8-R); only 1,477 fail this first sufficient bound.

First sharpen U6,U8 to zero whenever no smaller shore mass s in [2,floor(n/2)] can meet both Mantel boundary conditions. The allowed j lies between the minimum and maximum defects of any s vertices (choose from the degree histogram), and must also satisfy F(s)-K<=j<=J+K-F(n-s). An empty intersection for every s proves that no nonsingleton fundamental cut of size <=K exists. This leaves 1,072 profiles.

For these use a rigorous laminar packing DP, rather than a graph census. Root any T at a centroid, so the away shore of each tree edge has mass <=floor(n/2); its vertices form a rooted subtree. Selected smaller shores are consequently laminar (nested or disjoint). Let a candidate shore type (x,y,w) record counts of degrees 4,6,8 and let s=x+y+w, j=4x+2y. Enumerate all types within the full profile, s>=2, s<=floor(n/2), with both F(s)-j<=K and F(n-s)-(J-j)<=K.

For each type, its maximal number of selected subshores is bounded by one plus the optimal packing of strictly smaller candidate types after removing one vertex of any available degree type. This is because the top vertex of a rooted subtree belongs to none of its proper descendant subtrees, and maximal proper selected descendants are disjoint. A forest packing with a resource vector (x,y,w) is the maximum of zero and, over every fitting scored candidate type, that score plus the packing of the remaining resource vector. Unused vertices are allowed. Compute types by increasing total mass: the resource vector for computing a type's score has mass one less, so it only uses previously computed scores. Memoization remains valid as newly appended types cannot fit any earlier resource vector. Induction proves this relaxation bounds every actual laminar family; it may count impossible families, which is safe for an upper bound. The forest packing for the full degree histogram bounds qK; use the smaller of it and UK.

The exact [Python certificate](../sims/nb_triangle_free8_agent97.py) proves all 1,072 last-stage profiles satisfy min(V8,V10)<=the target. The largest last-stage n is 47. Its smallest passing last-stage margin is 16278401/1122547200 at (n,a,b)=(44,6,0). All branching and arithmetic comparisons are integer or Fraction; there is no tolerance, graph sampling, or floating-point decision. The first two stage minima are also printed. The proof covers all n. The [Lean scalar checks](../sims/NBTriangleFree8Agent97.lean) check edge floors, potentials, positive slopes and tail, chain constants, and node/leaf inequalities with only propext, Classical.choice, Quot.sound; run lean --error=warning on Lean 4.36.0-rc2.

This completes the stated local-dual subclass. It leaves triangles and nonunit metric cores unresolved; in particular this is not an unrestricted D=8 coefficient.

## 6. A whole four-cut can have vanishing total edge reserve

For each integer L>=1 construct a loopless quotient multigraph H_L as follows. On each of two sides put two centers joined by two parallel edges. Each center is the start of two disjoint arms, each consisting of L consecutive triple-edge bundles and ending at its own terminal. Join corresponding terminals across the two sides by a single edge, giving exactly four crossing edges e_1,...,e_4. Each center has quotient degree 8, arm interior vertices degree 6, and arm terminals degree 4. The quotient is connected and Eulerian.

It is four-edge-connected: a cut crossing a triple bundle already has >=3 edges, hence >=4 by parity; otherwise each center and its two complete arms belong to the same shore. The reduced graph on the four centers is a doubled four-cycle (two central bundles and two pairs of crossing edges), with mincut four.

Replace each quotient vertex of degree D by a copy of K9 with D/2 disjoint matching edges removed; assign each of the D deficient vertices as a distinct port for one incident quotient edge. Connect the assigned ports. The resulting graph G_L is simple and 8-regular. Every induced atom has mincut at least 7: on the smaller side of size s<=4 its internal boundary is at least s(9-s)-s>=7. Thus any cut splitting an atom has >=7 edges and all atom-union cuts have >=4. Each atom remains connected after any one vertex deletion, and removing one port deletes at most one quotient edge; the quotient remains connected. Hence the graph is biconnected as well.

Fix any of the four crossing single edges e_i=uv, and delete it. Each of the L triple bundles in its left arm separates u from v in G_L-e_i; each of the L bundles in its right arm also does. The 2L cutsets are pairwise edge-disjoint. Every unit u-v flow has net current 1 across each, and energy >=1/3 on each by Cauchy-Schwarz. Thomson's principle gives R_alt(e_i)>=2L/3. Inserting the direct unit edge in parallel gives

    w_(e_i) >= 2L/(2L+3),      1-w_(e_i) <= 3/(2L+3).

The endpoints have disjoint exclusive neighbor sets and no edges between those sets: the four single edges attach to distinct terminal atoms. Therefore they are precisely anticomplete residual edges of Agent 134's argument. On the displayed four-cut,

    0 <= sum_(i=1)^4 (w_(e_i)-2/9)(1-w_(e_i))
       <= 28/[3(2L+3)] -> 0.

The same construction can be a valid degree-six rooted cap: in one center atom choose its unique unported vertex a, and two endpoints u',v' of a deleted matching edge. Delete au',av' and restore u'v'. Now a has degree six, all other vertices still have degree eight. The modified atom has internal missing maximum degree at most two, and internal mincut >=6 by s(9-s)-2s>=6. It stays connected upon any one vertex deletion; all quotient and cutset arguments are unchanged. The four crossing reserves still vanish together.

This strengthens Agent 134's one-edge nested example: neither pointwise nor whole-cut uniform positive local-reserve bounds are viable, even for simple rooted four-edge-connected blocks. A valid general proof must charge the long triple-bundle routes or their correlated forest-cut costs, rather than insist on a positive sum of the four local reserves on an isolated cut. The construction is an exact analytic obstruction to that proposed method, not a counterexample to the local dual.

## 7. Recommended bifurcation of #4444

Retire proof-search for triangle-free simple unit four-edge-connected D=8 blocks, conditional on independent review of this certificate. Retire the uniform four-cut local-reserve approach (the explicit family disproves it). Separate the remaining D=8 work into (i) unit cores with triangles, especially dense near-clique atoms, and (ii) arbitrary metric nonunit/nested-series cores with incidence compensation. Keep D=5 low-connectivity and odd-degree tasks in their own lanes; do not close the umbrella merely because one subclass is completed.
