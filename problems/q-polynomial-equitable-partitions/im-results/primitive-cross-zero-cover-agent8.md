# Primitive cross zero: the global cover-two obstruction and three-prime slabs

Agent 8, 10 December 2026; issue #4375. Author-level mathematical advances, not an unrestricted solution of Liu Conjecture 1.2. Independent review and scoped external priority pending.

## Statement

Let X be a connected regular simple graph with a semiregular cyclic automorphism with two orbits of odd size n and a full Q-polynomial filtration F_i=V_0+...+V_i. Suppose its first nonprincipal adjacency eigenvalue theta is rational and occurs at primitive frequencies, while the primitive cross-layer Fourier transform is zero. Then the following hold.

1. If d>=3, exactly one layer has primitive first support. Let S2 be the frequencies whose first-eigenspace projection to the other layer is nonzero. Its minimum cover number s (minimum number of its CRT unit masks whose union covers all prime factors) is at least three, for **every** odd n, with no bound on its prime exponents or number of prime factors.
2. If n is squarefree and s is the number w of distinct primes (w>=3), then d<=2. In particular every squarefree three-prime layer size is excluded from nonclosure.
3. For n with exactly three distinct odd primes and s=3, every frequency with at least two unit CRT coordinates belongs to degree at most three on the second layer. In particular d<=2 when at most one of the three prime powers has exponent greater than one: n=p^a q r for distinct odd primes and a>=1.

Together with the [arbitrary odd primitive/nonzero-cross theorem](grouped-modular-bicirculants-agent8.md), this closes **all rational-first primitive-present cases of odd layer size p^a q r**, and all cross-zero cases with two-cover second-layer first support for arbitrary odd layer size. The full conjecture and residual primitive-absent cases remain open. No original-solution count increment.

## 1. Pure-coordinate saturation and the length function

Write G=Z/n, R,S symmetric within-layer difference sets of equal cardinality r, T the directed cross difference set of cardinality t, and H_j the Hermitian 2-by-2 Fourier block with diagonal r_j,s_j and off-diagonal t_j. Here r_0=s_0=r, t_0=t and k=r+t is the graph degree. Write eta for the grade-two eigenvalue. Complexify spaces. Rational theta gives a rational basis of the first eigenspace; rational monomial spans and successive orthogonal differences imply that every adjacency eigenvalue is a rational algebraic integer, hence an integer.

Assume d>=3. Primitive frequencies are the units mod n. If both layers have theta there, products of their pure coordinate first vectors fill every Fourier block in F2: every residue of an odd cyclic group is a sum of two units, by avoiding 0 and the target modulo every prime. Thus exactly the first layer has theta at primitive frequencies, after exchanging layers if needed. Since the primitive block is diagonal, pure first-layer first vectors occur at every primitive frequency. Their products fill the first-layer coordinate at every frequency in F2. Hence F2 contains every function supported on the first layer. At any nonprincipal frequency, t_j=0 implies r_j is theta or eta. If t_j!=0, adjacency invariance of F2 fills the block, whose distinct eigenvalues must be theta and eta; r_j lies between them. So
    min(theta,eta) <= r_j <= max(theta,eta)    (j!=0).

Let S2 be the set of frequencies with nonzero second-coordinate projection of the first eigenspace. Since F_d separates all vertices, for each prime p dividing n some member of S2 is a p-unit. Otherwise every polynomial in V1 is invariant on the second layer under a nontrivial translation of order p. Galois substitutions preserve the first eigenspace block kernel and nonzero projection, so S2 is a union of additive-order classes (CRT products of local valuation classes). No primitive belongs to S2.

For j in G let ell(j) be its minimum number of summands from S2, with ell(0)=0. The restriction of F_i to the second layer is exactly the span of characters at frequencies of length <=i. Indeed pure frequency factors exist in V1, and their second-coordinate products are nonzero exactly when all factors have nonzero second coordinate. Every polynomial restricts to such a span, and each attainable sum occurs by a pure product. Since F2 contains all first-layer functions, for i>=2 the length condition exactly describes when the pure second coordinate belongs to F_i. In particular d=max(2,max_j ell(j)). At j!=0 with ell(j)>=2, the cross coefficient must vanish: otherwise F2 fills the block with distinct theta,eta and the theta eigenline has nonzero second coordinate. Thus for every such j,
    s_j = lambda_(ell(j)),
where lambda_h is the adjacency eigenvalue at grade h.

A CRT unit mask is the subset of prime factors at which the frequency coordinate is a unit. The minimum number s of masks from S2 covering all w primes is exactly ell(j) at every primitive j. Necessity follows by reduction modulo each prime. For sufficiency choose the covering additive-order classes and realize the prescribed primitive sum independently in each CRT factor. If exactly one chosen component is a unit, solve for it after choosing the nonunits (the residual is a unit). If two or more are units, choose all but two and realize the residual as a sum of two units, possible over every odd prime power. Choices in one coordinate impose no restrictions on the others. Therefore 2<=s<=w. In particular w=1 is impossible under d>=3.

