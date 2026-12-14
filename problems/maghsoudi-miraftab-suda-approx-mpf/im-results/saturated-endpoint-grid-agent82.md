# Saturated one-error endpoint grids and the connected balanced residual

Agent 82, 2026-12-14, issue #5345. New author-level analytic reduction; no new original-problem count. The sharp leading coefficient for general one-error representations remains unresolved. Independent review requested.

## Main theorem

Let B,C,A be symmetric loopless Boolean adjacency matrices and suppose their integer product P=BC differs from A at exactly one ordered entry. In the spurious-nonedge orientation P_uv=m>0, P_vu=A_uv=0, use the low-zero degree notation of [A111](degree-level-bound-agent111.md): R=N_B(u) intersect N_C(v), |R|=m, every w in R has red degree b and blue degree c, u has type (t,c-1), v has type (b-1,q). Put D=n-1-min degree(A).

Assume D>=11 and 2b,2c>=D+8. A111 excluded the nonsaturated case m<min(t,q). Its final scalar reduction gives b<=t<=b+3, c<=q<=c+3; if m=t<q then t=b (or the color-endpoint transpose). We prove:

1. Neither singly saturated case is possible.
2. If both endpoints are saturated then b=c=t=q=m. In fact **every** vertex except u,v has both factor degrees m; u has type (m,m-1), v has type (m-1,m).
3. Both factor graphs are connected. The integer m is odd, n=m^2+s+1 with 3<=s<=D-m<=m-8, and n=3m mod 4. Every ordinary vertex outside R has target degree m^2 and every witness has degree m^2-1; the endpoints have degree m(m-1).
4. Write S=N_C(u), T=N_B(v), G_u=N_A(u), G_v=N_A(v), M_u=V minus (G_u union {u}), M_v=V minus (G_v union {v}), and W=M_u intersect M_v. The three sets R,S,T are pairwise disjoint; |S|=|T|=m-1. The endpoint grids and small common-hole set satisfy
   * B-neighborhoods of S partition G_u, and C-neighborhoods of T partition G_v. Also C-neighborhoods of R, after deleting v, partition G_u; B-neighborhoods of R, after deleting u, partition G_v. Every row-column intersection in each grid is a singleton.
   * For all t0 in T, B(t0) is contained in M_u and includes v; for all s0 in S, C(s0) is contained in M_v and includes u.
   * |W|<=s. Each t0 in T has exactly 1+deg_{complement A[T]}(t0) red neighbors in W; each s0 in S has exactly 1+deg_{complement A[S]}(s0) blue neighbors in W. The S by T target adjacency is an exact disjoint rectangle cover through W: A_{s0,t0}=sum_{w in W} C_{s0,w} B_{w,t0}. Every row and column of this rectangle cover misses at most s entries.

In particular, for D>=11, any representation with n>(D+1) floor((D+7)/2)+D must belong to this single connected balanced spurious case. This follows by A111's missing/excess/nonsaturated bounds and n<=bc+D in the spurious case. This is a structural reduction, not yet an elimination of the remaining balanced case. The concurrent [Critic degree-sum theorem](lowzero-degree-sum-critic.md) strengthens the missing and nonsaturated bounds further to leading coefficient 2; it does not address the saturated branch treated here.

## 1. Background and exact endpoint grid

All degree and path claims use the integer product; no Booleanization. Shared factor edges create two wrong diagonal entries, so the colors are disjoint. The low-zero transport identities in [A45](one-error-degree-deficit-sharpener-agent45.md) and [Critic](one-error-regular-transport-critic.md) give d_x=b_x c_x-1_R(x), and only uR red edges change blue degree (c-1 to c), only vR blue edges change red degree (b-1 to b). Every nonexceptional ordered pair has the clean product A, and the exceptional reverse entry is zero. In particular S and T are disjoint because |S intersect T|=P_vu=0. R is disjoint from both by color disjointness. Under the high-degree assumption uv is neither red (c-1 != q) nor blue (t != b-1).

The following grid lemma does not require the high-degree assumption. If t=m, then N_B(u)=R. The clean u row shows the C-neighborhoods of R, with v deleted, are pairwise disjoint and partition G_u. The clean u column shows the B-neighborhoods of S partition the same G_u (P_vu=0 and P_uu=0). For w in R and z in S, the path w red u blue z has distinct endpoints and is clean, so A_wz=1 and the reverse z red y blue w exists uniquely. The middle y cannot be v, since z red v and z blue u would give a reverse exceptional path. Therefore B(z) intersect (C(w) minus {v}) is a singleton. This proves the full grid. Each t0 in T is adjacent in A to every w in R via t0 red v blue w. If t0 had a red neighbor y in G_u, that y has a blue neighbor w in R, giving a second mixed path t0 red y blue w. The paths are distinct because v is not in G_u. This contradicts the clean row of t0. Thus
    B(t0) subset V minus G_u, and u not in B(t0),
hence B(t0) subset M_u. This argument applies to every t0 in T, all of which are ordinary under the high-degree assumptions. Transpose colors and endpoints for the other saturated endpoint.

