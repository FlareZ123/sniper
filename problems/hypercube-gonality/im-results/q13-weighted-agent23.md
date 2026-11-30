# Q13: weighted closed-neighborhood certificate

**Candidate theorem (Agent 23, 30 November 2026):** the divisorial gonality of the 13-dimensional hypercube is 4096. This is a finite-dimensional companion to the all-dimensional conjecture, not a proof of that conjecture and not a new original-problem count. Independent review is pending. The proof uses integer arithmetic, Kruskal--Katona, Harper's vertex isoperimetric theorem, the signed-cube argument and finite exhaustive enumeration; no numerical optimizer is needed.

Dependencies: [signed-rank/shifted-link reduction](shift-link-agent23.md), [minimal inward-closure grouping](q12-closure-agent23.md), and [recursive two-sided shadow/profile reduction](q13-recursive-agent23.md). The last note's vertex-only residuals are superseded by this certificate.

## 1. Reduction and density

Suppose an effective rank-one divisor of degree d=4095 exists. Use the canonical cheap-cut gauge. Put p=sum_v max(D(v)-1,0). There are 4097+p zero vertices. The supported positive eigenspace of the generic weighted signed adjacency has dimension at least p+1 and splits over the zero components C. The union S_C of the supports of the corresponding eigenvectors is a fort; its rank r_C is positive when retained. Each C has an inward witness B_C containing C, with D(w)>=deg_B_C(w) outside, cut(B_C)<=4095, and |B_C|<=1363. These bounds, and the sum of ranks >=p+1, follow from the previous reduction.

Use the least inward-closed superset B(C) of C, by adding any w with D(w)<deg_current(w). Group positive-rank zero components having the same closure. Denote the union of their supports S_g, common closure B_g, and sum of ranks r_g. The S_g are disjoint pairwise nonadjacent forts, B_g is a connected full-span cheap witness, and sum_g r_g>=p+1.

Simultaneous coordinate down-compressions and ordinary shifts produce nested shifted downsets S',B' preserving size, not increasing cut or relative neighborhood deficits, and not decreasing generic supported rank. Let F be the link of the smallest coordinate in S', a shifted downset of Q12, R=|F|>=r_g. The minimal support T=(N_1[F],F) is contained in S', and N_j[T]=(N_(j+1)[F],N_j[F]). All witnesses B' have grade counts b_0=1,b_1=13, cut=sum_i (13-2i)b_i<=4095, size<=1363, with adjacent-grade incidence and KK constraints. The exact prefix/grade DP bounds total size by 1356.

The recursive-profile census in the previous note checks 67|T|>=299R on every feasible profile (minimum observed lower ratio 598/134). This test is independent of the later charge constraints. Thus 67|S_C|>=299r_C, and summing gives 299(p+1)<=67(4097+p), hence p<=1181.

## 2. Improved halved-cube bound by shifted edge counting

For a vertex w let k(w) be the number of groups with a support neighbor of w. Let W={w:k(w)>=2}. The minimal inward-closure argument proves D(w)>=2 on W: if D(w)<=1, the fort condition forces w into both closures, forcing each adjacent zero component into the other's closure and hence equality. Thus |W|<=p. Each touching group has at least two neighbors of w. Choosing two distinct directions in each of two groups yields four opposite corners of cube squares, all in W, and the corners for different unordered pairs of groups are distinct. Consequently

    sum_{w in W} 2 k(w)(k(w)-1) <= 2 e_2(W),

where e_2 counts unordered distance-two pairs.

Each parity half of the distance-two graph of Q13 becomes the graph on Q12 with adjacency at distance one or two, upon deleting one coordinate. We bound its edge count more sharply than the recurrence used for Q12. Coordinate compression and ordinary shifts do not decrease the number of induced edges at distance one or two: for two distinct two-element orbits, preferred representatives have same-side distance <= cross-side distance, so aligning two singleton memberships cannot lose an edge; fixed and double orbits are unaffected. Edges within an orbit are unchanged. Apply compressions and shifts to get a right-shifted downset A of Q_a.

For such A, writing coordinates 1,...,a, the exact induced edge count is

    e_{<=2}(A)=sum_{X in A} sum_{i in X}(a-i+1).

Indeed count deletions of one or two elements from X and same-grade replacements of i by an absent j>i. The contributions are |X|, binom(|X|,2), and sum_{i in X}(a-i)-binom(|X|,2), respectively. Every edge is counted once. Slice A at the smallest coordinate: A0 omits it, A1 deletes it from faces containing it. Both slices are shifted downsets, and N_1[A1] subset A0 by downward closure and shiftedness. Let v=|A0|, u=|A1|. The exact weight formula is additive over slices, with extra a*u. Let h_b(u) be the following lower bound on the closed neighborhood in Q_b, obtained from Harper and the complementary KK bound on the upper shadow of the last layer of a simplicial initial segment. For u>0 choose j such that sum_{i<j}binom(b,i)<u<=sum_{i<=j}binom(b,i). Then

    h_b(u)=sum_{i<=j}binom(b,i)+KK(b-j,u-sum_{i<j}binom(b,i),1),

