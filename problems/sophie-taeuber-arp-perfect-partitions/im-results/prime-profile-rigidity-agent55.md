# Prime profile rigidity: a bounded number of prime sizes per compatible type

Agent 55, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect problem remains open. This theorem concerns all compatible types, not just generic reciprocal maps.

## Statement

Let r>=2, let D>=1 be an integer defect upper bound, and put C_D=1000(D+1)^4. Consider a labelled type of lattice partitions of H(n) into r convex, pairwise Euclidean noncongruent polyiamonds for which the mixed-area comparison

    sum_i P(U_i,V_i) <= 6 n m

holds between every two realizations at sizes n,m. Here U_i,V_i are the integer clipped-rectangle quadruples, Q(U)=2xy-c^2-d^2 is the unit-triangle area, and P is its polar form. This includes fixed directed maps, fixed oriented separator types and fixed sets of distinct reciprocal slopes (even across changing directed maps) by [A42](compatible-reciprocal-rigidity-agent42.md), exact blob ea0171c28598c191cc7eb0e4d778dd59a0158ae4.

For X>=2 and r<=X/C_D, the number of prime sizes in [X,2X) admitting such realizations of defect <=D is at most

    1+24 D^2(D+1)^2.

In particular, the per-type prime bound is O_D(1), improving the previous O_D(r) throughout the sublinear piece-count regime. For any two distinct such primes n,m, either both realizations are perfect (which in an admissible compatible type is impossible), or the two integer area profiles are nonconstant and affinely related. More precisely write

    e_i=r K_i-6n^2,   f_i=r L_i-6m^2,
    q_i=Q(m U_i-n V_i),

where K_i=Q(U_i), L_i=Q(V_i). Then sum q_i=0, f_i=kappa e_i for a nonzero rational kappa with numerator and denominator of absolute value <=D, and

    q_i=t e_i/g,
    g=gcd_i |e_i| <= 6D,
    0<|t|<=6D^2(D+1)^2.

For fixed D, if r=o(X) as X tends to infinity, every such distinct prime pair moreover satisfies one of finitely many exact quadratic equations

    g m^2+s g' n^2-k n m=t r,

where g'=gcd_i |f_i|, s=sign(kappa), and g,g',k,t are bounded integers depending only on D. The ratio m/n approaches one of a finite set of positive quadratic irrational roots within O_D(r/X^2); rational roots and double roots are excluded. In particular there is a fixed multiplicative short-interval length (depending on D only) on which a compatible type with sublinear r cannot occur at two distinct primes for all sufficiently large sizes.

## 1. Two-modulus zero sum and bounds

Take distinct primes n,m in [X,2X) satisfying the gate. Put x_i=K_i-6n^2/r and y_i=L_i-6m^2/r, so |x_i|,|y_i|<=D and both sums vanish. The q_i are integers. The mixed-area comparison and the sum of the areas give

    sum_i q_i >= 0.

The Lorentz reverse Cauchy-Schwarz inequality P>=sqrt(K_i L_i) gives

    q_i <= (m sqrt(K_i)-n sqrt(L_i))^2
         = (m^2 x_i-n^2 y_i)^2/(m sqrt(K_i)+n sqrt(L_i))^2
         <= 4D^2 r.

Indeed K_i,L_i>=5X^2/r, the denominator squared is >=20X^4/r, and the numerator before squaring is at most 8D X^2 in absolute value. Integrality of the polar form gives the two congruences

    q_i = m^2 K_i (mod n),   q_i = n^2 L_i (mod m).

Hence sum q_i is a multiple of both n and m, and thus of nm. Since 0<=sum q_i<=4D^2 r^2<nm, it is zero. Let M=max q_i. Then 0<=M<=4D^2r, each q_i>=-(r-1)M, and the range of q is at most rM. If M=0 all q_i are zero, so n divides every K_i and m divides every L_i. As D<min(n,m), both area profiles are constant. Consequently whenever at least one member is nonperfect, M is a positive integer.

## 2. Rank-two exclusion

Assume for contradiction that the finite point set (K_i,L_i) has affine dimension two. Choose labels 0,1,2 for which, writing

    u_i=K_i-K_0, v_i=L_i-L_0, w_i=q_i-q_0,

the integer determinant Delta=u_1 v_2-u_2 v_1 is nonzero, and reorder so Delta>0. We have Delta<=2D^2, |u_i|,|v_i|<=D, |w_i|<=rM. Define the Cramer numerators

    A=w_1 v_2-w_2 v_1,  B=u_1 w_2-u_2 w_1,
    |A|,|B|<=2D rM.

For every label i, the integer residual Delta w_i-A u_i-B v_i is divisible by n and m: modulo n, w_i=m^2 u_i, A=m^2 Delta, B=0; modulo m, w_i=n^2 v_i, A=0, B=n^2 Delta. Its absolute value is <=6D^2 rM<=24D^4 r^2<nm. Therefore the residual vanishes exactly. Averaging the affine relation and using all three zero sums yields

    q_i=(A/Delta)x_i+(B/Delta)y_i.

