# Parallel-port contraction certificates and all-even midpoint profiles

**Status (2026-12-15):** proved extension of the relative slack-one port criterion to arbitrary quotient multiplicity, and an exact characterization for fixed matching midpoints on uniform metric subdivisions. Author-level mathematical proof with nine strict Lean arithmetic lemmas and exact graph regressions; independent review and external priority not completed. This is progress toward the prescribed-gate route to Q4, not a resolution of the original conjecture.

## 1. Weighted parallel extension

Use the hypotheses and notation of [relative slack-one port matching](relative-port-agent2.md), **except that the contracted quotient may have parallel edges**. Thus K is simple and connected, thread lengths are positive integers, matched threads are geodesic, and every matched endpoint has at least one unmatched incident edge. For each cluster A there is one chosen mark, either the singleton vertex or an arbitrary integral position on a matched path. Put a_A = shorter port distance to that mark, beta(w) = distance from port w to its own mark minus a_A, F_C(x)=d(x,m_C)-a_C, H_C(x)=F_C(x)-min_B F_B(x), and E_C(w)=F_C(w)-beta(w).

Keep P, R1, and D from the earlier criterion, with R1 interpreted for **every directed unmatched edge**, not just one per neighbor:

* P: E_C(w)>0 for every port w of A and C distinct from A.
* R1: for every directed edge i from cluster A to B with actual ports u_i,v_i and length L_i, define e_i=L_i+beta(v_i)-beta(u_i). For every port w of A, E_B(w)>=e_i-1.
* D: for a skew matched path, with short and long ports u,v and D_A=length-2a_A>0, some C distinct from A satisfies E_C(u)-E_C(v)>=2D_A-1.

For centered matched paths add **DC**: the two port vectors E(u), E(v) must differ on some cluster C distinct from A. This is necessary (otherwise the two distinct endpoints collide) and replaces the automatic discriminator previously obtained from a simple quotient.

Finally impose the following explicit **PC** test for each pair of distinct parallel unmatched edges i,j joining the same clusters, oriented consistently A to B.

1. If e_i,e_j have opposite parity, this pair passes.
2. Otherwise they are equal, and L_i=L_j=L (proved below). Put e=e_i. Form the integer interval
       e-2(L-1) <= p <= e-2, with p congruent to e mod 2.
   Intersect it, for each C other than A,B, with the solution set of
       min(E_C(u_i), p+E_C(v_i)) = min(E_C(u_j), p+E_C(v_j)).
   The pair passes exactly when the intersection has no integer of the required parity.

**Theorem.** Under P, R1, D, DC and PC, the marks doubly resolve the entire integral subdivision. The number of marks remains |V(K)|-|M|, regardless of parallel multiplicity in the quotient. In particular a matching of size at least |V(K)|-c(G) satisfying these tests yields the prescribed-gate budget c(G)+2 by adjoining the gates. Under P and R1, failure of either DC or PC is an actual collision, not merely failure of a sufficient estimate. D is still only a sufficient skew discriminator.

### Proof: the only changed collision cases

The two-exit proof from the earlier criterion holds without assuming the quotient simple. For an interior point on edge i, at distance t from u_i, integrality and R1 in each orientation give the exact coordinates F_A=t+beta(u_i) and F_B=L_i-t+beta(v_i). All other coordinates strictly exceed their minimum by P. A cluster point has its own unique zero; the radius and plateau argument is unchanged with the minimum in the radius formula taken over **all incident directed edges**. Indeed each provides the lower bound H_B>=e_i-1+J and one edge at a port minimizing the exit deficit gives H_B<=e_i+J. For centered paths, DC supplies the strict symmetric-side discriminator directly; swap port names to arrange the strict inequality in the old argument. For skew paths the old D proof needs no quotient simplicity.

Two distinct unmatched interiors with equal codes must lie on edges with the same incident clusters: if both nearest coordinates are zero, those clusters are read off the zero set. Otherwise orient from the unique nearest A; if the opposite clusters B,C differ, put p=H_B(x) and q=H_C(y). R1 at the A port of x gives its exit toward C at cost at least e_j-1>q, whereas the exit through B gives cost strictly greater than p by P. Thus q>p; reversing the argument gives p>q. Contradiction.

