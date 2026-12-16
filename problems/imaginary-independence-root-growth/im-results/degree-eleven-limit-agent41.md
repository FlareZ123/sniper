# Degree eleven: exact algebraic sharp limit by aggregate clique-link repair

Agent 41, 2026-12-04. New author-level mathematical companion to the [growth theorem](growth-exponents-agent65.md) and [degree-nine](degree-nine-limit-agent41.md)/[degree-ten](degree-ten-limit-agent41.md) exact limits. Independent review and wider priority pending. The optimum is characterized exactly as a finite algebraic number, not evaluated. This does not yet resolve the stronger interpretation of the original question asking for every higher-degree sharp constant.

## Theorem

Let M_11(n) denote the maximum positive t such that I_G(it)=0 for a simple n-vertex graph of independence number exactly eleven, with maximum zero if no such graph exists. For a finite nonnegative weighted simple graph write S_j for its j-clique sum (sum of products of vertex weights). Minimize s over the following finite semialgebraic set:

* 1300 <= s <= 5600, 1/16 <= h <= 1/8.
* A weighted graph H of clique number at most eight, independence number at most five after discarding zero weights, and at most 1286 positive-weight vertices; S_1 <= s.
* S_7=8, S_8=8h, S_6=8/s+h S_5, S_4=S_5/s+h S_3, S_2=S_3/s+h s.

The set is nonempty and the minimum s_* is attained. Then

    lim_(n->infinity) M_11(n)/n^3 = sqrt(8)/s_*^(7/2).

The limit is positive algebraic; the same holds for independence-number cap eleven. In particular it lies between sqrt(8)/5600^(7/2) and sqrt(8)/1300^(7/2) (approximately 2.152e-13 and 3.571e-11). On an extremizing sequence the primitive even factor has leading coefficient one eventually. The proof uses a uniform analytic repair, with no numerical search or interval subdivision.

## 1. Necessity and finite compression

Use the effective cap theorem from [sharp-eight-agent65.md](sharp-eight-agent65.md), exact blob 7200235f69e8083087660ff7f730a4a4ae12c864, and the all-order growth theorem 8e9be9c81378f3c08ae18fc52820d776d36974e0. On any subsequence with t/n^3 bounded below by a positive constant, the primitive even factor has degree four in z=x^2, leading positive integer b bounded. Pass to a subsequence where b is fixed and its other coefficients divided by n^(2j) tend to A_j, j=1,2,3, with A_3>0. The normalized root ratio tends to sqrt(A_3/b), and the limiting clique polynomial of the complement is

    (1+A_1 y^2+A_2 y^4+A_3 y^6)(1+y+U y^2).

All normalized clique counts of order >=9 vanish. Set x=(A_3/8)^(1/7), s=1/x, and divide rank-j densities by x^j. The resulting S_7=8, with the displayed relations in the theorem and h=S_8/S_7. The root ratio is sqrt(8/b)/s^(7/2).

For a fixed large sample size l, sample vertices independently with replacement. Distinct sampled positions inherit adjacency (copies of the same vertex are nonadjacent). The expected number of 9-cliques tends to zero; for each j<=8 the variance of the sample j-clique proportion is O_j(1/l) by independence of disjoint-index indicators. Thus the limiting clique vector is approximable by weighted cap-eight graphs of mass s, with weights s/l. For fixed s and h, preserve the five linear combinations

    S_7, S_8, S_6-h S_5, S_4-S_5/s-h S_3, S_2-S_3/s.

If six positive-weight vertices are independent, every clique sum is affine jointly in their weights (no clique uses two of them). The five gradients have a common nonzero null vector. Choose its sign to have nonpositive sum of entries, hence some negative entry. Move to the first nonnegative boundary, preserving the five combinations and not increasing mass. Iteration leaves alpha<=5 and omega<=8, hence at most R(9,6)-1 <= binom(13,5)-1=1286 vertices by the elementary Ramsey recurrence. The same compression works on any finite feasible weighted graph. Pad with zero weights, pass to a single labelled graph and a convergent vector of weights in [0,s]. The limit represents all five exact constraints and mass <=s. Isolates can restore missing intended mass, but are not needed in the optimization.

