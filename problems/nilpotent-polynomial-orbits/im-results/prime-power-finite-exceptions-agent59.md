# Finite exceptional-index theorem for all prime powers, and bounded-factor exact spectrum computation (A59)

2026-12-08. Author-level companion to Sengupta Q3; independent review and external priority pending. No new verified-original count. Uses the exact residue rigidity theorem (exact-residue-period-agent59.md), prime-power period lifting therein, and A65's sharp Jacobsthal bound (sharp-jacobsthal-agent65.md). The structural classification below is independent of the Jacobsthal bound; that bound is used for the fast enumerators.

## 1. Sampled displacements and a two-sign restriction

Write S(r) for the set of exact first-hit lengths of integer-polynomial orbits from r to zero. A first-zero orbit a_0=r,a_1,...,a_m=0 has distinct states, positive before zero; each nonzero displacement d_i=a_(i+1)-a_i divides a_i and all later displacements. In particular |d_i|<=a_i. A sample at step k dividing m is the first-zero orbit of f^k from r, of length m/k; hence a_k-r divides r. By exact residue rigidity, for m>2 all preterminal residues modulo r are distinct. Thus every such proper-divisor displacement has absolute value strictly less than r.

Let p be odd prime and r=p^v. Normalize by D=|a_1-r|=p^j, setting R=r/D and P(X)=f(DX)/D; the coefficients are integral because D divides f(0). Its first displacement is e=+1 or -1. For m>2, R>=m by residue rigidity. Its cycle of 0 modulo p has base length l with 2<=l<=p, and the period lifting theorem gives m=l*d*p^a, d divides p-1, a>=0. For every proper divisor k of m, the normalized state displacement is a signed power of p, and it is a unit modulo p precisely when l does not divide k. Consequently:

(*) There are at most two proper divisors k of m not divisible by l; their residues modulo l must be pairwise distinct.

Indeed a unit displacement is +1 or -1, and equal residues modulo l give equal states modulo p, hence the same sign (p odd), an actual repeat. This applies also to every sampled and normalized orbit.

## 2. Nonprimitive affine restriction

Suppose D>1. P is affine modulo p, with nonzero slope on a cycle of length >=2. Its base length is either p (translation) or divides p-1 (the order of its slope). The derivative of the return is 1 modulo p, so all higher lift multipliers are 1 or p. If m is not a p-power, then l<p divides p-1 and m=l*p^a. Were a>=1, the proper divisors 1,p would both be nonmultiples of l, congruent modulo l, contradicting (*). Thus a=0, m=l divides p-1. Every proper divisor of m is then among the at-most-two indices in (*), so m is prime or the square of a prime. The m=2 case also obeys this lemma: after normalization, R>=p and the unit first displacement forces base period 2.

There is an additional arithmetic test for a square m=q^2 (q prime). Write alpha for the affine slope modulo p, of exact order q^2. The sampled proper-divisor offsets at positions 1 and q are opposite signs, so 1+alpha+...+alpha^(q-1)=-1 mod p. Multiplying by alpha-1 gives alpha^q+alpha=2. Let y=alpha^q, a primitive q-th root modulo p. Then (2-y)^q=y, so p divides the fixed nonzero integer resultant
Res_Y(Phi_q(Y),(2-Y)^q-Y).
Nonzero follows since every complex primitive q-th root y has |2-y|>1. For q=2 this condition forces p=5 (alpha=-2 and alpha^2=-1); for q=3 it forces p=127 (p divides 381=3*127, and 9 divides p-1). The direct modular slope check is easy and is implemented in the filter. Lean checks the geometric identity, affine relation, and scalar q=2,3 eliminations.

## 3. Complete structural necessary theorem

Every nondivisor length m in S(p^v), p odd, belongs to the following finite set independently of v:

- a prime;
- q^b for a prime q and 2<=b<=4;
- q*s for two distinct primes q,s.

