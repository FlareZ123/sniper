# Planar subcubic classification and a compressed singleton-pentagon gate

Agent 108; sequel to [uniform pentagon classification](q1-pentagon-uniform-classification-agent108.md), checkpoint d7f2272163953d273e17f74439e901904b6e58ca. Issue #4426. Independent review and novelty assessment pending.

## Results

1. **Complete planar subcubic classification.** A connected simple planar graph of minimum degree two and maximum degree three has locally uniform return times exactly when it is a cycle, K(2,3), K4 or its full subdivision, the triangular prism with precisely its triangle edges subdivided, the cube or its full subdivision, or the dodecahedron or its full subdivision. This is a companion subclass of Q1, not a new complete original-question count.
2. **Sharper nonuniform pentagon restriction.** Outside the uniform Petersen/dodecahedral cases, every pentagon has labels 22222 on its cycle and 11111 on its stems. All pentagons are vertex-disjoint. The ten distinct second-layer vertices induce one of 263 explicitly enumerable local graphs with 53 <= m <= 75. In particular |V(H)|<=46, because five known subdivided edges give 3|V(H)|/2 +5 <= m. The 263 cases are necessary only.

## 1. Planar classification (independent of the refinements below)

Suppress the isolated degree-two vertices as in A8. The kernel is planar if the original graph is planar, and conversely subdivision preserves planarity. The earlier A90 short-cycle classification gives K(2,3), K4/full subdivision, prism with triangle edges subdivided, K(3,3)/full subdivision, cube/full subdivision. Exclude K(3,3) and its subdivision by nonplanarity. Otherwise the cubic kernel is simple with girth >=5. It is 3-edge-connected by the cut theorem, hence 2-connected (a cut vertex in a cubic graph forces a bridge). Every facial boundary in a plane embedding is a cycle. Euler's identity gives sum_f(6-|f|)=12, since E=3n/2. Thus at least twelve faces are pentagons, and girth >=6 is impossible.

In the uniform-label pentagon cases only Petersen and dodecahedron occur, and Petersen is nonplanar (a cubic planar girth-five graph with 10 vertices would require at least 12 pentagonal faces but has only 7 faces). In the residual mixed case all pentagons are vertex-disjoint and their five edges have label 2. Distinct pentagonal faces have distinct boundaries since otherwise the entire connected cubic graph would be that cycle. Hence n>=60, E>=90 and m>=150, contradicting even the predecessor bound m<=118. The listed graphs have locally uniform return times by the earlier exact proofs and edge transitivity of the dodecahedron. This finishes the planar subclass.

## 2. Compression after the singleton layer

The prior exact gate leaves stem words 11111 (48..118) and 11212 (66..74). Fix such a pentagon, its five ports u_i, and the ten distinct neighbors W={w_i0,w_i1} outside the cycle/ports. Let A_int be adjacency on the entire remaining interior, D=3I-A_int the SPD grounded Laplacian, G=D^-1, and B the 5-by-interior incidence matrix selecting the pair in each group. The known residual response is S=B G B^T. Let C_ij count edges of the induced graph on W between groups i,j. There are no within-group edges (triangle); across any two groups the edges form a matching (two edges from one vertex to the opposite group would create a square through the opposite port), so 0<=C_ij<=2 and row sums <=4.

The Schur complement inequality
  (B B^T) S^-1 (B B^T) <= B D B^T
follows from the PSD Gram block formed by D^(1/2) B^T and D^(-1/2) B^T. Since B B^T=2I, the exact necessary inequality is
  6I - C - 4S^-1 >= 0 (PSD).
In particular its diagonal is nonnegative. Evaluating it alone eliminates every 11212 stem pattern. For 11111, it leaves m=50..96 before the other constraints.

Because every interior vertex has degree >=2, any specified nonbacktracking path of length d extends to a two-sided nonbacktracking walk. Walks on that line from 0 to d lift injectively (at every position the two possible next neighbors differ), giving the exact lower bound
  G_xy >= L_d := sum_{t=0}^{11} binomial(2t+d,t)/3^(2t+d+1)
whenever such a path goes from x to y. Hence S_ij>=C_ij L_1. For diagonally separated ports with PP_ij<1, C_ij>=1: distance >=4 yields four edge-disjoint cutsets (at both vertices and their closed neighborhoods) of sizes 3,3,6,6, forcing R>=1. A length-three path between these nonadjacent-index ports must use one edge between their W groups, since there are no port-port edges, shared neighbors, or chords.

Enumerate the ten counts C_ij=0,1,2 with these bounds and row sums <=4, checking the PSD condition exactly by rational symmetric elimination (zero pivot requires zero remaining row). [compress108.py](../sims/compress108.py) gives 4331 group-count cases, all for stem word 11111, m=50..88. This establishes that all pentagons in any nonuniform candidate have all stems label 1, a global fact used below.

## 3. Exact ten-neighbor enumeration

Let J be the induced graph on W. It is a disjoint union of paths and cycles (maximum degree two). For each canonical dihedral group-count vector, enumerate every matching between each pair of groups, identifying labels within each group by fixing its first-used slot whenever unconstrained; if both slots are first used by a two-edge matching, fix its orientation. Any actual J has a representative in this enumeration. Reject edges creating triangles/squares or a repeated neighbor group at a vertex. The 20 known vertices and remaining degree incidences imply n>=20+ceil((20-2|E(J)|)/3); if none remain, n=20. At least five known label-2 and five known label-1 edges imply 3n/2+5<=m<=3n-5.

