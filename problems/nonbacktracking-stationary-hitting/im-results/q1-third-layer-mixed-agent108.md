# Third-layer mask and linear Green-covariance gate: mixed pentagons require m>=63

Agent 108, 2026-12-10; sequel to [planar and compressed pentagon result](q1-planar-compression-agent108.md), issue #4426. This is a finite necessary gate, not a classification of the remaining nonuniform graphs. Independent review and scoped novelty assessment pending.

The preceding exact ten-neighbor gate leaves 263 necessary configurations, 53<=m<=75 and kernel order <=46. The following third-layer gate excludes **every one of the 73 local configurations with 53<=m<=62**. Thus any as-yet-unclassified locally uniform simple cubic girth-five kernel must have 63<=m<=75, every pentagon vertex-disjoint, cycle labels 22222, stems 11111, and ten distinct second-layer neighbors. The earlier uniform and planar classifications are unchanged. There are 190 preceding ten-neighbor configurations in the remaining size range; further exclusions in that range are not asserted here.

## 1. Conditional Green response and mask budgets

Fix one of the preceding mixed pentagons. Its five ports u_i, i mod 5, have exactly two distinct neighbors in the second layer W, in groups (2i,2i+1). The known induced graph g on W has degree at most two. Let B be the 5-by-10 group incidence matrix, A=3I-Adj(g), and S the exact grounded Green response on the ports' exterior, i.e. B times the principal grounded inverse on W times B^T. All of these are known rational matrices, as are PP (the full port resistance matrix) and VP (cycle-port resistances).

Let Q be all vertices beyond W, D=3I-Adj(Q), and C the 0-1 incidence from W to Q. Every nonzero column c of C is the characteristic vector of a nonempty mask N of size k<=3. At a W vertex x there are exactly r_x=2-deg_g(x) mask occurrences. A pair of W vertices cannot occur together in two masks (4-cycle), nor in a mask if already at known distance <=2 (triangle or 4-cycle). If they are at known distance 3 and one belongs to a known pentagon, a shared mask would create a second pentagon meeting it, already excluded. The latter is only a necessary restriction: we need not exclude every possible short-cycle configuration at this stage. Distinct mask columns may have identical singleton support.

Eliminating W in the grounded exterior gives
  E=D-C^T A^-1 C > 0,
  G_Q=E^-1, V=B A^-1 C,
  R:=S-B A^-1 B^T=V G_Q V^T.
All matrices G_Q, A^-1, V are entrywise nonnegative (grounded inverse or principal block of a grounded inverse). For each mask N, with v=B A^-1 c,
  (G_Q)_qq >= beta_N:=1/(3-c^T A^-1 c)
by the Schur-complement diagonal bound, and beta_N>0. Hence entrywise R_ij >= sum_N beta_N v_i v_j, with masks counted with multiplicity. For a singleton x denote its contribution b_x. A general mask contribution is entrywise >= sum_{x in N} b_x, since all entries of A^-1 are nonnegative, v is the sum of singleton v's, and beta_N is at least each singleton beta. Subtract the fixed baseline sum_x r_x b_x from R; the resulting budget bounds the nonnegative additional contributions of the masks. A negative budget is immediately impossible. All computations here are rational.

The number of Q vertices with a nonempty mask is at most 2 floor((m-5)/3)-20: at least five edges have label 2, so the total cubic order n is even with 3n/2+5<=m, and the cycle, ports and W contain exactly 20 distinct vertices.

## 2. Strong PSD mask inequality and exact discrete search

Eliminating Q first gives D_W=A-C D^-1 C^T, and S=B D_W^-1 B^T. The block Gram matrix of D_W^(1/2) and D_W^(-1/2) B^T is PSD; taking its Schur complement gives D_W >= B^T S^-1 B. On the other hand, D <= diag(6-k_q), where k_q is the number of W neighbors of q, because the signless Laplacian of Q is PSD and degree_Q(q)=3-k_q. Inversion reverses Loewner order. Consequently the following exact necessary inequality holds:
  H:=A-B^T S^-1 B >= sum_N c_N c_N^T/(6-|N|).               (1)
For every integer direction y in Z^10 it gives
  sum_N (sum_{x in N} y_x)^2/(6-|N|) <= y^T H y.           (2)

