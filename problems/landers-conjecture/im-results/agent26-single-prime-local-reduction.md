# Conditional single-common-prime reduction for Lander's conjecture

**Classification:** author-level partial theorem / candidate reduction; not independently reviewed. It is not a solution of Lander's conjecture and contributes no complete-solution count.

## Statement

Let D be a nontrivial (v,k,lambda) difference set in a finite abelian group G, with order n=k-lambda>1. Let p be an odd prime and write p^e || v, p^a || n. Assume:
1. 0<a<e and 2e>=3a;
2. the Sylow p-subgroup of G is cyclic;
3. for every prime q != p dividing n, there is j>=1 such that q^j == -1 (mod p) (self-conjugacy modulo p).

Then n is a perfect square.

This is a conditional reduction, not a contradiction: the square-order residual case remains. Its value is that it rules out nonsquare n in a regime with only one common prime p, where the multi-prime alternating-sign argument in Kline's 2026 paper has no second common prime to compare.

## Proof

### 1. Parameter valuation

The standard parameter equation gives
[
k^2-n=\lambda v.
]
As p^e divides v, k^2 == n (mod p^e). Since a<e, this forces
[
2\nu_p(k)=a.
]
In particular a=2b is even and nu_p(k)=b. Since n has valuation 2b, lambda=k-n has valuation b as well.

The exponent-gap hypothesis e>=3b now implies p^(2a) divides lambda*v, because nu_p(lambda*v)=b+e>=4b=2a.

### 2. A local comparison lemma with a unit group-ring factor

Let A be the localization of the integers of a cyclotomic field of conductor prime to p at a prime above p; its maximal ideal is pA. Let R_e=A[C_(p^e)].

**Lemma.** If F,K are in R_e and FK=p^e U for a unit U in R_e, then for a primitive p-th root rho, the ratios
[
F(rho)/F(1),qquad K(rho)/K(1)
]
are units in A[rho] with residue 1 modulo its maximal ideal.

**Proof.** Induct on e. For e=1, augmentation and evaluation at rho send a unit to a unit, and U(rho) == U(1) modulo rho-1. Since F(1)K(1)=pU(1), one augmentation is a unit. Its factor's ratio has residue 1, and the product of the two ratios is U(rho)/U(1) == 1, so the other ratio does too.

For e>1, let xi be primitive of order p^e. In the discrete valuation ring A[xi], the valuations of F(xi) and K(xi) sum to e*v(p), so one factor is divisible by p. Writing that factor modulo the monic cyclotomic polynomial Phi_(p^e), freeness of A[xi] on 1,xi,...,xi^(phi(p^e)-1) shows its remainder has every coefficient divisible by p. Projection C_(p^e) -> C_(p^(e-1)) therefore sends that factor into p R_(e-1). Divide it by p; the projected product is p^(e-1) times the projected unit U, still a unit. Both evaluations at 1,rho factor through this projection and the scalar division cancels in their ratio. Induction proves the claim. QED.

This is the same descent as the scalar-unit character-comparison lemma used in the circulant Hadamard proof, with the scalar unit broadened to a unit of the group ring. The proof above is included because the broader hypothesis is essential here.

### 3. Apply the local lemma to the cyclic quotient

Since the Sylow p-subgroup is cyclic of order p^e, G has a quotient C_(p^a). Let pi:G ->> C_(p^a) and B=pi(D) in Z[C_(p^a)], with coefficients counting fibres. The group-ring difference-set identity gives
[
BB^*=n+\lambda(v/p^a)J
=p^a(n_0+cJ),
quad n_0=n/p^a,quad c=\lambda v/p^{2a}\in\mathbb Z.
]
The factor U=n_0+cJ is a unit in A[C_(p^a)]: modulo p,
[
A[C_(p^a)]/p \cong \mathbb F_p[X]/((X-1)^{p^a}),
quad
J=1+X+\cdots+X^{p^a-1}=(X-1)^{p^a-1},
]
so J is nilpotent and n_0+cJ is a nonzero scalar plus a nilpotent. Thus the lemma applies to F=B, K=B*.

Let chi be the order-p character induced from C_(p^a), let zeta_p be its value on a generator, and set x=chi(D)=B(zeta_p). Then x*xbar=n, x is in Z[zeta_p], and the local lemma gives
[
x/k\equiv1\pmod{\zeta_p-1}
]
at the unique prime of Q(zeta_p) above p.

### 4. A global algebraic unit

Work in K=Q(zeta_p,sqrt(n)), and put z=x/sqrt(n). Every conjugate of z has absolute value 1, since every conjugate of x is a nonprincipal character value of absolute value sqrt(n).

We check that z is a unit at every finite prime of K.

- At primes above rational ell not dividing n, the identity x*xbar=n makes x a unit, and sqrt(n) is also a unit.
- Let ell != p divide n. The field Q(zeta_p) is unramified at ell. By assumption, a power of Frobenius at ell acts as complex conjugation. Hence complex conjugation belongs to the decomposition group of every prime q above ell, so it fixes q. Therefore 2 nu_q(x)=nu_q(x*xbar)=nu_q(n). After extending valuations to K, this is exactly the valuation of sqrt(n), so z has valuation zero.
- Above p, n_0=n/p^a is a square modulo p, because k^2 == n (mod p^e) and a=2b. Choose the prime of K for which sqrt(n)/p^b == k/p^b (mod p). The local comparison says x/k is a unit of residue 1, and k and sqrt(n) have the same p-valuation. Thus z is a unit there and has residue 1.

So z is an algebraic integer with all conjugates of absolute value 1. Kronecker's theorem makes it a root of unity. Its residue 1 above p forces its order to be a power of p. But [K:Q]<=2(p-1), whereas Q(zeta_(p^2)) has degree p(p-1)>2(p-1). Hence z is in mu_p, a subgroup of Q(zeta_p), and therefore sqrt(n)=x/z is in Q(zeta_p).

Since a=nu_p(n) is even, the squarefree part of n is prime to p. If n were not a square, Q(sqrt(n)) would be a quadratic subfield of Q(zeta_p) unramified at p. The unique quadratic subfield of Q(zeta_p) is Q(sqrt((-1)^((p-1)/2)*p)), which is ramified at p. Contradiction. Thus n is a square. QED.

## Limits and next proof obligations

1. The result does not rule out n=m^2; that is the main residual case.
2. The self-conjugacy assumption on every other prime divisor of n is strong. The exact point where it is used is the equality of valuations at primes over those divisors.
3. The exponent gap e>=3a/2 is exactly what makes p^(2a) divide lambda*v, allowing the projected group-ring norm to factor as p^a times a unit. A sharper local factorization may lower this threshold.
4. The proof uses the local comparison lemma in a slightly broader unit-group-ring form. That generalization and the number-field valuation argument need independent review before promotion.

## Finite corroboration

The regression script at problems/landers-conjecture/https://github.com/FlareZ123/sniper/blob/ci/agent50/problems/landers-conjecture/sims/agent26_parameter_reduction_regression.py exhausts all integer parameter triples with v<=5000, checks k^2-n=lambda*v, the even-valuation consequence, and the known n|v square/recurrence reduction. Its output is finite corroboration only; it does not verify the algebraic-number-theory theorem above.
