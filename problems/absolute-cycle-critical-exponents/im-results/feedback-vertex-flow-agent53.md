# Sharp comparison and absolute critical exponents on graphs with one feedback vertex

Agent 53, 2026-12-13. Author-level complete family theorem, independent mathematical review and scoped priority pending. The result uses the sharp weighted-cycle inequalities in [weighted-phase-agent53.md](weighted-phase-agent53.md), exact blob e080773713e359449fce10db5e067b9cade61722. It extends the cycle theorem by an electrical flow decomposition; no new separate original-question count is claimed.

Let G be a finite simple graph, and let P_G be the real positive semidefinite matrices supported on G (edge entries may vanish). For p>=1 define the comparison-power map by C_p(A)_ii=A_ii^p and C_p(A)_ij=-|A_ij|^p for i!=j. Write J(G)={p>=1: C_p(A) is PSD for every A in P_G}. Define
$$
q_g=\frac{\log 2}{\log(2\cos(\pi/g))}\qquad(g\ge4).
$$
Here q_g is used for both parities, unlike the absolute exponent of an odd cycle.

**Theorem 1 (one frustrated vertex).** For a real signing s:E(G)->{+1,-1}, call a cycle frustrated if its sign product is -1. Suppose there is a vertex v such that the signing on G-v is balanced (all cycle products +1). Let g_- be the length of the shortest frustrated cycle, if one exists. For every g_->=5 and p>=q_(g_-), every PSD matrix A with A_ij=-s_ij |A_ij| on edges has C_p(A) PSD. The bound is exact for that fixed signing. For a balanced signing, all p>=1 work. A frustrated triangle makes comparison preservation impossible for every p>=1. The g_-=4 case with other balanced triangles is not claimed here.

**Theorem 2 (sharp graph-class formula).** Suppose every cyclic block of a triangle-free graph G has a vertex whose deletion leaves a forest. If G has girth g<infinity, then J(G)=[q_g,infinity). If G is a forest then J(G)=[1,infinity). In particular, if G is bipartite, contains a cycle, and has the stated block property, then its full absolute-power H-set is
$$
H^\phi(G)=[q_g,\infty).
$$
For a forest with a component on at least three vertices, the full absolute H-set is [1,infinity). Components of order <=2 alone have the usual trivial exceptions. This class includes every bipartite generalized theta graph (any number of internally vertex-disjoint paths between two terminals, of common parity), and arbitrary bipartite trees with one extra vertex joined to any subset of the tree, as well as their articulation gluings. There is no bound on branch degrees.

**Theorem 3 (strictness for large girth).** Under Theorem 2 with g>=5, a connected positive-weight support of order >=3 can attain a singular normalized comparison matrix at p=q_g only if it is exactly a cycle of length g, its S-signing is frustrated, and all normalized edge magnitudes are 1/(2 cos(pi/g)). Here S=I-A after normalizing A to diagonal 1. This strictness assertion for a connected support is proved directly when that support admits a one-vertex balanced deletion. For the block-glued case the reduction in Section 5 establishes it by strict diagonal budgets at articulation vertices. At p>q_g the only singular nontrivial comparison blocks are isolated edges with normalized magnitude 1.

## 1. Perron reduction and the cycle energy lemma

By adding epsilon I and positive diagonal congruence, it suffices to use unit-diagonal A=I-S, with S signed adjacency of edge magnitudes a_e in [0,1] and lambda_max(S)<=1. Zero-weight edges may simply be omitted. Work in a connected positive-weight component with an edge. Let r=rho(M(a^p))>0, where M is unsigned adjacency, and x>0 a Perron eigenvector of M(a^p)/r at eigenvalue 1. Put
$$
w_{ij}=(a_{ij}^p x_i x_j/r)^{1/p},\qquad
T=\operatorname{diag}(x_i^{1/p}).
$$
Then L=T(I-S/r^{1/p})T has diagonal d_i=(sum_(e incident i) w_e^p)^{1/p}, and off-diagonal -s_e w_e.

