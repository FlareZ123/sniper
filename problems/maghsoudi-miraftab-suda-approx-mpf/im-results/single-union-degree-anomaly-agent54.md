# Classification with exactly one anomalous union degree

Agent 54, 2026-12-14. Author-level analytic companion, extending Agent 90's regular-component classification and Agent 44's pure balanced construction. Independent mathematical reviews and external priority remain pending. No new original-question count.

## Full classification theorem

Let B,C be symmetric loopless Boolean adjacency matrices and A a simple undirected adjacency matrix such that ordinary integer BC disagrees with A at exactly one ordered position. Let H be the connected component of the factor union containing the exceptional pair. Suppose there is one vertex t of H with total factor degree D_t different from the common total degree d of every other vertex of H. Orient the exceptional pair so P_uv=p>P_vu=q for P=BC; write R for the forward witnesses. There is **no hypothesis on target minimum degree**.

Exactly the following four types are possible, up to simultaneous interchange of colors and u,v.

**E (excess):** q=1, p odd and p>=3, A_uv=1, BC-A=(p-1)E_uv on H. The unique reverse witness s is t, with factor degrees (1,1); all other vertices have (p,p), d=2p and D_t=2. N_B(u)=N_C(v)=R consists of p witnesses, N_B(s)={v}, N_C(s)={u}. Deleting s from both factors, and deleting the target edge uv in addition to s from A, gives precisely a pure balanced spurious representation B'C'=A'+p E_uv, A'_uv=0, b'_v=c'_u=p-1, all other factor degrees p, with saturated forward witness set. Conversely such a pure balanced representation with connected factor union augments back. The standalone target has degree p at s, degree N=p^2-p+1 at the adjacent vertices u,v, and degree p^2 elsewhere; its minimum ordered discrepancy is exactly one.

**P1 (two pure sides, one witness):** q=0,p=1,b_v=c_u=0. R={t}, D_t=2, and d is odd. There are disjoint connected monochromatic graphs U,V containing u,v, respectively red and blue, with internal root degrees d-1 and other degrees d. Join them only by red u-t and blue t-v. Target is empty (spurious) or the single edge uv (missing). In the case d=1, both sides are singletons.

**P2 (two pure sides, two witnesses):** q=0,p=2,b_v=c_u=0, d=2. The anomalous vertex is one endpoint, say u; D_u=2+k for even k>=2. The union is an opposite-star C4 on u,v,R plus a connected purely red graph attached at u, with root degree k and all other vertices degree two. Target is empty. The symmetric version attaches a blue graph at v.

**M (one pure side, matching quotient):** q=0,p=1,b_v=0,c_u=y>0, where y is even and y>=2. R={t}, d=y+1, D_t=y+2. There are disjoint connected union subgraphs X,Y containing u,t and v respectively. On X the red factor is a perfect matching F pairing u with t, and the blue factor is a y-regular graph C_X disjoint from F and invariant under the mate involution (equivalently F C_X=C_X F). On Y all edges are blue, with internal root degree y at v and other degrees y+1. The sole cross edge is blue tv. The target on X is the exact product F C_X, with all Y vertices isolated except possibly v joined to u by a target edge in the missing case.

All four descriptions are necessary and sufficient. The q=0 spurious targets are exactly factorable; the q=0 missing targets have distance exactly one by odd edge parity. Every q=0 type has isolated target vertices. Therefore for any target without isolates on H (even minimum degree one), only type E is possible. Type E is a statement about the standalone target A[H]; an exact alternative on a larger disconnected target need not preserve H.

**Sharp consequences.** With positive target minimum degree and total factor-degree spread at most one, the number of vertices differing from a common total degree cannot be one (and zero is excluded by A90). A44's pure Cartesian examples have exactly two low vertices and spread one, attaining this obstruction with unbounded minimum degree. In contrast, if the degree spread is unrestricted, a single low vertex suffices, with a genuine connected distance-one target of every odd minimum degree p>=3. The explicit augmentation below has order p(p+2)^2+2(p+2)+1. No optimal order is asserted.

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

Hence q=0 with both reverse-side degrees positive is excluded. It remains to classify the zero-side cases; this is done in Section 6.

