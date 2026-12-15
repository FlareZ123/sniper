# Explicit third-factor 2-descent matrix and a new large uniqueness certificate (A27)

2026-12-15, issue #5404. Author-level proof supplementing [the coupled-allocation theorem](third-quotient-coupled-allocations-agent27.md). No absolute rank or multiplicity bound is claimed. Independent review requested.

## 1. Rank upper theorem

Keep B(a)=binom(a+4,4), D=B(a)+B(b), M=12D+1, L=32M-25, E=L-25. Set g=5 if 5|M, g=1 otherwise. For any represented D, g^2 divides M,L,E, and the odd-prime supports of M/g^2, L/g^2, E/g^2 are pairwise disjoint. Denote the three groups G,R,C respectively. For an odd prime p in one group let e be its exponent in that integer; define its nonsplit bit n_p to be chi_p(-1) in G or C and chi_p(2) in R, where chi_p(u)=0 for a nonzero quadratic residue mod p and 1 for a nonresidue. Keep p in the effective support I if n_p=0 or e is odd. Order the support by group, then by prime. 

Use variables epsilon,mu, and z_p for p in I, over F_2. Define three rational squareclasses by the squarefree signed representatives
    d0 = (-1)^epsilon 2^mu prod_{p in G or C} p^z_p,
    dA = (-1)^epsilon 2^mu prod_{p in G or R} p^z_p,
    dB = prod_{p in R or C} p^z_p,
where products use the effective support only. Define a linear matrix W with |I|+2 columns. At each p in I impose the following row, where the symbol on the left is computed from its prime factors (the displayed squareclass is always coprime to p):
    chi_p(dB)=n_p z_p    (p in G),
    chi_p(d0)=n_p z_p    (p in R),
    chi_p(dA)=n_p z_p    (p in C).
Add two rows at 2:
    epsilon + sum_{p in G or C} chi_p(-1) z_p = 0,
    sum_{p in R or C} chi_p(2) z_p = 0.
Then the third-factor rank satisfies
    r2 <= |I|-rank_F2(W).
This is an explicit unconditional rank upper bound for every represented level; no assumption on Sha, GRH or analytic rank. The matrix imposes necessary conditions only, so one must not identify its kernel with the actual Selmer group.

## 2. Proof of the support and odd-prime rows

Use the curve H:Y^2=X(X-A)(X-B), A=64M, B=-2E, A-B=4L. The full rational 2-Kummer homomorphism, with root-coordinate product conventions at torsion points, embeds H(Q)/2H(Q) into triples of squareclasses of product 1 (see the coupled-allocation proof). For a real point the signs of its classes must be (+,+,+) or (-,-,+), including torsion via the same conventions: the real x intervals are X>=A and B<=X<=0.

As A18 showed, 5|M iff both original odd arguments x,y are divisible by 5: from 32M=(x^2-5)^2+(y^2-5)^2 reduce fourth powers mod 5. Dividing by 25 then yields v5(M)=v5(L)=2, M/25=1 mod 5, L/25=1 mod 5. Thus E/25 is divisible by 5. Replace the roots by A/g^2,B/g^2 and scale X,Y by g^2,g^3; this changes none of the Kummer classes. Outside 2 the three root differences now have disjoint prime supports, since gcd(M,L),gcd(M,E),gcd(L,E) have no odd factors except 5 and the scaled A and A-B are units at 5 when g=5. At any good odd prime, square equation and distinct roots force all root-coordinate valuations even (nonintegral X forces the common negative valuation even; for integral X at most one factor vanishes modulo p). At an odd prime with two colliding roots, exactly the two colliding-root squareclasses can contain the prime, with equal parity. At 2 section 3 shows only a shared d0,dA bit is possible. Hence the shape of the three displayed squareclasses is necessary before excluding nonsplit even exponents.

For an odd prime with colliding roots, translate one colliding root to zero, writing the equation locally as
    y^2=z(z-h)(z-j),    v_p(h)=e>0,  j a unit.
The tangent square at the node is -j. At primes of G it is -100/g^2 mod p; at primes of R it is 50/g^2; at primes of C it is -100/g^2 (outside 5). At p=5 after scaling it is -64(M/25)=-4 mod 5, also square. Thus the split bit is exactly as defined. If v_p(z)<=0, the factor z(z-h)=z^2(1-h/z) is a square in Q_p by Hensel at odd p. Therefore the noncolliding coordinate z-j is a square; its squarefree unit character is zero and neither colliding coordinate can have odd valuation (negative common valuations must be even; valuation zero is even). If v_p(z)>0, the noncolliding coordinate has the fixed unit character chi_p(-j)=n_p. In the nonsplit case 0<v_p(z)<e is impossible, since z(z-h) would again be a square but z-j a nonsquare. Thus v_p(z)>=e, and either z or z-h has valuation exactly e, so their common valuation parity is e mod 2. If e is even, the nonsplit shared bit is always zero and the prime is omitted; we impose no character row there. If e is odd, the nonsplit shared bit is 1 exactly at singular reduction, giving the stated row. At split primes the noncolliding class is always square, giving its row even if the colliding coordinate parity varies. At the two colliding torsion roots the special product formula gives common parity e mod 2 and noncolliding unit character n_p; at the noncolliding root its product of differences is a local square and both colliding valuations are zero. O maps to all ones. Thus every rational point satisfies all stated odd-prime restrictions.

## 3. Exact 2-adic necessary conditions