In particular m<=p(p-1). More precise records (m,l,d, primitive-first-displacement flag) are given by the restrictions below and in the executable filter; they are necessary, not generally sufficient.

If p divides m but m is not a p-power:
* If l=p, m=p^(a+1)*d with d>1. Every divisor of d is among the proper divisors in (*), so d=q is prime, q divides p-1. The nonprimitive lemma forces D=1. If a>=1, sample at p: its displacement is divisible by p but nonzero and of size <r, and its length p^a*q violates the nonprimitive lemma. Thus m=p*q.
* If l<p, a>=1. The positions 1,p are nonmultiples of l; if a>=2 so is p^2, impossible. For every divisor u of l*d not divisible by l, both u,up are proper nonmultiples, so only u=1 is possible. Hence l=q is prime and l*d is a q-power. If d>1 then q divides p-1, making 1,p congruent mod q, impossible. Therefore d=1, m=p*q, q<p prime with q not dividing p-1. Again D=1.

If p does not divide m, m=l*d, l<p. When d>1, sample at l. Its initial displacement is divisible by p but nonzero and smaller than r. The nonprimitive lemma applies, so d is prime or prime square dividing p-1, and if square it passes the slope test above.
* If l is composite, each prime divisor of m is a proper-divisor nonmultiple of l, so (*) along with position 1 permits only a single prime q: m=q^b,l=q^c. The positions 1,q,...,q^(c-1) imply c<=2, hence c=2, and d=q^(b-2) gives b<=4.
* If l=q is prime, write m=q^b*u, gcd(q,u)=1. Every divisor of u is among (*), hence u=1 or u=s a prime distinct from q. If u=1, d=q^(b-1) gives b<=3. If u=s then d=q^(b-1)*s is prime or prime square, forcing b=1, m=q*s, s divides p-1, and s not congruent to 1 mod q by (*). D=1 if d>1.

This proves the assertion. The bounds m<=p(p-1) follow directly from the records: m=p*q with q<p, or m=l*d with l<=p-1,d<=p-1. Length 2 is realized at every positive r by -2X+4r; lengths dividing r by translations. At p=2 the earlier exact spectrum theorem gives only divisors for v>=2.

The finite list is a substantial sharpening of the optimal *modular* period filter, which permitted unbounded nondivisor lengths as v grows. It supplies a uniform bound on the number of literal exceptional indices at each fixed prime, not just a logarithmic bound growing with v. For p=3 it reduces to the earlier exact spectrum with only optional index 4 after the global six-step obstruction. For p>=5 the feasibility of many individual records is open.

## 4. General exact spectrum with factorization inputs at most 2r+1

This section gives an alternative complete constructive algorithm for arbitrary r>=3. It classifies all nonconstant trajectories of length >=3 and polynomial witnesses, not only their lengths. Handle constant increments separately (indices dividing r), and the exceptional 2 via -2X+4r. Iterate D over positive divisors of r, normalize R=r/D>=3, e=+/-1, P(X)=f(DX)/D. By A65 and residue rigidity a nonconstant normalized trajectory has depth at most min(R,max(4,floor(log_2(3R+1)))). Let x=a_(m-1) be its last positive normalized state. Congruence between x and R gives x-R divides P(x)-P(R)=-(R+e). Therefore x=R+u for a nonzero signed divisor u of R+e. In particular 0<x<=2R+1, and x distinct modulo R from R and R+e. Every displacement divides the final displacement -x. Thus every displacement is a signed divisor of x and also of its current state. This bounds all divisor/factorization inputs by 2r+1 without bounding intermediate states or polynomial degree.