It remains to consider interiors on parallel edges i,j oriented from A to B (the orientation need not choose the nearest cluster). Equality of H implies equality of the relative coordinate p=F_B-F_A=e_i-2t=e_j-2s. The direct path gives E_B(u_i)<=e_i, and R1 for j gives E_B(u_i)>=e_j-1; the symmetric bound gives |e_i-e_j|<=1. Therefore equality of relative coordinates implies e_i=e_j and t=s by parity. In the reverse orientation the effective lengths are 2L_i-e_i and 2L_j-e_j and their difference again has magnitude at most one. Since e_i=e_j this implies L_i=L_j.

For any C other than A,B the two-exit formula, after subtracting F_A, reads exactly
       F_C(x)-F_A(x)=min(E_C(u_i),p+E_C(v_i)).
Thus equality of all relative coordinates is precisely the scalar PC system. Conversely every integer p in its intersection corresponds to actual interior positions t=s=(e-p)/2 and gives equal relative vectors, hence a collision. Endpoints are not included in the PC test: they are handled by the cluster proofs. When L=1 the interval is empty. This completes the proof.

### Constant-time scalar intersection

For fixed integers a,b,c,d, the set of real p solving min(a,p+b)=min(c,p+d) is exactly:

| Conditions | Solution set |
|---|---|
| a=c, b=d | all real p |
| a=c, b!=d | p>=a-min(b,d) |
| b=d, a!=c | p<=min(a,c)-b |
| a<c and b<d, or a>c and b>d | empty |
| a<c and b>d | p=a-d |
| a>c and b<d | p=c-b |

This follows by comparing the two increasing pieces and the two constant pieces (also checked in Lean). Every set is an interval, singleton or empty. Intersect by updating two integer bounds; given final bounds lo,hi the intersection contains a correct-parity integer iff lo+(e-lo mod 2)<=hi. This uses O(number of clusters) arithmetic operations per parallel pair, independent of the magnitude of L. Together with weighted shortest paths for the port table, the complete sufficient certificate is polynomial in the encoded kernel and weights. This is a structured simplification, not a replacement for the general compressed verifier and Presburger results of [Agent 121](rooted-conflict-and-presburger-agent121.md).

## 2. Exact uniform midpoint criterion, including the continuum

Let K be connected simple, with a matching M whose matched endpoints all have an incident unmatched edge. Partition its vertices into clusters given by the matched pairs and unmatched singletons. Give each original edge the same positive real length L, and place the mark at the exact midpoint of each matched edge or at each singleton. For original kernel vertex u define the unweighted cluster-distance vector
       f(u)_C = min_{v in C} d_K(u,v).
For an unmatched edge uv define the vector
       f(uv)_C = min(f(u)_C,f(v)_C).
No shortest paths in a contracted graph are intended; distances are in K itself.

**Exact theorem.** These marks doubly resolve every real point of the metric graph if and only if:

* U1: f(u) != f(v) for every matched pair uv.
* U2: f(i) != f(j) for every two distinct unmatched edges whose unordered incident cluster pair is the same.

For each even integer L>=2 the same conditions are necessary and sufficient on the integral L-subdivision. In particular testing the ordinary 2-subdivision with these midpoint marks suffices for every even subdivision and every real scale. There is no need to test the 4-subdivision. The trivial graph with a single vertex is resolved by its single mark.

### Direct proof

The weighted distance at a port u to mark m_C, minus the half-length of the matched cluster (zero for singleton), is L f(u)_C: a path to the midpoint uses one of its two ports. Thus beta=0 and the shifted port table is exactly L f.

For a matched path A let t be the coordinate from u, r=min(t,L-t), and x the corresponding point. Its own shifted coordinate is -r and strictly smallest, while for every C distinct from A,
       H_C(x)=min(t+L f(u)_C,L-t+L f(v)_C)+r.
Since each endpoint is incident with an unmatched edge, min_{C!=A} H_C(x)=L+2r. The lower bound follows from f(u)_C,f(v)_C>=1; equality follows from the adjacent cluster at the nearer port. Hence r is recoverable. For r<L/2 the only possible ambiguity is the symmetric point. If f(u)_C<f(v)_C, the coordinate at t=r is 2r+L f(u)_C and at t=L-r is strictly larger, since each of its two exit terms exceeds that value. U1 excludes symmetry; r=L/2 is unique. If U1 fails, the two endpoints themselves collide. Singleton cluster points have their own unique zero and all other coordinates at least L.

For any unmatched interior uv at t in (0,L), with incident clusters A,B, exact own shifted coordinates are F_A=t, F_B=L-t. Every third cluster C has F_C>=L+min(t,L-t). Therefore precisely the coordinates A,B have normalized values strictly below L, whereas a cluster point has at most one such coordinate. This identifies the unordered cluster pair. Within an orientation A to B, p=F_B-F_A=L-2t identifies t.