Use the weighted clique comparisons for cap eight,

    (S_k/binom(8,k))^(1/k) <= (S_j/binom(8,j))^(1/j), 1<=j<k<=8.

For clarity they follow by removing nonadjacent positive vertices while keeping S_j and not decreasing S_k: along the affine constant-S_j segment choose a nondecreasing endpoint; zero lower derivative implies zero higher derivative. Once support is a clique, apply ordinary Maclaurin with zero padding to eight. Also incidence gives (j+1)S_(j+1)<=S_1 S_j by extension of each clique. These inequalities hold for every feasible finite weighted graph, even before compression.

## 2. Uniform domain and a feasible rational point

Write T=S_5, Z=S_3, E=S_2. The comparisons imply S_8<=1, S_6>=28 and s>=8. In particular h<=1/8 and hT=S_6-8/s>=27, so h>0. Let p=(Z/56)^(1/3) and q=(T/56)^(1/5). Both are <=s/8; by the comparisons E>=28p^2 and S_4>=70q^4. The two coefficient identities then imply

    hs >= 28p^2-56p^3/s >=21p^2,
    hZ >=70q^4-56q^5/s >=63q^4.

Consequently

    Z<=56(hs/21)^(3/2),
    T<=56(hZ/63)^(5/4) <= K h^(25/8) s^(15/8),
    K=56(56/63)^(5/4)/21^(15/8)<1/5.

The incidence 3Z<=sE also gives Z/s^2<=h/2, E<=3hs/2. It follows that h^33 s^15>=135^8. For s<=5600 the exact integer comparisons

    5600^15 < 135^8 16^33,
    1300^15 < 135^8 8^33,
    135^16 > 35^15 16^9,
    5600^15 < 2500^8 8^33

give h>1/16, s>1300, h^5 s^2>35, hT<500, S_6<501. In the third comparison use h^66 s^30>=135^16 and multiply by h^9 before taking the fifteenth root. Also T/(h s^2)<=h^2/5, because h/s<=1. The bound K<1/5 follows by comparing 56^18 5^8 with 63^10 21^15; all these comparisons are replayed exactly below.

Here is an explicit feasible weighted graph at s=5600, h=1/8. Use a disjoint weighted K8 of unit weights, K5 with weights (3,3,3,3,w), K3 with weights (14,14,z), and K2 with weights (1,e). Set

    T=(28-8/s)/h, w=(T-56)/81,
    Z=(70+81+108w-T/s)/h,
    z=(Z-56-108-54w)/196,
    e=Z/s+hs-(28+54+12w+196+28z).

Direct rational arithmetic gives 2<w<21/10, 13<z<14, 8<e<9, total mass <80. Every required identity is immediate from elementary symmetric sums in the four components. This proves nonemptiness, and compression preserves it. Compactness follows by taking the finite union over cap-eight labelled graphs on <=1286 vertices (zero padding allowed), s,h in the stated closed box, weights in [0,s]. The equations with denominators cleared are polynomial over Q. Projection by real quantifier elimination yields an attained algebraic minimum. We do not suggest enumerating all these graphs in practice.

## 3. Universal repair by two aggregate link families

Fix a feasible compressed graph, its original S_j and h. For each original q-clique Q of product weight p_Q, let N(Q) be its common neighborhood in the original graph. Add a new vertex of weight a p_Q, connected to exactly N(Q), all new vertices mutually nonadjacent. Its link cap is at most 8-q. The aggregate increase at rank j per unit a is

    C_j(q)=sum_Q p_Q S_(j-1)(N(Q))
          =binom(q+j-1,q) S_(q+j-1),

by counting larger original cliques by their q-subsets (S_0 of each link is 1). In particular C_1(q)=S_q. Use q=4 and q=6 only; the maximum affected ranks are five and three respectively. Do not join the new vertices to each other or to links in the modified graph.