A normalized polynomial P is realizable by an integer-coefficient original polynomial f(X)=D P(X/D) exactly when its coefficient in degree k>=1 is a multiple of D^(k-1). Equivalently, for any integer root order, its Newton coefficients c_k have the same divisibility: the monic Newton products of degree k have integer lower coefficients and the triangular transformation preserves these nested divisibilities in both directions. For a finite trajectory, taking its Newton interpolant is legitimate: monic division by the product of all distinct roots preserves these divisibilities (subtract the top degree terms in decreasing order). Hence exact divisibility tests on the finite interpolant are both necessary and sufficient. The arbitrary polynomial family in original coordinates is one interpolant plus the product of the original orbit-input factors times any integer polynomial.

Two complete enumerators follow:
1. Backward: begin with root x, value 0. If the current first state is a and successor b (initially b=0), choose the preceding displacement d from signed divisors of |b-a| and put y=a-d. Enforce positivity and distinct residues modulo R; add y to reverse Newton interpolation with value a, requiring the new coefficient multiple of D^(k-1) at degree k. Finish at y=R with successor R+e. Each retained predecessor displacement divides x by induction, so the divisor input |b-a| never exceeds x. The depth bound guarantees completeness and termination.
2. Terminal-anchored forward: begin root order (x,R) with known values (0,R+e); their Newton coefficients are (0,(R+e)/(R-x)). At current a, choose displacement from signed divisors of gcd(a,x), or enumerate the smaller arithmetic progression of possible successors within [0,2a] satisfying the new Newton congruence. Require nonzero displacement dividing a and x and divisible by previous displacement, distinct positive preterminal states and residues; when successor x is reached, append known final 0. This has the same completeness and factorization bound. In either algorithm emit the exact Newton witness and verify its values.

The terminal-anchored version materially shrinks the search tree by incorporating the final root at the beginning, rather than discovering it at the end. Exact replay of every nonconstant trajectory m>=3 for r=3..300 against the independent ordinary forward search: 2,468 trajectories, 444,316 ordinary forward nodes, 268,218 backward nodes, 27,535 anchored nodes. Across 56 large starts (six named and 50 seeded uniform starts), forward/anchored nodes 56,185/27,598, local elapsed 0.337/0.106 seconds. These timings are illustrative, not complexity guarantees; backward-only search was slower on the latter benchmark. All code uses exact integer arithmetic. The targeted prime-power solver using Section 3, sampled-tail congruences and the six-step theorem agrees with the all-r solver at 32 starts (primes 3,5,7,11,13,17,19, exponents <=5, r<=200000), with 9,328 versus 79,076 nodes.

## 5. More infinite families with exceptional length four

The four-offset Newton construction (power-three-four-minimum-agent59.md) also works with A=-1 when the base period is 4. Let e=+/-1, q=A-1, B=1+q*A*(h+1), Q(z)=1+q*z+h*z*(z-1), M=|B(B-1)(B-A)|. When -e*r=Q(B) mod M and the intermediate states r+e,r+e*A,r+e*B are positive and distinct, the integer polynomial G(z)=Q(z)+c*z*(z-1)*(z-A), c=(-e*r-Q(B))/(B*(B-1)*(B-A)), gives f(X)=r+e*G(e*(X-r)). The following new progressions satisfy the conditions for every t>=0 (verify initial congruence and p^T=1 mod M):

| p | v=v0+T*t | e | A | B | h | M | Q(B) |
|---|---|---|---|---|---|---|---|
|7|105+210t|-1|-1|87|42|658416|314071|
|11|84+168t|1|-1|113|55|1442784|695855|
|13|252+504t|1|-1|113|55|1442784|695855|

These are explicit existence progressions, not minimal exponent claims. Length four is a nondivisor for these odd primes. For p=5 every exponent admits length four by the scaled affine -2 construction at r=5D.

## Replay

From sims/: python check_anchored.py; python check_prime_power.py; lean PrimePowerSpectrum59.lean. Run anchored_orbit.py r... or prime_power_spectrum.py p N for exact spectrum through exponent N. The full structural and interpolation arguments are analytic; Lean checks only the four displayed scalar identities/consequences. No claim of independent review or external novelty clearance for these new theorems.
