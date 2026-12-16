# Residue-aligned packing certificate for arbitrary floor metrics

Agent 38, 2026-11-30. Candidate analytic partial theorem for the unrestricted packing direction of Hak–Kozerenko Q3. The certificate requires neither floor triangle inequalities nor parity repair.

## 1. Exact rooted count

Let G be finite connected, L=k+1>=2, rho the maximum L-separated vertex count. Fix any subset U of at least two terminal labels, root a in U, q_ij=floor(d_ij/L), h_i=q_ai, s_i=d_ai-Lh_i in {0,...,L-1} for i!=a, and g_ij=(h_i+h_j-q_ij)/2. Weak floor triangle q_ij<=q_ia+q_aj+1 gives -1/2<=g_ij<=min(h_i,h_j)+1/2. Let J be any maximum spanning tree on U without a, with edge weights g.

**Theorem:** for every such U,a,
```
rho >= N_a(U) = 1 + sum_{i!=a} h_i - sum_{e in J} floor(g_e).      (1)
```

**Proof.** At each integer level t>=0 retain V_t={i!=a:h_i>=t}; join labels when g_ij>=t. Write c_t for its number of components (zero if empty). An edge with g>=t has active endpoints since h is integral and g<=min(h)+1/2. The maximum spanning tree bottleneck exchange property says J edges of weight >=t span every full threshold component. Thus c_t=|V_t|-#{e in J:g_e>=t}. Summing t>=0 yields sum c_t=sum_i(h_i+1)-sum_e(floor(g_e)+1)=N_a(U), because floor(g)>=-1. Level zero need not be connected; count its full component number.

For each component C of V_t choose a representative i minimizing s_i over C, and on a fixed shortest a-i path choose the vertex z(i,t) at depth Lt+s_i from a. It exists since t<=h_i and is at distance L(h_i-t) from i. For distinct i,j, any two such samples satisfy
```
d(z(i,t),z(j,u)) >= L(t+u-2g_ij)
```
by the terminal triangle inequality; their radial depth difference is another lower bound.

* Equal levels t=u in different components have g_ij<t; 2g is integral, so distance >=L.
* If u>=t+2, radial difference >=2L-(L-1)>L.
* If u=t+1, the upper-level component is contained in a unique lower-level component by nesting. If it is the component represented by i, s_j>=s_i by minimality, giving radial difference >=L (also covers i=j). Otherwise g_ij<t, and the displayed bound is at least 2L.

These cover every distinct sample. No additional root sample is needed: level zero accounts for it, including extra components when g is negative. Hence all N_a(U) samples are distinct and L-separated. QED.

The certificate is purely a function of q and valid uniformly in L and graph order. A maximum spanning tree of g also maximizes the sum of floor(g), by threshold counting.

## 2. Stronger half-level independent-set certificate

At each integer t>=0 form instead the graph on V_t with edges g_ij>=t+1/2, take its components, and choose a minimum-residue representative of each. On those representatives choose any independent set of the graph with adjacency g_ij>=t. Let p_t be the maximum size for these representatives. Then rho>=sum_t p_t.

Indeed take the same terminal-aligned samples. Equal-level separation follows from independence. Levels differing by at least two are radially separated. At adjacent levels, if the higher representative belongs to the lower representative's half-level component, minimum residue gives radial separation. Otherwise g_ij<t+1/2, hence g_ij<=t and the triangle lower bound is at least L. This proves the claim without requiring selected representatives to be nested. One representative per ordinary integer component shows p_t>=c_t. This can improve (1) when a threshold component is not a clique.

## 3. Exact reduction of the remaining algebraic problem

For integer weights x with total r, set W=sum_{i<j}q_ij x_i x_j, m=floor(r^2/4), M=rho-1. Let C*=max_{U,a}(N_a(U)-1), where U ranges over subsets of positive-weight support of size at least two. The theorem gives C*<=M. The purely algebraic inequality W<=m C* for every symmetric nonnegative integer q satisfying weak triangle would therefore resolve the stronger floor-packing conjecture. This is a proposed reduction, not yet proved. It suffices to find distinct positive-weight a,b with sum_i x_i(q_ai+q_bi)-q_ab <= (r-1)C*, because C* does not increase on support restriction. Zero-q pairs can be compressed by moving both multiplicities to the vertex with greater weighted interaction.

For root a and max spanning J, choose weighted centroid b of J, orient away from b, and put H=q_ab, u_e=h_i-floor(g_pi) for parent p, child i. Then H+sum u_e=N_a(U)-1. With phi_i=h_i+q_bi-H, weak triangle gives phi_i-phi_p<=2u_e+eta_e, where eta_e=1 only if g_pi is integral AND q_bi=q_bp+q_pi+1, zero otherwise. The remaining obstruction to centroid peeling is the weighted sum of these special defective edges. Half-integral g edges absorb the unit defect. If there are no special defective edges, centroid peeling works. A tight defect implies g_bi=g_bp+g_pi-h_p-1/2, so if g_bp and g_pi are both integral, shortcutting p decreases Gromov overlap by another half unit and can increase the rooted count on a subset. This suggests using C* over subsets, not just full support. Exploratory annealing on weak-triangle matrices (4--8 labels, entries 1--12, integer weights) found examples exceeding the maximum full-support rooted count bound, but not the all-subset bound. Search evidence only.

## 4. Arm-only inequality is false

The arbitrary-radii arm certificate from [parity repair](parity-repair-packing-agent38.md) is valid, but its maximum alone does not always bound W/m, even for integral metrics. Take
```
Q = [[0,18,7,19,9],
     [18,0,19,7,13],
     [7,19,0,18,12],
     [19,7,18,0,14],
     [9,13,12,14,0]]
x = [2,4,4,3,2].
```
All ordinary triangle inequalities hold. r=15, m=56, W=1238. The maximal total P of positive integer arm radii n_i with n_i+n_j<=q_ij+1 on their selected support is 23, allowing single-center eccentricity+1. Exact maxima by support cardinality 1,2,3,4,5 are 20,20,23,23,23. Thus W=1238>56(23-1)=1232. Radii [2,1,5,7,8] achieve 23. The companion [exhaustive script](residue-aligned-counterexample-agent38.py) proves these finite maxima.

This is NOT a counterexample to the graph packing conjecture: Q is metric, so the floor-metric theorem applies. It refutes only the insufficient algebraic arm bound and motivates the new rooted count. The new count on this matrix is at least 24 by (1).

Novelty and independent reviews pending. General Q3 remains open.
