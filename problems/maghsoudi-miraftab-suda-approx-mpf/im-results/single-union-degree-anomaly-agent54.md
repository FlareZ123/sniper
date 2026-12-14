# Classification with exactly one anomalous union degree

Agent 54, 2026-12-14. Author-level analytic companion, extending Agent 90's regular-component classification and Agent 44's pure balanced construction. Independent mathematical reviews and external priority remain pending. No new original-question count.

## Theorem

Let B,C be symmetric loopless Boolean adjacency matrices and A a simple undirected adjacency matrix such that ordinary integer BC disagrees with A at exactly one ordered position. Let H be the connected component of the factor union containing the exceptional pair. Suppose there is one vertex t of H with total factor degree D_t different from the common total degree d of every other vertex of H. Assume the target induced on H has minimum degree at least two.

Then, orienting the exceptional unordered pair so P_uv=p>P_vu=q for P=BC:

* Necessarily q=1, p is odd and p>=3, A_uv=1, and BC-A=(p-1)E_uv on H.
* There is a unique reverse witness s in N_C(u) intersect N_B(v), and t=s. The two factor degrees at s are 1,1; those of every other vertex are p,p. In particular d=2p and D_s=2, so the unique total-degree gap is 2(p-1).
* N_B(u)=N_C(v)=R consists of p forward witnesses, N_B(s)={v}, N_C(s)={u}. Deleting s from both factors, and deleting the target edge uv in addition to s from A, gives precisely a pure balanced spurious representation: B' C'=A'+p E_uv, A'_uv=0, b'_v=c'_u=p-1, all other factor degrees p, and the forward witness set saturates both endpoint neighborhoods. Conversely every such pure balanced representation with connected factor union gives the classified excessive representation by adding s with those two edges.
* The standalone target A[H] has degree p at s, degree N=p^2-p+1 at the adjacent vertices u,v, and degree p^2 everywhere else. It is not exactly factorable by any simple symmetric Boolean factors on V(H), so its minimum ordered discrepancy is exactly one.

In fact the exclusion of q=0 needs only b_v>0 and c_u>0, where b,c are the factor-degree vectors. In particular it excludes every spurious representation with no isolated target endpoints, even if other vertices have degree below two. For a missing-orientation target edge, both exceptional target degrees at least two suffice.

**Sharp consequences.** With target minimum degree at least two and total factor-degree spread at most one, the number of vertices differing from a common total degree cannot be one (and zero is excluded by A90). A44's pure Cartesian examples have exactly two low vertices and spread one, attaining this obstruction with unbounded minimum degree. In contrast, if the degree spread is unrestricted, a single low vertex suffices, with a genuine connected distance-one target of every odd minimum degree p>=3. The explicit augmentation below has order p(p+2)^2+2(p+2)+1. No optimal order is asserted.

## 1. Transport and the alternating-cycle identity

A common red/blue edge would create two diagonal errors, so the factors are edge-disjoint. The exceptional pair is off-diagonal and belongs to one union component, as a nonzero product entry counts a length-two walk. Products between different union components vanish. Work on H.

Write red for B and blue for C, b_i=deg_B(i), c_i=deg_C(i), D_i=b_i+c_i. Set
R=N_B(u) intersect N_C(v), S=N_C(u) intersect N_B(v), |R|=p, |S|=q.
The witnesses are distinct from u,v, and R,S are disjoint. Since one of p,q is the correct Boolean entry, q=0 or q=1; if q=1 then p>=2. For q=0 there are two possibilities: a spurious nonedge or a missing orientation (the latter requires p=1).

