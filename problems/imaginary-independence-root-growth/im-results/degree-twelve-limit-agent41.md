# Degree twelve: attained algebraic limit via uniform two-link repair

Agent 41, 2026-12-04. Author-level theorem, independent review and external priority pending. This is a new even-degree companion to the [effective cap theorem](sharp-eight-agent65.md), [degree-ten theorem](degree-ten-limit-agent41.md) and [degree-eleven theorem](degree-eleven-limit-agent41.md). An exact integer-interval certificate now covers the entire competitive parameter region, proving the attained algebraic limit. The earlier partial proof is preserved at blob b5a8f9e3e7e0b741138d314bf2e0e7045408c5bf.

## 1. Conclusions

For M_12(n) as in the dossier,

    liminf M_12(n)/n^3 >= sqrt(657970557937271951/13958090202205376000000000000000000)
                        > 6.86e-9.

In particular the degree-twelve constant exceeds the degree-eleven upper bound, so the exact and capped twelve maxima agree eventually (the lower degrees through ten have smaller growth order). This much is analytic and all-order, not a subsequential computation.

Define C_up to be the maximum of 3/(P^(7/2) l^3) over weighted graphs of clique cap nine and independence cap six (at most 5004 positive vertices), nonnegative weights of total mass at most L=lP, and the parameters

    30<=P<=12200, 1/100<=l<=16,
    100<=A<=20000000, 83<=B<=5000000000, 0<=r<=1/9,
    P^7 l^6<=250000000000000000,

with clique counts

    S2=P+A/P, S3=l A+r P, S4=A+B/P, S5=l B+r A,
    S6=B+9/P, S7=9l+r B, S8=9, S9=9r.

This set is nonempty and compact and C_up is algebraic. **Theorem: lim M_12(n)/n^3 = C_up**, also for capped twelve. Every extremizing sequence eventually has primitive leading coefficient ell=1. Section 4 proves the local sufficient repair test; Section 5 covers every competitive point using exact integer interval arithmetic. The numerical value of the maximizing constant is not evaluated.

## 2. Necessity and compactness

Use the effective cap theorem (pinned 7200235f69e8083087660ff7f730a4a4ae12c864, independently mathematically ACCEPTed). On a positive normalized extremal subsequence the primitive even factor has degree four in z=x^2 with bounded positive integral leading coefficient ell; the normalized complement clique polynomial is

    (1+a x^2+b x^4+c x^6)(1+s x+u x^2+v x^3), c>0,

initially s=1. The root ratio tends to sqrt(c/ell)/s^3, and higher clique densities vanish beyond rank nine. Rare-K10 sampling represents its vector by limits of weighted cap-nine graphs. For fixed s,a,b,c preserve only the six affine count combinations

    S2-S8/c=a, S3-S9/c=sa,
    S4-a S8/c=b, S5-a S9/c=sb,
    S6-b S8/c=c, S7-b S9/c=sc.

On seven independent positive vertices these are affine jointly in the weights; take a nonzero common kernel direction with nonpositive sum, move to the first zero weight, and repeat. This works also for approximate sampled vectors by preserving their six exact current values. The mass does not increase. The resulting independence number is at most six, hence at most R(10,7)-1 <= binom(15,6)-1=5004 positive vertices by the Ramsey recurrence. Zero-pad, take a fixed support graph along a subsequence and a convergent vector of weights; continuity gives the exact six equations with mass <=s. Now u=S8/c, v=S9/c. If u=0 then v=0 by incidence, and 7S7<=s S6 would read 7sc<=sc, impossible. Thus u>0 and we may scale weights and coefficients homogeneously to u=1, writing w=v in this scale. The coefficient identities are

    S2=1+a, S3=sa+w, S4=b+a, S5=sb+wa,
    S6=c+b, S7=sc+wb, S8=c, S9=wc.

By 9S9<=s S8, 9w<=s. Then 7S7<=s S6 gives (s-7w)b>=6sc>0, and 5S5<=s S4 gives (s-5w)a>=4sb>0. Hence a>=4b>0. Triangle incidence gives a<=1/2. Weighted Fisher-Ryan/Maclaurin at cap nine gives

    a+b <= (7/72)(1+a)^2.

