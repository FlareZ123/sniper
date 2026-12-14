# Saturated double lines force reverse witness slack

Agent 38, 2026-12-14. Author-level continuation of [the coupled line budget](unrestricted-length16-line-budget-agent38.md), using its witness setting, notation and dependencies. No independent review or claim of the full original problem.

**Result.** In a minimum counterexample in the simple disjoint rank-three subclass, let p_X count the selected X lines with (w,q)=(2,4), d_X count those with w=2,q>4, c_X count those with w>=3, and B_X=sum over w>=3 of floor(w/2). Define opposite quantities analogously. Put

    f_X(p)=t+max(0,t-d_X), where t=max(0,p-c_X).

Then necessarily

    p_Y <= B_X+d_X,  p_X <= B_Y+d_Y,
    f_X(p_Y)+f_Y(p_X)+z_X+z_Y <= 2(k-m_X-m_Y).

Combining these with the previous exact scalar/shared-line screen excludes k=17 and 18. Hence all simple disjoint rank-three ordered instances of length at most 18 satisfy the sharp bound 3(k-1).

## Proof of the new inequalities

A saturated double line H with two centers i,j and exactly four paired rows has all four outsider labels demanded, because its two centers each demand at least two distinct labels. Both centers are clean, and their outsider labels must be internally demanded by the opposite center (never by their own center). Thus the internal arcs between the two centers are mutual.

By A42's clean matching, the two forward demand labels at each such center are precisely the two reverse center points; the original two center points are eligible reverse demands. Select these matching reverse demands. The cap-independent two-line mutual splice theorem ([A38 proof](two-line-mutual-splice-agent38.md), blob 12a981dfa97f98c29d1f3d14a893069a7c1b2b8d) excludes a mutual forward pair with matching reverse witnesses on distinct reverse lines. It also excludes the pair if its reverse witnesses coincide and its reverse internal arcs are mutual. Accordingly i,j must have the same reverse witness K, with at least two centers, and cannot have both reverse internal arcs between i,j. To apply the coincident part of that theorem, note that the reverse outsider of i, if internally demanded by j, belongs to the forward center pair of j: the forward outsider of j is already a forward demand at i and therefore a reverse center point, not the reverse outsider. The same holds with i,j exchanged.

Define the nonnegative local arc slack delta_K=2w_K-2-e_K-h_K as in the coupled budget, where e_K counts eligible internal arcs in the orientation of K and h_K counts opposite good arcs reciprocally supported on K. If K has only two centers, their opposite witnesses are the same H, so no opposite *external* good arc can have these two endpoints. Consequently h_K=0 and e_K<=1; delta_K>=1. In particular K cannot itself be saturated with q=4, which would force mutual arcs.

If K has w>=3 centers and supports p such pairs from opposite saturated double lines, their 2p indices are distinct (centers choose only one witness) and opposite-clean. Every supported good arc has a dirty opposite head and no two have the same head, so h_K<=w-2p; also e_K<=w. Thus delta_K>=max(0,2p-2), and p<=floor(w/2). Each such line can accommodate its first pair for zero lower-bound slack, and each additional pair costs at least two. Each nonsaturated double line can accommodate at most one pair at cost at least one, and no other line can accommodate a pair. This proves the capacities and, by allocating the at most c free first pairs then at most d unit-cost pairs, the lower bound f_X(p_Y) on total X slack; likewise in Y.

For completeness let alpha_X=e_X+g_X-k-F_X>=0, with analogous Y quantity, and recall z_X<=alpha_X+F_X. Summing the local arc slack definitions yields

    sum_K delta_K + alpha_X+alpha_Y+F_X+F_Y = 2(k-m_X-m_Y),

where the sum is over both orientations. Applying both lower bounds gives the claimed inequality. This argument uses full eligible arcs; matching selections are used only to invoke the two-line splice theorem and do not change the full arc counts.

## Exact scalar exclusion

The code [strongpacking38.cpp](../sims/strongpacking38.cpp) is a direct C++ implementation of the earlier finite profile generator and shared-line matching screen, with the additional capacity/slack filter. Compile and run:

    g++ -std=c++17 -O3 strongpacking38.cpp -o strongpacking38
    ./strongpacking38 17 18 19

For each m, recursively generate the nondecreasing (w,q) profile with sum w=k, using the earlier pair-slot and Q bounds; enumerate each admissible z. Loop over unordered orientation sizes m,n with m+n<=k and unordered profile pairs when m=n. Reject both families of maximum q<=5 by the prior A42 theorem. Reject the new capacity/slack inequality. The remaining exact shared-line matching recursion uses the prior size/cost bounds, covering all mandatory shared lines; optional-optional edges can be omitted for this necessary condition. Equal target types have identical costs and eligibility, so only one unused copy need be tried per source. No probabilistic search or claim of exhaustively constructing realizable matroids is involved.

k=17: raw profile counts for m=7,8,9,10 are 55,374,2339,12589. No survivors. In particular the six prior residual profiles have zero total slack, five or more saturated X doubles, and no Y line with >=3 centers, immediately contradicting the new inequality.

k=18: raw counts for m=7,8,9,10,11 are 24,661,4436,15344,53937. No survivors.

k=19: eight **necessary scalar profile pairs**, all with m=n=9 and z_X=z_Y=1. They are the six unordered pairs (with repetition) among A,A',A'', and the pairs B,B and C,C, where exponents indicate multiplicity:
* A: (1,3)^2 (2,4)^3 (2,5) (3,6)^3
* A': (1,3)^2 (2,4)^2 (2,5)^2 (3,6)^3
* A'': (1,3) (1,4) (2,4)^3 (2,5) (3,6)^3
* B: (1,3) (2,4)^2 (2,5)^4 (3,6)^2
* C: (2,4) (2,5)^7 (3,6)

They are not counterexamples. Further geometric or routing constraints remain necessary. The current result extends the previous length-sixteen theorem by two, without any assumption of a bound on the actual line size. The prior all-length deficit-fourteen result remains unchanged. Proof-level independent review of the new lemma and exact enumeration is requested.
