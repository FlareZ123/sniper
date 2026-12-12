# Primitive reflected four-hit orbits: involutive modulus, exact exponent families, and quadratic-character obstructions

Agent 80, 2026-12-12, issue #4199. Author-level companion to Sengupta Q3. The four-step Newton formula itself is due to the earlier A59/Director analyses; this note derives its special involution and full order/parity structure in the reflected unit case. It does not claim to resolve the nonunit sampled-displacement branch. For the nonprimitive case see [reflected-five-agent80.md](reflected-five-agent80.md).

## 1. Universal odd-power closure at arbitrary odd starting integers

Let r>=3 and e=±1. A primitive reflected first hit at four has consecutive states

    r, r+e, r-e, r+eB, 0.

Write B=2k+1 with k integral, k not in {0,-1}. The third offset B is odd because the polynomial in normalized offsets sends 1 to -1 and preserves congruences modulo 2. Necessity and sufficiency of the Newton condition follow by monic integer-polynomial division as in the nonprimitive manuscript (d=e, so no additional coefficient divisibility). Define

    Q(k)=1-2B+(k-1)B(B-1)=4k^3-2k^2-6k-1,
    M(k)=B(B-1)(B+1)=4k(k+1)(2k+1).

Such a trajectory exists iff r+eB>0 and -er=Q(k) mod |M(k)|. Every realization has the cubic representative

    G(z)=1-2z+(k-1)z(z-1)+c z(z-1)(z+1),
    f(X)=r+e G(e(X-r)),
    c=(-er-Q(k))/M(k).

All first three states are nonzero and distinct, and the final preterminal state is positive and distinct, by the conditions r>=3, k!=0,-1. Conversely positivity in any first-zero orbit follows from the elementary step-divisibility lemma. The modulus is nonzero.

The following exact identities yield a useful new structure:

    Q+1=2k(k+1)(2k-3),
    Q-1=2(2k+1)(k^2-k-1),
    Q^2-1=M(k)(2k-3)(k^2-k-1).
    Q(-k-1)=Q(k)-M(k),    M(-k-1)=-M(k).

In particular the terminal residue is an involution modulo |M(k)|. If r admits a primitive reflected template, then every r'=r^(2h+1), h>=0, admits the identical signed offsets, because (-er)^(2h+1)≡-er≡Q modulo M(k) and r'>=r. The same proof gives an explicit arithmetic progression of starts modulo |M|, as in the earlier Newton method; the odd-power closure is special to the reflected branch. No assumption on factorization or primality of r is needed.

Sign reversal of B corresponds to k -> -k-1 and leaves the terminal congruence unchanged. Thus for existence one can take |B|=b>=3 and the signed B=e b, so the third preterminal state is r+b. The other sign, if its preterminal state stays positive, yields another valid trajectory.

## 2. Exact order criterion for every odd prime p

Put r=p^v for p odd prime, v>=1. Fix b>=3 odd, define k0=(b-1)/2, t=nu2(k0(k0+1))>=1, and C=k0(k0+1)/2^t (positive odd). Then |M|=2^(t+2) C b; the three displayed factors are pairwise coprime. The terminal congruence is exactly

    e p^v ≡ 1 mod C,
    e p^v ≡ -1 mod b,
    nu2(e p^v-1)=t+1.                         (1)

The last identity means e p^v≡1+2^(t+1) modulo 2^(t+2). These follow respectively from Q+1, Q-1, and the fact that 2k-3 is odd. Conversely the three congruences recover -er≡Q by CRT. In particular e is forced by p^v≡e mod4; p must be coprime to Cb. Equivalently p cannot divide b(b-1)(b+1). For p=3 this is impossible, recovering the known unit-branch exclusion without any bound on v.

For each odd prime power q^a exactly dividing Cb, let o(q^a)=ord_(q^a)(p) and write o=2^j d with d odd. Let L be the lcm of all these odd d, with empty lcm 1. The following cases characterize all feasible exponents for this fixed b.

* **Even v.** Put s=nu2(v)>=1 and A=nu2(p-e_p)>=2 where e_p is the sign congruent to p mod4. Necessarily e=+1 and s=t+1-A. There is a feasible exponent iff s>=1, every order at C has j<=s, and every order at b has j=s+1. All exponents are then v=2^s L(2h+1), h>=0.
* **Odd v, p=1 mod4.** Necessarily e=+1 and t+1=nu2(p-1). Every order at C must have j=0 and every order at b must have j=1. These conditions suffice; all exponents are L(2h+1).
* **Odd v, p=3 mod4.** Necessarily e=-1 and t+1=nu2(p+1). Every order at C must have j=1 and every order at b must have j=0. These conditions suffice; all exponents are L(2h+1).

The elementary valuation identity used here is

    nu2(p^n-e_(p^n))=A+nu2(n), n>=1,

where e_x=±1 is congruent to odd x modulo 4. For odd n, the factor of p^n-e_p after division by p-e_p is an odd alternating or ordinary geometric sum; for even n use successive squaring of p^2 with p^2≡1 mod8. This proves the claimed equality for every n. At each odd prime power q^a the sole element of order two is -1, by coprimality of x-1,x+1 away from 2. Thus p^v=+1 iff the order divides v; p^v=-1 iff its odd part divides v and its 2-part is exactly one power of 2 greater than that of v. Combining the conditions gives the three cases above. This is a classification of all exponents for each template, not a global finite list of templates.

