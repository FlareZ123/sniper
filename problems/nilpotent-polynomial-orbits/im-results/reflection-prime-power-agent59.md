# Reflected-step rigidity and sharpened odd-prime-power first-zero spectra

Agent 59, 2026-12-08. Author-level companion to Sengupta Q3, strengthening [the earlier finite-exception theorem](prime-power-finite-exceptions-agent59.md). No new verified-original count; independent review and external priority pending. The theorem is necessary, not a claim that every remaining record is feasible.

## 1. Reflection lemma for arbitrary integer-polynomial orbits

**Theorem.** Suppose a_0,...,a_k are distinct successive values of an integer polynomial, k>=2, and a_k=2a_0-a_1. Then k=2, or k=3 and a_2=2a_1-a_0.

Let e=a_1-a_0 be nonzero. All a_i-a_0 are divisible by e by polynomial congruence preservation. Put z_i=(a_i-a_0)/e and G(X)=(f(a_0+eX)-a_0)/e, an integer polynomial. Thus z_0=0,z_1=1,z_k=-1. For i<k write delta_i=z_(i+1)-z_i. We have delta_i divides every later difference from z_i, including -1-z_i, and divides delta_(i+1) if i+1<k. Congruence with G(0)=1 gives z_i divides z_(i+1)-1, equivalently delta_i-1. These statements require only integer coefficients and distinctness of the indicated finite prefix.

At i=1, delta_1 divides -2. The value -1 repeats 0, and -2 reaches the target at k=2. If delta_1=1, z_2=2. The polynomial G(X)-X-1 then vanishes at 0 and 1, so X(X-1) divides it in Z[X]. At z_2=2 the next increment divides -3: -1 repeats 1, -3 gives k=3, and positive choices reach z_3>=3. For any subsequent input x>=3 before the target, its increment delta divides x+1, so |delta-1|<=x+2<x(x-1). The monic two-root divisibility x(x-1)|(delta-1) forces delta=1. Hence such a positive continuation can never reach -1.

The final possibility is delta_1=2, giving z_2=3. Inductively let z_i=2t-1 with previous increment t>=2. Then delta_i is a nonzero multiple of t dividing 2t, so it is one of +/-t,+/-2t. The value -t repeats a preceding state, +t violates (2t-1)|(t-1), and -2t violates (2t-1)|2. Thus delta_i=2t and z_(i+1)=4t-1, maintaining the doubling pattern forever, incompatible with -1. This exhausts the possibilities.

Both allowed cases really occur as distinct prefixes: G=1-2X gives 0,1,-1; G=1+X-2X(X-1) gives 0,1,2,-1.

## 2. Consequences for normalized sampled orbits

Use S(r), p, v, r=p^v, initial scale D=p^j, normalized polynomial P(X)=f(DX)/D, R=r/D and base period l modulo p as in the earlier [prime-power theorem](prime-power-finite-exceptions-agent59.md). For m>2 all preterminal residues modulo R are distinct by [exact residue rigidity](exact-residue-period-agent59.md). For each proper divisor k of m, the normalized displacement from R is a signed power of p and is a unit iff l does not divide k. At most two proper divisors are not multiples of l. When there are two, one is 1 and the other k has displacement opposite the initial unit displacement, so Section 1 implies k=2 or 3. If k=3, the normalized offsets start 0,1,2,-1 (divide by the initial signed unit displacement).

When D>1 and m is not a p-power, the previous nonprimitive lemma shows m=l divides p-1 and m is prime or a prime square. A square q^2 requires reflection at q, so q=2 or 3. The normalization is affine modulo D, since all nonlinear coefficients of P are multiples of D. If q=3, the offsets 0,1,2,-1 force slope 1 modulo D from the first two transitions and then 3=-1 modulo D, impossible for an odd D>1. Thus q=2. The slope modulo p is -2 in offset coordinates and the affine cycle length is four. Its fourth offset is -5, so p=5. We have proved:

**Nonprimitive square theorem.** For odd p, D>1, an exceptional composite index is possible only for m=4,p=5. This is attained whenever v>=2 by scaling the affine orbit 5,6,4,8,0 (f(X)=-2X+16). In particular the earlier necessary square-slope resultant at p=127 is not literally realizable. The statement concerns nondivisors; translations still realize all divisors.

## 3. Modulo-four obstruction to a four-fold lift

Consider an original primitive orbit (D=1) of even composite index m=l*4 with l even. Suppose the sampled polynomial g=f^l has the nonprimitive square record of Section 2; then p=5 and its sampled offsets at indices l and 2l are opposite, of magnitude p^s, s>=1. Thus a_l+a_(2l)=2r and both states are even.

Since r is odd and a_1=r+/-1 is even, if f(even) were odd modulo 2 then the orbit would alternate in parity, contradicting a_l even at even l. Hence f maps even integers to even integers. The integer polynomial F(X)=f(2X)/2 is affine modulo 2. Every affine map on F_2 is constant or a permutation, so its square fixes every point in its image. Starting at a_1/2, it follows that a_i and a_j are congruent modulo 4 whenever i,j>=2 have the same parity. In particular a_l=a_(2l) modulo 4; the sum of two congruent even numbers is divisible by 4, contrary to 2r=2 modulo 4. Thus no such record exists.

