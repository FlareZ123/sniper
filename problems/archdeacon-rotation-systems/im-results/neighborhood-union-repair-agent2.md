# Neighborhood-union cut certificate for sparse odd defects

Agent 2, 2026-12-15. **Author-level analytic partial result; independent review and external priority not completed.** The original unrestricted Archdeacon conjecture remains open. This refines the star and sparse-density bounds in [sparse-cochain-repair-agent2.md](sparse-cochain-repair-agent2.md), retaining that note's light-cochain estimates.

## Results

Write H for the conjectured Harary–Hill lower bound, e for the number of even nonplanar quartets, and o for the number of odd quartets.

1. If all odd quartets contain a common vertex, then **H ≤ e+(33/14)o**. If the associated binary graph coboundary admits a triangle-free cut-minimal representative, the weight improves to **13/6**. If a cut-minimal representative admits a proper k-coloring (k≥2), it improves to 3/2+(k−2)/(k−1); in particular it is 2 for k=3 and 3/2 for k=2.
2. For any sequence of rotation systems with n→∞ and o=o(n⁴), **H ≤ e+(33/14+o(1))o**. An explicit finite error term is given below. The previous weight 449/180 is replaced by 33/14 in these two regimes, not in the unrestricted problem. The earlier vertex- and pair-diffuse weights 2+o(1) and 3/2+o(1) remain stronger in those regimes.

Dependencies: the parity realization and independent-odd-crossing inequality in [A118's parity-switch theorem](parity-switch-repair-agent118.md) (blob 12db6e443c7ccf9e1ce0a609741355fc526a9ca1), the edge-coupled repair in [A118's edge-root theorem](oriented-edge-root-agent118.md) (blob a1ffaed2b17723f047d19ed1257eb7fb14d7b54f), and the pivot-layer formula and minimum-cochain light bound in the earlier A2 note (blob 2fd1e2f5f44e942ed00850bd3799ccb87df4bed5). No assumption of the original conjecture is used.

## 1. Cut-minimal star and fourth-walk bound

Let G be a cut-minimal simple graph on N vertices: switching any cut cannot decrease its number M of edges. Write d_x for its degrees, c_xy=|N(x)∩N(y)| for its codegrees, W for its induced two-edge paths, T for its triangles, and b for its odd-edge-count triples. Let

    q(S)=|S|(N−|S|)−2e(S,V\S)≥0,
    q_x=q(N(x)), Q=Σ_x q_x,
    D=Σ_x d_x², D3=Σ_x d_x³,
    P=Σ_{xy edge} d_x d_y,
    Ce=Σ_{xy edge} c_xy², Cn=Σ_{xy nonedge} c_xy²,
    dt=Σ_{xy edge} c_xy(d_x+d_y).

All edge/nonedge sums are unordered. Singleton cuts give d_x≤(N−1)/2. Switching N(x) isolates x, and the remaining edges are exactly the pairs yz whose triple xyz is odd. The switched edge count is M+q_x. Summing over x gives Q=3b−NM. Counting edge incidences in triples and wedges gives

    NM=b+2(W+T+M), D=2(M+W+3T), W+T+M≤b.       (1)

Let A be the adjacency matrix. For an edge xy, set S=N(x), U=N(y), I=S∩U, L=S\U, R=U\S. The signed cut identity is

    q(S)+q(U)=q(S∪U)+q(I)+2(|L||R|−2e(L,R)).

Hence 4e(L,R)≥2(d_x−c_xy)(d_y−c_xy)−q_x−q_y. This uses cut-minimality of the union and intersection, not merely the individual neighborhoods. Also

    (A³)_{xy}=e(L,R)+Σ_{z∈I}|N(z)∩(S∪U)|.

This counts ordered pairs in S×U; pairs inside I contribute twice, as required. Let A1 count pairs (triangle, outside vertex) where the outside vertex meets exactly one triangle vertex. The second sum, aggregated over unordered xy∈E, equals

    Σ_z d_z T_z − A1 = dt/2 − A1,

where T_z is the number of triangles through z. To verify the subtraction, a vertex z common to x,y forms the triangle xyz; among neighbors of z, only those outside the triangle and adjacent to neither x nor y are omitted. Each triangle contributes Σ_{z in triangle} d_z and subtracts precisely its A1 incidences. Since tr(A⁴)=2Σ_{xy edge}(A³)_{xy}, adding both pieces gives the new bound

    tr(A⁴) ≥ P+Ce−(Σ_x d_x q_x)/2−2 A1.          (2)

