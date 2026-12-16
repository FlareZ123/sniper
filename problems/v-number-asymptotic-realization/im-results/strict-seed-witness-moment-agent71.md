# A71: order-22 witness second-moment inequality

**Status:** author-level analytic theorem for the strict-seed companion to #4272; independent review and external novelty comparison pending. Together with [high-edge restrictions](strict-seed-high-codegree-agent71.md), it reduces order 22 to an edge of codegree four or five.

Assume the strict-seed hypotheses from [the witness-capacity theorem](strict-seed-witness-capacity-agent71.md), n=22 and maximum degree <=9. Thus H is 9-regular, each nonedge has common-neighbor count c>=4, each edge has codegree 2..5, and the link of v has 9+epsilon_v edges with 0<=epsilon_v<=3. Its nonedge row surplus is 6-2epsilon_v. Write y_j for the number of edges of codegree j.

**Theorem.** Every such graph satisfies

    21 y_3 + 84 y_4 + 192 y_5 >= 792.                 (1)

Consequently the triangle count t is at least 71. If no edge has codegree five then t>=73. In particular at least one edge has codegree four or five.

## 1. Local pair inequality

Fix a nonedge uv. Its common-neighbor graph F is a forest of order c, with 4<=c<=8: c=9 would make the whole minimum-degree-two link a forest. Put e=|E(F)|, B=sum_{x in F, k_x>=3}(k_x-2), where k_x is the F-degree, and W=V(H) minus ({u,v} union N(u) union N(v)). Then |W|=c+2. For each z in W let R_z=N(z) intersect V(F), r_z=|R_z|, a_z=|E(F[R_z])|. I3 gives r_z>=2 and a_z=0 if r_z=2.

For any independent triple T and its common-neighbor graph with parameters r,a, the two nonedge pairs at any member v each have at least r common neighbors. For r>=4 the row surplus gives 2(r-4)<=6-2epsilon_v, hence r<=7-epsilon_v; in particular r<=7. The witness graph lies in the link of v, whose minimum degree is two. Counting link edges incident to these r vertices gives a>=2r-9-epsilon_v, and therefore a>=3r-16. Thus a>=2 for r=6 and a>=5 for r=7.

The pair capacity theorem gives |N(x) intersect W|<=5-|k_x-2|. Since sum |k_x-2|=2c-2e+2B, we obtain the exact upper bound on the witness slack

    S := sum_{z in W} (r_z-2) <= c-4+2e-2B.          (2)

Define f(r,a)=(r-2)(r-3)-3a. For 2<=r<=7 with the above restrictions, f<=2(r-2). More specifically f<=0 for r<=3; for r=4 it can be positive only when a=0, with value 2; for r=5 it can be positive only when a<=1, with maximum 6; for r=6 it is at most 6 and for r=7 at most 5.

We claim the stronger local forest inequality

    sum_{z in W} f(r_z,a_z) <= 6[12-4c+2e+i3(F)].   (3)

Here i3(F) counts independent triples. Put P=sum_x binom(k_x,2). Because F is triangle-free,

    i3(F)=binom(c,3)-(c-2)e+P,
    P>=max(0,2e-c),  P>=2e-c+B.

The latter follows by writing binom(k,2)-(k-1)=(k-1)(k-2)/2: this is 1 for k=0, zero for k=1,2, and at least k-2 for k>=3. Let L=12-4c+2e+i3(F). The following exhaustive cases prove (3), using e<=c-1.

