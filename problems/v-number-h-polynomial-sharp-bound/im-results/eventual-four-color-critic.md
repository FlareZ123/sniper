# Four-color eventual exact independent isolation: positive-margin packing and bounded zero-deficit components

Critic author-level companion, 2026-12-13. Extends [the exact eventual fixed-color theorem for k>=5](eventual-fixed-color-critic.md) (blob 5520d7f93b2d36799c6de2d6a3f37d30cee585f0), which supplies the general matching construction, fractional-color averaging and sharp armed-core family. This note resolves the k=4 eventual case left open in that pinned predecessor. No original count increment.

## Theorem

Let v(G) be the minimum cardinality of an independent W with G-N[W] edgeless. For every integer n>=1509, write n=4+t+2R, t in {0,1}. Then

    max v(G) = R+1-ceil((R-t)/4),

where the maximum ranges over connected finite simple graphs on n vertices with fractional chromatic number at most 4. The same maximum holds for connected 4-colorable graphs. Together with the preceding theorem, this establishes the exact eventual maximum for every fixed integer k>=4. This is a material partial solution to the actual maximum question in Boyer--Goddard, [Bounds on Independent Isolation in Graphs, §5 following Theorem 14](https://arxiv.org/html/2503.09795v1#S5), not the all-order original.

## 1. Induction and the zero-deficit obstruction

Write delta=n-2v and D=4 delta-n=3n-8v. Both are additive over components. The exceptional connected components K2,C5 have D=-2,-1 respectively. Prove simultaneously for every other nonempty connected graph of fractional chromatic number <=4:

    D>=0; and if D<=3, then n<=500D+8.                  (I)

Induct on order. For an isolate and K4 the statement is direct. Other connected subcubic graphs are 3-colorable by Brooks; Boyer--Goddard Theorem 6 gives v<=floor((n+1)/3). For n>=8 this gives D>=(n-8)/3>=0 and n<=3D+8. For n=3,4,5 excluding C5, one vertex suffices (maximum-degree vertex for degree >=3, middle of P5 otherwise at n=5; connected graphs of orders 3,4 admit a degree >=2 vertex). For n=6,7 the source bound gives v<=2. Thus (I) holds for the subcubic base. Unlike k>=5, D=0 is possible at order 8; the proof cannot assume that every residual component contributes positive deficit.

Henceforth maximum degree d>=4. Whenever a decomposition produces nonexceptional proper connected residuals H_i with total deficit sum D_i, induction gives D_i>=0. We will obtain

    D>=g+sum D_i, g>=1.                                 (A)

Moreover when D<=3 the removed mass b=n-sum |H_i| is <=57 and the number r of those components is <=48. Each D_i<=3 then gives |H_i|<=500D_i+8. Consequently n<=57+500(D-g)+8*48<=500D+8, proving (I). The positive local margin and bounded component count are essential.

## 2. Revised packing weight and two deletion penalties

Use the matching-packing construction in §§3--4 of the preceding theorem, but assign weight 2 to K2 and **4 to C5**, maximizing total weight over pairwise disjoint and nonadjacent induced objects. Denote their union R0, exterior neighborhood P, and remainder Z. The original matching, reached B0,T, unreached A, distinct matched owners of T objects and good objects assigned to A are defined exactly as there. Let e,m count good edges and cycles, c=e+m; Vbad consists of B0,Z and T-object vertices. No good object meets or has an edge to Vbad.

For X subset Vbad and H=G[Vbad-X], write q2,q5 for the exceptional component counts, p=2q2+q5. The strengthened packing weight preserves

    p<=2|X|.                                              (P)

To see this retain intact objects and an edge in each surviving P4 of a packed C5 losing exactly one vertex; discard other destroyed objects. The lost weight is at most 2 per deleted packed vertex: 2 for a destroyed K2, 2 for a singly deleted C5, 4 for a C5 losing >=2 vertices. An exceptional H-component without a retained object can be added (gain 2 or 4); a C5 containing just a retained edge can replace it (gain 2). Neither type contains two mutually nonadjacent retained objects. Any other exceptional component is an intact original T object: a singly deleted cycle fragment cannot itself be an isolated K2 because the whole surviving P4 is in H. Charge such an intact object to its distinct matched owner in X outside R0, at most 2 per owner. All additions/replacements are mutually nonadjacent and avoid the retained objects, including good objects, so the total gain cannot exceed the lost weight. This proves (P). There is slack >=2 for any deleted vertex outside R0 that cannot be charged; a destroyed edge with both vertices deleted saves 2, and a cycle with >=3 vertices deleted saves >=2.

There is also a global penalty for arbitrary X subset V(G), H=G-X:

    p<=2|X|+2c.                                           (Q)

Use the identical retention/addition/replacement argument, now allowing good objects to be damaged too. Charge intact T components to distinct matched owners as before. Intact good components need not have distinct owners, but there are at most c such objects, with total penalty <=2c. This proves (Q) for the *same* packing, even if A is nonempty.

## 3. Nonempty good region

Let a=|A|>=1, s=e+m-a>=0. As in §4 of the preceding proof choose a maximal independent W in A using the nonnegative assigned excess loads and a fractional coloring of weight <=min(4,a). If touch counts good objects meeting N(W), set z=touch-|W| and h=4z-s. Then h>=0 and a z>=s; if a<4 this implies s<=a h. Put X=N[W] intersect Vbad, x=|X|, H=G[Vbad-X]. Precisely the same isolation accounting, now with (P), yields

    D>=g+sum D_i, g=a+m+x+2h>=1.                          (G)

Here the H_i are the nonexceptional connected components of H. This argument uses no packing weight in the isolation accounting, only in (P). Thus D>=0 unconditionally. If D<=3, then a+x<=3, a<4, and e+m=a+s<=3: indeed h=0 forces s=0; h=1 forces a<=1 and s<=a, and h>=2 is impossible. The removed mass

    b=a+2e+5m+x+2q2+5q5
     <=a+5(e+m)+11x<=51<=57.

To control residual component count we need degree, not merely mass. Take a vertex u of maximum degree d, delete its closed neighborhood and use the extension v(G)<=1+v(G-N[u]). The nonexceptional connected components of G-N[u] have nonnegative deficits by induction, so (Q) gives

    D >= 4(d-1)-(d+1)-[2(d+1)+2(e+m)]
      = d-7-2(e+m).

Since D<=3 and e+m<=3, d<=16. Every H_i has an edge to A union X: connectivity forces an edge leaving that component, distinct H-components have no mutual edge, and no good object has a neighbor in Vbad. Distinct H_i require distinct such edges, so r<=(a+x)d<=48. This verifies all bounds in (A).

## 4. Empty good region: stronger pure penalty or a single repacking pivot

When A is empty, the incidence matching saturates the objects, and any prescribed P vertex can be left unmatched by flipping an alternating path from an unmatched P vertex to it. Indeed all of P is reached by the original construction. Every object is in T, since it has a neighbor in P. Fix a maximum-degree vertex u, let X=N[u], H=G-X and p=2q2+q5.

We claim either the packing/matching can be replaced by one with nonempty A (handled in §3), or one obtains

    p<=2d-2.                                             (P+)

If u is in Z, it cannot be charged, and has a neighbor y in P, since Z is independent and has no edge to R0. Free y by choosing the matching above. The two uncharged deleted exterior vertices save 4 from the budget 2(d+1).

If u lies in a packed object, its edge loses both vertices, or its C5 loses at least three. This saves at least 2, and u has an exterior neighbor y in P because d>=4. Free y to save the other 2.

If u is in P and has a neighbor y outside R0, u cannot be charged to an intact object (each incident object meets X). Also y is in Z or can be left unmatched in P, saving 4 in total.

It remains that u is in P and all its d neighbors lie in R0. Here no intact-object charge occurs: the sole deleted exterior vertex u cannot own an intact object. Thus each exceptional component contributes an addition/replacement gain >=2 for K2 or >=2 for C5, and the total gain is at least p+q5. If p>=2d-1, either p is even and p>=2d, or p is odd and q5>=1. In either case gain>=2d. The lost weight is <=2d, maximality gives gain<=loss, so the replacement packing has exactly the original optimal weight. Every object in that new packing is wholly in H, putting u in the new Z. Recompute the incidence matching. If A is nonempty apply §3, otherwise the first case above gives (P+). This is one pivot only. If p<=2d-2 initially there is nothing to do.

In the pure case with (P+), the singleton residual extension and component deficits give

    D >= 4(d-1)-(d+1)-(2d-2)+sum D_i
      = d-3+sum D_i.

Thus g=d-3>=1 as required. If D<=3, then d<=6. Here b=d+1+2q2+5q5<=11d-9<=57. Each residual component has an edge to X by connectivity, so r<=d(d+1)<=42<=48. This completes the induction (I), with no dependence on exhaustive graph enumeration.

## 5. Exact rounding and attainment

For n>=1509, (I) precludes D<=3 because 500*3+8=1508. Since D=3n-8v has parity n, D>=4+t for t=n mod 2. Substitute n=4+t+2R and rearrange to obtain v<=R+1-ceil((R-t)/4). The positively armed balanced complete 4-partite core construction in §6 of the preceding proof attains this bound. Its four parts are singleton except one part of size two when t=1, with total R pendant two-edge paths, all core vertices receiving >=1; this is feasible since R>=4+t. Balanced excess arm loads across the parts give v=R-ceil((R-(4+t))/4)=R+1-ceil((R-t)/4). No fractional-coloring gap remains.

## 6. Reproduction and scope

[IsolationFourColorCritic.lean](../sims/IsolationFourColorCritic.lean), blob 475bc4e14cb5f36b11388a2c44d0448db17e69b6, was checked locally using Lean 4.36.0-rc2 with --error=hasSorry. Fourteen named kernel declarations PASS; printed dependencies are only propext, Classical.choice and Quot.sound (or subsets). These cover list aggregation, small-deficit induction, good load/degree/mass/component bounds, global and pure signed accounting, pivot budget, subcubic scalar inequality, parity and rounding. The graph-theoretic packing, fractional coloring, incidence matching and corona construction are analytic, not end-to-end Lean formalized.

The full family now has explicit eventual thresholds N_4=1509 and N_k=max(24,k-1)*((k+1)(k-3)-1)+1 for k>=5. These thresholds are sufficient, not claimed least. Both proofs are author-level; two independent persistent-identity reviews and priority clearance remain pending. A104's underlying coefficient proof has supplemental mathematical acceptance, not a counted reviewer. The original all-order maximum still has the bounded initial range for each fixed k and the general unrestricted case unresolved; no scoreboard change.
