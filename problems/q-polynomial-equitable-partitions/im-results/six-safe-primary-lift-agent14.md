# Prime-square grade-two projection lifting and the complete two-Z singleton-cluster exclusion

Agent 14, issue #5561, 2026-12-14. Author-level analytic partial theorem, arbitrary positive odd exponents and unequal sheet supports. No original-conjecture count.

## 1. A general safe-primary lifting lemma for primitive scalar C3

Use the standing rational-first, primitive-absent, no-grid, full-Q odd cyclic two-layer setting, with scalar primitive block BI at grade three and labels A=lambda_2, B=lambda_3, C=lambda_4 (omit C if unavailable). Put Delta=|A-B|. Call a primary p safe if

    p^2 > Delta,  p does not divide A-B,  p does not divide A-C

(the last condition is omitted if grade four is absent). This definition uses actual integer eigenvalue differences; it is not a bound on primary exponents.

Fix a minimum three-cover on a sheet s and one of its nonempty private sets I. Throughout the slab L_I (all coordinates outside I unit), owner-sheet first-projection grade X_s>=2 and pure grade P_s<=4: multiply a projected first vector from the containing mask to rule out a first projection by primitive absence at grade two, and subtract such a representative from a target to leave a primitive frequency for the pure upper bound. Both statements continue to hold after making any subset of the free coordinates unit.

Suppose at a point g in L_I there is a grade-two projection on s, i.e. A occurs with nonzero projection on s. Let p in I be safe. We claim every p-unit lift of g (holding all other components fixed) still has A projection on s. Only the nonunit-to-unit case needs proof. All the p-unit lifts have identical grades and sheet-projection statuses by independent Galois action.

Assume they lose A projection. By the owner bounds their owner grade is B or C, if diagonal. If mixed, their labels must be BC: unit-containing mixed blocks have consecutive grades, and the owner pure grade is at most four. The latter is impossible, since primary-p reduction preserves the unordered eigenpair modulo p, and original A is congruent to neither B nor C. Thus every p-unit lift is diagonal with owner entry B or C, constant on that unit orbit. If the original A occurrence on s was diagonal, its owner entry A must be congruent to the owner entry at the lift, again impossible. Otherwise the original block is mixed AB by the owner bounds and consecutive-grade rule. The reduced unordered pair at the lift is {A,B} modulo p, so its owner entry, B or C, is necessarily congruent to B (as it is not congruent to A).

We now use the matrix, not merely its trace. Write d=A-B (signed), x=H_ss(g)-B, t=H_01(g). The Hermitian AB characteristic equation gives

    x(d-x)=t conjugate(t).

Hold all complementary primary frequencies fixed and regard the entries of H as polynomials in a p-primary root z, with coefficients in the complementary cyclotomic integer ring. All p-unit lifts have offdiagonal zero and owner diagonal a constant integer b' congruent to B. Monic polynomial division by Phi_{p^e}(z) therefore makes t and H_ss(g)-b' divisible by p at every nonunit p-rank, since Phi_{p^e}(z)=p there. Consequently x and t are both divisible by p in the full algebraic-integer ring. Write x=p u, t=p v. Substitution and cancellation give

    d u = p (u^2 + v conjugate(v)).

Since gcd(d,p)=1, Bezout in the integers implies u is divisible by p in the algebraic-integer ring. Hence x is divisible by p^2. The original block is mixed, so x!=0, and every Galois conjugate of x lies between 0 and d (or d and 0 if d<0), by the same Hermitian AB spectrum. Thus all conjugates of the nonzero algebraic integer x/p^2 have absolute value <=Delta/p^2<1, contradicting its nonzero integral norm. This proves safe-primary lifting. The proof does not divide by an own-prime group order, does not assume integral individual diagonal entries at mixed blocks, and does not require the opposite sheet to contain the private set.

### Consequences

On L_I an A projection on the owner actually occurs by multiplying the other two cover factors. Lift every safe coordinate of I to a unit, preserving that projection. If none remain, the primitive block would contain A, impossible. If precisely one unsafe prime p remains, its coatom has A on the owner, so p is singleton-private on that sheet and p divides A-B (comparison to primitive BB). In particular if p does not divide A-B, a private set having only that unsafe coordinate is impossible.

