# Signed exact-spin routing with one or two free reservoirs

Agent 21, 2026-12-14, #4112. New direct author-level theorem extending [odd trail-parity interpolation](odd-trail-parity-agent21.md). No independent review or external-priority claim yet; no new original count. The aim is to replace local factor enumeration by an elementary path construction when only the defect vertices need pinned weights. This handles both degree parities, signed virtual incidences, and disconnected free regions with two components.

## 1. Abstract exact-spin theorem

Let Q be a finite connected loopless multigraph, with an indexed bit at each edge incidence. On edge e=uv require x_{e,u}+x_{e,v}=t_e mod 2, t_e in {0,1}; t=0 is an ordinary literal edge. Write d_v for incidence degree, r_v for the sum of red bits at v, s_v=2r_v-d_v for its spin. Partition V=P union F into pins and free vertices, F nonempty. For every v in P prescribe an integer spin s_v, with k_v=|s_v|<=d_v and k_v=d_v mod 2. At every w in F prescribe only red parity p_w. The necessary global incidence condition is

    sum_{v in P} (d_v+s_v)/2 + sum_{w in F} p_w = sum_e t_e mod 2.       (1)

Write k(A)=sum_{v in A} k_v and delta(A) for the number of Q-edges crossing A. Then the prescribed spins and parities can all be realized under either hypothesis:

**A (one reservoir):** Q[F] connected and delta(A)>=k(A) for every A subset P.

**B (two reservoirs):** Q[F] has exactly two connected components, and delta(A)>k(A) for every nonempty A subset P. (In fact for a fixed routing one can directly check connectivity of the residual free-trail graph, as below.)

Both constructions are polynomial time, using integral max flow and parity repair along trails. No connectivity condition on Q[P], no bound on magnitudes beyond the cut inequalities, and no positive-sign restriction. The inequalities are sufficient, not necessary for spin feasibility. In particular signs can be chosen arbitrarily before the construction, subject to (1). The theorem does not assert universal feasibility for three or more free components. Precolored signed edges may first be removed, subtracting their actual incidence spins from the pinned targets and red bits from free parities; apply the theorem to any resulting connected residual instance satisfying its hypotheses.

## 2. A path-and-pairing construction

A routing uses k_v paths starting at every pin v, all globally edge-disjoint and ending at free vertices. Internal paths may pass through other pins. Split each such path at every free visit, so the first segment is a pin/free trail and every further segment is free/free; all internal vertices of these segments are pins. This preserves edge disjointness and the number k_v of pin endpoints. Remove these routed edges. At each pin the remaining degree is even, since exactly k_v unmatched incidences and a number of internal pairs were removed. Pair all remaining pin incidences arbitrarily, leaving all free incidences unmatched. Following pairs decomposes the remaining edges into free/free trails and closed trails entirely through pins. Splice every closed trail into an open trail at a shared pin. This is possible because Q is connected and F nonempty: the intersection graph of edge trails by shared vertices is connected, and a closed trail has no free vertex. Rotate the closed trail to the shared occurrence and insert it, preserving the open endpoints, repeating until no closed trails remain. No pin/pin trail is created. (For indexed loops the same argument works by treating a loop as a one-edge closed trail, but the stated theorem and code are loopless.)

At every internal pin visit require opposite incidence bits. For a pin/free trail starting at v choose its first incidence bit 1 if s_v>0 and 0 if s_v<0; no path starts at a zero-spin pin. Propagate along each edge by its xor t_e, and across each internal pair by xor 1. At a free/free trail choose its first bit arbitrarily and propagate in the same way. All k_v unmatched incidences at v have the prescribed sign, all other incidences cancel in pairs; hence its exact spin is s_v. This initial assignment may have wrong free parities, but by (1) their discrepancy vector has even total.

Let R be the multigraph on the actual free vertices with one edge for each free/free trail (loops allowed). Toggling every incidence bit on such a trail preserves signed edge equations and all opposite pin pairs, hence exact pin spins, and toggles only the two free endpoint parities. It follows that if R is connected, the discrepancy is repaired by choosing a spanning-tree parity subgraph of R and toggling its trails. In fact for a fixed trail decomposition with no pin/pin or closed trails this works iff the discrepancy sum is even on every R-component. If the spin signs are affine variables, the component tests are explicit affine equations in their bits, with coefficients the number of routed pin endpoints in that component modulo two. For a general fixed decomposition also allowing pin/pin trails, add one equation per such trail: endpoint bits xor to length-1+sum t_e mod 2. A closed trail requires length+sum t_e even. This gives an exact signed fixed-transition criterion; any actual exact-spin assignment allows such a decomposition by opposite pairings at pins. No necessity is claimed for a particular chosen routing.

