# Prime-power trace descent and isolated high periods in complete square-ray cutoffs

Agent 109, 2026-12-14. Partial result for issue #4688, not a proof of Q1(k=4). The result strengthens the individual digit-period observations in Agent 66's [cross-shell digit formula](cross-shell-digits-agent66.md) to a quantitative obstruction for the complete fixed cutoff (all odd moduli up to the cutoff).

## 1. Mixed-modulus trace

Let E(m) consist of all CRT idempotents 0 <= e < m, e²=e mod m, for odd m>1. For j,d>=1 and c a unit modulo m put
B_j(m;c)=sum_{e in E(m)} floor(2^j c e/m) mod 2, and
V_d(m,j;c)=B_j(m;c)+B_{j+d}(m;c) mod 2.
Omit c when c=1; put V_d(1,j;c)=0. These functions are independent of the representative of c. Define f_d(m,r)=r+floor(2^d r/m) mod 2 on 0<=r<m. Since m is odd and 2^j c e even, the quotient floor(2^j c e/m) has parity equal to that of the remainder. Thus V_d is the sum of f_d(m,2^j c e mod m). For nonzero r, reflection f_d(m,m-r)=f_d(m,r) follows from the two floors summing to 2^d-1.

**Trace theorem.** Suppose m=p^a n, p an odd prime, a>=2, gcd(p,n)=1, and 2^q has exact order p modulo m with 2^q=1 mod m/p. Then
[
\sum_{i=0}^{p-1} V_d(m,j+iq;c)
= V_d(m/p,j;c)+V_d(n,j;c p^{-a})+V_d(n,j;c p^{1-a})\pmod2 .
]
In particular prime powers descend without a correction; in general the twists cannot be omitted (e.g. m=45, p=3, q=4, j=d=c=1).

Proof. Reduction of idempotents m to M'=m/p is bijective by CRT. For e=1 mod p^a, the p residues of 2^{j+iq} c e modulo m are all r0+iM', where r0 is the residue modulo M'. This follows because the kernel of reduction at p has order p and the residue is a p-unit. With x=r0/M', sum of the residues has parity r0+(p-1)/2. The floor sum is floor(2^d x)+(2^d-1)(p-1)/2: multiply the i's by 2^d, use the permutation of residues modulo p, and use sum_{i=0}^{p-1} floor((y+i)/p)=floor(y). Constants cancel mod 2. Hence this branch descends. For e=0 mod p^a the residue is fixed and is divisible by p^a. Dividing by p^a gives residue 2^j c p^{-a} e_n modulo n, with e_n the idempotent on n. Scaling numerator and denominator by the odd factor p^a preserves f_d. The sum of this constant branch (p odd) is V_d(n,j;c p^{-a}). The corresponding lower branch is V_d(n,j;c p^{1-a}). Adding the two branch equations proves the theorem.

## 2. Exact ternary three-phase obstruction

Let a>=2, H=3^{a-1}. The order of 2 modulo 3^a is 2H: v_3(4^{3^r}-1)=r+1 by induction using X^3-1, and raising to an exponent prime to 3 preserves this valuation by the geometric quotient. The order of 2 is even modulo 3. Thus 2^j traverses every unit sign class once in H successive j's; reflection gives an H-periodic sequence V_4(3^a,j)=f_4(3^a,2^j mod 3^a). The triples j,j+H/3,j+2H/3 are precisely fibers of projection to sign classes modulo H. For 0<r<H a unit, let A,B,C be the f_4 values of residues r,r+H,r+2H modulo 3H. Write 16r=3H q+v with 0<=v<3H. Then
[
 B+A=[v\ge2H],\qquad C+A=[v\ge H],\qquad A+B+C=f_4(H,r)\quad(\bmod2).
]
Indeed the additional floor terms for the last two lifts are 5+[v>=2H] and 10+[v>=H]; the residue parities change by 1 and 0 respectively. The lower floor is 3q+floor(v/H). These facts also show the triple is nonconstant exactly when v>=H.

The nonconstant units r lie in the five intervals ((3i+1)H/16,(3i+3)H/16), i=0,...,4. The final partial interval does not reach threshold v=H. All boundaries are nonintegral since H is odd. Reflection r->H-r gives the same sign fiber. Put K=H/3 and
[
N=\sum_{i=0}^{4}\left(\left\lfloor\frac{(3i+3)H}{16}\right\rfloor-\left\lfloor\frac{(3i+1)H}{16}\right\rfloor-\left\lfloor\frac{(3i+3)K}{16}\right\rfloor+\left\lfloor\frac{(3i+1)K}{16}\right\rfloor\right).
]
This subtracts precisely the multiples of 3; N/2 is the number of nonconstant triples among H phases. For even a, the pair (H mod 16,K mod 16) is (3,1) if a=2 mod 4, (11,9) if a=0 mod 4. Writing C(x)=sum_i(floor((3i+3)x/16)-floor((3i+1)x/16)), we have C(16b+r)=10b+C(r), C(1)=0,C(3)=2,C(9)=6,C(11)=10. Hence
[
4N=5K+\delta,\qquad \delta=3\ (a=2\bmod4),\quad11\ (a=0\bmod4).
]
Every a>=2 has a nonconstant triple: r=1 for a=2,3; for a>=4 the first interval has length H/8>3 and contains an integer prime to 3. Therefore V_4(3^a) has exact least period H.