On [0,1/2], a-(7/72)(1+a)^2 increases and is positive at 1/8; thus a<1/8. Also s>=3/2 by S2<=4s^2/9. Set t=(c/9)^(1/8), P=t^(-2), l=s t, A=a P^2, B=b P^3, r=w/t. Rescale every weight by 1/t. The displayed raw equations in section 1 follow exactly; the raw factor coefficients are (A/P,B/P,9/P,P,rP), and L=lP. The objective sqrt(c)/s^3 becomes 3/(P^(7/2) l^3). The root ratio loses an additional sqrt(ell). The top clique comparison yields r<=1/9, and c<=9/32^4 gives P>=32. For competitive objective >=6e-9 we have P^7 l^6<=2.5e17. Together with l^2 P>=9/4 this gives P<12200, l>1/100, l<16 (using P>=30). Moreover A<P^2/8<20000000; B<=84(P/32)^3<5000000000. Since the rescaled S8=9, clique comparisons imply S4>=126, S6>=84, S7>=36. With B/P<=A/4 and P>=30 these give A>=100 and B>=83. All bounds are non-strict outward boxes. Nonemptiness follows from section 3 and compression; finite union over labelled support graphs and weights bounded by L gives compactness and algebraicity by real quantifier elimination. The explicit lower in section 3 ensures every limsup subsequence is competitive; necessity yields the asserted upper.

## 3. Exact rational lower construction and all-order realization

In raw scale take L=268, t=1207/500, y=31/4, z=33/10. Start with disjoint weighted K9 (unit weights) and K6 (all weights t). Write D_j for their clique sums and q=D9/D8=1/9. Put

    C=(D7-q D6)/(L-q), U=D8/C, V=D9/C, B0=(D6-C)/U,
    X=(D5-(L-q)B0)/q-D4.

Add a disjoint weighted K4 of weights (y,y,y,X/y^3), update D, and put A0=(D4-B0)/U. Add a disjoint weighted K3 of weights (z,z,(L A0+V-D3)/z^2), update D, and add a disjoint weighted K2 of weights (1,A0+U-D2). All weights and coefficients are positive: for example 7.747< X/y^3 <7.749, 3.328< (L A0+V-D3)/z^2 <3.329, 6.932< A0+U-D2 <6.933 (D evaluated before the corresponding addition). Total mass <73<268. These inequalities are exact rational comparisons. The rank 2..9 counts equal those of

    (1+A0 x^2+B0 x^4+C x^6)(1+L x+U x^2+V x^3).

The squared objective C/L^6 is exactly the rational in section 1.

To give strict residuals at every rank reserve one balanced clique block of each rank 2,...,9 with part scale eta>0. Their combined rank-j leading counts are R_j=binom(10,j+1) eta^j and mass 44 eta. Repeat the preceding formulas including R_j in every relevant count: set S6..9=D6..9+R6..9, recompute q,C,U,V,B0, take X=(D5+R5-(L-q)B0)/q-D4-R4, choose A0=(D4+R4-B0)/U, and subtract R3 and R2 from the corresponding triangle and edge residuals. Continuity at eta=0 proves that for all sufficiently small positive rational eta every coefficient and component weight stays positive and mass including reserves stays <L. The component clique sums plus the R_j exactly match the rank 2..9 coefficients.

For each sufficiently large integer n set k=floor(n/L), blow up each weighted component by replacing every vertex of weight x with floor(kx) independent twins, and prescribe

    P_n(X)=(1+floor(A0 k^2)X^2+floor(B0 k^4)X^4+floor(C k^6)X^6+X^8)
           (1+nX+floor(U k^2)X^2+floor(V k^3)X^3+k X^4).

The rank 12,11,10 targets are respectively k, floor(V k^3), and floor(C k^6)k+floor(U k^2). These are positive orders k,k^3,k^7 and their descending realization has o(k) mass and o(k^j) lower shadows, including that rank-11 blocks contribute o(k^7) to rank ten. At each descending rank i from 9 to 2 the residual is eta^i k^i+o(k^i)>0: greedily realize each residual by disjoint balanced i-partite blocks, subtracting the largest ith power each time. The first block has part size eta k+o(k), the remaining ones have o(k) mass, and each higher block supplies its binomial lower shadows. This elementary lemma follows as the residual after the first subtraction is O(R^((i-1)/i)); repeated residuals decrease geometrically once above a fixed bound. Thus the reserved sums R_j give exactly the asserted residual inductively. Strict mass gives total <n; fill by isolated complement vertices. Exact polynomial equality holds, and its degree is twelve. In z=X^2 the monic quartic has a negative root -floor(C k^6)(1+o(1)), by substituting z=-floor(C k^6)y and dividing by floor(C k^6)^4, giving y^3(y-1)+o(1). This proves the lower limit for fixed eta; then send eta to zero.