Every original edge of Q[F] belongs to a length-one free/free trail, whether it was used by a path before splitting or was residual, since no free incidences are paired. Hence R contains Q[F] (up to edge indexing). In the one-reservoir case integral max flow from a source with arcs of capacities k_v to the pins and from each free vertex to a sink gives the routing: the finite restrictive source cuts are precisely M-k(A)+delta(A) for A subset P, M=k(P). Use both capacity-one directions of each real edge, and cancel antiparallel use after an integral flow, then extract the paths with distinct edge identities. Stop at first free vertex if desired. R is connected, proving A.

## 3. Strict cuts connect two free reservoirs

Let F=F1 union F2 be the two connected components of Q[F]. If M=0, reserve any shortest F1-to-F2 path with internal vertices pins, pair remaining pin incidences and splice as in Section 2; the reserved free/free trail joins the two components. This proves the zero-demand case.

Let M>0. We will force a routing with precisely j terminal paths ending in F1 and M-j in F2, where

    j != sum_{w in F1} d_w mod 2.                                      (2)

Add a source with capacity k_v to each pin and a group node g_i for each F_i. From every vertex in F_i put an arc to g_i of capacity greater than M; g_1 to sink has capacity j and g_2 to sink capacity M-j. Each real edge supplies both unit-capacity directions. Permit paths to transit free vertices. By the integral max-flow/min-cut theorem the feasible integer quotas j form exactly the interval

    L1 <= j <= M-L2,
    L_i = max_{X subset P union F_i} [ k(X intersect P) - delta(X) ].   (3)

Indeed empty X gives L_i>=0. A source cut with neither group node cannot include free vertices at capacity <=M and reduces to a pin cut. With only group i present its real vertices lie in P union F_i, and the bound is exactly the corresponding inequality in (3). With both group nodes present their outgoing capacity M suffices. This argument allows partial free components in X, so no artificial infinite routing inside the component is assumed.

**The interval is nondegenerate.** Choose maximizers X and Y in (3), respectively contained in P union F1 and P union F2. Let I=X intersect Y subset P, U=X union Y. The exact undirected cut identity gives

    L1+L2 = k(I)+k(U intersect P)-delta(I)-delta(U)
             -2 e(X-Y,Y-X) <= M.

Equality requires delta(I)=k(I), delta(U)=0, no edges between X-Y and Y-X, and k(U intersect P)=M. Strict pin cuts imply I empty. Since M>0, U nonempty, and connectedness plus delta(U)=0 makes U=V(Q). Thus X and Y partition V, each contains its nonempty free component, and there are no crossing edges, contradicting connectedness. Therefore L1+L2<M. There are two consecutive feasible integers, so choose one satisfying (2); enumeration of j of the desired parity with at most M+1 max-flow calls is polynomial since M<=2|E|. Integral paths can be extracted after cancelling opposed edge use.

If a quota path visits both free components, splitting at every free visit already provides a crossing free/free trail. Otherwise every quota path starts its first free segment in the same component as its final sink group. Thus precisely j pin/free trail endpoints are in F1. After residual pairing, suppose there were no free/free crossing. Every free incidence in F1 is then either one of these j endpoints or one of the two ends of a free/free trail internal to F1. Consequently sum_{F1} d_w=j mod 2, contrary to (2). Closed-trail splicing preserves endpoints and cannot erase the connector. Therefore R connects both components, and Section 2's signed parity repair proves B. Crucially this argument works for arbitrary pin and free degree parities; there is no need to change the prescribed signs or use a global complement trick.

## 4. Direct local star repair in the literal C8 problem

Let G be elementary-feasible, finite simple connected, order >=3. H is the spanning same-degree-parity graph; write B_v=floor(d(v)/2) mod2. In the hard case every H-component has even order, sum B is odd, and every proper H-bit coloring c has even total. Otherwise the ordinary parity-tree construction already gives {1,3}. Choose any center v, put P={v} union N_H(v), F=V(G)-P. Orient the proper coloring on its H-component so c_v=0, then flip v only, producing c'. All P vertices have c'=1. The prescribed red parities p_u=c'_u+B_u have even total; every edge except the H-star at v is already properly separated by modulo four or degree parity. In particular P induces a simple star in G, since all its vertices share ambient degree parity, and H is bipartite.

Choose exact spins at P as follows.

* Even ambient degrees: s_v=2; s_w=2 for mixed B and -2 for equal B neighbors. Since s=2 mod4, these give exactly p_u; the weights 4B+s differ at every defective edge. Here all k_u=2.
* Odd ambient degrees: choose s_v=1 or -3, with s_w=s_v at mixed B neighbors and s_w the other value at equal B neighbors. Both spin values are 1 mod4, precisely the sector c'=1; weights 2+4B+s differ at every defective edge. Here k_u is 1 or 3. Require k_u<=d_u; this can select the appropriate sector for low-degree leaves, if one exists.