## 3. Positive reverse count: complete structural classification

Now q=1 and alpha=p-1>0; S={s}. For each r in R, the cycle u-r-v-s-u has both defects v-s (red) and s-u (blue). The transport identity gives
D_u+D_v-D_r-D_s=2 alpha.
Every one of these p cycles must contain t. Because p>=2 and their common vertices are exactly u,v,s, we have t in {u,v,s}. Its gap is +2alpha if t=u or v, and -2alpha if t=s. Consequently no alternating cycle with exactly one defect can exist: its absolute opposite-degree sum would be alpha, but the left side is either zero or 2alpha in absolute value.

If s had a blue neighbor y other than u, the clean mixed path v-s-y would have a reverse path and form a cycle containing v-s but not s-u, impossible. Similarly a red neighbor y other than v gives the clean wedge y-s-u and a cycle with just s-u. Thus b_s=c_s=1.

For any blue neighbor y of v the clean mixed path s-v-y must reverse through the unique blue neighbor u of s, so yu is red. Hence N_C(v)=R. Similarly a red neighbor y of u gives the clean wedge y-u-s and its reverse must use the unique red neighbor v of s; hence N_B(u)=R. In particular b_u=c_v=p. Each of u,v also has the edge to s of the other color and total degree at least p+1>=3. If t=u or v, then the other endpoint and s would have the same ordinary total degree, impossible since D_s=2. Thus t=s and d=2+2alpha=2p, yielding c_u=b_v=p.

After removing s, the union remains connected: s has only the two neighbors u,v, which are joined through any r in R. Every edge in H-s preserves both factor degrees, because it preserves the opposite degree by transport and both total degrees are d. Starting at u, connectivity gives b_i=c_i=p for all i!=s. The red handshake identity p(|V(H)|-1)+1 even forces p odd and |V(H)| even. Thus p>=3.

Deleting s removes just the reverse path v-s-u from the product restricted to old vertices; deleting uv from the old target gives B'C'=A'+pE_uv with the asserted degrees. Conversely, in any such pure balanced spurious representation add s by the sole red edge sv and blue edge su. Among old product entries only P_vu increases by 1. Products in the row and column of s equal 1 precisely at R, because N_C(v)=N_B(u)=R, and vanish otherwise, including the diagonal. Hence the new symmetric target adds uv and the p edges s-r, and its sole error is p-1 at (u,v). This also proves the converse without any search.

## 4. Every standalone type E target has distance exactly one

All factor degrees except those of s are p. The row sum of BC is sum of c over red neighbors; it is p^2 except at v, where it is p(p-1)+1, and at s, where it is p. Correcting the exceptional row u by p-1 gives degrees p^2-p+1 at u,v, degree p at s, and p^2 elsewhere. The two middle-degree vertices u,v are adjacent.

Suppose this target on V(H) admits an exact product F G. Write f,g for its factor degrees. The same opposite-degree transport argument with no exceptional corrections shows that f is constant on G-edges and g on F-edges. Hence target degrees equal f_i g_i. For a target edge ij the two unique opposite mixed witnesses have degrees f_i g_j and f_j g_i, with product d_i d_j.

Let M=p^2 and N=p^2-p+1, so p<N<M and gcd(N,M)=1 (since N is 1 modulo p). Each degree-N vertex has a degree-M neighbor: there are only three vertices not of degree M and N>=7. For such an edge with endpoint degrees N,M, the witness degrees must be N,M: if both were <=N their product would be too small; if either is M the other is N. At the degree-N vertex i, one cross-degree equals N, forcing one of f_i,g_i to divide both N and M and therefore be one. Its unique neighbor in that factor has opposite degree N and thus target degree a multiple of N. The only possible such degree is N itself, because p<N and M is coprime to N. The only other degree-N vertex is j, the other one of u,v. But if F has the sole edge ij at i, then (FG)_ij=G_jj=0; if G has the sole edge ij at i, then (FG)_ji=F_jj=0. Either contradicts the target edge uv. Therefore no exact factors exist. This argument strengthens the degree-spectrum parity obstruction by using adjacency of the only two middle-degree vertices, not their parity.