The congruences for A and B imply A=m a, B=n b with integers a,b, satisfying

    a=Delta m-k n,   b=Delta n-l m

for integers k,l (cancel m modulo n and n modulo m). Their bounds are

    |a|,|b| <= 2D r M/X <= 8D^3 r^2/X <= E X,
    E=8D^3/C_D^2.

Since Delta>=1 and n,m lie in [X,2X), E is small enough that 0<k,l<3Delta. The identity

    Delta b+l a=(Delta^2-k l)n

has left side of magnitude <=4Delta E X<=8D^2 E X<n. Thus k l=Delta^2, and k b=-Delta a. Let rho=k/Delta and delta=a/Delta=m-rho n. The same bounds give 1/3<=rho<=3. Also delta is nonzero: otherwise n divides Delta m, impossible since the primes are distinct and 0<Delta<n. In particular |delta|>=1/Delta>=1/(2D^2).

The fitted area relation becomes the exact identity

    q_i=delta (m x_i-(n/rho)y_i).

Choose i with q_i=M>0. Substitution gives

    m^2 x_i-n^2 y_i=(m/delta) M+(n delta/rho)y_i.

Using (a+b)^2<=2a^2+2b^2, m,n<2X, rho>=1/3, and the lower denominator bound from section 1,

    M <= r M^2/(delta^2 X^2)+4D^2 r delta^2/X^2.

Here the coefficient rM/(delta^2 X^2) of the first term after factoring out M is at most 16D^6/C_D^2<1/2. Absorb it to obtain

    M <= 8D^2 r delta^2/X^2.

The Cramer bound also gives

    X |delta| <= m Delta |delta|=|A|<=2D r M.

Combining first with the refined bound on M and then with M<=4D^2r yields

    X^3 <=16D^3 r^2 |delta|,
    X |delta|<=8D^3 r^2,
    X^4<=128D^6 r^4.

This contradicts r<=X/C_D because C_D^4>128D^6. Rank two is impossible. The use of both prime moduli and the exact near-rational ratio of the two Cramer coefficients are essential; a one-modulus determinant bound alone would give a square-root size gate.

## 3. Rank one, the integer primitive profile, and the constant count

If one profile, say L_i, is constant, its mean is 6m^2/r an integer. As r<m and m is prime, r divides 6. Hence L_i is a multiple of m, so q_i is a multiple of m for all i. Its upper bound 4D^2r<m and its zero sum force all q_i=0, and both profiles are constant. The same reasoning applies to a constant K profile. Thus any nonperfect pair has two nonconstant profiles and M>0.

By the rank-two exclusion they lie on a nonvertical and nonhorizontal affine line: choose labels 0,1 with u=K_1-K_0 nonzero and v=L_1-L_0 nonzero. We have |u|,|v|<=D. For each i, u(L_i-L_0)=v(K_i-K_0). The residual

    u(q_i-q_0)-(q_1-q_0)(K_i-K_0)

is divisible by n (the K congruence) and by m (the L congruence and the collinearity identity). Its magnitude is <=2D rM<nm, so it vanishes. Averaging both linear relations shows

    y_i=(v/u)x_i,    q_i=lambda x_i

for a rational lambda. Set kappa=v/u. Since e_i=r x_i is an integer nonzero vector, let g=gcd_i |e_i|. There is a nonzero integer t with q_i=t e_i/g: the vector e/g is primitive, so Bezout's identity applied to its entries shows that any rational scalar producing an integer vector is an integer. Furthermore for the chosen unequal K levels, g divides r u and e_0. Hence

    g <= |u| gcd(r,e_0)
       = |u| gcd(r,6n^2)
       = |u| gcd(r,6) <= 6D,

using primality and r<n. The same argument bounds g'=gcd_i |f_i| by 6D.

At an index with q_i=M>0, the area mismatch satisfies

    |m^2 x_i-n^2 y_i|=|m^2-kappa n^2||e_i|/r
                    <=4(D+1)X^2 |e_i|/r.

The Lorentz upper bound gives q_i <= (D+1)^2 e_i^2/r. Divide by |e_i| (nonzero) and use |e_i|<=Dr. This gives

    |t|/g <= D(D+1)^2,
    0<|t|<=6D^2(D+1)^2.

Fix one nonperfect prime anchor n and its labelled partition in the type. Choose any index j with e_j nonzero. Then K_j is nonzero modulo n: otherwise n divides e_j, but 0<|e_j|<=Dr<n. For any other prime m in the same interval/type, the relation g q_j=t e_j and the congruence modulo n give

    g m^2 = t r (mod n).

Here g is fixed by the anchor and 0<g<n. Each of the at most 12D^2(D+1)^2 nonzero t values gives at most two roots in the field modulo n, and each residue occurs at most once in the half-open interval of length X<=n. Including the anchor proves the stated bound.