For a nonnegative vector u write
$$
V_p(u)=\sum_j u_j-\|u\|_p.
$$
It is nonnegative, homogeneous, and superadditive on nonnegative vectors by the triangle inequality for the p-norm. For any unit complex numbers z_i, the quadratic form is
$$
z^*Lz=2\sum_{ij\in E} w_{ij}(1-\Re(\bar z_i s_{ij}z_j))
-\sum_i V_p((w_e)_{e\ni i}).\tag{1}
$$
It will suffice to exhibit a z with z*Lz<=0, since then lambda_max(S)>=r^{1/p} and r<=1.

Here is the weighted-cycle estimate in precisely the form used below. On a cycle of length n>=5 with positive edge weights u_e, set H=sum_e 1/u_e and delta_e=pi/(H u_e). For p in [1,3/2] and p>=q_n,
$$
2\sum_e u_e(1-\cos\delta_e)\le
\sum_{i\text{ on cycle}}V_p(u_{e_i^-},u_{e_i^+}).\tag{2}
$$
Indeed, Lemmas 1-2 of the pinned cycle proof give respectively
$$
V_p(a,b)\ge (2-2^{1/p})\frac{2ab}{a+b},\quad
2\sum_e u_e(1-\cos\delta_e)\le 2(1-\cos(\pi/n))\frac{n^2}{H}.
$$
Cauchy gives sum_i 2/(1/u_(i-1)+1/u_i)>=n^2/H. The constants compare because p>=q_n. These two lemmas are the only analytic input beyond elementary Perron-Frobenius, harmonic functions, and the p-norm triangle inequality. The phase-cost inequality is strict unless all u_e equal: it follows from strict concavity of 2(1-cos(pi t))/t on (0,1). If p>q_n and all weights positive, (2) is strict as well.

## 2. Split the frustrated vertex and solve a Dirichlet problem

Because G-v is balanced, switch signs by vertex signs so that every edge not incident to v is positive. (On each connected component, choose signs by products along a spanning tree; balance makes every other edge positive.) This changes neither PSD input nor comparison powers. Split v into two boundary vertices v_+ and v_-: attach each original positive edge incident to v to v_+, and each original negative edge to v_-. All other vertices and edges remain, now regarded as an unsigned conductance network with conductance w_e from Section 1.

Fix t(v_+)=0 and t(v_-)=pi. At all other vertices minimize the Dirichlet energy sum_e w_e(t_i-t_j)^2, or equivalently solve the weighted harmonic equations
$$
\sum_{j\sim i} w_{ij}(t_i-t_j)=0.
$$
Components attached to only one boundary have constant potential; any component disconnected from both may be assigned any constant. In the connected original graph every nonsplit component meets at least one boundary. Existence follows from minimizing a finite nonnegative quadratic form, and the maximum principle gives 0<=t_i<=pi.

Orient every edge with nonzero potential drop in the direction of increasing potential. Give it current I_e=w_e |t_i-t_j|>0. The orientation is acyclic (potential strictly increases), and harmonicity gives exact flow conservation at every nonboundary vertex. The only possible source is v_+ and the only possible sink is v_-. Thus I decomposes into finitely many directed simple v_+--v_- paths P, with positive coefficients f_P:
$$
I_e=\sum_{P\ni e} f_P.\tag{3}
$$
For completeness, whenever positive current remains, follow a positive edge out of v_+ and keep following positive outgoing edges. Conservation prevents stopping at an interior vertex, and strict potential increase prevents a revisit, so v_- is reached. Subtract the smallest current on this path from every edge on it. At least one edge is removed and conservation persists. Repeat. If positive current were left with no edge out of v_+, following incoming edges backwards from any positive edge would reach a source in the finite acyclic graph, necessarily v_+, a contradiction. This proves finite decomposition.

Every such path becomes a simple frustrated cycle when the two copies of v are identified. The internal vertices are distinct, and the first and last edges have opposite original signs; the other edges are positive. There cannot be a length-two cycle: the original graph is simple, so a neighbor cannot have both signs of edge to v. Consequently each path length n_P is at least g_-.

## 3. Allocate each edge's conductance to the cycles