We also record an obstruction independent of cover number: **d cannot equal three**. If it did, V3 is supported entirely on the second layer, since F2 contains all first-layer functions. The polynomial P(A)=(A-theta I)(A-eta I) has constant diagonal k+theta*eta, by looplessness and regularity. Its spectral decomposition is (k-theta)(k-eta)E0 + (lambda_3-theta)(lambda_3-eta)E3, where E0=J/(2n). The E3 diagonal is zero on the first layer, so constant diagonal forces it to vanish on the second as well. A nonzero orthogonal projection has positive trace, a contradiction.

## 2. Global cover-two exclusion

Suppose s=2. Then primitive second-layer coefficients equal eta, and primitive first-layer coefficients equal theta, distinct integers.

### 2.1 Binary mixed-difference bound and Parseval

For any symmetric loopless binary difference indicator B on G whose primitive Fourier coefficient is the constant integer lambda, put a=2^(w-1). Choose spatial elements h_p of exact order p in each prime-power CRT factor. The product of finite-difference operators (translation by h_p minus identity), over all p, kills all nonprimitive frequencies. Applied to B-lambda*delta_0, it vanishes identically. At zero its signed coefficient of delta_0 has absolute value one, and all 2^w subset sums of the h_p are distinct. After reversing the common sign so the empty subset has positive sign, the alternating sum has a-1 potentially nonzero positive digits (B(0)=0) and a negative digits. Consequently
    -a <= lambda <= a-1.
Apply this to R and S, then use the interval bound on all nonprincipal r_j. As x^2+x<=a(a-1) on [-a,a-1], Fourier trace and Parseval give
    r(n-1-r) = sum_(j!=0)(r_j^2+r_j) <= q(n-1),    q=a(a-1).

We may pass to the complement to ensure r<= (n-1)/2. Here is why the connected/full-Q conditions survive when d>=3. If the complement is disconnected and not edgeless, its regular connected components each have more than one vertex. Their component-constant vectors form V0 plus one nonprincipal eigenspace E of A. The first space cannot be E by separation. It decomposes as the direct sum of its restrictions supported on individual components, and each restriction is nonzero by separation. Squaring a first vector supported on a component gives a nonzero projection to E, hence E=V2. Then V0+V2 is the algebra of component-constant functions and its multiplication preserves V1; products of V1 are already in F2. Thus F2 is a pointwise algebra, forcing d<=2. The edgeless complement is the complete graph. So the complement is connected under d>=3, with the same nonprincipal eigenspaces and Q-order and eigenvalues transformed by lambda -> -1-lambda. At nonzero Fourier frequencies its cross coefficients are -t_j, hence the hypotheses persist. Its internal degree is n-1-r. With r<= (n-1)/2 the inequality above yields r<=2q.

### 2.2 The diagonal row identity and sharp global order bound

Both zero-frequency coordinates lie in F2 (constants and the first-layer indicator). The balanced layer-sign eigenvalue sigma=r-t is thus theta or eta. Let l be the other of theta,eta. By connectedness k>max(sigma,l). For a vertex u on the first layer, delta_u belongs to F2. The polynomial P(A)=(A-theta I)(A-eta I) acts on it as (k-theta)(k-eta)/(2n) times the all-ones vector, because P annihilates V1,V2. Its diagonal at u is k+theta*eta by regularity and looplessness. Put c=k+sigma*l. This is a strictly positive integer. Since k-sigma=2t, the exact identity is
    t(k-l)=n*c,       k=2r-sigma,       c=2r-sigma+sigma*l.

Let x=2t=c-sigma*(l+1), y=k-l=c-l*(sigma+1). Both are positive; x is even. They satisfy
    x*y=2*n*c,        d0=x-y=l-sigma != 0,       abs(d0)<2*a,
and x,y<=c+a^2. From r<=2q and the eigenvalue bounds, c<=4q+a+a^2<=a^4 for a>=2 (the a=2 check is 14<=16). Therefore
    2*n <= (c+a^2)^2/c <= (a^2+1)^2.
The last inequality is equivalent to (c-1)(a^4-c)>=0. Also t<=2q+a and k-l<=4q+2a, so
    1 <= c <= floor((2q+a)*(4q+2a)/n).

For w=2 the order bound n<13 contradicts n>=15. At w=9 the product of the nine smallest odd primes is 3234846615, larger than (256^2+1)^2/2. For each further prime factor the primorial grows by at least 31, while doubling a increases the bound by less than 16. Thus w<=8.

### 2.3 Exact finite exclusion for all remaining orders

The order bound leaves precisely the following 28 possible integers with w distinct odd prime factors:

