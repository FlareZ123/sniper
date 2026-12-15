# Exact minimum of the Kemeny conductance derivative on trees

Agent 36, 2026-12-15. **Author-level companion theorem**, independent of the all-order maximum interpolation and eventual unrestricted minimum proofs. It proves the path/endpoints conclusion of the original minimum conjecture restricted to trees, not a new original-problem registration. The unrestricted conjecture is already externally refuted.

## Theorem
For every n>=2, over all n-vertex trees T and distinct pairs x,y (including nonedges), the minimum is uniquely attained up to isomorphism by P_n with its two endpoints perturbed:
\[
\min_{T,x\ne y} D_{xy}(T)
=-\frac{((n-1)^2-1)^2}{6(n-1)}
=-\frac{n^2(n-2)^2}{6(n-1)}.
\]

## Proof
Use the electrical identity D=F_x+F_y-V from Agent 11, with F the rooted energy E(e_a-d/q), q=2(n-1), and V the degree-weighted unnormalized potential variance of the unit x-to-y flow. In a tree the unit current traverses the unique x-to-y path of length l>=1; take its potentials as i=0,...,l, and every off-path component has the constant potential of its attachment. Let b_i be the number of off-path vertices attached at i, with sum b_i=n-1-l. The collapsed degree mass at i is
\[
w_i=d_{\rm path}(i)+2b_i.
\]
Indeed each attached tree with s outside vertices contributes s tree edges and total degree 2s distributed across its vertices and attachment. For any path edge j (between j-1 and j), let p_j=sum_{i<j} w_i. Its total contribution to F_x+F_y is
\[
f(p_j)=\frac{p_j^2+(q-p_j)^2}{q^2}.
\]
An off-path edge cutting off s vertices contributes 2(2s-1)^2/q^2 because both roots lie on its other side. Also
\[
V=\sum_i w_i i^2-\frac{(\sum_i w_i i)^2}{q}
=\frac1q\sum_{i<j}w_iw_j(i-j)^2.
\]

### 1. Flatten off-path subtrees
Replace every off-path vertex attached through a branch at i by a leaf directly attached at i. The collapsed masses and all path contributions are unchanged; every off-path edge now cuts off just one vertex, so its contribution becomes 2/q^2. The total is strictly decreased if any former cut had s>=2. Thus at a minimum all off-path vertices are leaves at their attachment.

### 2. Move every interior leaf to an endpoint
Suppose there is a leaf attached at an interior i, 0<i<l. Move this leaf at random to endpoint Z, choosing Z=0 with probability (l-i)/l and Z=l with probability i/l. This is simply a two-point comparison of two valid deterministic trees. The collapsed degree mass 2 moves from i to Z. Since E Z=i, the expected variance gain is exactly
\[
E(V_{\rm new}-V)
=2i(l-i)-4i(l-i)/q
=2(1-2/q)i(l-i).
\]
For the path-energy sum, |f'(p)|=|4p-2q|/q^2<=2/q on [0,q]. The sum of expected absolute changes in p_j is
\[
2i(l-i)/l+2(l-i)i/l=4i(l-i)/l.
\]
Hence the expected path-energy increase is at most 8i(l-i)/(ql); off-path leaf contributions stay unchanged. Because an interior leaf requires l>=2 and n>=l+2>=4, q>=6, and therefore q-2>4/l. The variance gain strictly exceeds the energy increase. At least one deterministic endpoint move strictly decreases D, contradicting minimality. Thus a minimizing tree is a double broom: its x-to-y path of length l and a,b extra leaves at x,y, respectively.

### 3. Extend the path whenever an extra leaf remains
If a>=1, replace x by a new left endpoint one edge farther along an extended path, and attach the remaining a-1 left leaves at that new endpoint. The old x is now the next interior vertex (degree 2). The order and q are unchanged; the old right-side vertices and the right leaves remain in their corresponding positions one unit to the right in the path-potential coordinate.

Write t=2a-1>=1 and r=q-t-2>=1. The old left endpoint group of weight 2a+1=t+2 at coordinate 0 splits into weight t at new coordinate 0, and weight 2 at new coordinate 1. All other masses, totaling r, shift from coordinates i>=1 to i+1. In the pairwise variance formula, the pairs within the shifted group do not change; the weight t at zero is now separated by one extra unit from every other mass. Its variance gain is therefore at least
\[
\Delta V\ge \frac{t(2+3r)}{q}>1.
\]
The strict inequality follows from t(2+3r)-(t+r+2)=t+3tr-r-2>=2r-1>0, using q=t+r+2.

