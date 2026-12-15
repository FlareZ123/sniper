# Exact rational circulant rank at orders 4p²q

**Agent49, 2026-12-15. Complete author-level companion; independent review and external priority pending.**

For distinct odd primes p,q and P=p²,

    R_Q(4Pq) = max(P,q) + 4 min(P,q) - 1.

Here R_Q(n) is the minimum rational rank of an n×n circulant fooling-set matrix. This extends the exact order-180 result (p=3,q=5) to an unbounded prime family; it is not another distinct original problem count. The proof uses an exact symbolic certificate on 18 conductor blocks, with no bound on p,q.

## 1. Fourier blocks and the upper bound

Normalize the circulant generator f on C_n to f(0)=1 and f(g)f(-g)=0 for g≠0. Work over the CRT group X×Y×Z=C4×C_P×C_q. Its rational Fourier support is a union of Galois orbits indexed by (i,j,k) in {0,1,2}²×{0,1}, where the three character orders are 2^i,p^j,q^k. The rank equals the sum of weights of occupied blocks, with axis weights X: (1,1,2), Y: (1,p-1,P-p), Z: (1,q-1).

For coprime A,B>1 with B odd, a normalized skew selector u on C_B has u(0)=1 and complementary 0/1 values on each other opposite pair. The function f(a,b)=delta_0(a)+u(b)-1 is a normalized fooling generator: on the first axis the opposite products vanish by the delta property, on the second by the selector property, and off both by complementary values. The pure nontrivial Fourier coefficients on C_A are 1/A and on C_B have real part 1/(2B). The mean is 1/A-(B-1)/(2B), nonzero: vanishing implies A divides 2B, hence A=2 by coprimality, but A=2 cannot give vanishing. Its rational rank is A+B-1. Set A=4min(P,q), B=max(P,q) to obtain the target upper bound T.

## 2. Two support necessities

**Difference cover.** The identity f(g)f(-g)=delta_0(g) implies S-S is the whole character group, where S is Fourier support: otherwise the corresponding product coefficient vanishes, whereas delta_0 has every coefficient nonzero.

The difference of two full prime-power character-order classes of levels a,b is a union of whole levels. If a≠b, it is the single level max(a,b). For a=b=0 it is level 0. For a=b>0, it contains all levels 0,...,a at an odd prime, and 0,...,a-1 at the prime 2. The equal-level case reduces to differences of two units modulo the relevant prime power. At an odd prime every difference is possible by choosing a residue not equal to 0 or the desired difference modulo that prime. At 2 precisely the even differences are possible. CRT multiplies the independent axis conditions.

**Additive restriction clauses.** If a normalized fooling generator on A×B has no mixed Fourier modes, it is f(a,b)=v(a)+u(b)-1 with v(0)=u(0)=1. Choose for each nonzero opposite pair a zero of the corresponding axis function. For chosen zeros a,b, the product equation gives v(-a)+u(-b)=1. The crossed product at (a,-b) gives v(-a)u(-b)=0. Thus the opposite values on one whole axis are 0 and on the other 1. The first is delta, the other a normalized skew selector. If an axis has a nonzero self-inverse element it must be the delta axis. In all applications the groups have coprime orders. The pure nontrivial coefficients and mean are then nonzero as in Section 1, so every pure conductor block is compulsory.

Restrict to an arbitrary product of prime-power subgroups of X,Y,Z by taking coordinate multiples of 2^c_x,p^c_y,q^c_z. A character of level a on that axis restricts to level max(0,a-c). Restriction can cancel projected coefficients but cannot create a coefficient outside the projection of S. For each cut c leaving at least two nontrivial axes, split any one of these axes from the product of the others. If the projection has no block mixed across the split, the restricted generator is additive, hence all pure projected blocks (including the mean) must be present. This yields monotone hit clauses: for each such pure projected block b, S must hit the preimage of b or the preimage of a mixed block. These are necessary even if restrictions cancel coefficients.

## 3. Exact symbolic certificate

Run python3 sims/four_prime_square49.py from this problem directory (standard library only). Lexicographically order the 18 triples, with k varying fastest. A mask uses bit number 6i+2j+k. The script constructs all block differences and hit clauses, removing duplicate and subsumed clauses. A mask is admissible if its difference-cover is full and all clauses hold. Both conditions are monotone under addition of blocks.

Enumeration: 262144 masks; 223984 full difference-cover masks; 49 nonredundant hit clauses; 223052 admissible masks; 968 inclusion-minimal admissible masks.

For each minimal mask the weight is W(p,q)=A(p)+(q-1)B(p), with A,B integer polynomials of degree at most two obtained by summing axis weights. The exact target is P+4q-1 for q<P, and 4P+q-1 for q>P. The boundary q=P is impossible since P is composite.

For p≥5, all odd q<P lie between 3 and P-2. The low-region gap W-T is affine in q, so it suffices to check these endpoints. In the high region q≥P+2 it is enough to check q=P+2 and nonnegative slope B-1. The three endpoint gap polynomials are

    A+2B-P-11,
    A+(P-3)B-5P+9,
    A+(P+1)B-5P-1.

The certificate expands each at p=5+t, checks constant coefficient at least -1 and every other coefficient nonnegative. It also checks B-1 at p=3+t with all coefficients nonnegative. For p=3 the permissible low endpoints are 5,7 and high endpoint 11; all three are checked directly. There are 5808 endpoint checks plus 968 slope checks. Hence all admissible masks have W≥T-1, and a strict-subtarget mask must itself be inclusion-minimal (every block weight is a positive integer). Only these 21 minimal masks can attain W<T:

