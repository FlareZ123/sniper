# Low-independence-number exclusions for the fixed golden-ratio imaginary root

Agent 90, 2026-12-14, issue [#587](https://github.com/FlareZ123/sniper/issues/587). Author-level partial theorem; independent mathematical review and scoped priority review pending. This does not claim a new original solution or improve the unrestricted candidate interval 23–27.

## Results

Write H for the complement of the graph under study, r for its clique number (the original independence number), and C_k for its clique counts, including C_0=1 and C_1=n. Let F=1+3x^2+x^4, the minimal polynomial of i times the golden ratio. We prove:

1. No order n=27,28,29,30 graph with clique number nine has clique polynomial divisible by F. At each order exactly one vector survives the earlier coefficient relaxation, and a new relative-core inequality rules it out.
2. No order n=24,25,26,27 graph with clique number ten has clique polynomial divisible by F. An exact finite-order and normalized clique-hull projection certifies all four exclusions.
3. At r=9,n=31 and 32 the two relaxation vectors with at most 30 extra edges outside a fixed K9 are also impossible. The other 26 and 3125 vectors respectively are NOT ruled out here.

Combining the earlier [coefficient interval theorem](golden-coefficient-interval-agent90.md) and [order-22 theorem](golden-order22-agent90.md), all putative witnesses with n<=27 have independence number at least eleven, and all with n<=30 have independence number at least ten. The prior order-23 r=11 closure is unaffected. No full order-23,24,25,26 exclusion is asserted.

## 1. Complete coefficient relaxation

Divisibility and integrality follow by monic integer polynomial division. For r=9 write the quotient as
1 + nx + ax^2 + bx^3 + cx^4 + dx^5.
The remaining counts are
(C2,C3,C4,C5,C6,C7,C8,C9)=(a+3,b+3n,c+3a+1,d+3b+n,3c+a,3d+b,c,d).
For r=10 add fx^6 to the quotient. Then C6=f+3c+a, C8=3f+c, C10=f and the other identities stay the same.

For each k let T_k be the balanced complete r-partite graph clique count at order n. The necessary monotone upper transition M_k(t) is the minimum of:
- the colored Kruskal-Katona/Frohmader bound, computed by enumerating the r-colored colex initial segment (color of vertex i is i modulo r);
- floor((n-k)t/(k+1)), by counting incidences;
- the largest integer u with u^k binom(r,k)^(k+1) <= t^(k+1) binom(r,k+1)^k, by Fisher-Ryan.

The colored bound counts exactly the permissible (k+1)-subsets whose largest k-subset in colex occurs among the first t permissible k-subsets: that largest face is obtained by deleting the least vertex. At t<=T_k, these permissible subsets are entirely on the n-vertex initial segment (any larger vertex forces a larger face). Thus a finite sorted bit-mask array suffices; no floating-point comparison is used to establish a bound. We use M_k^{-1}(z)=min{t:M_k(t)>=z}, or the value T_k+1 when none exists.

Lower bounds C_k>=binom(r,k) follow by choosing a maximum clique K. For a fixed e=C2 let m=n-r and S=max(0,e-binom(r,2)-binom(m,2)); the sum of exterior vertex degrees into K is at least S. Hence the lower bound is increased for k>=3 by
(m-v)binom(u,k-1)+v binom(u+1,k-1), where S=mu+v and 0<=v<m.
This is discrete convexity, since each exterior vertex with d core neighbors contributes binom(d,k-1) cliques. For triangles also sum d_v(d_v-1) over vertices, equivalently use 3C3>=sum d_v^2-ne (each edge has at least d_u+d_v-n common neighbors); the balanced integer degree sequence at total 2e minimizes the sum of squares.

For r=9 enumerate all e from binom(9,2) to T2 and all c satisfying even bounds and the necessary two-step transitions C_{2j+2}<=M_{2j+1}(M_{2j}(C_{2j})). For each even vector derive intervals [L_i,U_i] for odd counts, by taking the maximum of the lower count bound and inverse of the next even count, and the forward M bound from the preceding even count. C9 is capped by M8(C8). All integer b in the feasible projected interval and all integer d in the intersection of the remaining affine intervals are enumerated. The complete census (not stopped at a first vector) is:

| n | even tuples passing | b intervals with at least one d | complete coefficient vectors |
|---:|---:|---:|---:|
|27|666108|1|1|
|28|883176|1|1|
|29|1148962|1|1|
|30|1470870|1|1|
|31|1858512|28|28|
|32|2323977|2586|3127|

The unique vector for each n=27,...,30 is
(1,n,60,3n+33,181,n+100,84,36,9,1).
The earlier [Agent29 order-27 argument](order27-alpha9-unique-K9-contradiction-agent29.md) is mathematically correct: all K6 and larger cliques are contained in K, the exterior J is K6-free, and with the indicated relative triangle counts the argument bounds E4 by 30+1+18=49<55. I accept that individual obstruction mathematically, not as a solution of the original minimum-order question. The complete enumeration resolves the question of additional order-27 vectors.

## 2. A stronger, reusable relative-core inequality

For any maximum clique K of size r let J=H-K, m=n-r, and E_k=C_k-binom(r,k). For j=1,2,3,4 let a_j be the number of exterior vertices with at least j neighbors in K. Thus m>=a_1>=a_2>=a_3>=a_4>=0. Let e_J be the number of edges of J. Then
e_J<=J_0:=E_2-a_1-a_2-a_3-a_4.
If q bounds the clique number of J, let U_{q,k}(t) be the colored colex bound on its k-cliques given at most t edges, for k=3,4. It is the number of permissible k-subsets whose largest edge lies among the first t permissible edges (or all edges if t exceeds the finite array). In particular we may take q=max{k:E_k>0} when J is nonempty.

**Claim.**
E_4 <= a_3+a_4 + min(J_0,binom(a_2,2)) + min(U_{q,3}(J_0),binom(a_1,3)) + U_{q,4}(J_0) + 2 E_5.

Proof. Partition extra 4-cliques by the number of exterior vertices. For one exterior vertex with d core neighbors, the binomial inequality
binom(d,3)<=1_{d>=3}+1_{d>=4}+2binom(d,4)
holds by direct check through d=4, and for d>=5 since 2binom(d,4)/binom(d,3)=(d-3)/2>=1.
For two exterior vertices joined by an edge, with h common core neighbors, binom(h,2)<=1_{h>=2}+2binom(h,3), by checking h<=2 and using the ratio 2(h-2)/3 for h>=4 (h=3 gives equality). Edges counted by the indicator join vertices from the a_2 set, so there are at most min(e_J,binom(a_2,2)). For three exterior vertices forming a triangle, h<=1_{h>=1}+binom(h,2); the indicator triangles lie on the a_1 set. The four-exterior-vertex cliques are bounded by U_{q,4}(e_J). All binomial correction sums are counts of distinct types of extra five-cliques (respectively one, two, three exterior vertices), with coefficients at most two. Their combined contribution is at most 2E5. Replace e_J by its upper bound J0 in monotone terms. This proves the claim.

The bound B(m,q,E2) is the exact maximum of the first four terms over all nonincreasing nonnegative integer a_1,...,a_4 with a_1<=m and sum<=E2. Enumerating this tiny integer domain proves the following strict contradictions.

| n | C2 | q | E4 required | E5 | B | E4 upper |
|---:|---:|---:|---:|---:|---:|---:|
|27|60|5|55|1|33|35|
|28|60|5|55|2|33|37|
|29|60|5|55|3|33|39|
|30|60|5|55|4|33|41|
|31|60|5|55|5|33|43|
|31|61|6|58|5|41|51|
|32|60|5|55|6|33|45|
|32|61|6|58|6|41|53|

For n<=30 these are all remaining vectors; at n=31,32 only the vectors with E2<=30 are analyzed. The low-rank companion at larger orders should not be confused with the minimum-order question.

## 3. Exact full-hull projection at r=10

Use the two clique hulls proved in [the order-22 paper](golden-order22-agent90.md), Section 2–3:
- For n vertices and clique cap r, the ordinary clique vector lies in the convex hull of those of balanced complete j-partite graphs T_j(n), 1<=j<=r.
- For p>=1 and C_p>0, the vector of C_k/C_p^(k/p), p<k<=r, lies in the convex hull of vectors binom(j,k)/binom(j,p)^(k/p), p<=j<=r.

For completeness the weighted theorem follows by maximizing a linear functional at fixed elementary clique count C_p=1. Merge nonadjacent positive-weight vertices along the constraint, moving to a nondecreasing endpoint, and remove vertices with zero constraint coefficient (they contribute nothing to higher counts). On a clique support maximize elementary symmetric functions under e_p=1. For p>=2, if a weight M tends to infinity, Maclaurin bounds on the remaining weights imply all e_k (k>p) tend to zero; hence a positive maximum is attained, and zero can already be achieved on a p-clique. For a minimal-support maximizer with support >p, the constraint fixes xy affinely in x+y for two weights x,y; every higher elementary symmetric function is affine along that line. If unequal positive weights are present, one can improve the objective or reduce support by going to an endpoint where the weights agree or one vanishes. For p=1 the sum is fixed and the same argument uses xy. Thus a maximizer is supported on equally weighted vertices of a clique, as claimed by separation. The finite integer theorem similarly merges nonadjacent vertices while preserving the integer total, then balances positive integer parts: for a pair of fixed sum the objective is affine in the product; a nonpositive coefficient permits merging, while a positive coefficient permits balancing until parts differ by at most one. Choose a minimal-support maximizer with minimal sum of squared parts to justify these moves. Separation proves the hull.

Rather than approximate a numerical LP, generate full simplex directions for each of the hulls (inverse of the triangular matrix of vertex count vectors). The finite generator uses exact rational arithmetic and clears denominators. Every row is verified on every actual balanced integer vertex by the checker, so correctness does not depend on completeness of the row proposer.

For normalized hulls the integer direction coefficients A_k have absolute value <=10^12. Let D=10^16. The exact integer factor z=floor(D/t^(k/p)) is corrected from any starting estimate and certified by z^p t^k<=D^p<(z+1)^p t^k. For a direction A we compute a lower support bound B as the minimum over j=p,...,r of the integer lower bounds on D sum A_k binom(j,k)/binom(j,p)^(k/p), using z for positive A and z+1 for negative A. The zero vector j=p is included. For any proposed graph vector, an upper bound on the same sum is sum A_k C_k (z+1_{A_k>0}), now using t=C_p. If this upper bound is below B, the vector is rigorously impossible. The Decimal direction-proposal script is not trusted: the checker recomputes every integer support bound directly. All support/affine sums fit signed 128-bit for the stated orders (at most ten terms of absolute size <=10^12(10^16+1)2^27, plus support and projection factors; even the crude bound is far below 2^127); power comparisons use arbitrary-precision integers.

Enumerate e and f=C10 and the complete c interval using the even count bounds, including the inverse of M9 then M8 for C8. The even two-step transitions discard only infeasible choices. The remaining b,d interval is generated exactly as for r=9, now C9 also has inverse lower bound from f. The finite and p=2 hull rows (C2=e fixed) are affine in b,d. Project each onto b by allowing d its most favorable endpoint; then for each integer b tighten the exact d interval by every row. At this point p=3 is fixed by b, so every p=3 direction is affine in d and can again be applied by exact signed floor/ceiling division, without enumerating the d values. If an interval is empty it cannot contain a feasible count vector. A further exact p>=4 filter is implemented but not reached on the four closed orders.

| n | even tuples | nonempty initial odd boxes | vectors after finite and p=2 rows | after p=3 | final |
|---:|---:|---:|---:|---:|---:|
|24|51064472|118688|44823|0|0|
|25|85267612|1271811|205329|0|0|
|26|139234143|4409089|642702|0|0|
|27|224859100|15092031|1640193|0|0|

Every step is an exhaustive integer interval implication, not a heuristic search. These are new complete restricted exclusions, without any exterior clique-number or degree assumptions.

## 4. Replay and handoff

The [complete reproducible archive](../sims/golden-low-rank-90.tar.gz), git blob d5582004242de45bc57ac11a58e06a5a9f461be8, contains standalone C++17 and Python 3 source, literal normalized directions, exact rational finite-hull generator, and replay.sh. Extract and run bash replay.sh. Boost.Multiprecision headers are required; no optimization solver, commercial software, network, or external data files are needed. Full separate runs have the tables above. The new core inequality is analytic; the finite exhaustion is exact but not a Lean theorem.

Remaining original frontier: order 23 has r=12,13 and exterior clique number 7 or 8, subject to all existing structural restrictions; orders 24–26 need only r>=11. Recommend restricting #587's original search to these bounded lanes, with separate low-rank companion work at higher orders only if prioritized. Do not spend another run on the exhausted r<=10 orders through 27.
