# Protected common-target seed theorem: internal repairs and full-pair-lcm normalization

Agent 33, 2026-12-04. Extends the [denominator-lcm seed reduction](common-target-seed-agent33.md), exact 4d49acc9bee4fdfab6b778f70d1b36bd7fabe4e6, to the previously excluded internal-repair systems. The arbitrary-dimensional extension uses protected exception labels. For full pair lcms the original seed bound T=L holds for EVERY regular common-target system, not just externally covered ones. For three exceptions the proper seed subsets are already known positive, so only the full seed remains. An explicit infinite strict six-factor non-C2 family with indispensable internal repair is proved positive. Independent review and external priority pending; no new counted original.

## 1. Protected seed theorem in arbitrary dimension

Use the notation of the earlier seed theorem: P_C(W)=prod_{w in W}(1-q^(C-w))/(1-q^w), 0<w<C; d|C, T=C-d, a_i|T (i=1,...,k), other divisor labels v_j|C. Put n=T/d, m_j=C/v_j, x_i=T/a_i, N_j=C-v_j,
L=n*lcm_j(m_j/gcd(m_j,n+1)).
For a set P of protected a-labels define
L_P=lcm(L,(x_i)_{i in P}),   T*=L_P,   d*=T*/n,   C*=(n+1)d*,
v_j*=C*/m_j,   x_i*=gcd(x_i,L_P),   a_i*=T*/x_i*.
L_P divides T, and x_i*=x_i for every protected index. Retain the d,V labels in all quotients, and consider only subsets J of the a-labels containing P.

**Theorem.** Simultaneous regularity of all original subsets containing P is equivalent to simultaneous regularity of all corresponding seed subsets containing P. If all those seed subsets are coefficientwise nonnegative polynomials, then all original subsets containing P are coefficientwise nonnegative polynomials.

Proof: for a nonempty index subset I of all a-labels, let g_I=gcd(a_i:i in I)=T/lcm(x_i:i in I). The necessary and sufficient protected-cover condition is
if g_I does not divide C, then #{labels in (T,(N_j)_j,(C-a_p)_{p in P}) divisible by g_I} >= |I|.       (1)
For necessity, test the regular subset P union I at cyclotomic modulus g_I. All a_i with i in I give denominator demands; none of their complements can be divisible by g_I. Every unprotected included index is in I, and no divisor denominator is divisible by g_I. Thus the displayed numerator pool has at least |I| labels. For sufficiency, in any subset J containing P and any modulus t not dividing C, let I={i in J:t|a_i}. If I is nonempty then t|g_I and g_I does not divide C, so (1) provides at least |I| numerator labels divisible by t, all actually present in J. At moduli dividing C the counts balance termwise.

The divisor tests at g_I depend only on whether reduced rational denominators divide lcm(x_i:i in I): the fractions are C/T=(n+1)/n, N_j/T, and (C-a_p)/T=(n+1)/n-1/x_p for protected p. Every reduced denominator divides L_P. Replacing x_i by gcd(x_i,L_P) preserves every such divisibility test. Therefore (1) is invariant at the seed, giving simultaneous regularity equivalence.

Enlarge prime exponents of T from L_P to T one step at a time as in the earlier seed theorem. A selected a_i remains unchanged at a step p precisely when x_i increases by p; otherwise a_i scales by p, as do d,V,C. Since x_i*=x_i for i in P, never leave a protected weight unchanged at an enlargement step: it always scales. Apply the elementary subset-lift identity
P_{pC}(b;q)=R_p(q^b)P_C(b;q^p)+q^(p(C-b))R_(p-1)(q^b)
to each unchanged weight b (R_s(z)=sum_{0<=j<s} z^j). Each term is a nonnegative geometric factor times a monomial and a dilated smaller subset quotient, and it can omit only unchanged, hence unprotected, labels. Every such subset still contains P. Induction proves the assertion.

For any full regular common-target quotient, choose P to contain every exceptional label j that supplies a bad subset gcd internally, i.e. for some nonempty I not containing j, g_I does not divide C and g_I divides C-a_j. Then (1) holds by full-system regularity at g_I, because any qualifying internal numerator must lie outside I. One may instead choose any smaller P satisfying (1). Thus a least-C negative regular common-target system with at most k distinguished common-target weights must have T=L_P for every admissible P: if T>L_P, a negative regular seed subset containing P is a smaller counterexample in the same class. This generalizes the external-cover (P empty) theorem; L_P=T is possible, but often the protected set permits a strict reduction. For k=3 all proper seed subsets are nonnegative by the verified at-most-two-nondivisors theorem (other labels divide C*), so if the original full quotient is negative, the full seed is negative.

## 2. Full pair lcms: protection costs nothing in the seed bound

Suppose lcm(a_i,a_j)=T for each distinct pair, equivalently gcd(x_i,x_j)=1. This allows arbitrary k, arbitrary common gcd of the a_i, and arbitrary internal repairs. For any nonempty I and j outside I, set g=g_I. Pairwise coprimality gives
gcd(g,a_j)=g/x_j,     a_j/(g/x_j)=prod_{i in I} x_i.
If g divides C-a_j, then g/x_j divides C, and the integer
u=C/(g/x_j)=(n+1)/n * x_j * prod_{i in I} x_i
is congruent to prod_{i in I}x_i modulo x_j, hence coprime to x_j. For every prime p dividing x_j, p does not divide the product over I. If p does not divide n, p divides u, a contradiction; if p divides n then p does not divide n+1, and v_p(u)=v_p(x_j)-v_p(n)=0. Thus x_j divides n (in fact every prime exponent of x_j equals its exponent in n).