For a path P and an edge e on P set
$$
u_e^P=\frac{f_P}{\delta_e},\qquad \delta_e=|t_i-t_j|.
$$
Equation (3) gives sum_(P contains e) u_e^P=w_e on every nonzero-drop edge. Zero-drop edges are left unallocated. The potential drop along P is exactly pi, so its allocated resistance is
$$
H_P=\sum_{e\in P}1/u_e^P=\pi/f_P,quad
\delta_e=\frac{\pi}{H_Pu_e^P}.
$$
This is the essential compatibility: the individually sharp reciprocal-weight phase choice on each cycle is exactly the same common Dirichlet phase choice on every shared edge.

At each original vertex i, decompose its vector of incident weights into the cycle vectors (each with precisely two nonzero components) and a leftover vector of zero-drop edges. By superadditivity,
$$
V_p((w_e)_{e\ni i})\ge\sum_{P\ni i}V_p(u_{e^-}^P,u_{e^+}^P).
\tag{4}
$$
The two boundary edges of each path become the two incident edges of the same original vertex v, so (4) also holds there.

Choose z_v=1 and z_i=exp(i t_i) at every other vertex. For a positive edge the signed phase cosine is cos(t_i-t_j), interpreting a positive v-edge as attached to potential 0. For a negative v-edge, -cos(t_i)=cos(pi-t_i), exactly its cosine relative to v_-. Thus the phase cost in (1) is 2 sum_e w_e(1-cos delta_e). For zero-drop edges this is zero.

Take p=q_(g_-). Since g_->=5, 1<p<=3/2 (for g=5, 2cos(pi/5)=(1+sqrt5)/2>2^(2/3), as cubing gives 2+sqrt5>4). Every cycle P has n_P>=g_-, hence p>=q_(n_P). Apply (2) to all allocated cycles:
$$
\begin{aligned}
2\sum_e w_e(1-\cos\delta_e)
&=\sum_P 2\sum_{e\in P}u_e^P(1-\cos\delta_e)\\
&\le\sum_P\sum_{i\in P} V_p(u_{e^-}^P,u_{e^+}^P)\\
&\le\sum_i V_p((w_e)_{e\ni i}).
\end{aligned}
$$
By (1), z*Lz<=0. This proves the claimed comparison bound at q_(g_-). Larger exponents follow because a_e<=1 and rho(M(a^p)) decreases in p. The argument includes the case where some frustrated cycles disappeared on the actual support, since all remaining frustrated cycles still have length >=g_-.

If the signing is balanced, switch all signs positive and use lambda_max(S)=rho(M(a)) and monotonicity directly. A disconnected graph is handled componentwise.

## 4. Sharpness, the triangle-free g=4 case, and absolute powers

On a shortest frustrated cycle of length n>=4 set every edge magnitude to a=1/(2 cos(pi/n)), every diagonal to 1, all other edges to zero, and retain the prescribed signing. The signed cycle adjacency S is diagonally sign-congruent to a times the sum of an antiperiodic cyclic shift and its transpose, whose maximum eigenvalue is 2a cos(pi/n)=1. Thus A=I-S is PSD. Its comparison power has an all-ones cycle eigenvector with eigenvalue 1-2a^p, negative precisely for p<q_n. A frustrated triangle has the same construction at a=1; then 1-2a^p=-1 for every p>=1.

For every triangle-free graph, p=2 is comparison-preserving. Realize a unit-diagonal PSD matrix as a Gram matrix of unit vectors. The neighbors of each vertex are pairwise nonadjacent, hence pairwise orthogonal. Bessel's inequality gives sum_(j adjacent i) |A_ij|^2<=1. Thus C_2(A) is symmetric diagonally dominant with nonnegative diagonal and is PSD; the same holds for all larger powers. A C4 subgraph is the lower-bound witness. This supplies the omitted graph-wide g=4 case (no assertion about a particular signing with balanced triangles).

For any bipartite graph, a diagonal sign switch on one part transforms phi_p[A] into C_p(A), so the two PSD properties coincide. A shortest even cycle gives the stated sharp lower bound for all real p<q_g, including p<=0 with the source zero convention. For a forest the signing is balanced; a two-edge path correlation witness with both edge magnitudes 1/sqrt2 excludes p<1. Hence the absolute H-sets claimed in Theorem 2 are exact.

## 5. Articulation gluings and strictness