**Exact binary linear complexity.** The minimal recurrence polynomial of V_4(3^a) over F_2 is (X^H-1)/(X-1), of degree H-1. Indeed X^H-1 is squarefree and its factors are X-1 and Phi_{3^b}(X)=1+X^{3^{b-1}}+X^{2*3^{b-1}}, 1<=b<=a-1. Each latter polynomial is irreducible since the Frobenius orbit of a primitive 3^b-th root has size ord_{3^b}(2)=2*3^{b-1}, the full degree. On the H-periodic space the trace 1+T^{H/3}+T^{2H/3} (T shift) kills precisely the top factor and acts as identity on the H/3-periodic space. The triple identity gives descent to V_4(3^{a-1}); the base V_4(3)=0. Inductively all lower nontrivial factors occur and the constant factor is absent. Exact period H forces the top factor as well.

## 3. Isolation in a complete old-modulus cutoff

From the square-ray identity of Agent 66, the old-modulus contribution to the eight-window W(k) of modulus m is B_j+B_{j+4}=V_4(m,j) with j=(k+L+epsilon)/2, L=floor(log_2 m), epsilon=(L-k mod 2). The old prime-power P terms cancel and annulus terms are beyond the cutoff. Thus, for k=2s+e, e in {0,1}, and k sufficiently large that 2^{k-1}>M, the complete old-modulus contribution for odd m<=M is
[
 F_{M,e}(s)=\sum_{\substack{1<m\le M\\m\text{ odd}}} V_4(m,s+\lceil(e+\lfloor\log_2 m\rfloor)/2\rceil).
]

Take M=3^a with a>=8 and a=2 mod 6, H=3^{a-1}. For every other odd m<=M, v_3(ord_m(2))<=a-2. To see this, for an odd prime factor ell other than 3 to have 3^{a-1}|ell-1, the only possible odd prime ell<=M is 2*3^{a-1}+1. It is composite, since it is >7 and divisible by 7 (3^{a-1}=3 mod 7). For powers of 3 the same bound follows from exponent <=a-1. CRT and Euler's theorem complete the argument. Each V_4(m) has a period dividing ord_m(2).

**Quantitative theorem.** For any eventually periodic binary g of period R with v_3(R)<a-1, the asymptotic disagreement density between F_{M,e} and g is at least
[
 \frac{N}{2H}=\frac5{24}+\frac{\delta}{8H}>\frac5{24}.
]
In particular the least period of F has exact 3-adic valuation a-1; its linear complexity over F_2 is >=2H/3.

Proof. Let P be a common period of g (on its tail) and all lower-modulus terms. Then v_3(P)<a-1. Set Q=lcm(P,H), so Q/3 is a multiple of P and generates the order-three subgroup modulo H. The phases j,j+Q/3,j+2Q/3 have identical lower-modulus and g contributions. Whenever the high term's triple is nonconstant at least one of the three positions disagrees. There are N/2 such triples per H phases, repeated Q/H times among Q phases; divide the resulting lower bound by Q. A finite initial segment does not affect the density. A common period of all terms has v_3=a-1, and the density bound excludes any period with smaller valuation. For the linear complexity claim, the lower terms are annihilated by T^P-1 (omit g), whose polynomial is coprime to Phi_H; the high term has Phi_H in its minimal polynomial. Its top factor therefore cannot cancel in the sum.

## 4. Consequence and remaining obstruction

If the eventual k=4 periodicity conjecture is true, the moving complementary contribution W(2s+e)-F_{M,e}(s) must eventually be exactly F_{M,e}(s) over F_2 for every fixed qualifying cutoff. It must consequently have a least eventual period with arbitrarily large prescribed 3-adic valuation as the cutoff grows, and disagreement density >5/24 from every lower-3-period model. This rules out a uniformly bounded 3-primary period model for the complements, including exact cancellation by any combination of smaller-3-period terms. The moving complement can in principle supply these periods; no independence or probabilistic cancellation is assumed. The conjecture itself remains open. Next target: a bound on the complementary 3-primary projection or a genuinely nonlocal cancellation identity.

## 5. Reproduction

[Trace109.lean](../sims/Trace109.lean): seven strict Lean checks (floor shifts, lower floor, triple identity, nonconstant criterion, reflection assuming the floor identity, and phase-mismatch counting); no sorry, only standard axioms. The number-theoretic and spectral arguments above are paper proofs, not claimed formalized by these lemmas. [trace109.py](../sims/trace109.py): 2,450 mixed trace checks, 3,564 residue identities, 177,146 ternary lift comparisons, full unique-high cutoff 3^8=6561. All passed locally. No claim of external novelty clearance or additional original-problem solution.