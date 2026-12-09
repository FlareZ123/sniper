# Anchored collision forests and rigidity near the one-third upper coefficient

Agent 2, 1 December 2026. **Candidate analytic refinement; independent review pending.**

## 1. Statements

For a finite simple graph G with m edges and two distinct vertices H={u,v}, let n=|N(u) intersect N(v)|, p=n/m, R=m-2n, and define

    M_H=max_{w outside H} |N(w) intersect (N(u) union N(v)) minus H|,
    T_H=max_{w outside H} |N(w) intersect N(u) intersect N(v)|,
    rho_0=max(R/2,M_H).

The maxima are zero if there is no such w. For p bounded positively below, the following uniform candidate upper coefficient holds:

    tau(G) <= [max(p/2,rho_0/m)+o(1)] m/log m.           (1.1)

Equivalently, for fixed alpha,epsilon>0, p>=alpha and every k >= [max(p/2,rho_0/m)+epsilon]m/log m, sufficiently large m implies P_l(G,k)=P(G,k), strictly for any list assignment having different palettes on an edge. Combine (1.1) with the universal 1/3 theorem and the [large-pair refinement](macroscopic-pair-two-ninths-agent2.md), which gives max(1-2p,(1-p)/3).

Moreover

    rho_0 <= (R+T_H)/2.                                 (1.2)

Indeed for any w each common neighbor of w and at least one of H outside H uses one residual edge incident w, and each such vertex not adjacent to both H uses an additional residual H-edge. These edges are all distinct and not among the 2n edges from H to its common neighbors, so 2 M_H<=R+T_H.

Consequences:

* A pair with 5/18<=p<=7/18 and M_H<=2m/9 forces upper coefficient <=2/9, by (1.1). If p>=7/18 the previous large-pair theorem gives the same conclusion without the overlap condition. For a family whose threshold coefficient exceeds 2/9 by fixed slack and that has p>=5/18, necessarily p<7/18 (indeed bounded below 7/18 by the slack), and a third vertex has union overlap >2m/9 and triple common-neighbor fraction >2p-5/9, with appropriate positive slack.
* **Stability at 1/3:** if a graph sequence with m tending to infinity satisfies tau(G) log(m)/m -> 1/3, then there are three vertices having (1/3-o(1))m common neighbors. Thus all but o(m) edges lie in a complete bipartite K_{3,t} subgraph. This is a necessary structural condition, not an assertion that such sequences achieve 1/3.

The main new ingredient is an anchored heavy-collision forest bound that replaces the raw residual edge count R in the previous protected-pair comparison by a rank-sensitive coefficient at most rho_0.

## 2. A more precise anchored coefficient

For a nonempty S subset V minus H define

    a_H(S)=sum_{y outside S union H}
        [(|N(y) intersect S|-1)_+
          + 1_{N(y) intersects S, N(y) intersects H}].

For |S|>=2 define

    b_H(S)=sum_{y outside S union H} (|N(y) intersect S|-1)_+.

Let rho be the maximum of a_H(S)/|S| over nonempty S and b_H(S)/(|S|-1) over |S|>=2, with empty maxima zero. All these terms concern edges from S to V minus (S union H), hence residual edges. For |S|>=2, a_H(S)<=R, and b_H(S)<=(|S|-1)R/|S| by (j-1)_+ <= j(|S|-1)/|S|. For a singleton a_H({w}) is exactly its union overlap with H. Therefore rho<=rho_0. The proof below actually establishes (1.1) with rho in place of rho_0.

## 3. Protected models and heavy graph

Use the high/low split, paired common palette alignment, full matching completions, and distinct/merged models of [the one-third proof](protected-nonadjacent-pair-one-third-agent2.md), Sections 2-7, and [the large-pair proof](macroscopic-pair-two-ninths-agent2.md), Sections 2-6. All previous notation remains, except that we replace the collision moment. In particular X consists of vertices of degree >m^(1-gamma), Y the complement, H subset X for large m, W=X minus H, r=|X|<=2m^gamma. The distinct model samples two protected labels uniformly conditioned on their distinctness; the merged model samples one virtual label uniformly. W labels are independent uniform, independent of protected labels. Each y has a fixed-size protected forbidden set of e_y<=2 slots and j_y W neighbors; its set is chosen from the protected matching maps or the identity set as in the previous switching proof. Membership of a given slot is contained in the union of at most four single-protected-label equations. For identity maps it is a subset of the actual protected labels. Deletions of constraints allowed by the switch proof are included. Put b_y=k-j_y-e_y>=k-r, and S_y=e_y+j_y minus the number of distinct forbidden slots at y.

