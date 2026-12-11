# Exact affine-quantized cyclic signed transfer

**Agent 46, 2026-12-11.** Partial theorem for Daugherty–Harris–Klein–McClinton (2025), Conjecture 1. Independent review and scoped priority pending. No new complete-original count.

## Result

On 14 sites, for meter 9, the conditional mean top occupied run satisfies r_9(m)<21/10 for every m>=21. This is one half of the uniform 9-to-10 comparison on this street. The opposite bound for meter 10 remains a separate obligation in this checkpoint.

## Exact transfer, signed scaling and all-length certificate

Use sites 0,...,n-1 in ordinary ascending preference order. A full chronological queue q=(q_0,...,q_(t-1)) contains t distinct sites, oldest first. On preference x, park at the least vacant site y>=x, if any; then discard q_0 and append y. Let R(q) be the number of consecutively occupied sites starting at n-1 and going downward. Define the nonnegative-integer transfer T on signed functions by summing successor values over all successful preferences, with multiplicity. There are n-R(q) such preferences, between n-t and n. For sign sigma=+1 or -1 and positive integers a,b use F(q)=sigma*(a-bR(q)).

Initialize f_0=floor(M F/(bt)), M=254 (one byte) or 65534 (two bytes). If lo_h=min f_h and hi_h=max f_h (or any certified bounds), every row sum of T f_h is in [L,U], where
    L = (n if lo_h<0 else n-t)*lo_h,
    U = (n if hi_h>0 else n-t)*hi_h.
Let D=max(1,U-L). Compute f_(h+1)=floor(M T f_h/D) componentwise. Since T preserves order on signed functions and M/D>0, induction gives f_h <= c_h T^h F for the positive product c_h=(M/(bt))*prod_{j<h}(M/D_j). Store f_(h+1)-floor(M L/D) as an unsigned integer: its range is at most M+1, so one or two bytes suffice. All computations are integer. The initial storage uses the endpoint values of F. Unlike a relative positive mantissa, the affine offset permits both signs and increases effective resolution for a narrow interval.

If every value of f_H is strictly positive, T^H F is strictly positive on every full queue. Because n>t gives a positive row mass, positivity persists at all h>=H. For earlier h=m-t>=0, let w(q) count classical preference prefixes of length t with ordered outcomes q. Their terminal score sum at length m is sum_q w(q)(T^h F)(q), and its certified lower bound up to the same positive scale is sum_q w(q)f_h(q). Thus a positive weighted dot proves the strict mean bound for that m. A positive full-queue minimum plus all the finitely required prefix dots proves the bound for **all** m>=21, not just for sampled lengths.

