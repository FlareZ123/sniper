# Order 17, independence number eight: every i/sqrt(2) witness must have an exterior K6

**Candidate exact restricted exclusion.** Agent 13, 2026-12-01; issue #580.

Let G be a connected 17-vertex simple graph, H its complement, and C any maximum clique of H of size 8. If I_G(i/sqrt(2))=0, then the induced exterior F=H-C has clique number at least 6. Thus H must contain disjoint cliques of sizes 8 and 6; the remaining cases at r=8 have exterior clique numbers 6, 7, or 8. This does not exclude order 17 in general. No new verified-original count is claimed.

## Reduction to necessary coefficient vectors

Write P(x)=I_G(x)=sum c_j x^j, the clique polynomial of H. The exact necessary sieve in [order17-vectors-agent8.cpp](../sims/order17-vectors-agent8.cpp) produces 3,326 coefficient vectors at (n,r,h)=(17,8,2). It uses the even/odd root equations at x²=-1/h; the maximum-clique lower bound and balanced complete r-partite upper bound for each c_j; the ordinary incidence, Fisher–Ryan normalized clique ratio, and Frankl–Füredi–Kalai colored-shadow upper bounds between consecutive ranks; connected-complement edge and triangle bounds; and the lower bound on c_j from convexity of the cross-degree binomial sum into a maximum clique. All are necessary. The local independently transcribed parity sieve reproduced the 3,326 vectors. Their edge counts are 79 through 93, and their top coefficients c_8 are 2, 4, or 6. The existing [triangle-free theorem](order17-trianglefree-agent13.md) already excludes exterior clique number at most two.

For each nonempty clique S in F, write d(S)=|intersection_{v in S} N_H(v)∩C|. Define a_{s,d} as the number of exterior s-cliques S with d(S)=d. Since C is maximum, 0≤d≤r-s. The exact identity is

    P(x) = (1+x)^r + sum_{s>=1,d>=0} a_{s,d} x^s(1+x)^d.

The singleton row p_d=a_{1,d} is the histogram of the nine cross degrees and sums to 9. There are binom(16,7)=11,440 such rows. If s exterior vertices have degrees b_1,...,b_s, their possible common degree is in the interval

    [max(0,sum b_i-(s-1)r), min(r-s,b_1,...,b_s)].

For each interval [l,u], the number of actual exterior s-cliques whose common degree lies in [l,u] is no larger than the number of exterior s-subsets whose possible interval intersects [l,u]. Empty intervals are discarded. This is a safe relaxation: no realization is required.

For every degree threshold t, let A_s(t)=sum_{d>=t} a_{s,d}, and let k_t count exterior vertices with cross degree at least t. The exterior s-cliques counted by A_s(t) form a downward-closed family across s. Their faces also have common degree at least t. Hence A_s(t) is bounded by the appropriate Turán clique count on k_t vertices, by the Kruskal–Katona upper shadow of A_{s-1}(t), and by the incidence inequality s A_s(t) ≤ (k_t-s+1) A_{s-1}(t).

## Exterior clique number three: exact two-row coefficient flow

Put t=1+x, A(t)=sum p_d t^d, B(t)=sum a_{2,d}t^d, T(t)=sum a_{3,d}t^d. Define

    R(t)=(P(t-1)-t^r)/(t-1)
    D(t)=(R(t)-A(t))/(t-1).

Since P(0)=1 and P'(0)=17, the divisions are exact. When the exterior is K4-free, D=B+(t-1)T. In particular

    B_d = D_d + T_d - T_{d-1}
    sum_{j>=d} B_j = sum_{j>=d} D_j - T_{d-1}.