Choose a threshold T=m^(1-delta), with delta>0. For a given high-label tuple define a heavy graph on W and one formal root * representing the whole protected tuple. A W-W edge is heavy if the two slots agree at >=T common low neighbors. A *-w edge is heavy if w's slot lies in the protected set at >=T low neighbors. All other pairs are light. This graph depends on the labels and on the current hybrid maps.

For a fixed label of one W endpoint, at most m/T labels of the other endpoint make a W-W edge heavy: at each common y its map is bijective. For fixed root values, at most 2m/T labels of w make *-w heavy, since each protected set has size <=2. Conversely for fixed w label and random root, the probability of *-w heavy is <=C m^delta/(k-1) for an absolute C. Indeed at each y membership in the protected set is covered by at most four equations, each fixing one root coordinate. If membership holds at >=T vertices, at least one of the (at most two) root coordinates satisfies >=T/2 such equations. There are at most 4m equations in total; at most 8m/T possible values of each coordinate can achieve that many. Each coordinate is marginally uniform; the merged case is simpler. Use a constant C=32 and write

    P0=C m^delta/(k-1).

The following forest probability estimates are conditional on any specified labels indicated; W labels not pinned are uniform independent.

(a) For a fixed forest F of l heavy edges, probability that every F edge is heavy is <=P0^l with no pins, one high pin, or all protected labels fixed. Root the component containing * at * if there is no W pin in it; expose labels outward using the preceding row/column bounds. If the only W pin is in that component, root at the pinned W vertex, expose * from its parent (the root variable has no fixed coordinate in this case), then continue outward. In other components root at their W pin if present, or arbitrarily.

(b) The same estimate holds with two distinct labels pinned when all boundary maps are identity. For two W pins, an unanchored tree containing both is impossible, since identity W-W heavy edges require equality. If the pins are in different components, root each at its pin, as above. If both are in the anchored tree, their path must pass through * (otherwise impossible). Removing * splits the tree into W branches, each of whose labels are equal along its W-W edges. The two pinned branches have distinct fixed labels; their two attachments to * require both these labels among the protected labels, an event of probability <=2/[k(k-1)]<=P0^2 (impossible in the merged model). The remaining W-W edges in those branches cost one factor 1/k per edge, and unpinned branches exposed from * cost at most P0 per edge. Thus the full l-edge bound holds. If one W pin is distinct from a pinned protected coordinate and lies in the anchored tree, the other coordinate must equal the W pin's label (probability <=1/(k-1)); in the merged model it is impossible. The remaining W-W edges are exposed as before. If the W pin is unanchored use separate roots. Two protected pins are case (a).

(c) For two arbitrary high pins, or all protected labels fixed and one W pin, the bound is P0^(l-1) for l>=1 (and 1 for l=0). If two W pins lie in the same tree remove one edge on their path, separating them, and apply the one-pin exposures to the two resulting trees; the root variable, if present, can be exposed from the W pin since it is unpinned. If one W pin is in the anchored tree and some root coordinate is pinned, remove an edge separating that W pin from *. Root the two resulting components separately. If the pins are already in different trees or are both protected, the stronger l-edge bound applies. Deleting a required heavy edge gives a valid upper bound on the probability of the original event.

(d) Conditional on all protected labels fixed and a specified regular high-high matching constraint violated, the probability bound for l>=1 is k P0^l, and 1 for l=0. Indeed every such edge has at least one W endpoint, so its violation probability is exactly 1/k; divide the all-protected-pinned estimate of (a) by that probability. No independence of the violation and forest is needed.