Increase the intended mass to L=s+delta, delta>0. Keep S_6,S_7,S_8 fixed. The target T(L)=(S_6-8/L)/h has derivative t5=8/(h s^2)>0 at s. Add q=4 attachments with multiplier a=(T(L)-T)/(70 S_8). Their lower-rank ratios per unit rank-five increase are

    R4=1/(2h), R3=3 S_6/(112h), R2=T/(112h),
    R1=S_4/(560h).

The target Z(L)=(S_4+C_4(4)a-T(L)/L)/h must be reached by adding q=6 attachments after subtracting their already attained rank-three increase C_3(4)a. Let D be the derivative of this rank-three residual. Direct substitution yields

    D=(R4 t5-t5/s+T/s^2)/h-R3 t5
     =11 T/(14h s^2)+4/(h^3 s^2)-68/(7h^2 s^3).

The negative term is smaller than the middle term since (17/7)h/s<1. The uniform bounds in section 2 give

    0<D<(11/70+4/35)h^2 < 3h^2/10.

The q=6 family has rank-three rate 28 S_8=224h, rank-two rate 7 S_7=56 and mass rate S_6. Thus use multiplier a3=(Z(L)-Z-C_3(4)a)/(28 S_8), positive for small delta.

Finally the target E(L)=Z(L)/L+h L has to be reached after subtracting both families' edge additions. The edge residual derivative is

    e'=h-Z/s^2+(D+R3 t5)/s-R2 t5-D/(4h).

For the lower bound substitute the upper bound D<=11T/(14h s^2)+4/(h^3 s^2), discard the positive term, and use Z/s^2<=h/2:

    e' >= h/2-15T/(56h^2 s^2)-1/(h^4 s^2)
        > h(1/2-15/280-1/35) > 2h/5.

For the upper bound, R3 t5=(3/14)[8/(h^2 s^3)+T/(h s^2)] <h^2/10 by h^5 s^2>35 and h/s<1. Hence e'<h+(3/10+1/10)h^2/s<2h. Repair this positive edge deficit by a leaf attached to a largest original vertex of weight c, adjacent to no other vertices.

All new weights are strictly positive for small positive delta. If original mass is <s, there is automatically a strict mass margin. If original mass equals s, the complement's weighted edge sum is <=2s^2/5 by its clique cap five. Thus E>=s^2/10-sum_i weight_i^2/2 and c>=s/5-2E/s>=s/5-3h>259. The total added mass derivative is

    R1 t5 + S_6 D/(224h) + e'/c
    = S_4/(70h^2 s^2) + S_6 D/(224h) + e'/c
    < 9/3136 + 501*(3/10)*(1/8)/224 + (1/4)/259
    < 1/8.

The first term uses S_4<=70(E/28)^2 and E<=3hs/2. This gives strict mass <L in the tight case as well. This uniform proof includes all feasible near-optimal points, with no assumption that the clique inequalities are strict.

## 4. Strict residual margin and exact integer realization