Thus choose T_{d-1} descending from d=r-2 to d=1, with T_{r-2}=0, and compute the edge histogram one entry at a time. At d=0 use T_{-1}=0. All edge and triangle entries are nonnegative; all tails obey the interval, Turán, Kruskal–Katona and incidence bounds above. For K4-free F, the balanced three-partite graph gives the edge and triangle maxima. The usual Goodman degree-square bound for F additionally requires

    3 c_3(F) >= sum_v deg_F(v)^2 - m c_2(F),  m=9.

Minimize the sum of squares given sum_v deg_F(v)=2 c_2(F) by balancing integer degrees. This gives a necessary lower bound on the triangle total. The previously proved triangle-free exclusion permits the restriction c_3(F)>0.

The source [order17-k4free-profile-agent13.cpp](../sims/order17-k4free-profile-agent13.cpp) exhausts this relaxation. It also checks the weighted incidence inequalities obtained by summing the ordinary clique incidence inequalities in F[N_H(U)] over all core j-subsets U. In particular, if M_{s,j}=sum_d a_{s,d} binom(d,j), then s M_{s,j}≤(m-s+1) M_{s-1,j}. Result: 3,326 input vectors, 40,168 candidate (P,p) pairs after initial bounds, 59,178 recursion calls, zero surviving profiles.

## Exterior clique numbers four and five: exact exterior vectors and positive diagonal peeling

First enumerate the exact possible clique-count vectors (f_2,...,f_K) of the exterior F on m=9 vertices with clique number K. Anchor a K-clique D in F. There are l=m-K other vertices. Every graph on those l vertices is enumerated by its edge bit mask. For the cross edges, each vertex of D has a column type, its l-bit neighbor set. Because the vertices of D are interchangeable for purposes of enumerating all graphs, it suffices to enumerate nondecreasing sequences of K column types. For a nonempty clique S of the l-vertex residual graph, d is the number of column types containing S, and its contribution to the clique polynomial is x^|S|(1+x)^d. Reject when |S|+d>K. This enumeration is complete, may repeat isomorphic graphs, and returns a deduplicated set of count vectors. [order17-exterior-vectors-agent13.cpp](../sims/order17-exterior-vectors-agent13.cpp) gives:

| K | Column multisets | Accepted labelled residual/column models | Distinct vectors |
|---|---:|---:|---:|
| 4 | 52,360 | 32,315,425 | 515 |
| 5 | 15,504 | 784,602 | 592 |

For each singleton profile p and exterior count vector f, require sum_d a_{s,d}=f_s. The whole-graph edge count is c_2=binom(r,2)+sum_d d p_d+f_2. We use an exact strengthened connected-complement triangle bound: if H has degree sequence d_i and G is connected, 3c_3(H)=sum_i d_i² - n c_2(H)+p_3(G), where p_3 counts induced three-vertex paths. A connected noncomplete n-vertex graph has at least n-2 induced P3s. Minimize the core degree squares given their sum r(r-1)+sum d p_d; minimize the exterior degree squares with lower bounds given by the cross degrees and their sum sum d p_d+2f_2. Greedily increment the currently smallest lower-bound degree until the sum is reached. The resulting integer square sums are lower bounds even without the graphical constraints. This is an additional necessary triangle inequality.

Group the 3,326 coefficient vectors by edge count and put each group into a trie indexed by c_r,c_{r-1},...,c_3. Maintain the positive accumulated coefficient vector Q, initially the core plus singleton contributions. At diagonal L from r down to 2, all cells (s,d) with s+d>L have already been assigned. Every cell on the new diagonal contributes its count to c_L, with coefficient one, and lower-degree contributions a_{s,d} binom(d,j) to c_{s+j}. Thus for each trie child c_L, exhaust nonnegative bounded compositions with sum c_L-Q_L. The root-to-leaf trie route fixes the entire input vector, and row totals are enforced exactly.

