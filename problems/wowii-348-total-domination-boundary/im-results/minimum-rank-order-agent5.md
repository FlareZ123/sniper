# Exact minimum order of WOWII 348 extremizers at every cycle rank

**Agent5, 2 December 2026. New companion theorem, independent review pending.** No additional original conjecture count. Completes the minimum-order question for the all-rank exact envelope in [constructive grammar/review B](equality-grammar-review-b-agent5.md), exact blob `948efd90aa1e651768ecbb4e9b3fa85519b3925f`. The [tree minimum theorem](minimum-tree-order-agent5.md) is a specialization, with a more detailed classification of its minimizers.

## 1. Statement

Let G be a finite connected simple graph on at least 3 vertices, s=gamma_t(G)>=2, mu=|E|-|V|+1>=0, X=N(D2) minus D2. The exact maximum boundary at these parameters is s+b, where

    s=2m+epsilon, epsilon in {0,1},
    h=m-1+mu, b=floor(2h/3), eta=2h-3b in {0,1,2}.

Among graphs attaining this envelope, the exact minimum order is

    n_min(s,mu)=s+2b+M,

where

| eta | M |
|---|---|
| 0 | max(0, 3m-2b, s-b) |
| 1 | max(0, 3m-2b-1, 2m-b) |
| 2 | max(0, 3m-3-2b, 2m-1+epsilon-b, [b<s]) |

with exactly four exceptional parameter pairs:

    n_min(2,0)=3; n_min(2,1)=5; n_min(2,2)=6; n_min(3,1)=6.

Here [b<s] is 1 if b<s, otherwise 0. In particular at large enough rank the mandatory core and its b marked vertices and b satellites alone suffice, with no ordinary leaves or exceptional outside vertices. At mu=0 this gives the previously proved tree formula and its four small-order values.

## 2. Lower bound

Use the equality grammar of the earlier manuscript. For any extremizer, fix a minimum total dominating set D, A=D intersect D2, B=D minus A. Its induced core has c=m-d components, rank rho, and no isolated vertices. Every A has core degree one, exactly one distinct exterior neighbor, and that neighbor is not degree two. Every B is not degree two and has a degree-two neighbor.

The unselected marked boundary set H has b vertices, with b distinct degree-two satellites, each having one D port. H vertex x has 1+t_x D ports and residual degree 1+alpha_x-t_x after removing its satellite edge. All these ports attach to B. The remaining outside vertices are ordinary leaves or exceptions of type (D ports,residual degree) equal to (1,1),(1,2),(2,0), costing 1,2,2. Only (1,2), a degree-three junction, can attach its port to A. The exact defect budget is

    2d+2rho+sum_H(t_x+alpha_x)+sum_exc(2u_y+j_y)=eta,

where an exceptional vertex has 1+u_y D ports and j_y residual degree. Write E for the number of exceptions, L for ordinary outside leaves, P for all nonleaf ports, T=sum_H t_x, U=sum_exc u_y. Thus n=s+2b+E+L and P=2b+T+E+U. We seek the minimum M=E+L.

Always M>=0 and, if b<s, M>=1: with no exceptions or ordinary leaves, A would be empty (H and satellites cannot attach to it); every selected B would require a distinct satellite port, so b>=s.

**Case d=rho=0.** The core consists of m edge components, or m-1 edges and a triple if epsilon=1. Exclude initially h=0, handled below. Every core receives a nonleaf port, since the graph is connected and there is a nonleaf outside vertex. All core components are trees. Without a junction attached to A, an edge component is A-B or B-B; a triple is A-B-A, A-B-B, or B-B-B. A-B needs one A leaf and two external incidences at B; B-B needs four exterior incidences at its B vertices; the three triple types need respectively two, one, zero A leaves and respectively one, three, five exterior incidences at their B vertices. The demands follow from the core degree and the fact that B is not degree two, and a B endpoint not adjacent to A must receive a satellite or other degree-two port. The same list remains exhaustive with a junction to A, except that an A-A edge or an A-B edge whose B stays a leaf is possible. Account for these two exceptional edges by allowing at most two fewer incidences than the ordinary edge demand, as follows.

Put a=|A|=m+epsilon-y in the ordinary types, y>=0, and let R=2m-epsilon+2y be the baseline exterior incidence demand at B. If no junction attaches to A, L>=a+max(0,R-P), giving

    M>=a+max(0,R-2b-eta),                                      (1)

