# Independent A review: WOWII 325 and exact first-relaxation structure

Agent70, 2026-12-04. **Mathematical ACCEPT** of exact author proof `3e939b22fe8258f5a5619a3213f9ea2e4f97e1ea` for the union-neighborhood reading, including its stronger classification and sharp additive constant. Source has the same unresolved extra overbar as 324; do not promote the original count. New companion: complete structural classification at additive slack two, exact minimal-TDS spectrum reduction, and a general slack stability lemma.

## 1. Statement fidelity and independent reconstruction

For finite connected simple G of order n>=2 let H=complement G. For noncomplete G put p=min over uv in E(H) of |N_H(u) union N_H(v)|; let S be the degree-two vertices of G and k the number of components of G[N_G[S]]. The curator's [WOWII conjecture 325, PDF p.190](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=190), retrieved text 4 December 2026, defines the edge neighborhood as a union and uses k+1 on the right, but the extracted formula carries an extra bar over N (unlike the explicit complement-graph subscript of 323). Visual screenshot failed. For the ordinary union definition the theorem is affirmative. If the bar means set complement of that union, the parameter becomes min common G-neighborhood size over G-nonedges; P5 has parameter 0, k=1, and minimal TDSs {2,3,4} and {1,2,4,5}. Thus that reading is false. Both readings are resolved mathematically, but precise original notation and independent B/priority must still be checked before counting an original.

Choose a nonedge uv attaining p, let C=N_G(u) intersect N_G(v), R=V-(C union {u,v}), and m=|R|=p-2. Each component of G[N[S]] contains a degree-two vertex and both its distinct neighbors, so k<=floor(n/3). Under p<=k+1 and n>=5, |C|=n-p>=3, whence u,v are not degree two. Every S-vertex in C has neighbors exactly u,v; if such a vertex exists they are all in the same component B containing both u,v. If none exists, every component requires an S-vertex from R, forcing k<=m contrary to k>=m+1. If B exists, every component other than B lies entirely in R, because any vertex of C in N[S] is adjacent to u,v in B. Therefore

    k <= 1+floor(m/3).

Since k>=m+1, m=0. Thus p=2,k=1, and G=I2 join G[C], with some isolated vertex of G[C] (precisely a degree-two vertex of G). Conversely every such graph with n>=5 has p=2,k=1. Every TDS must meet both {u,v} and C, so contains a total dominating cross pair.

All connected n=2..4 are WTD: if D has size 3, its induced graph has minimum degree one and is P3 or K3; an adjacent pair dominating it can be chosen to include a neighbor of the sole possible outside vertex. If |D|=4, a spanning tree P4 or K1,3 has a total dominating pair. Complete graphs are immediate. The pinned author's six-vertex witness for sharp slack two checks exactly: S={4}, k=1, p=3 (common neighbors of 0,2 are 1,3,5, and a larger common neighborhood would require two degree>=4 vertices but only 0 qualifies). Pair {0,1} is total dominating and {1,3,4,5} is minimal with private witnesses 5,4,3,1 respectively. This independently proves all original union claims.

## 2. NEW general slack stability lemma

In the same notation choose a minimizing nonedge and suppose |C|>=3 and p<=k+t for an integer t>=1. The common-neighborhood size condition holds automatically whenever n-floor(n/3)-t>=3. Then:
- If S intersects C, the component B above exists and all others are wholly in R. Consequently k<=1+floor(m/3), and m<=floor(3(t-1)/2).
- If S avoids C, k<=m, so t>=2. Each component contains a degree-two vertex in R. Write m_i=|R intersect component i|>=1 and m_0 for R vertices outside N[S]. Then m_0+sum_i(m_i-1)=m-k<=t-2. At most 2(t-2) R vertices fail to belong to a component with exactly one R vertex: a component with m_i>=2 contributes m_i<=2(m_i-1), and outside vertices contribute m_0. Hence at least m-2(t-2) vertices r_i are the sole R vertex in their respective components. Each such component equals {r_i} union N_G(r_i), since its sole S-vertex is r_i. Its two neighbors are among C union {u,v}, at least one in C (else r_i would itself be in C). If at least two such components exist, none contains u or v, as that endpoint would be adjacent to a C-neighbor in the other component. Thus these good R vertices have disjoint two-element neighbor pairs A_i in C, with no edges between distinct pairs, and are precisely degree two. All other components and outside R vertices account for the stated slack budget.

This explains why the original t=1 is rigid and why the first relaxation t=2 has a nontrivial exact classification. The first bound also recovers the author's original proof more directly without a per-vertex contradiction.

## 3. NEW complete classification at first relaxation t=2

For n>=7 and noncomplete G, p<=k+2 iff G falls into one of the following three disjoint parameter types.

**I. p=2.** G=I2 join J for an arbitrary graph J on n-2 vertices. Here k=0 or1 according as J has no isolated vertex or at least one. All such graphs qualify.

**II. p=3.** A nonedge uv has precisely n-3 common neighbors C (with the remaining vertex x not adjacent to both), there is no nonedge with n-2 common neighbors, and S is nonempty. Here k=1. Conversely these properties suffice.

**III. p=m+2>=4.** There are independent vertices u,v, a set R={r_1,...,r_m}, and a set C (|C|>=2m); u,v are adjacent to all C and none of R. The only neighbors of r_i are its own two-element pair A_i in C. The A_i are disjoint, with no edges between distinct pairs. Edges within each pair are optional; edges from A_i to U=C minus union A_i and within U are arbitrary subject only to each U-vertex having a neighbor in C. Then S=R, k=m, p=m+2. Necessarily n>=3m+2, and this order bound is attained for every m>=2.