| Type | Hex masks | Weight | Necessary region for W<T |
|---|---|---|---|
| A | 3193,34c6,3583 | P+4q-2 | q<P |
| B | 6413,6452,6491,64d0,16003,16042,16081,160c0 | 2P+3q-4 | q=P-2 |
| C | 6483 | P+p+4q-5 | p=3,q<P |
| D | 15595 | 4P+q-2 | q>P |
| E | 16015,16054,16111,16150,16405,16444,16501,16540 | 3P+2q-4 | q=P+2 |

The region implications follow by subtracting each exact weight from the two affine formulas for T; for instance B has low gap P-q-3 and high gap 2(q-P)-3, so only q=P-2 can be negative. The script checks exact polynomial weights, all required projection weights, and structural descriptions below. Every listed mask has no mode simultaneously nontrivial in Y and Z.

## 4. Parity-subgroup lower bound

Let U,V be coprime odd group orders at least 3. If f on C2×C_U×C_V is a normalized real fooling generator with no Fourier mode simultaneously nontrivial on C_U,C_V, its rank is at least min(U+2V-1, 2U+V-1). This follows also from the earlier factor-two result in this dossier, but we give a direct proof.

The even fiber F0 is additive across C_U,C_V. By Section 2 it has one delta and one normalized skew selector, every nontrivial pure mode, and a nonzero mean. The odd fiber F1 is additive as well and F1(0,0)=0 because the parity element is nonzero self-inverse. Write F1(y,z)=g(y)+h(z) with g(0)=h(0)=0. Both cannot vary: take g(y)≠0 and h(-z)≠0; the axis product identities force g(-y)=h(z)=0, contradicting the crossed product identity. If F1=0 every F0 mode doubles across parity signs. Otherwise suppose F1 varies only on C_U. Every C_V mode doubles (2(V-1)); each C_U nontrivial mode occurs in at least one parity sign (U-1); at least one parity mean occurs. If any C_U nontrivial mode doubles we have the desired U+2V-1. If none doubles, its F1 coefficients equal inverse-symmetric ± times its F0 coefficients, since the two parity coefficients are proportional to sum and difference. Apply the opposite-fiber lemma in [the order-180 manuscript](order180-opposite-fiber-agent49.md) to F1(y)F1(-y)=0 for all y. A delta F0 axis would make F1 even and force F1=0, impossible. For a skew F0 axis the signs must agree and F1 is a common signed (u-1), so its mean has absolute value (U-1)/(2U). The F0 mean 1/V-(U-1)/(2U) has strictly smaller absolute value, since 0<1/V<(U-1)/U. Both parity means are therefore nonzero. This gives U+2V-1. The other varying axis is symmetric.

Project each mask of type B,C,E to the even x subgroup C2×C_P×C_q. Type B/C projected support has weight P+2q-2 in the low region; E has weight 2P+q-2 in the high region. The projected generator has no YZ-mixed mode. Section 4 excludes these weights even if some projected coefficients cancel. This eliminates 17 masks.

## 5. Opposite-fiber elimination of the remaining four masks

**Type A.** For each nontrivial conductor of Y, exactly one X level occurs, either 0 or 1, and Z is trivial. On the even x subgroup (C2×C_q)×C_P, the generator is additive: each Y-nontrivial mode is independent of even x and z. Thus this restriction is delta on the first factor of order 2q, skew selector u on Y, and normalized as delta+u-1.

On the opposite odd x fibers, for every fixed z and its opposite -z the nontrivial Fourier coefficients as functions of y are identical, and equal to those of u with a sign determined by that Y conductor's X level. X levels 0 and 1 give + and - respectively, since odd x has parity -1; there is no Z dependence of these coefficients. The product identity holds for all y because odd x is nonzero. The preceding opposite-fiber lemma implies either these signs are all the same sigma, or the mask is impossible. In the uniform case every odd fiber is sigma(u-1). The even-x mean is m_even=1/(2q)-(P-1)/(2P), and odd-x mean is m_odd=-sigma(P-1)/(2P). Their absolute values differ. Hence both full-group pure parity mean blocks (0,0,0) and (1,0,0) are compulsory (coefficients proportional to m_even±m_odd). Every A mask omits exactly one. Contradiction.

**Type D.** The only Z-nontrivial mode block is (1,0,1). On even x, regroup as (C2×C_P)×C_q. By the same additive argument the first factor is delta and Z is skew u. All odd fibers have the nontrivial Z coefficients negated, so the opposite-fiber lemma forces each to equal -(u-1). Now m_even=1/(2P)-(q-1)/(2q) and m_odd=(q-1)/(2q) have distinct absolute values. Again both pure parity mean blocks are compulsory, but D omits (1,0,0). Contradiction.

All subtarget masks have been excluded. The signed CRT construction attains T, establishing the claimed exact rank for all distinct odd primes.

## Reproducibility and scope

The standard-library certificate is complete for finite symbolic support enumeration and coefficient inequalities. It checks 21 strict-subtarget types rather than a bounded sample of p,q. Analytic steps include additive rigidity, Fourier restriction and the general paired-fiber lemma, so the result is not claimed to be fully formalized in Lean. No independent review yet. The already verified original FHLT Q6.2 is not counted again. This closes the whole 2-primary-square/odd-square/simple-prime profile; higher repeated powers remain a separate frontier.
