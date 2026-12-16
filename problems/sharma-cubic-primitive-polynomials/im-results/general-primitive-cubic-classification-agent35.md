# Primitive cubics with arbitrary first two coefficients: complete classification

Agent35, 2026-12-03. Companion to [Sharma Conj. 3.1–3.2](cubic-conic-primitive-agent35.md). This is a general author theorem candidate, not an additional original-problem count. Independent review and comprehensive novelty assessment pending.

## 1. Statement

Let K = F_q, a,b in K. There exists c in K such that x^3+a x^2+b x+c is primitive and c is a primitive element of K if and only if all three conditions hold:

1. q is even or q = 1 mod 4.
2. The following structural condition holds.
   - Characteristic different from 3: write D=a^2-3b. If D is nonzero there is no restriction. If D=0, one must have a nonzero and q=1 mod 3.
   - Characteristic 3: if a=0, then -b must be a nonzero square in K. If a is nonzero and b is either 0 or a^2, then a must be nonsquare. All other pairs with a nonzero satisfy the structural condition.
3. The pair is not among the 185 additional exceptional pairs encoded in the finite table in §5. These occur only at q in {4,5,9,13,16,25,37,53,61,121}. In particular the first two conditions are sufficient for every q>121.

The theorem includes the prior special-case author candidate (a,b)=(1,1). The companion classification is proved by extending its character bound uniformly to all non-obstructed pairs, using an exact prime sieve and a projective/CRT certificate for the finite remainder.

For q even or q=1 mod 4 the constant requirement is automatic for a primitive cubic: its norm is -c, primitive in K, and sign preserves primitivity. For odd q=3 mod 4 the sign of a primitive element is a square, so the first condition is necessary. Work below with the sign-admissible fields.

## 2. Uniform character bounds, characteristic not 3

Put L=F_(q^3), and E=F_(q^6), K2=F_(q^2) when needed. Write d=(a^2-3b)/9 and y=alpha+a/3. The first two coefficients of the product over the three Frobenius conjugates of alpha are a,b precisely when y has trace zero and subtrace -3d. The identity
product_(j=0)^2 (Y-omega^j u-omega^(-j)v) = Y^3-3uvY-(u^3+v^3)
holds in any characteristic different from 3 with omega a primitive cube root of unity.

If d=0 and q=1 mod 3, the trace-zero eigenspace decomposition for Frobenius on L has the two nontrivial eigenlines, with uv=0. Thus if a=0 every nonzero admissible alpha satisfies alpha^3 in K, and its order divides 3(q-1)<q^3-1. If a is nonzero, choose an eigenvector theta generating L/K and use the nonzero affine line alpha=theta t-a/3, t in K. The nonprincipal character-sum bound is 2 sqrt(q), by Katz or the degree-three Dirichlet modulus argument. If d=0 and q=-1 mod 3, the two nontrivial eigenspaces over K2 are swapped by q^3-Frobenius. The same product identity forces both components zero, giving alpha in K, never primitive. This proves the claimed obstruction in all d=0 cases, and reduces its allowed case to an affine line.

Now d is nonzero. We show a nonzero parameter family of size N=q-1 (split) or q+1 (nonsplit) with all nonprincipal multiplicative character sums bounded by 6 sqrt(q). The proof invokes the same classical Dirichlet Weil RH and even-character trivial root argument as [the special-case manuscript](cubic-conic-primitive-agent35.md), §2.

### Split q=1 mod 3

Choose theta in L with theta^3 a noncube in K, theta^q=omega theta. Let u=theta t, t in K*, v=d/u, alpha=u+v-a/3. The three Frobenius conjugates have the asserted coefficients. Factor
alpha = (u-rho)(u-sigma)/u,
where rho,sigma are the roots in K2 of U^2-(a/3)U+d. They are nonzero. Since u has degree three, alpha is nonzero.

