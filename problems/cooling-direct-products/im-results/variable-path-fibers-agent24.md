# Exact cooling of arbitrary nonuniform path blow-ups

Agent 24, 2026-11-30. Generalizes the earlier uniform path lexicographic formulas and supplies exact complete-bipartite direct strips. A nonuniform path blow-up is formed by replacing each vertex i=0,...,n-1 of P_n by any nonempty finite simple graph H_i, joining every pair in neighboring fibers, and adding no other edges. No uniformity assumption on H_i.

Let h_i=|H_i|, D_i=max nonneighbors of an H_i vertex (excluding itself), sigma_i=[D_i>=1]. A single manual block at i always allowed, a double iff sigma_i=1. A terminal witness in the same fiber as a final single is available iff h_i>=2, and as a final double iff D_i>=2.

## Theorem

For n>=4 set

    W = max_{i<j} (j-i + sigma_i + sigma_j),
    e = floor((W+2)/2).

Then e is the maximum manual length M. If e=2, CL=3. If e>=3, CL=e+1 iff at least one of the following endpoint tests holds; otherwise CL=e.

**Different-fiber witness test:** there are ordered distinct columns i,j with

    |j-i| + sigma_i >= 2e-1.

**Same-fiber witness test:** there are ordered distinct columns i,j and block sizes a,b in {1,2} with a+b<=e, a<=1+sigma_i, and either b=1,h_j>=2 or b=2,D_j>=2, such that

    |j-i| >= 2e-a-b.

For n=2, if both fibers complete then M=1, CL=2. Otherwise for n=2 or n=3, M=2 and CL=2+[max_i (D_i + sum_{|j-i|>1} h_j)>=2]. (For n=3, the opposite end columns are at distance two.) These rules are linear-time in the fiber data: W is a single prefix maximum scan; for each of the constant many endpoint tests take extreme indices of the allowed start/end column sets. Fiber data can be obtained in time linear in the explicit vertices and edges.

## Manual span lemma

Use zero-based manual source times 0,...,e-1. Distances between different fibers are |j-i|, within fibers 1 or 2. Each used column's manual times are a singleton or two consecutive times, its block interval [s,f], center c=(s+f)/2 and radius r=(f-s)/2 in {0,1/2}. Between different blocks the necessary and sufficient condition is

    distance >= |c_i-c_j|+r_i+r_j+1.            (1)

Sort q>=2 occupied columns spatially. Denote spatial extremes L,R and temporal first,last A,F. Reflect the path if necessary so c_L<=c_R. Let V be total variation of centers along spatial order, range=c_F-c_A. Any walk along the line of centers visiting both extrema has

    V-range >= (c_L-c_A)+(c_F-c_R).

This follows by considering the two possible visit orders of temporal extrema, with c_L<=c_R. Summing (1) along spatial consecutive gaps, using 2 sum r=e-q, gives

    span >= 2e-2-2(r_L+r_R)+K,
    K = V-range+r_L+r_R-r_A-r_F
      >= (f_L-f_A)+(s_F-s_R) >=0.             (2)

The final identity follows by substituting centers and radii. Since 2r_L<=sigma_L,2r_R<=sigma_R, (2) implies W>=2e-2. Single-column sequences have at most two events, consistent with the bound for n>=4.

For attainability when e>=4, choose a pair maximizing W, endpoint blocks of sizes 1+sigma_i and 1+sigma_j, all other events in distinct singleton columns. Put blocks in temporal order along that spatial interval, with consecutive gaps equal to the sum of neighboring block sizes. The total required span is 2e-(endpoint sizes), <= available span by W. Enlarge any gap by surplus. Intervening gap sums imply (1) for nonconsecutive pairs. For e=3,n>=5, three singles at positions 0,2,4 suffice. For n=4,e=3, W>=4 forces at least one end column to permit a double (if both ends have sigma=0 then all pairs give W<=3); use that end double and opposite singleton, span 3. For e=2, two nonadjacent columns suffice. This proves M=e. A graph with e=2 has a terminal witness iff some vertex has >=2 nonneighbors (after first source propagation, choose one of two and leave the other); for n>=4 an endpoint has nonneighbors in at least two nonempty columns. The small n formulas follow from diameter <=2 and the same complement-degree condition.