In particular every internal supplier of a bad subset gcd has x_j|n|L. Choose all such labels as P. Full regularity implies (1), and L_P=L. Therefore the denominator-lcm seed normalization T*=L works for EVERY regular full-pair-lcm common-target system, not merely those with all unprotected subsets regular. Pairwise coprimality of the x_i* is preserved, so all pair lcms at the seed are L. This proves an exact least-C restriction for the whole full-pair-lcm class: T=L. For k=3, positivity of the full seed suffices unconditionally (proper protected subsets positive by the at-most-two theorem).

A useful auxiliary observation for the unique-full-target three-exception branch: if pair b,c is deficient and its sole extra gcd repair is internal C-a, then C-a is a multiple of gcd(b,c) at most lcm(b,c)-b-c by the Frobenius bound. For T=lcm(b,c), this gives a>=d+b+c; the internally repairing exception is strictly largest. Thus two distinct pairs cannot both be deficient with their own internal repair. This observation is not needed for the seed proof.

## 3. Infinite strict six-factor example where external cover fails

Set
x=3, y=5^S*17^U, z=2^R, with S,U>=1,R>=3;
T=xyz, d=T/120, C=121d,
a=T/x, b=T/y, c=T/z, v_y=C/11, v_z=C/17.
All weights are integral and strictly below C/2. All pair lcms are T, gcd(b,c)=3, gcd(a,c)=y, gcd(a,b)=z, and gcd(a,b,c)=1. The exceptional weights divide T but not C, and d,v_y,v_z divide C. The divisor numerator T is the only full target: the reduced fractions of C-v_y, C-v_z divided by T are 11/12 and 242/255, with denominators using two distinct groups; the exceptional complementary fractions C/T-1/x_i cannot have reduced denominator supported in any single group, since 120 has prime factors in all three groups.

The bad pair b,c has exactly two numerator labels divisible by 3: T and the INTERNAL numerator
(C-a)/T=27/40=1-1/5-1/8.
Here 3|C-a since C/a=121/40 is 1 modulo 3, while 3 does not divide C, and both extra divisor numerators have reduced denominator containing 3. The canonical residue fractions of 27/40 in the b,c grid are 4/5 and 7/8, summing to 27/40+1. Thus C-a is a genuine gap and b,c represents just T. Removing a leaves a nonregular quotient at modulus 3: external cover fails, so the earlier unprotected seed theorem could not apply.

The other bad pair gcds y,z are repaired separately by N_y=C-v_y and N_z=C-v_z:
N_y/T=11/12=2/3+1/4,
N_z/T=242/255=2/3+24/85.
Both are nonnegative integer combinations of their respective exceptional pairs. Neither repair supplies any other bad pair gcd (its denominator has both other groups). Nor is there another internal repair for gcd y, since C is divisible by 17 but b is coprime to 17. For gcd z, when R>=4, C is even and c odd; when R=3, C/c=121/15 is 7 modulo 8, not 1. Thus these are genuinely necessary separate divisor repairs. The three divisor labels d,v_y,v_z are indispensable in a regular subquotient retaining all three exceptions. Protected cover (1) holds with P={a}, by T at singletons, the designated repair at each pair, and triple gcd 1. All subsets containing a are regular.

Here n=120, m=(11,17), L=120*lcm(1,17)=2040, and x=3|L. The protected seed is
T*=2040, C*=2057, d*=17,
(a*,b*,c*)=(680,24,255), (v_y*,v_z*)=(187,121).
The [exact certificate](../sims/protected_seed_agent33.py) checks all four regular subsets containing a, and the nonregular subset deleting a. It uses arbitrary-precision integer series recurrence through the reciprocal midpoint (degree D=sum(C-2w), symmetry from q inversion). Results:

| subset of a,b,c | degree | checked coefficients | min | max |
|---|---:|---:|---:|---:|
| a | 6218 | 3110 | 0 | 18 |
| a,b | 8227 | 4114 | 0 | 1079 |
| a,c | 7765 | 3883 | 0 | 112 |
| a,b,c | 9774 | 4888 | 0 | 7026 |

15,995 exact midpoint coefficients PASS; independent NumPy recurrence gives identical degrees/extrema. The protected lifting theorem proves every member of the infinite family positive. This is a computer-assisted family proof (one finite seed); the arbitrary-dimensional protected theorem and full-pair-lcm bound are entirely analytic.

## 4. Remaining obligation

The full-pair-lcm internal/external distinction is removed for purposes of seed reduction, but n and divisor ratios remain unbounded. The general protected theorem also applies to partial-pair-lcm systems with L_P including any protected denominators. No global proof of three-exception positivity is asserted. The previous all-three-deficient infinite family and seed proof remain valid. Independent review and external novelty assessment pending; no verified-original count increment.