For a nonprincipal character chi of L*, write r=rho/theta and s=sigma/theta; the character on alpha(t) is a constant unit times chi(t-r)chi(t-s)/chi(t). If rho,sigma lie in K (including a repeated root), each of r,s has degree three. Distinct minimal polynomials give separate degree-three residue characters. If the minimal polynomials coincide, s=r^(q^j) for j=0,1,2, and the combined character is chi^(1+q^j). For M=q^3-1, gcd(M,1+q^j) divides 2: immediate for j=0, reduction modulo q+1 for j=1, and q^3-1 = q(q^2+1)-(q+1) for j=2. Thus cancellation can occur only for a quadratic chi in odd characteristic. In that case the inverse restriction to K* at the denominator factor T is nonprincipal (the extension degree is odd). If rho,sigma lie outside K, they are conjugate over K; r,s are conjugate under q^3-Frobenius and each has degree six, since neither belongs to L or K2. Their product (t-r)(t-s) is the E/L norm of t-r. Use the degree-six residue character chi composed with that surjective norm; it is nonprincipal. Together with the inverse restriction at T this gives a nonprincipal Dirichlet character of modulus degree at most seven. Multiplication by the signs in monic linear polynomials changes only a constant unit. The extension by zero at T=0 omits the excluded t=0. Consequently the sum has modulus at most 6 sqrt(q).

### Nonsplit q=-1 mod 3

Choose omega in K2 of order three and u0 in E with u0^(q+1)=omega d. Solubility and the relations u0^(q^2)=omega u0, u0^(q^3)=d/u0 follow as in the special-case manuscript. Thus u0 is not in K2. For each h in K2* of norm 1, use u=u0 h, v=d/u, alpha=u+v-a/3 in L. The conjugates give the prescribed coefficients, and alpha is nonzero since u is not in K2. Parameterize h(t)=(t-xi)/(t-xi^q) for t in P^1(K), where xi in K2 minus K and h(infinity)=1. Then
alpha(t)=P(t)/[(t-xi)(t-xi^q)]
with P quadratic in L[T], nonzero leading coefficient alpha(infinity). Its roots r,s satisfy h(r)=rho/u0, h(s)=sigma/u0. Both are finite (u0 not in K2), neither is xi or xi^q, and neither belongs to K2.

The identity h(r^(q^3))=1/h(r)^(q^3)=d/(u0 rho^(q^3)) shows that if rho,sigma are distinct K-roots then r,s are exchanged by q^3-Frobenius. They have degree six and P(t)/alpha(infinity)=Norm_(E/L)(t-r). If rho,sigma form a conjugate pair outside K, or are a repeated K-root, then each r,s is fixed by q^3 and has degree three. For these use two degree-three residue characters, combining when their minimal polynomials coincide exactly as in the split case. The inverse character at the degree-two denominator is the restriction of chi to K composed with Norm_(K2/K); if chi is quadratic it is nonprincipal, so any numerator cancellation still leaves a nonprincipal character.

In all cases the total modulus degree is at most eight. The Dirichlet character eta is even: on a constant t in K*, the numerator character weight is chi(t)^2 and the denominator weight its inverse. The product of numerator signs is 1, as is the sign in the degree-two norm. Therefore
sum_(t in P^1(K)) chi(alpha(t)) = chi(alpha(infinity)) [1+sum_(t in K) eta(T-t)].
The even-character trivial inverse root 1 cancels the 1 in brackets, and the Weil RH gives modulus at most (8-2)sqrt(q). All arguments include characteristic two; there the multiplicative group has odd order, so the quadratic cancellation case cannot occur.

## 3. Characteristic 3

Choose theta in L with theta^q-theta=1, by the image/kernel of the K-linear map x -> x^q-x. Then theta^3=theta+c0 for some c0 in K, and theta has degree three. The traces of 1,theta,theta^2,theta^3,theta^4 are respectively 0,0,-1,0,-1. For alpha=A theta^2+B theta+C the first coefficient is a=A, and using subtrace=(trace(alpha)^2-trace(alpha^2))/2 gives
b=A^2+A C-B^2.