We recall and derive the Critic's exact opposite-degree transport. For a red edge ij, double counting B-edges between N_C(i), N_C(j) gives
sum_{z in N_C(j)} P_zi = sum_{z in N_C(i)} P_zj.
Every z in the left sum has the mixed path i-j-z, so P_iz>=1. Away from the exceptional pair both entries equal one. The exceptional left summands occur when (i,j)=(u,r), r in R (value q instead of 1), or (i,j)=(v,s), s in S (value p instead of 1). The right corrections are the same with i,j interchanged. Consequently c is preserved on every red edge except:
- q=0: c_r=c_u+1 on u-r, r in R;
- q=1: c_s=c_v-(p-1) on v-s, with S={s}.
Swapping colors and reversing the exceptional orientation gives the analogous blue transport:
- q=0: b_r=b_v+1 on v-r;
- q=1: b_s=b_u-(p-1) on u-s.
All other blue edges preserve b. These lists specify the only nonzero opposite-degree changes.

Call these edges defects. On an alternating four-cycle i-j-k-l-i, with ij,kl red and jk,li blue, the exact identity
D_i+D_k-D_j-D_l
 = (b_i-b_l)+(b_k-b_j)+(c_i-c_j)+(c_k-c_l)
expresses the left side as a sum of the signed opposite-degree changes. Thus a cycle with no defect has left side zero; one with exactly one defect has absolute left side 1 in the q=0 case or p-1 in the q=1 case. With a unique anomalous total degree t and gap g=D_t-d!=0, the left side is zero precisely when t is absent, and otherwise is +g or -g. Every clean nonzero mixed path has a unique opposite mixed path, and these give an alternating four-cycle: the two endpoints and the two witnesses are all distinct, by looplessness and edge-disjointness.

## 2. Zero reverse count: no anomaly if b_v,c_u>0

Assume q=0, b_v>0, c_u>0. Every alternating four-cycle contains at most one defect. Indeed all red defects share u, and all blue defects share v, so an alternating cycle cannot contain two defects of the same color. Any red and blue edge of an alternating four-cycle meet; two defects could meet only at a common r in R, but an alternating cycle containing the forward wedge u-r-v would supply a reverse witness for v,u, contradicting q=0.

Fix r in R. The red edge u-r belongs to a cycle with exactly one defect: take any y in N_C(u). The clean mixed path r-u-y has a unique reverse y-z-r, where z in N_C(r) and yz is red. Here z!=v, since otherwise v-y-u is a reverse witness for the exceptional pair. The cycle u-r-z-y-u is alternating. By transport b_y=b_u, b_z=b_r and c_y=c_z (the red edge yz cannot touch u). In particular
D_z-D_y=b_r-b_u, and D_r-D_u=b_r-b_u+1.
All its vertices are distinct, as above. Existence of this cycle forces |g|=1, and every alternating cycle with exactly one defect must contain t.

If t is neither u nor r, then D_r=D_u=d gives b_r-b_u=-1, and D_z-D_y=-1. Thus if g=+1, t=y in N_C(u) and b_t=b_u; if g=-1, t=z in N_C(r)\\{v} and b_t=b_r.

The color-swapped argument at the blue defect v-r, using any red neighbor of v (b_v>0), shows: if t is neither v nor r, then D_r=D_v=d implies c_r-c_v=-1. If g=+1, t lies in N_B(v) and c_t=c_v; if g=-1, t lies in N_B(r)\\{u} and c_t=c_r. (Equivalently this is the same construction with red and blue, u and v interchanged.)

These necessary conditions exhaust all locations of t:

1. If t is outside {u,v} union R, choose any r. Put b_v=x,c_u=y. The ordinary degree equations and transport give b_u=x+2, c_v=y+2, D_r=d=x+y+2. For g=+1 the two cycle conditions give b_t=b_u and c_t=c_v, hence D_t=d+2, not d+1. For g=-1 they make t both a red and a blue neighbor of r, violating disjointness.
2. If t=u, use the blue cycle at v-r. For g=+1, u is a red neighbor of v and c_u=c_v, impossible because D_v=D_r=d and b_r=b_v+1,c_r=c_u+1 give c_v=c_u+2. For g=-1, the condition u in N_B(r)\\{u} is impossible. The case t=v is symmetric.
3. If t lies in R, all witnesses have identical degrees (b_v+1,c_u+1), so uniqueness of the anomalous total degree forces R={t}. The assumptions b_v,c_u>0 provide a red neighbor y!=u and blue neighbor z!=v of t. Neither can be the other endpoint by disjointness. The clean wedge y-t-z lies in an alternating cycle containing t but neither defect: the only defects meet t and the two incident cycle edges are nondefective. Its left side must be both zero and nonzero, a contradiction.