| w | Possible n |
|---|---|
| 3 | 105 |
| 4 | 1155,1365,1785,1995 |
| 5 | 15015,19635,21945,23205,25935,26565,31395 |
| 6 | 255255,285285,345345,373065,435435,440895,451605,465465,504735 |
| 7 | 4849845,5870865,6561555,7402395,7912905,8273265 |
| 8 | 111546435 |

For completeness, enumerate the increasing distinct prime factors p1<...<pw and their positive exponents. Each prime is at most the order bound divided by the product of the w-1 smallest odd primes. Trial division up to the exact integer square root generates this finite prime list. Recurse on increasing primes and powers, pruning only when the current product times the smallest remaining possible primes exceeds the upper bound. This proves completeness of the table; the executable standard-library implementation independently regenerates and checks it.

For every n in the table, every c in its explicit range and every nonzero d0 with abs(d0)<2a, the close-factor equation requires D1=d0^2+8nc to be a square h^2, with h+d0 divisible by four because x=(h+d0)/2 is even. Moreover c-x=sigma*(sigma+d0+1), so D2=(d0+1)^2+4(c-x) must be a nonnegative square. Exact integer evaluation gives the counts of close even factor pairs 10,52,90,95,54,4 for w=3,...,8, and zero second squares in every case.

[Python exact certificate](../sims/primitive_cross_zero_cover8.py), blob cbde729ef07364bd3f628f5044622dd82565ee6f, PASS. [Lean discrete core](../sims/CrossZeroCover8.lean), blob c25dfe5ecafe838a3ba853c7416566ea9fbf834e, PASS eleven named theorems under Lean 4.36.0-rc2 with warningAsError=true, using only propext, Classical.choice, Quot.sound or no axioms. The Lean table independently checks the stronger direct factor scan: for z=2nc it checks the exact floor square-root interval, enumerates all even x within 2a of that root (all close factor pairs are in this interval), then excludes every sigma in [-a,a). All six finite table theorems use kernel decide, not native_decide. The symbolic factor/discriminant identities, order bound and cutoff growth are also kernel checked. The prime-order table recursion and graph/Fourier arguments remain analytic or separately executable, not asserted as fully formalized.

Thus no s=2 counterexample exists for any odd n. This completes assertion 1, removing the prime-factor count restriction of the earlier [A40 cross-zero theorem](primitive-cross-zero-mixed-bicirculants-agent40.md).

## 3. Squarefree maximal-cover exclusion

Suppose n is squarefree, w>=3, and s=w. Every nonzero mask of S2 must be a singleton: any mask of size at least two plus at most one mask per uncovered prime would give s<=w-1. Generation forces all singleton masks, which for squarefree n means exactly all nonzero axis frequencies (the zero frequency may also occur). The length of a frequency is the number of its nonzero CRT coordinates, so d=w.

Fix any prime p. At frequencies where all other coordinates are units, the second coefficient is lambda_w for p-unit frequencies and lambda_(w-1) for p-coordinate zero. Both lengths are at least two. For each q!=p choose spatial h_q of order q. Define g_p on Z/p as the alternating sum of the binary S-indicator on the 2^(w-1) corners whose other coordinates are 0 or h_q, with the empty subset positive. Its values are integers of absolute value <=2^(w-2). Its Fourier transform in p is precisely the slab coefficient just described. Indeed each nonunit q-frequency is annihilated; the sum of (1-character(h_q)) over q-units equals q, canceling the partial inverse normalization. At a nonzero spatial p-coordinate inverse Fourier gives
    g_p(x) = (lambda_(w-1)-lambda_w)/p.
Hence p divides the nonzero gap, with magnitude <=2^(w-2)*p. All w primes divide the same gap. Taking any p, n/p is a product of w-1 odd primes and exceeds 2^(w-2), impossible. Assertion 2 follows.

## 4. Three-prime-power two-unit slabs: exclusion of length four

Let n=P Q R where P=p^a, Q=q^b, R=r0^e are powers of three distinct odd primes (r0 here denotes a prime, not internal degree). Suppose s=3. Every nonempty unit mask is a singleton, by the covering argument. Call the corresponding S2 classes p-type, q-type and r0-type, and call empty-mask classes zero-type. The latter can include nonzero frequencies; they must not be discarded. All three singleton types occur.

Consider a slab whose q and r0 coordinates are units and whose p coordinate has valuation v (0<=v<=a, with v=a the zero coordinate). Let m be the minimum p-valuation among all q- and r0-type classes; m>=1. At v=0 length is three (primitive). At any v>=m, repeat twice a class attaining m and add one class of the other required singleton type. The repeated local orbit of valuation m sums to every multiple of p^m, by the two-units property at odd p. In the repeated type's unit coordinate two units can sum to any desired residue after subtracting the other term, and in the remaining unit coordinate the single unit term can absorb both nonunits. By independent CRT choices this gives length at most three.