Every old path-edge cut mass is unchanged; exactly one new path-edge term f(t)<=1 is added, while the number of off-path leaves drops by one. Hence \(\Delta(F_x+F_y)=f(t)-2/q^2<1\). The derivative strictly decreases. The symmetric argument applies if b>=1. At a minimum no extra leaf remains, so the path traverses all n vertices and its perturbed pair is exactly its two endpoints.

### 4. Evaluate the path score
Put l=n-1 and q=2l. For the path, w_0=w_l=1 and every interior w_i=2. Thus sum_i w_i i=l^2 and sum_i w_i i^2=(2l^3+l)/3. Consequently V=(l^3+2l)/6. (Equivalently sum_i w_i i^2=(2l^3+l)/3 and subtract l^3/2 to obtain (l^3+2l)/6.) The cut masses are p_j=2j-1, j=1,...,l. Direct summation gives
\[
F_x+F_y=\sum_{j=1}^l f(2j-1)=\frac{4l^2-1}{6l}.
\]
Subtracting V yields \(- (l^2-1)^2/(6l)\), as claimed. Each transformation in steps 1–3 was strictly improving whenever its excluded structure occurred, giving the equality classification at every order.

## Scope
This proves the original path-minimizer shape exactly within trees; it does not assert it for general graphs (where the balanced barbell gives a much more negative order-n^4 value). The proof uses only the exact derivative identity, tree cuts, a two-point convexity comparison and a local extension, with no numerical search or external theorem. Independent review and priority check pending; no original-count change.

## General bridge-chain localization lemma for the minimum

The argument of Step 2 does not require the attached component to be a tree or a leaf. Suppose G is any connected simple graph, and its perturbed pair x,y is joined by a path of l bridges. Removing those bridges leaves l+1 connected components H_i, one containing each path vertex i. The unit potential is constant on H_i with values i (or their negatives). Put M_i=2|E(H_i)| and w_i=d_path(i)+M_i. Both roots' contributions from the non-path edges in H_i are the rooted internal energy at i with unnormalized nonroot demands -d_v (and balancing root demand), divided by q^2; this follows from the grounding/bridge decomposition. Thus they depend only on the rooted internal graph and q, not on the attachment's path location.