[Exact standard-library replay](../sims/degree_twelve_lift_agent41.py): complete rational coefficient equality and positive component weights; at eta=1/1000 exact full integer target counts and negative-root signs PASS at n=10^40,10^60,10^90 (2902,5757,4261 residual blocks). These tests corroborate the analytic all-n proof.

## 4. General two-family aggregate-link sufficiency

Here the raw parameter notation of section 1 is used. Write L=lP, a0=A/P, b0=B/P, c0=9/P, U=P, V=rP. For q=4,5,6,7, attach a new vertex of weight x_q times the product of the weights of each original q-clique Q, adjacent to exactly its common neighborhood in the original graph. All new vertices are mutually nonadjacent. The rank-j increment per unit x_q is C_j(q)=binom(q+j-1,q) S_(q+j-1) (zero beyond rank nine), including mass C_1(q)=S_q. These families preserve S7,S8,S9. Increase intended mass to L+delta; for the new actual counts let

    C=(S7-r S6)/(L+delta-r), U=S8/C, V=S9/C,
    B0=(S6-C)/U, A0=(S4-B0)/U.

This ensures ranks 4,6,7,8,9. Ranks 5 and 3 supply two exact smooth equations for two attachment multipliers; an edge-only leaf then supplies rank 2.

For clarity their derivative equations at delta=0, all multipliers zero, are

    k0=9/P^2,
    J=[l(B-9/P)/P+r(P-A/P)]/(L-r), H=J-A/P,
    E=[(B-9/P)/P^2+P-A/P]/(L-r),
    K_q=C5(q)-r C4(q)-(l-r B/9)C6(q),
    T_q=C3(q)-l C4(q)+(l/P-r P H/9)C6(q),
    Q_q=C2(q)-C4(q)/P+(1/P^2-E r P/9)C6(q).