For two parallel unmatched edges at the same t, if necessary reverse both orientations so p>=0. Then 0<=p<L. Relative to F_A, the C-coordinate is
       min(L f(u)_C,p+L f(v)_C).
Taking its floor after division by L gives exactly min(f(u)_C,f(v)_C), because 0<=p/L<1 and both profiles are integers. Thus an equal-code pair forces equality of the entire midpoint profile, contradicting U2. If U2 fails, the actual two edge midpoints have identical normalized codes (both A,B zero and the other coordinates exactly L f(uv)_C). This proves necessity and sufficiency over real positions, and on every even integral subdivision since the endpoints and midpoints exist there. QED.

This improves the matching-specific application of the general [midpoint-grid theorem](midpoint-drs-agent2.md), which after introducing midpoint marks could otherwise require a doubling of the already doubled kernel.

### Local certificates and a short-cycle family

The conditions are certified if each matched pair has different sets of neighboring clusters outside its own, and each parallel edge pair has different sets of other clusters adjacent to at least one of its endpoints. This uses only the entries 0 and 1 in the profiles; it is sufficient but not necessary.

For example, every prism K=C_n square K_2 for n>=4 has an explicit perfect matching satisfying U1,U2 (indeed the local certificate). Label upper and lower rows by residues 0,...,n-1.

* n=2k even: match upper pairs (2i,2i+1) and lower pairs (2i+1,2i+2) cyclically. The two ports of a matched pair have rung neighbors in different opposite-row clusters, giving U1. Each rung joins a unique cluster pair. The horizontal unmatched edges join consecutive distinct clusters; no parallel pairs if k>=3. For k=2, the two parallel upper-row edges touch different lower-row clusters via their rungs, and symmetrically for the lower row, giving U2.
* n=2k+1 odd, k>=2: match the rung at residue 0 (cluster R), and in each row match (2i-1,2i) for i=1,...,k. Each same-row pair has different predecessor/successor neighbor clusters, since k>=2; the ports of R have neighbors in different rows. This gives U1. The only parallel pairs are the two rungs between corresponding upper/lower pairs; their external horizontal neighbor clusters at the two ends of the paired positions differ, giving U2.

Hence all these prisms have a continuous DRS of n midpoints, equal to c(K)-1, which remains a DRS in every even uniform subdivision. This is a stronger fixed midpoint construction than the prescribed-gate bound, not a new original Q4 solution (Hamiltonian blocks already have a different known proof route).

For the cube (n=4), exhaustive perfect-matching enumeration finds 9 matchings, 6 certified, all quotients having parallel surplus at least 2. For the pentagonal prism the counts are 11 and 10, again minimum parallel surplus 2. Therefore the simple-quotient requirement genuinely excludes these kernels, not just a poorly chosen matching. The triangular prism and K3,3 do not generally admit such a midpoint certificate; no universal matching existence claim is made.

## 3. Evidence and limits

[Python regression](../sims/parallel_port2.py), exact blob 8496ef5c03c7f95836578886ba46f1411550cc87, depends on [relative_port2.py](../sims/relative_port2.py) (blob 1f0ce1856108476edcd4a4b3a3b9f896c76ecbc4). NetworkX 3.6.1; seed 20261215; 400 weighted trials. 50,421 scalar interval comparisons; 1,614 atlas matching cases (281 certified, 235 with parallels) checked by actual subdivision BFS at L=2,4,8, totaling 247,461 expanded vertices. Of 392 eligible weighted kernels, 936 accepted placements passed exact distance-code and port-table checks (673 parallel, 277 skew); 12 placements accepted before PC but rejected by PC had genuine collisions. 75,873 expanded vertices across those weighted checks. Counts of expanded vertices include rejected instances. These are regressions, not the general proof.

[Lean scalar replay](../sims/ParallelPort2.lean), blob 943f86427996b190a4f0f5e8ff1ec689c35a4c04: nine declarations checked in Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; only propext, Classical.choice, Quot.sound. They cover near-equality of effective lengths, parity, reverse lengths, interval cases, integer floor profile and parity intersection. Full metric graph proof remains prose; no independent approval or novelty clearance.

General weighted matching existence and nonterminal BFS merges remain open; the unrestricted Q4 status and verified original-problem count do not change.