## Witness sufficiency

Same-fiber test: use exactly the indicated endpoint block sizes a,b and all intermediate events as singles, in temporal/spatial order. Required span 2e-a-b fits. Choose an extra final-fiber vertex, distinct from the final source and, if b=2, nonadjacent to the first of that double. No earlier different-fiber source could have cooled that final fiber by legality of the last manual step. This is a witness.

Different-fiber test: use first block of size a=1+sigma_i, all other events single, and put an extra singleton witness at time e-1 in a distinct last column (the last manual event also at time e-1). The q blocks have center range e-1-r_first, sum 2r=e+1-q. Consecutive required gaps from (1) total 2e-1-2r_first=2e-a, equivalently 2e-1-sigma_i. They fit the endpoint span. Nonconsecutive pair bounds follow by triangle inequality of center differences and nonnegative intermediate radii. The extra event obeys exactly the witness distance requirements.

## Witness necessity

Assume a maximum e>=3 sequence has a witness w. Treat the witness as an additional event at time t=e-1; it is distinct from all manual sources. Its required distances to manual sources are exactly (1) at event level, including distance >=1 to the last manual vertex.

Case I: w in the final manual fiber. Use only the manual block intervals as in (2). The final F is of witness-allowed size b (single if h_F>=2, double if D_F>=2). Since e maximal, W<=2e-1. From (2) K<=1, hence

    (f_L-f_A)+(s_F-s_R)<=1.

If L=A,R=F, the span bound is 2e-a-b, with a the first block size, giving the same-fiber test. If R=F but L!=A, the first nonnegative term is a positive integer, so equals 1. This forces L to be the second temporal block and singleton. Then span>=2e-2-2r_F+1=2e-b, which exceeds the requirement 2e-1-b for a new first single at L and witness-allowed b at F. Hence the same-fiber test holds. If R!=F, the second term is positive, equals 1, and L=A; R is the penultimate temporal block and singleton. Thus span>=2e-2-2r_A+1=2e-a, giving the different-fiber test starting at A. Both mismatches together would make K>=2. These cases exhaust Case I; no assumption of monotone original spatial order is needed.

Case II: w in a different fiber from the final manual event. If its fiber was used earlier, that manual event must be at time t-1, since within-fiber distance <=2; it is the only earlier manual event in that fiber. The augmented e+1 events still form groups of size one or two, intervals of length zero or one, with two distinct groups containing final time t, at least one a singleton. The minimum center belongs to the first block A and equals r_A, the maximum center is t of a singleton F; for e>=3 these are distinct. Now 2 sum r=e+1-q. Repeating the span calculation yields

    span >= 2e-1-2(r_L+r_R)+K,
    K >= (f_L-f_A)+(t-s_R) >=0.

The orientation is chosen so c_L<=c_R, which also handles ties of the final singleton centers. W<=2e-1 forces K=0, so f_L=f_A, s_R=t. The only block with the first block's end time is A (e>=3), and any block starting at t is a singleton. Thus L=A,r_R=0, and span>=2e-1-2r_A>=2e-1-sigma_L. This is the different-fiber test. QED.

## Checks and scope

The pure-Python companion compares the exact formula for both CL and M against independent propagation-before-manual simulation. It covers all reversal-inequivalent words of lengths 2..7 over K1,K2,I2,I3 (11,130 instances), then 3,000 seeded random words of lengths 8..14, totaling 14,130 instances and 9,702,252 direct memoized states. All match. Every possible fiber falls into one of the four categories with identical data (h>=2,D>=1,D>=2); the proof covers all finite H_i, not just these representatives.

This theorem specializes to the earlier exact uniform path formula and supplies the strip calculation in direct-bounds-agent24.md. It is a structural extension rather than a separate original conjecture count. Wider novelty and independent review pending.