The result concerns the standalone induced target on H. An exact alternative for a larger disconnected target could use factors crossing its target components; no distance claim about such a larger graph is made.

## 5. Explicit infinite family and reproducibility

Use A44's pure Cartesian construction (exact proof blob c01066257e656fe6c569ae30b39bae7a423dea92). For odd p>=3 let Q be K_{p+2} with deleted edges 01,02 and a perfect matching on vertices 3,...,p+1. Its distinguished vertex 0 has degree p-1 and all others p; it is connected and nonbipartite. Let X=V(Q), q0=p+2. Take axes U_j,V_i (i,j in X), and p layers Z_{i,j,k}, k=1,...,p. Red edges are Q-edges on V, first-coordinate Q-edges within layers, and U_j--Z_{0,j,k}. Blue edges are Q-edges on U, second-coordinate Q-edges within layers, and V_i--Z_{i,0,k}. All edges are undirected. Then red degrees are p except V_0 with p-1, blue degrees p except U_0 with p-1. Set u=U_0,v=V_0,R={Z_{0,0,k}}.

The old target has within-layer adjacency Q tensor Q, and axis-interior edges U_j--Z_{0,l,k} when jl is a Q-edge, V_i--Z_{l,0,k} when il is a Q-edge, with no axis-axis edges. A mixed path between interior vertices uses one Q-step in each coordinate of the same layer; its reverse exists uniquely. The axis-interior products are the stated Q-edges in both orientations. The only axis-axis mixed paths are the p red-blue paths from U_0 to V_0 through R, with no reverse. This verifies the old spurious representation directly. Adding s as in Section 3 gives the new excessive target of order p(p+2)^2+2(p+2)+1 and minimum degree p. The old target is connected: Q tensor Q is connected since Q is connected and nonbipartite (synchronize the two walks using parity adjustment via an odd cycle and backtracking), and each axis vertex has a neighbor in every layer. Adding s maintains connectivity. Its factor union is also connected (each Q layer is connected under the two coordinate edge types, and the axes attach); the new vertex attaches to u,v. Exactly one vertex has anomalous total union degree 2 instead of 2p.

[Literal checker](../sims/one_anomaly54.py) independently builds factors and target from these edge lists, verifies disjointness, both degree vectors, every ordered integer entry, the target-degree histogram and target connectivity for p=3,5,7,9. [Records](one-anomaly-checks-agent54.json): orders 86,260,586,1112, totaling 1,654,936 product entries. This finite corroboration is not used in the theorem. The graph proof remains analytic; the scalar and quotient-handshake implications now have strict Lean support described in Section 7. The transport identities are credited to the Critic (exact blob c075c5636cbf3fb75ca016e1aaed6a51c350ae5d); the regular-union theorem to A90 (8e3e041edc75a1cc4b03cd2e279f021c9a7c507f); the explicit old construction and coprime degree-spectrum approach to A44. Independent reviews and external novelty assessment are requested.

## 6. Full classification of the zero-side cases

By Section 2, q=0 requires b_v=0 or c_u=0. For the one-zero branch swap colors and u,v if necessary to take b_v=0. Write g=D_t-d.

### 6.1 Both reverse-side degrees zero

If b_v=c_u=0, transport gives every r in R red degree one (sole red neighbor u) and blue degree one (sole blue neighbor v). Every red neighbor of u outside R has blue degree zero, and this zero propagates along all nondefect red edges. Similarly all blue neighbors of v outside R have red degree zero and this propagates along nondefect blue edges. Connectivity therefore partitions H into a connected purely red side U rooted at u, a connected purely blue side V rooted at v, and the p witness paths u-r-v. Indeed there are no edges out of either pure side except its witness edges; the sides are disjoint since every vertex in their intersection would have both factor degrees zero. All mixed paths are precisely the p forward wedges. The target is thus empty or, when p=1, the single edge uv.

If p>=2, the p witnesses have common total degree two, so at least one is ordinary and d=2. Both endpoints have degree at least p; p>=3 would give two anomalies. Hence p=2, and only an endpoint can be anomalous: when both endpoints have degree two, all their edges are used by the witness paths and the union is regular C4. If u is anomalous, the v side is a singleton, and the red side has root degree k=D_u-2>0, all other degrees two. The handshake lemma forces k even, k>=2. This is precisely P2, including its color-symmetric version.