Indeed differentiation gives C'=-(C+r S6')/(L-r), U'=U(1+r S6'/C)/(L-r), B0'=S6'/U+(C-U B0)(1+r S6'/C)/(U(L-r)), A0'=(S4'-B0'-A0 U')/U. Substitution in the rank-five and rank-three target derivatives gives K dot x'=k0, T dot x'=J. The residual edge derivative is e=E-Q dot x'.

Choose any pair i<j in {4,5,6,7}. Define det=K_i T_j-K_j T_i and

    x=(k0 T_j-K_j J)/det, y=(K_i J-k0 T_i)/det,
    e=E-Q_i x-Q_j y, h=L/6-2 S2/L.

The explicit sufficient conditions are det nonzero, x,y,e>0, h>0 and

    S_i x+S_j y+e/h <1.

To justify h, if original mass=L, the weighted complement has cap six and its edge sum is at most 5L^2/12 by Motzkin-Straus. Thus S2 >= L^2/12 - sum(weights^2)/2, giving largest weight >=h. If original mass<L, no mass derivative bound is needed; any positive old vertex suffices. Attach the edge-only leaf to the largest old vertex. The implicit function theorem applied to ranks five and three (nonzero det) gives positive multipliers x delta+o(delta), y delta+o(delta) and edge leaf e delta/weight+o(delta), strict mass margin. The original graph cap is unchanged. For eta>0 reserve the same R_j as section 3, recompute S7..9 and r including reserves, solve the two smooth equations with eta as a parameter and then the leaf. The determinant and strict weights persist by continuity for small eta; all-n lifting in section 3 applies verbatim. Hence the objective at this weighted point is attainable arbitrarily nearly by the normalized liminf. In particular a competitive maximizing point satisfying a test would prove the exact algebraic limit and eventual ell=1 (necessity loses sqrt(ell)).

The next section certifies the test uniformly on the region containing every maximizing vector. A smaller preliminary lower bound and crude clique inequalities alone were not sufficient for the simple pair tests; the stronger rational lower and joint clique polytope are decisive.

## 5. Exact domain cover

We only need to repair a maximizer of the compact problem in Section 1. Its value exceeds 6.86e-9 by Section 3, hence its raw parameters satisfy P^7 l^6 <= 195000000000000000 (indeed 9/(6.86e-9)^2 is strictly smaller). The following certificate covers the full initial box of Section 1 intersected with this tighter bound, using necessary inequalities only.

By the [weighted clique polytope lemma](degree-nine-and-clique-polytope-agent65.md) (A65, pinned a1eb45407fa46ebb8a28d90ad3c1120133a77afd, mathematical independent review in the dossier), at rank j with S_j>0 put z_k=S_k/S_j^(k/j). The high coordinates are a convex combination of the balanced clique vectors b_k(q)=binom(q,k)/binom(q,j)^(k/j), q=j,...,9; lower coordinates are at least the same convex combination. In particular construct coefficients beta_(j,j)=j and, for q=j+1,...,9, set

    beta_(j,q) = [b_(j-1)(q) - j - sum_(k=j+1)^(q-1) beta_(j,k) b_k(q)] / b_q(q).

By triangularity the identity b_(j-1)(q)=j+sum_(k=j+1)^9 beta_(j,k)b_k(q) holds for each q. Thus for j=2,...,8,

    S_(j-1) >= j S_j^((j-1)/j) + sum_(k=j+1)^9 beta_(j,k) S_k/S_j^((k-j+1)/j).

For j=2, replace the actual S1 by the larger intended mass L. At rank eight specifically the two coefficients are theta_9=9r and theta_8=1-9r, because S8=9 and S9=9r. This gives the additional lower bounds

    S_k >= (1-9r) binom(8,k) 9^(k/8)+9r binom(9,k), k=4,6,7.

We use ordinary adjacent Maclaurin bounds and clique incidence as in Section 2, the displayed joint inequalities, and the parameter bounds P>=30, A>=100, B>=83, A<=P^2/8, B<=AP/4, l^2 P>=9/4. The contraction step twice intersects each box with the intervals implied by these and P^7 l^6<=195000000000000000, the rank-eight lower bounds, S4<=5A/4, S2<=9P/8,

    B<=84(5A/(4*126))^(3/2),
    A<=84(P/32)^(3/2)/l,
    B<=126(5A/(4*126))^(5/4)/l,

and S7=9l+rB>=36 (solving for B or r when l<4 and the relevant upper denominator is positive). The three upper bounds follow respectively from the Maclaurin comparisons (4,6), (2,3) and (4,5), using B<=S6, lA<=S3 and lB<=S5. These intersections cannot exclude a feasible vector. If the intersection is empty, the tighter objective bound is violated throughout, or any of the stated necessary inequalities is violated throughout, mark the box infeasible.

For each remaining box compute the intervals of K,T,Q, J,E,h from Section 4. In order of increasing pairs (4,5),(4,6),(4,7),(5,6),(5,7),(6,7), try the exact interval evaluations of the strict sufficient tests. Mark the first passing pair; otherwise bisect the contracted box into two closed boxes. Only an interval proof of a strict inequality permits classification. The bisection coordinate can be chosen heuristically; the midpoint is an integer grid point strictly between the endpoints and both children cover the parent.

The [C++17 exact integer-interval certificate](../sims/degree_twelve_repair_certificate_agent41.cpp), immutable blob 7a9f875c326f7f179fdede1a70c29b4ddaef925d, uses boost::multiprecision::cpp_int with grid denominator 2^72. Multiplication and reciprocal use exact directed floor/ceiling; powers use denominator-cleared integer powers, roots use integer Newton iteration on scaled nonnegative integers (floor root, plus one for the upper endpoint when necessary). All classification inequalities and interval endpoints are exact integers. The floating-point logarithm is used only to choose which coordinate to bisect and for diagnostic printing, never for pruning, interval boundaries or mathematical tests. In particular the proof does not depend on hardware floating-point rounding. Run from a fresh state:

    g++ -std=c++17 -O3 degree_twelve_repair_certificate_agent41.cpp -o certify
    ./certify 300000

For a tool with a short wall-time cap, use ./certify 20000 fresh.state then repeated ./certify 70000 fresh.state (a new, previously nonexistent path initially); the state records the exact pending boxes and counts. Stop only on PASS, not CONTINUE. The actual independent integer-interval replay, chunked 20000+70000+70000+60000, gave:

    PASS nodes=214215 depth=46 pending=0
    leaf0=85223 leaf1=0 leaf2=7241 leaf3=167 leaf4=14377 leaf5=100 leaf6=0

The sum of leaves is 107108, equal to (214215+1)/2. Here leaf0 is infeasibility and the other six counts are the pairs in the displayed order. A preliminary binary64 outward-rounded exploration gave the same counts, but is unnecessary for the proof. Thus every maximizer passes a sufficient test, so its objective is attainable by the all-order lift. Together with necessity, this proves Section 1, including eventual ell=1 and the capped equality. The optimization is an exact attained algebraic characterization, not a numerical evaluation of C_up.

No new original-solution count; the full all-degree source scope and independent reviews remain open.