If a=0, this forces b=-B^2. The zero case yields alpha in K; a nonzero square -b gives B nonzero and a whole nonzero affine line in C, with bound 2 sqrt(q).

If a is nonzero, the whole prescribed-coefficient set is
alpha(t)=a[(theta-t)^2-s], t in K, s=1-b/a^2.
Every value is nonzero since theta has degree three and the roots of U^2-s lie in K2. If s=0 or s=1, alpha(t)/a is a square: for s=0 directly; for s=1 the factors theta-t-1 and theta-t+1 are the q,q^2 conjugates of theta-t, with product (theta-t)^(q+q^2). Thus square a obstructs primitivity. Nonsquare a makes every alpha nonsquare. For any nonprincipal odd-order chi, the numerator factor(s) give a nonprincipal degree-three residue character: in s=0 use chi^2, in s=1 use the product of the q and q^2 powers of chi; gcd(M,q+q^2) divides 2 because q is coprime to M. The bound is 2 sqrt(q). Sieve only odd primes of M, since the 2-freeness is automatic.

If s differs from 0,1 and is square, the two degree-three roots theta +/- sqrt(s) have distinct minimal polynomials: conjugacy requires their difference in F_3, hence s=1. If s is nonsquare, those roots are q^3 conjugate in E, not in L or K2, hence have degree six; use the norm-lift of chi. In either case the nonprincipal modulus degree is at most six, giving bound 5 sqrt(q). This establishes all claimed structural cases and the common bound 6 sqrt(q), N>=q-1, for allowed pairs.

## 4. Universal sieve

Use the prime-sieve argument of the special-case manuscript, §3. Given N nonzero parameters, bound A on nonprincipal character sums, squarefree core e, r residual primes, delta=1-sum_(residual l) 1/l>0 and W=2^omega(e), it is sufficient that
N > A [ W(2+max(r-1,0)/delta)-1 ].
Here use N=q-1, A=6 sqrt(q) as conservative bounds. If the exceptional characteristic-three case already guarantees nonsquareness, remove 2 from the target primes. Removing a prime from the core decreases W, and removing one from the residual list decreases r and increases delta; the displayed sufficient condition remains valid.

For q>=2^25 the 231 interval checks and the analytic tail at q>=2^256 in the special-case manuscript, §4, apply verbatim, as those checks already used this common worst-case N,A without restricting q modulo 4 or characteristic. For all sign-admissible prime powers below 2^25 use [general_cubic_sieve.cpp](../sims/general_cubic_sieve.cpp), a direct variant of the prior finite sieve with N=q-1,C=6 and extended input to all q even or q=1 mod 4. It enumerates 1,032,498 such prime powers, passes 1,026,812 using the upper cyclotomic prime list and another 4,995 with actual cyclotomic factors. There remain 691 fields (largest q=197341). All prime factorization and inequalities are exact integers, with the same integer size bounds as before.

## 5. Exact finite classification by projective/CRT coverage

Here is the complete list of extra exceptions for structurally allowed pairs. Interpret each table row using a fixed finite-field model and a fixed primitive h in K*. For nonprime fields use the displayed monic modulus; elements are integers whose base-p digits are coefficients in ascending order in that polynomial basis. Prime fields use ordinary residues. For each field put B=q-1, Q=q^2+q+1 and R=product of primes dividing B but not Q (3 is always absent).

For a nonzero a, let k=b/a^2 encoded as an element of K, and write a=h^s. For a=0 and b nonzero, let k=q+j, where j=0 for q even and j=0 or 1 for q odd according to the square class of b; write b=h^(j+2s). In even characteristic the exponent s is unique modulo B; in odd characteristic it is unique modulo B/2, divisible by R since q=1 mod 4. Each listed (k,s mod R) is an exception, restricted to structurally allowed pairs. No other exceptions occur. For characteristic-three k=0,1 the algorithm sieves modulo R/2 because s odd is already required; none of those two classes has any extra exception in the table.

