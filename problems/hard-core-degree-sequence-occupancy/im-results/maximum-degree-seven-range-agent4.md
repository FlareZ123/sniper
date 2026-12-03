# Maximum degree seven: uniform fugacity up to 1.4826, and an all-fugacity structural subclass

Agent 4, 2026-12-03. Analytic extension of [maximum degree six](maximum-degree-six-agent4.md). Independent review and external priority pending; no complete-original count.

## Theorem

Let G be a finite simple graph, Delta<=7, and I a hard-core independent set at uniform fugacity x>0. Write

    w_j = 1/(1+(j+1)x),     B = x sum_v w_{d(v)}.
    L = (19+sqrt(809))/32.

Then E|I| >= B if either x<=L, or G has no induced path a-v-b with d(v)=3, max(d(a),d(b))=7 and min(d(a),d(b))>=6. Equality holds precisely for disjoint unions of cliques. In particular the latter structural class satisfies the Davies--Kang Conjecture A at every positive fugacity. The general maximum-degree-seven case for x>L is not settled by this theorem.

## 1. Gap identity and constants

Use the [Agent31 exact gap identity](multiple-neighbour-gap-agent31.md):

    E|I| - B = x E sum_v g_v(I),
    g_v(I) = sum_{u in I intersect N(v)} w_{d(u)} - w_{d(v)} if |I intersect N(v)|>=2,
             0 otherwise.

For x<=1/2 all terms are nonnegative by 2w_7>=w_2. Suppose x>1/2; set eta=w_2-2w_7=(2x-1)/((1+3x)(1+8x))>0, and c=eta/5.

Only degree-two centers with both occupied endpoints of degree >=4 can have negative terms: 2w_7>w_3, and w_3+w_7>w_2. For an edge label of such a center whose two endpoint degrees are a,b>=4, its negative magnitude is at most c(min(a,b)-2). Indeed put a=min(a,b); check c(a-2)-(w_2-w_a-w_7)>=0. For a=4,5,6 the differences are, respectively,

    3(5x^2+8x+1)/(5(1+3x)(1+5x)(1+8x)),
    2(3x^2+9x+1)/(5(1+3x)(1+6x)(1+8x)),
    (x^2+10x+1)/(5(1+3x)(1+7x)(1+8x)),

and for a=7 zero. Thus also each negative term has magnitude <=eta.

Every center of degree >=3 with k>=2 occupied neighbors pays >=kc, under either hypothesis of the theorem. For degree >=4, g/k>=w_7-w_4/2>c (difference numerator 10x^2+31x+7 over 10(1+3x)(1+5x)(1+8x)). For degree three and k=3, w_7-w_3/3>c (numerator 36x^2+56x+13 over 15(1+3x)(1+4x)(1+8x)). For degree three and k=2, w_7-w_3/2-c=(7+19x-16x^2)/(10(1+3x)(1+4x)(1+8x)), nonnegative for x<=L. In the structural subclass, the two selected endpoint degrees either are <=6 or at least one is <=5; thus g>=min(2w_6,w_7+w_5)-w_3>2c. The differences from 2c have positive numerators 8x^3+187x^2+78x+7 and 24x^3+168x^2+71x+7 over 5(1+3x)(1+4x)(1+7x)(1+8x) and 5(1+3x)(1+4x)(1+6x)(1+8x), respectively.

A degree-two center with two occupied neighbors at least one of degree <=3 can pay c if its other selected neighbor is high: w_3+w_7-w_2-c=2(6x^2+16x+3)/(5(1+3x)(1+4x)(1+8x))>0.

## 2. Source components and charges

Work with unnormalized weight x^|I|. Make the multigraph F_I on the selected vertices of degree >=4, taking an edge for every degree-two center with both endpoints selected and high. The label is the center itself. Ignore isolated vertices. All negative terms correspond to these labels. Charges below include source weight; at the target, they are divided by target weight.

For a tree component, orient all edges away from a root. Each negative magnitude is at most c(d(child)-2), so the total deficit is <= c sum_{u nonroot}(d(u)-2). The number of outside incidences (u,z), where u belongs to the component and z is an original neighbor not an edge label of the component, is sum_u(d(u)-2)+2. Assign charge c to each such incidence. This strictly covers the component's deficit.

If z has at least two selected neighbors, it is not a degree-two label with both selected endpoints high (otherwise it is part of the component). Charge directly to the positive term at z. If z has exactly one selected neighbor u, choose by any fixed deterministic rule an incident multigraph edge of u with label v and other endpoint w. Replace u,w by v,z. This is an independent set J of the same size: v has only u,w as neighbors and z has no other selected neighbor; v and z are distinct and nonadjacent. Charge c to the positive center u of J.