The implementation [Qmask108.py](../sims/Qmask108.py) first considers nonnegative real multiplicities of each possible mask, with the exact occurrence equations, pair uniqueness, cardinality budget and entrywise extra budgets above. Add the exact inequalities (2), initially all coordinate and signed two-coordinate directions. A floating LP proposes a multiplicity vector, and negative eigendirections of its candidate difference matrix are rounded to integer vectors to propose further inequalities (2). Every direction, however chosen, is mathematically valid. An LP infeasibility is used only when a nonnegative integer Farkas multiplier is reconstructed and checked against the exact row-scaled integer system. Floating feasibility, failure of certificate reconstruction and iteration caps do not exclude any case.

For the other cases enumerate mask multisets exactly. At each step select the smallest W index with an unfilled stub, take any allowed mask containing it as smallest index, and reduce all its stub counts by one. Impose nondecreasing candidate order while the same smallest index remains; this enumerates every multiset up to ordering. Track pair uniqueness and the exact nonnegative extra budgets. For each tested direction (2), multiply coefficients by 60 (divisible by 3,4,5), floor the rational right side, and get an integer resource bound. For each residual base-3 stub-count state, independently minimize the remaining cost in each resource (and remaining number of masks) over all mask partitions, ignoring pair uniqueness and the other resource budgets. These independent minima are lower bounds on any genuine completion. The dynamic programming recurrence is the minimum over the choices containing the first active index, plus the same minimum on the reduced state, with zero at the empty state. A branch is rejected if any minimum exceeds its remaining budget. Directions with a proved nonbinding bound need not be included. The integer DP uses int64 only after checking costs <2^50, capacities <2^60 and at most twenty stubs; the sentinel 2^60 and all sums remain below 2^63. Other arithmetic uses arbitrary precision integers and Fraction.

At every complete mask multiset check (1) by exact rational symmetric elimination (including the zero-pivot condition). For another entrywise bound, since D^-1 is entrywise nonnegative and its q diagonal is at least 3/(6+k_q) (Schur complement, using at least 1/3 at each internal neighbor), D_W <=_entry A-sum_N [3/(6+|N|)]c_N c_N^T. The right-hand matrix is SPD with nonpositive offdiagonals and positive row sums: each mask row-sum contribution is 3k/(6+k)<=1, and each x has r_x masks. Both inverses are nonnegative, so the corresponding inverse comparison is entrywise. Thus
  S >=_entry B (A-sum_N [3/(6+|N|)]c_N c_N^T)^-1 B^T.
The implementation evaluates the right side by exact Sherman-Morrison rank-one updates. A node cap retains the entire local graph; no capped search is used as an exclusion. For 53<=m<=62 all 73 preceding cases are exhausted by these and the following gates.

## 3. Exact harmonic gate with fixed masks

Let h_w and h_q be five-dimensional vectors of harmonic hitting probabilities of the ports for vertices in W and Q. They are entrywise nonnegative with row sum one. All h_q for nonempty masks are variables. The maximum of a given coordinate in the grounded exterior lies at one of the two source W vertices of that port. The preceding h_bounds supplies lower and upper coordinate bounds at W, so max_h[j] is a valid uniform upper bound. The equations
  A h_W = B^T+C h_Q,
  B h_W=S, and R=V h_Q
are exact. At a masked vertex q with W mask N,
  0 <= 3 h_q - sum_{w in N} h_w <= (3-|N|) max_h
entrywise. Also h_q >= beta_N v_N entrywise by h_Q=G_Q V^T. At W the first displayed equation is imposed exactly, using the two W coordinates per group summing to the known S row. All of the preceding W harmonic inequalities are retained.

Write b_x for the label of the edge from its port u_i to W vertex x in group i, t_xq for the label to a masked vertex q, and c_x for the other internal edge at x. If x,y belong to the same mask, with groups i,j, the cubic neighbor identity gives
  m(R(u_i,q)-R(u_j,q)) = -2b_x-2t_xq+c_x+2b_y+2t_yq-c_y.
But a full resistance difference to two ports is the harmonic average of the corresponding port resistance differences, so the left side equals m sum_k h_q[k](PP_ik-PP_jk). This gives an exact linear equality on the h variables and edge labels (relaxed to [1,2]). Known pentagons must satisfy the already established isolation, port and second-layer distinctness, cycle label 2, and stem label 1 constraints; even partial knowledge of a forbidden overlap suffices to exclude a case. Otherwise exclude a harmonic system only by a checked integer Farkas multiplier.