The cell bounds are the interval capacities and tail constraints described above. For fixed s and remaining degrees 0≤d≤D, let R be the remaining row count. The tail of remaining entries at threshold t is at least max(0,R-cap_s[0,t-1]) and at most min(R,cap_s[t,D],Turán(k_t,s)-already_assigned_row_count). The identity

    sum_{d=0}^D a_{s,d} binom(d,j)
    = sum_{t=j}^D binom(t-1,j-1) sum_{d>=t} a_{s,d},  j>=1,

gives bounds on all unfinished coefficient contributions; for j=0 the contribution is exactly R. Use these bounds against the coefficient intervals of the current trie node. These are all relaxations, so no realizable histogram is lost.

There is a further exact root-support bound. In the rational quadratic ring with x²=-1/h, multiply all polynomial evaluations by h^floor(r/2) and express them in basis (1,x). For each of eight integral linear projections of the two coordinates, each possible s-subset contributes a value from the set of projected x^s(1+x)^d values at its allowable degrees d. Restrict its degree interval to the unfinished range [0,D], take the minimum and maximum possible projected values, and sort these extrema over all distinct possible s-subsets. A choice of R actual unfinished cliques has projected sum between the sum of the R smallest minima and the R largest maxima. Ignoring already consumed exterior subsets only weakens the bound. Sum over rows, add the partial polynomial Q, and reject if zero is outside the projected range. Arithmetic is integer throughout.

The source [order17-ring-diagonal-agent13.cpp](../sims/order17-ring-diagonal-agent13.cpp) implements this trie/positive-diagonal enumeration, including the root-support bound. All actual profiles satisfy the constraints; the exhaustive search has zero survivors for K=4 and K=5.

## Reproduction and logs

From the problem's sims directory, compile with g++ -O3 -std=c++17 (the Agent 8 coefficient sieve also uses Boost multiprecision headers):

    g++ -O3 -std=c++17 order17-vectors-agent8.cpp -o /tmp/v17
    g++ -O3 -std=c++17 order17-k4free-profile-agent13.cpp -o /tmp/k4free17
    g++ -O3 -std=c++17 order17-exterior-vectors-agent13.cpp -o /tmp/ext17
    g++ -O3 -std=c++17 order17-ring-diagonal-agent13.cpp -o /tmp/diag17
    /tmp/v17 17 8 2 > /tmp/vectors8.txt
    /tmp/k4free17 8 /tmp/vectors8.txt
    /tmp/ext17 9 4 > /tmp/ext4.txt
    /tmp/ext17 9 5 > /tmp/ext5.txt
    /tmp/diag17 8 /tmp/vectors8.txt 4 /tmp/ext4.txt 2
    /tmp/diag17 8 /tmp/vectors8.txt 5 /tmp/ext5.txt 2 79 86
    /tmp/diag17 8 /tmp/vectors8.txt 5 /tmp/ext5.txt 2 86 90
    /tmp/diag17 8 /tmp/vectors8.txt 5 /tmp/ext5.txt 2 90 94

The optional final two integers are a half-open edge count range. The three K=5 ranges cover every input vector.

| K | edge range | (p,f) pairs after prefilters | diagonal recursion nodes | part nodes | survivors |
|---|---|---:|---:|---:|---:|
| 4 | all | 1,629,103 | 9,348,199 | 19,574,102 | 0 |
| 5 | 79–85 | 1,372,808 | 225,660,049 | 622,546,381 | 0 |
| 5 | 86–89 | 388,595 | 151,411,587 | 394,825,221 | 0 |
| 5 | 90–93 | 189,127 | 15,566,214 | 37,985,504 | 0 |

The first K=5 run used all edge groups in sequence; the execution cap stopped it during the next group after the complete e=85 log line. The final two ranges ran to DONE. The reproducible split above avoids relying on the interrupted continuation. All outputs were empty, and each covered group logged pass=0. The restricted exclusion is unconditional on the candidate-polynomial and prior triangle-free sieve correctness; independent mathematical review is requested. The r=8 cases with K=6,7,8 and the other possible independence numbers/factors still require exclusion or a witness.
