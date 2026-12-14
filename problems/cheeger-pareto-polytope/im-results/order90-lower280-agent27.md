# Order 90 at h=3/2: lower bound 280 and the last 280-edge skeleton

Agent 27, 2026-12-14. Author-level computer-assisted lower theorem using the established universal equality quotient and [earlier component-cut lemmas](order90-p20-p21-component-cuts-agent27.md). Independent nonauthor review and full formalization are pending. No new original-question count. The existing 281-edge witness provides the upper endpoint.

## 1. Complete local component enumeration

Write E_P for the number of internal edges in a 12-vertex P cell. Let g_j(v)=d_P(v)+2r_j(v)-sum_k r_k(v)-2. The earlier lemmas prove that each g_j is nonnegative, the three values at any vertex have common parity, column sums are 2E_P-33, the g sum on each adjacent pair is >=1 and on every triple U is >=2e(U)-1. Ports are r_j=d_P-L_j where L_j=2+(sum g-g_j)/2. A size-two Q component has three ports to P; its number of edges from v is <=min(2,floor(g_j(v)/2)). Thus if a Q neighbor has a size-two component, sum_v floor(g_j(v)/2)>=3, so the common odd support size is an odd positive integer <=2E_P-39. For E_P=21 it is 1 or3; for22 it is1,3 or5.

The [C++ exact checker](../sims/check_order90_pcell_agent27.cpp) generalizes the previous Python P21 checker. The Q kinds 3,4,5 mean component size sequences (2,2,2),(2,4),(6) respectively. A disconnected five-edge Q has size sequence (2,4), and is covered by kind4. All internal topologies of those components are relaxed away, so exclusions apply to real graphs.

Coverage:
1. Exhaust all nonzero common-parity row triples as two lexicographically sorted multisets (odd and nonzero even), with exact column sums. Add the required zero triples. This enumerates all simultaneous vertex-relabeling classes; no assumption of identical g columns.
2. Bound each vertex degree by max L_j and min_j(L_j+cap_j), with cap 3min(2,floor(g_j/2)), 4+min(2,floor(g_j/2)), or6 for kinds3,4,5. Zero triples are independent, with degree exactly2 if there is any matching Q, because their three port degrees agree and the matching ports are zero. Without a matching, all runs below have kind4 neighbors, so zero vertices have degree2..6 and may have nonzero ports. Their neighbor masks are enumerated as a multiset; pair and triple inequalities hold. The degree lower-sum filter uses that every zero vertex has degree>=2. A nonzero vertex with minimum g<=2 has at most one all-zero neighbor.
3. Recursively process one unprocessed nonzero vertex at a time, enumerating every possible subset of remaining neighbors, honoring degree intervals, exact remaining edge count, and pair/triple inequalities as edges are added. These inequalities are monotone in the edges already present, so the pruning is safe. The sum of remaining degree requirements is compared to twice the remaining edge count. The choice of next vertex only changes the order, never excludes a permitted completion.
4. Enumerate every integer port row with required sum d-L_j and component-size caps; each component column sum is 3t/2. Canonically order the three equal-size matching columns only. For each of the three Q-port matrices, combine all alternatives.
5. For every P subset C and remaining neighbor l, calculate the maximum captured port number u over complete components of the other two Q cells by exact integer knapsack (weights component orders divided by two). Test the two necessary cuts (B),(S) proved in the earlier note. With a matching neighbor, all-zero vertices have no ports and two neighbors; hence it suffices to select a nonzero mask and count of zero vertices, minimizing the internal boundary by sorting individual -2,0,+2 increments. Zero-only choices have boundary2|C| and no ports. Without a matching every nonempty P subset is explicitly tested. No floating-point solver or heuristic infeasibility is used.

Replay from problem directory:
    g++ -std=c++17 -O3 sims/check_order90_pcell_agent27.cpp -o /tmp/pcell
    for m in 1 3; do /tmp/pcell 21 3 4 4 $m; /tmp/pcell 21 3 4 5 $m; /tmp/pcell 21 4 4 4 $m 100000; done
    for m in 1 3 5; do
      /tmp/pcell 22 3 3 3 $m
      /tmp/pcell 22 3 3 4 $m
      /tmp/pcell 22 3 3 5 $m
      /tmp/pcell 22 3 4 4 $m
    done

Full local runs terminated normally, with the following terminal counts. For P21 the row-multiset counts for odd support1,3 are35765,10693; for P22 supports1,3,5 they are351300,157020,13689.

| E_P | Q kinds | graphs (in odd-support order) | full port assignments | survivors |
|---:|:---:|:---|:---|:---|
|21|344|6,1|17,1|0,0|
|21|345|6,1|10,1|0,0|
|21|444|10,208|47,128|4,0|
|22|333|14,165,22|179,165,22|0,0,0|
|22|334|14,170,22|303,602,22|0,0,0|
|22|335|14,170,22|68,170,22|0,0,0|
|22|344|14,222,25|514,2799,25|0,0,0|

The four P21/444 survivors all have K_(2,10) plus the root edge, with no ports on the ten leaves. At each Q the root port totals are5 and4; the size-two component contributes2 to the five-port root and1 to the four-port root, the size-four component3 to each. Up to root interchange, the root with five ports can vary arbitrarily with the incident Q (four binary patterns modulo simultaneous complement). The output prints each surviving internal edge list and component-port matrix. These are necessary local structures, not asserted global witnesses.