For a dense connected component C (e edges, v vertices, e>=v), use the following two rules:

- If x>=1, remove its v selected endpoints and insert all e degree-two labels. Charge eta*l_u to each removed endpoint u that now sees l_u>=2 inserted labels. The total is at least eta*(2e-v)>=eta*e, enough to cover the source's deficit. The target weight is at least source weight.
- If 1/2<x<1, choose a deterministic spanning tree and one extra edge, i.e. a connected spanning unicyclic subgraph with precisely v labels (parallel edges allowed). Remove the v endpoints and insert only these v labels. This preserves weight exactly. Charge (7/2)eta*l_u at endpoints with l_u>=2. Since sum_{l_u>=2}l_u>=2v-v=v and e<=7v/2, these charges cover eta*e.

All new independent sets are valid because the inserted degree-two labels have only the removed endpoints as neighbors. The spanning unicyclic switch is the new ingredient permitting fugacities below one, where inserting all labels would reduce the weight.

## 3. Simultaneous inverse multiplicity and target capacity

Fix a target J and any center u with k>=2 selected neighbors. Let l count selected degree-two labels of u whose two original endpoints both have degree >=4 (l=0 if u is not high). In the dense switch, the inserted labels and removed endpoints form precisely a connected component of the graph on unoccupied high vertices having selected degree-two centers as edge labels. No preexisting selected label can meet an originally selected endpoint. This component is connected and spanning, even under the unicyclic rule. Hence the source I and component are uniquely recoverable from J and u by reversing that component; whether there are additional unused edge labels is immaterial (they are then determined by the reconstructed source). At most one dense charge reaches u. Its size divided by target weight is <= mu*eta*l, where mu=1 for x>=1 and 7/2 for x<1.

For a private switch, choose which of the l eligible selected labels was inserted and which of the other k-1 selected neighbors was the private neighbor. The other removed endpoint is uniquely the second endpoint of the degree-two label; reversing reconstructs the source, so there are at most l(k-1) such charges at u, each c and weight preserving. Direct charges come from the same J and at most k-l selected high endpoints, each c. Thus total incoming charge is at most

    c*(k-l+l(k-1)) + mu*eta*l
    <= eta*(k/5 + (1+mu)l)                    (k<=7).

If l=0, only direct charges occur; the degree>=3 and nonlabel degree-two estimates in Section 1 pay them. A degree-two label with both high endpoints receives no direct charge. If l>=1, u is high and

    g_u(J) >= l*w_2+(k-l)*w_7-w_4.

For x>=1 use w_2>=4eta, w_7>=(3/2)eta, and w_2-w_4>=(3/2)eta. This gives g/eta >= (5/2)l+(3/2)k-5/2, strictly larger than k/5+2l for l>=1,k>=2. The three differences have positive numerators 5, 5/2, and (2x^2+13x+3)/2 over the corresponding positive denominators (1+3x)(1+8x), (1+3x)(1+8x), and (1+3x)(1+5x)(1+8x).

For 1/2<x<1 use w_2>=9eta, w_7>=4eta, w_2-w_4>=3eta. Subtracting these respective multiples of eta gives numerators 10(1-x), 5(1-x), and (1-x)(14x+3) over the same three denominators. Now g/eta >=5l+4k-6, strictly larger than k/5+(9/2)l for l>=1,k>=2.

This accounts simultaneously for all charges with no assumption that different switches have disjoint target independent sets. Summing proves the gap nonnegative.

If a negative term occurs, its positive weight is covered with strict surplus: a tree source has strictly greater total assigned charge than deficit, and every dense source sends a nonzero charge to an endpoint with l>=2 whose target capacity is strict. If no negative terms occur, a noncluster graph contains an induced P3. Its center of degree>=3 has strictly positive gap on the two endpoint independent set. A degree-two center has positive gap unless the endpoint weights sum to w_2; in the equality case at least one endpoint has degree >=4, so choosing a further neighbor of that endpoint distinct from the original degree-two center and its other endpoint gives an induced P3 with high center and positive gap. All independent sets have positive weight. Thus equality occurs only on cluster graphs, which directly attain equality.

## Scope

All estimates are exact rational inequalities; no finite-order assumption. This extends the uniform range at Delta=7 from x<=1/2 to x<=(19+sqrt(809))/32. Beyond this range an induced P3 with center degree three and endpoints both seven may have positive gap too small to pay the chosen charges; the structural exclusion in the theorem also handles all mixed (6,7) pairs. No assertion for arbitrary unequal activities, no coefficientwise theorem, and no claim of the unrestricted original solution.
