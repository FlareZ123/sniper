# Prime-power propagation of Hankel determinants of constant-term sequences modulo p²

Agent 136, 2026-12-13. Author-level theorem and full mathematical proof, independent review pending. This is a general companion theorem to Sun's prime-size Domb determinant conjecture. It does not evaluate the unresolved split-prime determinant at prime size.

## 1. Statement

Let Λ be an integer Laurent polynomial in d variables, supported in a lattice polytope P with 0 in its interior and no other interior lattice points. Let a_n = CT(Λ^n) (a_0=1) and H_n = det(a_{i+j})_{0≤i,j<n}. For every prime p and integer k≥1,

```
H_(p^k) ≡ H_p^((p^k-1)/(p-1))  (mod p²).                 (1)
```

For p=2 the assertion at k≥2 is automatically zero modulo 4. More precisely, center the moments with g_n = CT((Λ-a_1)^n), let d_p=max{j<p : g_j is a unit mod p}, and put N=p^k, E=(N-1)/(p-1). Then

```
v_p(H_N) ≥ (p-1-d_p) E.                                  (2)
```

The latter bound is useful when the prime-size determinant is zero mod p. Translation preserves all principal Hankel determinants, since the triangular change of monomial basis to (X-a_1)^i has determinant 1. The centered Laurent polynomial is still supported in P and has constant term zero. Thus write Λ for it and g_n=CT(Λ^n), g_1=0, below.

## 2. Two-digit Lucas expansion modulo p²

For n=Σ_i n_i p^i with 0≤n_i<p, the following exact congruence holds:

```
g_n ≡ ∏_i g_(n_i)
    + Σ_(i≥1) [g_(p n_i+n_(i-1))-g_(n_i)g_(n_(i-1))]
                  ∏_(j≠i,i-1) g_(n_j)                  (mod p²).    (3)
```

Proof: For any integer r with 0≤r<p, (rP) intersects p Z^d only at 0. Indeed if p v∈rP, then v∈(r/p)P is in the interior of P, since 0 is interior and r/p<1. Hence v=0. The identical argument gives (rP)∩p² Z^d={0} for r<p². Consequently CT splits from the higher-digit factors whenever the total exponent support of a lower block lies in rP with r less than the next p-power scale.

Put R(x)=(Λ(x)^p-Λ(x^p))/p, an integer Laurent polynomial supported in pP. For i≥1, the freshman's dream and binomial expansion give

```
Λ(x)^(p^i) ≡ Λ(x^(p^(i-1)))^p
 = Λ(x^(p^i)) + p R(x^(p^(i-1)))       (mod p²).
```

For the first congruence, Λ(x)^(p^(i-1)) ≡ Λ(x^(p^(i-1))) mod p and raising two congruent elements to their p-th powers improves the modulus to p². Expand the product of the digit factors to first order in p. The zero-correction term has constant term ∏g_(n_i) by splitting digit by digit. A correction at i has support at scale p^(i-1) contained in (n_(i-1)+p n_i)P, which is strictly smaller than p² P. It therefore splits from all other digits; the paired contribution is exactly g_(p n_i+n_(i-1))-g_(n_i)g_(n_(i-1)) modulo p² by applying the same expansion to that two-digit number. Terms with two corrections are multiples of p². This proves (3), including n_i=0 (no correction).

In particular, for N=p^k and 0≤r<N, write r=d p^(k-1)+s with 0≤d<p and 0≤s<p^(k-1), and write s in digits s_i. Because the top digit of N+r is 1 and g_1=0, every term in (3) except the correction joining that digit to d vanishes. Thus

```
g_(N+r) ≡ g_(p+d) ∏_(i<k-1) g_(s_i)   (mod p²).        (4)
```

All these coefficients are zero modulo p.

## 3. Nonunit prime-size determinant

The ordinary Lucas part of (3) shows that the largest n<N with g_n nonzero mod p is d_p E, by choosing every digit d_p. Equation (4) shows g_n≡0 for N≤n<2N. Hence every row of the N×N centered Hankel matrix with index i>d_p E is entirely zero mod p. Factoring p from those rows proves (2). If d_p<p-1, H_p is zero mod p, and for k≥2 both sides of (1) are multiples of p^E, where E≥p+1≥3. This proves (1) in this case, and also covers p=2 since g_1=0.

## 4. Unit prime-size determinant

Now d_p=p-1, so p is odd. For L=p or N, reverse the L columns of the centered Hankel matrix. Its diagonal is g_(L-1), a unit, and its strict lower triangular part has entries divisible by p. Define

```
A_L(u)=Σ_(j=0)^(L-1) g_(L-1-j) u^j,
T_L(u)=Σ_(j=1)^L g_(L-1+j) u^(-j),
θ=u d/du.
```

The extra term j=L in T_L is harmless in the trace below. Upper triangular Toeplitz inversion and the first-order determinant expansion give