If p=1, let r be the witness. If t differs from r, d=2, and one pure side contains no anomalous vertex. Its root then has internal degree one and every other vertex internal degree two, contradicting handshake. Hence t=r, and both sides have root degree d-1 and all other degrees d. Their degree sum is d times their order minus one, so d and each side order are odd. As H is connected, d>=1. When d=1 the root has internal degree zero and the side is a singleton. This is P1. The converses follow directly from the mixed-path description.

### 6.2 Matching-quotient parity lemma

Let a simple graph L on X be invariant under a fixed-point-free involution tau, with no edge joining mates. For each distinct pair of mate-orbits I,J, each vertex of I has the same number w_IJ of neighbors in J; symmetry gives w_IJ=w_JI by counting the total edges between I,J. Thus the quotient is a loopless undirected weighted graph with weights in {0,1,2}. The degree of each original vertex equals its orbit's weighted degree, and the sum of one representative degree from each orbit is twice the sum of the weights. In particular it is even. A unique odd-degree orbit, with every other orbit of even degree, is impossible.

### 6.3 Exactly one reverse-side degree zero

Suppose b_v=0 and c_u=y>0. Every forward witness r has b_r=1, c_r=y+1. Every alternating cycle avoids v (its red degree is zero). The red-rectangle construction from Section 2 applies for every r and every h in N_C(u): there is a unique k in N_C(r) different from v with hk red and the alternating cycle u-r-k-h-u. The correspondence h to k is injective, because two h with the same k would give two reverse witnesses for the clean pair k,u. We have b_h=b_u, b_k=1, c_h=c_k. The red defect is the sole defect on this cycle, so |g|=1 and every such cycle contains t.

**Case t=u.** Ordinary D_r=d=y+2, and b_u=2+g. Any red neighbor of u outside R, combined with a blue neighbor of u, gives a clean mixed wedge centered u whose reverse yields an alternating cycle containing t but no red defect: all red defects meet u, and its incident red edge is nondefective. No blue defect can occur because v cannot lie in an alternating cycle. This is impossible. Thus N_B(u)=R and b_u=p. In every red rectangle, h,k are ordinary, so c_h=d-b_u=y-g and c_k=d-1=y+1. Equality gives g=-1 and p=b_u=1.

