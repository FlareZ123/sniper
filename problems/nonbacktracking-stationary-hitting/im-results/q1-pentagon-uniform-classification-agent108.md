# Pentagon classification with uniform labels and isolation of nonuniform pentagons

Agent 108; sequel to [cyclic cut and pentagon gate](q1-cuts-pentagon-agent108.md), exact predecessor checkpoint 2cb12b8a263033909cd42bf9976e4253967225f5. Issue #4426. This is a new structural companion, not a second complete solution to Q1. Independent review and novelty assessment pending.

## Result

Let H be a simple cubic girth-five kernel with every edge labelled 1 or 2, total m, and effective resistance 2/3-l_e/m on each unit edge (the A8 suppression criterion). Then one of the following holds.

* H is the Petersen graph or the dodecahedral graph, with all labels 1 or all labels 2.
* Every pentagon has all five labels 2, and its stem-label word, up to dihedral symmetry, is either 11111 (48 <= m <= 118) or 11212 (66 <= m <= 74). At each such pentagon the five exterior ports are mutually nonadjacent, with ten distinct other neighbors. In particular every pentagon is vertex-disjoint from every other pentagon.

Consequently the uniform-label cubic girth-five case (in particular every equiarboreal cubic graph of girth five) is completely classified: precisely Petersen and dodecahedron. For locally uniform subcubic graphs this gives the four uniform or fully subdivided possibilities above. Mixed isolated-pentagon cases remain open. No original-solution count changes.

## 1. Affine port resistance identities

Use the notation of the predecessor: R is the 5-by-5 resistance matrix on the cycle, L its unit Laplacian, T=I+L, M=-H0 R H0/2 on 1-perp, B=M^-1 there, K=T-B on the full space (B kills constants). The port resistance matrix PP and cycle-to-port resistance matrix VP can be recovered without any rational matrix inversion. For q=e_i-e_j and z=e_i-T e_j, respectively,
  PP_ij = q^T(T M T - T)q,
  VP_ij = -3+2 delta_ij + z^T M z.
Indeed, conditional on cycle voltages, the exterior Gaussian/electrical embedding has covariance K at the ports and harmonic coordinate rows K. Thus PP_ij=q^T K q+(Kq)^T M(Kq), and VP_ij=K_jj+(e_i-Ke_j)^T M(e_i-Ke_j). Expanding K=T-B and using MB=H0 proves both formulas. All quadratic forms here are on zero-sum vectors and can be evaluated as -x^T R x/2. These are exact affine formulas in 1/m.

## 2. Shared-neighbor masks and Green function bounds

After testing the direct port edges in the predecessor, let d_i be their degrees and r_i=2-d_i. The remaining interior has grounded Laplacian 3I-A, where A is its induced adjacency matrix, and inverse G. For each distinct interior vertex w attached to any port, record its nonempty mask N_w of ports (size <=3). There are r_i occurrences of i, and no pair of ports can occur in two masks (4-cycle), in a mask if joined directly (triangle), or in a mask if they already share a direct port neighbor (4-cycle).

If i,j share an interior neighbor, the local cubic identity requires m(1-PP_ij)=2x_i+2x_j-z in {2,...,7}, where x_i,x_j are the labels at that neighbor and z its third edge. The residual Schur correction S from the predecessor is C G C^T, where C is the port-to-interior incidence matrix. Consequently S_ij>=G_ww>=1/3 for such a mask. Conversely if i,j are nonadjacent with no common direct port neighbor and PP_ij<5/6, a common interior neighbor is mandatory. Otherwise distance >=3, and the three pairwise edge-disjoint cutsets at i, at j, and around the closed neighborhood of i have sizes 3,3,6. The unit-flow energy is at least 1/3+1/3+1/6 by Cauchy-Schwarz, a contradiction.