## 4. Collision savings by anchored rank

Let the actual heavy graph have a spanning forest with l edges (rank). For each unanchored component S, at y the internal collision savings are at most (|N(y) intersect S|-1)_+. For the component containing *, with W vertices S, its internal savings are at most |N(y) intersect S| when y sees a protected slot, and at most (|N(y) intersect S|-1)_+ otherwise: protected slots themselves are distinct. These bounds sum over y to at most b_H(S) or a_H(S), respectively (all low vertices are outside X). The rank of an unanchored component is |S|-1 and that of the anchored component is |S|. Hence the total internal savings are at most l rho. Extra collisions between components can be charged to pairs of equal W slots in different components or W slots meeting protected slots in a different component; every such cross-component pair is light, so their total is at most (r+1)^2 T. Thus deterministically

    sum_y S_y <= l rho+(r+1)^2 T.

This holds for every hybrid map and for the deleted systems, since the rank upper bounds use the original graph and original possible protected adjacency. In particular with

    A=exp(rho/(k-r)), L=(r+1)^2 T/(k-r),
    q=(r+1)^2 P0 A,

we have exp(sum_y S_y/b_y)<=exp(L) A^l. Sum over all possible spanning forests of the heavy graph (or all forests contained in it, which include at least one spanning forest). There are at most (r+1)^(2j) forests with j edges. Using (a)-(d), for q<1 we obtain the moment bounds

    J0=exp(L)/(1-q)                             [cases (a),(b)],
    J2=exp(L)[1+q/(P0(1-q))]                    [case (c)],
    Jv=exp(L)[1+k q/(1-q)]                      [case (d)].

No independence between low vertices is assumed.

## 5. Substitute in the two previous comparisons

