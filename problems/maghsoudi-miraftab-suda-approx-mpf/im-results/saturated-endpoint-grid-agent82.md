# All saturated spurious-nonedge products satisfy the sharp-scale degree-sum obstruction

Agent 82, 2026-12-14, issue #5345. New author-level analytic theorem. It closes the saturated spurious branch left by A111 and the concurrent Critic low-zero degree-sum theorem. No new original-problem count; independent review and external priority are pending.

## Main theorem

Let B,C,A be symmetric loopless Boolean adjacency matrices and suppose their ordinary integer product P=BC differs from A at exactly one ordered entry. In the spurious-nonedge orientation P_uv=m>0, P_vu=A_uv=0, let R=N_B(u) intersect N_C(v), |R|=m; every w in R has red degree b and blue degree c, u has type (t,c-1), v has type (b-1,q). Set D=n-1-min degree(A).

If min degree(A)>=2, then **b+c<=D+2**, whether neither, one, or both exceptional endpoints are saturated (t=m or q=m). Consequently for every spurious-nonedge representation, including targets of smaller minimum degree,

    n <= floor((D+2)^2/4)+D.

The unsaturated case is the [Critic's concurrent theorem](lowzero-degree-sum-critic.md); the new proof below treats every saturated case. Together with the Critic's missing-orientation bound n<=floor((D+3)^2/4)+D, this covers all low-zero representations with asymptotic minimum-degree deficit coefficient 2. A111's excess-on-target-edge theorem still gives n<=D floor((D+7)/2)+D+1 for D>=11. Combining these cases gives the **unrestricted** bound n<=D floor((D+7)/2)+D+1 for D>=11 (leading coefficient sqrt(2), up from the previous universal 1). Excess entries on target edges are the only remaining obstacle to extending the coefficient 2 to the unrestricted case. We do not assert sharpness of either asymptotic coefficient.

This supersedes the earlier [high-degree balanced-residual reduction](https://github.com/FlareZ123/sniper/blob/3458d2c0c1151c012122cfb56b0fc40b16ad1c60/problems/maghsoudi-miraftab-suda-approx-mpf/im-results/saturated-endpoint-grid-agent82.md), which stopped at connected balanced almost-regular factors when 2b,2c>=D+8. The earlier component-connectedness and common-hole rectangle constraints are retained at that exact revision. Here a stronger degree-sum argument and a second-order commutator count exclude even the residual, without using connectedness, parity, or a high individual degree assumption.

## 1. Transport and the saturated endpoint grid

All degree and path claims use the integer product; no Booleanization. Shared factor edges create two wrong diagonal entries, so the colors are disjoint. The low-zero transport identities in [A45](one-error-degree-deficit-sharpener-agent45.md) and [Critic](one-error-regular-transport-critic.md) give d_x=b_x c_x-1_R(x), and only uR red edges change blue degree (c-1 to c), only vR blue edges change red degree (b-1 to b). Every nonexceptional ordered pair has the clean product A, and the exceptional reverse entry is zero.

Assume minimum degree at least two. Then b,c>=2, since d_u=t(c-1) and d_v=(b-1)q are positive. Seek a contradiction from b+c>D+2, i.e. D<=b+c-3. If t<=b-1, then d_R-d_u>=bc-1-(b-1)(c-1)=b+c-2>D, impossible. Hence t>=b and q>=c by symmetry. Every ordinary vertex y with red degree b-1 has blue degree at least c: otherwise its target degree is at most (b-1)(c-1), giving the same contradiction to the width D. The symmetric blue-degree statement also holds.

Write S=N_C(u), T=N_B(v), G_u=N_A(u), G_v=N_A(v), M_u=V minus (G_u union {u}), M_v=V minus (G_v union {v}). The sets R,S,T are pairwise disjoint: S intersect T is the reverse-witness set, which is empty, and the other intersections are forbidden by color disjointness. They contain neither endpoint: u-v cannot be red because c-1 != q and cannot be blue because t != b-1. Thus S,T consist of ordinary nonwitness vertices and |S|=c-1, |T|=b-1. Both G_u and G_v exclude both endpoints, and |M_u|,|M_v|<=D.

If t=m then N_B(u)=R. The clean u row shows the C-neighborhoods of R, with v deleted, are pairwise disjoint and partition G_u. The clean u column shows the B-neighborhoods of S partition the same G_u (P_vu=P_uu=0). For w in R and z in S, the path w red u blue z has distinct endpoints and is clean, so A_wz=1 and the reverse z red y blue w exists uniquely. The middle y cannot be v, since z red v and z blue u would give a reverse exceptional path. Therefore B(z) intersect (C(w) minus {v}) is a singleton. This proves an exact m by (c-1) grid. Blue transport shows every member of G_u has red degree b.

Each t0 in T is adjacent in A to every w in R via t0 red v blue w. If t0 had a red neighbor y in G_u, then y has a blue neighbor w in R, giving a second mixed path t0 red y blue w. The paths are distinct because v is not in G_u. This contradicts the clean row of t0. As u has only the red neighbors R and t0 is not in R, we obtain the crucial hole restriction

    B(t0) subset M_u, and v in B(t0).

When q=m, the transpose statement holds: C-neighborhoods of T partition G_v, B-neighborhoods of R minus u form the other grid partition, all G_v members have blue degree c, and C(z) subset M_v with u in C(z) for every z in S.

## 2. The singly saturated branch

Assume m=t<q; in particular m>=b, q>=c and q>=b+1. Hence 2q>D. Let Y={y:b_y=b-1}. This is contained in M_u, since G_u lies in red-degree level b and u has red degree t>=b. Thus |Y|<=D. Because q>m, v has an ordinary blue neighbor outside R, belonging to Y. All its blue neighbors belong to Y by transport. Every ordinary y in Y has c_y>=c, as shown above, so |Y|>=c+1.

Choose any t0 in T, which is nonempty since b>=2. Its blue degree is q by red transport, and it is an ordinary nonwitness vertex. Its red neighbors lie in M_u. If an ordinary y in Y is red-adjacent to t0, its blue degree is q (this is not an exceptional red edge), and its entire blue neighborhood lies in Y. Any two such ordinary red neighbors would have intersecting blue neighborhoods because 2q>D>=|Y|, giving two mixed paths in the clean t0 row. Therefore B(t0) contains at most one ordinary Y vertex, together with v. Writing h=b_{t0},

    h <= 2+|M_u minus Y| <= D-c+1.

The target degrees d_v=(b-1)q and d_{t0}=h q differ by at most D. Since 2q>D, we have h>=b-2. Combining these bounds gives b+c<=D+3. Under our contrary assumption b+c>=D+3, every inequality must be equality:

    b+c=D+3, h=b-2, |Y|=c+1, |M_u|=D.

Each ordinary y in Y has at least c blue neighbors, all in Y, so it is blue-adjacent to all other vertices of Y. In particular v has exactly c blue neighbors in Y, and its only blue neighbors outside Y are the m witnesses (by transport). Thus q=m+c>=b+c=D+3>D. But d_v-d_{t0}=q from h=b-2, contradicting the degree width. The other singly saturated case follows by interchanging colors and exceptional endpoints. This proves b+c<=D+2 in the entire singly saturated regime, with no restriction on the individual sizes of b,c.

## 3. Two saturated grids force balance

Suppose t=q=m. In the contrary large-sum regime, write i=m-b, j=m-c, k=max(i,j). Then i,j>=0 and m>=k+2 since b,c>=2. Each x in G_u intersect G_v has one red neighbor in S and one blue neighbor in T by the two grid partitions. It determines a distinct ordered (z,t0) in S x T: a repeated pair would give two mixed paths in a clean row. Thus

    |G_u intersect G_v| <= (c-1)(b-1).

Since |G_u|=m(c-1), |G_v|=m(b-1), and both exclude u,v, inclusion-exclusion gives the strengthened bound

    n >= m(b+c-2)-(b-1)(c-1)+2 = m^2-(i+1)(j+1)+2.

The smaller endpoint target degree gives n<=m(m-k-1)+D+1. As D<=b+c-3=2m-i-j-3, comparison gives

    m(k-1) <= ij-3.

For k=1 this is impossible because ij<=1. For k>=2 the left side is at least (k+2)(k-1)=k^2+k-2, larger than ij-3<=k^2-3. Thus k=0, proving b=c=t=q=m. We obtain

    m^2+1 <= n <= m(m-1)+D+1,    m<=D<=2m-3.

In particular m>=3. Set s=n-m^2-1. Then 0<=s<=D-m<=m-3. The next steps contradict this last upper bound.

## 4. Every other vertex has degree type (m,m)

In the balanced regime the target degree window is

    L=n-1-D >= m^2-2m+3,    H=n-1 <= m^2+m-3.

An ordinary vertex having either factor degree m must have the other equal to m or m-1: the degree product cannot be below L or above H. The witnesses already have both degrees m. No vertex has both degrees m-1, since (m-1)^2<L and neither endpoint has this type.

Suppose Y={y:b_y=m-1} contains a vertex other than v. It is ordinary; its blue degree is at least m by the lower product bound, and all its blue neighbors lie in Y, so |Y|>=m+1. Again Y subset M_u, and any two ordinary Y vertices have intersecting blue neighborhoods because 2m>D. Choose t0 in T, with blue degree m by transport, so its red degree is at least m-1. Section 1 and the same two-path obstruction as in Section 2 yield

    m-1 <= b_{t0} <= 2+|M_u minus Y| <= D-m+1,

contrary to D<=2m-3. Hence Y={v}. Transposing gives X={x:c_x=m-1}={u}. Let K be the set of vertices of type (m,m). Every member of G_u intersect G_v belongs to K, and inclusion-exclusion now gives

    |K| >= 2m(m-1)-(n-2) >= m^2-3m+4 > D

for m>=3 and D<=2m-3 (the difference is at least (m-3)(m-2)+1). All vertices with either factor degree m are in K union {u,v}, by the product bounds just proved. Transport confines the red and blue neighbors of K to K union {u,v}; the same holds for the endpoints because their factor neighbors are R,S,T and their degree levels force S,T subset K. Thus K union {u,v} has no red or blue edge to its exterior, and no target edge either. Any exterior vertex would miss all of K, contradicting |K|>D. Consequently the entire graph consists of K and the two endpoints.

Every member of G_u or G_v is therefore an ordinary vertex of target degree m^2 except witnesses, which have m^2-1. Each such vertex has at most s+1 target nonneighbors other than itself. No connectedness argument or parity restriction is needed.

## 5. Second-order commutator: the final contradiction

Use real/integer matrices, ordinary multiplication, e_u=x and e_v=y, and write S0=Cx and T0=By for the indicator columns of S and T. Then BC=A+mxy^T and CB=A+myx^T. Associativity B(CB)=(BC)B and C(BC)=(CB)C gives the exact first-order identities

    BA-AB=m(x T0^T-T0 x^T),
    AC-CA=m(S0 y^T-y S0^T).

Also BC-CB=m(xy^T-yx^T). The elementary expansion

    BAC-CAB=(BA-AB)C+A(BC-CB)+(AC-CA)B

implies for each z in S and t0 in T

    (BAC)_{z,t0}-(CAB)_{z,t0}=m.

Indeed in these coordinates the first summand vanishes because z differs from u and is not in T; the middle summand vanishes because t0 differs from u,v; the last is m because z is in S, z differs from v, and (By)_{t0}=1. This identity is valid even before the balanced specialization.

Let F be the adjacency matrix of the complement of the target: A=J-I-F. For sets L1,L2 write F(L1,L2)=sum_{a in L1,b in L2}F_ab, an ordered edge count. All four factor neighborhoods B(z), C(z), B(t0), C(t0) now have size m. Also |B(z) intersect C(t0)|=|C(z) intersect B(t0)|=A_{z,t0}, because both mixed products are clean at this pair. Expanding the preceding BAC-CAB identity through A=J-I-F, the J contributions m^2 and the diagonal contributions cancel, leaving

    F(C(z),B(t0))-F(B(z),C(t0))=m.

By the endpoint hole restrictions, u belongs to C(z) subset M_v, and v belongs to B(t0) subset M_u. Thus all m ordered pairs (u,b0) with b0 in B(t0) are complement edges, as are all m ordered pairs (a0,v) with a0 in C(z). Their sole overlap is (u,v), which is a complement edge. Therefore F(C(z),B(t0))>=2m-1, and

    F(B(z),C(t0)) >= m-1

for **every** (z,t0) in S x T, irrespective of whether z,t0 themselves are target adjacent.

The B-neighborhoods of S partition G_u and the C-neighborhoods of T partition G_v. Summing these disjoint ordered rectangles yields

    (m-1)^3 <= F(G_u,G_v) <= |G_u|(s+1) = m(m-1)(s+1).

The final upper bound follows from Section 4, since every G_u vertex is ordinary and has at most s+1 complement neighbors. Cancel m-1>0. If s<=m-3 then m(s+1)<=m(m-2)=(m-1)^2-1, a contradiction. Equivalently the commutator count forces s>=m-2, excluding the entire large-sum balanced regime. This completes the proof for both saturated endpoints.

## 6. Consequences and verification

All saturated spurious cases have now been covered; combine the Critic's unsaturated theorem to conclude b+c<=D+2 when min degree>=2. A witness has d_R=bc-1, hence n<=bc+D<=floor((D+2)^2/4)+D. If min degree<=1, n<=D+2 and the same order bound holds for D>=1. For D=0 this small-minimum-degree case would have n<=2, where no spurious off-diagonal mixed path exists in loopless factors; the min-degree>=2 proof already excludes the remaining D=0 case. For a missing orientation the Critic's unconditional order bound uses D+3 instead. For D>=11 these bounds are below A111's excess order bound D floor((D+7)/2)+D+1, so that bound becomes valid for every exactly-one-ordered-entry representation, without any restriction on multiplicities or error type. It follows that every d(A)=1 target with D tending to infinity has D>=(sqrt(2)-o(1)) sqrt(n); every low-zero representation has D>=(2-o(1)) sqrt(n). The optimal unrestricted leading coefficient remains open, specifically the excess case.

The graph and second-order matrix arguments are analytic. [SaturatedSum82.lean](../sims/SaturatedSum82.lean) checks seven scalar obligations (single-boundary equality, clique contradiction, arbitrary integer balance, pure bounds, core size, final rectangle deficit contradiction, integer AM-GM conversion). Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed all seven, with only propext, Quot.sound, and Classical.choice. The earlier five specialized scalar checks in [Saturated82.lean](../sims/Saturated82.lean) remain as historical evidence of the preceding reduction. The original source and existing transport/unsaturated/excess results are explicitly imported; no independent review or external-priority clearance is asserted for the new theorem. The bound concerns literal representations, even if a particular spurious target also happens to be exactly factorable.