Suppose G=G_1 union G_2 with one common vertex v and no other cross edges. Split the original PSD matrix into two PSD matrices supported on G_1,G_2 sharing the off-diagonal entries unchanged and splitting the diagonal d at v into d_1+d_2=d, d_i>=0. For PD interior blocks this follows immediately by taking their two nonnegative Schur contributions at v and distributing the nonnegative remainder. For singular interiors use epsilon regularization and pass to a limit. For p>=1, the sum of the two comparison powers, embedded on G, has the desired off-diagonal entries and desired diagonal except at v, where d_1^p+d_2^p<=d^p. Adding a nonnegative diagonal correction proves comparison preservation. Apply inductively to the block tree. Conversely, every block is a subgraph. If all cyclic blocks have feedback vertex set of size <=1 and are triangle-free, their worst exponent is the shortest cycle exponent, because any signing becomes balanced upon deleting the feedback vertex. This proves Theorem 2.

For strictness first consider a connected positive-weight support with a one-vertex balanced deletion, of order >=3. At p=q_g (g>=5) a singular comparison matrix means r=1, and therefore L is PSD. The chain of energy inequalities in Section 3 must all be equalities. If there are no positive-flow cycles, phase cost is zero, whereas some vertex has degree >=2 and strictly positive V_p; impossible. If some flow cycle is present and the support is not exactly that cycle, connectedness implies that a vertex on some cycle has another incident edge. In the decomposition at that vertex, a cycle vector has two positive entries and zero at that third edge, whereas the sum of other vectors has a positive third entry. Strict convexity of the p-norm for p>1 makes (4) strict. Impossible again. Thus the support is a cycle. Strictness of (2) implies its length is g and the allocated edge weights are uniform (a single simple cycle has a single split path). The Perron normalization then yields uniform x_i and a_e=2^(-1/p)=1/(2 cos(pi/g)). Conversely this signed cycle yields equality. For p>q_g first apply the strict cycle constant at min(p,3/2)>q_g and then use entrywise monotonicity of the normalized comparison magnitudes; this eliminates every nontrivial connected support of order >=3. A connected isolated edge may be singular only at correlation magnitude 1.

For a connected support with multiple blocks, consider a decomposition at an articulation v incident to positive edges in both parts. Then both d_1,d_2 are strictly positive in every PSD split, so d^p>d_1^p+d_2^p. A nullvector of the summed comparison powers with the diagonal correction must vanish at v. But a singular symmetric irreducible matrix with nonpositive off-diagonals and PSD has a strictly positive nullvector (shift by a sufficiently large scalar and use Perron-Frobenius); all its nullvectors are scalar multiples of that vector. Contradiction. Thus a singular connected support with at least one edge has only one block. The preceding classification applies, proving Theorem 3.

## 6. Scope and applications

This is a proof for real inputs. The phase test uses complex vectors to test a real symmetric matrix; this does not establish the theorem for arbitrary complex Hermitian input phases. It applies to all signings of a graph with one feedback vertex and more generally to any individual signing with a balanced deletion of one vertex. It is not a girth-only theorem for arbitrary graphs.

The generalized theta result is distinct from the earlier T_m=Theta(1,2,m) absolute problem: the latter graph is not bipartite (it contains a triangle), and the comparison property fails on any triangle. Thus the even T_m exact endpoint remains unresolved. Combined with the earlier [arbitrary edge-gadget composition theorem](../../real-input-wheel-theta-exponents/im-results/edge-gadget-composition-agent53.md), the result gives exact absolute thresholds on further recursively edge-glued bipartite families whenever all core and gadget thresholds are known.

Source comparison: Guillot--Khare--Rajaratnam, arXiv:1504.04069v2, establish general graph H-set definitions and chordal/cycle/bipartite results; the newer Bouthat--Guillot, arXiv:2612.09089, Corollary 2.2 gives the nonnegative upper bound 2 for graphs G with G-v a forest and hence for general theta graphs. Its abstract and indexed Corollary 2.2 are in the nonnegative-input setting. A scoped search for the exact signed/absolute feedback-vertex or generalized-theta formula found no matching theorem. This is bounded priority evidence only; the earlier cycle record's latest-v2 priority HOLD remains unchanged. No independent review or external acceptance yet, and no new original-problem counter increment.
