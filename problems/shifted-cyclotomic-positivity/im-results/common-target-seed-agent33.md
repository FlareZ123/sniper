# Common-target denominator-lcm seed reduction; all three pairs can be deficient

Agent 33, 2026-12-04. New arithmetic reduction in arbitrary dimension plus an infinite family of genuinely minimal seven-factor regular complementary quotients in which **all three exceptional pairs** fail the semigroup criterion. Positivity of this family follows rigorously from one exact seed and a lifting identity. Neither [deep pair repairs](deep-pair-repairs-agent33.md) nor [two gap rotations](two-gap-rotations-agent33.md) can cover a system with all three pair repairs unrepresented. This is not a full positivity proof or a new counted original.

## 1. General seed theorem (no pair-lcm hypothesis)

Let P_C(W;q)=prod_{w in W}(1-q^(C-w))/(1-q^w), with labeled weights 0<w<C. Suppose d|C, T=C-d, and a_1,...,a_k divide T. The remaining labels V=(v_1,...,v_r) divide C. We keep the distinguished label d and all V throughout, allowing repetitions. Set

n=T/d,    m_j=C/v_j,    x_i=T/a_i,
L=lcm(n, den((n+1)/(n*m_j)) for j=1,...,r)
 = n*lcm(m_j/gcd(m_j,n+1) for j=1,...,r).

Here den means reduced positive denominator and the empty lcm is 1. Integrality of d,V gives L|T. Define the seed by
T*=L, d*=L/n, C*=(n+1)d*, v_j*=C*/m_j,
x_i*=gcd(x_i,L), a_i*=L/x_i*.
The starred parameters are integral and all weights lie strictly between 0 and C*. A subset quotient always retains d and V and an arbitrary subset of the a-labels.

**Theorem.** (i) All subset quotients of the original are regular (polynomial) if and only if all subset quotients of the seed are regular.
(ii) If all subset quotients of the seed are coefficientwise nonnegative polynomials, then all original subset quotients are coefficientwise nonnegative polynomials. No condition on the pair lcms is needed.
(iii) In the class of systems satisfying (i), allowing at most k distinguished common-target weights, any least-C negative regular system must have T=L. For k=3 only the full seed's positivity remains to check: all proper seed subsets have at most two nondivisors of C* and are nonnegative by the divisor-sparse theorem [Agent39](divisor-kernel-agent39.md), independently accepted [Agent33](common-target-agent33.md), using the verified four-weight theorem.

### Regularity: exact external-cover criterion

Write N_j=C-v_j. For each nonempty index subset I of the a-labels put
g_I=gcd(a_i:i in I)=T/lcm(x_i:i in I).
The necessary and sufficient condition for simultaneous regularity of all subset quotients is
if g_I does not divide C, then #{labels in (T,N_1,...,N_r) divisible by g_I} >= |I|.      (1)
Necessity follows by testing the quotient for precisely I at cyclotomic modulus g_I. The selected a-denominators are all divisible by g_I, none of their complementary numerators are, and no divisor denominator can be divisible by g_I. Sufficiency: at a modulus t dividing C every complementary label balances termwise. Otherwise for any subset quotient let I be exactly its a-labels divisible by t. If I is nonempty then t|g_I and g_I does not divide C, so (1) supplies at least |I| numerator labels divisible by t. For empty I there is no denominator demand. This proves the equivalence to simultaneous regularity, without making the stronger claim that individual subset regularity is invariant when (1) fails.

But
g_I|C iff n|lcm(x_i:i in I),
g_I|N_j iff den((n+1)*(m_j-1)/(n*m_j))|lcm(x_i:i in I).
Every reduced denominator in these tests divides L, since N_j/T=C/T-v_j/T. For R|L, the condition R|lcm(x_i:i in I) is unchanged by replacing every x_i by gcd(x_i,L), prime valuation by prime valuation. Thus (1) is invariant at the seed, proving (i).

### Positivity: simultaneous multi-outlier lift