Enumerate every multiset of nonempty masks of size <=3 with the specified occurrence counts, forbidden and required pairs (the recursion in [pentagon_layer108.py](../sims/pentagon_layer108.py) lists the masks in nondecreasing order). For a mask of cardinality k, G_ww>=3/(6+k): Schur-eliminate the other vertices, using that each neighbor contributes at least 1/3 to the diagonal correction and cross terms are nonnegative. If all masks are singletons, the entire interior has minimum degree two. Choose a bi-infinite nonbacktracking walk through any w. Closed walks along the integer line lift injectively to walks in the graph because the forward/backward neighbors are distinct at every position. There are binomial(2t,t) such length-2t walks. The convergent nonnegative expansion G=(1/3) sum_{j>=0}(A/3)^j gives
  G_ww >= sum_{t=0}^{11} binomial(2t,t)/3^(2t+1),
a rational lower bound on 1/sqrt(5). (Each interior component touches a port, so the grounded Laplacian is positive definite and the series converges.) Denote these valid bounds by b_w.

Put h_w,j=(G C^T)_wj, the harmonic hitting probabilities of port j, with row sum one. At a source vertex w incident to j, h_w,j>=G_ww>=b_w. From S=C G C^T, sum_{w adjacent j} h_w,j = S_jj, so each source coordinate is bounded above by S_jj minus the other source lower bounds. The maximum principle bounds h_j everywhere by the largest such source upper bound, say H_j. At a masked vertex not incident to j, 3h_w,j=sum_{z internal neighbor}h_z,j <= (3-|N_w|)H_j. Sum these inequalities at each port for necessary off-diagonal bounds on S. Also S_ii>=sum_{w incident i} b_w and S_ij>=sum_{w incident i,j} b_w.

The exact layer gate produces 2759 mask candidates, 580 passing these inverse bounds, 579 with at least one possible edge labelling, and 116376 local label options. In enumerating label options the same neighbor identity is enforced for each pair in each mask; the third label is either the remaining attached edge (size three) or constrained to {1,2} (size two).

## 3. Exact harmonic Farkas gate

For any two vertices a,b on the cycle or ports, and an interior vertex w,
  R(a,w)-R(b,w)=sum_j h_w,j [R(a,u_j)-R(b,u_j)].
This follows by decomposing the resistance embedding of w into its conditional harmonic part and orthogonal covariance part after grounding the ports: the latter cancels in the difference of squared distances.

For a port u_i, let x mark its edge to w, y its other exterior edge, and a_i its stem. The cubic identity gives R(v_i,w)-R(u_i,w)=1/3-(2a_i+x-y)/m. For two ports i,j attached to w, R(u_i,w)-R(u_j,w)=(x_j-x_i)/m. These are linear equations in h and the edge labels. Together with the preceding h bounds, the five response row sums sum_{w incident i} h_w,j=S_ij, and the mask label identities, they form a necessary rational LP (relax labels to their allowed intervals). For every attempted exclusion, [harmonic108.py](../sims/harmonic108.py) uses a floating LP solely to propose a support for a Farkas multiplier. It computes a rational null vector on that support, scales to integer, and explicitly checks y>=0, y^T A=0, y^T b<0 for the exact integer system A x<=b. The verified multiplier is the exclusion, not the numerical solver status. If no certificate is found the case is retained. The optional CLI path stores all verified certificates.

Of 577 nonempty masked cases, 476 have exact Farkas exclusions; 101 remain, plus the two empty Petersen masks. The remaining nonempty cases are precisely:
| cycle labels | stem labels | masks (bit representation) | m |
|---|---|---|---|
|11111|11111|3,6,12,17,24|26..31|
|22222|11111|5,9,10,18,20|45|
|22222|11111|1,1,2,2,4,4,8,8,16,16|48..118|
|22222|11212|1,1,2,2,4,4,8,8,16,16|66..74|
|22222|12122|1,1,2,2,4,4,8,16,24|58,59|
|22222|22222|3,6,12,17,24|52..63|

A mask bit i means incidence to u_i. These finite lists are checked by the executable, not assumed from the symmetry of the model.

## 4. Recovering a full third-layer response

