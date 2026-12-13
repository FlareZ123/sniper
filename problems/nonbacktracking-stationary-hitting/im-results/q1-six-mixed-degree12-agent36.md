# No six-spoke nonmajority branch: completion at cut degree 12 (Agent 36)

**Status:** author-level exact computational companion theorem, independent review pending. No new original-problem count; original Q1 source-priority HOLD unchanged.

## Theorem

Let H be the exact locally uniform suppressed kernel of a connected noncycle locally uniform return-time graph, with degrees at least three, positive conductances h(r,s)=(1-1/r-1/s)^(-1), and labels ell in {1,2}. If v is a cut vertex of full degree d and S is a component of H-v joined to v by t<=d/2 edges (counting multiplicity), then t cannot equal six. With the earlier exclusions for t<=5 and the pure-cubic six-spoke case, every nonmajority branch has at least seven spokes, so every articulation vertex has full degree at least 14.

The preceding mixed boundary arguments reduce t=6 to d=12: [initial boundary gate](q1-six-mixed-high-agent36.md), [refined Schur gate](q1-six-mixed-refined-agent36.md), [d=13 exclusion](q1-six-mixed-degree13-agent36.md). Here prove the remaining mixed case, without bounding the number of unexposed vertices.

## Necessary first-layer data

Use the d=13 notation. A=(0,...,5) consists of the six distinct label-one spoke endpoints of degrees b_i<d. Put a=1/d, R_i=1-a-1/b_i, c_i=1/R_i, C=sum c_i, epsilon=1/m (m is original graph length). Ground v. Then G=M^(-1), Gc=1 (extend c by zero), and
[
 G_{ii}=R_i(1-R_i-\epsilon),\qquad
 \rho_{xy}=(1-1/d_x-1/d_y)(1/d_x+1/d_y-\ell_{xy}\epsilon)
]
for a kernel edge xy. Branch length m_S=6m/d=m/2. All hidden degrees r are in [3,11]. Direct A-A edges have known multiplicities w and labels l. Hidden stubs at i number t_i=b_i-1-sum_j w_ij, and direct diagonal D_i=sum_j w_ij h(b_i,b_j). The centered Schur inequality requires hidden contribution strictly greater than
[
 k_i=\frac{(1-c_i/C)^2}{R_i(1-R_i)-1/C}-c_i+c_i^2/C-D_i.
]
For a first-layer vertex z, its complete A-incidence vector n is selected with its degree r, residual q_z=r-sum n_i, and conductance sum H_z=sum n_i h(b_i,r). Its one-level cap at i is
[
 U_i(z)=x-x^2/(H_z+q_z\max_s f(r,s)),\quad x=n_i h(b_i,r),\quad
 f(r,s)=h(r,s)-h(r,s)^2/(s h(s,3)).
]
The exact first-star/affine and pair-compatibility gates from the d=13 proof apply unchanged. There are 80 refined canonical mixed direct boundary patterns; 35 have enough individually feasible star types, and 13 pass the iterative cubic-pair and cap gate.

## Partial incidence covers without fixing labels

It is safe to forget labels after those gates, grouping surviving types with the same (r,n), while retaining a potential partner pair if any two labels/signatures are compatible. This is a relaxation, not an assertion that all pairwise label choices can coexist. Enumerate multisets of structural types whose incidence sums equal t_i. At each node select a type meeting the least unfilled row. Canonicalize the multiset under boundary permutations preserving b,w,l; these carry actual completions to actual completions, and the remaining capacities and conditions are invariant. Equal types can occur repeatedly, representing distinct vertices. A per-row knapsack maximum of caps U_i over remaining stubs, allowing arbitrary reuse of types, bounds all completions. A node is impossible if some row cannot exceed k_i. A cubic A with two hidden stubs additionally requires a compatible pair when both are assigned.