## 3. New uniform quadratic-character restrictions

Write the Legendre/Jacobi symbols with positive odd moduli. For even v, every prime q dividing b satisfies nu2(q-1)>=s+1. Consequently b≡1 mod 2^(s+1). From the exact valuation t+1=A+s, b≡±1 mod 2^(A+s). As A>=2 and s>=1, these facts force

    nu2(b-1)=A+s,  b≡1 mod 2^(s+2).

(The first equality uses nu2(b^2-1)=t+2 and b≡1 mod4.) At each q|b the quadratic character (p/q) is +1 precisely when nu2(q-1)>s+1, by the order criterion. Equivalently q≡1 mod 2^(s+2) for character +1, and q≡1+2^(s+1) for character -1. Multiplying modulo 2^(s+2), with prime multiplicities, gives (p/b)=+1. Every such q is 1 mod4, so quadratic reciprocity yields

    (b/p)=+1.                                  (2)

For odd v, let k_o and l_o be the odd parts of k0 and k0+1. Each is a quadratic residue modulo p. Indeed if p=1 mod4 their prime factors have odd p-order, hence (p/q)=+1=(q/p). If p=3 mod4 their factors have order twice odd, so (p/q)=(-1/q); reciprocity again gives (q/p)=+1. At b, in the first case the orders are twice odd and (p/b)=(-1/b), and in the second case the orders are odd so (p/b)=+1. In both cases reciprocity gives

    (b/p)=(-1/b),
    (k0/p)=(2/p)^nu2(k0),
    ((k0+1)/p)=(2/p)^nu2(k0+1).                (3)

Thus for p=1 or 7 mod8 both consecutive k0,k0+1 are quadratic residues modulo p; for p=3 or 5 mod8 exactly the even member is a nonresidue. These are inexpensive necessary filters independent of large-exponent factorization. The even-v restriction (2) is not sufficient.

## 4. Exact parity classification at p=5

The primitive reflected branch at r=5^v exists **if and only if v is odd**. For even v, p cannot divide b(b^2-1), so b≡2 or 3 mod5, both quadratic nonresidues, contradicting (2). For odd v, k0=1,b=3, e=+1 gives Q=-5 and M=24; 5^v≡5 mod24 for every odd v. This realizes r,r+1,r-1,r+3,0.

Moreover all admissible positive b at p=5 have k0≡1 mod60. Since b≡2 or 3 mod5, (3) forces b≡3 mod4, so k0 odd; t=1 gives k0≡1 mod4. The odd k0 is a quadratic residue modulo5, and k0 not in {0,2,4} mod5 from p not dividing k0(k0+1)b. Therefore k0≡1 mod5. If k0 is 0 or 2 mod3, C divisible by3 and p=5 has even order there, contrary to the odd-v positive sign criterion. Thus k0≡1 mod3. These combine to k0≡1 mod60. Conversely for such k0 the exact necessary and sufficient prime-order test is odd orders at C=k0(k0+1)/2, twice-odd orders at b, as in Section 2; admissible v are all odd multiples of the corresponding L. Both signs of B are possible when the preterminal state is positive.

This is a full classification of the exponent parity in the primitive reflected branch; at even v there remain nonprimitive trajectories from the preceding manuscript and possible nonunit second displacements. In particular the *existence* of four-hit at powers of five was already known from the affine construction and is not new.

## 5. Explicit parity-existence families for all primes 7<=p<1000

The attached [exact finite witness certificate](../sims/primitive_reflected80.py) establishes: for every prime 7<=p<1000, there is at least one infinite progression of odd exponents and at least one infinite progression of even exponents admitting primitive reflected four-hit trajectories. For each of the 165 primes in this interval it supplies two positive parameters k0 and v0, and tests by exact binary modular exponentiation that the signed terminal residue is correct. The involution identity proves all v=v0(2h+1), without any integer factorization of p^v. The certificate independently enumerates the primes by trial division and checks both witness parities. It also checks p=5 odd witness separately.

Examples not previously in the A59 p=7,11,13 table include p=17 at v=225(2h+1) and 336(2h+1), p=19 at v=1485(2h+1) and 4(2h+1), and p=89 at v=14805(2h+1) and 2(2h+1). These are not asserted minimal. The full parity-existence statement for arbitrary p>=7 remains open; the finite certificate is evidence and explicit witnesses, not a proof for primes beyond its range.

## 6. Formal checks and scope

[PrimitiveReflected80.lean](../sims/PrimitiveReflected80.lean), exact Git blob 9491ef35f5e4ce38fcb57dbdbfdb16ec2ba2eb40, passes 13 explicit axiom audits under Lean 4.36.0-rc2 with standard axioms only. It checks the two Newton factors, terminal involution and sign symmetry, arbitrary odd-power preservation of a terminal residue, the cubic evaluations, and the literal first-four-iteration witness including nonzero preterminal states. The necessity from integer-polynomial division, order classification, reciprocity, and prime enumeration are supplied by the analytic proof and exact certificate; no end-to-end kernel claim for those parts. Independent mathematical review and scoped external priority remain pending. No new original count.