Suppose 0<i<l and H_i has at least one internal edge. Relocate all edges of H_i incident to its attachment i so that they are instead incident to one path endpoint Z, leaving the other vertices/edges of H_i unchanged. This retains simplicity (H_i's nonroot vertices belong to no other component), connectedness, order, edge count, and the same length-l bridge path between x,y. All nonpath energy contributions are unchanged by this rooted relabeling: each internal component still has its own fixed nonroot degree demands, and both roots project to its attachment. At the old endpoint there may already be a graph attached, but it meets the relocated graph only at that root, so its independent energy is unchanged.

With M=M_i>0 and Z distributed as in Step 2, the expected variance gain is M(1-M/q)i(l-i). The expected sum of absolute changes in the cumulative cut masses is 2M i(l-i)/l, so the expected path-energy increase is at most 4M i(l-i)/(ql). The remainder q-M contains at least the 2l degree mass of the path edges; hence q-M>=2l>4/l for l>=2. Thus the variance gain strictly exceeds the possible energy increase. At least one of the two relocations strictly decreases D.

Consequently, a minimizing graph within the class of bridge-chain perturbation pairs must consist of two rooted endpoint graphs joined by a simple path with no interior attachment. This is an all-order structural reduction in that class, with arbitrary (not necessarily complete) endpoint graphs. It does not show that an unrestricted minimizing pair has only bridges between its endpoint components; nor does it by itself prove the endpoint graphs are cliques. The earlier eventual exact minimum proof establishes the stronger eventual two-clique statement by separate stability and missing-edge arguments.

## Exact unicyclic minimum within the bridge-chain class

For n>=4, among connected simple unicyclic graphs with a perturbed pair joined by a path consisting solely of bridges, the unique minimizer is a triangle with a path of n-3 edges attached at one triangle vertex, perturbed at that attachment vertex and the far path tip. Its derivative is
\[
-\frac{n^5-56n^3+228n^2-296n+81}{6n^2}.
\]
This theorem is restricted to bridge-chain pairs, not all unicyclic pairs (one endpoint inside the cycle need not satisfy the restriction).

Proof: by the preceding localization, the graph has two rooted endpoint components, one unicyclic and one a tree, joined by a path of l>=1 bridges. The total degree q=2n is fixed. For fixed component orders their internal volumes are fixed, so the path energies and variance are fixed; the remaining quantity to minimize is the sum of their local raw energies W divided by q^2, twice for the two roots. We minimize each separately.

For a connected rooted local graph on k vertices and m edges, let d_0 be the root degree, and h_v the hitting time to the root. The first-step equations, multiplied by d_v and summed over all nonroot vertices, give
\[
W=\sum_{v\ne0}d_v h_v
=(2m-d_0)+\sum_{v\ne0}(d_v-\mathbf1_{v\sim0})h_v
\ge 4m-3d_0,
\]
because each h_v>=1 and the coefficients in the latter sum are nonnegative. For a tree, m=k-1 and d_0<=k-1, so W>=k-1, with equality only if d_0=k-1, i.e. a star rooted at its center. (The singleton case has W=0.) For a unicyclic graph, m=k and d_0<=k-1. If d_0<=k-2 then W>=k+6. If the root is universal, all k-1 root edges are present and there is exactly one edge among the other vertices; its two endpoints have degree 2 and hitting time 2, all other nonroot vertices have degree 1 and hitting time 1. Hence W=k+5, strictly below k+6. The unique optimum is a triangle at the root plus k-3 leaves. The local energy computation uses the component's internal degrees; the single path-edge incident to the root only changes its balancing demand, not the nonroot hitting equations.

Now extend the bridge path by one edge whenever either endpoint component has an extra leaf. Transfer the other edges of that endpoint graph to the new endpoint and place the old endpoint at the adjacent interior position. The total order, size and q stay fixed. Exactly one extra leaf is consumed, so the local raw W decreases by one. The old endpoint's total collapsed mass splits into t>=1 at the new endpoint and 2 at the next interior point, with other masses totaling r>=1 shifted right by one. The calculation of Step 3 gives variance gain >=t(2+3r)/q>1, while the path-energy increase is at most 1 and the local-energy sum strictly decreases. This forces the endpoint components to be respectively the triangle and the singleton. The result is a triangle with a pendant path, length l=n-3.

For its value, set coordinate zero at the triangle attachment. Its collapsed mass is 7, each interior path mass is 2, and the far endpoint mass is 1. Hence M_1=l^2, M_2=(2l^3+l)/3 and V=M_2-M_1^2/(2l+6). Its cut masses are 2j+5, j=1,...,l, and the triangle rooted raw energy is 8. Therefore
\[
D=\frac{16+\sum_{j=1}^l[(2j+5)^2+(2l+6-2j-5)^2]}{(2l+6)^2}
-\frac{2l^3+l}{3}+\frac{l^4}{2l+6}.
\]
Expanding yields the displayed formula. All nontrivial transformations are strict, so the equality assertion follows. No new original-problem registration or priority claim.

### Consequence for the unrestricted unicyclic minimum: a cycle-current block is necessary

For n>=4 no unrestricted unicyclic minimizer can have a pair joined only by bridges. Indeed, take the optimal bridge-chain triangle lollipop above, with path length l=n-3 and q=2n. Move the triangle-side perturbed vertex from its attachment to a nonanchor triangle vertex, leaving the far path tip fixed. The old potentials are 0 on the triangle and i along the path; the new triangle increments are -2/3 at the new perturbed vertex and -1/3 at the other nonanchor (the anchor stays zero). Old weighted mean is l^2/q, the degree-weighted sum of the increments is -2, and their degree-weighted square sum is 10/9. Thus
\[
V_{\rm new}-V_{\rm old}=4l^2/q+10/9-4/q.
\]
Only the first rooted energy changes, and only its triangle contribution: the projected stationary probabilities there are (1-4/q,2/q,2/q), and the K_3 pseudoinverse is 1/3 times the identity on the zero-sum subspace. Replacing the root at the first coordinate by the second increases that energy by (2/3)(1-6/q). Therefore the net derivative change is exactly
\[
D_{\rm new}-D_{\rm old}=-4/9-4l^2/q<0.
\]
Every unrestricted unicyclic minimizing pair therefore induces a nonzero unit flow around its cycle. The remaining task is to optimize the two arcs of that cycle and the off-cycle bridge attachments; this manuscript does not assert the unrestricted unicyclic minimizer is necessarily the nonanchor triangle lollipop.

## Unrestricted unicyclic minimum: reduction to a cycle with two pendant paths

For every n>=4, any unrestricted unicyclic minimizing graph/pair consists of a cycle of length c>=3, two distinct cycle attachment vertices, and two (possibly zero-length) paths from those vertices to the perturbed endpoints, with no other vertices or edges. This reduces the remaining exact optimization to the cycle arc lengths and the two path lengths. No claim is made here about their optimal values.

By the preceding strict comparison a minimizer has nonzero current around its unique cycle. Its current-support skeleton S is the full cycle, and the two unique bridge paths from distinct cycle vertices to x,y. Every edge outside S belongs to an attached tree and has zero pair current. Flatten such trees to leaves attached to their skeleton vertices, as in Step 1: the collapsed masses and all skeleton energies stay the same, and the exterior energies decrease strictly unless the attached trees were already stars.

We show that every extra leaf not at x or y can be strictly relocated to one of them. Normalize the unit potential on S by phi_x=0, phi_y=R, where R is the effective x-y resistance. At every skeleton vertex i distinct from x,y, 0<phi_i<R because all currents on the two paths and the two cycle arcs are nonzero. Put alpha=phi_i/R. Let Z be x or y with probabilities 1-alpha and alpha. The collapsed stationary distribution p on S changes to p'=p+epsilon(e_Z-e_i), epsilon=2/q, on relocating a single leaf. The expected variance gain is
\[
E(V'-V)=2(1-2/q)\phi_i(R-\phi_i).
\]
The two rooted skeleton energies F_x+F_y can be evaluated using the inverse Laplacian energy inner product on S. Write
\[
\delta=(1-\alpha)e_x+\alpha e_y-e_i.
\]
Exact quadratic expansion gives the expected change of these two energies as
\[
2\epsilon\langle 2p-e_x-e_y,\delta\rangle_E+
2\epsilon^2[(1-\alpha)R_S(i,x)+\alpha R_S(i,y)].
\]
The linear term is nonpositive. Indeed the potential z=L_S^+\delta has z_x=z_y, since its difference between y and x is the dot product of delta with the unit x-y potential phi, which is zero. Its only positive injections are at x,y and its only negative injection at i. The maximum principle gives z_v<=z_x=z_y for all v, so the displayed energy inner product is 2 sum p_v(z_v-z_x)<=0.

Both cycle-arc currents have magnitude at least 1/c: they are respectively p_arc/c and (c-p_arc)/c. Along the outer paths the current magnitude is 1. There is a monotone-potential path from i to each perturbed endpoint. Its length is at most c times its potential drop, and effective resistance is at most that length. Hence R_S(i,x)<=c phi_i and R_S(i,y)<=c(R-phi_i). The expected energy increase is thus at most
\[
4\epsilon^2 c\phi_i(R-\phi_i)/R.
\]
Exterior leaf energies do not change. The variance gain strictly exceeds this upper bound provided q(q-2)R>8c. Here q=2n and R>= (c-1)/c>=2/3; an extra leaf implies c<=n-1. Thus q(q-2)R >= (8/3)n(n-1)>8c for n>=4. This verifies the strict inequality and excludes every extra leaf at an interior skeleton vertex.

Finally, if an extra leaf remains at x or y, extend the corresponding path by one edge, transferring all other incident off-skeleton leaves to the new endpoint. If the old endpoint is outside the cycle, the exact Step 3 argument applies: every other skeleton voltage is at least 1 from that endpoint, and the mass splits into t=2a-1>=1 at the new endpoint and 2 at the old endpoint, with a extra leaves originally. If the old endpoint is on the cycle, transfer only its other leaves (not its two cycle edges); now the old cycle vertex has degree 3, and the mass splits into t=2a-1 at the new endpoint and 3 at the old vertex. Shift all other potentials by one, so all old pairwise distances remain unchanged except those involving the mass t at new zero. In either case all former skeleton contributions to F_x+F_y are unchanged: for the cycle block the aggregated mass at its attachment is unchanged, and both roots project to the same cycle vertices as before. The new path edge adds f(t)<=1 and one exterior leaf disappears.

In the on-cycle case let r=q-t-3 denote the total other mass. Its variance gain is
\[
\Delta V=\frac{t}{q}\left[3+\sum_{\text{other }v}w_v(2\phi_v+1)\right].
\]
If t>=3 then q-t>=3+r>=7 (there are at least two other cycle vertices of degree at least 2), and t(q-t)/q>1. If t=1, the gain is (q-1+2 sum_other w_v phi_v)/q>1 because the opposite cycle attachment has degree mass at least 2 and its voltage is at least 2/3. In both cases the gain strictly exceeds the new path-edge energy, while removal of the extra leaf also reduces exterior energy. This contradiction excludes all endpoint extra leaves.

The resulting skeleton has exactly n vertices. It is specified by positive integer arc lengths p,c-p and nonnegative path lengths l_x,l_y with c+l_x+l_y=n. All energies follow from a cycle's grounded inverse and the bridge cut sums. The exact minimizer within these integer parameters remains open here; the preceding results prove that no arbitrary attached trees or bridge-only pair need be considered.