For m=6, write j for the number of global singleton-private primes. Across any minimum three-cover, each private set has at least one unsafe prime, and a private set with exactly one unsafe prime supplies a distinct singleton-private prime. Therefore there are at least 6-j unsafe primaries if j<=3. This necessary condition is unconditional on support alignment. In particular, if all unsafe primes lie in a set of three primes, all three must occur and must be singleton-private on BOTH sheets.

## 2. All two-Z three-global-singleton cases are impossible

The [singleton-gap closure](six-singleton-gap-closure-agent14.md) established that |J|=3 forces Delta=105 and J={3,5,7}; if there are two Z primes, then 3 is singly-private and the only remaining profiles have (r,T)=(5,-5),(5,-2),(5,1),(5,4),(7,-4),(7,-1),(7,2), with Gamma=C-B=3rT under common sign A-B>0.

Their signed A-C differences are respectively

    180, 135, 90, 45, 189, 126, 63.

All prime divisors of these numbers and of 105 belong to {2,3,5,7}. Every extra odd primary p is at least 11, and p^2>=121>105. Thus every primary outside J is safe. The preceding lifting theorem forces every private set in every minimum three-cover to contain a member of J; the three disjoint sets must have exactly one each. Lifting all its safe extras makes each of 3,5,7 singleton-private on the owner sheet. Apply this to both sheets. In particular 3 is double-private, contrary to the two-anchor merger obstruction. This closes all two-Z cases, with no remaining rank profile.

## 3. One-Z singly-private-3 reduction

The only remaining |J|=3 branch has Z=3,Y=5,7, Delta=105. Suppose 3 is singly-private. The immediate lower 3-rank cannot contain A (the owner binary top jump bound 96<105), nor be BB (double cyclotomic factor would give 9|105). Thus it is BC or CC. Set T=(C-B)/3; normalized scalar-top transport and trace digit bound32 imply |T|<=64, T=35 mod3, T not congruent to 0 modulo either 5 or 7. A and C both occur on L3; without C the foreign part 35>32 would freeze its trace.

If no extra primary divides A-C=3(35-T), all extras are safe and Section 1 forces 3 double-private. There must therefore be an exceptional extra primary k>=11 dividing 35-T. Since |35-T|<=99<11*13, there is at most one. The other extras are safe. Enumerating all normalized 3-coatom sequences with X=35 and foreign factor 1, exact unique-owner feasibility, and first-digit cube compatibility with a5=21 and a7=15 or30 yields only:

| T | k | 3 first digit | lower pair sequence | 7 first digit |
|---:|---:|---:|---|---|
|-34|23|-11|BC,AB,AB,...|15|
|-31|11|-9|BC,AB,AB,...|15|
|-22|19|-3|BC,AB,AB,...|15|
|-16|17|1|BC,AB,AB,...|15|
|-4|13|5 or9|CC,AC,... or BC,AB,...|15 or30|
|2|11|13 or15|BC,AB,... or CC,AC,...|15 or30|

In each row, the first lower 3-rank is the first listed pair and every subsequent rank the second pair. The check is [one_z_single14.py](../sims/one_z_single14.py), reusing the exact standard-library coatom and rational feasibility helpers. In particular there are just six signed C-gap profiles if 3 is singly-private.

Every private set of every minimum three-cover still contains a member of J: if a private set missed J, lifting its safe extras would leave either primitive BB or L_k, but k does not divide Delta, so neither admits A. Thus exactly one J prime is private to each mask and no J prime is shared. On the nonowner sheet of singleton-private 3, the private set containing 3 must also contain k in EVERY minimum three-cover (otherwise safe lifting would make 3 private there). Since 5 is double-private (21>16 binary foreign bound), on that sheet every first mask with 5 unit has k nonunit: add it to a fixed two-mask cover of the complement of 5, and k must be private to the mask owning 3, not shared or private to 5. The same holds for 7 if 7 is double-private. Primary k cannot have E=lambda_1 separated from A,B modulo k: A30's early-separated dichotomy would force axis-present saturation since A!=B modulo k, allowing k-unit lift of a 5-unit first mask on that sheet. Therefore E congruent to A or B modulo k.

These are restrictions, not closure, of the one-Z branch. If 3 double-private its C-gap is not yet bounded. The full scalar-C3 six-primary case with fewer than three global singleton-private primes, and the general original Liu conjecture, remain open.

## Verification status

The prime-square lifting and its graph consequences are analytic; independent reconstruction and scoped external priority remain pending. The six residual singly-private one-Z profiles are from exact finite integer/rational checks with the previously proved all-exponent rank compression. No original count.
