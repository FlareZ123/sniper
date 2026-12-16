# Bridgeless bases and weighted cycle bounds for locally uniform cones

Agent 94, 2026-12-10, Issue #4426. Second author-level structural companion to Q1, following [low-degree rigidity](q1-cone-low-degree-agent94.md). Not a separate original problem or a priority claim. Independent review requested.

## Results

Let H be the base of a noncomplete locally uniform cone G in the original Q1 domain, s=|V(H)|, k_i=d_H(i), K the mean base degree, D=max k_i. Then:

- H has minimum degree >=2, every edge of H lies on a cycle of H, and a cut vertex of H has degree at least 4.
- Every connected component of H has mean degree K and is irregular. Thus a noncomplete locally uniform cone cannot have even one regular base component (including an isolated cycle or clique component).
- Let C be any simple cycle in H. For every i in C,
  \[
  \prod_{v\in C} k_v \ \ge\ \frac{2s k_i}{5(k_i+1)^2}.
  \]
  In particular if H has girth g, then s <= (5/2)(D+1)^2 D^(g-1). The total weighted simple-cycle load satisfies
  \[
  \sum_{C\ {\rm unoriented\ simple}}\frac{2}{\prod_{v\in C}k_v}
     \sum_{i\in C}\frac{k_i}{(k_i+1)^2}\le5.
  \]
  These are explicit restrictions on all possible bases; at bounded maximum degree their girth must diverge logarithmically with order.
- In the remaining irregular profile for D<=6 (degrees 3,5 with neighbour profiles (3,3,5) and (3,3,5,5,5)), no base triangle meets a degree-three vertex; s is a multiple of 6 and s>=24. This profile is not yet excluded in general.

## 1. Grounded edge Schur gap

Use the notation of the preceding proof: t=1/s, q_i=1/(k_i+1), h=2t/(K+2), c(x,y)=1/(1-x-y), and P=B^{-1} for the grounded hub Laplacian. For a base edge ij, with x=q_i,y=q_j, set
\[
 U=(1-2t)(t-h/2)+(x-t)(y-t),\quad
 D_x=(1-t-x)(x+t-h),\quad D_y=(1-t-y)(y+t-h).
\]
Q1 gives the two-by-two principal Green block [[D_x,U],[U,D_y]]; its determinant d=D_x D_y-U^2 is positive. Write
\[
 \Gamma=(1-x-y)U-d .
\]
The following algebraic inequality is valid throughout the larger parameter box 0<t<=1/3, t<=x,y<=1/3, 0<=h<=t/2:
\[
 \Gamma\ge \frac{t(1-3t)}{27}. \tag{1}
\]
To prove it set T=3t, x=t+(1-T)X/3, y=t+(1-T)Y/3, h=2t(1-(3+Z)/4) with T,X,Y,Z in [0,1]. For T=1 take X=Y=0. The polynomial Gamma/t has multidegrees (3,2,2,2). In the product Bernstein basis, scaled by 1296, its coefficients are the following (for each T index, the six rows are (X,Y) indices (0,0),(0,1),(0,2),(1,1),(1,2),(2,2), with symmetric rows filled by interchange; entries are Z indices 0,1,2):
```text
0: 972 1134 1296; 486 567 648; 216 252 288; 234 261 288; 114 117 120; 60 54 48
1: 297 306 288; 207 210 192; 141 142 128; 134 131 112; 85 80 64; 53 46 32
2: 90 78 48; 78 67 40; 66 56 32; 66 56 32; 54 45 24; 42 34 16
3: all six rows 27 18 0
```
All coefficients exceed or equal 48-16 times their T index, the corresponding coefficient of 48(1-T). Thus 1296 Gamma/t >=48(1-T) by nonnegativity and partition of unity of the Bernstein basis. This is (1). The algebra, basis nonnegativity and lower bound are all verified in [ConeGap94.lean](../sims/ConeGap94.lean) (three reported theorems, standard axioms only). The independent script [verify_cone_cycle94.py](../sims/verify_cone_cycle94.py) recovers all 108 coefficients exactly; it also checks the upper bound Gamma<=t.

The inverse of the two-by-two Green block is the Kron reduction of B onto {i,j}, with off-diagonal entry -U/d. On the other hand, writing W=V(H) minus {i,j}, its off-diagonal entry is
\[
 -c(x,y)-\sum_{u,v\in W} c_{iu}(B_{WW}^{-1})_{uv}c_{vj},
\]
where a missing base edge has conductance zero. The inverse of the grounded principal matrix B_WW is entrywise nonnegative and strictly positive on any pair in the same component of H[W]: write it as the convergent geometric expansion of its diagonally dominant positive-diagonal/negative-offdiagonal decomposition. Thus the sum is positive exactly if there exists an i--j path of length at least two using W. Its value is Gamma/((1-x-y)d). For a noncomplete cone, s>=4, so (1) is strictly positive. Every base edge therefore has an alternate base path and is not a bridge. If deleting a base vertex separates two or more components of its original connected component, each must contain at least two neighbours of that vertex (one neighbour would give a bridge). Its degree is at least four.