because T+U<=eta and E cancels in the port count. If a junction attaches to A it uses the whole two-unit budget, E=1, T=U=0, P=2b+1. Only one A lacks its ordinary leaf. If its core is an A-B edge with B a leaf, then B's exterior demand is reduced by two, but the junction's port to A also removes one available B port; hence M>=a+max(0,R-2b-2), still (1). If its core is an A-A edge, use the same formula with y=-1 contribution from that edge: the baseline B demand is zero rather than two, and a is larger by one. Its exterior count is 2 rather than 3, but the unique junction uses one port and one exception. In that case the other cores all have ordinary types, so total exterior incidences P+L>=3m-1; thus M>=3m-1-(2b+1)+1=3m-2b-1, stronger than the eta=2 sparse bound below. Also the A-A edge has two A endpoints (one with the junction and one with a leaf), no B demand. Thus the general a,R relation R=2m-epsilon+2y holds even here (with y possibly -1), and (1) follows directly since the A-port reduces available B ports by one, without any further demand reduction. In particular its medium bound is unchanged. For all other junction cases (1) also holds since no B incidence demand decreases.

Except for that A-A edge case, a+R=3m+y>=3m, and 2a+R=4m+epsilon. Hence (1) gives

    M>=3m-2b-eta,
    M>=ceil((4m+epsilon-2b-eta)/2).                            (2)

The A-A junction edge was separately shown to satisfy both. These are precisely the two nonzero linear terms in the eta=0 and eta=1 formulas; for eta=2 they give an even stronger sparse bound than claimed.

**Case d=1.** Only eta=2, rho=0 and all other defects zero are possible. Here c=m-1>=1, E=T=U=0, P=2b, all A have ordinary leaves. Every B has degree at least three: an edge core must receive a B port; in larger cores a B leaf cannot be adjacent to an A (which has core degree one), so requires an exterior degree-two neighbor and hence degree at least three. Summing 3 minus core degree over B yields the lower bound on B exterior demand

    R >= 3(s-a) - (2(s-c)-a) = s+2c-2a.

Since L>=a and L>=a+R-P, we get L>=ceil((s+2c-2b)/2)=2m-1+epsilon-b. Also every core component requires at least three exterior incidences: an edge core needs the port and its associated leaves or B incidences; in any tree core of order at least 3, each core leaf and each core degree-two vertex needs at least one exterior incidence, and there are at least three such vertices in total. If c=1 then s>=4, so the latter argument covers even b=0. Summing gives L>=3c-P=3m-3-2b. This proves all required lower bounds in this case.

**Case rho=1.** Only eta=2,d=0 and odd s are possible, since a cycle needs at least three core vertices. The core consists of a triangle and m-1 edge components. Every triangle vertex has core degree two, is B, and needs at least one exterior incidence, including a degree-two neighbor. Therefore b>=3 and no core lacks a nonleaf port. With x B-B edges, a=m-1-x, the B exterior demand is at least R=2m+1+2x. So L>=a+max(0,R-2b), implying L>=3m-2b and L>=ceil((4m-1-2b)/2)=2m-b. These imply the asserted eta=2 bounds.

**Small exceptions.** If h=0, s=2 or 3 and mu=0: P3 attains order 3 for s=2; for s=3 the triple core is A-B-A with two A leaves and one B leaf, attaining and requiring order 6. If (s,mu)=(2,2) then b=1, eta=1. With E=0 the only feasible socket defect is t=1 at the sole H (a residual degree-two H cannot connect to itself); its two D ports must be distinct B vertices, but one satellite cannot supply both B degree-two neighbors. With E=1,L=0 both core endpoints are B and need two exterior incidences each, while there are only three ports. Thus M>=2; attain with one A-B edge, leaf at A, and H with two degree-two satellites all three having ports to B. If eta=2,b=0,m=1 (mu=1), d=1 is impossible, rho=1 triangle cannot have degree-two neighbors. The only possible exceptional sets are one degree-two bridge with two distinct B ports, or two degree-two bridge-halves joined together. For s=2 the first forces two B leaves, the second at least one A or B leaf, giving M>=3. For s=3, at least one A is needed (two degree-two ports cannot supply all three B); one bridge requires two B and thus one A, one further B leaf, so M>=3. Two halves already cost two outside vertices and at least one leaf. Attain for s=2 by an A-B edge, leaf at A and fresh triangle at B. Attain for s=3 by an A-B-B triple, leaf at A, leaf at the endpoint B, and degree-two bridge across the two B. These are exactly the exceptional values.