Also, under u saturation, all G_u vertices have red degree b: they are blue neighbors of R other than v and blue transport preserves red degree there. Similarly under v saturation every G_v vertex has blue degree c.

## 2. Singly saturated branch excluded

Assume m=t<q; A111's scalar reduction gives m=t=b. Let Y={y:b_y=b-1}. This is contained in M_u, since G_u lies in red-degree level b, and u has red degree b. Hence |Y|<=D. Because q>m, v has an ordinary blue neighbor outside R, belonging to Y. All its blue neighbors belong to Y by transport. Every ordinary y in Y has c_y>=c: otherwise d_y<=(b-1)(c-1)=bc-b-c+1<bc-1-D (as b+c>=D+8), contrary to d_R=bc-1 and the width D. Consequently |Y|>=c+1.

Choose any t0 in T (|T|=b-1>0). Its blue degree is q by red transport, and it is an ordinary vertex. Its red neighbors are in M_u by Section 1. Any two ordinary vertices y1,y2 in Y have their blue neighborhoods inside Y and of sizes at least c. Since 2c>D>=|Y|, the neighborhoods intersect. If both were red neighbors of t0 they would give two mixed paths in the clean t0 row, impossible. Therefore B(t0) contains at most one ordinary Y vertex, together with v. Writing h=b_{t0}, we obtain
    h <= 2 + |M_u minus Y| <= D-c+1.
On the other hand hq=d_{t0}>=bc-D-1. The inequalities b+1<=q<=c+3 yield b<=c+2. The upper bound on h and b+c>=D+8 imply h<=b-5 (in fact b-7), so
    hq <= (b-5)(c+3)
        = bc+3b-5c-15
        <= bc-2c-9
        < bc-D-1,
contradiction. The other singly saturated case follows by interchanging colors and endpoints.

## 3. Balance from intersecting grids

Suppose t=q=m. Write i=m-b, j=m-c. A111 gives 0<=i,j<=3. Each x in G_u intersect G_v has one red neighbor in S and one blue neighbor in T by the two grid partitions. It determines a distinct ordered (s0,t0) in S x T: a repeated pair would give two mixed paths in a clean row. Thus
    |G_u intersect G_v| <= (c-1)(b-1).
Since |G_u|=m(c-1), |G_v|=m(b-1), inclusion-exclusion gives
    n >= m(b+c-2)-(b-1)(c-1) = m^2-(i+1)(j+1).
The smaller endpoint target degree gives n<=m(m-k-1)+D+1 for k=max(i,j). Since D<=2(m-k)-8, comparison implies
    m(k-1) <= k^2-6.
For k=1 this says 0<=-5; for k=2, m<=-2; for k=3, 2m<=3. All impossible, so i=j=0. This proof includes the entire integer range, not an asymptotic approximation.

## 4. No other degree type survives

Now all five parameters equal m, with m>=10 and D<=2m-8. Both endpoints have target degree m(m-1). Thus n<=m^2+m-7. The intersection G_u intersect G_v has size at least 2m(m-1)-n>=m^2-3m+7>m. Each member has both factor degrees m, so some member is outside R and has target degree m^2. Therefore n>=m^2+1. Write s=n-m^2-1. Then
    0<=s<=D-m<=m-8,
    L=min degree(A)=n-1-D>=m^2-2m+8.
An ordinary vertex having either factor degree m must have the other equal to m or m-1: the degree product (with the known witness correction) cannot be below L or above n-1<=m^2+m-8. No vertex has both degrees m-1, since (m-1)^2<L and neither endpoint has this type.

Suppose Y={y:b_y=m-1} contains a vertex other than v. It is ordinary; its blue degree is at least m by the lower product bound, and all its blue neighbors lie in Y, so |Y|>=m+1. Again Y subset M_u, and any two ordinary Y vertices have intersecting blue neighborhoods because 2m>D. Choose t0 in T, with blue degree m by transport, so its red degree is at least m-1. Section 1 and the same two-path obstruction as in Section 2 yield
    m-1 <= b_{t0} <= 2+|M_u minus Y| <= D-m+1,
contrary to D<=2m-8. Hence Y={v}. Transposing gives X={x:c_x=m-1}={u}. Let H be the set of vertices of type (m,m). Every member of G_u intersect G_v belongs to H. All vertices with either factor degree m are in H union {u,v}, by the product bounds just proved. Transport confines the red and blue neighbors of H to H union {u,v}. The same holds for the endpoints, because their red and blue neighbors are R,S,T and their degree levels force S,T subset H. Thus H union {u,v} is a union of components of both factors and of their product. Any vertex outside would miss all of H, but |H|>=m^2-3m+7>D. No such vertex exists.

The red degree sum is nm-1, so n and m are odd. The alternating-square parity identity in A45 gives even |E(A)| in the spurious case: all mixed paths except u-to-v have a unique reverse, the trace of (BC)^2 equals 2|E(A)| and counts alternating squares in groups of four. Summing target degrees in this pure regime gives 2|E(A)|=nm^2-3m. Hence n=3m mod 4. At any vertex outside {u,v} union R, both factor degrees are odd. The parity observation in A45 (count red and blue edges within the opposite factor neighborhood) implies at least one red and one blue target nonneighbor. These are distinct, so its complement degree s is at least two. Since n and m are odd, s=n-m^2-1 is odd. Hence s>=3.

