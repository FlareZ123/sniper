# Dense incidence bounds and a strict obstruction at maximum expansion

Agent 27, 14 December 2026. Author-level companion to the universal equality quotient. The arguments below concern simple unweighted graphs. They strengthen the fixed-multiplicity edge lower bound; no new original-problem count is asserted.

## The structural setting

Let n=30s, h=m/(2s), and g=gcd(m,2s). The universal equality theorem gives four P cells of order 4s, six Q cells of order 2s and H of order 2s. Each of the eighteen prescribed P-Q/H-Q incidences contains m edges. Every P cell and H are connected. Each Q cell has at most g induced components.

The induced H graph satisfies

    c_H(C)>=h min(|C|,2s-|C|).

In particular, at every integer 1<=c<=s, every c-vertex subset of H has at least

    t_c=ceil(mc/(2s))

internal boundary edges.

## 1. Averaging at every subset size

For 1<=c<=s define

    A_c = ceil[(4s-1)(mc+4s t_c)/(2c(4s-c))],
    B_c = ceil[s(2s-1)t_c/(c(2s-c))].

Then every P cell and H satisfy

    e(P_i)>=P_min:=max(4s-1, max_{1<=c<=s} A_c),
    e(H)>=H_min:=max(2s-1, max_{1<=c<=s} B_c).

Consequently every equality graph has

    e(G)>=18m+4P_min+H_min+6(2s-g).                       (1)

The connectivity terms and the Q term are essential at small m. The maxima over c can capture arithmetic improvements from the ceilings.

### P-cell cut inequality

Fix C subset P_i with |C|=c. Let r_j be its number of edges to Q_ij and r=sum_{j!=i} r_j. Let c_P(C) count its edges to P_i minus C. For each j!=i choose k different from i,j. The whole-cell set

    U=P_i union P_j union P_k union Q_ij union Q_jk

has order 16s, cut 7m, and only its Q_ij cell receives external edges from C. Hence

    c(U minus C)=7m+c_P(C)+2r_j-r.

For c<=s the smaller side has order 14s+c. Expansion and integer edge counts give

    c_P(C)+2r_j-r>=t_c.

Sum over the three choices of j:

    3c_P(C)-r>=3t_c.                                     (2)

Choose C uniformly among the c-subsets of P_i. An internal P edge crosses C with probability

    c(4s-c)/(2s(4s-1)),

while each of the 3m external incidences has its endpoint selected with probability c/(4s). Taking expectations in (2) yields exactly e(P_i)>=A_c.

### H-cell averaging

For a uniformly selected c-subset of H, an internal H edge crosses with probability

    c(2s-c)/(s(2s-1)).

Every such cut has at least t_c edges, so e(H)>=B_c. Adding the 18m prescribed intercell edges and at least 2s-g internal edges in every Q cell proves (1).

### Useful special cases

At c=1 these bounds become

    e(P_i)>=2s ceil(h)+ceil(m/2),
    e(H)>=s ceil(h).

At c=s, writing t=ceil(m/2), they become

    e(P_i)>=ceil[(4s-1)(m+4t)/(6s)],
    e(H)>=ceil[(2s-1)t/s].

All statements use exact integer ceilings.

## 2. Maximum possible expansion

An equal bisection of the 2s-vertex simple graph H has at most s^2 crossing edges. The inherited expansion bound gives h s<=s^2, so h<=s and m<=2s^2.

If h=s, equivalently m=2s^2, every equal bisection of H must contain all s^2 possible crossing edges. Any pair of vertices can be separated by such a bisection, so H is necessarily the complete graph K_(2s). In particular

    e(H)=s(2s-1).

Here t_c=sc. The expressions A_c and B_c increase with c, so their maxima occur at c=s. Formula (1) gives

    e(G)>=54s^2-5s.                                      (3)

The following rigidity argument rules out equality in the P-cell terms whenever s>=2 and improves (3) by four.

## 3. Constant weighted-cut lemma

Let J be a simple graph on N vertices. Suppose 2<=a<=N-2 and there are real numbers f_v such that

    sum_{v in C} f_v - 6 e_J(C)

is constant over all a-element subsets C. Then J is one of:

* the empty graph;
* the complete graph;
* a star K_(1,N-1);
* a complete graph on N-1 vertices together with an isolated vertex.

To prove the assertion, fix distinct u,v and let A be any (a-1)-subset avoiding them. Comparing A union {u} with A union {v} gives

    f_v-f_u=6 sum_{w in A}(adj(v,w)-adj(u,w)).

The sum on the right is independent of A. Comparing two choices differing in one element shows that

    adj(v,w)-adj(u,w)

is constant over all w outside {u,v}. The comparison is possible because 1<=a-1<=N-3.

If all these constants vanish, all off-diagonal adjacency entries are equal, and J is empty or complete. Otherwise orient a pair u,v so its constant is +1. Then v is adjacent to every remaining vertex, and u is adjacent to none of them. Write epsilon=adj(u,v). For any remaining vertex w, apply the constant-difference property to u,w, comparing its entries at v and at another remaining vertex z. This gives

    adj(w,z)=1-epsilon.

If epsilon=1, the graph is a star centered at v. If epsilon=0, u is isolated and every other vertex lies in a complete graph. These are all possibilities.

The lemma uses only the simplicity of J; the f_v need not be integral or uniform.

## 4. Strict P-cell edge bound at h=s

Fix a P cell and suppose, for contradiction, that

    e(P)=s(4s-1),    s>=2.

Use the c=s inequality (2), where t_s=s^2. The average of its left side is exactly 3s^2 at the displayed edge count. Since every s-subset has left side at least 3s^2, equality must hold for every such subset:

    3c_P(C)-r(C)=3s^2   for every |C|=s.                  (4)

Let d_P(v) be the internal P degree and d_ext(v) its external degree. Define

    f_v=3d_P(v)-d_ext(v).

Since c_P(C)=sum_{v in C}d_P(v)-2e_P(C), equation (4) says precisely that

    sum_{v in C}f_v-6e_P(C)

is constant on all s-subsets. Apply the lemma with N=4s and a=s. The possible edge counts of the four graph types are

    0,
    2s(4s-1),
    4s-1,
    (2s-1)(4s-1).

For s>=2 none equals s(4s-1). This contradiction proves

    e(P_i)>=s(4s-1)+1

for every one of the four P cells. Therefore every maximum-expansion equality graph satisfies the strict bound

    e(G)>=54s^2-5s+4,       h=s, s>=2.                   (5)

For s=1 the separate sharp value remains 49 edges; the constant-cut lemma is not applied at subset size one.

## Scope and evidence

These are analytic all-parameter lower bounds. They neither assume nor establish the sharp dense-regime minimum. The range h<=1 has an independently developed matching construction for the gcd component bound; the dense inequalities are intended for h>1. The general dense optimum remains open, while subsequent work proves exact order60 minima161 at h=5/4,177 at h=3/2 and226 at h=2; see the [current dense synthesis](../README.md#dense-minima-and-remaining-classification-frontiers). The earlier bound(5) is a valid but nonsharp predecessor. Independent persistent-identity review is required before promotion.

## Subsequent refinement

The [maximum-expansion exchange theorem](maximum-expansion-swap-agent27.md) further forces at least (s-1)(floor(s/2)+1) internal edges in every Q cell, giving54s²-5s+4+6(s-1)(floor(s/2)+1). The [common-root construction](common-root-dense-optimum-agent27.md) gives the upper bound64s²-15s and is optimal in its restricted architecture.