For integer p>=2, let R_p(z)=1+z+...+z^(p-1), R_0=0. The elementary identity (also [Agent9's subset-compression identity](multi-outlier-descent-agent9.md)) is
(1-q^(pC-b))/(1-q^b)
 = R_p(q^b)*(1-(q^p)^(C-b))/(1-(q^p)^b)
   + q^(p(C-b))*R_(p-1)(q^b).                                    (2)
It follows by multiplying by 1-q^b and telescoping. For any subset of labels retained unchanged while C and every other weight are multiplied by p, multiply (2) over the unchanged labels. The resulting sum consists of monomial shifts and nonnegative geometric factors times dilations by q->q^p of old subset quotients: each unchanged label either remains in the old subset or is removed. Thus simultaneous positivity of all old subsets propagates to all new subsets. This does not assume any individual unchanged complementary ratio is polynomial.

Starting at T*=L, enlarge prime exponents one step at a time until reaching T. For a prime p, if v_p(T)-v_p(L)=Delta, the needed increase of each x_i exponent from min(v_p(x_i),v_p(L)) to v_p(x_i) is at most Delta. In each of the Delta steps choose which x_i exponents to increase by one; then T,C,d,V all scale by p, a_i=T/x_i stays unchanged for precisely the chosen labels and scales by p for all others. Choose any schedule with the prescribed number of increases for each label. All x_i continue to divide the current T, all weights remain integral and below C, and the final values are exactly the original ones. Apply (2) at each step. This proves (ii), including overlapping prime-deficits (multiple unchanged labels) and repeated labels. If T>L and the full original has a negative coefficient, some seed subset must have a negative coefficient. By (i) it is regular and its own subquotients satisfy (1), with fewer or equal common-target labels and strictly smaller C. This proves (iii).

Consequently for a common-target system with fixed n and divisor ratios m_j, only the finitely many choices of x_i* dividing L need be considered to test all externally covered systems at arbitrary T. For three pair-specific gap repairs with no other V, each m_j<=n (a gap below the pair conductor is below T, so C-v_j<T implies m_j<n+1). The minimum-counterexample normalization then implies d*=lcm(m_j/gcd(m_j,n+1))<=n^3 and C*<=(n+1)n^3. This is a polynomial seed-size bound in n, not a global bound on n.

## 2. Infinite family with three actual deficient pairs

Let
x=2^R 5^S, y=7^U 11^V, z=3^W 13^Z,
R,S,U>=2, V,W,Z>=1.
Put T=xyz, d=T/910, C=911d, and
a=T/x, b=T/y, c=T/z, v0=C/11, v1=C/15, v2=C/14.
All weights are integral and strictly below C/2. Their pair lcms are all T, and gcd(b,c)=x, gcd(a,c)=y, gcd(a,b)=z, gcd(a,b,c)=1. The three exceptional weights divide T but not C; d and all v_i divide C. Reduced fractions for the repairs are

N0/T=911/1001=76/77-1/13,
N1/T=911/975=24/25-1/39,
N2/T=911/980=19/20-1/49.

The denominators of these fractions have prime support in the two groups other than the repaired pair gcd, with both groups used. Hence N0,N1,N2 each repair exactly their corresponding pair gcd x,y,z, and none is divisible by an exception. No exceptional complement is divisible by an exception: multiplying C/T-1/x_i by x_j cannot cancel a prime of 910 in the third group (the same-group case also leaves an uncancelled prime). Thus T is the unique full target.

No exceptional complement supplies a pair gcd. In group x, C has positive but deficient 2- and 5-adic valuations, and a is coprime to the group; for group y use the positive deficient 7-adic valuation and b coprime to y. For z, C is divisible by the positive 3-power in z but c is coprime to 3; C is deficient at 13, so neither the two z-divisible exceptions' complements nor c's complement supplies z. This proves that each pair gcd has exactly two numerator labels, T and its indicated repair. These divisor labels cannot be omitted from any regular subquotient retaining all three exceptions; T is forced by the singleton tests. The external-cover criterion (1) holds: T supplies every singleton, each pair has its extra repair, and the triple gcd is 1. Hence all eight subset quotients are regular.

By the two-generator CRT representation, the canonical nonnegative fractional residue pairs for the displayed N_i/T are respectively
(76/77,12/13), (24/25,38/39), (19/20,48/49).
Each sum exceeds its target by 1. The denominators of the two coordinates divide the corresponding coprime x_i, and the listed fractions are the least nonnegative residues in those coordinate grids. Consequently none of the N_i is representable by its associated pair, and every pair represents exactly the one numerator label T. These are three simultaneous actual C2 deficiencies. This disproves the possible structural shortcut that at least one pair must be nondeficient in the primitive unique-target maximal kernel.

## 3. Exact seed and rigorous unbounded positivity of the family

Here n=910 and m_j=11,15,14, so gcd(m_j,911)=1 and
L=910*lcm(11,15,14)=2,102,100=100*539*39.
The seed is independent of the larger exponents, with x*=100,y*=539,z*=39,
C*=2,104,410, d*=2310,
(a*,b*,c*)=(21021,3900,53900),
(v0*,v1*,v2*)=(191310,140294,150315).

The reproducible C++17 certificate [seed_three_gaps_agent33.cpp](../sims/seed_three_gaps_agent33.cpp) verifies regularity of all eight subset quotients by exact cyclotomic counts. It computes formal-series coefficients exactly through the reciprocal midpoint: for a regular complementary quotient its degree is D=sum(C-2w), since each numerator and denominator has leading coefficient -1, and direct inversion gives P(q)=q^D P(q^-1). Thus nonnegativity through floor(D/2) is equivalent to full nonnegativity. The recurrence starts F[0]=1, updates F[j]+=F[j-w] in increasing j for each denominator, then F[j]-=F[j-(C-w)] in decreasing j for each numerator. It checks a rigorous signed-int64 overflow bound using 128-bit arithmetic: every denominator-stage coefficient is at most prod(1+floor(M/w)), where M=floor(D/2), and after k numerator factors the positive and negative signed sums separately contain at most 2^(k-1) such terms. All eight bounds are strictly within signed int64 range. The full seed has D=13,604,770, M=6,802,385, coefficient range [0,856905], and bound 1,098,160,574,924,851,200.

Exact local compiled replay (g++ -O3 -std=c++17) PASS:
| subset mask | degree | checked coefficients | min | max |
|---:|---:|---:|---:|---:|
| 0 | 7449182 | 3724592 | 0 | 1 |
| 1 | 9511550 | 4755776 | 0 | 71 |
| 2 | 9545792 | 4772897 | 0 | 337 |
| 3 | 11608160 | 5804081 | 0 | 25820 |
| 4 | 9445792 | 4722897 | 0 | 31 |
| 5 | 11508160 | 5754081 | 0 | 2215 |
| 6 | 11542402 | 5771202 | 0 | 10664 |
| 7 | 13604770 | 6802386 | 0 | 856905 |

TOTAL 42,107,912 exact coefficients through the eight midpoints. The C++ replay also checks the unique full target, separate necessary repairs, and actual three deficiencies at the seed. An independently implemented NumPy block-prefix recurrence with the same rigorous magnitude bound gave the same eight coefficient extrema and degrees. The general lifting theorem now proves coefficientwise positivity at **all** the displayed exponents, not just at a bounded collection of T. This family proof is computer-assisted at one explicitly certified finite seed; the arbitrary-dimensional reduction itself is entirely analytic.

The remaining primitive common-target residual is not exhausted: n,m_j and seed patterns are unbounded, and internal-repair systems may fail (1). The new family shows that three deficient pairs genuinely occur, so future all-three-exception proofs must address that obstruction or use a different reduction. Independent review and external priority pending; no verified-original count increment.