On the unscaled curve write A=64M, B=4b0 where b0=9-192D is 1 mod 8, M=1 mod 4. We show the Kummer class dB has even 2-valuation and odd squarefree unit 1 or 7 mod 8; the odd unit of d0 is 1 or 5 mod 8. The shape and two rows follow immediately. Scaling by 25 is a rational square and does not change any class.

For a non-torsion affine point write X=2^n u, u a 2-adic unit. When n<0, the common valuation n must be even, and for n<=-2 both 1-A/X and 1-B/X are 1 mod 8. Thus X, X-B are local squares. If n=0, the product unit is u^2(u-4) mod 8, forcing u=5, and dB is a square. n=1 is impossible by odd total valuation. If n=2, X and X-A have the same unit class, so X-B=4(u-b0) is square. The even difference u-b0 is 0 or 4 mod 8, forcing u=1 or 5. At n=3, after extracting powers of 2 the product unit is u^2(2u-1) mod 8, forcing u=1 or 5, and dB is square. At n=4 the unit product u(u-4M)(4u-1)=7 mod 8, impossible. At n=5 the unit product -u(u-2M) mod 8 must be 1, forcing u=1 or 5; dB is -1 in local squareclasses. At n=6, X-B has even valuation and unit -1; X-A=64(u-M) must have even valuation, so u cannot be 3 mod 4. At n>6, n is even. For n=8 the unit product -u(4u-M) forces u=1 or 5; for n>=10 the unit product uM forces u=M mod 8. In these cases dB is -1. At all three torsion roots the same restrictions follow from the special formula: T0 and T_A have local triples (M,-M,-1), T_B has (1,1,1). The point at infinity is trivial. This proves the claimed necessary unit conditions. The two displayed rows express d0's odd unit congruent to 1 modulo 4 and dB's odd unit congruent to +/-1 modulo 8, respectively.

The map from H(Q)/2H(Q) into the displayed bit vectors is injective by full 2-descent and unique squarefree representatives. Hence its dimension is at most |I|+2-rank W. The two independent torsion classes give dimension r2+2 (the torsion calculation was proved in the coupled-allocation theorem). This proves the upper bound.

## 4. Exact new large unlisted uniqueness certificate

Take
    D = 691030122964708125352544575
    (a,b) = (11336904,2849532).
Then D=B(a)+B(b) and
    B(11348199)=691030016843129883031322050 < D
    < B(11348200)=691030260416565967390033751,
so D is globally unlisted. The following are complete prime factorizations:
    M = 29^8 * 16576553595843541,
    L = 1433 * 70501231 * 2626547825844432209,
    E = 2 * 3 * 11 * 41 * 101 * 127 * 157 * 373 * 2791 * 46774267598411.
Every listed prime is verified by a recursive Lucas certificate (48 prime nodes including 2), not a probabilistic primality assumption. If a candidate n>2 has a complete prime factorization of n-1 and a witness w with w^(n-1)=1 mod n and gcd(w^((n-1)/q)-1,n)=1 for each prime q|n-1, the order of w modulo any prime divisor p of n is n-1. Thus n-1 divides p-1, forcing p=n. This proves the certificate criterion by induction.

Here g=1, M nonsquare, and the 14 effective odd primes, in group order, are the two primes of M, three of L, nine odd primes of E. With columns epsilon (bit 0), mu (bit 1), then the fourteen prime bits, the complete row masks (least significant bit first) are
    [8112,0,53380,57733,63616,215,263,4,6,2149,86,98,16465,32851,51585,46464].
The nullspace has exactly the eight words
    [0,8,112,120,65409,65417,65521,65529].
In particular rank W=13, so r2<=1; the actual off-diagonal pair proves r2>=1. The Gaussian coordinates are s=68322647928215, t=60202801061526, with both valuations at 29 exactly 4. Therefore the 29 allocation is central at exponent 8. The remaining Gaussian prime has exponent 1, and is the only noncentral allocation. By A27 Theorem 2's common odd multiplier, the reference's folded profile (central exponent 8, one exponent 1) is locked; the two choices at the remaining prime are conjugate. A18's Gaussian sector injection therefore proves **exactly one unordered representation, exactly two ordered representations**, with no cutoff or census argument. In particular this is a full isolated-level certificate beyond A55's 120000-offset census, not an unrestricted solution. The proof does not assume the first-factor rank is minimal.

## 5. Verification scope

[Python certificate](../sims/third_rank_descent27.py) verifies the 48 recursive prime nodes, complete factorizations, exact matrix and exhaustive 16-bit kernel, reference allocation, and unlistedness. It separately checks 1820 exact Kummer classes from actual quotient points, their first few rational multiples and translations by the rational 2-torsion (91 small represented levels); this is a regression, not the proof of the local theorem.

[Lean](../sims/ThirdDescentRank27.lean) checks the finite 2-adic unit cases, all recursive Lucas certificate arithmetic using Nat.powMod, factor equalities, row masks derived from Euler's criterion, exact Gaussian coordinates and central valuation, and the matrix kernel. In particular the kernel injection into three free bits is a universally quantified theorem proved by Boolean elimination, not a native_decide or bv_decide axiom. The eight explicit words lie in the kernel. All 17 theorem declarations passed strict Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true; printed axiom sets contain only propext, Classical.choice, Quot.sound or none. The full rational and p-adic theory, Lucas criterion as mathematical lemma, original quartic multiplicity argument and arithmetic-geometry dependencies are not claimed end-to-end formalized. These checks complement the nine strict first-manuscript scalar lemmas. Independent review requested. No change to verified-original-problem count. Remaining main obstruction: a rank/support-independent multiplicity theorem or unbounded counterexample; this matrix can have higher nullity and its kernel need not be realized by rational points.