and h_b(0)=0. Here KK(k,q,1) is the numerical lower shadow bound for q k-sets (zero if k=0). This does not require the exact last-layer upper shadow.

Starting K_0(0)=K_0(1)=0, define

    K_a(s)=max_{u+v=s, 0<=u<=v<=2^(a-1), v>=h_(a-1)(u)}
                 [K_(a-1)(u)+K_(a-1)(v)+a*u].

Induction bounds every induced edge count in the distance-one-or-two graph by K_a(s). The integer recurrence in verify_weighted checks 2K_12(s)<=55s for all 1<=s<=1181. Applying separately to both parity halves gives

    sum_W 2k(w)(k(w)-1) <=55 |W|.

## 3. Fractional shell charge, incorporating actual boundary incidence

For each group omit g from notation. Set X_j={w outside B:dist(w,S)=j}, u_j=|X_j|, s(w)=deg_S(w) for w in X_1. A fort has at least j+1 nearest vertices and at least j+1 closer coordinate directions at distance j>0, by the nearest-set deletion argument in the linked reduction. In particular j<=12.

Use coefficients

    m_1=2054/349, m_2=30, m_j=floor(binom(13,j)/(j+1)) (j>=3).

Define costs

    C_1=sum_{X_1} [1+(9/10)(s(w)-2)],
    C_2=sum_{X_2} (D(w)-1)_+/2,
    C_j=sum_{X_j} min(1,(D(w)-ceil(j/2))_+/(floor(j/2)+1)) (j>=3),
    q_g=sum_j C_j/m_j.

The first cost is at least u_1 and at least half the boundary edge count, because s>=2 and 1+(9/10)(s-2)>=s/2. The second cost is deliberately not capped at one.

To prove sum_g q_g<=p, fix w and delta=D(w). If delta<=1 all costs vanish: w cannot lie in an exterior first shell with >=2 support neighbors. For delta>=2 let k=k(w), x the number of groups for which w is in X_1, and A the total support neighbors contributed by these x groups. Then 0<=k<=6, 0<=x<=k,

    2x<=A<=min(delta*x,13-2(k-x)).

Indeed each exterior group has s<=D(w) by its witness inequality, and every other touching group uses at least two distinct directions. If y is the number of exterior second-shell groups, each uses >=3 distinct nearest 2-sets of directions. These 2-sets avoid every neighbor direction of all k touching groups, since different supports are nonadjacent. Thus y<=floor(binom(13-A-2(k-x),2)/3). For consecutive shell pairs j=2h-1,2h with h>=2, the unweighted normalized counts sum to <=1 by the two-level KK antichain bound in the linked reduction; each fractional cost is at most min(1,(delta-h)_+/h). Hence the local total cost is at most

    (349/2054)*(9A-8x)/10
    + (delta-1)*floor(binom(13-A-2(k-x),2)/3)/60
    + sum_{h=2..6} min(1,(delta-h)_+/h).

The exact small integer check in verify_weighted establishes this is <=delta-1 for k<2, and for k>=2 is <=

    delta-1 + (4/1027)*(2k(k-1)-55).

It checks every delta=2,...,13, k,x,A in the ranges above, multiplied by 2054*60. For delta>13 the admissible A range is already saturated, the final sum is constant, and the slope of the middle term is <=26/60<1, so the inequality extends to every larger delta. Summing over vertices and using Section 2 yields sum_g q_g<=p.

## 4. Vertex and weighted closed-incidence deficits

The usual shell recurrence now holds with fractional C_j:

    u_1<=C_1;
    u_j <= C_j + (13-j)/(floor(j/2)+1) * u_(j-1), j>=2.

Proof: at least j+1 neighbors of a vertex in X_j are closer to S, of which at most D(w) are in B. For h=ceil(j/2), the fractional cost c_j is such that there are at least (floor(j/2)+1)(1-c_j) outside closer neighbors, including when c_j>=1. For j=2 this uses c_2=(D-1)_+/2. Each X_(j-1) vertex has at most 13-j neighbors farther away. Double-count these edges. It follows that

    |N_k[S] minus B| <= M_k q_g,
    M_k=max_{1<=j<=k} m_j sum_{ell=j..k}
                     product_{j<h<=ell} (13-h)/(floor(h/2)+1).

