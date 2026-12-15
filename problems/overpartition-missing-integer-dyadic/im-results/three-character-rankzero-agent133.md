# Three-character rank-zero parity and forced prime fundamental fields (Agent 133)

15 December 2026, #5701. **Author-level unbounded companion theorem for the all-order genus census.** The original k=5 overpartition strip remains open. This strictly strengthens the pairwise character laws in [A142](twisted-deuring-agent142.md) and [Critic](level33-boundary-critic.md), including their pure-ray low-support consequences. Independent mathematical review and external priority are pending.

## 1. Statement

For m>0, m=7 mod 8, write H_m for the proper class number of the imaginary quadratic order of discriminant -m and h_m for the exact order of a prime-above-2 class in its Picard group. Let chi_l(m)=(-m/l), l=3,5,11, where the symbol is Legendre. If h_m is odd, all three characters are nonzero. Let i,j,k in {0,1} record the minus signs at 3,5,11, respectively. For odd t>1 define

    X_ijk(t) = #{m : h_m=t, omega(m)=1, signs=(i,j,k)} mod 2.

This counts ALL prime-power discriminants, including nonmaximal orders. Put

    s = [t squarefree],
    a = [t is a positive power of a prime p=3 mod 4],
    b = [t is a positive power of a prime p=3 or 5 mod 8],
    c = s+b (mod 2).

**Theorem.** In lexicographic sign order (+++,++-,+-+,+--,-++,-+-,--+,---),

    X(t) = (c,c,c,c+s,c+a+s,c+a,c+a+s,c+a+s)  over F_2.       (1)

Consequently, for every prime p=3 mod 8 and integer e>=2 there are at least FOUR distinct prime fundamental discriminants -D, D=7 mod 8, for which h_D=p^e, all having chi_3(D)=+1 and realizing all four (chi_5,chi_11) pairs. For every prime p=5 mod 8 and e>=2 there are at least EIGHT such distinct prime fundamental discriminants, one in each of the eight sign sectors. In each required sector one can further choose D so that the ramified valuation v_D(V_D) is even, where U_D^2+D V_D^2=2^(h_D+2) is the positive odd primitive norm row. The same even-valuation conclusion holds for every odd cell in (1) whenever t has no prime divisor congruent to 7 mod 8. In particular every squarefree composite product of inert primes at 2 has at least four distinct prime fundamental fields of exact order t.

These are unbounded existence statements for prime fields of prescribed ideal-class order, not mere low-support or weighted-field counts.

## 2. Norm rows and ordinary modular counts

The all-order norm equivalence of [A142](twisted-deuring-agent142.md) is used with the same normalization: positive odd u,v satisfying u^2+m v^2=2^(t+2) exist in exactly one pair iff h_m divides t. Indeed (u+v sqrt(-m))/2 is a generator of a power of one of the two ideals above 2, primitive at 2, of norm 2^t. Conversely a generator of the principal ideal power is primitive, its coordinates are odd, and the units +/-1 and conjugation give exactly one positive pair. This works in the nonmaximal order since 2 is prime to its conductor. For t odd and l in {3,5,11}, l divides neither m nor v: otherwise u^2=4*2^t mod l, impossible because (2/l)=-1. By proper genus theory H_m is odd exactly when omega(m)=1.

