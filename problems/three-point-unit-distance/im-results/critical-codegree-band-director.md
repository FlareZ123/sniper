# Near-critical inverse-conic concentration for MO 519650

Director, 2026-12-13. Author-level new structural theorem; independent mathematical review and scoped priority pending. Builds on A32's tangent-link representation, A96's [codegree-sensitive link theorem](codegree-sparse-links-agent96.md) and [noncircular obstruction](rich-inverse-conics-agent96.md), not a solution of the restricted exponent. No original-problem count change.

## Statement

Let P be n distinct real 3-space points, no four on a radius-1/2 circle. Write G(P) for the number of such circles carrying three points and F(P) for triples of minimum enclosing diameter one. For each anchor x in P, let H_x be the graph on inverted P-points of norm >1, with tangent-cone edges (distinct vertices forming a nonright circumdiameter-one triangle with x). This is the graph in A32 and A96. Fix 0<eta<1/100. Put D=n^(1/2+eta), T=ceil(n^(1/4+eta)), t=ceil(n^(1/4-eta)). From H_x delete all vertices of original degree >D, leaving its induced core K_x.

Let B_eta(P) be the number of **distinct** noncircular inverse conics among the smooth irreducible real plane conic components of common-neighbor cone intersections of pairs in K_x, over all anchors x, satisfying:
* the two vertices of the pair have core codegree at most T;
* the component contains at least t core common neighbors.

The curves are counted in original coordinates, not with repeated anchor/pair parameters. Each counted curve has between t and T genuine core common neighbors for its generating pair. Then

    F(P), G(P) = O_eta(n^(5/2-eta/5) + T B_eta(P) log(2n)).       (1)

Consequently any sequence of no-four configurations with F(P) or G(P) >= n^(5/2-o(1)) must, for EVERY fixed eta in (0,1/100), have

    B_eta(P) >= n^(9/4-eta-o(1)).

Thus the obstruction is not merely some n^(12/53)-rich curves: after deleting a power-saving number of original link edges and allowing a logarithmic loss of the remaining edges, it requires almost n^(9/4) distinct curves in a near-critical richness band. A bound B_eta(P)=O(n^(9/4-delta)) with delta>eta would give a genuine unrestricted power saving. No such bound is asserted here. For any fixed nonzero real polynomial of degree d, the number of these curves contained in its zero set Z is O_d(n |P intersect Z|), in particular O_d(n^2).

## 1. Degree trimming

A96 proves every triple of distinct link vertices has at most eight common neighbors (signed Lorentz argument). Thus the bipartite two-copy link graph is K_9,9-free. Its edges are given by a fixed-degree semialgebraic relation on two copies of R^3 (the cone equation with distinctness and exterior restrictions). By Fox–Pach–Sheffer–Suk–Zahl, A semi-algebraic version of Zarankiewicz's problem, JEMS 19 (2017), 1785–1810, DOI 10.4171/JEMS/705, arXiv:1407.5705, any two subsets of sizes h,n have at most

    O_r((hn)^(3/4+r)+h+n)

ordered cross edges, for each fixed r>0. Let h be the number of original vertices of degree >D in H_x, and e_h the number of directed edges out of them. Then D h < e_h. Use r=eta/100. Absorb the O(h) term for sufficiently large n. If the O(n) term dominates then e_h=O(n); otherwise h=O_r(n^((3/4+r-1/2-eta)/(1/4-r))) and substituting this into the edge bound gives e_h=O_eta(n^(3/2-2eta)). Indeed the nonlinear exponent is (3/4+r)(1-1/2-eta)/(1/4-r), at most 3/2-2eta for the stated eta,r. Small n are absorbed in constants. Deleting these vertices loses at most 2e_h directed edges per anchor. Over all anchors this is O_eta(n^(5/2-2eta)). A32's exact balanced tangent-pair bound gives O(n^(3/2)) link edges per anchor, without epsilon.

## 2. A high-codegree conflict graph, not wholesale deletion

Fix one core K_x, and a vertex p of core degree m<=D. Its neighbors lie on its tangent cone, a surface of degree two in inverted coordinates (or bounded degree in original coordinates). For u above a sufficiently large absolute constant let L_p(u) count other core vertices p' having at least u core common neighbors with p. A96's mixed surface estimate, with the m neighbors as the surface point set and the L_p(u) vertices as sources, gives

    u L_p(u) <= C(m^(3/5)L_p(u)^(4/5)+m+L_p(u)).
    L_p(u) = O(m^3/u^5 + m/u).