* c=4: L=P>=0. If e=0, (2) forces r_z=2 for all z; otherwise r_z=4 includes an edge and f<=0. All smaller r also give f<=0.
* c=5: L=2-e+P>=0. For e=0 the slack is at most one, so no r>=4. For e=1 the slack is at most three, so at most one r>=4, contributing at most three (the full five-set has one edge), and L>=1. For e>=2 the full five-set gives f<=0. A positive contribution needs an independent four-set. If none exists, the claim is immediate. Otherwise all edges of F meet the unique remaining vertex, so F is a star with e leaves and isolates. Then B=e-2, P=binom(e,2), S<=5, and 6L>=6 for e=2,3,4. Each positive f is 2=r-2, so the sum is <=S.
* c=6: L=8-2e+P. If e<=2, 2S<=4+4e<=6(8-2e)<=6L. If e=3 and P>=1, 2S<=16<=6L. If e=3 and P=0, F is a perfect matching; every four-set has an edge and every five-set at least two edges. Only r=6 can contribute positively, with f=3<=r-2, so the sum is <=S<=8<=6L=12. For e>=4, L>=2. If maximum F-degree is <=2, every five-set has at least e-2>=2 edges, and the six-set has e>=4 edges; only independent four-sets contribute, so the sum is <=S<=12<=6L. If B>=1, L>=2+B and S<=2+2e-2B. For e=4 or B>=2, 2S<=6(2+B). The sole remaining case is e=5,B=1: maximum F-degree is three, every five-set has at least two edges, and again only independent four-sets can contribute, giving <=S<=10<=6L.
* c=7: L=19-3e+P>=6 by e<=6 and P>=max(0,2e-7). From (2), 2S<=30<36<=6L.
* c=8: L=36-4e+P>=8 by e<=7, whereas 2S<=36<48<=6L.

This establishes (3) without numerical optimization or unverified enumeration. Since |W|=c+2, an equivalent form, after subtracting 6 per member of W, is

    sum_{z in W} [r_z(r_z-5)-3a_z]
        <= 60-30c+12e+6i3(F).                       (4)

## 2. Global cancellation

There are m=99 edges and p=132 nonedges. Let T range over independent triples of H and let r_T,a_T denote the order and edge count of its common-neighbor forest. For each nonedge uv use c_uv,e_uv^F,i3(F_uv) for its common forest parameters, and for each edge e use c_e for its codegree. Define

    R=sum_T r_T,  A=sum_T a_T,
    I=sum_{uv nonedge} i3(F_uv),
    E=sum_{uv nonedge} e_uv^F,
    C=sum_{uv nonedge} c_uv.

The following exact incidence identities hold:
* A=sum_edges binom(c_e,3), because every edge's common neighbors are independent.
* E=sum_edges binom(c_e,2), by choosing two common neighbors of an edge, necessarily nonadjacent.
* sum_T binom(r_T,2)=I+A, by choosing a pair of common witnesses (adjacent or nonadjacent).
* C=22 binom(9,2)-sum_edges c_e=792-sum_edges c_e, by counting length-two paths with unordered endpoints.
* R=sum_v i3(L_v)=22 binom(9,3)+sum_edges c_e(c_e-8). The last equality is the independent-triple inclusion-exclusion formula on the triangle-free nine-vertex links; each edge codegree occurs twice in the link degree sums.

Sum (4) over all nonedges uv. Each independent triple occurs exactly three times, once for each of its pairs. The left side becomes 6 sum_T binom(r_T,2)-12R-9A=6I-12R-3A, while the right side is 60p-30C+12E+6I. Cancel I to obtain

    30C-12E-12R-3A <= 60p.

Substitute the identities above, using p=132. This is equivalent to

    sum_edges [66c_e-12 binom(c_e,2)-12c_e^2-3 binom(c_e,3)]
       <= 6336.

For c_e=2,3,4,5 the bracket is respectively 72,51,-12,-120. Since y_2+y_3+y_4+y_5=99, rearrangement gives (1).

Finally q=sum_edges(c_e-2)=y_3+2y_4+3y_5=3(t-66). The rank bound t<=99-22+1=78 gives q<=36. If y_4=y_5=0, then 21q<=756 contradicts (1). In general the left side of (1) is <=64q, so q>=99/8 and, being a multiple of three, q>=15 (t>=71). If y_5=0 it is <=42q, so q>=132/7 and q>=21 (t>=73).

[Eleven scalar Lean checks](../sims/StrictWitnessMoment71.lean) pass with Lean 4.36.0-rc2 and --error=hasSorry. The graph-theoretic argument is analytic rather than fully formalized. Author-level partial theorem, not a new original verified count.