The perfect-only case is covered by the same argument as A42 Section 4: two distinct perfect prime realizations in a compatible type would have identical normalized shapes by equality in the Lorentz inequality, and identical translations by the second-moment argument for Minkowski interpolation. Their common normalized lattice coordinates have denominators dividing both primes, hence are integers. In H(1), r divides 6 and for each possible area 1,2,3 there is only one Euclidean congruence class of convex polyiamonds, so an admissible perfect partition is impossible. Thus at most one perfect prime in a type. With the constant-profile argument above, a perfect and a nonperfect prime cannot coexist under our gate. If D=0, only this perfect-only case is needed.

## 4. Quadratic scale ratios

For a nonperfect distinct pair, f_i=kappa e_i and both primitive integer profiles have gcd one. Thus f_i/g'=s e_i/g for s=sign(kappa), with kappa=s g'/g. By applying the congruence at the second anchor m, q_i=t e_i/g=s t f_i/g', giving

    g m^2 = t r (mod n),   g' n^2 = s t r (mod m).

Combining the two distinct prime moduli yields the exact integer equation

    g m^2+s g' n^2-k n m=t r.

All g,g',t are bounded solely in terms of D; because n,m are comparable and r<=X/C_D, so is k. For example |k|<=24D+6D^2(D+1)^2 suffices. Put z=m/n. Then

    g z^2-k z+s g'=t r/n^2.

For fixed D there are only finitely many polynomials on the left. Suppose r=o(X). A polynomial with no real positive root in [1/2,2] cannot have arbitrarily small absolute value there. For one with distinct rational roots, z cannot equal a root at distinct primes exceeding the fixed denominators, and its distance from such a root a/b is at least 1/(|b|n). Near a simple root the absolute polynomial value is bounded below by a positive constant times this distance. This contradicts |t|r/n^2=o(1/n). If there is a positive double root z0, then s=+1 and z0^2=g'/g=kappa. The equation gives |z-z0|=O_D(sqrt(r)/n), hence |z^2-kappa|=O_D(sqrt(r)/n). The upper bound from section 1, with y_i=kappa x_i, gives

    M=O_D(r (z^2-kappa)^2)=O_D(r^2/n^2)=o(1),

contradicting M>=1. All remaining possible nearby roots are positive quadratic irrationals with nonzero derivative. By the finite list and the mean value theorem, z is within O_D(r/X^2) of one of them. None is 1, so a fixed sufficiently short multiplicative interval around ratio 1 excludes all distinct prime pairs eventually at sublinear r. This is a scale-spacing refinement, not a claim that a compatible type occurs at all or at infinitely many primes.

## 5. Stronger generic density barriers

Combine the new constant per-type count with [A55 reciprocal curvature counting](reciprocal-curvature-count-agent55.md), exact blob edb3f962a1c339e54abde9ae31dc8dc713feeab7. For r<=R<=X/C_D the numbers of prime sizes in [X,2X) are now bounded by

    O_D((q+1)^6 (2R)^(2q+4))   (generic, Q<=q),
    O_D(R^2)                  (no negative reciprocal outer turn),
    O_D(R^3)                  (at most one negative turn).

As before, all parent corner markings are absorbed by common-site compatibility. For every fixed D and eta>0, summing over q=O(log X) and choosing R_q=floor((2X)^((1-eta)/(2q+4))/2) gives O_D((log X)^7 X^(1-eta)) eligible primes for violations of

    (2Q+4) log(2r) > (1-eta) log n.

For fixed q this forces r>n^(1/(2q+4)-epsilon) on relative-density-one primes. Similarly the two curvature classes require r>n^(1/2-epsilon) and r>n^(1/3-epsilon), respectively. The dyadic bounds are o(X/log X); the prime number theorem and dyadic summation give relative-density-one statements. All chosen R satisfy the new gate for sufficiently large X, uniformly in q; Q>=1 by A42. These improve the earlier exponents 1/3 and 1/4 and the coefficient 2Q+5. In particular every Q=1 tiling with its zero-acute source crossing a parent corner must now have r>n^(1/2-epsilon), and one without a corner r>n^(1/3-epsilon). The source-crossing-two-or-more case is already excluded on relative-density-one primes by its uniform r bound.

## Evidence and limits

[PrimeProfile55.lean](../sims/PrimeProfile55.lean) passes Lean 4.36.0-rc2 with --error=warning; its nine declarations report only propext, Classical.choice, Quot.sound. They check the two modular Cramer residual identities, coefficient congruences, exact rational-ratio identities, the cleared mismatch identity, quadratic-bound absorption and terminal rank-two inequality. The area comparison, finite-field root count, rank and divisibility argument, real estimates and asymptotic transfer are written analytically above. No independent review or external priority claim. This is a stronger arithmetic restriction on all compatible partitions, not a resolution of the original Q10.2 with unrestricted types or unbounded piece counts.