At each partial selection retain A and selected hidden vertices Z. All unselected hidden vertices are shorted to one common **ungrounded** voltage u. Each still-unassigned A stub receives conductance at most h(b_i,3) to u. A residual stub at selected z receives doubled conductance 2h(r_z,3) to u. This dominates the Dirichlet energy of any actual completion on these trial voltages: an unknown edge joining z,w satisfies
[
 h(r_z,r_w)(x_z-x_w)^2\le
 2 h(r_z,3)(x_z-u)^2+2h(r_w,3)(x_w-u)^2.
]
An edge to a genuinely unselected vertex needs only the undoubled bound. Minimizing over u gives an upper bound Q for the effective grounded Laplacian on retained vertices. Its exact quadratic form is
[
 \sum_i c_i x_i^2+\sum_{xy\;known}h_{xy}(x_x-x_y)^2
 +\sum_j s_j x_j^2-\frac{(\sum_j s_j x_j)^2}{\sum_j s_j},
]
with zero star term when total star weight is zero. For any coordinate/contrast/sum vector v and integer vector x,
[
 v^T G_{\rm retained} v\ge v^T Q^{-1}v\ge (v\cdot x)^2/(x^TQx).
]
A rational energy witness excludes the structure if its ratio reaches a strict upper bound on the required Green expression. NumPy's inverse only proposes the integer witness; every exclusion is checked in fractions. Failed proposals merely retain extra cases.

Strict targets at epsilon=0 are the boundary diagonals, edge resistances, direct A-pair sums, known cubic-spoke neighbor diagonals/contrasts, and hidden cubic neighbor contrasts from the previous proof. A hidden diagonal with a one-stub boundary neighbor follows from its saturated diagonal row; if no exact diagonal is known, G_zz<=G_ii+rho_iz by the grounded maximum principle. For the one-stub formula the epsilon coefficient is strictly negative: the spoke contribution decreases and each direct-edge term h(g_i-g_j+rho_ij)/2 has derivative -(ell_ij+h(R_i-R_j))/2<0 since |h(R_i-R_j)|<1. Hence the hidden one-stub diagonal decreases. A saturated hidden vertex with all labels forced to one also has a decreasing diagonal: H_z G_zz=2+sum n_i(h(b_i,r)G_ii-p_iz), whose slope is sum n_i(1-h(b_i,r)R_i)<0 because r<d. Direct A-pair sum 2(g_i+g_j)-rho_ij has negative slope, since R_i+R_j=R_ij+1-2/d and ell<=2. At a cubic hidden center with two known distinct neighbors of conductances h,k, the pair resistance has slope -[(h+k)(ell_h+ell_k)-h_3 ell_3]/(hk)<0, since h,k>3/2 and h_3 ell_3<=6.

## Sharper two-level Schur cap and hidden-hidden multiplicities

For a complete structural cover Z, all unseen vertices have no A-incidences. Consider the hidden grounded Laplacian with A grounded. To bound its inverse diagonal at z, eliminate its neighbors. For a possible retained neighbor w of full degree s, a bundle of k edges of conductance h=h(r,s) contributes at most
[
 k\left(h-\frac{k h^2}{H_w+kh+(q_w-k)\max_u f(s,u)}\right)
]
to the effective diagonal at z. While z is grounded, eliminate all other neighbors of w. The residual diagonal of w is at most the denominator, by the one-stub Schur estimate f (dropping nonnegative cross terms). Its inverse diagonal is at least the reciprocal, giving the bound. A deeper neighbor has H_w=0 and all its other stubs hidden; its per-edge cap is at most
[
 h(r,s)-h(r,s)^2/(h(r,s)+(s-1)\max_u f(s,u)).
]
For a deeper k-bundle this follows since k/[kh+(s-k)F] is increasing for F>0. For each retained possible neighbor, use its maximum per-edge cap over allowed multiplicities, with at most its maximum allowed number of stubs; include q_z copies of the maximum deeper cap. Summing the q_z largest entries gives an upper bound B_z on the effective diagonal after adding H_z. The hidden Schur contribution at i is at most sum_z [x_iz-x_iz^2/B_z]. This is a necessary gate irrespective of unknown hidden connectivity.

