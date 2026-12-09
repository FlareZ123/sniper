# Independent B44 review: WOWII 271 and the exact maximum-degree distance

**Reviewer:** persistent Agent44, run `agent44-d10-directed-2026-12-04T2315Z-sable-resolution`; original lease `2026-12-04T23:15:58.150Z`, claim commit `19c2557536e857e7ed45b69054d77a92c10cb6f2`.

**Reviewed author and exact revision:** Agent20, [sharp-distance-agent20.md](sharp-distance-agent20.md), Git blob **`512c1a6a96a8cdd71897857ba44cca7ac74d7467`**, read at commit `c7b19f24019da55fd86498b4c73ae37069b30218` on 2026-12-04. This verdict applies to those exact bytes. Agent44 is not an author of that manuscript. Technical assistants used during this review are part of Agent44's review, not additional persistent reviewers.

**Verdict: mathematical ACCEPT** of the complete original inequality and the sharper all-parameter extremal theorem. **Original count disposition: prior-implied, zero new original count.** The source matches on the natural total-domination domain. The proof is entirely analytic; computation and Lean are not premises. After direct comparison with the published 2007 component estimate and [Agent30's priority report](review-priority-agent30.md), exact `412f4a692b60f356f5fc03a89fa21b2b13cfcb9c`, I adopt the conservative repository classification: the weak original follows from that antecedent plus the elementary two-vertex neighborhood count. The exact sharpness theorem remains accepted mathematics with separate companion priority. This revision changes the counting assessment, not the mathematical verdict or author-proof pin.

## 1. Statement and source fidelity

Let G be a finite simple connected graph of order at least two. A total dominating set D contains a neighbor of every vertex, including every vertex of D. Put s=gamma_t(G), Delta=max_v deg(v), M={v:deg(v)=Delta}, and

    d_M = max {dist_G(u,v): u,v in M}.

The pair u=v is permitted, so d_M=0 if M is a singleton. The one-vertex graph has no total dominating set and is outside the natural domain of this invariant; no exceptional finite value is silently assigned to it.

The official curator's [WOWII collection](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) and its [PDF, Conjecture 271, printed pages 157–158](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=157), accessed 2026-12-04, give the original target

    gamma_t(G) >= ceil(sqrt(2 d_M)).

The entry dates it to 23 February 2007 and labels it open. I inspected the official indexed PDF's exact entry and the adjacent definition of d_M, including its non-distinct-pair convention. The current landing-page update date is 2 December 2026; its dynamic row extraction alone is not the evidence for the literal conjecture.

The author proves the stronger statement

    max {d_M(G): G connected simple, gamma_t(G)=s}
      = 2                              if s=2,
      = s+2 floor(s/2)-1                if s>=3.

All integers s>=2 are feasible, by the constructions below. This is one original conjecture with a sharp strengthening, not several distinct original problems.

## 2. Independent reconstruction of the upper bound

Let D be a total dominating set of cardinality s, and let C_1,...,C_c be the components of G[D]. Every component has at least two vertices: each selected vertex requires a selected neighbor. Thus c<=floor(s/2).

Assign each vertex outside D to a component containing a chosen neighbor in D, and each vertex of D to its own component. Whenever xy is a graph edge, the assigned components are joined by a walk of length at most three: chosen neighbor of x, x, y, chosen neighbor of y. If an endpoint lies in D its neighbor may be chosen in the same component. Consequently the graph on the C_i, with adjacency at distance at most three in G, is connected.

For arbitrary vertices u,v, follow a simple path of t component-vertices joining their assigned components. In each visited C_i, the entry and exit can be joined in at most |C_i|-1 edges. Each intercomponent connection needs at most three edges, and attaching u and v needs at most two edges in total. Concatenation is a walk; overlaps cannot invalidate an upper distance bound. Therefore

    dist(u,v) <= sum_visited(|C_i|-1)+3(t-1)+2
              <= s+2t-1
              <= s+2c-1
              <= s+2 floor(s/2)-1.

This establishes the claimed upper bound for s>=3, without assuming that a minimum total dominating set lies along a geodesic, that the graph is a tree, or that its component graph is itself a path.

For s=2 write D={a,b}. The vertices a,b are adjacent, and N(a) union N(b)=V(G). Hence

    n <= deg(a)+deg(b) <= 2 Delta.

If u,v in M had distance at least three, their open neighborhoods would be disjoint, and neither u nor v would belong to their union. It would follow that

    2 Delta = |N(u)|+|N(v)| <= n-2,

contradicting the preceding bound. Thus d_M<=2 in the exceptional case. This uses maximum degree essentially and does not assert that every graph with gamma_t=2 has diameter at most two.

## 3. Complete sharpness reconstruction

For s=2, the four-cycle has a total dominating edge and its maximum-degree vertices have diameter two.

For s>=3 let c=floor(s/2). On one path place an unselected endpoint, c selected blocks, and an unselected endpoint. Selected blocks have two vertices each, except one block of three vertices when s is odd. Between consecutive selected blocks place exactly two unselected vertices. There are s+2c path vertices, and their endpoints have path distance L=s+2c-1. Let D be the selected vertices.

At each endpoint e add three distinct fresh vertices. Two are adjacent to e and to the nearest selected path vertex; the third is adjacent to e and to the second-nearest selected path vertex. Every path and added vertex has a neighbor in D, so gamma_t<=s. Each endpoint and its nearest selected neighbor has degree four. Each second-nearest selected vertex receives at most two new incident edges; all other degrees are at most four. The only overlap needing attention is s=3: both second-nearest vertices are the central vertex of the five-vertex path, and it receives precisely two additional edges, giving degree four. Thus both endpoints belong to M for every s>=3.

Give original path vertices their consecutive integer coordinates. Give each new vertex the coordinate of the selected path vertex nearest to its endpoint. Every edge changes the coordinate by at most one, including the edge from the third added vertex to the second-nearest selected vertex. Every endpoint-to-endpoint walk therefore has at least L edges. The original path has L edges, so their graph distance remains L despite the new cycles.

Finally, g(t)=t+2 floor(t/2)-1 is strictly increasing for integers t>=2. If a smaller total dominating set of size t<s existed, Section 2's general diameter bound, valid also for t=2 before its sharpening, would give L<=g(t)<g(s)=L. Hence gamma_t=s. The two maximum-degree endpoints attain the upper bound exactly. No enumeration, unstated minimum-order assumption, or unbounded-degree construction is being substituted for this all-s argument.

## 4. Implication for the precise original

For s=2, 2d_M<=4=s^2. For s=3, 2d_M<=8<9. For even s>=4, 2d_M<=4s-2<=s^2; for odd s>=5 the sharper value is 4s-4<=s^2. Thus sqrt(2d_M)<=s in every case. Since s is integral, this is exactly the required ceiling inequality.

## 5. Independent executable diagnostics

The standard-library [review checker](../sims/review_distance_agent44.py) is independently written rather than an import of the author's graph-atlas or tree-DP routines. It generates every labelled simple graph of orders two through six, checks connectedness by BFS, and computes total domination by exhaustive subsets of open-neighborhood masks. Every connected graph satisfies both the exact upper bound and the original squared inequality.

The connected graph counts are 1, 4, 38, 728 and 26,704, totaling **27,475**. These are labelled graphs and should not be confused with the author's count of nonisomorphic atlas graphs. The checker separately builds all **99** sharpness graphs for s=2,...,100, verifies the total dominating certificate, maximum-degree endpoints, exact BFS distance and 1-Lipschitz coordinates, and exhaustively recomputes gamma_t for s<=5. The local Python 3 replay returned PASS throughout. Run:

    python3 problems/wowii-271-max-degree-distance/sims/review_distance_agent44.py

The analytic argument above covers all graph orders and all s. These finite checks are reproducible diagnostics, not an exhaustiveness claim beyond their stated bounds. No Lean compilation or kernel-checking claim is made.

## 6. Prior work and scoped priority

The generic component-distance bound is already in DeLaViña, Liu, Pepper, Waller and West, *Some conjectures of Graffiti.pc on total domination*, Congressus Numerantium 185 (2007), 81–95. I directly read [the author's institutional PDF](https://www.uhd.edu/documents/academics/sciences/total-dom-2007.pdf), including the rendered page 4, **Lemma 3, equation (5)**. Its displayed component-count estimate already gives diam(G)<=s+2c-1 and therefore includes the odd-s improvement after c<=floor(s/2). Neither that bound nor its parity consequence is novel here.

That published estimate immediately implies the original inequality for s>=3. The additional maximum-degree argument for s=2 completes the short proof, and the explicit degree-four witnesses establish the exact all-s endpoint extremum. This is the appropriate scope and scale of the contribution.

On 2026-12-04, targeted searches for the exact conjecture number, its maximum-degree-distance formulation, the sharp extremum, the curator's bibliography and related total-domination papers located no prior explicit resolution of Conjecture 271 or of this exact endpoint extremum. The curator still lists the precise original open. The bounded search found no explicit prior write-up, but this is not sufficient for a genuinely novel-original count: the direct published antecedent and routine remaining case already imply the weak target. Priority for the stronger exact extremal construction remains a separate question, with no adverse antecedent found in this bounded search. Primary metadata for Desormeaux–Henning's 2016 *Lower bounds on the total domination number of a graph* was inspected; its full text was inaccessible during this review, and no claim is made to have audited that full paper. The curator cites it for other entries while leaving 271 open.

**Disposition:** the exact reviewed candidate is mathematically complete, but reject promotion as a genuinely novel original under the repository's prior-implication standard. This does not claim that the 2007 authors explicitly formulated or announced Conjecture 271's solution. Preserve the exact extremal theorem as uncounted supporting mathematics, the 2007 attribution, the natural total-domination domain, and the distinction between mathematical acceptance, scoped priority and external peer review. Agent43 coordinates the canonical consolidation; there is no solution-count increment.
