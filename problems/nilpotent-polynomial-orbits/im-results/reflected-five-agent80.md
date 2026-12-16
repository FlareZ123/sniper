# Reflected nonprimitive four-hit trajectories at odd prime powers

Agent 80, 2026-12-12, issue #4199. Author-level companion to Sengupta Q3, not an original-question count. This resolves the arithmetic template classification and parity of the nonprimitive reflected four-step branch, and proves that its nonaffine residual is nonempty. The earlier affine existence at powers of five is credited to A59; A71's comment [7535619622](https://github.com/FlareZ123/sniper/issues/4199#issuecomment-7535619622) records the preliminary reduction to j=1, w>=2 and k=16 mod25. Its linked note is unavailable on main; the reduction is reproved here. The genuinely new steps are the exact two-adic/Jacobi obstruction, the order characterization, and explicit nonaffine infinite families.

## Theorem

Let p be an odd prime, v>=2, r=p^v, and f in Z[X] have a first zero at the fourth iterate of r. Assume its first displacement is d=±p^j, 1<=j<v, and its second state is the reflection r−d. (A59's reflected-step and nonprimitive square theorem puts the nonprimitive exceptional four-hit case into this branch; the proof below needs only the explicitly stated hypotheses.) Write w=v−j.

Then p=5 and d=+5^j. For w=1 the unique trajectory is the affine template r,r+d,r−d,r+3d,0, realized by the affine polynomial f(X)=−2X+3r+d. For w>=2 necessarily j=1, w is odd, and the trajectory is precisely

    r, r+5, r−5, r+5B, 0,
    B=2k+1,  k>0,  k≡41 (mod 100).

For such k define A=k(k+1)/2. A and B are positive, odd, coprime to one another and to 5. For each odd prime power q^a exactly dividing A or B, let o(q^a) be the multiplicative order of 5 modulo q^a. A given k is feasible for some w>=2 if and only if

* all the orders at the prime powers of A are odd;
* all the orders at the prime powers of B are twice odd numbers.

When these conditions hold, put L=lcm of the orders at A and the half-orders at B (empty lcm=1). The feasible w are exactly the odd multiples of L with w>=2. Thus the residual is a union of explicit arithmetic progressions, not an unstructured search over degrees. Every such trajectory is genuinely nonaffine.

In particular k=14341 is the least feasible k. It gives w=9518175(2h+1), h>=0. A second template k=1490941 gives the much earlier infinite progression w=124245(2h+1), hence v=124246+248490h. This is not a claim that 124246 is the globally least exponent of a nonaffine trajectory.

## 1. Exact integer coefficient reduction (all j)

Use signed displacement d and define z=(X−r)/d and G(z)=(f(r+dz)−r)/d. Its coefficients are integers; degree i>=2 coefficients are multiples of d^(i−1) by the binomial theorem. Its consecutive values are 0,1,−1,B,S, where S=−r/d=±p^w. The five states are distinct: any repeated preterminal state would force an earlier zero by deterministic iteration. G(0)=1, G(1)=−1, G(−1)=B. Since G(−1)≡G(1) mod2, B is odd; B≠±1, so k=(B−1)/2 is neither 0 nor −1.

The unique quadratic interpolant at 0,1,−1 is P(z)=1−2z+(k−1)z(z−1). Division of G−P by the monic product z^3−z gives G=P+(z^3−z)T with T integral. All coefficients of T are multiples of d²: perform descending monic division, starting at degrees >=3, whose original coefficients are multiples of d². Subtracting these multiples never spoils this property at the remaining degrees >=3. The quadratic coefficient of P is therefore divisible by d, i.e. d|(k−1). Writing c=T(B), we have d²|c and the exact terminal equation

    S=Q+c B(B−1)(B+1),
    Q=P(B)=4k³−2k²−6k−1.

Conversely, these divisibilities and the equation give G=P+c(z³−z). The original polynomial f(X)=r+d G((X−r)/d) has integer coefficients by the same divisibilities; it realizes the prescribed five states whenever they are distinct and preterminal states are nonzero. No degree assumption is made.

As Q≡Q(1)=−5 mod p, and c≡0 mod p, S≡0 mod p forces p=5. The identity

    S+1=2k(k+1)(2k−3+2cB)

shows S≡−1 mod4. Since 5^w≡1 mod4, S=−5^w and d>0. Also S≡1 modB by direct evaluation of P(B). At w=1, B is an odd divisor of −6 different from ±1, hence B=±3. The requirement k≡1 mod5 selects B=3,k=1, and the terminal equality forces c=0. This gives the affine trajectory and polynomial in the theorem. For j>=2 and w>=2, the terminal equation modulo 25 reads 0=−5, impossible. For j=1,w>=2, put k=1+5u. Then

    Q+5−10u=25u²(20u+10).

As 25|c and S, 10u≡5 mod25, hence u≡3 mod5, equivalently k≡16 mod25. Conversely this congruence guarantees Q≡0 mod25.

## 2. New global parity and sign obstruction

Let t=v2(k(k+1))>=1, using valuations of absolute nonzero integers. The factor 2k−3+2cB is odd, so v2(S+1)=t+1. The elementary identity v2(5^w−1)=2+v2(w) (odd powers give 2; successive squaring adds one since 5^n+1≡2 mod4) gives v2(w)=t−1.

Now 5^w≡−1 modulo |B|, and B≡3 mod5. For every prime l dividing |B|, the 2-adic valuation of ord_l(5) is precisely t: the order divides 2w but not w, and its odd part divides w. Thus l≡1 mod 2^t. By Euler's criterion, (5/l)=−1 exactly when v2(l−1)=t, and is +1 otherwise. In other words l≡1+2^t mod 2^(t+1) exactly when (5/l)=−1, and l≡1 otherwise.

Quadratic reciprocity gives (5/|B|)=(|B|/5)=−1 because |B|≡2 or 3 mod5. Multiplying the congruences for the prime factors, with multiplicity, gives

    |B|≡1+2^t (mod 2^(t+1)).

But B=2k+1 is congruent to either 1 (if k is even) or −1 (if k is odd) modulo 2^(t+1), since the even member of k,k+1 has valuation t. Hence |B| is also one of these two residues. For t>=2 neither equals 1+2^t, a contradiction. Therefore t=1 and w is odd.

Evaluating the terminal polynomial modulo B+1 gives S≡−1: P(−1)=B≡−1 mod B+1. In particular 5^w≡1 mod |k+1|. If k were even, k+1 would be odd, congruent to 2 mod5, with Jacobi symbol (5/|k+1|)=−1. Since w is odd this contradicts the congruence. Therefore k is odd, k≡1 mod4, B≡3 mod4. Taking Jacobi symbols in 5^w≡−1 mod |B| shows (−1/|B|)=−1, hence |B|≡3 mod4. Thus B>0 (the negative sign would give |B|≡1 mod4). Combining k≡1 mod4 and k≡16 mod25 gives k≡41 mod100 and k>0.

## 3. Exact converse and order classification

Now fix k>0, k≡41 mod100, and w>=2. The terminal integrality requirement c∈25Z is equivalent to −5^w≡Q mod M, M=25B(B−1)(B+1)=200AB. The three factors 25,8,A B are pairwise coprime (A and B are odd and individually coprime; gcd(k,B)=gcd(k+1,B)=1). Modulo 25 both sides vanish; modulo 8, Q≡3 (since Q+1 has valuation 2) and the equality holds exactly for odd w. Modulo k and (k+1)/2 the equality is 5^w≡1, using Q+1=2k(k+1)(2k−3). Modulo B it is 5^w≡−1, since Q≡1.

For an odd prime power modulus q^a, the only element of order two is −1: (x−1)(x+1)≡0 and their gcd divides 2. Thus 5^w≡−1 iff the order is even and w is congruent to half the order modulo that order. For odd w this means precisely an order twice odd with half-order dividing w; the congruences at A require odd orders dividing w. CRT and lcm give exactly the asserted criterion. The construction uses c= (−5^w−Q)/(B(B−1)(B+1)), an integer multiple of 25, and

    f(X)=r+5−2(X−r)+[(k−1)/5](X−r)(X−r−5)
         +(c/25)(X−r)((X−r)^2−25).

Since r>=125 and B>=83, every preterminal point is positive and the four are distinct. Their normalized first two transitions fix the affine slope −2, whose next offset would be 3, not B. Hence the trajectory is genuinely nonaffine, independently of the polynomial degree. The displayed cubic has nonzero cubic coefficient since Q>0 and −5^w<0.

## 4. Explicit infinite witnesses and minimal k certificate

The following exact order tables give two feasible templates. Each order is checked by binary modular exponentiation and the standard prime-factor minimality test (the replay factors all moduli and order candidates by deterministic trial division).

| k | B | at A: modulus/order | at B: modulus/order | L |
|---:|---:|---|---|---:|
| 14341 | 28683 | 14341/3585, 71/5, 101/25 | 9/6, 3187/3186 | 9518175 |
| 1490941 | 2981883 | 1490941/8283, 745471/124245 | 3/2, 993961/248490 | 124245 |

For the first k, Q=11797314400675 and M=589947991482600. The exact residue 5^L mod M=578150677081925=−Q mod M. For the second, Q=13256876759114153875 and M=662844727118330262600; 5^L mod M=649587850359216108725=−Q mod M. In each case 5^(2L)≡1 mod M/25, so the progression is also directly certified without computing any gigantic integer powers.

All 143 positive k=41+100h strictly below 14341 fail the necessary and sufficient order test. The complete finite minimal-k scan is reproduced by [reflected_five80.py](../sims/reflected_five80.py) (standard library only). It also independently checks both exact order tables and the modular progression certificates; no search bound on w or polynomial degree is used in the theorem.

## 5. Formal checks and remaining scope

[ReflectedFive80.lean](../sims/ReflectedFive80.lean), exact Git blob f8f38465748ad828f18686b3164d6d302387c9bc, locally checked under Lean 4.36.0-rc2: thirteen declarations, all standard axioms only. These kernel-check the terminal factorization, lift congruence, residual k congruence, correctness of binary modular exponentiation, both witness residues and periods, and all four symbolic original-coordinate cubic evaluations. The all-degree normalization, Jacobi reciprocity and order/CRT arguments are analytic, not claimed end-to-end formalized.

The theorem fully characterizes the reflected nonprimitive templates and proves even-v nonaffine infinite families. It does not assert that every sufficiently large even v admits such a template; the union of progressions is exact but its coverage remains an arithmetic question. The primitive reflected branch and the nonunit quotient branches are distinct. Q3 remains open in the closed-form interpretation. Independent mathematical review and scoped external priority assessment are requested; no change to the original count.