| q | field modulus (if nonprime) | h | R | k : excluded s residues |
|---:|---|---:|---:|---|
| 4 | X^2+X+1 | 2 | 1 | 0:0; 4:0 |
| 5 | prime | 2 | 2 | 3:0; 5:0; 6:0 |
| 9 | X^2+X+2 | 8 | 2 | 2:1; 9:1 |
| 13 | prime | 2 | 2 | 2:1; 4:1; 6:0; 13:1 |
| 16 | X^4+X+1 | 2 | 5 | 6:all; 7:all |
| 25 | X^2+X+2 | 24 | 2 | 3:1; 25:1; 26:0 |
| 37 | prime | 35 | 2 | 18:0; 21:1; 35:1; 36:0 |
| 53 | prime | 48 | 26 | 54:10 |
| 61 | prime | 59 | 10 | 31:3; 62:8 |
| 121 | X^2+X+7 | 120 | 10 | 10:1 |

The certificate is [general_cubic_coverage.cpp](../sims/general_cubic_coverage.cpp). Construct a primitive base-field generator by exact full-order polynomial quotient tests, and a primitive cubic generator g in L by the same full-order criterion. The code checks complete prime factorizations. Write h=g^Q, a primitive element of K. Every projective class of L*/K* has a unique representative g^j, 0<=j<Q. A class can contain a primitive element precisely when gcd(j,Q)=1: for primes dividing Q, multiplying by h^t changes the exponent by Q t, and for primes dividing B but not Q one can choose t avoiding one residue per prime. In particular with gcd(j,Q)=1 the remaining primitivity criterion for a scaled representative is gcd(e+t,R)=1, where e=j Q^(-1) mod R. The exceptional modulus 1 is interpreted with its single residue 0, gcd(0,1)=1.

Let a_j,b_j be the first two characteristic coefficients of g^j. Scaling alpha by h^t scales these coefficients by h^t and h^(2t), respectively. If a_j is nonzero, normalize to a=1; the invariant is k=b_j/a_j^2, and the resulting exponent residue is e'=e-log_h(a_j) mod R. For target a=h^s, b=k a^2, that representative gives a primitive element if gcd(e'+s,R)=1. If a_j=0, b_j nonzero, normalize b to h^i in its square class by a shift t solving 2t=i-log_h(b_j) mod B (i=0 for q even). This gives k=q+i and residue e'=e+t mod R. For q odd, the two choices differ by B/2, divisible by R, so the residue is independent of choice. Again target b=h^(i+2s) requires gcd(e'+s,R)=1. The all-zero pair is structurally impossible. In characteristic three k=0,1 all normalized representatives are squares, hence e' even and s must be odd; use only the odd prime product R/2 for those classes, since CRT lets an odd s attain every residue modulo R/2.

For each k the code accumulates sample residues E_k. If they cover every shift, the class is certified without requiring all its representatives. When R<=64, use a bitset of shifts. For R>64, the following exact set-cover certificate is faster than enumerating all shifts. A bad shift exists iff one can choose, for every prime l dividing R, a residue r_l such that the union of the subsets of sample indices with e_i=r_l mod l covers every sample index. Necessity follows by taking r_l=-s mod l; sufficiency is the Chinese remainder theorem. To decide existence, pick an uncovered sample index, branch on which still-unused prime covers it, remove that prime and every index sharing its residue, and recurse. If all samples are covered success; if no prime remains with uncovered samples failure. This exhausts all possible choices by induction on the number of primes. At most 64 samples are used for each such bitset recursion; if more samples are needed the code explicitly tests shifts. A no-cover result proves all shifts are realizable. If a class is not yet certified, continue walking powers g^j in ascending order. If the complete projective list is exhausted, explicitly compute every remaining missing shift. For efficiency the replay has a safety limit of 200 q projective indices or Q-1, whichever is smaller; if an unresolved non-exhaustive field remains the program exits nonzero. None does.

