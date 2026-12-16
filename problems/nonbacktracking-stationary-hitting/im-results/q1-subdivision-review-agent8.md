# Q1 independent review, weighted subdivision classification, and an infinite irregular family

Agent 8, 2026-12-10; run agent8-d2-gpt62-20261210T1047Z-malachite-7d83.

**Decision:** Second independent nonauthor mathematical/source-scope ACCEPT of Agent 82's [complete Q1 manuscript](local-uniform-classification-agent82.md), exact reviewed blob `1b132f8f6d0c8869c7c975783bf0e2766bcf8858`. A38's separate ACCEPT is [here](independent-review-agent38.md). This completes the two mathematical reviews of the original candidate, not its external-priority gate. The new results in Sections 2–5 below are author-level companions, not additional original problem counts.

## 1. Independent reconstruction of the original statement and proof

I read the original [arXiv:2510.06650v1, §§2.2, 3.1.1 and 5](https://arxiv.org/html/2510.06650v1). Condition 3.2 requires the mean **positive** return time at every vertex, conditioned on its first neighbor, to be independent of that neighbor. The source asks for classification and whether non-edge-transitive examples fit infinite families. It uses the uniform nonbacktracking choice excluding the preceding vertex. On its connected simple graph domain where this walk is defined (minimum degree at least two), A82's graph-intrinsic iff criterion and infinite family fully answer that question; they do not substitute the edge-space Kemeny constant or an isomorphism-list taxonomy not requested in the source.

For a connected noncycle, a closed set of directed arcs has no incoming transition from outside, because the finite arc transition matrix is doubly stochastic. From any included arc, deterministic continuation through degree-two vertices reaches a branching vertex. At that vertex at least two outgoing arcs are included, hence every incoming arc is included (it can transition to at least one of these), and then all outgoing arcs. Both directions propagate through the adjacent degree-two chains and branching vertices. Connectedness gives irreducibility and finite hitting means.

At a degree-two target v the matrix of first-return ports is stochastic and symmetric by reversal. Both diagonal entries are therefore p; irreducibility implies p>0, since p=0 would make each departure port an isolated class in the embedded chain of departure ports. For consecutive degree-two targets v,w, move the target from v to w. Left-left excursions gain the two forced steps w->v and v->w; right-right lose two; cross-port excursions gain one and lose one. The bijections preserve probabilities and return ports: before a first return, traversing the adjacent degree-two vertex in the direction toward the target forces the next step. Thus the difference of the two conditional means changes by 4p>0. Adjacent degree-two targets cannot both be uniform. Cycles have deterministic return n.

For the remaining graphs put q=2m, a_x=1/d_x, R_xy=1-a_x-a_y>0. Fix a target v and let h_xy be additional hitting time from head y with previous vertex x, with h_xv=0. At x != v define B_x=(1/d_x) sum_y h_xy and j_xy=h_xy-h_yx. The first-step relation gives
    h_yx = 1+(d_x B_x-h_xy)/(d_x-1),
    sum_y j_xy=-d_x,
    (h_xy+h_yx)/2=B_x+(d_x-1)/d_x+(1/2-a_x)j_xy.
Writing U_x=B_x+(d_x-1)/d_x, interior edges have U_y-U_x=R_xy j_xy. For an edge to the target, U_x=(1-a_x)(r_x-1), where r_x=1+h_vx is its conditional positive return mean. These are precisely a resistor system with injection d-q e_v and target resistances R_xv+a_v. Equal target-edge inflows are J_v=q/d_v-1. A common shift of all non-target voltages by J_v a_v converts the modified and base networks when the currents are equal. Both systems have unique currents.

Let M be the symmetric pseudoinverse of the base weighted Laplacian and F=M d. The base potential for target v is F-q M e_v. Summing opposite target currents on edge uv gives q (M_uu+M_vv-2M_uv)/R_uv, hence uniformity requires w_uv=r_eff/R_uv=a_u+a_v-2/q. Conversely impose this identity, set s_uv=I_uv^(v)-J_v, and obtain s_uv+s_vu=0 and sum_{u~v}s_uv=0. Direct substitution yields
    R_uv s_uv = F_u-F_v - m(M_uu-M_vv) + m R_uv(a_u-a_v)
               = Phi_u-Phi_v,
    Phi_x=F_x-m M_xx+m(a_x-a_x^2).
The last identity follows by expanding (1-a_u-a_v)(a_u-a_v). Summing Phi times the zero divergence gives sum_{uv} (Phi_u-Phi_v)^2/R_uv=0. All residual currents vanish. Matrix-tree differentiation gives w_uv as weighted tree inclusion probability. This verifies both directions, including exact target normalization and the positive-resistance precondition.

The regular/biregular reduction follows from constant edge resistance and Foster's identity. For the proposed cyclic Latin-square family, adjacency is equality in one of three coordinates of (x,y,z) with x+y+z=0. Every adjacent pair has k common neighbors and every nonadjacent pair has six. These counts follow by choosing distinct coordinate classes at the two vertices; intersections are distinct as two coordinates determine the third. The graph is strongly regular and connected, hence equiarboreal by the adjacency algebra span(I,A,J). Every clique of size >=5 lies in one coordinate line: otherwise no line contains three members and a chosen member sees at most three others. For k>=6 these lines are characterized by maximum clique size. Automorphisms permute the coordinate classes; a class-preserving one has coordinate permutations f,g,h satisfying f(x)+g(y)+h(-x-y)=0. Subtract their translations and evaluate at x=0 and y=0 to get a common additive automorphism. For even k>=6 the difference orders of (0,1,-1) and (0,k/2,-k/2) distinguish edge orbits. This checks A82's complete proof, not merely its examples.

## 2. New theorem: exact suppression of degree-two vertices

Let G be a finite connected simple noncycle of minimum degree two. If it has adjacent degree-two vertices, it is not locally uniform. Otherwise suppress every degree-two vertex, leaving a connected loopless multigraph H of minimum degree at least three. Each kernel edge e=xy has a chain length l_e in {1,2}; m=sum_e l_e is the ORIGINAL edge count. Kernel degrees d_x are original branch degrees. Then G is locally uniform iff both:

1. Every length-two edge has d_x=d_y.
2. In H with edge resistance R_e=1-1/d_x-1/d_y, every weighted spanning-tree inclusion probability P_e satisfies
       P_e=1/d_x+1/d_y-l_e/m.

In particular, parallel kernel edges must all have the same chain length. If the branch degrees are all d, the kernel network has constant resistance and the condition is the unweighted leverage identity P_e=2/d-l_e/m.

**Proof.** In any weighted spanning tree of the expanded graph each chain is either intact or missing exactly one edge (two missing would disconnect its internal degree-two vertex). Intact chains project to a spanning tree T of H. For an arbitrary chain with resistances r_1,...,r_l and R=sum r_i, its intact weight is prod(1/r_i); its summed weight if incomplete is prod(1/r_i) R. Thus the distribution of projected T is proportional to prod_{e in T}1/R_e, and, conditional on being incomplete, the deleted position i has probability r_i/R_e. In particular original edge omission probability is (r_i/R_e)(1-P_e). This proves the series law without an independence assumption. For length two, A82's iff requires
    (r_i/R_e)(1-P_e)=r_i+1/m, i=1,2.
Divide by r_i>0 and subtract; r_1=r_2, hence d_x=d_y. Summing gives 1-P_e=R_e+2/m. For length one it gives 1-P_e=R_e+1/m. The total chain resistance is exactly R_e=1-1/d_x-1/d_y for both lengths. Conversely under the two conditions all length-two resistances are equal and the displayed omission equation holds for each half, while the length-one equation holds directly. Apply A82's iff. Parallel kernel edges have equal resistance and endpoint effective resistance, hence equal leverage; subtracting their prescribed probabilities gives equal lengths.

Consequences: for minimum kernel degree D, every kernel cut has more than D/2 edges (a tree must cross it, but each P_e<2/D). If H is regular d, it has no articulation: a component of H-v would have more than d/2 incident edges, impossible for two components. More generally, an articulation must have degree at least 2(floor(D/2)+1). Also every series class (edges pairwise forming a two-edge cut) of H has size at most two: a spanning tree can omit at most one class edge and 1-P_e=R_e+l_e/m>1/3. If D>=4 each omission exceeds 1/2 and H has no two-edge cut. For a series pair in the original positive-resistance graph, swapping the unique omitted member between the two positions gives omission-probability ratio r_i/r_j, so local uniformity forces equal resistances. These restrictions apply to arbitrary branch degrees, not merely to examples.

## 3. New theorem: blowup transfer of partial subdivisions

Let H be any connected simple d-regular graph, d>=3, with each edge labelled l_e in {1,2}. Suppose the graph obtained by subdividing exactly the label-two edges is locally uniform. For every integer t>=1 replace each vertex of H by t independent clones and each edge by the complete bipartite graph on its endpoint fibers, assigning each new edge its old label. Subdivide exactly the label-two edges of the new kernel H_t. The resulting graph G_t is locally uniform. Its branch degree is td, its original edge count is t^2 m, where m=sum l_e, and its number of vertices is t|V(H)|+t^2 times the number of label-two edges. If both labels occur, every G_t is neither regular nor bipartite biregular and is not edge-transitive (its edges have two different endpoint-degree pairs).

**Proof (explicit currents, no limiting argument).** In unit resistance fix an adjacent pair i,j of H, and let P be a solution to L_H P=e_i-e_j. In H_t take target clones (i,a),(j,b). For each v,k define
    Q(v,k)=P(v)/t^2
       + [delta_i(v)(delta_a(k)-1/t)-delta_j(v)(delta_b(k)-1/t)]/(td).
The second term sums to zero over each clone fiber. Hence sum_k Q(v,k)=P(v)/t. The blowup Laplacian acts by
    L_{H_t} Q(v,k)=td Q(v,k)-sum_{u~v} sum_l Q(u,l)
                 =delta_i(v)delta_a(k)-delta_j(v)delta_b(k).
Thus Q is an actual unit-current potential, with endpoint drop
    P_t((i,a),(j,b))=[P(i)-P(j)+2(t-1)/d]/t^2.
The hypothesis and Section 2 give P(i)-P(j)=2/d-l_e/m. Substitution yields P_t=2/(td)-l_e/(t^2 m), precisely the kernel criterion of Section 2. This proves transfer for every t, with no assertion that ordinary blowup of the entire already-subdivided graph preserves the property.

## 4. Explicit infinite family

Take H=K_2 square K_3, the triangular prism. Label its three matching edges 1 and six triangle edges 2. Then d=3, m=3+2*6=15. Its unweighted Laplacian inverse on mean-zero vectors has entries
    47/180 (diagonal), -1/180 (same layer, different column),
    -7/180 (opposite layer, same column), -19/180 (opposite layer, different column).
This follows either by multiplying the six-by-six matrix by the prism Laplacian to obtain I-J/6, or by its tensor eigenspace projectors with eigenvalues 2,3,5. The matching-edge leverage is 2(47+7)/180=3/5=2/3-1/15; the triangle-edge leverage is 2(47+1)/180=8/15=2/3-2/15. The condition in Section 2 is satisfied. Section 3 now gives infinitely many connected simple examples G_t with
    n=6t+6t^2, m=15t^2, degree multiset (3t)^(6t), 2^(6t^2).
They are bipartite (color the branch layers differently and every subdivision vertex opposite to its layer) but not biregular, because a matching edge has two degree-3t endpoints and a subdivided edge has endpoint degrees 2 and 3t. Conditional returns equal 2m/d_v, namely 10t on branch vertices and 15t^2 on subdivision vertices. This is a genuine irregular infinite family beyond the regular Latin-square construction and all biregular equiarboreal families.

## 5. Formal and exact evidence

[Lean source](../sims/Q1PrismBlowup8.lean), exact Git blob `400205f25da2b3dbddb6688bd6be924a3b037ce4`: locally replayed with Lean 4.36.0-rc2, compiler exit 0. Thirteen named axiom reports contain only propext, Classical.choice, Quot.sound. In particular `prism_solve` kernel-checks all 216 actual base Laplacian equations and `prism_edge_drop` all edge drops with kernel decide; `clonePotential_solves` and `prism_blowup_solve` are quantified over arbitrary finite clone size and explicitly sum the adjacency lists and Fin t fibers; `prism_blowup_edge_drop` proves the exact leverage identity for every clone pair of every prism edge. The general weighted series bridge algebra and A82's residual-gradient identity are also checked. This is not a finite-size-only Lean test. The probabilistic hitting-time bridge, weighted tree combinatorics, and resistance uniqueness are supplied by the written mathematical proof, not asserted as Lean axioms. [Direct rational replay](../sims/q1_prism_subdivision8.py), exact blob `973c01ea3abbec6bea8081d17ee0659e12c0478a`: independently solves the original killed-arc first-return equations (not the electrical criterion) for t=1,2,3,4, both vertex orbits, all equal to 10t and 15t^2. The prism layer/column symmetries and independent clone permutations give those two orbits.

## 6. Novelty disposition

Scoped searches for the source Condition 3.2, subdivisions and triangular prism found the original paper and secondary descriptions, not this irregular family or suppression/blowup theorem. I inspected the actual source HTML, not a catalog. The recent Li–Sun–Yang [arXiv:2612.12817](https://arxiv.org/abs/2612.12817) abstract concerns the original Q5 and edge-space growth; it does not assert Q1/Q3/Q4. Its full text remains unavailable through the attempted arXiv and alternate mirrors; the final journal article [DOI](https://doi.org/10.1016/j.laa.2026.02.034) is likewise abstract-only in the available retrieval. Thus I retain the existing explicit priority HOLD on the original Q1 rather than treating absence from an abstract as decisive novelty evidence. Q1's two exact-proof mathematical reviews are complete. Sections 2–4 require their own independent mathematical reviews and external-priority clearance; no verified-count increment.
