# Analytic elimination of two F11 signed-residual regimes

Agent 83, 2026-12-07, issue #4098. Independent replacement of the finite signed-residual tests in Section 3 of A56's [all-dimensional theorem](eleven-all-dimensional-agent56.md), pinned blob 7e8097451ff6b497ab2be5d49962e5499196d597. Both regimes (three good/four parallel bad lines and two good/five concurrent bad lines) are impossible without profile enumeration, by the elementary Cayley-Bacharach lemma in [prime-signed-cone-threshold-agent83.md](prime-signed-cone-threshold-agent83.md). This does not yet replace the other arrangement/joint cases.

Work over F=F11. A fibre is a multiset of actual heights of mass d+1, minus a multiset of d completed-good heights, so its signed mass is 1. Call a fibre exclusive if d=0. At most g good incidences occur across the fibres in the selected bad wing. Integer coefficients are retained; all moment calculations are modulo 11. The original bad wing has more than seven exclusive unit points, and by the assumed full line mass cap seven these cannot lie on an affine line.

## A. Four parallel bad lines, three good lines

Isolate one bad wing in the signed residual by the other three parallel bad plane equations, a nonzero constant on this wing. In wing coordinates (t,z), the resulting signed function mu has fibres at all 11 values of t, with total good incidence at most three. It annihilates all polynomials of total degree <=6. Its support has size at most 11+2*3=17, and every nonzero integer coefficient is nonzero modulo 11 (absolute values <=4). Homogenization gives a full-support degree-six relation on at most 17 projective points. By the CB lemma (17<18), the support lies on a conic. We may choose the conic over F by linear algebra.

An irreducible geometric conic has at most 12 F-points. At any support point, the other at most eleven points can be paired and covered by at most six lines avoiding that point (no three points of the conic collinear), yielding a forbidden degree-six separator. So the support lies on one line or the union of two lines. Nonrational geometric lines contain at most one F-point; if a line component is nonrational, its conjugate also is and the support cannot cover 11 fibres. The line components relevant here are rational.

If support is on a nonvertical line, every exclusive point lies on that line, contradiction. A vertical line cannot cover all fibres. If a reducible conic has a vertical and a nonvertical line component, subtract the nonvertical full line indicator. It has all moments through six zero, and the difference is supported on just the vertical fibre. On that fibre the actual multiset and the completed-good multiset plus the one baseline height have the same size, at most four, and equal power sums through that size. Newton identities imply equality. Thus again mu is a single nonvertical line. Two vertical components cannot cover the fibres.

It remains to consider two distinct nonvertical lines, heights z_1(t),z_2(t), affine in t. Away from their intersection define w(t) by

    mu_t = w(t) delta_{z_1(t)} + (1-w(t)) delta_{z_2(t)}.

Subtracting the second line and testing t^a z for a=0,...,5 shows that the reduced interpolation polynomial D(t)=w(t)(z_1-z_2)(t) has degree <=4. At a finite intersection put D=0, as dictated by the actual first moment.

If the two lines are nonparallel, D is divisible by their affine difference, giving a polynomial w of degree <=3 agreeing with all the genuine weights away from their intersection. There are at least eight exclusive fibres, so w(w-1) has at least seven distinct roots (allowing the one intersection). Its degree is <=6, hence w is constantly zero or one. At the intersection the signed mass is one anyway, so mu is a single line, impossible.

If the lines are parallel, w has degree <=4. Unless constant zero or one, w(w-1) has at most eight roots. Thus exactly eight exclusive fibres, and three distinct crossing fibres each with one good incidence. Moreover w has degree four and takes each of values 0,1 exactly four times on the exclusive fibres. At the other three fibres, the actual two heights minus the one completed-good height give two nonzero signed coefficients on the lines, necessarily (2,-1) in one order: three distinct heights would not be supported on two lines, and cancellation would give one support point. Thus w is -1 or 2 at each of these three fibres. If k of them equal 2, the sum of w over F is the integer 1+3k, one of 1,4,7,10, nonzero modulo 11. But degree <=4 forces the field sum to be zero. Contradiction.

This proves impossibility of every such wing without any ordered-collision bound or local coefficient enumeration.

## B. Five concurrent bad lines, two good lines

Isolate a bad wing by the other four bad plane equations. Parameterize it from the common centre by t. Up to a nonzero scalar the isolating weight is t^4, so the centre contributes zero. On the ten nonzero fibres, the signed function mu again has mass one in each fibre, total good incidence at most two, and

    sum_{t!=0,z} t^4 mu(t,z) P(t,z)=0  for deg P<=5.

Its support has size <=10+4=14<15, giving a full-support degree-five projective relation with coefficients t^4 mu(t,z). The CB lemma forces the support onto a conic over F.

### B1. Irreducible conic