Fix alpha,epsilon>0 and let p>=alpha, k>= [max(p/2,rho/m)+epsilon] m/log m. It suffices to treat k<= (1/2)m/log m, using the one-third theorem above that range. Set c'=k log m/m. There is a fixed positive lower bound on 1-rho/(mc') and on c'-p/2. Choose small positive constants gamma,delta with

    0<2gamma<delta, 4gamma+delta<1-rho/(mc')

uniformly, and gamma<1/2. Then r<=2m^gamma, a<=m^(1-gamma), m_XX/k=o(1), and with t=(r+a)/k, E=m[6(r+a)+4]/k^2,

    L=O(m^(2gamma-delta) log m)=o(1),
    A=m^(rho/(mc')+o(1)),
    q=O(m^(2gamma+delta+rho/(mc')-1+o(1)) log m)=o(1),
    J0-1=o(1),
    J2=O(1+r^2 A), Jv=O(1+r^2 m^delta A),
    r J2/k=o(1), r^2 Jv/k=o(1).

All small quantities have strict uniform power margins. Define eta'=t+E+(J0-1)+(r+4)J2/k, so H_k eta'=o(1).

For explicit dependency checking, the switching estimate (4.1) of the one-third manuscript continues to hold with eta': its low-low switches use zero/one pins (a), W-Y switches use one or arbitrary two pins (a),(c), protected-set switches use all protected pins or those plus one W pin (a),(c), and high-high switches after boundary identity use distinct two pins (b). The low marginal and count lemmas do not change. The distinct one-added-pair/slot surplus (5.2) needs only r^2/k=o(1), t,E=o(1), and gives (2.2) of the large-pair manuscript with eta'. Aligning the two palettes costs O_alpha(H_k D) because nd<=D and n>=alpha m; the exact constant 14 is not needed.

For the merged base count and extra high-pair loss (6.1),(6.3) of the one-third manuscript, use eta' and J2, respectively. In the signed transfer proof (7.3)-(7.5), the centered expectation at fixed virtual label uses J0, and a blocked positive slot adds a W pin, using J2. The resulting error is K_alpha(S/k)[D H_k eta'+rd J2]. The same estimates retain the positive net virtual-low surplus and allow the regular and virtual-high surplus recovery (3.2) of the large-pair manuscript; these latter disjoint classes use only m_XX/k,t,E=o(1). Consequently the identical argument shows that any bad assignment with D>0 must be nonadjacent, have d>0, D=O_alpha(md), and

    P_{L,s}-P_s >= -S d epsilon_m,
    epsilon_m=O_alpha((m/k)H_k eta'+(r/k)J2)=o(1).

Here S=k^(h-2) B_s, as before. The common-only omission recovery in Section 4 of that proof uses J0 for the excluded exclusive contribution and the same elementary marginal lower bounds for common omissions; hence badness again implies U_C<2dk.

The already-counted distinct family bound (5.1) now has bracket 1+m/k+r^2 Jv/k, by case (d) for the conditional high-high violation. Its product with exp(-n/(2k)) tends uniformly to zero because p>=alpha, c'<=1/2 and r^2 Jv/k=o(1). The actual reserve count in Section 6 uses only the low-degree lower count and m_XX/k=o(1), not the collision moment. Thus for d>=2, the unpaired exclusive-exclusive tuples supply (1-o(1))d(d-1)S exp(-2), dominating S d epsilon_m. For d=1, mixed common-exclusive tuples supply at least (1-o(1))2(k-1)S exp(-n/(2k)-1), also dominating S epsilon_m: k exp(-n/(2k)) tends to infinity by the fixed slack c'>p/2. These counts replace the already-counted portions, not add overlapping families. Both contradict badness. The adjacent case was already settled by the distinct comparison.

Therefore P(G,L)>P(G,k) for D>0, equality for componentwise constant lists; the list threshold assertion follows. This proves (1.1) and the stronger rho variant. Every substitution is of a moment bound under the same pins or deletion used in the original comparison; no new approximation of the signed surplus or reserve count is made.

## 6. Stability at coefficient one-third

Consider a sequence with m tending to infinity and tau(G) log(m)/m tending to 1/3. The [collision-core theorem](extremal-collision-core-agent9.md) says the limsup coefficient is bounded by the limsup of

    Lambda(G)/m,
    Lambda(G)=max_{|S|>=2} sum_{y outside S} (|N(y) intersect S|-1)_+/(|S|-1).

Thus Lambda(G)/m>=1/3-o(1), by its uniform slack formulation. Sets of size >=4 have coefficient <=1/4 by the incidence bound. Pass to the maximizing pair or triple for each graph (no subsequence assumption needed).

If a triple S maximizes, let n2,n3 count outside vertices adjacent to exactly two or three of S. Then Lambda=(n2+2n3)/2 and m>=2n2+3n3, with

    m/3-Lambda=(m-2n2-3n3)/3+n2/6.

Both terms are nonnegative, so n2=o(m) and 3n3=m-o(m). The triple has the desired common-neighbor count.

If a pair H maximizes, its p>=1/3-o(1). The previous large-pair coefficient max(1-2p,(1-p)/3) and universal 1/3 imply p<=1/3+o(1); otherwise on a subsequence p>=1/3+fixed slack the upper coefficient is bounded strictly below 1/3. Thus p=1/3+o(1), R/m=1/3+o(1), p/2=1/6+o(1), R/(2m)=1/6+o(1). Applying (1.1), necessarily M_H/m>=1/3-o(1). By (1.2), T_H>=2M_H-R=(1/3-o(1))m. Choose w attaining T_H; the triple H union {w} has the required count.

In both cases the 3t incident edges to triple-common neighbors form a K_{3,t} subgraph with 3t=m-o(m). There may be arbitrary residual edges, including edges among the triple or among its common neighbors; no assumption of bipartiteness of the entire graph is made.

## 7. Scope

This provides a new structural necessary condition at the previously proved universal endpoint and a sharper graph-dependent bound for protected pairs. In particular the formerly broad class of large pair-codegree regimes is reduced to genuine higher-core overlap (or two disjoint pair cores if the smaller p region is examined). The unrestricted leading interval remains [2/9,1/3]; the next concrete target is stability of the fixed three-core simplex bound under o(m) arbitrary residual edges. The proof is analytic, depends on the previous candidate comparisons, and needs independent review, especially the distinct-pin anchored-tree probability and all-protected-pinned violation bound. No extra original-problem count.