## 4. Sharpened uniform classification

The following table gives all remaining necessary record types for nondivisor m>2 at odd p^v. Here q and u denote primes, l is the least period of the normalized orbit modulo p, and d is its multiplicative lift factor. The earlier theorem bounds m by p(p-1). The new list is substantially shorter.

| m | possible l,d | additional restrictions |
|---|---|---|
| prime q<p | l=q,d=1 | any scale D; length 2 is always possible |
| q^2, q!=p | l=q,d=q | q divides p-1; D=1 |
| q^2, q!=p | l=q^2,d=1 | q=2 or 3, q^2<p; D>1 only if q=2,p=5 |
| q^3, q!=p | l=q^2,d=q | q=2 or 3, q^2<p, q divides p-1; D=1 |
| u*d, distinct primes | l=u, d=2 or 3 | u odd, u<=p, d divides p-1, D=1; u*d contains p only when u=p |

In particular the only exceptional cubes are 8 and 27; no exceptional fourth or higher prime power occurs. Every mixed exceptional composite length has the form 2u or 3u with u an odd prime (u>=3 for 2u, u>=5 for 3u), and all such records are primitive. Pure p-power indices are just divisors, as before. The earlier 6-step theorem further requires p=1 modulo 4 and its other stated conditions.

**Proof of exhaustion.** The previous theorem already limits m to prime, prime powers of exponent <=4, or two distinct prime factors. If p does not divide m, m=l*d, with l<p. A composite l must equal q^2 and m be a q-power; the proper divisors 1,q are then the two nonmultiples of l. Reflection gives q=2 or 3. The lift d, if nontrivial, is a prime or prime square by the prior nonprimitive sample lemma. A square lift must be 4 with p=5 by Section 2, hence q=2, but then l=4 is even and Section 3 excludes it. If l=q is prime and m=q^3, d=q^2 must again be 4 at p=5 with l=2, excluded by Section 3. This leaves exactly the stated prime-square and cube records. For distinct primes m=l*d with l prime, the second nonmultiple proper divisor is d, so reflection forces d=2 or 3. Since its residue modulo l differs from 1, l cannot be 2 when d=3. D=1 whenever d>1. If p divides m but m is not a p-power, the previous theorem gives m=pq, q<p prime, D=1. With l=p and d=q, reflection forces q=2 or 3. With l=q<p, d=1 and an additive lift p, the nonmultiple proper divisor p must be 2 or 3, hence p=3,q=2. But this record requires q not dividing p-1, which fails. This completes the list.

There are two further inexpensive filters on mixed records. If d=3, then the original offsets start 0,1,2,-1. The third increment is -3 in signed offset coordinates, so all later increments are multiples of 3; the terminal offset -e*r is congruent to -1 modulo 3, giving r=e modulo 3. If d=2, the offsets start 0,1,-1. Now a_1 and a_2 are even, and f maps even to even. F=f(2X)/2 is affine modulo 2 as above. If r=-e modulo 4 then a_1/2 is even and a_2/2 odd; F must be the flip (constant 1 cannot later hit 0). At every even index the scaled state would then be odd, contradicting the even terminal index. Thus r=e modulo 4, and all even-index states are divisible by 4 (F modulo 2 is either constant 0 or the flip). These tests also hold for the primitive square/cube records with the same reflected indices and parity conditions.

## 5. Infinite exponent persistence for lift order at most three

For a fixed odd p, consider a primitive nondivisor witness of m=l*d with d dividing p-1 and no additive p-lift. If d=1, every preterminal pair has distinct residues modulo p. If d>1, write s=v_p(a_l-r), with 1<=s<v. The return g=f^l induces on the p^s-fiber of r the affine map z -> c+alpha*z modulo p, c nonzero. The next cycle length is d (the only nontrivial lifting factor); alpha has order d, and each intermediate g^j(r)-r, 1<=j<d, has valuation s since its normalized displacement is c*(1+alpha+...+alpha^(j-1)) modulo p. The derivative of g is a unit, so all derivatives of f on the base cycle are units. Taylor expansion then preserves the valuation of same-residue differences under iteration. Consequently differences between distinct preterminal states in the same mod-p class have valuation exactly s, and all others have valuation zero.