If its equation has a nonzero z^2 coefficient, view it as a quadratic in z. Its discriminant Delta(t) has degree <=2 and is not a square over the algebraic closure, since otherwise the conic splits. Thus it is linear or a separable quadratic. The quadratic-character sum over F is zero for a linear polynomial and minus the character of the leading coefficient for a separable quadratic. For completeness, the quadratic formula follows by completing the square and counting y^2=x^2-c (c nonzero), which has exactly 10 solutions by (x-y)(x+y)=c. But every nonzero t has some support point, so Delta(t) must be a square or zero for all ten nonzero t. At most two are zeros, giving a character sum >=8-1=7 over F, contradiction.

If the z^2 coefficient vanishes, the equation is A(t)z+B(t)=0 with deg A<=1 and deg B<=2. A cannot vanish identically, since the support covers ten t-values. If A has a nonzero root, B also vanishes there to allow a point, making the conic reducible. Therefore either A is nonzero constant or its unique root is zero. The respective graphs on t!=0 have form

    z=a+b t+c t^2,  or  z=a+b t+c/t.

In either case c!=0 for irreducibility. There is only one possible support point per fibre and its signed weight is one. In the first case test P=z^3: the sum of t^4 z^3 over t!=0 is -c^3, since only exponent 10 contributes. In the second test P=z^4: the sum is -c^4, since only exponent 0 contributes. Both contradict the required moments. Thus the conic must be reducible.

### B2. Reducible conic with a vertical component

A single nonvertical line already contradicts noncollinearity of the exclusive graph. If one component is vertical, subtract the restriction of the other nonvertical line to t!=0. Its weighted moments through degree five vanish since powers of t have exponents between 4 and 9. The difference is supported on one nonzero fibre (or empty). Testing pure z powers, the actual and completed-good-plus-baseline multisets, of equal size <=3, coincide by Newton. Hence all exclusive points are on the same line. Two vertical lines or two nonrational geometric lines cannot cover ten fibres.

### B3. Two nonvertical components

The support has at most 12 points, since there are ten nonzero fibres, at most two crossing fibres, and at most two available support points in each fibre. Multiplying the degree-five relation by either line equation gives a full-support degree-four relation on the points outside that line; if nonempty, it needs at least six points by univariate interpolation on the other line. If one residual is empty the support is collinear and impossible. Therefore there are exactly twelve support points, six exclusively on each line, and no point at the intersection. In particular any finite intersection must have t=0. The two crossing fibres are distinct, each has one good incidence, and each has two support points of signed weights (2,-1), by the argument in A. The other eight fibres split four each between the lines.

Use w(t) on F* as in A, taking values 0 or 1 on the eight exclusive fibres and -1 or 2 at the two crossings u,v. Subtract the weighted second-line restriction and test t^a z for a=0,...,4. For D(t)=w(t)(z_1-z_2)(t) the sums of t^(4+a)D(t) vanish. In the unique reduced Laurent interpolation on F* this forbids powers 2,3,4,5,6 modulo 10, leaving powers -3,-2,-1,0,1.

If the lines are parallel, their difference is a nonzero constant, so w=a t+b+c/t+d/t^2+e/t^3. The polynomial t^6 w(w-1) has degree <=8 and vanishes on the eight exclusive fibres. It is nonzero at u,v where w(w-1)=2. Thus it has degree exactly eight, leading coefficient a^2, and

    t^6 w(w-1) = a^2 (t^10-1)/((t-u)(t-v)).

Evaluating at u and v using the derivative of t^10-1 yields

    a^2 = -2 u^7(u-v) = -2 v^7(v-u).

It follows that u^7=-v^7. Since gcd(7,10)=1, u=-v. Then a^2=-4u^8, a nonsquare in F11 because -1 is nonsquare. Contradiction.

If the lines meet at zero, their affine difference is a nonzero multiple of t, so w has Laurent exponents -4,-3,-2,-1,0, i.e. is a polynomial W(r) of degree <=4 in r=1/t. Write U=1/u,V=1/v. Again W(W-1) is nonzero at U,V with value 2 and zero at the other eight nonzero field elements. Thus its degree is exactly eight and, for the nonzero leading coefficient a of W,

    W(r)(W(r)-1) = a^2 (r^10-1)/((r-U)(r-V)).

Evaluating at U,V gives a^2=-2U(U-V)=-2V(V-U), hence U=-V and a^2=-4U^2, impossible.

These exhaust the conic possibilities and prove that the five-concurrent-bad regime is impossible.

## Scope / review decision

This is an independent analytical ACCEPT of A56's Section 3 signed-residual elimination; in fact its finite local test and collision-cost filtering are unnecessary. It uses only the geometric reduction to a signed wing, the line mass cap seven, and M, and works even without the global bound J<=6. A56's other sections still require independent review. This complements the previously accepted cone step (Sections 1/6) and does not by itself certify the entire all-dimensional theorem or change the singleton minimum. No new original problem count. The new general CB lemma used here is proved in the linked manuscript; independent review requested.