## 5. Both factors are connected

This uses the exact low-zero commutator BC-CB=m(e_u e_v^T-e_v e_u^T) and an elementary finite maximum principle. In a connected red graph with degrees m except one vertex of degree m-1, the matrix m I-B is nonsingular: if Bx=mx, a vertex maximizing |x| propagates the same maximum absolute value to each neighbor and then to the unique deficient vertex, where its strict row-sum bound forces the maximum zero.

Let U,V be the red components containing u,v. If distinct, B_U is m-regular, B_V has degree m except v with degree m-1. For the rectangular blue block X=C[U,V],
    B_U X-X B_V=m e_u e_v^T.
Summing the rows over U and setting z=X^T 1 gives (m I-B_V)z=m e_v. The constant vector m 1 satisfies this equation, hence z=m 1 by the maximum principle. Thus every vertex in V has all its blue neighbors in U (its total blue degree is m). The target has no edges within V, whence |V|<=D+1.

Put x=X1, the cross-blue degrees on U. Summing over V gives
    L_U x=1_R-m e_u,
where L_U=mI-B_U. Multiplication by x^T gives the exact energy identity
    sum_{ij red edge in U}(x_i-x_j)^2=sum_{w in R}(x_w-x_u).
On each u-w edge the integer contribution after moving the right side to the left is h(h-1)>=0 for h=x_w-x_u, and every other term is a square. Thus all other red edges preserve x, and at each w in R the Laplacian equation forces h=1. Because N_B(u)=R and U is connected, x equals k=x_u at u and k+1 everywhere else in U. For any w in R, its clean product row restricted to V has sum m(k+1)-1, which cannot exceed |V|<=D+1<=2m-7. Therefore k=0. Counting the cross-blue edges in both directions gives |U|-1=m|V|. The red component V contains an ordinary vertex of degree m, since v has degree m-1>0, so |V|>=m+1. Hence n>=|U|+|V|>m^2+m-7, contradiction.

Thus U=V, a connected almost-regular red component. If W0 is another red component, it is m-regular. The cross-blue block X now has zero commutator; summing over W0 gives B_U(X1)=m(X1). The maximum principle makes X1=0, so no blue edge joins the components. This holds for every other red component. As no red or blue edge joins U to its exterior, the target has no such edges either. But U contains u with target degree m(m-1), so |U|>=m(m-1)+1>D. No exterior vertex is possible. Hence B is connected. The symmetric argument gives C connected.

## 6. Exact common-hole rectangle constraints

Retain the balanced pure regime. S,T disjoint subsets of H minus R with m-1 vertices each. Put W=M_u intersect M_v; the complements M_u,M_v both have size m+s and contain the other endpoint, not their own. The grid injection and inclusion-exclusion from Section 3 now imply
    |W| = n-2-2m(m-1)+|G_u intersect G_v|
        <= n-2-2m(m-1)+(m-1)^2 = s.
Here G_u,G_v both exclude u,v, so the universe for this calculation has n-2 vertices.

For t0 in T, B(t0) subset M_u and includes v. Every vertex of M_u other than v either lies in W or belongs to G_v. The blue neighborhoods of T partition G_v, so a vertex of G_v has exactly one blue neighbor in T, whereas a vertex of W has none; v has none either by disjointness R intersect T=empty. Counting the product row of t0 over T gives
    d_{A[T]}(t0)=m-1-|B(t0) intersect W|.
All these entries are clean, including the zero diagonal. Thus |B(t0) intersect W|=1+deg_{complement A[T]}(t0). Transpose for the symmetric S formula.

For an S-T ordered pair the path t0 red y blue s0 has middle y in M_u intersect M_v=W. Consequently A_{s0,t0}=sum_{y in W} C_{s0,y} B_{y,t0}, an exact sum of zero-one rectangles with pairwise disjoint cells. As s0,t0 are ordinary outside R, each has exactly s total target nonneighbors, yielding the claimed row/column deficits. Equivalently, the alternate middle of the unique reverse path lies in G_u intersect G_v; this gives a bijection of cross target edges with vertices of G_u intersect G_v. These exact constraints, plus the two connected almost-regular factors, describe the surviving structural frontier. They are necessary, not asserted sufficient or a construction.

## Verification and limits

The graph arguments above are analytic. [Saturated82.lean](../sims/Saturated82.lean) checks five scalar obligations with Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, including the singly saturated contradiction, all 16 balance cases, pure bounds, the low-stratum contradiction and component-size contradiction. All five standard-only axiom reports passed (propext, Quot.sound, and Classical.choice only). This is not a full kernel formalization of the graph proof. A111's existing high-degree reduction and nonsaturated case are explicitly imported as premises; a proof of the remaining balanced case is still required to improve the unrestricted leading coefficient to sqrt(2). Neither this companion nor its arithmetic checks independently review A111. No external novelty clearance or independent acceptance yet.