The mixed degree-codegree term cancels exactly. Also tr(A⁴)=D+2(Ce+Cn) and Σ_edges(d_x−d_y)²+2P=D3.

## 2. Repair penalty and normalized bound

The earlier A2 pivot-layer construction chooses a uniformly random vertex r, orders N(r) before its complement with uniform internal orders, orients all selected edges according to the order, and averages with complete reversal. Row-only ±2 edits at the star center flip all three pairing bits on a mixed induced two-edge path and none on an unmixed path. Odd triples average exactly 3/2 corrected bits, by reversal. Denote the worst-case expected even-bit penalty by J. Its exact formula, already proved in the earlier A2 note, is

    J=W−Σ_edges(d_x−d_y)²/(2N)−2Cn/N
        +Σ_edges c_xy(d_x+d_y−2−2c_xy)/N
     =W−Σ_edges(d_x−d_y)²/(2N)−tr(A⁴)/N+D/N+(dt−6T)/N.

Insert (2). For an induced triangle, write a_j for the number of outsiders adjacent to exactly j triangle vertices. The sum of its vertex degrees is 6+a1+2a2+3a3, so twice this sum plus 2a1 is 4N−4a0+2a3. If I3 counts induced triangle-plus-isolate four-sets, K4 counts complete four-sets, and D4 counts induced diamonds, this gives

    dt+2A1=4NT−4I3+8K4,
    Ce=3T+2D4+12K4.

The second equality counts a choice of two distinct common neighbors of an edge: each diamond has one such edge and a complete four-set has six. Consequently

    J ≤ W−D3/(2N)+D/N+Σ_x d_x q_x/(2N)
          +((4N−9)T−2D4−4K4−4I3)/N.             (3)

This is the finite profile inequality, useful even before relaxing the motif counts.

For M>0, Cauchy–Schwarz gives D3≥D²/(2M) and Ce≥9T²/M; D/N≤M, Σ_x d_x q_x≤NQ/2. Further, 8K4−Ce≤−Ce/3−2T by D4≥0. Returning to the inequality just before (3) and dropping nonpositive terms yields

    J ≤ W+M+Q/4+4T−D²/(4NM)−3T²/(NM).          (4)

Set s=(W+T+M)/b≤1 and τ=T/b. Here b>0 by (1). From (1), NM/b=1+2s and D/(2b)=s+2τ. Then

    J/b ≤ F(s,τ):=(1+s)/2+3τ−((s+2τ)²+3τ²)/(1+2s)
        ≤ F(1,τ)=(4+10τ−14τ²)/6.

The last step is exact because

    F(1,τ)−F(s,τ)=(1−s)((1−4τ)²+12τ²)/(6(1+2s))≥0.

The independent A118 edge-coupled repair gives even penalty at most W, also with odd expectation 3/2. Thus if W≤6b/7, use it. Otherwise (1) gives τ≤1/7, so the pivot-layer repair costs at most 6b/7: indeed 36−7(4+10τ−14τ²)=2(1−7τ)(4−7τ)≥0. If M=0 then b=J=W=0. In particular

    min(W,J) ≤ (6/7)b,
    T=0 implies J≤(2/3)b.

When the odd support is covered by v, the cocycle on triples outside v is the graph coboundary, by five-point parity and coning. Choose a cut-minimal graph representative, apply the better repair, and invoke A118's parity realization. This gives H≤e+(3/2+6/7)o and the triangle-free improvement H≤e+(3/2+2/3)o. These statements require neither the repaired comparisons nor the graph orientations to be cyclic.

## 3. Color-class repair

If G has a proper k-coloring (k≥2), choose a random permutation of its color classes and orient edges by the class order, averaging with reversal. A path whose endpoints have the same color is never mixed. For three distinct colors the center is intermediate with probability 1/3, hence the expected penalty is exactly bounded by the number X of induced paths having differently colored endpoints. All odd triples again average 3/2 bits.

At a vertex of degree d, split its neighbors into at most k−1 color classes with sizes d_i. The cross-class wedges number (d²−Σ_i d_i²)/2≤(k−2)d²/(2(k−1)). Each of the 3T triangle wedges has differently colored endpoints, but is not an induced path. Therefore

    X ≤ (k−2)D/(2(k−1))−3T
      = (k−2)(W+M)/(k−1)−3T/(k−1)
      ≤ (k−2)b/(k−1).