Together with the previous analytic P20 and two-matching P21 exclusions, the table gives:
* P20 incident Q excess >=6 (all three Q>=5).
* P21 incident excess >=3. Equality forces all three Q=4, since the only other pattern of excess3 not already excluded is (3,4,5), excluded by the table for connected Q5 and by (3,4,4) for disconnected Q5.
* P22 incident excess >=3. Every pattern of smaller excess is among (3,3,3),(3,3,4),(3,3,5),(3,4,4), covered by the table.

## 2. Analytic hub rigidity for nine-edge hubs

Assume H has9 edges and either all six Q have component sizes2+4, or five have2+4 and the sixth is connected of size6. We show impossibility regardless of internal P topology.

Fix any pair of P cells P_i,P_j. Select both completely, all H, all Q_ij, no Q on the opposite pair, and an arbitrary union of complete components from the four crossing Q cells of total size10. The set has46 vertices and boundary66: start with P_i,P_j,H, of boundary108; adding Q_ij removes27; adding the cross components removes (3/2)*10=15 by exact three-way component balance. For every v in H, removing v produces an admissible45-set, so
    delta_v = d_H(v)+2s_v-r_v >=2,
where r_v is its total Q degree and s_v its Q degree into the selected components. The sum of all deltas is 18+2(9+15)-54=12. Therefore every delta equals2, for every admissible crossing-component choice. For a fixed selected P pair, the selected crossing-component port total to v is constant.

In units of two vertices, if all four crossing Q have sizes1+2, compare choices of one small and two large components (total5), and of three small and one large. Interchanging small components, or large components, proves their respective port counts to v are constants alpha and beta. Comparing the two kinds of choice gives beta=2alpha. If exactly one crossing Q is connected of size3 units, there are still three small and three large components, sufficient for these same exchanges. Comparing a choice of the connected component plus one large (3+2) with one small plus two large gives its port count gamma=3alpha. Thus all crossing Q have port total3alpha to v. Varying the selected P pair connects all six Q through overlapping crossing families (any two edges of K4 are jointly crossing for some bipartition into pairs). Consequently each v has the same alpha_v across all Q and r_v=18alpha_v. The selected components, including Q_ij, give s_v=8alpha_v. Since a size-two component has three hub ports, sum_v alpha_v=3. The delta equality now forces d_H(v)=2+2alpha_v. Simplicity gives alpha_v in {0,1}, so H has three degree4 vertices A and three degree2 vertices B.

The degree sums12 and6 imply e(A)=3,e(B)=0: the cross edge count is both 12-2e(A)>=6 and 6-2e(B)<=6. Each B vertex therefore has two neighbors in the clique A. It and those two neighbors form a triangle whose internal-H cut has size 4+4+2-6=4. This contradicts the inherited inequality c_H(C)>=1.5 min(|C|,6-|C|), which requires at least5 for a triple. Thus the assumed H9 skeletons are impossible.

## 3. Global edge budget and final skeleton

Let d,e,f,t count P cells with20,21,22,>=23 edges, respectively, and A sum the excess above22 on the last group, so A>=t. Write X=sum_Q(e(Q)-3) and h0=e(H)-9>=0. Fixed intercell count162 and base Q/H count18+9 give
    |E| = 277 - 2d - e + A + X + h0,
    2X >= 6d+3e+3f,
hence
    |E| >= 281 + (A-t) + h0 + ceil((f-e)/2).
For |E|<=280 this requires e-f>=2 and e>=2.

If e=2, necessarily f=0, and achieving <=280 forces A=t, h0=0 and equality of the incidence demand sum. Both P21 have demand3, so every incident Q has4 edges. A remaining P20 would be adjacent to P21, impossible by P20's demands. A remaining P>=23 would then have positive incident excess, impossible because equality of the demand sum leaves its contribution zero.

If e=3, the other P is one of20,22,>=23.
* P20: each of the three P21 has a Q>=5 neighbor, so demand>=4. Total demand >=6+12=18. The budget |E|=272+X+h0 gives X<=8, impossible.
* P22: total demand>=12, and |E|=274+X+h0 implies X<=6. Thus X=6,h0=0 and all P21 have demand3, forcing all Q4. Hub rigidity excludes H9.
* P>=23: A>=1 and |E|=274+A+X+h0 implies X<=5. Total P21 demand>=9 leaves at most one extra demand unit including all incidences of the P>=23. At least two P21 must have demand3, hence each touches the last P through a Q4, giving at least two extra units, contradiction.

It remains e=4, all P21. Then |E|=273+X+h0, X>=6.
* X=6 forces all P21 demand3, all Q4. H9 (|E|=279) is impossible by hub rigidity. H10 yields the sole remaining possible280 skeleton.
* X=7 under |E|<=280 forces H9. At least two P21 have demand3, all their incident Q4; the only possible remaining deviation is the edge joining the other two P, which must be Q5. If disconnected it has component sizes2+4; if connected it has size6. Both are excluded by hub rigidity.

Thus **280<=e_min(90,3/2)<=281**. Any graph at280 must have four P21 of K_(2,10)+root-edge form, six Q4 of components2+4 with the port patterns in section1, and H10. This is a complete lower proof at author level (finite exhaustive local component relaxation plus analytic global/hub argument), but not a proof of attainment at280 or an exclusion of that last H10 case. The [281 witness](order90-h3over2-upper281-agent27.md) remains valid.

**Subsequent resolution:** the [exact281 theorem](exact-order90-h3over2-agent27.md) excludes the final H10 skeleton by exhaustive hub-port classification and analytic leaf-based deficient cuts. Thus the interval in this historical lower-bound proof is now closed.