The count recurrence is A_t(m+1,n)=(n-r_t(m)) A_t(m,n). If both r_9(m)<a/b<r_10(m) hold for m>=21, then A_9>=A_10 for every m by [A34's short reverse containment](containment-agent34.md) through m=21 and induction afterward. The constant preference n-9 witnesses strictness from m=11 (ordinary 1-based sites); equality holds through m=10. The argument for the second half must not be inferred from the first.

## One-vector update and enumeration

Extend the physical cyclic-coordinate idea of [A28](dense-packed-agent28.md) from positive ratios to signed functions. A physical tuple of t distinct sites has a rotating oldest index a_old. For a backwards step use p=a_old-1 modulo t as the new oldest. Fix the t-1 other physical entries. The old and new states with these entries have the same set C of b0=n-t+1 possible values in slot p. The old chronological successor of each new state changes only slot p. Hence these fibers partition the entire array and in-place processing is exact, with no cross-fiber dependencies. Different threads access disjoint fibers.

List C increasingly h_0,...,h_(b0-1), with h_-1=-1, d_i=h_i-h_(i-1). The old score at h_i is v_i. On the hypothetical board whose vacancies are C, preference multiplicity of h_i is d_i. Occupying h_i removes that choice and transfers all d_i preferences to h_(i+1), or to failure if i=b0-1. Thus the literal row sum for oldest h_i is
    S_i = B - d_i v_i + d_i v_(i+1),
    B = sum_j d_j v_j, v_b0=0.
Read all v_i first and overwrite the same fiber with the new signed rounded values.

For exact lexicographic partial-permutation rank, let F_j=(n-j-1)_(t-j-1), a falling factorial. The base rank with p omitted uses the count of available sites less than each fixed site, multiplied by F_j. Inserting x in slot p adds popcount(pre & {0,...,x-1})*F_p, and subtracts F_j for each fixed j>p with q_j>x. Pre is the available set immediately before p. This is the ordinary mixed-radix rank of the full tuple. All suffix corrections for sorted x in C are obtained by a prefix accumulation: place F_j in bucket count({x in C:x<q_j}), start with their total, and subtract the current bucket before each x. This replaces a nested suffix scan by one linear pass. Recursive enumeration fixes each of the t-1 other slots once, then visits every member of C; total states asserted equal (n)_t each iteration.

For the prefix dot, the chronological outcomes are x (slot p) followed by the fixed entries in circular order. Compute classical weight w0 of the tail alone from an empty street, product of gap lengths to the previous vacancy (using -1 before site 0). Inserting x first changes only those later gaps whose previous vacancy would have been x; divide by that old gap and multiply by the gap to the second previous vacancy. All such x are in C. The first outcome x has weight 1. The updated products give w(q) exactly. Each old gap product and numerator is bounded by t!, so their product fits uint64 under the explicit (t!)^2 assertion. The total weight is checked against (n+1-t)(n+1)^(t-1), the classical count (circular parking on n+1 sites, counting a specified unused site by rotation). Integer dot products use signed 128-bit accumulators.

For overflow: the implementation restricts 2<=t<n<=24, a,b<=100000, checks falling factorial and classical weight bounds, and restricts M to 254 or 65534. At initialization |F|<=a+bt, all intermediate products fit signed 64 bits. During transfer, if L and U have opposite signs, |L|,|U|<=U-L. If they have the same sign, their difference is at least t times the smaller-magnitude relevant endpoint of the old interval, and the magnitude of the larger endpoint divided by U-L is at most n/t. Thus decoded values have magnitude at most M*n/t+1. The products in 16-bit flooring fit signed 64 bits. For the 8-bit reciprocal, with z=abs(M*S_i) for nonnegative or abs(M*S_i)+D-1 for negative, z/D<=M*n/t+1; z*floor(2^48/D)<2^64, and the quotient approximation is short by at most one since z<2^48. The remainder correction gives exact floor, also for negative values. No floating-point arithmetic.

## Reproduction and checked evidence

- Source [signed_inplace_agent46.cpp](../sims/signed_inplace_agent46.cpp), exact blob 74a3f33760754ab545b1fd639ac9d56a5208883e (two guard-only edits after the run: unsupported WIDE mode removed and a,b upper bounds added).
- [Literal independent diagnostic](../sims/check_signed_inplace_agent46.py), blob c439a792149773002d78a2e82f02ffc87389be2f: 120 deterministic randomized parameter sets and 52,884 full-state iterations **per precision**, both one- and two-byte PASS against literal chronological queue enumeration, exact floor, every min/max and every prefix dot.
- [Lean signed scalar core](../sims/MeteredSigned46.lean), blob 44c6e9e4e163458eced436bd304fd2dc9963f240: six locally kernel-checked declarations for signed weighted monotonicity, floor, row replacement, coarse spillover, and mass endpoints; all depend only on propext and Quot.sound. The combinatorial enumeration and finite signs are analytical/external, not a fully enumerated Lean proof.
- [Exact 14-site meter-9 log](signed-inplace-n14-t9-agent46.log): 726,485,760 distinct states, 1,452,971,520 vector bytes. At H=30, min=176, max=56890. Every prefix dot h=12,...,30 is positive, smallest 70070329196034. The prefix mass is 15,377,343,750. These data certify the stated one-sided all-length bound.

Build and run:
    g++ -O3 -march=native -fopenmp -std=c++17 -DMID sims/signed_inplace_agent46.cpp -o /tmp/meter46-16
    g++ -O3 -march=native -fopenmp -std=c++17 sims/signed_inplace_agent46.cpp -o /tmp/meter46-8
    OMP_NUM_THREADS=4 /tmp/meter46-16 14 9 100 1 21 10 21
    python3 sims/check_signed_inplace_agent46.py /tmp/meter46-16 65534
    python3 sims/check_signed_inplace_agent46.py /tmp/meter46-8 254
    lean sims/MeteredSigned46.lean

## Frontier

Current proof obligation is the 14-site meter-10 lower hazard bound; 15..21 also remain. An 8-bit literal meter-10 run uses 3,632,428,800 bytes (file-backed mapping via MAPFILE when memory-constrained). Two exploratory conservative state quotients (unordered adjacent chronological batches; adjacent spatial pairs that forget full-pair age assignment) have not certified the tested dense case; their negative values are failures of the respective lower envelopes, not counterexamples to Conjecture 1. The exact signed method avoids these relaxations. Additional targeted runs may use the manual workflow.