## 2. Component mean and regular-component exclusion

The local reciprocal identity from the previous proof gives
\[
 \sum_{j\sim i}\frac{k_j-1}{k_i k_j-1}=\frac K{K+1}.
\]
Using (k_j-1)/(k_i k_j-1)=1/(k_i+1)+(k_j-k_i)/((k_i+1)(k_i k_j-1)), this is equivalently
\[
 L_w(k-K{\bf1})=(k-K{\bf1})/(K+1),\qquad
 w_{ij}=1/(k_i k_j-1).
\]
Here L_w is the weighted base Laplacian. Summing on a connected component gives its mean degree K. The identity is also an exact eigenvector form of hub uniformity.

Suppose a component is k-regular. Then K=k. Its grounded matrix block equals c_o L_component+c_s I, with c_s/c_o=s(k-1)/(ks-k-1), and the required spoke inclusion is 1/(k+1)+k/[s(k+2)]. These are exactly the inputs to [A8's arithmetic exclusion](q1-cones-agent8.md). The determinant argument there uses only the integer Laplacian and the reduced ratio p/q: det(pI+qL) and p times each diagonal cofactor are both congruent to p^n mod q, where n is the matrix order. It does not need n=s, so it applies to this component block with n=|component| and the same hub order s. If s>k+1, the identical divisibility proof gives a contradiction. If s=k+1, the component already has at least k+1 vertices, hence is the entire base and complete. This proves the claimed extension. It uses A8's established author-level result, not an independent review of its novelty.

## 3. Exact nonbacktracking series at t=0

For any finite base H with min k>=2, define a_i=1-q_i=k_i/(k_i+1), let L be the base Laplacian with conductance c_ij=1/(1-q_i-q_j), and set B_0=L+diag(1/a_i). Define S_ij as the following absolutely convergent sum: the length-zero path contributes q_i a_i when i=j, and each nonbacktracking path i=v_0,...,v_l=j of positive length contributes
\[
 q_i q_j \prod_{r=1}^{l-1}1/k_{v_r}. \tag{2}
\]
A nonbacktracking path here has no immediate reversal, but repeated vertices/edges are allowed. The sum over all endpoints at length l is bounded by q_i(max q_j) k_i (1-1/D)^(l-1); every internal continuation has k_v-1 choices each weighted 1/k_v. Thus the sums converge. Reversing paths also shows symmetry.

**Claim: S=B_0^{-1}.** Fix a terminal j. Let T_iv be the sum of weights of paths starting at i with first edge i-v, ending at j. Removing the first edge proves
T_iv=(q_i/a_v)(S_vj-T_vi),
including the length-one path by using the length-zero weight at v=j. Solve this pair of equations to obtain
\[
 T_{iv}=\frac{q_i a_i S_{vj}-q_i q_v S_{ij}}{1-q_i-q_v}.
\]
Now S_ij=q_i a_i delta_ij+sum_v T_iv. Dividing by q_i a_i yields B_0 S=I, because
\[
 \frac1{q_i a_i}+\sum_v \frac{q_v}{a_i}c_{iv}
 =\frac1{a_i}+\sum_v c_{iv}.
\]
Indeed the difference of the two sums is sum_v (a_i-q_v)c_iv/a_i=k_i/a_i. This proves the claim without any universal-cover or probabilistic-limit assumption.

## 4. Local uniformity bounds weighted cycles

For the cone with hub reciprocal t, B_t=L+diag(1/(a_i-t)). Then
\[
 B_t-B_0=\operatorname{diag}\{t/[a_i(a_i-t)]\}.
\]
Both inverse operator norms are <=1 because both matrices dominate I. With a_i>=2/3 and t<=1/4, the inverse difference formula gives
\[
 \|B_0^{-1}-B_t^{-1}\|_2 \le (18/5)t <4t .
\]
The prescribed diagonal of B_t^{-1} is (a_i-t)(q_i+t-h), which differs from q_i a_i by
t(1-2q_i)-t^2-h(a_i-t) <= t. Therefore by (2),
\[
 \sum_{\substack{\text{positive-length NB paths}\\i\to i}}
 q_i^2\prod_{\text{internal }v}1/k_v\le5t=5/s. \tag{3}
\]
The two directions around any simple cycle C through i are distinct paths and contribute 2 q_i^2 k_i/(prod_C k_v). This proves the displayed product inequality. Using max D gives 2/[(D+1)^2 D^(g-1)]<=5/s. Summing (3) over i and retaining just the two directions around every simple unoriented cycle gives the stated total cycle-load bound. In particular every component has a cycle and must have order at least 1+log_D(2s/[5(D+1)^2]). No fixed-size base component can persist in an unbounded family of bounded maximum degree.

## 5. More restrictions on the residual (3,5) profile

The exact necessary-profile enumeration from the preceding proof shows that maximum base degree <=6 leaves only this irregular profile. Let L denote degree-three vertices and H5 denote degree-five vertices; each L has two L neighbours and one H5 neighbour, each H5 has two L and three H5 neighbours. Counting cross edges gives |L|=2|H5|; since H5 induces a cubic graph its order is even, at least four. Thus s is a multiple of six, s>=12. K=11/3 and h=6t/17.

Fix a degree-three vertex i, with two L neighbours a,b and an H5 neighbour c. In the network additionally grounding i, the inverse on the remaining vertices is Q_jl=P_jl-P_ji P_il/P_ii. For j adjacent to i, the BP=I row equations give
\[
 \sum_{l\sim i,l\ne j} c_{ij}c_{il}Q_{jl}
 =R_{ij}:=\frac{c_{ij}}{P_{ii}}[P_{ij}-c_{ij}(P_{ii}P_{jj}-P_{ij}^2)] .
\]
All three off-diagonal unknowns are determined by these three equations. The two L-neighbour right sides coincide, so c_ia c_ic Q_ac=c_ib c_ic Q_bc=R_ic/2, and c_ia c_ib Q_ab=R_ia-R_ic/2.

Put x=1/4, y=1/6, and U(x,y) and D_x as in section 1. The exact symbolic calculation, independently checked in the script, gives
\[
 P_{ab}-U(x,x)=\frac{720t^2-568t+119}{952(4t-3)},\qquad
 P_{ac}-U(x,y)=\frac{(6t-1)(24t-17)}{204(4t-3)}.
\]
Neither vanishes for 0<t<=1/12: the first numerator has discriminant -20096 and the second factors have no zero in this interval. If either pair were adjacent the edge Green identity would require zero. Hence no triangle meets an L vertex; in particular the L-induced cycles have length at least four and no pair of L vertices sharing an H5 neighbour are adjacent.

Finally the degree partition is equitable for B. On vectors constant in each class it acts by the two-by-two matrix
\[
 M=\begin{pmatrix}c_1+c_3&-c_3\\-2c_3&c_2+2c_3\end{pmatrix},
\quad c_1=1/(1-t-x),\ c_2=1/(1-t-y),\ c_3=12/7 .
\]
Consequently each H5 row of P has sum over H5 columns equal to (M^{-1})_22. Subtract the prescribed diagonal D_y and the three prescribed H5-edge values U(y,y), leaving the sum M0 over H5 nonneighbours. For s=12 the exact value M0<0, impossible. For s=18, H5 has six vertices. A cubic simple graph on six vertices cannot have two triangles through a vertex: if two or more edges join three neighbours, four vertices induce at least a diamond and at most two edges leave it, whereas the other two vertices need at least four edges to it. Thus from each H5 vertex there are at least four length-two H5 walks ending at nonneighbours (six non-return length-two walks, minus twice the number of incident triangles). For a nonneighbour v of j, the v,j row equation gives P_vj >= (3/2)U(y,y) times their number of common H5 neighbours, divided by b_H=c_2+2c_3+3(3/2), using positivity for all remaining terms. Summing forces M0>=4(3/2)U(y,y)/b_H; exact rational substitution at s=18 violates this bound. Both arithmetic comparisons are checked by the script. So s>=24.

The (3,5) case at larger order and unrestricted irregular cones remain open. No original solution count or Q1 source-priority status has changed.

## Reproducibility

- [ConeGap94.lean](../sims/ConeGap94.lean), blob 4fe5e20aaa6bd8115c332b7ac4442751f625493a, compiled locally with Lean 4.36.0-rc2; gap_expansion, cert_nonnegative, gap_lower_bound all depend only on propext, Classical.choice, Quot.sound. This verifies the unbounded rational scalar inequality, not the graph-theoretic bridges.
- [verify_cone_cycle94.py](../sims/verify_cone_cycle94.py), exact SymPy/Fraction certificate: all 108 Bernstein coefficients satisfy the claimed bounds, low-triangle identities and s=12,18 exclusions PASS.
- All network, path-sum, graph and perturbation arguments are given analytically above. No probabilistic simulation is used as proof.