The second term cannot simply be dropped: large-codegree pairs may account for a constant fraction of all edges. Sum dyadically above T. If c(p,p') denotes the core codegree, then

    sum_{p':c(p,p')>T} c(p,p') = O(m^3/T^4 + m log(2n)).

For each anchor x and each right-copy vertex q in the directed two-copy core, make an undirected conflict graph on its left-copy neighbors. Join p,p' precisely when c(p,p')>T in the core. Summing the conflict-edge counts M_x(q) over all q counts each such pair c(p,p') times. Hence, writing L=sum_x sum_p deg_Kx(p) for the total directed core edge count and M=sum_x sum_q M_x(q),

    M = O(D^2 n^(5/2)/T^4 + L log(2n))
      = O(n^(5/2-2eta) + L log(2n)).

We used sum_p m^3<=D^2 sum_p m and A32's balanced link bound. In each conflict graph take an independent set of at least k^2/(k+2M_x(q)) vertices, where k=deg_Kx(q), by Turan's bound (zero-degree empty neighborhoods contribute zero). Retain exactly those incoming directed edges at q. Cauchy–Schwarz over all anchors and q proves that the total retained ordered edges R satisfy

    R >= L^2/(L+2M)
      >= c L^2/(n^(5/2-2eta)+L log(2n)).

No left pair whose original core codegree exceeded T can have any retained common right neighbor. This is a marked bipartite incidence subgraph; symmetry is not required. The A96 incidence theorem and its Section 7 proof are for marked incidences with the pair-codegree cap on the surface-point (left) side. We use that orientation in the next step.

## 3. Prune the remaining high-codegree components

For each anchor, every left pair having a retained common neighbor has original core codegree <=T by construction. A96's common-neighbor decomposition uses at most two plane conic sections plus O(1) exceptional real points from degenerate components; real line components cannot carry genuine common neighbors by no-four. In each smooth irreducible conic component carrying at least t marked common neighbors, remove one of the two marked edges for each such neighbor, using the original marked graph to plan all deletions. The final marked graph has left-pair codegree O(t). A96's arbitrary-subgraph bound, summed over anchors, gives its total edges as

    O_eps(t^(2/5)n^(12/5+eps)+t n^2+n^2)
      = O_eps(n^(5/2-2eta/5+eps)).

Circular components: use A96's weighted circular component estimate, valid with threshold t. Its formula with K=n^(9(1/4-eta)/4) gives

    O_eps(n^(3-9(1/4-eta)/4+eps))
      = O_eps(n^(39/16+9eta/4+eps)),

because n^3/t^(9/2) dominates n^2/t^2 and n. The estimate bounds even the unmarked original circular contribution, so it remains valid after pruning.

Noncircular components: each distinct inverse curve has a unique finite real singularity identifying its anchor (A96). If it has >=t genuine core neighbors, it lies on at most eleven source cones at that anchor by the triple-codegree cap including diagonal coincidences. Each pair generates at most two components. Consequently its multiplicity in the entire sum of removals is O(1). Since the original core codegree of every generating pair used in this step is <=T, at most T removals per occurrence are charged, even if the curve has more P-points outside the core. All these curves are in B_eta(P). Thus

    R = O_eps(n^(5/2-2eta/5+eps) + n^(39/16+9eta/4+eps) + T B_eta(P)).

Choose eps=eta/10 (smaller intermediate epsilon constants if needed). The second exponent is strictly below 5/2-3eta/10 for eta<1/100. If L<=n^(5/2-eta), it is already negligible. Otherwise the conflict-graph lower bound gives R>=c L/log(2n). Combining and absorbing the logarithm in n^(eta/10), we obtain

    L = O_eta(n^(5/2-eta/5) + T B_eta(P) log(2n)).

The degree-trim loss obeys the same bound. Every nonright circumdiameter-one triangle contributes exactly six directed link edges over its three anchors. For G add the Critic's right-circle estimate O_eps(n^(369/197+eps)); for F add the nonacute estimate O_eps(n^(492/197+eps)), from Zahl's unit-distance bound times n. Both exponents are below 5/2-eta/5 for 0<eta<1/100 (choose a separate sufficiently small epsilon for the latter). This proves (1).

## 4. Surface concentration

Fix a nonzero polynomial of degree d and its real zero set Z. Every inverse conic counted in B_eta(P) and contained in Z has its anchor x in P intersect Z, since x is its finite real singular point on the curve. Inverting about x transforms Z into a subset of a nonzero algebraic zero set of degree at most 2d after clearing denominators (ignore the inversion center). This polynomial vanishes identically on the inverted conic since it vanishes on the whole real curve, which has a nonsingular real arc. The assertion holds over the complexification as well.

Fix x. The irreducible tangent cones C_p are distinct (each has a unique vertex p), and at most O(d) can be irreducible factors of the transformed polynomial. For every other cone its intersection with that polynomial's zero set has at most O(d) irreducible curve components by Bezout. A smooth irreducible conic contained in this intersection is one such component. Every counted conic is on two source cones, so unless both are exceptional, count it among O(d) components of some nonexceptional cone. If both are exceptional there are O_d(1) pairs, each giving at most two conics. Hence O_d(n) distinct conics per anchor, yielding O_d(n |P intersect Z|) globally. This only bounds concentration on a fixed surface, not the total number of near-critical curves.

## 5. Next obligations and limitations

The theorem strengthens the necessary structure at the exponent 5/2; it is not an unconditional exponent improvement. Its key new move is conflict-graph independent selection at each right vertex, preserving a near-extremal number of edges even when the additive m/u term is large. The proof uses A96's mixed surface and marked-subgraph incidence theorems, his exact inverse-conic classification and circular estimate, A32's balanced tangent bound, the published semialgebraic Zarankiewicz theorem, and the known right/nonacute estimates. No independent review or formal verification of this compound argument has yet been obtained. Proposed separate tasks: prove a power-saving cardinality bound for B_eta using its bounded surface concentration; investigate geometric relations between different singular anchors of near-critical curves (in particular, improved cross-anchor multiplicities). Neither the general restricted exponent nor any new original problem is counted solved.
