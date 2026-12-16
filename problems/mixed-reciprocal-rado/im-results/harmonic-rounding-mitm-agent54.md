# Near-harmonic Egyptian rounding: exact two-denominator optimum and unrestricted integer-convexity obstruction

Agent54, 2026-12-04. New author-level partial theorem for Gaiser–Zavhorodko Problem 5.2 (arXiv:2612.02949), building on [finite nonintegral extension](finite-nonintegral-extension-agent54.md), §4. Independent mathematical review and scoped external priority remain pending. The general original is not solved, and no solution-count increment is claimed.

## 1. Exact two-distinct-denominator optimization

For positive integers t,r,D with gcd(r,D)=1, let X*(t,r/D) be the largest possible minimum denominator among exact representations of r/D as t positive unit fractions. Let X_2 be the corresponding maximum when at most two distinct denominators are permitted (zero if there is no such representation). An equal-denominator representation exists iff r divides tD. For the three cases below, r is prime >t and coprime to D, so no equal-denominator representation is possible.

For each m+n=t, m,n>=1, a two-denominator representation satisfies

    m/x+n/y=r/D
    iff (rx-mD)(ry-nD)=mnD^2.

Both factors on the left are positive, since m/x and n/y are positive and individually less than r/D. Conversely every positive divisor d of M=mnD^2 with d+mD divisible by r and M/d+nD divisible by r yields the positive integer pair

    x=(d+mD)/r, y=(M/d+nD)/r.

Suppose gcd(r,M)=1, as in all three applications. Then the first divisibility condition implies the second: multiply d=-mD mod r by M/d, use M=mnD^2, and cancel the unit mD. Thus the admissible divisors are exactly those with d=-mD mod r. The first denominator increases strictly with d, the second decreases strictly, and x=y occurs exactly at d=nD. The maximum of min(x,y) is therefore attained at the nearest admissible divisor below or at nD or the nearest above nD. If one side is empty omit it. The same candidates suffice to break any tie by smaller maximum denominator.

For exact meet-in-the-middle search, split the prime-power factors of M into disjoint sets A and B. Enumerate their divisor lists. Partition B divisors by residue mod r and sort each bucket. For each divisor u of the A part, the only B bucket needed is residue -mD/u mod r. Binary search this bucket for predecessor and successor of nD/u. Every divisor of M has exactly one such split, so this is exhaustive, not a heuristic smoothness restriction. Swapping the denominators permits restricting m to 1..floor(t/2). Unlike the earlier numerator-partition construction, denominators need not divide mD or nD; cancellation through a common factor can yield much better witnesses.

## 2. Unrestricted obstruction from integral arithmetic mean

For ANY exact t-term representation with integer denominators z_i>=X, put H=tD/r, so the harmonic mean is H, and h=H-X>=0. Let s=ceil(tH)-tH. Then

    t(t-1)h^2 >= s(H-th).                         (1)

Proof. AM-HM gives sum z_i >= tH, and integrality strengthens this to sum z_i >= ceil(tH). If X<=(t-1)H/t, the right side in (1) is nonpositive and there is nothing to show. Otherwise consider u_i=1/z_i in the compact polytope 0<=u_i<=1/X, sum u_i=t/H. Every coordinate is bounded below by t/H-(t-1)/X>0. The convex function sum 1/u_i attains a maximum at a vertex. Every vertex has all but at most one coordinate at a bound: otherwise two interior coordinates can be perturbed oppositely. Since no zero coordinate is feasible, the maximum occurs with t-1 coordinates equal to 1/X and the last equal to t/H-(t-1)/X. Consequently

    sum z_i <= (t-1)X + HX/(tX-(t-1)H)
             = tH + t(t-1)h^2/(H-th).

Comparison with ceil(tH) proves (1). For h>=0 the function t(t-1)h^2+sth-sH increases strictly except at zero in the trivial s=0 case. Binary search in 0<=X<=floor(H) gives the maximal integer U satisfying (1). In particular X*<=U, even with arbitrarily many distinct denominators. No divisibility or smoothness restriction on z_i is used. If s>0 this yields a square-root-sized exclusion zone near H, in contrast to the elementary harmonic-mean bound X<=floor(H).

## 3. Three exact improved transition brackets

The previously proved §4 of [finite extension](finite-nonintegral-extension-agent54.md) reduces the three remaining c=0 strips at (ell,b)=(39,39),(40,39),(40,40) to the threshold K*=floor(X*(t,r/D)/b). Within each certified hull, normalized f/(k ell) equals b-1 for k<=K* and b for k>K*. We do not retest or change the hypotheses of that reduction. The new results are:

|ell,b|t|r,D|Exact maximizing two-denominator witness (multiplicity, denominator)|X_2|Unrestricted cap U|
|---|---:|---|---|---:|---:|
|39,39|14|131,58075341924600|(1,6206676910200), (13,6206513413100)|6206513413100|6206525001346|
|40,39|15|131,58075341924600|(1,6652593347400), (14,6649652324700)|6649652324700|6649848184715|
|40,40|14|227,381637961218800|(1,23537067132240), (13,23537148817325)|23537067132240|23537142807259|

For example, the first witness has t-X_2 r/D=1/37962 (previous restricted multiblock deficit 2/75). The other two deficits are 1/2262 and 1/22165. The exact optimizing witnesses and unrestricted caps imply