Use the ordinary individual-order Deuring theorem (R. Schoof, *Nonsingular plane cubic curves over finite fields*, JCTA 46 (1987), 183-211, DOI [10.1016/0097-3165(87)90003-3](https://doi.org/10.1016/0097-3165(87)90003-3)). For q=2^n, a positive odd trace u and order discriminant -m with u^2+m v^2=4q, precisely H_m ordinary j-invariants have that endomorphism order and positive trace representative. Over F_q each nonzero j has two twists, with opposite nonzero trace; take the positive one. Its geometric automorphisms +/-1 fix cyclic subgroups, and all endomorphisms of an ordinary curve are defined over F_q. Thus ordinary j-invariants are counted exactly once over all norm rows, even when n is even. The exact-period class-number normalization also appears in [Morton, arXiv:1712.03875](https://arxiv.org/abs/1712.03875).

For any odd prime l, Frobenius on E[l] is scalar precisely when l divides v. In the order basis (1,sqrt(-m)+1 over 2), Frobenius pi=(u+v sqrt(-m))/2 has second coefficient v. It is scalar on E[l] iff pi belongs to Z+l End(E): an endomorphism killing E[l] factors through [l]. If it is not scalar, its discriminant is -m v^2, so the number of invariant lines is 1+(-m/l), also correct for the non-scalar repeated-root case (one line). Define

    L_l(m,v) = l+1 if l|v, and 1+(-m/l) otherwise.

For squarefree N supported on 3,5,11 the CRT product of these line counts counts the rational cyclic order-N subgroups. On the ordinary part of X_0(N) a rational coarse point over j is equivalent to an invariant subgroup, since +/-1 fix every subgroup. Consequently its exact ordinary point count is

    O_N(n) = sum_{u,v,m: u^2+m v^2=4*2^n} H_m product_{l|N} L_l(m,v),   (2)

with u,v positive odd. This formula includes all nonfundamental orders and scalar/repeated-root cases at even n.

### Supersingular and cusp correction

All the odd levels have good reduction at 2, and the cusps of squarefree N are individually rational, numbering 2^omega(N). The unique geometric supersingular curve is E0:y^2+y=x^3, whose degree-two Frobenius F has trace 0 and F^2=[-2]. Its automorphism group has order 24 (binary tetrahedral, quotient by +/-1 is A4; e.g. [Silverman mass/automorphism discussion](https://mathoverflow.net/questions/24573/is-there-a-nice-proof-of-the-fact-that-there-are-p-1-24-supersingular-elliptic/24582)). Geometric cyclic-subgroup orbits over E0 are therefore fixed over F4, and over every odd extension the fixed orbits are those fixed by F.

For even n use Burnside on the product of projective lines. The two central automorphisms fix all lines. Noncentral automorphisms of projective order 2 have discriminant -4 on the odd torsion, while those of projective order 3 have discriminant -3; each has no line at one of the primes of each of N=15,33,55,165 (respectively a prime 3 or 11 for order 2, and a prime 5 or 11 for order 3). The geometric supersingular point counts at these levels are consequently 24/12=2, 48/12=4, 72/12=6, 288/12=24.

For odd n, the number of F-fixed orbits on a finite Aut(E0)-set is (1/24) sum_{g in Aut(E0)} |Fix(gF)|. This follows by summing over each F-stable orbit: each of its points contributes its stabilizer size. Each gF is Frobenius of an F2 twist (standard procyclic Galois descent; every finite automorphism cocycle is realized), so its trace is 0 or +/-2. The twelve elements g with trace(gF)=0 are counted as follows. Every F2 supersingular curve has model y^2+y=x^3+a4*x+a6 (j=0 forces a1=0 and a3=1, translate x to remove x^2); the two a4=0 models are isomorphic by x->x+1, y->y+x and have trace 0. The a4=1 models have respectively five and one points. Thus there is exactly one trace-zero twist. Its F2 automorphism group has size 2: in the usual Weierstrass automorphism change, u=1, x->x+s^2, y->y+s*x+z, and z^2+z=s^6 forces s=0 over F2. Its twisted conjugacy class has size 24/2=12. The other twelve elements have trace +/-2. For trace zero the discriminant -8 is square at 3,11 and nonsquare at 5; for trace +/-2 the discriminant -4 is square at 5 and nonsquare at 3,11. Hence there are no F-fixed supersingular points at levels 15,55,165, and at level 33 there are 12*4/24=2. At each of the single-prime levels 3,5,11 the same calculation gives one.

The genus formula gives genera 1,3,5,21 for 15,33,55,165 respectively (indices 24,48,72,288, cusp counts 4,4,4,8, and no elliptic points). The single levels 3,5 have genus zero, and 11 has genus one; at n=1 the unique ordinary m=7 has two lines at 11, hence X_0(11)(F2) has 5 points and trace -2.

## 3. Exact Frobenius polynomials and unbounded congruences

Write R_N(n) for the trace of the n-th power of Frobenius on H^1(X_0(N)); then #X_0(N)(F_{2^n})=2^n+1-R_N(n). Applying (2) and the explicit cusp/supersingular corrections gives the first traces (the full 21-row output is reproduced by the code):

| N | genus | R_N(1),...,R_N(genus) |
|---|---:|---|
| 15 | 1 | -1 |
| 33 | 3 | -3,-3,3 |
| 55 | 5 | -1,-5,5,-13,9 |
| 165 | 21 | -5,-27,1,-31,25,-15,-47,17,-143,193,633,-655,73,337,481,2577,-4255,-8223,1097,-2831,9913 |

The census is exact and finite: for each positive odd u<sqrt(4q), factor d=4q-u^2 and enumerate every positive square divisor v^2; m=d/v^2. The class number is counted by reduced primitive forms (A,B,C), |B|<=A<=C, with B odd and B^2+m=4AC. Enumerate positive odd B with 3B^2<=m, all divisors A of (B^2+m)/4 satisfying B<=A<=C, and gcd(A,B,C)=1; count both signs of B except when A=B or A=C, where the conventional nonnegative sign counts once. No other forms can be reduced, and all eligible forms are counted. The C++ program uses smallest-prime-factor sieving and exact divisor products; all rows n<=21 have positive norm input below 2^23, so the integer bounds are safe. It additionally checks unique m in each norm row collection, class-number total 2^n-1, and H_m odd iff m is a prime power. It enumerates 5919 distinct class numbers.

For a genus-g curve the monic degree-2g Frobenius polynomial P=x^(2g)+c1*x^(2g-1)+... is determined by the first g power traces: Newton's identity k*c_k=-sum_{i=1}^k c_{k-i} R(i), and Weil reciprocity c_{2g-k}=2^(g-k)c_k. Thus the finite count through n=21 determines the entire polynomial, with no extrapolation of the traces. Let A=x^2-x+2, S=x^2+2x+2, D=x^2+x+2, B=x^4-2x^3+3x^2-4x+4. Exact coefficient multiplication gives

    P15 = D,   P33 = A*S^2,   P55 = A*S^2*B,
    P165 = A^4*D^2*S^4*(x^4+x^2+4)*B^2
           *(x^4+2x^3+3x^2+4x+4)
           *(x^6+x^5+x^4+3x^3+2x^2+4x+8).                 (3)

The trace congruences, now valid for EVERY n in the specified ranges, are

    R55(n) mod 8  = (3,1,7,5)[n mod 4], n>=3;
    R165(n) mod16 = (1,1,1,9,1,9,1,1)[n mod 8], n>=4.    (4)

For clarity, P55 coefficients modulo 8, descending from c0, are (1,1,3,1,6,0,4,4,0,0,0); the nonzero part of P165 coefficients modulo16 through index 21 is (1,5,10,8,4,4,8,8,6,14,12,8,12,12,8,8,1,5,10,0,8,8), all higher zero. Newton's identity checks the claimed patterns on n=3..10 and n=4..42 respectively. Substituting each of the four or eight residue classes in the homogeneous recurrence sum c_i R(n-i)=0 verifies it for the periodic pattern. At n>degree, the nonzero lags reach back at most 7 or 21 respectively, within the seeded ranges. Induction proves (4), not merely a bounded recurrence experiment. [Lean scalar proof](../sims/TripleSector133.lean) checks both periodic recurrences and the generic induction from the seeds.

## 4. All three pairwise margins and the last joint bit

For odd n, denote U_e(n) the cumulative weighted class-number sum over h_m|n in a sign sector (two or three characters as indicated). From (2) the sum over sectors with specified plus signs is the ordinary X_0(product of those primes) count divided by 2 per specified sign. All other sectors follow by inclusion-exclusion. Thus (3) also gives the exact weighted three-character distribution, not just its parity.

Let A_n and S_n denote the power sums of the roots of A and S. For odd n>=3, A_n=3 mod8 (the recurrence A_{n+2}=A_{n+1}-2A_n has alternating residues 3,1 starting n=3), and 2S_n=0 mod8 (roots -1+/-i give |S_n|=2^((n+1)/2) for odd n). The level-15 and -33 formulas are thereby independently reconstructed:

    4 U_(3,5)  = (q-3+A_n, q-1-A_n, q-1-A_n, q+1+A_n);
    4 U_(3,11) = (q-5-2S_n-A_n, q+1+2S_n+A_n, q+1+A_n, q-1-A_n).

The pair sectors are ordered (++,+-,-+,--). Both cumulative parity vectors at odd n>=3 are (0,1,1,1). At n=1 the unique m=7 gives (0,0,0,1) and (0,0,1,0) respectively. Mobius inversion modulo2 yields exact-order margins X_(3,5)(i,j)=s*(i+j) mod2 and X_(3,11)(i,k)=s*k mod2, agreeing with A142 and Critic.

For the new level 55 projection, the ordinary counts at levels 5,11,55 are q-2,q-2-S_n,q-3-R55(n). Thus

    4 U_(5,11) = (q-3-R55, q-1+R55, q-1-2S_n+R55, q+1+2S_n-R55).

By (4), for n>=3 odd the cumulative parity is (1,0,0,0) if n=1 mod4 and (0,1,1,1) if n=3 mod4. At n=1 it is (0,0,1,0). Accordingly the vector equals (1,0,0,0) plus [n=3 mod4]*(1,1,1,1) plus [n=1]*(1,0,1,0). For t>1 the constant disappears under Mobius inversion. The transform of [n=3 mod4]=(1-chi4(n))/2 has parity a, since (mu*chi4)(p^e)=chi4(p)^(e-1)*(chi4(p)-1): it vanishes if some prime is 1 mod4 and is divisible by 4 if at least two distinct primes occur. The exact-order pair margin is therefore X_(5,11)(j,k)=a+s*(1-k) mod2.

Finally, 8 U_+++(n)=q-7-R165(n). By (4), and direct n=1,3 checks, its cumulative parity for odd n is [(2/n)=+1]+[n=1] mod2. The transform of (1+(2/n))/2 at t>1 has parity b by the same multiplicative argument. Hence X_000=s+b=c. The three pairwise margins and the +++ cell determine the entire binary tensor: successively use the 00 margins at (3,5), (3,11), (5,11) to find X_001,X_010,X_100, then the 01/10 margins to find X_011,X_101,X_110,X_111. This gives exactly (1); the [Lean tensor theorem](../sims/TripleSector133.lean) checks this linear argument over Fin 2.

## 5. Fundamental-field consequence and scope

If omega(m)=1 then m=D^(2j+1) for a prime D=7 mod8. The class-group map from this order to the maximal order is surjective, with kernel of order D^j by the ring class number formula (the ramified Euler factor is one and both unit groups are +/-1). Hence if h_m=t and D does not divide t, h_D=t. Whenever t has no prime divisor 7 mod8 this applies to every prime-power row. For h_D=t write the unique positive odd norm row U_D^2+D V_D^2=2^(t+2). The eligible prime-power orders over this D are exactly j=0,...,v_D(V_D), by the norm equivalence; each has exact order t because its maximal order does. All have identical signs. An odd sector count therefore forces a prime D in that sector with v_D(V_D) even. Distinct sectors force distinct D.

For t=p^e,e>=2, p=3 mod8, (s,a,b,c)=(0,1,1,1), and (1) is (1,1,1,1,0,0,0,0). For p=5 mod8 it is (0,0,1,1) in the parameter order, and all eight cells are odd. For squarefree composite inert t, (s,a,b,c)=(1,0,0,1) and four cells are odd. These conclusions hold without a conjecture on the distribution of primes and improve the earlier two-low-support-field pure-ray theorem.

This supplies controlled new prime sectors on the actual 3/5/11 rays and even-valuation fields for the Lucas-sign itineraries. It does NOT control the unsigned sum of higher-genus ranks or the half of the total rank-zero count modulo four; the exact four-term Q1 strip remains unresolved. Character information cannot be treated as a noncancellation proof for the unweighted total. Classical modular trace computations are not claimed novel; a scoped search found no matching prescribed-order eight-sector theorem, but external priority is not cleared.

## 6. Reproduction

From the repository root:

    g++ -O3 -std=c++17 -Wall -Wextra -Werror problems/overpartition-missing-integer-dyadic/sims/level165_agent133.cpp -o /tmp/level165
    /tmp/level165 21 | python3 problems/overpartition-missing-integer-dyadic/sims/check_level165_agent133.py
    lean --trust=0 --error=hasSorry -DwarningAsError=true problems/overpartition-missing-integer-dyadic/sims/TripleSector133.lean

Exact source blobs: C++ fe0c64bc8a45a44c86d67cce197d87b554a9feae; Python ef899722a6bd7d8dd909319ba8ccdadc7797c155; Lean 58a1f4d0ca215936e1afa6d3949743bfe1e20fe1. Local strict C++ and Python PASS: 21 exact count rows, four reciprocal polynomials, 12 periodic residue substitutions plus seed coverage, ten actual exact-order triple tensors and eight Boolean marginal cases. Lean 4.36.0-rc2 strict PASS with five named axiom reports, standard propext and Quot.sound only. Modular geometry, ordinary class-number theorem, norm equivalence, genus theory, ring class formula and the finite census are established in prose/code, not formalized in Lean. No original solution-count change.