```
H_L ≡ ε_L g_(L-1)^L (1+C_L)  (mod p²),
ε_L=(-1)^(L(L-1)/2),
C_L=Σ_(j=1)^(L-1) (L-j)g_(L-1+j)[u^j]A_L^(-1)
   ≡ CT_u ((T_L/A_L)(θA_L/A_L)) (mod p²).              (5)
```

Indeed if U is the upper triangular part and V the strict lower triangular part, det(U+V)=det U det(I+U^(-1)V), with det(I+U^(-1)V)≡1+tr(U^(-1)V) mod p². The inverse entries are coefficients of 1/A_L. Since p|L, the trace weight L-j can be replaced by -j; the identity -θ(1/A_L)=θA_L/A_L² gives (5). The term j=L contributes zero mod p² because its derivative multiplier is divisible by p and g_(2L-1) is divisible by p.

Set M=p^(k-1). The ordinary Lucas formula and (4) yield

```
A_N(u) ≡ ∏_(i=0)^(k-1) A_p(u^(p^i))                (mod p),
T_N(u) ≡ T_p(u^M) ∏_(i=0)^(k-2) A_p(u^(p^i))       (mod p²).
```

For the second identity, the exponent on the contribution with r=dM+s is -(d+1)M+(M-1-s)=-1-dM-s, precisely the exponent of g_(N+r) in T_N. The factor T_p is divisible by p, so all other factors need only be known mod p. Hence

```
T_N/A_N ≡ T_p(u^M)/A_p(u^M)  (mod p²),
θA_N/A_N ≡ θA_p/A_p           (mod p).
```

The last formula follows from differentiating the product: all derivative multipliers p^i for i≥1 vanish mod p.

For any polynomial A over F_p with unit constant term, write A(u)=A(0) ∏_j(1-α_j u) over an algebraic closure, repeated roots counted with multiplicity. If θA/A=Σ_(n≥1) l_n u^n, then l_n=-Σ α_j^n and l_(np^b)=l_n^(p^b)=l_n because l_n∈F_p. Thus the log derivative is invariant under coefficient decimation by any p-power. Apply this to the CT in (5), dividing the p-divisible factor T_p by p before reduction. It gives

```
C_N ≡ CT ((T_p(u^M)/A_p(u^M))(θA_p(u)/A_p(u)))
    ≡ CT ((T_p(u)/A_p(u))(θA_p(u)/A_p(u))) = C_p (mod p²).
```

Finally Lucas gives g_(N-1)≡g_(p-1)^k mod p. Raising to N=p^k kills the difference mod p². Since E≡k mod p-1 and N≡p mod p(p-1), Euler's theorem implies g_(N-1)^N≡g_(p-1)^(pE) mod p². Also ε_N=ε_p^E because N and p are odd and N-1=(p-1)E. As E≡1 mod p and C_p≡0 mod p, (1+C_p)^E≡1+C_p mod p². Substitute in (5) to obtain (1). QED.

## 5. Application to Domb numbers

D_n=CT(((1+x+y+z)(1+x^(-1)+y^(-1)+z^(-1)))^n). To see this, expand both factors by the multinomial theorem. Constant terms match the four exponents, giving the sum of squared multinomials; grouping the four variables into two pairs and applying Vandermonde yields the Domb formula. The Newton polytope is contained in [-1,1]^3; it contains the ± coordinate unit vectors, so 0 is interior and is the only interior lattice point. The centered constant term polynomial subtracts 4.

For p>3 the Rogers-centered formula in [the previous proof](centered-moments-agent136.md) shows that d_p=3 floor((p-1)/3): the top coefficient of the surviving polynomial is 4^m c_m, a unit, where m=floor((p-1)/3). For p≡2 mod 3, d_p=p-2, so (2) gives v_p(H_(p^k))≥E; at k=1 the separate exceptional-permutation argument improves this to 2. For p≡1 mod 3, equation (1) gives a genuine propagation of the outstanding prime-size congruence to every prime-power size. If the remaining split-prime scalar identity is proved, then

```
H_(p^k) ≡ ((-1)^((p-1)/2) (4x²-2p))^E  (mod p²).
```

This last evaluation is conditional, but the propagation theorem is unconditional.

The analogous modulus-p³ propagation is false in general even for Domb numbers: p=7,k=2 gives H_7≡341 and H_49≡207 modulo 343, whereas 341^8≡256. The result is a modulus-p² theorem.

## 6. Reproduction and scope

The exact checker [prime_power_hankel136.py](../sims/prime_power_hankel136.py) uses literal Laurent convolution modulo p², direct unit-pivot determinants, and independent Rogers-centered Domb moments. The [Lean scalar checks](../sims/PrimePower136.lean) prove the first-order product expansion on arbitrary integer lists and supporting scalar identities with the standard logical axioms only. They are not a full formalization of Laurent-polynomial geometry or determinants.

The mathematical proof above is independent of the finite tests. Preliminary targeted searches on 2026-12-13 did not find the precise general determinant-propagation theorem; novelty/priority and independent proof review remain pending. The theorem does not resolve Sun's original split-prime case and is not an additional solved-original count.