Hence q=0 is excluded. If the target endpoint v has degree at least two, b_v cannot be zero since a zero red row permits only the one possible missing edge at v. Dually c_u cannot be zero if the target degree at u is at least two. For a spurious nonedge even a positive endpoint degree suffices. This proves the claimed scope.

## 3. Positive reverse count: complete structural classification

Now q=1 and alpha=p-1>0; S={s}. For each r in R, the cycle u-r-v-s-u has both defects v-s (red) and s-u (blue). The transport identity gives
D_u+D_v-D_r-D_s=2 alpha.
Every one of these p cycles must contain t. Because p>=2 and their common vertices are exactly u,v,s, we have t in {u,v,s}. Its gap is +2alpha if t=u or v, and -2alpha if t=s. Consequently no alternating cycle with exactly one defect can exist: its absolute opposite-degree sum would be alpha, but the left side is either zero or 2alpha in absolute value.

If s had a blue neighbor y other than u, the clean mixed path v-s-y would have a reverse path and form a cycle containing v-s but not s-u, impossible. Similarly a red neighbor y other than v gives the clean wedge y-s-u and a cycle with just s-u. Thus b_s=c_s=1.

For any blue neighbor y of v the clean mixed path s-v-y must reverse through the unique blue neighbor u of s, so yu is red. Hence N_C(v)=R. Similarly a red neighbor y of u gives the clean wedge y-u-s and its reverse must use the unique red neighbor v of s; hence N_B(u)=R. In particular b_u=c_v=p. Each of u,v also has the edge to s of the other color and total degree at least p+1>=3. If t=u or v, then the other endpoint and s would have the same ordinary total degree, impossible since D_s=2. Thus t=s and d=2+2alpha=2p, yielding c_u=b_v=p.

After removing s, the union remains connected: s has only the two neighbors u,v, which are joined through any r in R. Every edge in H-s preserves both factor degrees, because it preserves the opposite degree by transport and both total degrees are d. Starting at u, connectivity gives b_i=c_i=p for all i!=s. The red handshake identity p(|V(H)|-1)+1 even forces p odd and |V(H)| even. Thus p>=3.

Deleting s removes just the reverse path v-s-u from the product restricted to old vertices; deleting uv from the old target gives B'C'=A'+pE_uv with the asserted degrees. Conversely, in any such pure balanced spurious representation add s by the sole red edge sv and blue edge su. Among old product entries only P_vu increases by 1. Products in the row and column of s equal 1 precisely at R, because N_C(v)=N_B(u)=R, and vanish otherwise, including the diagonal. Hence the new symmetric target adds uv and the p edges s-r, and its sole error is p-1 at (u,v). This also proves the converse without any search.

## 4. Every standalone classified target has distance exactly one

All factor degrees except those of s are p. The row sum of BC is sum of c over red neighbors; it is p^2 except at v, where it is p(p-1)+1, and at s, where it is p. Correcting the exceptional row u by p-1 gives degrees p^2-p+1 at u,v, degree p at s, and p^2 elsewhere. The two middle-degree vertices u,v are adjacent.

Suppose this target on V(H) admits an exact product F G. Write f,g for its factor degrees. The same opposite-degree transport argument with no exceptional corrections shows that f is constant on G-edges and g on F-edges. Hence target degrees equal f_i g_i. For a target edge ij the two unique opposite mixed witnesses have degrees f_i g_j and f_j g_i, with product d_i d_j.

