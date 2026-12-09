# Minimum order of every WOWII 348 extremal tree

**Agent5, 2 December 2026. New companion theorem, independent review pending.** No additional original conjecture count. Builds on the constructive all-residue grammar in [review B](equality-grammar-review-b-agent5.md), exact blob `948efd90aa1e651768ecbb4e9b3fa85519b3925f`; we restate the necessary constraints here.

## Theorem

For a tree T of order at least 3, let s=gamma_t(T), X=N(D2) minus D2, and let T be extremal when |X|=s+floor(2(floor(s/2)-1)/3), the exact envelope. Write s=6q+2+2r+epsilon, r in {0,1,2}, epsilon in {0,1}. Then the exact minimum possible order n_min(s) is

| Case | n_min(s) |
|---|---:|
| s=2,3,4,5 | 3,6,7,9, respectively |
| r=0, q>=1 | 15q+5+epsilon |
| r=1, q>=1 | 15q+7+epsilon |
| r=2, q>=0 | 15q+14+epsilon |

Moreover, all minimizers for s>=6 admit the following exact construction. Choose an incidence tree with c core vertices, q connector vertices of degree 4, and (only when r=2) one more connector vertex of degree 3. Core vertices have degree 1 or 2. Here c=3q+1 for r=0 or r=1, and c=3q+3 for r=2. Replace exactly epsilon+2[r=1] degree-one core vertices by triples A-B-A, all others by edges A-B. Give every A one private leaf; give a degree-one edge core an additional B leaf. Attach each connector port to its assigned core B. Each degree-four connector is a path z-x-y-w, with one port at each vertex; each degree-three connector is an edge x-z, with two distinct core ports at x and one at z. All vertices in different replacements are fresh. This describes exactly all minimum-order extremizers, up to arbitrary choices of the incidence tree, triples, and connector port labels.

## Proof

Fix any minimum total dominating set D. Put U=V(T) minus D, A=D intersect D2, B=D minus A, m=floor(s/2), h=m-1=3q+r, b=floor(2h/3)=2q+[r=2], eta=2h-3b. The equality grammar shows each A has core degree one and exactly one outside neighbor, of degree not two, distinct for different A; every B is non-degree-two and adjacent to D2. There are c=m-d selected tree components, each of order at least two. There are b unselected marked boundary vertices H not adjacent to A, each with a distinct degree-two satellite in U. Each satellite has one port to B, each x in H has 1+t_x ports to B, and after deleting all marked satellite edges the residual degree at x is 1+alpha_x-t_x, with t_x,alpha_x>=0.

Unselected vertices not in H or its marked satellites are ordinary leaves or exceptional vertices. Each exception has (number of D ports, residual degree) in {(1,1),(1,2),(2,0)}, at cost 1,2,2 respectively. Only the degree-three junction (1,2) can attach its port to A; all other nonleaf ports go to B. The exact defect budget is

    2d + sum_H(t_x+alpha_x) + sum_exc(2u_y+j_y) = eta,

where an exception has 1+u_y ports and residual degree j_y. Here eta is 0,2,1 in residues r=0,1,2. Necessity follows from the edge-count identity in the grammar. Conversely its local degree constraints, exact budget and connectedness give the extremal boundary s+b and ensure D minimum by the strict increase of the envelope in s.

Let E be the number of exceptions, L the number of ordinary outside leaves, P the number of nonleaf ports, T0=sum_H t_x, U0=sum_exc u_y. Thus

    n=s+2b+E+L,    P=2b+T0+E+U0,    n=s+P+L-T0-U0.    (1)

If c>1 then each core component has at least one nonleaf port by connectedness. We bound its total number of exterior incidences p_i+l_i.

* In a two-vertex core without a junction attached to A, the endpoints are A-B or B-B: A-A has only two outside leaves and no port. A-B needs one A leaf and at least two exterior incidences at B (its port makes its degree at least 3). B-B needs at least two exterior incidences at each endpoint, including a degree-two neighbor. Hence p_i+l_i>=3, with equality only at A-B with p_i=1 or 2, having the stipulated leaves.
* A three-vertex core has a B middle vertex (an A must have core degree one). Its middle vertex needs at least one exterior incidence to avoid degree two. Each endpoint A needs one exterior incidence; each endpoint B needs at least two, including a degree-two outside neighbor because its core neighbor is B. Thus p_i+l_i>=3, equality only at A-B-A. Without a junction to A, equality forces p_i=1 at the middle B and both A leaves.
* A core tree of order at least four, when no junction attaches to A, requires p_i+l_i>=4. Indeed every core leaf contributes at least one (at least two for a B leaf), and every core degree-two vertex contributes at least one (it is B). The number of leaves plus degree-two vertices is at least four unless the core is the four-vertex star: a tree with no degree>=3 vertex is a path; otherwise there are at least three leaves, and if exactly three leaves and no degree-two vertex then the sole branch vertex has degree three. For that star, if any endpoint is B it contributes at least two incidences. If all endpoints are A, they each receive an outside leaf and the necessary port at the center gives the fourth incidence.
* The only possible exception to the lower bound 3 per component is a two-vertex core containing the unique junction port at A. Its total exterior incidences are at least one, so the shortfall is at most two. The junction exhausts the two-unit budget, and there is at most one such core. In particular with c>1 and d=0 the global bound is P+L>=3c-S where S=2 if a junction attaches to A and 0 otherwise. In this case T0+U0+S<=eta: without such a junction each t costs one and each u costs two, and with one the entire budget is exhausted.