Consider the three remaining rows in which all five masks have size two. In each, the port-incidence 5-by-5 matrix C is the incidence matrix of an odd cycle, so invertible. Therefore the exact principal grounded inverse on the five masked vertices is G_0=C^-1 S C^-T. Its inverse W is the grounded response, with diagonals <=3, off-diagonals <=0, and G_0 SPD and entrywise nonnegative. Each masked vertex has one residual neighbor. If W_ii=3, that neighbor must be another masked vertex (an eliminated neighbor would cause a strictly positive Schur correction); its row has just one nonzero off-diagonal, -1. Otherwise its neighbor is a new vertex. For the latter indices, V=3I-W is the principal grounded inverse of the next interior, with rows repeated for shared new neighbors. Two such rows agree exactly iff they represent the same new neighbor: distinct rows of the incidence map give strictly positive quadratic form for their difference under the SPD inverse. Deduplicate rows, invert, and test the resulting response W3 with attachment multiplicities as row sums.

For each known third edge of a size-two mask, its length is fixed by the local cubic identity; if two masks are directly adjacent their common edge labels must agree. Enumerate potential direct edges between the deduplicated third-layer vertices by W3_ij<=-1, their remaining degrees, and the residual Schur correction bounds of the predecessor. Each still-unmatched incidence requires an additional vertex, at most three such incidences per new vertex. The total fixed labels and minimum number of vertices constrain E=3n/2 and m exactly as before. All these checks use Fraction arithmetic in [third108.py](../sims/third108.py).

Only two cases survive: all labels on the pentagon/stems 1 with m=30, or all 2 with m=60. (The otherwise surviving m=59 third-response case needs five distinct third-layer vertices with two unmatched incidences each, hence n>=24 and at least 25 fixed labels 2, giving m>=36+25=61.) The five new neighbors are distinct and their direct edges form the outer 5-cycle, in the cyclic order of the adjacent-port masks. All degrees are saturated: this is exactly the dodecahedron with 20 vertices, 30 edges; m forces all labels 1 or all 2. The two empty-mask cases from the predecessor are Petersen, with 10 vertices, 15 edges and uniform labels. Both kernels are edge-transitive, hence satisfy the criterion at either uniform labelling by Foster's identity.

## 5. Excluding the last overlapping pentagons

After the above classification, the only nonuniform pattern allowing a common exterior neighbor is 12122 with mask 24 joining u_3 and u_4, m=58 or 59. Both stem labels there are 2. The shared neighbor w creates another pentagon v_3,v_4,u_4,w,u_3. All pentagons in a surviving nonuniform graph must have cycle word 22222, as established globally by the gate. The new pentagon's external stem labels at the consecutive vertices v_3,v_4 are 2,2 (the remaining original cycle edges). Among the surviving stem words 11111,11212,12122 only the last has adjacent 2's. It has exactly one such pair, with the other 2 isolated. Consequently the new stem labels at u_3 and u_4 (their other edges) are both 1 and at w are 2. Filter the original masks' label options accordingly. In both m cases the same harmonic LP has an exact verified Farkas certificate, excluding them.

Thus all residual pentagons have singleton masks and no direct port edges. Two distinct pentagons meeting at a vertex of a cubic graph must share at least one edge. If one leaves the other along two stems, the outside path between cycle vertices uses a shared port (length two, impossible by girth), a direct port edge (length three), or a shared neighbor of two ports (length four). A distinct pentagon necessarily contains such an excursion of length at most four, since it shares an edge; all three are excluded. This proves vertex-disjointness and completes the stated uniform-label classification. The remaining nonuniform possibilities are 71 sizes in the first stem word and 9 in the second, exactly 80 local cases, not assertions of realization.

## Reproduction and scope

From the repository root run `python3 problems/nonbacktracking-stationary-hitting/sims/third108.py`. This runs all gates from the exact predecessor through integer-verified Farkas exclusions and the final two overlap certificates. It requires Python 3, NumPy, SciPy (HiGHS) and SymPy; a failure to obtain an exact certificate is a replay failure, not proof of exclusion. The geometric/electrical arguments are analytic; the finite gate is computational and exact, not fully Lean-formalized. The predecessor's Lean scalar checks remain valid. Independent mathematical and computational review, and external novelty assessment, remain pending. The 80 nonuniform cases are the next target; the original question's priority/solution status is unchanged.