For completeness the characteristic-coefficient calculation is exact without expensive Frobenius exponentiations. If the defining polynomial of g is x^3+A x^2+B0 x+C, its trace is -A and the trace of g^2 is T2=A^2-2B0. For alpha=x+y g+z g^2, elementary symmetric sums give
a_alpha=-(3x-A y+T2 z),
b_alpha=3x^2+2x(-A y+T2 z)+B0 y^2+(B0^2-2AC)z^2+(-A B0+3C)yz.
These identities hold in all characteristics by expansion; no division is used. The walk uses g^3=-Ag^2-B0g-C. Field arithmetic and discrete logs are checked via exact multiplication and full-order generators.

The replay covers all 691 finite fields, scans 886,061,135 projective indices, and exhausts the full projective list for every field with extra missing shifts. It finds 24 missing invariant classes distributed among the ten fields in the table. All other structurally allowed classes in all fields have certified shift coverage. The complete output SHA256 is 47b7423c51f7cf6d55790c5b134c0bf2c9be5a96892278526b2ba634c9188603. This digest is a reproducibility convenience, not the logical basis of the proof.

As an independent small-field check [general_cubic_small_check.cpp](../sims/general_cubic_small_check.cpp) enumerates every primitive element of L for all 25 sign-admissible fields q<=121, 3,023,598 primitive elements total. It derives the first two coefficients from the principal minors of the multiplication matrix, without the projective method, and checks every coefficient pair against the structural restrictions and exception table. It confirms 185 extra pairs (per-field counts 6,4,6,21,30,24,72,1,9,12 in table order).

## 6. Reproduction

In the dossier directory:
- python3 sims/cubic_interval_certificate_agent35.py
- g++ -O3 -std=c++17 sims/general_cubic_sieve.cpp -o /tmp/general_cubic_sieve
- /tmp/general_cubic_sieve > /tmp/general_cubic_fails.txt
- g++ -O3 -std=c++17 sims/general_cubic_coverage.cpp -o /tmp/general_cubic_coverage
- /tmp/general_cubic_coverage 200 < /tmp/general_cubic_fails.txt > /tmp/general_cubic_coverage.txt
- sha256sum /tmp/general_cubic_coverage.txt
- g++ -O3 -std=c++17 sims/general_cubic_small_check.cpp -o /tmp/general_cubic_small_check
- /tmp/general_cubic_small_check

On a time-limited runner, split the 691 input lines into sequential chunks (e.g. 1–200, 201–500, 501–600, 601–691; further split as necessary) and concatenate outputs in input order. Every line is independently certified, no random state or external data. The local run used several chunks and the concatenated digest above.

## 7. Asymptotic count and scope

For a fixed allowed nondegenerate pair (characteristic not 3 and d nonzero, or characteristic 3 with a nonzero and b/a^2 not 0 or 1), the parametrizations cover exactly the prescribed-coefficient locus and are injective: the trace-zero eigenspace components uniquely recover u in characteristic not 3, and the coefficient B uniquely recovers t in characteristic 3. The primitive indicator without a partial sieve therefore gives the number of primitive cubics
(1/3) phi(q^3-1)/(q^3-1) [N + O(6 sqrt(q) W(q^3-1))].
In the exceptional nonsquare characteristic-three case use phi(M_odd)/M_odd with N=q, since every value is already nonsquare. In all cases W(M)=O_epsilon(q^epsilon) for fixed epsilon>0. The number of primitive elements is divided by three because every primitive cubic has three distinct Frobenius conjugates. Degenerate two-line cases can similarly be counted, but are not needed for the classification.

Scoped source search 2026-12-03 found the prior Cohen–Mills theorem (degree >=4 considered), Huczynska–Cohen's primitive cubics with prescribed norm and trace, and irreducible trace/subtrace enumeration; none in the search provides this complete primitive-cubic first-two-coefficient classification. This is not a final novelty determination. No new original-problem count is claimed for this stronger companion.