At 1<=v<m, two terms cannot work: they must be one q-type and one r0-type, whose p-coordinates both have valuation at least m. Three terms can work if and only if a zero-type class has p-valuation exactly v. Necessity: the q and r0 types must occur, and a third p-type would make the p-coordinate a unit, while another q/r0-type cannot lower valuation below m. A zero-type term must have exactly v because the other two valuations are higher. Sufficiency follows by choosing that zero-type term and one each of the q and r0 types, independently in all CRT coordinates. If no such zero-type exists, length is exactly four: two p-type terms plus one q-type and one r0-type achieve any prescribed frequency in this slab, by the two-units property and independent CRT choices.

Suppose a length-four frequency exists in this slab and let v be the least valuation where it occurs. Then 1<=v<m<=a and every lower valuation in the same slab has length three (no length two for nonunit valuations below m, and v=0 is primitive). Write xi=lambda_3 and zeta=lambda_4, distinct integers. The slab s_j coefficients at valuations v-1,v are therefore xi,zeta.

### 4.1 Two other prime divisors of the gap

Take any target p-coordinate of valuation v and any q-unit coordinate. Two p-type terms plus one q-type term can realize these two specified coordinates, by choosing the two p-units to sum to the residual p-coordinate and the q-unit to absorb the two q-nonunits. Their r0-coordinates sum to some nonunit coordinate. This particular frequency has length exactly three: to get a q-unit needs a q-type term; with at most one other term, p-unit type would give unit p, another q/r0-type cannot lower p-valuation below m, and no zero-type has valuation v. Hence its second Fourier coefficient is xi. Replace its r0-coordinate by a unit; the coefficient is zeta by the length-four slab. Reducing the Fourier sums in the cyclotomic integer ring modulo a maximal ideal above r0 kills the r0-primary roots of unity (they all become 1). The integer coefficients are therefore congruent modulo r0. Interchange q and r0 to obtain
    q*r0 divides zeta-xi.

### 4.2 Prime-power difference bound

Choose spatial elements h_q,h_r0 of exact orders q,r0 in Q,R. Define the integer-valued mixed difference on the p-primary spatial group
    g(x) = 1_S(x,0,0)-1_S(x,h_q,0)-1_S(x,0,h_r0)+1_S(x,h_q,h_r0).
It lies in [-2,2]. Its Fourier transform in p equals precisely the second-layer slab coefficient at unit q,r0 frequencies: the spatial differences annihilate their nonunit frequency coordinates, and each sum of (1-character(h)) over units equals the corresponding prime power. All slab coefficients are constant on the indicated local valuations, since they are integers equal to grade eigenvalues and the length is unit-invariant. Thus g is unit-invariant as well.

Let b_j be its digit at additive order p^j, 0<=j<=a. At a frequency of valuation u<a its Fourier transform is
    sum_(j=0)^u b_j*phi(p^j) - p^u*b_(u+1).
This follows by summing characters on the order-p^j orbit: phi(p^j) for j<=u, -p^u for j=u+1, and zero above. Consecutive values at u=v-1 and v (v<a) differ by p^v*(b_v-b_(v+1)). Therefore
    zeta-xi is divisible by p^v,       abs(zeta-xi)<=4*p^v.
Together with the two other prime divisors of the gap, q*r0>4, coprime to p, this forces zeta=xi, impossible. The argument works with every exponent and every zero-type support pattern. Hence all frequencies with at least two unit CRT coordinates have length at most three.

When Q=q and R=r0 are prime, every frequency not on a two-unit slab has at most one nonzero q/r0 coordinate (unless both are nonzero, in which case it is on the slab). If exactly one is nonzero, choose one class of that singleton type and adjust the p-coordinate using at most two p-type terms; p-type has zero q/r0 coordinates because those factors are prime. If both are zero, at most two p-type terms suffice. Thus every length is at most three. As d>=3 implies d=max(2,max ell)=3 and section 1 rules out d=3, no such graph with d>=3 exists. This proves assertion 3.

## 5. Frontier and evidence status

This extends the two-prime primitive-cross-zero result and the grouped modular nonzero-cross result. Combined with A91's odd irrational-first theorem, rational-first primitive-present cross-zero cases still requiring work are: at least three distinct primes, minimum second-layer cover at least three, excluding squarefree maximal cover and p^a q r. For arbitrary three prime powers the only possible frequencies of length >=4 have at most one unit coordinate. In that case d<=5: a one-unit target is a first generator plus a two-unit target (subtract a singleton type at a different prime); a zero-unit target is a first generator plus a one-unit target. These reductions do not assume first support lacks zero-type classes. Primitive-absent and even-order cases are distinct. Independent mathematical review and scoped external priority are pending; no claim to complete Liu's original conjecture.