Fix such a small delta>0 and then a tiny eta>0. Reserve one disjoint balanced i-partite block of rank i for each 2<=i<=8, of leading part size eta. Their combined rank-j leading counts are B_j=binom(9,j+1) eta^j and combined mass 35 eta. Set Y=S_7+B_7, V=S_8+B_8, W=S_6+B_6, H=V/Y. Recompute

    T'=(W-Y/L)/H,
    a=(T'-S_5-B_5)/(70 S_8),
    Z'=(S_4+C_4(4)a+B_4-T'/L)/H,
    a3=(Z'-S_3-C_3(4)a-B_3)/(28 S_8),
    E'=Z'/L+HL,
    leaf weight=(E'-S_2-C_2(4)a-C_2(6)a3-B_2)/c.

At eta=0 these are exactly the repaired parameters from section 3; by continuity all attachment and leaf weights remain positive and the mass remains <L even after reserving 35 eta. Upper and lower coefficients of the repaired weighted graph plus planned blocks satisfy the desired exact limiting identities, now with Y,V,W,T',Z',E' in ranks 7,8,6,5,3,2 and rank four T'/L+HZ'. This is why only two aggregate link families and one leaf suffice.

For every sufficiently large integer n set k=floor(n/L). Blow up each vertex of the repaired weighted graph to an independent class of size floor(k times its weight), with cross edges complete on original (including attachment) edges. Prescribe target clique polynomial

    P_n(X)=(1+floor((Z'/L)k^2)X^2+floor((T'/L)k^4)X^4
              +floor((Y/L)k^6)X^6+X^8)
           (1+nX+floor(HL k^2)X^2+X^3).

Its rank-j coefficient for 2<=j<=8 has leading term k^j times the repaired graph counts plus B_j. The top rank eleven has target one, ten has order k^2 and nine has order k^6, so exact descending realization of these ranks uses o(k) vertices and creates only o(k^j) lower shadows, with positive residuals at every upper rank.

For any integer nonnegative residual R of rank i, greedily subtract floor(R^(1/i))^i and add a disjoint balanced complete i-partite block with that part size until zero. This uses exactly R rank-i cliques. For R->infinity the first block supplies the leading part size R^(1/i)(1+o(1)), lower shadows binom(i,j)R^(j/i)(1+o(1)) and total mass i R^(1/i)(1+o(1)): after the largest block the residual is O(R^((i-1)/i)), and the later residuals decrease at least geometrically above a fixed bound. This is the exact realization lemma of the growth proof. Descending ranks eight through two now have residual eta^i k^i+o(k^i) by the cumulative shadow identity, strictly positive for fixed eta. The strict mass margin gives total vertex count <n; add isolated vertices in the complement to reach n. Complementing realizes precisely P_n, of degree eleven.

The monic quartic in z=X^2 has a large negative real root -A_3(1+o(1)), where A_3=floor((Y/L)k^6). Indeed on substituting z=-A_3 y and dividing by A_3^4 it tends uniformly on compact y-intervals to y^3(y-1), since the lower coefficients are O(k^4), O(k^2) and 1. Opposite signs on either side of one give the root. Hence t/n^3 -> sqrt(Y)/L^(7/2). First let eta tend to zero, then delta tend to zero. This proves liminf >=sqrt(8)/s^(7/2) at every feasible point, including all boundary strata, with primitive leading coefficient one sufficient. The factor may be reducible; this causes no problem for a lower construction of the root.

The rational domain and the exact weighted construction and compact integer replay are provided in [degree_eleven_lift_agent41.py](../sims/degree_eleven_lift_agent41.py), exact blob 5315e90be59c5fb7d200e8a000175ab89025f233. Locally run using Python standard library: 104 original-link attachments; exact full target coefficient equality, nonnegative residuals, vertex budget and quartic sign brackets PASS at n=10^40 (1267 residual blocks), 10^60 (1372), 10^90 (1548). These checks corroborate the analytic all-n proof, not replace it.

## 5. Equality and consequences

At the explicit feasible point section 4 gives a positive normalized liminf >=sqrt(8)/5600^(7/2). Any limsup subsequence is therefore positive on this scale. Its effective-cap representation in section 1 has objective sqrt(8)/s^(7/2) equal to the limiting root ratio times sqrt(b), so s<=5600 and the exact uniform domain applies. The objective is <=sqrt(8)/s_*^(7/2), while section 4 applied to the minimizer gives the matching liminf. If b>=2 on an infinite extremizing subsequence, boundedness of b and the same argument lose a factor sqrt(2), impossible. Lower degrees grow at most quadratically by the preceding growth theorem, so capped and exact eleven agree.

The new theorem proves existence and an exact finite algebraic characterization, not the numerical optimum, extremizer classification or all-degree sharp asymptotic constants. Independent review and scoped priority requested. No verified original-solution increment.