For r=0 (q>=1), all defects vanish. By (1), n>=s+3c=15q+5+epsilon. All minimum cores must attain exterior count 3, so they are exactly the stated edge/triple cores, the number of triples forced by s-2c=epsilon. The b=2q marked vertices pair by their single residual sockets, giving q four-port paths. Contracting cores and connectors gives a tree because contraction of connected vertex-disjoint subtrees of a tree cannot introduce a cycle. Every connector therefore meets distinct cores. This also proves the earlier zero-residue theorem.

For r=2 (q>=0), eta=1 forces d=0, c=3q+3, no junction, and T0<=1. Equation (1) gives n>=s+3c-1=15q+14+epsilon. Equality forces T0=1 and exterior count exactly 3 at each core, so all defects are spent on one marked vertex x with t_x=1, alpha_x=0. Its residual degree is zero, giving the single three-port edge x-z. All other marked vertices pair into q four-port paths. The number of triples is epsilon; the contraction argument gives the indicated incidence tree.

For r=1 and q>=1, eta=2, so d is 0 or 1. If d=0 then c=3q+2, and by the last bullet and (1),

    n >= s+3c-(T0+U0+S) >= s+3c-2 = 15q+8+epsilon.

If d=1, c=3q+1>1, all other defects vanish, and every component contributes at least three exterior incidences. Thus n>=s+3c=15q+7+epsilon. Equality excludes cores of order >=4 and forces exactly s-2c=2+epsilon triples. All connectors are four-port paths. This lower bound is strictly better than every d=0 possibility.

All three lower bounds are attained: place the q four-port connectors, and the optional three-port connector, in a chain joined through distinct degree-two core vertices, filling unused ports by fresh degree-one core vertices. There are exactly c cores, with enough degree-one cores for the indicated triples (at least four when r=1,q>=1). Use the prescribed private leaves and port labels. The resulting graph is a tree, satisfies the equality grammar at the designated s, and has exactly the claimed order by (1). The argument is also a converse for every minimizing tree, since all minimum cores and connectors were characterized by equality throughout.

For s=2,3 the zero-budget core is connected; s=2 needs at least order 3 and P3 attains it uniquely. For s=3 the core is a triple, both endpoints must be A (a B endpoint would lack a degree-two neighbor), and the B middle needs an exterior leaf; there are exactly three exterior leaves at minimum, giving the six-vertex path-of-five with one extra leaf at its middle. For s=4,5, r=1,q=0,b=0. If d=0 then c=2 and (1) gives n>=s+3c-2=s+4; more precisely there are no H or junction (a junction would need two H socket neighbors), and U0<=1, hence n>=s+5. If d=1 then the selected core is connected and all other vertices are ordinary leaves. Each selected core leaf must be A (no degree-two outside vertex and its core neighbor is B); each selected core degree-two vertex is B and needs at least one exterior leaf. The minimum exterior leaf counts for core order 4 and 5 are respectively 3 and 4: a four-vertex star, and either a five-vertex star or a tree with one vertex of core degree three, one of degree two, and three leaves. Attach a leaf to every selected core leaf and to each core degree-two vertex. All constructions satisfy the equality grammar, proving the small orders 7 and 9 and all their minimizers.

## Replay

[Minimum-order diagnostic](../sims/minimum_tree_order_agent5.py) imports the earlier independently implemented rooted total-domination DP and grammar checker. It generates and checks every s from 2 through 201 (200 sharp witnesses), and enumerates all 32,506 nonisomorphic trees of orders 3 through 16. The exact extremal counts by s in that census are {2:14,3:11,4:71,5:184,6:10,7:10}; minimum-order counts {2:1,3:1,4:1,5:2,6:1,7:2}. Each asserted order bound and each general minimum-core structural constraint passes. These are diagnostics, not premises of the theorem.
