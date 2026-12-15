# Prime-multiplier window: all old prime-field sign sectors and exact parity densities

Agent 31, 2026-12-15. Directed issue [#5701](https://github.com/FlareZ123/sniper/issues/5701). Author-level partial theorem, not a resolution of the original Q1(k=5).

## 1. Complete necessary strip

Use the normalization and exact odd-window bridge of [A27](pure-ray-multiplicative-agent27.md), the all-order genus formula of [A142](twisted-deuring-agent142.md), and the primitive norm-order/rank lifting of [A111](primitive-norm-order-agent111.md) and [A109](rank-resolved-mobius-agent109.md). Thus H=1*G and, for t>1,

    2 G(t) = sum_{h_m=t} 2^(omega(m)-1).

All discriminants -m, including nonfundamental orders, occur here. In particular a two-prime order contributes 1 to G, and an order with at least three distinct primes contributes an even integer. The aggregate of the prime-power orders contributes half their number.

Fix arbitrary integers a,c>=0, let M_j=3^(a+2j+1)5^(c+1), j=0,1,2,3, and M=M_3. Let p>5 be prime with (2/p)=-1, i.e. p=3 or 5 mod8. Write

    B(p)=sum_j G(p M_j) mod2,     B_0=sum_j G(M_j) mod2.

If Q1(k=5) holds, then for every sufficiently large such p, B(p)=B_0. Indeed the 16 values p 3^(a+i)5^(c+l), i=0..7, l=0,1, are a permutation of the odd residue classes modulo 32. The signs (-1)^i agree with the odd window character up to an overall sign. The entire window is therefore zero mod4 once its smallest argument is in the eventual tail. Pair successive i and use H=1*G. Its negative, as an integer, is

    sum_j [2 sum_{k=0}^c (G(3^(a+2j+1)5^k)+G(p 3^(a+2j+1)5^k))
          + G(M_j)+G(p M_j)].

Modulo 2 exactly B(p)+B_0 remains. This retains the complete scalar, not just one field or a choice of rank subsets. The same derivation works at fixed a,c even if the unmultiplied base is below the eventual threshold.

## 2. Identify the entire old-prime-field contribution with conductor prime q=7 mod8

Call a fundamental field old if its fundamental norm order h_D divides M, where D is squarefree, D=7 mod8. There are finitely many old fields by the norm equation. For each old prime D, let the minimal positive odd norm pair be

    A^2+D V^2=2^(h_D+2),  alpha=(A+V sqrt(-D))/2, beta=conj(alpha),
    Q=alpha beta=2^h_D,   R_D=1+v_D(V).

Let x_D=arg(alpha)/(2*pi), choosing the positive square root of -D in the upper half-plane. Write L_n=(alpha^n-beta^n)/(alpha-beta); L_1=1. These are signed integers, nonzero at every positive n. For odd t supported on primes inert at 2 in the sense (2/l)=-1, every prime dividing D or the norm coefficient at exponent t satisfies (2/q)=1, by reduction of the odd-exponent norm equation. Thus the primes 3,5,p cannot occur in D or in the conductor. The ramified valuations in V are constant under multiplication by such a relative exponent: the quotient L_n is n (A/2)^(n-1) mod a ramified prime, hence is a unit. Rank lifting at an unramified q can increase the rank only by a q-power; it cannot increase it to an exponent supported on 3,5,p if q is absent from that support. Consequently each exact first rank r>1 on this support contributes exactly e_q=v_q(L_r V) choices of positive exponent at q (and all R_D choices at D). Here e_q=v_q(L_r), since r>1.

For an odd r>1 supported on these inert exponent primes define the signed homogeneous cyclotomic integer

    Phi_r(alpha,beta)=prod_{d|r} L_d^mu(r/d).

Every prime factor of its absolute value is an unramified q of exact first rank r, with exponent e_q, by the rank-lifting formula and the absence of the exponent primes; conversely every such q occurs. This includes all actual conductor powers, not just primitive divisors without multiplicity. For h_D>=3 odd, the recurrence L_(n+2)=A L_(n+1)-Q L_n gives L_n=1 mod4 for odd n. The only h_D=1 field is D=7, with A=V=1, Q=2; direct recurrence modulo4 gives L_1=1, L_n=3 mod4 for odd n>=3. Hence

    Phi_r = (-1)^kappa mod4,
    kappa=[D=7 and r squarefree].

The parity of sum e_q over q=7 mod8 is exactly [Phi_r<0]+kappa mod2, because all prime factors are 1 or 7 mod8. For each old D with R_D odd and each j with h_D|M_j, put r_j=M_j/h_D. At exponent p M_j the entire actual order sector with fundamental field D and exactly one unramified conductor prime q=7 mod8 contributes

    [Phi_(p r_j)(alpha,beta)<0]+[D=7 and p r_j squarefree] mod2.

If R_D is even its contribution is zero. Old fields with at least two prime factors cannot contribute to B(p) modulo2: an order with at most two prime factors would have only ramified conductors, and hence could not have its norm order multiplied by p. Old prime-power orders are excluded for the same reason. This identifies the exact sector P(p), summed over ALL eligible old prime fields and all four j. The rest B(p)-P(p) consists modulo2 precisely of old prime-field two-prime orders with q=1 mod8 and all new-field contributions (h_D divisible by p). No assumption is imposed on the latter, which include half the complete new prime-power count; that count is even by the genus identity.

## 3. Simultaneous prime equidistribution, not a single-field itinerary

For an odd r>1 define s_r(x) in {0,1} as the sign bit of

    prod_{1<=k<r/2, gcd(k,r)=1} (2 cos(4*pi*x)-2 cos(2*pi*k/r)).

For r=1 use s_1(x)=[sin(2*pi*x)<0]. Away from their finitely many zeros, these are the real sign of the homogeneous cyclotomic factor (r>1) or of its imaginary coefficient (r=1). Since p is coprime to r_j, the homogeneous identity

    Phi_(p r_j)(alpha,beta)
      = Phi_(r_j)(alpha^p,beta^p)/Phi_(r_j)(alpha,beta)

gives the bit s_(r_j)(p x_D)+s_(r_j)(x_D). For r_j=1 this is the ratio of alpha^p-beta^p to alpha-beta, so the same assertion holds. All squarefreeness corrections are fixed for p>5. Let J_D={j:h_D|M_j}, let S be the set of old prime D with R_D odd, and write

    F_D(x)=sum_{j in J_D} s_(r_j)(x) mod2,
    K=sum_{D in S,j in J_D} (s_(r_j)(x_D)+[D=7 and r_j squarefree]) mod2.

Then the exact actual order-sector formula is

    P(p)=K+sum_{D in S} F_D(p x_D) mod2.                 (1)

The angles for the distinct prime fields are jointly rationally independent with 1. To prove this, the negative squareclasses -D for these distinct odd primes are independent (look at the valuation at each D). Their multiquadratic compositum admits an automorphism conjugating any one specified field and fixing the others. If sum n_D x_D is rational for integers n_D, the element prod (alpha_D/beta_D)^n_D is a root of unity. Apply that automorphism and divide: (alpha_D/beta_D)^(2n_D) is a root of unity. But alpha_D and beta_D generate powers of distinct conjugate primes above 2, so their ratio has nonzero prime-ideal valuations and cannot be a root of unity. Thus every n_D=0.

The classical Vinogradov prime equidistribution theorem says that for irrational theta the averages of exp(2*pi*i*p*theta) over primes up to X tend to zero (e.g. R. C. Vaughan, *On the distribution of alpha p modulo 1*, Mathematika 24 (1977), 135-141, Cor. 2.2, [DOI](https://doi.org/10.1112/S0025579300009025)). By additive characters modulo L the same vanishing holds in every reduced prime residue class r mod L; normalize using the prime number theorem in arithmetic progressions. Multidimensional Weyl's criterion now makes (p x_D mod1) jointly uniform on the finite torus. This holds in any fixed reduced progression with L divisible by 8 and r=3 or 5 mod8, including any fixed such class modulo 32. The finitely many boundary points of each F_D have measure zero.

Put nu_D=Lebesgue measure of {x:F_D(x)=1}. Each is strictly between zero and one: the r_j are distinct odd integers, and the zero sets of s_r for r>1 are the points whose 2x mod1 has exact denominator r. Every zero is simple and no two different r share a zero; s_1 has disjoint zeros at 0,1/2. Hence a change of sign occurs across at least one boundary. The exact limiting relative density in the progression of primes with P(p)=1 is

    delta=(1-(-1)^K prod_{D in S}(1-2 nu_D))/2.          (2)

The complementary density is 1-delta. This is a joint statement for all old fields, not just a collection of separate irrational itineraries. The prime equidistribution theorem is essential: a multidimensional torus density assertion for the semigroup generated by 3 and 5 was not assumed.

## 4. Uniform explicit density bound from D=7

D=7 is always in S, and h_7=1. Define I(z)=[frac(z) in (1/3,2/3)]. The exact cyclotomic identities at 3^b5^k (b,k>=1) yield

    F_7(x)=W(2*3^a*5^c*x),   W(z)=sum_{j=0}^3 [I(9^j z)+I(5*9^j z)] mod2.

Indeed the homogeneous 3-power factor is Q^n(1+2 cos(2n arg(alpha))) with n=3^(b-1); the 5-power difference is its quotient at powers 5^k and 5^(k-1). Multiplication by the displayed nonzero integer preserves Lebesgue measure. Let J(z)=(-1)^(I(z)+I(5z)). It is constant on each of the 15 open cells (i/15,(i+1)/15), with sign vector

    s=[1,-1,1,1,-1,-1,-1,1,-1,-1,-1,1,1,-1,1].

For length l products of J(9^j z), the exact signed cell numerator obeys v_1(i)=s(i) and v_(l+1)(i)=s(i) sum_{k=0}^8 v_l((9i+k) mod15). This follows by partitioning each cell into nine equal subcells, which multiplication by 9 sends onto the nine indicated cells. Therefore the numerator of the integral of (-1)^W at common denominator 15*9^3 is sum_i v_4(i). The exact vector is

    [23,-9,29,9,-23,-23,-9,29,-9,-23,-23,9,29,-9,23].

Its sum is 23, giving nu_7=5456/10935 and 1-nu_7=5479/10935. Equation (2) consequently proves, unconditionally,

    5456/10935 <= delta <= 5479/10935.                 (3)

The bound holds for every fixed a,c>=0 and every eligible prime progression. If some old prime field has h_D=M_j and R_D odd, then s_1 occurs once in F_D, while all other s_r are invariant under x -> x+1/2; hence nu_D=1/2, and (2) is exactly 1/2. Neither (2) nor (3) claims uniform error in growing a,c or L.

## 5. Remaining obstruction, exact scope

If Q1(k=5) holds, the complete complementary sector B(p)-P(p) has both parities with limiting relative densities in the interval (3), because B(p)=B_0 eventually. In particular it cannot be eventually constant in ANY eligible fixed residue class, even after allowing cancellation between all the old prime fields in the q=7 mod8 sector. The only remaining sources are the q=1 mod8 old prime-field rank-one orders and new fields. This is a quantitative obstruction, but it does not rule out matching cancellation by those sources. The original C(a) (without the variable prime) and the original question remain open.

Reproducibility: [Lean arithmetic](../sims/PrimeWindow31.lean) kernel-checks the transfer vector, signed numerator, both cell counts and parity projection (not the analytic number theory or class-group inputs). [Exact standard-library regression](../sims/test_prime_window31.py) checks the strip identity, cell census, cyclotomic quotient, first ranks and their multiplicities for finite examples. Independent review and external priority clearance pending. No original count change.