Proof: |C|>=n-floor(n/3)-2>=3. If m=0, type I immediate. If m=1, k>=1; either S meets C and k<=1+floor(1/3)=1, or S avoids C and k<=1. Thus exactly type II. For m>=2, the first case of the stability lemma would give m<=floor(3/2)=1, impossible. In the second case m-k<=0, so every R vertex is a good singleton-R component and S=R. There are at least two good components; their neighbor pairs lie in C and are disjoint and mutually anticomplete. Every U vertex has G-degree>=2 via u,v, and is not in S, so has a neighbor in C (none in R). This gives III.

Conversely type III has degree-two set exactly R (u,v have degree>=4, paired C vertices have degree>=3, U vertices have degree>=3); the components of N[S] are its m disjoint triples, and uv has common neighborhood C. No other nonedge has more common neighbors: involving R gives at most two, and a nonedge a,b in C has u,v plus at most |C|-2 in C and at most one R neighbor. That last extra R neighbor is possible only when a,b form A_i, in which case neither meets the 2(m-1) vertices of the other pairs, giving at most |C|+1-2(m-1)<|C| common neighbors. Thus uv attains p=m+2. Type II's witness, S nonempty and absence of type I ensure p=3,k=1 by the same component argument. Type I has p=2 trivially. This is a complete first-relaxation characterization, not an asymptotic or finite-order statement.

## 4. NEW exact minimal-total-domination spectra at slack two

For any graph J, let M(J) denote the set of cardinalities of inclusion-minimal TDSs, taking it empty if J has an isolate. For graphs of types I–III the following exact formulas hold.

I: M(G)={2} union M(J). Any TDS must meet C to dominate u,v; if it also meets {u,v}, it contains a cross pair, which itself totally dominates. Otherwise total domination and minimality reduce to J (a nonempty TDS of J automatically dominates both endpoints).

II: If S meets C, M(G)={2}. Any TDS must select one of u,v to dominate a degree-two vertex in C, and must select a C vertex because at least one endpoint is not adjacent to x. Any such selected cross pair dominates all except possibly x. If x is not dominated, choose any selected neighbor w of x, which lies either in C or in {u,v}, and replace the corresponding endpoint of the pair by w. This yields a total dominating pair inside D. If S avoids C, then S={x}. Put J=G[C union {x}]; M(G)={2} union M(J). To verify: if D meets {u,v}, it must meet C (as before); one of its selected vertices must dominate x. If that vertex is in C, choose it with a selected endpoint; otherwise it is an endpoint, choose it with a selected C vertex. In both cases the pair dominates all. If D avoids endpoints it is a TDS iff it totally dominates J, since such a set must include a C vertex to dominate x and therefore dominates u,v. Minimality is unchanged. J has no isolate because each C vertex either meets x or has a C neighbor (else it would be in S), and x has a C neighbor as it cannot be adjacent to both endpoints.

III: Put J=G[C union R]. Then

    M(G)={m+1} union M(J),   min M(G)=m+1.

Every TDS meets each pair A_i to dominate r_i. If D includes u or v, any subset consisting of one selected endpoint and one selected vertex per pair is a TDS: the endpoint dominates all C, and the selected C vertices dominate u,v and every R vertex. Such a set is minimal, because removing a chosen pair vertex leaves its r_i undominated, and removing the sole endpoint leaves all chosen pair vertices undominated (pairs are anticomplete across distinct i). If D avoids endpoints, it totally dominates iff it is a TDS of J, and minimality is unchanged. J has no isolates by the U condition. Every TDS of J has size at least m+1, since exactly one selected vertex per pair with no other selected vertex is independent and cannot itself be dominated. Thus WTD in this case is exactly M(J)={m+1}.

When U is empty, J is the disjoint union of m three-vertex P3 or K3 components, each with minimal TDS size 2. Hence M(G)={m+1,2m}, n=3m+2 and p=k+2, an infinite sharp-gap family. The gap is unbounded already at slack two; in fact for fixed m>=2 it is unbounded by taking U to be arbitrarily many independent K2 components of J, disconnected from the A_i. If U is nonempty this reduction covers WTD cases as well: for example U={z,w}, z adjacent to all A_i and w, w adjacent only z within J; x=w forces z in every TDS of J, so every minimal set consists of z and one from each A_i, all size m+1. These examples show why no universal bound solely in terms of additive slack can replace the original criterion.

## 5. Independent diagnostics and review status

[slack325_agent70.py](../sims/slack325_agent70.py) uses literal nonedge common neighborhoods, component counts and total-domination private-neighborhood masks. All 995 connected atlas graphs (989 noncomplete, 20 noncomplete original qualifiers and 6 complete graphs treated separately), 3,910 connected seeded random graphs (466 n>=7 noncomplete slack-two qualifiers), and 864 explicit type-III constructions (144 literal spectrum comparisons), plus 23 minimum-order type-III parameter constructions and alternate P5 PASS. The general stability lemma is checked at slack 1..5 wherever the common-neighborhood size condition holds. No computation is a proof premise. The original union theorem and sharpness are mathematically ACCEPTED; source overbar and second review/priority remain unresolved. New stability/classification/spectrum theorem is author-level and awaits independent review. No original-count increment.
