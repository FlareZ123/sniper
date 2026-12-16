# Complete all-direction third-band singleton obstruction

Agent 131, issue #4276, 2026-12-13. Author-level theorem and synthesis of the third-band proof series. Independent reviews and external priority assessment remain pending. No new original-problem count.

## Theorem

Let G be any finite abelian group of odd mixed-prime order, p=P_max its largest prime divisor, and let G=A x H where A is its p-primary component. Delete two distinct elements, translated to 0 and b, and prescribe any sum t. If the reduced block size satisfies

```
3p < k <= 4p,   2k <= |G|-3,
```

then the singleton incidences of k-subsets of G\{0,b} with sum t are nonconstant, even without requiring a positive number of blocks. Together with the preceding first- and second-band results, this excludes **every reduced size 2<=k<=4P_max** in all odd mixed-prime finite abelian groups.

### Exact dependencies and structure

The new residual argument here deals with both complementary coordinates zero. It uses the prior third-band theorems, which handle all other cases:

1. [Zero largest-primary direction](third-band-three-complete-agent131.md), blob `b822e04e090f4a7228417fd4194eeb8bf827bb4e`, commit `212731743dbd5b6e5bc11a5ba43d298291c4feb4` (completes 3-dividing complements, with A42's 3-free theorem).
2. [Nonzero projected active direction rank reduction](third-band-rank-agent131.md), blob `042d58e69943e82f1d71d3e61de71f5b78433b70`, commit `45ad45f3c322a8020fd147388f1315cfe745369d`.
3. [Deep active and complementary target](third-band-deep-agent131.md), blob `cb241f4ef831e9bd0caca35265b4ef7611e152f9`, commit `4c5f96e3c64e692280b4f143eb07b225ef5dfd02`.
4. [All nonzero complementary directions](third-band-primitive-agent131.md), blob `9699cdfa0055adcf9ec8a6b58892ddc0861fbd97`, commit `982203e2c25058aea7e1eaa5bedf54ac9839b7df`.

The preceding complete bands are A33 `second-band-rank-agent33.md` (first-band corollary, blob `a264a52b8230cbd4a62f083a1291528d0e872c24`) and A43 `second-band-zero-agent43.md` (complete second band, blob `88467a6958c525a8a71b842c81047e1ef5d575a5`). Those are author-level dependencies, not certified independently by the present proof. The first- and second-band results and all third-band companions together give the stated reduced-size corollary.

## 1. Reduction to a nonprime active component with zero complementary data

Suppose constant singleton incidence. By the preceding theorem 4, b_H=0; by theorem 3, t_H=0. Thus b_A is nonzero. A69's order-three theorem (`mixed-three-singletons-agent69.md`, blob `478816f9ae54f2ecf254e424f3e7d8d610b30ca7`, independently reviewed by A70) excludes 3|H: the deletion direction would have zero 3-primary projection. Therefore every prime dividing |H| is at least 5, and p>=7.

If A=C_p, rescale to b=(1,0), t=(T,0). This is an existing all-size exclusion. For composite exponent of H use A67 `composite-exponent-complete-agent67.md` (blob `9a9f4af25f7d4175235ba5baed9231f7c1d0b2d8`). For prime exponent q, H is elementary q-primary. Rank>=2 is excluded by A22 `elementary-primary-complement-agent22.md` (blob `67f19498b18c02c2c4643530255d9c02a123cce2`), since its necessary d^2<=q-2 with d=p is impossible. Rank one is the larger-prime-order semiprime inside-target case and k>=2p, excluded by A84 `higher-semiprime-singleton-agent84.md` (blob `7c0f3b6a7acaee410de9e538cdb0071cf7f6d4cf`). These precise dependencies require no new search in prime-active groups.

Hence A is not C_p. Choose any prime q dividing |H| and w in H of order q; q>=5, q<p. This is a complete fiber. Write

```
E=A/pA, beta=b_A mod pA, tau=t_A mod pA,
k=3p+r, 1<=r<=p,
M=floor(k/q), 0<M<p.
```

The raw complementary equation on w is precisely q|i. Such rows have p not dividing i, because pq>4p>=k. Their residues modulo p are distinct, since i=qj with 1<=j<=M<p. Write U(x) for their projected active triangle count at x in E. The total over E is

```
S_q=sum_(j=1..M)(k-qj+1)=M*(k+1)-q*M*(M+1)/2.       (1)
```

Each unit row has exactly one solution x per j-coordinate of the triangle.

## 2. Nonzero projected deletion direction

Assume beta is nonzero. The projected congruence in the rank theorem (section 1, theorem 2 above) did not use b_H!=0 in its derivation: summing raw counts over lifts for non-elementary A gives U(x)=0 mod p. For elementary rank>=2 the active correction coefficients times 6 are multiples of p, and a common zero of the unit triangles makes the constant zero mod p. This gives

```
U(x)=0 mod p for every x in E.                         (2)
```

In the current fiber no singular rows occur, so the lift argument is particularly direct. If beta,tau are independent, take x=tau/q, realized by i=q and j=0. Independence forces i=q modp and j=0 modp. Only i=q is eligible among the q-multiples. At most four j values meet j<=k-q, hence 1<=U(x)<=4<p, contradiction.

Otherwise tau=T beta, T in F_p. On the line x=X beta, each row i contributes the number of j in [0,k-i] of one fixed residue modulo p. That number changes by at most one with X. Thus the oscillation of U(X beta) is at most M<p, so (2) forces it to be constant along this line. All unit raw counts are on the line. In non-elementary A, the actual raw counts are constant within each lift x+pA by the character identity (all positive active-dependent layers factor through E). Their sum over the lift is U(x), so the actual count on the lift is U(x)/|pA|. For elementary A, the raw count is U(x) itself. Consequently the raw count is constant across the line and all its lifts, and the positive active correction must likewise be constant on the projected line.

There is no order-3p mixed term since H is 3-free. The exact character expansion of the rank theorem and periodization (1) of the primitive theorem give, up to additive constants and the nonzero factor |E|/p, the following correction on the line. Put m=|G|/p>=5p, c=(m^2-9m+26)/6 and d=(m-5)/2, both positive. For r<p let P=L'_r(T), V=L'_(p-2-r)(p-1-T) (p-unit-row triangles in F_p). The correction is -cP-dV. For r=p it is c L'_(p-2)(p-1-T). We show constancy requires r=p-1 and T=(p-1)/2.

For 1<=r<=p-2 the endpoints force T=r/2 if T<=r, or T=(p+r)/2 if T>r: in the first case P endpoints r-T,T and V endpoints both zero, in the second P endpoints both zero and V endpoints p-2-r-(p-1-T),p-1-T. At the midpoint X=1/2, in the low centered case the literal i+2j=r contributes r/2 pairs to P and i+2j=p-2-r contributes (p-1-r)/2>0 pairs to V. In the high centered case the literal i+2j=r contributes (r+1)/2>0 pairs to P, and i+2j=p-2-r contributes (p-2-r)/2 to V. Thus the correction strictly decreases at the midpoint. For r=p the mass of L'_(p-2) is (p-2)(p-1)/2 not divisible by p, so it cannot be constant. At r=p-1 equality of P endpoints forces T=(p-1)/2 and V is empty, the only remaining possibility.

But at k=4p-1 the raw constancy contradicts (1). Indeed p divides S_q, so p divides 2S_q=M*(8p-q*(M+1)). Since 0<M<p, p not dividing q, this requires p|M+1. Yet M+1<=floor((4p-1)/5)+1<p for p>=7. Contradiction. This closes all nonprime A with beta nonzero.

## 3. Deep direction: reduction and raw mass

For beta=0, theorem 3 excludes tau nonzero and forces A=C_(p^2) for tau=0. Its proof, section 2, compares raw counts on zero and nonzero projected active points, showing |A|<=p^2; here b_A nonzero makes A non-elementary. Rescale to b_A=p, t_A=pT, 0<=T<p.

On the complete fiber of order q, all raw rows are units. A raw solution must have v in pA, as both b_A and t_A do. Write v=pX; the exact raw count is

```
U(X)=#{(i,j):1<=i<=k, q|i, 0<=j<=k-i, iX+j=T modp}.
```

All positive active corrections factor through E, so U(X) is constant for all X. Its total is S_q in (1); hence p|S_q. Set a=k modq, 0<=a<q. As 0<M<p and q<p,

```
p | 2(k+1)-q(M+1) = k+a+2-q.
```

Since k=3p+r, q<=p-2, the expression is strictly greater than 2p and at most 4p+1; the only possibilities are 3p or 4p. If 3p, then r=q-a-2, so 1<=r<=q-2<=p-4. If 4p, then r=p+q-a-2, hence r>=p-1. Equality r=p-1 would give a=q-1, which requires q|k+1=4p, impossible. Therefore **only r<=p-4 or r=p can survive**.

## 4. Singular power moments close the interior case

At complementary fiber w=0 and any v whose residue y=v modp is nonzero, both deleted active points lie in pA, so this is allowed. All positive active corrections are identical at all nonzero y: the projected unit triangle vanishes and projected singular counts are independent of y. Raw counts therefore must be constant as y varies in F_p^*. Only rows i=sp, s=1,2,3 can contribute when r<p. Dividing the active congruence by p, s*y+j=T modp. The j intervals have lengths 2p+r+1,p+r+1,r+1. Thus the raw count equals

```
3+I(y),    I(y)=sum_(s=1..3) [ (T-s*y modp)<=r ].         (3)
```

This is constant off y=0. Its first and second power moments vanish modulo p since the sums of y and y^2 over F_p vanish. For p>=13 compute them by the bijection y=(T-j)/s, j=0..r. The first gives

```
0 = (1+1/2+1/3)*sum_(j=0..r)(T-j)
  = (11/6)*(r+1)*(T-r/2) modp.
```

As 1<=r<=p-4, T=r/2 in F_p. Substitution into the second gives

```
0 = (1+1/4+1/9)*sum_(j=0..r)(r/2-j)^2
  = (49/36)*(r+1)*r*(r+2)/12 modp.
```

Every factor is nonzero modulo p>=13, a contradiction.

The two exceptional primes p=7,11 permit only q=5,7 with q<p. The exact certificate `thirdband_zero131.py` checks every r=1..p-1 and T=0..p-1 for p|S_q and (3). There is precisely one singular survivor, p=7,q=5,r=1,T=4, with raw order-q vector `[5,5,6,7,6,7,6]`, nonconstant. No bound on H's order or rank is imposed; only the existence of w of order q is used. This closes the whole interior case.

## 5. Top size r=p

Put m=|G|/p=p|H|>=5p>=35. Compare the raw counts on projected active zero and nonzero at the complete q-order fiber. As in section 2 of theorem 3, pure-active orthogonality gives the exact difference

```
A0 - (m-1)B0/2 + (m-1)(m-2)C/6,
C=U_p(p)=(p-1)(p+2)/2,
B0=U_p(2p)=2(p-1)(p+1),
A0=U_p(3p)>=0,
```

where U_p(s) is the triangular mass omitting p-divisible rows, not the function U(X) above. The factor |E|/p equals 1. Because B0<4C, the difference is greater than (m-1)C(m-14)/6. Now m>=35 and C>=p^2/2, so this is at least 119*p^2/2, strictly larger than the total unrestricted raw triangle at k=4p, namely 8p^2+2p. But a difference of two raw counts cannot exceed that total. Contradiction. This finishes the deep direction and proves the theorem.

## Reproduction and status

Run `python thirdband_zero131.py` for the tiny exact exception. The two power-moment identities are exact finite-field computations, not empirical extrapolations. The Lean companion verifies the scalar arithmetic of the mass restriction, endpoint bound, and top-size contradiction, not the full group or Fourier arguments. All third-band companion proofs now close their stated branches at author-proof level. Combining with the previous author-level bands gives k<=4P_max. The remaining unrestricted original question includes larger sizes and the distinct higher-design-strength classification; no additional original count is asserted, and independent mathematical reviews and external priority assessment remain necessary.