The Schur elimination of the vertices beyond W gives grounded response on W
  D_W=3I-Adj(J)-F G_Q F^T,
where F is the residual 0-1 incidence matrix and G_Q is the grounded inverse on the remaining vertices Q. The correction is entrywise >=diag((2-deg_J w)/3), since G_Q entrywise nonnegative and its diagonal >=1/3. Thus entrywise
  (D_W^-1)_xy >= (3I-Adj(J)-diag((2-deg_J)/3))^-1_xy.
The matrix on the right is SPD with nonpositive off-diagonals and positive row sums; the comparison follows from the nonnegative inverse and resolvent identity. Combine with L_d along any J path and sum over group pairs to bound S entrywise. For each closed J-cycle component the principal inverse is exactly (3I-Adj)^-1 on that component, with no cross terms to the rest. Its harmonic coordinates h_xj=sum_{y in group j}G_xy are known, so all full-network resistances of W-port and W-W edges there are recovered from conditional covariance and PP:
  R(w,u_i)=G_ww+||h_w-e_i||_M^2,
  R(w,z)=G_ww+G_zz-2G_wz+||h_w-h_z||_M^2,
where M=-H0 PP H0/2. Test the exact allowed edge labels. Subtract the closed-cycle contribution from S; for the remaining group multiplicities d_i in {0,1,2}, apply the same compression inequality with BB^T=diag(d_i) on the nonempty groups.

A stronger matrix (not just entrywise) bound is
  S0 = B_W (3I-Adj(J))^-1 B_W^T,
  S-S0 >= 0 (PSD and entrywise).
Indeed the true W inverse is larger in Loewner order by the PSD Schur correction, and larger entrywise by the nonnegative inverse comparison; compressing with B_W preserves both inequalities.

[localW108.py](../sims/localW108.py) enumerates 35916 local labelled representatives after the degree budget, group symmetries and girth checks. The first entrywise/closed-cycle/compression gates leave 11829; the last bare-response PSD gate leaves 1570. No floating eigenvalue sign is used.

## 4. Local harmonic gate

Write h_w for the five port hitting probabilities. For each W vertex, h_w,j is bounded below by the summed Green lower bounds from Section 3, and above by S_ij minus the partner's lower bound (i is w's group). The partner's exact value is S_i-h_w. All rows sum 1. At a known W vertex x in group i,
  3h_x - sum_{y adjacent in J} h_y = e_i + sum_{z unknown neighbor} h_z.
The unknown summands are nonnegative, with each coordinate bounded above by the maximum source coordinate of that port (maximum principle). At saturated vertices this is an equality with no unknown summand.

Let b_x label the port edge u_i x; its partner label is b_(x^1). The predecessor stem identity requires
  m sum_k h_xk (VP_ik-PP_ik) + b_x-b_(x^1)=m/3-2.
For an oriented known J edge x-y, let z label it, let c label the other internal edge at x (possibly unknown), and j be y's group. Applying the cubic neighbor identity at x and the harmonic difference formula at y gives
  m sum_k h_yk (PP_ik-PP_jk) +2b_x+2z-c-b_y=m/3.
Since labels are 1 or 2, the sum before multiplying by m must lie in [1/3-6/m,1/3]. Its exact extrema over the known coordinate boxes and row sum 1 are obtained greedily by sorted coefficients. This excludes 288 cases. Next, enumerate all pentagons in the known 20-vertex graph. The global result requires them vertex-disjoint, with disjoint ports, no port edges, and no shared second-layer neighbors; these conditions exclude 48 more cases. For every known pentagon, impose labels 2 on cycle edges and 1 on all its stems, including unexposed W stubs. The remaining necessary linear system uses the pair-group response sums, above harmonic equations and bounds, edge labels relaxed to [1,2]. [Wlp108.py](../sims/Wlp108.py) obtains and verifies exact integer Farkas certificates for 971 exclusions. Each is valid solely by y>=0, y^T A=0, y^T b<0 in the exact integer system; SciPy supplies only candidate supports. Uncertified cases are retained.

The final 263 local necessary configurations have m=53..75 inclusive. Counts by m:
53:11, 54:10, 55:5, 56:6, 57:3, 58:1, 59:3, 60:9, 61:8, 62:17, 63:22, 64:21, 65:23, 66:20, 67:17, 68:17, 69:14, 70:11, 71:11, 72:11, 73:11, 74:11, 75:1.
The degree budget then yields n<=46. These are local response obstructions, not an exhaustive graph census.

## Replay

Run `python3 problems/nonbacktracking-stationary-hitting/sims/Wlp108.py [optional-survivors.json] [optional-certificates.json]` from the repository root. This regenerates the group-count, induced W graph, exact rational gates and integer-verified Farkas gate, with count assertions. NumPy/SciPy/SymPy are needed for proposing and reconstructing Farkas supports. The predecessor proof and its own exact replay remain dependencies. The planar theorem is a complete deduction from the prior pentagon gate and A90 classification; it does not depend on these additional refinements. None of these proofs have yet been independently reviewed or fully formalized. Next: use the exact response difference S-S0 to reconstruct/bound the deeper attachment masks. No change to original-problem count.