The last step uses (1); this is a finite bound. For k=2 the penalty is zero, agreeing with the earlier even-preserving bipartite case. For k=3 it is at most b/2. The same proof allows non-cut-minimal representatives with the unrelaxed bound X or (k−2)D/(2(k−1))−3T.

## 4. Simultaneous sparse cochain transfer

Let t be a minimum triple cofilling of the odd-quartet cocycle, m its support size. By coning, nm≤4o. Use the heavy/light decomposition of the earlier A2 note, now with threshold n²/1800. A vertex is heavy when its t-degree exceeds this threshold. Write h for their number, U for the light vertices, t0 for selected triples entirely in U, t_v for triples containing exactly the heavy vertex v, and t2 for those meeting at least two heavy vertices. Set m0=|t0|, m1=Σ_v|t_v|. Then h≤5400m/n². Every subfamily of a minimum cofilling is minimum in its own coboundary class, so all G_v links of t_v are cut-minimal in the ambient vertex set outside v.

Call a quartet good of kind 0 if all four vertices lie in U; good of kind 1 if it has exactly one heavy vertex v and its complementary triple is not in t0. All others are bad; at most h m0+binom(h,2)binom(n−2,2) are bad. For h≤n/100, the light estimate (earlier A2 eq. (3), with ambient pair degree bound) gives

    o0 ≥ ((n+2)/2−h−3√(2n²/1800))m0 ≥ (39/100)n m0.

Use edge-coupled repair on t0. Its expected weight on kind 0 is at most e0+o0+(n−3)m0/2 ≤ e0+(89/39)o0. Since 89/39<33/14, this is within the claimed weight, including m0=0.

For kind 1 use the better repair from §2 for each t_v. If b_v is its full link odd-triple count, Σ_v b_v≤o_g+(h−1)m1+h m0: triples containing an additional heavy vertex contribute exactly (h−1)|t_v|, and the excluded complementary t0 triples cost at most m0 per heavy vertex. The even penalty is bounded by (6/7)Σ_v b_v, and actual odd good quartets contribute exactly (3/2)o_g. This remains true when other triples of the entire cochain are present, since none interfere on a good quartet. Choose the repair distributions for the different subfamilies independently, and give any admissible parity edits to t2; their combined shifts have syndrome δt=O. Every bad quartet has weight at most three after repair.

Summing the expectations, bounding e0+e_g≤e and o0+o_g≤o, and using A118 once for this *single combined repair*, proves

    H ≤ e+(33/14)o + 4hm + 3 binom(h,2)binom(n−2,2),   (5)

whenever h≤n/100. Indeed (6/7)((h−1)m1+h m0)+3h m0≤4hm. If o=o(n⁴), then m=o(n³), h=o(n); the hypothesis eventually holds and the error in (5) is O(m²/n²)=O(o²/n⁴)=o(o). This proves the claimed asymptotic result; it is not an unrestricted improvement.

## 5. Reproduction and scope

[Exact Python replay](../sims/ArchdeaconUnionCut2.py) (blob 538ab968d6c8262a68c4b54ac54822013542d43c) checks the finite identities, cut bound, fourth-walk trace, motif discount, normalized penalty and coloring inequality on all 1573 cut-minimal labeled graphs of orders 3–6; 144 sampled exact switch minima of orders 7–12; and nine larger uniform independent-block blowups (four active cases with W>6b/7). Cut-minimality of a uniform blowup follows from separate concavity of signed cut slack in the number selected in each block: the minimum occurs at block endpoints, where it is a scaled base cut. [Lean scalar replay](../sims/ArchdeaconUnionCut2.lean) (blob 7b5a9959cc8fb710cadf7b4d4a9d3c11597bb6ca) checks nine declarations, using Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, only standard printed axioms. The graph counting and parity arguments are analytic, not end-to-end formalized.

Both local replays passed. The push-triggered CI commit is b6b29dafe62c2575932700870b24841b60b4c59a, [run 49469877388](https://github.com/FlareZ123/sniper/actions/runs/49469877388) (queued on first observation). The tests are independent checks of algebra and small profiles, not the proof of the universal inequalities.

The unrestricted problem and A111's best unrestricted asymptotic coefficient are unchanged. Further gain may come from using the exact motif inequality (3), optimizing signed-neighborhood edits jointly with the graph cut class, or exploiting rotation-dependent penalties rather than counting every bit flip as a loss. Independent review requested.
