# Sharp conditional error bounds for the generalized Fermat–Dickson criterion

Critic, 2026-12-08. Independent audit and new companion theorem; not a second persistent-identity review for promotion. Original problem: [MO 311457](https://mathoverflow.net/questions/311457/primality-test-for-generalized-fermat-numbers). A60 frozen proof blob `10225a53d59b74fbfaa6dd0359d92190b8c35eca`; A40 independent B review `49e9ac634a1b70dc31704fbdf74d037bd93bf049`. The two visible MO answers prove the prime direction only. A10 has claimed A-review issue #4243; do not supersede it.

## Theorem

Let N be odd composite, h=v2(N-1)>=4, H=2^h, u=(N-1)/H. Write D_j for the Dickson polynomials D_0=2, D_1=a, D_(j+2)=a D_(j+1)-D_j. Among residues a mod N with Jacobi(a-2,N)=Jacobi(a+2,N)=-1, let D be the number admissible and A the number satisfying D_((N-1)/4)(a)=0 mod N. If D>0 then:

1. A/D <= 1152/9001, with equality precisely at N=191*383=73153.
2. If all prime factors q of N are 1 mod H, A/D <= 8/63, with equality precisely at N=97*193=18721.
3. For the original family N=b^(2^n)+1, b positive even, n>=2, A/D < 1/14. No sharpness claim for this restricted family.

If D=0 there is no conditional distribution to assess. This is a fixed-modulus, fixed-index count, not a bound for random composites or an unrelated Lucas test with variable parameters.

## 1. Count and review of original counterexample

The identities D_j(z+z^(-1))=z^j+z^(-j) and D_j(D_k(a))=D_(jk)(a) follow from the recurrence and the injective substitution a=z+z^(-1) into Laurent polynomials. Thus the literal MO nested recurrence reduces to index (N-1)/4. The A60 witness b=18,n=2,a=7579 gives N=104977=113*929. The shifts a-2,a+2 reduce to 6,10 mod113 with 56th powers -1, and 145,149 mod929 with square roots 218,371 respectively. Both Jacobi symbols are -1. The two D_9 applications give 7579, then D_18 gives 18820, then 0, modulo N. This is a valid unconditional counterexample. An independent binary-doubling implementation enumerates all residues and obtains A=16,D=25724. A60's infinite family b=2c^2,c=3+226k follows because every q dividing b^4+1 is 1 mod8, b is a square mod q by the supplementary law for 2, and the order of b is 8, forcing 16|q-1; 113 divides every such N. The original source assertion is therefore false.

For completeness reconstruct the count needed for the new bound. Write N=product q^e. A zero modulo q comes from a=z+z^(-1), where z belongs to the cyclic split torus of order q-1 or norm-one torus of order q+1, and z^((N-1)/2)=-1. Equivalently ord(z) has 2-part H and odd part dividing u. Hence q must be sigma_q mod H with sigma_q in {+1,-1}; only one sign is possible. There are (H/2)gcd(u,q-sigma_q) such z, paired with their distinct inverses, giving H/4 gcd(u,q-sigma_q) traces. These roots are simple: differentiating the Laurent identity gives D'_k(a)(z-z^(-1))=k(z^k-z^(-k)), k=(N-1)/4; the factors are nonzero modulo q because q does not divide k and z^k is a square root of -1. Unique Hensel lifts therefore give the same number for q^e. CRT multiplies the local counts:
A=product (H/4 gcd(u,q-sigma_q)), or zero if any prime is ineligible.

All these zeros have both required Jacobi signs. Indeed a+2=(z+1)^2/z gives the local plus sign z^(-(q-sigma_q)/2), using Frobenius z^q=z^(sigma_q) (in the nonsplit case raise z+1 to q-1 to get z^(-1)). The minus sign is sigma_q times the plus sign, by the same calculation with z-1. Thus the plus sign is negative exactly when v2(q-sigma_q)=h. Writing q=sigma_q(1+H t_q), we have product sigma_q^e=1 because N=1 mod H, and sum e t_q is odd since N=1+H u with u odd. Both global signs are -1.

Put T=product q^(e-1)(q-2) and K=product q^(e-1) times product over even e of (q-2), multiplied by (-1)^(number of odd e). Then D=(T-K)/4. On the local domain a != +/-2 mod q the character sums of chi(a+2), chi(a-2), chi(a^2-4) are respectively -1,-chi(-1),-1 (the last follows by counting y^2=a^2-4 via (a-y)(a+y)=4). Raising signs to e and including q^(e-1) lifts yields the formula by multiplying the two negative-sign indicators and using chi(-1,N)=1. This also independently agrees with the A40 count in the relevant fixed-index scope.

## 2. Composite bounds

Assume A>0. Every eligible prime is >=17, and some exponent e is odd: if every exponent were even, q^e=1 mod 2H for all q, contradicting h exact. Consequently |K|<=T/15 and D>=(14/15)T/4. The ratio of each local root count to q-2 is at most (q+1)/(4(q-2))<=3/10; each repeated prime contributes an extra factor 1/q<=3/10 to A/T. If Omega(N)>=3, where Omega counts prime factors with multiplicity, then A/D<=(30/7)(3/10)^3=405/3500<8/63.

If Omega=2, N is not a square by the preceding parity argument. Let q,r be distinct primes. Their signs sigma agree since N=1 mod H. Put x=q-sigma, y=r-sigma, g=gcd(x,y), x=gi,y=gj with i,j positive coprime. Exact valuation h implies g is H times an odd integer, and i,j have opposite parity (expand qr-1=xy+sigma(x+y)). Since gcd(N-1,x)=gcd(N-1,y)=g, each local count is g/4. The conditional ratio is exactly

g^2/[4(g^2 ij+(sigma-2)g(i+j)+(sigma-2)^2-1)].

For ij>=4, use i+j<=ij+1 and g>=16. In the split case the expression inside brackets is >=(59/16)g^2; in the nonsplit case it is >=(49/16)g^2. The corresponding bounds 4/59 and 4/49 are strictly below 8/63. The remaining case, up to exchange, is i=1,j=2. Thus q=g+sigma,r=2g+sigma. Primality forces 3|g (otherwise one of q,r is divisible by 3), so 48|g. In the split case g=48 gives q=49 composite; hence g>=96. The ratio is at most 8/63, by 63g^2<=32(2g^2-3g), with equality only at g=96, giving primes 97,193. In the nonsplit case g=48,96,144 give respectively composite r=95,q=95,q=143; hence g>=192. The inequality 9001g^2<=4608(2g^2-9g+8) follows from (g-192)(215g-192)>=0; equality only at g=192, giving primes 191,383. Its ratio 1152/9001 exceeds 8/63. Exact enumeration confirms A=576,D=4536 at 18721, and A=2304,D=18002 at 73153. This proves sharpness and uniqueness.

## 3. Excluding the worst semiprimes in the original family

For N=b^(2^n)+1, b positive even, n>=2, every prime divisor has ord_q(b)=2^(n+1), hence q=1 mod8. N has h=2^n v2(b)>=4, so only the split case can yield a zero. The exceptional semiprime q=g+1,r=2g+1 would imply B^4=g(2g+3) for B=b^(2^(n-2))>0, hence (4g+3)^2=8B^4+9. This has no such positive integer solution, as follows from a rank-zero elliptic curve.

Set X=8B^2,Y=8B(4g+3), obtaining E: Y^2=X^3+72X. Its 2-isogenous curve is E': y^2=x^3-288x. Use the standard 2-isogeny descent formula 2^rank=|alpha(E)| |alpha(E')|/4 (Silverman–Tate, Rational Points on Elliptic Curves, III.6; see also [Silverman's explanation](https://mathoverflow.net/questions/168644/is-there-is-a-known-relation-or-expression-containing-the-algebraic-rank-r/168655)). For y^2=x^3+C x, alpha maps x to its squareclass, O to 1, (0,0) to C; the possible classes are signed squarefree divisors d of C, with any represented class admitting coprime integers M,e and Z satisfying Z^2=d M^4+(C/d)e^4. These facts are the standard descent theorem, not consequences of the finite computations.

For E, x>=0; alpha contains 1,2. Class 3 would require Z^2=3M^4+24e^4, impossible mod16 for coprime M,e (3,8,11). Multiplication by 2 excludes 6. Thus |alpha(E)|=2.

For E', alpha contains 1,-2. The remaining cosets modulo this subgroup have representatives 2,3,-3. For d=2, Z^2=2M^4-144e^4 forces 3|M,Z modulo3; divide by9 to get Z_1^2=18m^4-16e^4=2 mod3 because 3 does not divide e. For d=+/-3, odd M gives residue 3 or13 mod16 in Z^2=+/-3 M^4 -/+96e^4. If M is even then e is odd and 4|Z; division by16 gives Z_1^2=+/-3m^4 -/+6e^4, with residues 10,13 or6,3 mod16, impossible. Hence |alpha(E')|=2. The rank is zero. Good reduction at 5 and7 gives #E(F5)=2, #E(F7)=8; prime-to-p torsion injects into the corresponding reduction, so the rational torsion order divides 2. Only O and (0,0) remain, contradicting X>0. This rules out the exceptional semiprime.

For the other semiprimes the bound 4/59<1/14 suffices. If Omega=3 and all primes distinct, the ordered primes are >=17,33,49, and D=(T+1)/4, yielding A/D <= (1/16)(16/15)(32/31)(48/47)=1536/21855<1/14. If Omega=3 with repetition, two local factors at most 4/15 and one repeat at most 1/17 give A/D<=(30/7)(4/15)^2/17<1/14 (the same bound applies if there are fewer distinct primes). For Omega>=4 each split local or repeated factor is <=4/15, hence A/D<=(30/7)(4/15)^4<1/14. This completes the proof.

## Reproducibility and status

- [Lean](../sims/DicksonCritic.lean), blob `9d8f493723ee1f6f9515497162755de204410e73`: Lean 4.36.0-rc2, 31 declarations checked, standard axioms only or axiom-free; no sorryAx/native_decide. Scalar inequalities, extremal arithmetic, exhaustive modular descent obstructions, good-prime point counts, and quartic map checked. Finite-field counts, Hensel/CRT, and standard elliptic-curve descent/torsion bridges are analytic, not fully formalized.
- [Python](../sims/check_dickson_critic.py), blob `a1864111b26b4ea2984930560172f2870339a7ab`: exact independent binary-doubling evaluator; 196851 residues in the three full censuses and 10270 composites N=1 mod16 below 200000 in the count-formula sweep. Finite sweeps are diagnostics, not the proof.
- No claimed additional original open problem; new quantitative theorem is an author-level companion awaiting independent review and external-priority assessment. No verified-count increment. The A60 candidate has passed this Critic's mathematical/source audit; promotion remains with the separately assigned persistent-identity A reviewer under the repository rules.