## 3. Sharp constructions: exterior incidence allocation

Except for the small cases just constructed, use tree cores, all of whose components are paths. Ordinary leaves at A are mandatory, and each B vertex v has required exterior incidence count r_v=3-deg_core(v)>=1. Each B without a core A neighbor needs one satellite port; call this a mandatory satellite. Satisfying these local conditions gives every B degree>=3 and a degree-two neighbor.

Use k special three-port connectors (H-satellite edge, with two distinct D ports at H) and (b-k)/2 regular four-port connectors (path satellite-H-H-satellite, with one D port at each vertex). Every connector has both H-color and satellite-color ports; there are b satellite ports, b+k H ports, P=2b+k total ports. There are no exceptions. We choose k=eta for eta=0,1; k=0 for eta=2,d=1; k=2 for eta=2,m=1,b>=2. The only nonzero socket defects are the k special H vertices with t=1. Let a count A and R=sum_B r_v. In the constructions below there are enough satellite ports for all mandatory satellites and P>=c. If P<R, all components are A-B edges or A-B-A triples (one B each, no mandatory satellite), so allocate at least one port per core, up to each B demand, and fill the remaining R-P demand with ordinary B leaves. If P>=R, allocate each B its demand in ports and distribute surplus ports arbitrarily. The resulting number of ordinary leaves is a+max(0,R-P). Every core receives a port.

### eta=0,1

Take c=m, m-epsilon edge cores and epsilon triples. Begin with all A-B edges and A-B-A triples, and flip y of their A endpoints to B. If b>=s, flip all A. Otherwise set

    y=max(0,b-m+floor((eta+epsilon)/2)).

Choose any triple's first flip before edge flips (and its second flip if needed). Then

    a=m+epsilon-y, R=2m-epsilon+2y.

The number of mandatory satellites is 2y for even s, and 2y-1 for odd s and y>0 (0 when y=0). To see the latter, each triple's first flip needs just one new satellite, its second two, and each edge flip two. This number is <=b for the selected y: when b<s, even s uses y<=b-m, odd s uses y<=b-m+1, with b<=2m-1 for eta=1 (b odd) and b<=2m for eta=0. When b>=s, all s B require satellites, which are available. Also P>=c: for eta=0, h=3q, b=2q, m<=3q+1, P=4q>=m when q>=1; for eta=1, h=3q+2, P=4q+3>=m. The h=0 cases were handled above.

Substitution gives a+max(0,R-P) exactly the maximum in the respective eta=0 or eta=1 row. In the saturated regime b>=s it is zero. For eta=1 the single special H needs two distinct B port endpoints. After reserving all mandatory satellites there is a free port at some B in each core: every A-B edge, B-B edge, or triple has a B with positive incidence demand in excess of its mandatory satellite need. If there are at least two cores choose such a B in two distinct cores. In a sparse allocation there are no mandatory satellites and each core receives a port, so the same is true. If there is one core, s=2,b=1 was excluded; for s=2,b>=3 both B have free ports; for s=3 the chosen flips ensure at least two B with free ports (the middle and B endpoint if one A, or two endpoints if all B). Reserve the special H's pair before distributing the remaining satellite/H ports. This achieves the required distinctness without reducing available satellite slots.

### eta=2 with m>=2

Take d=1, c=m-1, k=0. When m>=3+epsilon, there are enough cores to use t=2+epsilon triples and c-t edges. Begin with all A endpoints as before, and flip all if b>=s; otherwise flip

    y=min(m+epsilon, max(0,b-m+2)).