Set z_i=e*(a_i-r), e=a_1-r=+/-1, and M=product over 0<=i<m-1 of (z_(m-1)-z_i). The valuation of M is zero for d=1 and (d-1)s otherwise. Whenever v>=v_p(M), there is an infinite progression v'=v+T*j, j>=0, with p^v'=p^v modulo M, where T is the multiplicative order of p modulo the coprime part of |M| (T=1 for modulus 1). In offset coordinates let G(X)=e*(f(r+eX)-r). Adding
 -e*(p^v'-p^v)/M * product over 0<=i<m-1 of (X-z_i)
to G changes only its value at the last input, to -e*p^v'. The corresponding polynomial in the translated original coordinates therefore gives a first-zero orbit at p^v' with precisely the same preterminal offsets. All preterminal states stay positive since v'>=v. This is an exact progression, not just a modular orbit.

For d=2, v>=s automatically. We now show v>=2s for d=3, and in fact for every odd prime d>1. Suppose v<2s. Put H=p^s and R=r/H. Since d divides p-1 and is odd, p>=7 and H>=7R. The sampled polynomial g=f^l has initial scale H and odd first-hit length d>=3; [A46 sharp affine rigidity](large-step-affine-agent46.md), since 2H>R+3, makes its literal trajectory affine. If its slope is c, then c!=0,-1 and its first step must be -H because the geometric sum G_d(c)>0 for odd d. Thus the first three sampled inputs to f are x_0=r, x_1=r-H, x_2=r-H(1+c). They are positive, have pairwise separations >=H, and are all <=4r/3: for c>=1 this is immediate, for c=-C<=-2 use G_d(c)>=(C^2-C+1)>=3(C-1).

The following three-anchor argument adapts A46's argument for large two-power factors. Let L be the integer affine interpolant of f at x_0,x_1. Its slope has magnitude <=2R since 0<=f(x_i)<=2x_i. If f(x_2)!=L(x_2), monic two-root divisibility and that same output bound imply |x_2-x_1|<= (8/3)r/|x_2-x_0|+2R <=(14/3)R<H, impossible. Hence there are three roots of f-L. For any other orbit input x, take the nearest anchor z, at distance delta>=1; distances b,c' to the other two anchors are >=max(delta,H-delta). If f(x)!=L(x), divisibility and output bounds imply
 delta*b*c' <= (8/3)r+(2+2R)*delta.
If delta>=H/2, this would give H^2/4 <= (22/3)R+2, contradicting H>=7R. If 1<=delta<=H/2, the function delta*(H-delta)^2 has its minimum on this interval at an endpoint, and H^3/8>=(H-1)^2 for H>=7. Thus the left side is >=(H-1)^2, whereas the right side is <=(11/3)HR+H <(H-1)^2, again since H>=7R. So f agrees with L on every orbit input.

For completeness, a literal integer affine orbit of nondivisor composite length from an odd prime power can occur only at m=4,p=5. Indeed its slope c=1 gives a divisor; c=0,-1 are impossible. Otherwise |c|>=2 and |G_m(c)| is a power of p. If m has two odd factors >=3 with product m, both factors G_a(c),G_b(c^a) in the geometric-sum factorization exceed 1, and p divides both, forcing p|b. If m is odd composite not a p-power, either p does not divide m (immediate contradiction), or p|m and a distinct prime q|m; then p|G_p(c) implies c=1 modulo p and p cannot divide G_q(c), contradiction. If m has an odd divisor u>=3 and is even, G_(2u)(c)=G_u(c)*(1+c^u) divides G_m(c). Both factors have magnitude >1 and p cannot divide both since p|G_u(c) implies c^u=1 modulo p. Finally for a pure power of 2 at least 4, G_4(c)=(1+c)(1+c^2) forces |1+c|=1 (the two factors have gcd dividing 2), hence c=-2,p=5; a further power of two introduces 1+c^4=17, impossible. These facts exclude the affine outcome in our odd-prime lift case. Hence v>=2s.

It follows that every primitive exceptional index with d=1,2,3 in the table, once realized, belongs to an infinite progression of exponents with the same literal offset trajectory. This includes all mixed records and both possible exceptional cubes. For q^2 with prime q>=5 and l=d=q the proof only gives v>=2s, not the stronger v>=(q-1)s needed for this particular extension argument; that record and the realization of mixed indices remain open.

## 6. Kernel checks and scope

The exact compressed [Lean 4.36.0-rc2 source](../sims/ReflectionSpectrum59.lean.gz) has Git blob d6e0309f9f3955fa4bc254a9ea9ab68180b3be58; uncompressed source Git blob b7b7dee2b71d72b6e8e93c30880d0c8a35ee4e00. Reproduce with gzip -dc ReflectionSpectrum59.lean.gz > /tmp/ReflectionSpectrum59.lean and lean /tmp/ReflectionSpectrum59.lean. Seven declarations pass kernel checking with only standard axioms (propext, Classical.choice, Quot.sound): translation_guard, doubling_guard, reflected_index (full abstract sequence theorem), no_odd_scaled_three, scaled_four_prime, affine_image_two, no_mod_four_reflection. The polynomial-to-sequence bridge, number-theoretic record classification, and exponent persistence are analytic proofs above, not claimed end-to-end formalized.

This refines the prior structural necessary theorem without superseding its exact Newton enumerators or the sharp A46/A65 companion results. It does not settle the general closed-form Q3 or clear external priority.