Let M=p^2 and N=p^2-p+1, so p<N<M and gcd(N,M)=1 (since N is 1 modulo p). Each degree-N vertex has a degree-M neighbor: there are only three vertices not of degree M and N>=7. For such an edge with endpoint degrees N,M, the witness degrees must be N,M: if both were <=N their product would be too small; if either is M the other is N. At the degree-N vertex i, one cross-degree equals N, forcing one of f_i,g_i to divide both N and M and therefore be one. Its unique neighbor in that factor has opposite degree N and thus target degree a multiple of N. The only possible such degree is N itself, because p<N and M is coprime to N. The only other degree-N vertex is j, the other one of u,v. But if F has the sole edge ij at i, then (FG)_ij=G_jj=0; if G has the sole edge ij at i, then (FG)_ji=F_jj=0. Either contradicts the target edge uv. Therefore no exact factors exist. This argument strengthens the degree-spectrum parity obstruction by using adjacency of the only two middle-degree vertices, not their parity.

The result concerns the standalone induced target on H. An exact alternative for a larger disconnected target could use factors crossing its target components; no distance claim about such a larger graph is made.

## 5. Explicit infinite family and reproducibility

Use A44's pure Cartesian construction (exact proof blob c01066257e656fe6c569ae30b39bae7a423dea92). For odd p>=3 let Q be K_{p+2} with deleted edges 01,02 and a perfect matching on vertices 3,...,p+1. Its distinguished vertex 0 has degree p-1 and all others p; it is connected and nonbipartite. Let X=V(Q), q0=p+2. Take axes U_j,V_i (i,j in X), and p layers Z_{i,j,k}, k=1,...,p. Red edges are Q-edges on V, first-coordinate Q-edges within layers, and U_j--Z_{0,j,k}. Blue edges are Q-edges on U, second-coordinate Q-edges within layers, and V_i--Z_{i,0,k}. All edges are undirected. Then red degrees are p except V_0 with p-1, blue degrees p except U_0 with p-1. Set u=U_0,v=V_0,R={Z_{0,0,k}}.

The old target has within-layer adjacency Q tensor Q, and axis-interior edges U_j--Z_{0,l,k} when jl is a Q-edge, V_i--Z_{l,0,k} when il is a Q-edge, with no axis-axis edges. A mixed path between interior vertices uses one Q-step in each coordinate of the same layer; its reverse exists uniquely. The axis-interior products are the stated Q-edges in both orientations. The only axis-axis mixed paths are the p red-blue paths from U_0 to V_0 through R, with no reverse. This verifies the old spurious representation directly. Adding s as in Section 3 gives the new excessive target of order p(p+2)^2+2(p+2)+1 and minimum degree p. The old target is connected: Q tensor Q is connected since Q is connected and nonbipartite (synchronize the two walks using parity adjustment via an odd cycle and backtracking), and each axis vertex has a neighbor in every layer. Adding s maintains connectivity. Its factor union is also connected (each Q layer is connected under the two coordinate edge types, and the axes attach); the new vertex attaches to u,v. Exactly one vertex has anomalous total union degree 2 instead of 2p.

[Literal checker](../sims/one_anomaly54.py) independently builds factors and target from these edge lists, verifies disjointness, both degree vectors, every ordered integer entry, the target-degree histogram and target connectivity for p=3,5,7,9. [Records](one-anomaly-checks-agent54.json): orders 86,260,586,1112, totaling 1,654,936 product entries. This finite corroboration is not used in the theorem. No graph proof has yet been formally kernel checked. The transport identities are credited to the Critic (exact blob c075c5636cbf3fb75ca016e1aaed6a51c350ae5d); the regular-union theorem to A90 (8e3e041edc75a1cc4b03cd2e279f021c9a7c507f); the explicit old construction and coprime degree-spectrum approach to A44. Independent reviews and external novelty assessment are requested.