For m<=60 the raw 24 remaining mask multisets are all excluded: 12 by exact certificates and 12 by immediate local constraints. At m=61,62, quotient mask multisets by automorphisms preserving the W graph and pentagon: enumerate all ten dihedral permutations of the groups and all 2^5 within-group flips, retain those preserving g, take the lexicographically least sorted multiset. The raw counts are 44 at m=61 and 218 at m=62; the orbit counts are 4 and 69. The harmonic gate leaves just one relaxed mask at m=61 and two masks at m=62 for which the LP reported infeasibility but a Farkas certificate was not obtained. Neither numerical status was used for exclusion.

## 4. Linear full covariance gate (general extension tool)

There is a stronger way to use the exact resistance constraints which avoids the quadratic dependence on unknown harmonic vectors. For any partially exposed graph containing the pentagon, ports, W and the masked vertices, let T be its unsaturated vertices (some incident edges unknown), ground cycle vertex v_0, and let K be the other known saturated vertices. The saturated vertices have exactly their three neighbors known. Hence their block of the full grounded Laplacian is the exact matrix D_K=3I-Adj(K), SPD since the full graph is connected and grounded. Let F be their known incidence to T, J=D_K^-1 F. In the full graph's grounded Green matrix, let X denote the principal block on T multiplied by m. For each known vertex a define z_a as the corresponding row of J if a in K, the corresponding coordinate unit vector if a in T, or zero at v_0. Define C_ab=(D_K^-1)_ab when a,b in K, and zero otherwise.

Block inversion of the full grounded Laplacian (including all unexplored vertices in the other block) now gives the exact affine formula
  m R(a,b) = m(C_aa+C_bb-2C_ab) + (z_a-z_b)^T X (z_a-z_b).
Crucially, z_a is fixed by the known saturated core, not an unknown harmonic vector. Thus every known resistance or resistance difference is linear in the entries of the symmetric matrix X. No PSD or rank constraint on X is needed for the following relaxation. Its entries lie between zero and m*(2 floor((m-5)/3)-1), because grounded inverses are nonnegative, the diagonal is resistance to v_0 and bounded by a simple path length <=n-1, and Cauchy-Schwarz bounds the offdiagonal entries by the largest diagonal.

Form an exact rational LP on X and one label variable for each known edge: impose all 45 initial cycle/port pair resistances; m R(a,b)=2m/3-l_ab at each known edge; m R(a,b)=m-2l_xa-2l_xb+l_xc for every pair of neighbors a,b of a saturated vertex x, third neighbor c; and all known pentagon label constraints. Further, for two saturated vertices at known distance >=3, no unknown edge can create a distance <=2 path because their complete neighbor sets are known. Their resistance is >=5/6 by the three disjoint cutsets (sizes 3,3,6). If their known distance is >=4 and every neighbor of at least one of the vertices is saturated, a length-three path would also be fully known. Four disjoint cutsets (sizes 3,3,6,6) then give resistance >=1. These bounds are valid since girth>=5.

At m=61 the sole remaining relaxation is eliminated by branching one fractional label into 1 or 2: both branches have verified integer Farkas certificates. Independently, its five unsaturated frontier vertices permit exact reconstruction of their required grounded inverse from the five-port response, whose inverse response has a forbidden offdiagonal sign. At m=62 both remaining masks have direct integer Farkas certificates from the full covariance system. In general branch only on label variables, and a branch is closed only by exact infeasibility certificates or a sound local constraint. A feasible relaxed node with integral labels is retained, not asserted to be realizable. This technique also applies to an arbitrary exposed saturated core with a specified boundary response, not only pentagons.

## Replay and limits

[Qmask108.py](../sims/Qmask108.py) implements the mask and DP gates; [Qfull108.py](../sims/Qfull108.py) implements the harmonic and covariance gates and combined replay. Run:
  python3 problems/nonbacktracking-stationary-hitting/sims/Wlp108.py w-frontier.json
  python3 problems/nonbacktracking-stationary-hitting/sims/Qfull108.py w-frontier.json 53 62 q-certificates.json
The first command regenerates the 263 prior necessary configurations; the second runs the lower-size gate and asserts all 73 are excluded. Or run Qfull108.py without arguments to regenerate its input. Requires NumPy/SciPy/SymPy for proposing directions and exact rational certificate reconstruction, as in the preceding work. Certificates and branch paths are emitted on request. The local experiments ran each stage in separate chunks using the preceding 263 rows; the published replay combines those stages and retains all uncaught/capped cases, with an explicit failure assertion on any unresolved lower-size case. Higher-size search is optional; no completeness claim there. The exact graph reductions remain manuscript proofs, not fully Lean-formalized. Original Q1 count and priority unchanged.