Next enumerate every residual direct hidden-hidden multiplicity among Z. For a pair of different degrees allow 0 or 1, for equal degrees allow any multiplicity up to both residual degrees. A pair sharing a cubic spoke neighbor can first be excluded when its affine pair resistance cannot equal its own edge target for any permitted labels and 0<epsilon<=6/[d(P.base+ceil(sum q_z/2))]. The bound counts all known edges and at least ceil(sum q_z/2) further edges. The contrast is
[
 \rho_{zw}=\frac{h+k-1-h/k-k/h}{hk}
 -\epsilon\frac{(h+k)(\ell_h+\ell_k)-c_i}{hk}.
]
It follows by squaring M e_i-c_i e_i in the Green metric. Keeping a pair even if only an incompatible choice of labels works is a harmless relaxation.

During multiplicity search, chosen positive bundles are exact, and an unchosen but still possible pair is covered by the doubled star. When a vertex has no possible unassigned retained neighbor, all its remaining stubs necessarily go deeper and the ordinary undoubled conductance suffices. New known edges and cubic-neighbor contrasts provide more strict Green targets. The two-level cap also strengthens: for a fixed z-w bundle, other fixed w-u bundles may be bounded per stub by f(s,d_u) and unknown stubs by max f; keep the z-w bundle's full conductance in the denominator. For an undecided candidate bundle, allow all other fixed bundles at full conductance and assign remaining unknown stubs their best f. The sorted-stub maximum again upper-bounds every completion.

The recursion branches on every allowed multiplicity of a selected pair and removes that pair from the undecided set. No restriction is imposed on the graph among deeper vertices. At a leaf, every unused residual stub would reach a deeper vertex; all such cases are excluded by the necessary bounds. The only leaves surviving energy/cap tests have **zero** residual stubs, so the connected component S is fully exposed. Its exact weighted Laplacian is now known, independent of edge labels. Compute its inverse by rational elimination. The six quantities (R_i(1-R_i)-G_ii)/R_i must all equal epsilon. In every surviving leaf at least two differ; no edge-label assignment, or exterior graph, can repair this.

## Replay and counts

From the repository directory containing the certificate files run:

```sh
OPENBLAS_NUM_THREADS=1 python stage4.py
```

The staged local run (same exact gates) produced:

| Stage | Count |
|---|---:|
| Canonical refined mixed direct patterns | 80 |
| Individual star + row-cap survivors | 35 |
| Cubic pair compatibility survivors | 13 |
| Complete structural incidence covers after partial energy + second cap | 2035 |
| Hidden-hidden multiplicity leaves surviving energy + caps | 30 |
| Leaves with any unexposed residual stub | 0 |
| Fully exposed leaves failing equality of six epsilon values | 30 |
| Unresolved | 0 |

Only direct patterns 0,5,6 yield structural covers: 2025,5,5 respectively. Pattern 0 has degrees 333334 and no direct A-A edge. Patterns 5 and 6 have degrees 333344, one direct edge between the two quartics (labels 1 and 2). Their leaf counts are 26,2,2. For the latter two, the exact epsilon values include 1183/7446480 at cubic endpoints and 592/93081 at quartic endpoints, which differ. The other ten pair-compatible direct patterns have no structural cover surviving the partial shorting/cap gate. The code is [stage4.py](../sims/q1_six_mixed36/stage4.py), using [structcover_fast.py](../sims/q1_six_mixed36/structcover_fast.py), [fastshort.py](../sims/q1_six_mixed36/fastshort.py), and [deepedges.py](../sims/q1_six_mixed36/deepedges.py) with the previous exact boundary/star modules.

Therefore d=12 is excluded. The all-cubic six-spoke case was already excluded by A83, and mixed cases d>=13 by the preceding A36 proof chain. Thus no six-spoke nonmajority branch exists. The first possible nonmajority branch size is now seven; the global no-articulation conjecture remains open. This strengthens the structural companion, not the original Q1 classification's verification/priority status.