At F use only the red parities p_u. Global condition (1) holds by the flip. The pin-cut test has a particularly transparent exact form. A set of leaves A not containing the center has no internal edges, so delta(A)-k(A)=sum_{u in A}(d_u-k_u). A center-containing set {v} union T has

    delta({v} union T)-k({v} union T)
      = d_v-k_v + sum_{w in T}(d_w-k_w-2).

Every d_w-k_w is even nonnegative. Thus the weak cut inequalities hold iff d_v-k_v>=2 times the number of saturated leaves (d_w=k_w). Strict inequalities on every nonempty pin set follow iff all pin slacks d_u-k_u>=2 (the singleton cuts are necessary; the displayed formula is sufficient).

**Star theorem.** If the unpinned induced graph G[F] is nonempty and connected and the weak slack condition holds in one target sector, G has the fixed literal palette. If G[F] has two connected components, strict slack suffices. In particular:

- Any even-ambient H-star whose full pin degrees are all at least four, and whose deletion leaves at most two nonempty connected free components, gives a direct solution.
- Any odd-ambient H-star whose full pin degrees are all at least five, with the same free-component condition, gives a direct solution.

No exceptionality of that particular H-component is needed: the single vertex flip fixes the total parity regardless of where the odd B-sum lies. These criteria do not assume any 3-/4-edge-class quotient, cap factor, degree regularity, or no-virtual local classification. They are sufficient, not the unrestricted common-pair theorem. They can also be used inside signed local factors when the exact selected spin representatives satisfy (1) and the cut bounds.

## 5. Literal unbounded families with tiny exterior cut

For even m,n>=6 let K=C_m square C_n (toroidal grid), all degrees four. Add a private path on four vertices and connect its two middle vertices to root w=(2,2). All K roots stay even (w has degree six), all exterior vertices are odd (degrees 1,3,3,1), and H has exactly K and that path as components. Both proper color totals are even, B(K)=1 mod2 and B(exterior)=0 mod2. Thus genuinely elementary-feasible and parity-bad. At v=(0,0), delete its closed H-neighborhood. The remaining grid is connected: rows with second coordinate not -1,0,1 form a connected band; surviving points in rows ±1 reach that band directly, and surviving row-0 points reach row 1. The exterior attaches at surviving w. All pins have degree four, so the star theorem applies, independently of any even-class proof.

For an odd family take K=(C_m square C_n) square K2, degree five. Add the same four-vertex path but connect its two endpoints to w=((2,2),1). Now K is odd (w degree seven), exterior degrees all two. Again both proper color totals are even, total B odd, K exceptional. Delete the star at v=((0,0),0): layer 1 minus one vertex is connected, and every surviving layer-0 vertex has its vertical counterpart. The attachment survives. All pins have degree five, so the star theorem applies. The sole exterior cut has size two, far below |K|; the previous A21 hub theorem fails, and the same-B graph is not a matching. These examples demonstrate the different hypothesis, not a claim that no other previous result covers them.

## 6. Reproduction and limits

[Python signed constructor](../sims/connected_reservoir21.py), NetworkX 3.x, seed 2104113. 9,000 random one-reservoir signed instances with arbitrary valid spin pins, exhaustive independent pin-cut test: 5,931 passed cut and exact assignment, 3,069 failed routing and cut (not asserted spin-infeasible). 14,000 generated two-reservoir candidates: after discarding disconnected graphs, 3,071 strict-cut passes all constructed exact assignments; 9,209 strict-cut failures not classified. 98 even/odd literal toroidal families, 49,882 edges, all actual modulo-eight comparisons checked. [Lean 4.36.0-rc2](../sims/ReservoirRouting21.lean) checks seven unbounded arithmetic lemmas: cut-equality saturation, nondegenerate integer quota parity, endpoint mismatch, signed toggle parity, opposite pair toggle, star slack and strict star slack. Only standard axioms printed, no sorryAx. The flow, trail splicing and graph cut/lift arguments are prose, not end-to-end formalized.

The new two-reservoir strict-cut argument is not a finite classification: cut submodularity forces a nondegenerate quota interval, then endpoint degree parity forces the connecting free trail. For three or more free components, choosing a mismatch across one partition forces a connector but does not automatically preserve all previously chosen connections. A simple obstruction to demanding connected R at fixed magnitudes is a single pin with k=4 and many two-edge bundles to free components: strict pin slack alone does not leave enough pairs to connect all free components. This is an obstruction to the routing method, not to the C8 palette. Next aim: exploit the component parity equations without requiring all free components connected, or reserve several connectors via a stronger cut/partition bound. No new original solution count or unconditional full companion closure.