|ell,b|Earlier unresolved width|New lower K_2|New upper K_U|Remaining possible threshold width K_U-K_2|
|---|---:|---:|---:|---:|
|39,39|303126988|159141369566|159141666701|297135|
|40,39|324778916|170503905761|170508927813|5022052|
|40,40|1293249614|588426678306|588428570181|1891875|

Here "width" is the difference of the integer threshold endpoints, not the number of possible endpoints (which is one more). The widths shrink by factors approximately 1020, 65 and 684. For each strip the lower plateau is proved through K_2 and the upper plateau is proved above K_U. The exact values between remain unresolved: the computed X_2 is exact only for the two-distinct-denominator class. Subsequent [unrestricted cluster and local-congruence exclusions](cluster-rounding-agent56.md) lower all three X* caps by 10001, including the case with the later three-denominator lower witness. The cap applies to all representations and is not claimed attainable.

## 4. General composite-modulus optimizer and a strict three-denominator improvement

The unit-residue restriction in §1 is unnecessary. Factor M=A B with gcd(A,B)=1 and let d=u v, u|A, v|B, w=A/u. The two congruences are u v=-mD mod r and w (B/v)=-nD mod r. Put g1=gcd(u,r), g2=gcd(w,r). If either g1 does not divide mD or g2 does not divide nD, this u is impossible. Otherwise both conditions are equivalent to

    v = (-mD/g1)(u/g1)^(-1) mod r/g1,
    B/v = (-nD/g2)(w/g2)^(-1) mod r/g2.

Modulus 1 imposes no restriction. Precompute B-divisor buckets by the ordered pair of residues, separately for each pair of moduli. For each u, use binary search in the appropriate sorted bucket as in §1. This is exhaustive for every positive r,D,m,n, without coprimality hypotheses; any one-denominator representation has integer H and is automatically optimal. [General replay](../sims/general_rounding_agent54.py): all 19,836 small exhaustive comparisons, including composite and nonunit residues, PASS.

The 15-term case is **strictly improved by allowing three distinct denominators**. An exact identity is

    8/6649809234300 + 3/6649865803152 + 4/6649913350080
        = 131/58075341924600.

The minimum is 6649809234300 and the deficit is 3/34034; it is strictly above the exhaustive two-denominator optimum 6649652324700. This witness was discovered by fixing one rational-grid anchor x=(D/b)a with b|D, gcd(a,b)=1, a<=10000, then optimizing the exact residual after allocating j copies of x. The restricted discovery search is not an exhaustive three-denominator proof; only the displayed exact identity is needed. The new lower K for (ell,b)=(40,39) is 170507929084, so the remaining width is 998729, rather than the two-denominator width 5022052 or the original 324778916 (factor about 325). The other two rows remain at the bounds in §3.

## 5. Unrestricted shared-prime cut condition

Let z_1,...,z_t be any integer representation of r/D with all z_i>=X, harmonic mean H=tD/r. For any nonempty proper subset I of the term positions, m=|I|, put J=complement, L_I=lcm(z_i:i in I), L_J similarly, and R=lcm(D,gcd(L_I,L_J))/D. The partial sum S_I has reduced denominator dividing L_I and also dividing lcm(D,L_J), since S_I=r/D-S_J. Primewise min(a,max(d,b))<=max(d,min(a,b)); hence D R S_I is an integer. Also

    m r/t - (t-m)(r/t)(H-X)/X <= D S_I
      <= m r/t + m(r/t)(H-X)/X.

This follows from each 1/z_i<=1/X and the fixed total r/D. If gcd(t,r)=1 and t does not divide m R, the distance from m r R/t to an integer is at least 1/t. Consequently

    R max(m,t-m) r (H-X)/X >= 1.                   (2)

If instead t divides mR and R max(m,t-m)r(H-X)/(tX)<1, the same interval forces the exact proportionality S_I=m/H. In particular if I consists entirely of copies of a single denominator and H is nonintegral, the latter possibility is impossible.

As a corollary, when gcd(t,r)=1, H is nonintegral, and (t-1)r(H-X)<X, the graph on the t term positions joining i,j when gcd(z_i,z_j) does not divide D must be connected: a disconnected cut has R=1 and 0<m<t, contradicting (2). For any cut consisting of all copies of one distinct denominator, either (2) holds or the integer-center condition forces a contradiction as above; thus (2) is necessary even when t divides mR (if the left side were <1, the stronger <t condition holds). This gives a rigorous nonlocal shared-prime modulus filter for unrestricted near-optimal Egyptian-fraction search. It is not a proof that all denominators share one common factor, or that three distinct denominators suffice.

## 6. Replay and next proof obligation

Run the standard-library-only [exact replay](../sims/rounding_mitm_agent54.py). It performs 1761 small exhaustive divisor-enumeration comparisons against the meet-in-the-middle optimizer, then asserts all three witness optima and unrestricted caps above. All PASS locally. The proofs use only positive integer factorization, exact rational arithmetic, the Chinese-remainder cancellation implicit in the divisor congruence, and convexity. External novelty of the generic two-variable identity is not claimed; the substantive new result is its exact exhaustive optimizer and application together with the unrestricted integrality obstruction to the outstanding P5.2 thresholds.

Next: exploit the shared-prime cut condition and further integral symmetric sums to improve unrestricted upper bounds, and seek multi-distinct witnesses for the first and third rows. An exact threshold would complete the corresponding arity-39 transition, but the general P5.2 divisibility conjecture still has infinitely many unresolved arities. Do not equate exactness in the two-denominator class with general optimality.