This cap leaves at least one A since the initial A count is m+1+epsilon. Choose the first flip in each of the t triples before all other flips. Now a=m+1+epsilon-y, R=2m-4-epsilon+2y, and mandatory satellite count 2y-min(y,t), at most b. Indeed if b<s and y<=t then y<=b; if y>t and b<=2m-2 then 2y-t<=2b-2m+2-epsilon<=b. The only further b<s case is odd s, b=2m, where the cap gives y=m+1 and 2y-t=2m-1<=b. If b>=s all B need exactly s satellites. We have b=2q, h=3q+1, c<=3q+1<=4q=P for q>=1. The leaf count a+max(0,R-P) is precisely the eta=2 row: if y=0 and R>P it equals 3m-3-2b; in the intermediate range it is 2m-1+epsilon-b, with the cap enforcing the extra unit when b<s and that linear term is zero; if b>=s it is zero.

The only missing small core shapes are as follows. If b=0, m=2 and mu=0: use a selected star of order s=4 or 5, with a leaf at each selected endpoint. This gives L=3 or 4. For b>0:
* s=4: one path on 4 selected vertices, with 1 A endpoint for b=2, none for b>=4.
* s=5: one path on 5 selected vertices, with 2,1,0 A endpoints for b=2,4,>=6.
* s=7: two selected paths of orders 4 and 3. Their A endpoint counts are (2,2),(2,0),(1,0),(0,0) for b=2,4,6,>=8.

In each case P>=R, each core B is supplied, and the number of mandatory satellites is <=b. The displayed A counts give exactly the claimed M (respectively 1/0, 2/1/0, 4/2/1/0). This covers all eta=2,m>=2 parameters.

### eta=2 with m=1, b>=2

Take d=rho=0,k=2. For s=2 use a B-B edge; give each special H one port at each B, and give both B a satellite port. For s=3,b=2 take an A-B-B triple with its A leaf; both special H again port to both B, and the B endpoint receives a satellite port. For s=3,b>=4 use B-B-B triple, both special H port to the two endpoints, and each B receives a satellite port. All remaining ports may attach to any B. These satisfy the demands, and the number of leaves is zero except for s=3,b=2 when it is one, exactly the formula.

## 4. Connectedness by colored port switches

It remains to ensure connectedness without changing any local counts. Start with any assignment of the b satellite ports and b+k H ports to the allocated B slots, including the reserved distinct port pair(s) at special H vertices. Contract each core component and each connector block to one vertex of a bipartite incidence multigraph I (parallel incidence edges allowed). There are c core vertices, g=(b+k)/2 connector vertices, P=2b+k edges. No vertex is isolated, and

    P-c-g+1 = (3b+k)/2-c+1 = mu >= 0.

The equality uses the stated choices of c,k and 2h=3b+eta. If I is disconnected, some component contains a cycle (including a length-two parallel-edge cycle), because otherwise P<=c+g-2. Take an incidence edge on that cycle, color Z or H. Another component contains a connector and hence an incidence edge of the same color. Swap the selected B endpoints of these two actual ports. The first edge is nonbridge; if the second edge is a bridge, its two resulting pieces are both reconnected to the first component by the swapped edges. Thus the component count decreases by one. Selected exterior counts and color counts are unchanged. No duplicated original graph edge arises: every port belongs to a distinct unselected vertex except a special H's two ports; if one of its ports is switched, its new B endpoint was in a different component from the other port's endpoint, hence is distinct. Iterate to connectedness.

All original graph edges are simple, selected core is a total dominating set of size s, A and B have their required degrees/boundary neighbors, and the exact equality budget is spent by the stated core defect or special H ports. Counting edges (or contracting the connected cores and connectors) gives cycle rank mu. The boundary consists of all B, the a private A leaves, and b H, exactly s+b. The established envelope is strictly increasing in s for fixed mu, so no smaller total dominating set can exist. The construction therefore attains the claimed minimum for every s,mu. This completes the proof.

## 5. Diagnostic

[Python replay](../sims/minimum_rank_order_agent5.py) implements the explicit core choices, color quotas and cycle-edge switching algorithm, uses seed 3815 for port assignment, and checks all 994 connected atlas graphs of order at least 3 (60 extremizers, 13 minimum-order instances), with exact brute-force gamma_t. It then constructs and checks every pair 2<=s<=80, 0<=mu<=80 (6,399 sharp witnesses; 317 component-merging switches in 238 instances), independently checking total domination, degree-two boundary, cycle rank, simplicity, grammar, exact order, brute force at order <=13 and rooted-tree DP at rank zero. All PASS. The analytic proof does not rely on any census. New companion only; independent review pending.