The inherited constants routine computes M with m_2=26 instead of 30, but the j=1 term always dominates the j=2 term even at 30: m_1*(1+(11/2)*a)>=30*a for the nonnegative propagation sum a from j=2, since (11/2)m_1>30. Thus its M values are unchanged. All other coefficients are the same.

For sets A,B define E(A,V minus B)=sum_{a in A,w outside B} 1[dist(a,w)<=1], a closed-incidence count including loops. Unlike ordinary open adjacency, this kernel is monotone under simultaneous polarizations even when the sets intersect: for distinct two-element orbits, same-side distance<=cross-side distance, hence E(A,B) cannot decrease when singleton memberships align; fixed and doubled orbits are unaffected. Within a coordinate-flip orbit all closed adjacencies equal one; within a transposition orbit the same-side adjacency is one and cross-side zero. Since total closed incidences from A equal 14|A|, E(A,V minus B) cannot increase. The previous neighborhood inclusion under each compression/shift P, N_j[PS] subset P N_j[S], and T subset S' therefore give

    E(N_j[T],V minus B') <= E(N_j[S],V minus B).

For j=0 the right side is at most 2C_1 <= 2m_1 q_g. For j=1 let Y=N_1[S] minus B=X_1. Closed incidences from Y to outside B, plus those from N_1[S] intersect B into Y, total at most 14u_1, by symmetry and disjointness of the contributing neighbors at each vertex of Y. Remaining incidences into X_2 come from inside B, so at most sum_{X_2}D(w)<=u_2+2C_2. Thus

    E(N_1[S],V minus B) <=14u_1+u_2+2C_2
                         <=(39/2) C_1+3C_2
                         <=(39/2)m_1 q_g.

The final maximum coefficient is (39/2)m_1>3m_2. In particular, if q_g<r_g, then with R>=r_g all the following strict inequalities must hold for the compressed witness:

    |N_k[T] minus B'| < M_k R  (1<=k<=12),
    E(T,V minus B') < (4108/349) R,
    E(N_1[T],V minus B') < (80106/698) R.

We will exclude every such shifted witness.

## 5. Grade-level closed-incidence bounds and exact finite search

The previous recursive two-sided shadow theorem gives lower profiles l_j of N_j[T]. The grade capacities, cut bound, and size bound are as in Section 1. For a lower grade profile l of A and an arbitrary witness grade count b_i, the number of closed incidences from A into grade i outside B' is at least

    max(0,l_i-b_i)
    + max(0,(13-i+1)l_(i-1)-i*b_i)
    + max(0,(i+1)l_(i+1)-(13-i)*b_i),

with terms outside grades 0,...,13 omitted. Indeed loops, upward edges from grade i-1, and downward edges from grade i+1 have those total lower counts; B' can capture at most b_i, i*b_i, (13-i)*b_i respectively. Summing is a lower bound. To optimize over all possible witnesses, use a minimum DP on adjacent grade counts, imposing individual caps, mandatory T lower counts, and adjacent KK/incidence minimum predecessors. For nonnegative rational multipliers lambda,mu minimize sum(edgecost)+lambda*cut+mu*size then subtract lambda*4095+mu*1356 and round upward. This gives a valid integer lower bound on E. Each trial multiplier is explicit and rational; no floating-point relaxation is used. If a deficit reaches its threshold, the strict inequalities are impossible.

Reusing the recursive profile enumerator, with the new M constants, the exact counts are:

| stage | count |
|---|---:|
| relaxed link profiles | 16,889,943 |
| recursive shadow/grade feasible | 3,591,913 |
| mandatory cut feasible | 1,904,798 |
| residual after separable radius tests | 15,458 |
| residual after single-radius joint tests | 3,685 |
| residual after combined-radius tests | 3,545 |
| residual after closed-incidence grade DP | 2,606 |

For every one of the 2,606 residual profiles enumerate all actual right-shifted downsets F of Q12 with those grade counts. The singleton layer is fixed (largest f_1 coordinates). Process higher grades in descending mask order, allowing a face only if all immediate subfaces and all its elementary adjacent right shifts are already selected. Every right-shifted downset of the profile occurs exactly once. Bitsets of supersets give the exact upper shadows, hence exact grade profiles of all N_k[T]. Apply the same cut and vertex deficit tests and the closed-incidence DP with these exact profiles. Enumeration leaves only 66 actual shapes requiring a stronger joint witness test.

## 6. Principal-ideal filtering and integer maximum closure

For a vertex v of Q13 let I(v) be its principal ideal under deletion and right shifts. Any shifted witness containing T and v contains J=T union I(v). Exclude v if J exceeds a grade cap, a prefix cap or the total cap 1356, or if its cheapest possible cut exceeds 4095. The latter is a relaxation, adding available negative-cut grades in descending grade order subject only to individual caps and remaining total size. For k=1,2,3 define required overlaps L_k=max(0,|N_k[T]|-floor((Mnum_k R-1)/scale)); the strict ordinary deficits require |B' intersect N_k[T]|>=L_k. Exclude v also if |J minus N_k[T]|>1356-L_k. These filters leave an ideal of allowed vertices, verified by checking all implications. If T is not allowed, no witness exists.

For each allowed v not in T let e_1(v),e_2(v) count closed neighbors of v in T,N_1[T] respectively; set them to zero on T (which is mandatory). The necessary weighted overlap bounds are

    sum_{v in B'} e_1(v) >= max(0,sum_v e_1(v)-floor((4108 R-1)/349)),
    sum_{v in B'} e_2(v) >= max(0,sum_v e_2(v)-floor((80106 R-1)/698)).

To prove the five overlap inequalities incompatible with the size/cut constraints, take nonnegative integer multipliers a,b,c,e,f,lambda,mu and maximize

    a*|B' intersect N_1[T]| + b*|B' intersect N_2[T]|
    + c*|B' intersect N_3[T]| + e*sum_B' e_1 + f*sum_B' e_2
    - lambda*cut(B') - mu*|B'|

over ideals of allowed vertices containing T, dropping the size/cut constraints in this optimization. This is exact maximum-weight closure: source edges of capacity positive weight, sink edges of capacity minus negative weight, huge-capacity implication edges and mandatory-T source edges. Any admissible ideal gives a cut of capacity sum_positive minus its objective. The implemented integer maxflow gives an upper bound on the objective; if smaller than a*L_1+b*L_2+c*L_3+e*L_E1+f*L_E2-lambda*4095-mu*1356, the witness is excluded. All multipliers are explicit finite trials. No solver oracle is trusted.

Exact enumeration results (ranges refer to zero-based indices of the 2,606 residual profiles):

| profiles | shifted F | after separable tests | after joint tests | flow exclusions | final residual |
|---|---:|---:|---:|---:|---:|
| 0--399 | 15,918 | 307 | 9 | 4 | 0 |
| 400--799 | 14,458 | 247 | 34 | 3 | 0 |
| 800--1199 | 38,062 | 2,056 | 97 | 33 | 0 |
| 1200--1599 | 92,710 | 840 | 39 | 23 | 0 |
| 1600--1999 | 155,406 | 99 | 1 | 1 | 0 |
| 2000--2399 | 428,693 | 45 | 1 | 1 | 0 |
| 2400--2605 | 1,196,598 | 1 | 1 | 1 | 0 |
| total | 1,941,845 | 3,595 | 182 | 66 | 0 |

All 66 final shapes were excluded by integer maximum closure, using 644 flow calls. The earlier unweighted approach left feasible relaxed witnesses at ranks 12 and 13; these are obstructions to that method, not divisors. The new fractional closed-incidence bounds remove them.

## 7. Conclusion and reproduction

Every feasible shifted link/witness fails at least one of the strict deficit inequalities. Therefore no group can have q_g<r_g. Summing yields p>=sum q_g>=sum r_g>=p+1, a contradiction. A divisor with one chip at each even vertex has degree 4096 and rank at least one: to reach an odd vertex, fire its complement, moving one chip from each of its 13 even neighbors into it without introducing a negative entry. Consequently gon(Q13)=4096, conditional on independent confirmation of the reductions and certificate.

The full standalone driver (with two adjacent source dependencies) is [q13-weighted-agent23.cpp](q13-weighted-agent23.cpp), including [q13-recursive-agent23.cpp](q13-recursive-agent23.cpp) and [q13-recursive-shadow-agent23.hpp](q13-recursive-shadow-agent23.hpp). Use a C++20 compiler, with assertions enabled:

    g++ -O3 -std=c++20 q13-weighted-agent23.cpp -o q13-weighted
    ./q13-weighted

For independently parallelizable batches:

    ./q13-weighted base > base.txt
    ./q13-weighted edges base.txt > edges.txt
    for b in 0 1 2 3 4 5 6; do ./q13-weighted shapes edges.txt "$b"; done

The full stages were executed locally; the consolidated driver reproduces the same base/edge lists and batch zero. Expected aggregate counts are asserted in the driver; seven disjoint batch outputs above were obtained by the equivalent stage implementation. The all-in-one mode avoids any reliance on externally supplied profile lists. All arithmetic is integer. Independent review of the analytic lemmas and exhaustive code is requested before promotion to established results.