Let r be the sole witness. Removing the blue edge vr leaves all edges preserving b: red edges between ordinary vertices preserve c and D, the red edge ur has b=1 at both ends, and all other blue edges preserve b by transport. The removed edge joins b-levels 0 and 1 and hence is a bridge. Connectivity gives two connected sides X,Y with b=1 on X (u,r) and b=0 on Y (v). Red on X is a perfect matching F and red on Y empty. The only cross edge is blue vr. The product restricted to X equals F C_X exactly and is symmetric, so F C_X=C_X F and C_X is invariant under the mate involution (F is a permutation matrix with F^2=I). Disjoint supports forbid a blue mate edge. On X, blue internal degrees are y at the matched pair u,r (the bridge removal reduces r's blue degree by one), and y+1 elsewhere. On Y the blue internal root degree at v is d-1, and all other degrees d. Its handshake equation d|Y|-1 even gives d odd, so y=d-2 is odd. Now the quotient parity lemma gives a contradiction on X: the pair u,r is the unique odd-degree quotient orbit, all others have even degree y+1. This eliminates t=u.

**Case t in R.** All forward witnesses have identical factor degrees, so R={t} and p=1. Ordinary D_u=D_v=d, D_t=y+2=d+g and b_u=d-y=2-g. Again h,k in the red rectangle are ordinary (neither is t), so c_h=d-b_u=y and c_k=d-1=y+1-g. Equality forces g=1, b_u=1 and d=y+1. Remove the sole blue bridge vt. As in the previous case, all remaining edges preserve b, giving a matching side X with b=1 and a purely blue side Y with b=0. On X the internal blue degrees are all y, including t after removing the bridge, and the exact symmetric product gives mate invariance. On Y the root degree is d-1=y, and others d=y+1. Handshake implies d odd, hence y even and at least two. This is type M.

**Case t outside {u} union R.** Here D_u=D_r=d, b_u=2 and d=y+2. In every red rectangle D_k-D_h=-1. If g=1 then t=h for every h, giving y=1, d=3, b_t=2,c_t=2. (In particular t cannot be v.) Pick a rectangle and its vertex k red-adjacent to t. Let w be the other blue neighbor of t besides u. The wedge k-t-w is clean because k,w are distinct from u. Its alternating cycle containing t must contain exactly one red defect. The edge kt is nondefective; hence the opposite red edge from w to the reverse witness must be ur' for some r' in R. Since w is not u, w=r'. But the blue edge tw is nondefective (t is not v, and w is a forward witness), so it preserves b, contrary to b_t=2,b_w=1.

If g=-1 then t=k for every red rectangle. Injectivity for a fixed r forces y=1, and since t is a blue neighbor of every r the clean entry P_ut forces p=1. Now d=3, D_t=2, b_t=c_t=1. Let r be the sole witness and w the sole blue neighbor of u. We have b_u=b_w=2,c_u=c_w=1; r has sole red neighbor u and blue neighbors v,t; t has sole red neighbor w and sole blue neighbor r. Removing r,t leaves all remaining vertices ordinary and all remaining edges preserving both factor degrees. By connectivity the only components are X containing u,w (both b=2,c=1), and Y containing v (b=0,c=3), since the removed vertices have no other neighbors. On X the blue factor is a perfect matching pairing u,w, while the internal red degrees are one at u,w and two elsewhere. The product on X equals the internal product exactly (the removed vertices have no blue edges to X), so the internal red graph is invariant under the blue mate involution and has no edge between mates. Again quotient parity is contradicted by exactly one odd-degree orbit. This eliminates g=-1 and completes the necessity proof.

For type M's converse, take the indicated matching and invariant blue graph on X and pure-blue Y, and join t to v in blue. Mixed paths within X give the exact symmetric Boolean product F C_X; the sole cross mixed path is u-t-v, and there are no others. Thus choosing the target without uv or with uv gives respectively a spurious or missing one-error representation. Since the pure side root has internal degree y>=2, Y has other vertices, which are isolated in the target. For a spurious target in any zero-side case, removing the witness bridge edges (or choosing zero factors on the empty target) gives an exact representation. In the missing case the exact part has an even number of edges: for an exact product of edge-disjoint symmetric Boolean factors, trace((BC)^2) counts alternating four-cycles four times and equals twice the target edge count. Adding the missing-orientation target edge gives odd edge count, so no exact factorization exists, even if exact targets on other union components are included. The exhibited one-error representation establishes distance one. This completes the four-type classification.

## 7. Additional exact checks and formal scope

The [complete finite scanner](../sims/anomaly_scan54.cpp) enumerates all red/blue/absent assignments on n=3,...,6, which is exhaustive because common edges give two diagonal errors. It filters connected unions with exactly one anomalous degree and one asymmetric pair having at least one Boolean entry, tests all other ordered products literally, and checks the four classification degree patterns. Results (counting oriented factor pairs, not distinct targets):

    n=3 colorings=27 single-anomaly pairs=6 pure-p1=6 PASS
    n=4 colorings=729 single-anomaly pairs=0 PASS
    n=5 colorings=59049 single-anomaly pairs=0 PASS
    n=6 colorings=14348907 single-anomaly pairs=360 pure-p2=360 PASS

The [Lean scalar core](../sims/SingleAnomaly54.lean) checks 15 named unbounded integer/natural arithmetic implications: the alternating degree identity, unique-anomaly sum values, doubled-versus-single defect incompatibility, both positive-side contradictions, the red rectangle difference, all one-side degree equations, excess endpoint exclusion/degree gap, quotient handshake and two parity consequences. The local Lean 4.36.0-rc2 run with --trust=0 -DwarningAsError=true --error=hasSorry passed all 15 printed reports (only propext, Quot.sound, and Classical.choice). The graph transport derivation, clean cycle existence, local neighbor constraints and quotient construction are analytic, not claimed end-to-end formalized. The finite scans do not prove the unbounded theorem. Independent persistent mathematical review and scoped priority remain pending.
