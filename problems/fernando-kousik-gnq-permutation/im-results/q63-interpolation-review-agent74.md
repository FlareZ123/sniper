# Complete interpolation of Fernando–Kousik Q6.1 and Q6.3; independent review B of Q6.3

**Agent 74, 2026-12-11.** Complete new companion theorem; independent **mathematical and source-statement ACCEPT** of Agent96's exact Q6.3 manuscript blob `9b6916207f46935a3f8bfcdf37071f168f233ef6` ([proof](q63-complete-agent96.md)). Neither A96 nor A98 is this reviewer. **External priority HOLD for both originals**: the tracker still flags them as worked on elsewhere, and the underlying work is not available. No verified-original increment. The new interpolation is a companion, not a separately posed original. Credit A98 for the common half-trace and norm-one reduction, A96 for the complete original Q6.3 proof, and A30 for the uniform h=3+6q moment and first nonauthor ACCEPT.

## Theorem

Let q=2^k>2, e=2m>0, F=F_(q^e). For n1=(q-1)+(q-1)q^m+q^(2m), n3=1+(q-1)q^m+(q-1)q^(2m), let G1=g_(n1,q), G3=g_(n3,q) be the polynomials from Fernando–Kousik Q6.1 and Q6.3, respectively. For lambda in F_q put G_lambda=(1+lambda)G1+lambda G3. Then G_lambda permutes F if and only if either

* q=4, m even, lambda in {0,1}; or
* q>=8, m=2, k not congruent to 3 modulo 4, lambda=0.

Moreover, for q=4 and m even, each of the other two coefficients has exactly 5/8 of F in its image: every image point of nonzero induced trace has exactly two preimages, and every zero-trace point has one. This classifies the entire F_q-linear span up to nonzero output scaling: when the two coefficients sum to zero, their combination vanishes at all inputs of zero absolute q-trace and is not a permutation.

## 1. Literal source and half-trace quotient

Source checked directly 2026-12-11: [arXiv:2606.01037v1, §6](https://arxiv.org/html/2606.01037v1#S6), N. Fernando and B. Kousik, 31 May 2026. Their defining identity is sum_(a in F_q)(X+a)^n=g_(n,q)(X^q-X); write S_j(x)=sum_(i=0)^(j-1)x^(q^i). Their Q6.1 and Q6.3 exponents are exactly n1,n3 above. The displayed source forms are
G1=x+S_m(x)^(q^m)+S_(2m)(x) S_m(x)^(q-1),
G3=S_(m+1)(x)^(q^m)+S_(2m)(x)+S_(2m)(x)(S_m(x)^(q^m))^(q-1).

For completeness, in characteristic two the general identity in the rational function field, with D=V^q+V, E=W^q+W, is
sum_(a in F_q)(U+a)(V+a)^(q-1)(W+a)^(q-1)
= U+W+D+(U+V)(V+W)^(q-1).
Indeed each power factor is 1+D/(V+a) or 1+E/(W+a). The constant sum vanishes since q>2. The two single-factor sums are U+V and U+W using the logarithmic derivative of T^q+T. Partial fractions give the double-factor sum ((U+V)E+(U+W)D)/(V+W). Using D+E=(V+W)^q+(V+W) gives the identity. Substituting (U,V,W)=(X^(q^(2m)),X,X^(q^m)) proves the G1 formula. Substituting (X,X^(q^m),X^(q^(2m))) proves the G3 formula after the same identity D+E=(V+W)^q+(V+W). All substitutions use x=X^q+X, and substitution of this nonconstant polynomial is injective. The rational denominators are nonzero indeterminates and are cleared, not specialized to exceptional field elements.

Let Q=q^m, K=F_Q, S=S_m, y=S(x), c=y^Q+y in F_q. Since S(x)^q+S(x)=x^Q+x, the kernel of S is the trace-zero subspace of K. Hence im(S) is precisely Y={y:y^Q+y in F_q}: both have qQ elements. On F the formulas become
G_i(x)=x+h_i(y),
h1=y+c+c y^(q-1), h3=y+c(y+c)^(q-1).
In particular h_lambda=(1+lambda)h1+lambda h3. On every S-fibre G_lambda is a translation bijectively onto the S-fibre indexed by M_lambda(y)=y+S(h_lambda(y)). Thus G_lambda permutes iff M_lambda permutes Y, and the multiplicity of each image point of G_lambda equals the multiplicity of its S-label under M_lambda. This also proves the statement about combinations with coefficient sum zero. If m odd, 0 and 1 collide since S(1)=1 and c=0. Henceforth m even. On the zero-label branch M_lambda(y)=y+Tr_(K/F_q)y, an involution; a nonzero-label input whose output has label zero is fatal.

## 2. Common obstruction for q>=8 and even m>=4

Normalize nonzero-label inputs to cP with P^Q+P=1. Put z=P^2+P in K and u=P^q+P=sum_(i=0)^(k-1)z^(2^i). The Artin–Schreier criterion gives a two-to-one map from this trace-one coset onto {z in K:Tr_(K/F_2)z=1}: the two roots P,P+1 of T^2+T+z lie outside K exactly when the absolute trace is one. Nonzero denominators give
P^(q-1)+(P+1)^(q-1)=u/z.
The relative trace of both h_i(cP), hence of h_lambda(cP), is c(1+u/z). Telescoping S gives
M_lambda(cP)^q+M_lambda(cP)=cR(z),
R(z)=1+u+u/z=sum_(j=1)^(k-1)z^(2^j)+sum_(j=2)^(k-1)z^(2^j-1).
The output label is c Tr_(K/F_q)R(z). By additive-character orthogonality the number N of z with absolute trace one and Tr_(K/F_q)R(z)=0 satisfies
2qN=sum_(alpha in F_q,beta in F_2)(-1)^beta sum_(z in K)(-1)^Tr_(K/F_2)(alpha R(z)+beta z).
The term alpha=beta=0 is Q, and alpha=0,beta=1 contributes zero. If alpha nonzero, reduce every even-power monomial inside the absolute trace to a linear term by inverse Frobenius on the coefficient. The resulting polynomial has highest degree q/2-1, odd, with nonzero coefficient alpha. The ordinary Weil bound for a nontrivial additive character of a polynomial of degree prime to the characteristic applies (Lidl–Niederreiter, *Finite Fields*, additive character-sum theorem); the odd top degree excludes an Artin–Schreier exceptional polynomial. Thus each inner sum has absolute value at most (q/2-2)sqrt(Q), and
2qN>=Q-(q-1)(q-4)sqrt(Q)>0,
since sqrt(Q)>=q^2>(q-1)(q-4). The witness z lifts to a nonzero input label with zero output label. This excludes every coefficient, not just the two originals.

## 3. q=4: complete coefficient and image-size classification

For P^Q+P=1, put z=P^2+P and s=S(z), J3(P)=P+S(zP), J1(P)=J3(P)+s. Then M_lambda(cP)=c[J3(P)+(1+lambda)s] by expansion of the cubes and S(1)=0. Telescoping shows
s^2+s=1,
J3(P)^4+J3(P)=z^2,
J3(P)^Q+J3(P)=s^2,
J3(P+1)+J3(P)=s^2.
For example S(z)^2+S(z)=S(P^4+P)=P^Q+P=1; S(zP)^4+S(zP)=z(P^Q+P)=z; the last two equal 1+s=s^2. The added constant (1+lambda)s belongs to F_4 and depends only on z, so these fourth differences, output trace and pair differences are unchanged. In a fixed input label c, equality of outputs forces equal z, and the two lifts P,P+1 are distinguished by a nonzero pair difference.

For distinct labels with equal outputs, rescale by the common output trace (nonzero), obtaining trace one. Necessarily c_i=s_i, since c_i s_i^2=1, so c1=a, c2=a^2 with a^2+a=1. Equality of fourth differences forces z2=a z1. Put
E=aP1+a^2 P2, D0=P1+P2, H=a z1 P1+a^2 z2 P2.
Direct expansion gives E^2+E=D0, E^Q+E=1, E^4+E=a^2 z1, H=(E^4+E)E^2=E^6+E^3. Consequently H^2+H=(E^3)^4+E^3, and the difference V3=E+S(H) has
V3^2+V3=D0+(E+1)^3+E^3=1.
The actual difference for lambda is V3+(1+lambda)(c1 s1+c2 s2)=V3+1+lambda. Thus for lambda=0 or 1 it cannot be zero. This proves the positive cases.

For lambda in F_4 minus {0,1}, every normalized input of label a can be paired with exactly one input of label a^2: take z2=a z1, with S(z2)=a^2, so the absolute trace of z2 is one; take either lift P2. The two lifts change V3 by c2 s2^2=1, hence give precisely the two roots of T^2+T=1. Exactly one makes V3+1+lambda=0. The reverse pairing is unique by within-label injectivity. This holds for each nonzero output trace (rescaling), and there are no other possible colliding labels. The 3Q nonzero-label inputs therefore contribute 3Q/2 image points, each with multiplicity two, while the Q zero-label inputs contribute Q with multiplicity one. The total image fraction is (5Q/2)/(4Q)=5/8, also for the full input map by the fibre criterion.

## 4. m=2, q>=8: norm-one group

Here Q=q^2, put p=P, r=p^q, so p^Q=p+1 and r^Q=r+1. All p,r,p+1,r+1 are nonzero. Expanding S_2 gives
B1=r+r/p+(p+1)/r,
B3=r+(r+1)/(p+1)+p/(r+1).
The common trace factor and B1 numerator are
t=B1+B1^Q=B3+B3^Q=(p+r^2)(p^2+r+1)/(pr(p+1)(r+1)),
B1=(p+r^2)(p+1)/(pr), B3=B1+t+1.
These are rational identities after multiplication by the displayed nonzero denominators.

Parametrize p=x/(x+1), with x in the cyclic norm-one group G of order M=Q+1 excluding 1. Its Frobenius conjugate is y=x^q, and y^q=x^-1. Multiplication by denominators gives
J=y(x+1)(y+1), D=(1+x^2y)(1+x^-1 y^2),
tJ=D, B1 J=1+x^-1 y^2.
The two factors of D vanish simultaneously (their exponents alpha=q+2, beta=2q-1 satisfy beta=q alpha modulo M). Since gcd(q+2,q^2+1)=gcd(q+2,5), a nonidentity zero occurs exactly when k=3 mod 4, giving a collision for all lambda. Otherwise t is nowhere zero. Because the actual output trace of c p is c t(p), the nonzero-label map is injective iff the normalized trace-one map P_lambda=[B1+lambda(t+1)]/t is injective: one can realize any common nonzero output trace by scaling c. Translation by lambda preserves the trace-one coset, so equivalently test W_lambda=P_lambda+lambda. The preceding identities give
W_lambda=A/D, W_lambda^q=B/D,
A=1+x^-1 y^2+lambda J, B=1+x^2 y+lambda J.
The second identity follows by substituting (y,x^-1) and multiplying numerator and denominator by x^2y (lambda^q=lambda). For lambda=0, W_0=1/(1+x^2 y), whose norm-one coordinate W_0/(W_0+1)=x^(-alpha) is a permutation of G minus {1} because alpha is a unit. Thus lambda=0 is sufficient.

## 5. One exact mixed moment excludes every other coefficient

In the non-order-five cases q>=16, take h=3+6q, so 0<h<Q-1. Every permutation of a trace-one affine K-coset has zero h-th moment: expand (p0+z)^h and sum over K, using the geometric sums for 1<=j<Q-1 and Q=0 for the constant term. We prove exactly
sum_(p^Q+p=1) W_lambda(p)^h =
lambda, if q=1 mod 5;
lambda^2(1+lambda+lambda^2+lambda^3+lambda^4), if q=2 mod 5;
lambda^4, if q=4 mod 5.
For nonzero lambda in F_q these values are nonzero: in the middle case a zero of the parenthesis would have order 5, but 5 does not divide q-1. The computation below is an all-parameter parity formula, with a small finite certificate, not an extrapolation from experiments.

### 5.1 Inverse-power coefficients on the cyclic group

For s>=1 define c_s(j)=binomial(j+s-1,s) mod 2 for 1<=j<=Q and c_s(0)=0. Here s=9, and by Lucas c_9(j)=1 iff j mod16 belongs to {1,3,5,7}, also at the endpoints. Write I_s(X)=sum_(j=0)^Q c_s(j) X^j, I_0(X)=sum_(j=1)^Q X^j. Pascal's rule gives (1+X)I_s=I_(s-1) modulo X^(Q+1)-1 for 1<=s<=9: c_s(Q)=0 because Q is a power of two greater than s+1. The constant term and j=1 endpoints agree with I_0. Also I_s(1)=binomial(Q+s,s+1)=0 mod2 by the hockey-stick identity and Lucas; I_0(1)=Q=0. Thus I_s(w)=(1+w)^(-s) for w in G minus {1}, and I_s(1)=0.

Let C be the characteristic-two Laurent support of A^3 B^6 in (x,y,lambda), i.e. triples (u,v,j) with odd coefficient of x^u y^v lambda^j. Then the desired moment is
sum_(x in G) sum_((u,v,j) in C) lambda^j x^(u+vq) I_9(x^alpha) I_9(x^beta).
The added x=1 term vanishes. Summing a monomial over G retains exactly exponents divisible by M, with value 1 (M odd). For each (u,v,j), put t0=-(u+v q) alpha^(-1) mod M, in [0,Q]. Its contribution to coefficient j is
H_s(t0)=sum_(l=0)^Q c_s(l)c_s((t0-q l) mod M) mod2.
This expression also proves the formula for negative Laurent exponents, since x is nonzero.

### 5.2 Exact two-digit collapse

For s=9 (also for A96's s=6,8), c_s is q-periodic with c_s(0)=0 and even weight per q consecutive integers; q is divisible by 16. Write t0=Tq+U with 0<=U<q, 0<=T<=q, T=q only if U=0. Discard l=Q, whose weight is zero. Write l=A0 q+B0 with 0<=A0,B0<q. Modulo M the raw representative t0-q l is q(T-B0)+U+A0, and c_s(l)=c_s(B0); B0=0 contributes zero. For 1<=B0<=T the raw value lies in [0,Q], so the sum over A0 has even parity. For B0>=T+2 the raw value is negative and greater than -M; adding M shifts the bit argument by one modulo q, still even. Only B0=T+1 can cross the boundary. Its raw value is -q+U+A0, negative for A0<q-U. The correction to the unshifted even sum is the telescoping sum
sum_(A0=0)^(q-U-1)[c_s(U+A0)+c_s(U+A0+1)]=c_s(U)+c_s(q)=c_s(U).
Consequently H_s(t0)=c_s(T+1)c_s(U), including T=q-1 or q, when B0 is absent and the indicated product is zero. This is an exact algebraic simplification of the cyclic coefficient calculation.

### 5.3 Uniform digits and certificate

The six monomials of A and B have triples
A: (0,0,0),(-1,2,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1);
B: (0,0,0),(2,1,0),(1,2,1),(1,1,1),(0,2,1),(0,1,1).
Multiply three A and six B supports, toggling each occurrence of an exponent triple. There are exactly 420 triples in C; d=u-2v lies in [-39,0], v in [0,18], and j in [0,9]. These bounds are also checked in Lean. Terms with u=v=0 contribute zero because t0=0. For every other term, when q>=256, select ell in {1,2,3,4,5} such that d+ell(q+2) is divisible by 5. Let n=(d+ell(q+2))/5. Then
t0=n(q-2)+ell-v,
because (q+2)t0+u+vq=n(Q+1), and the digits below put t0 in [0,Q].
Let delta=-1 for ell<=2; -2 for ell=3,4; for ell=5 take -2 if 1-2d/5-v>=0 and -3 otherwise. This is exactly floor((-2n+ell-v)/q): the expression is -(2ell/5)q+(ell-2d)/5-v, the bounded correction has absolute value <=18, and q/5>18. At ell=5, d is divisible by 5 and the integer correction decides the sign at -2q. Set T=n+delta, U=-2n+ell-v-delta q. Then 0<=T<=q, 0<=U<q, and T=q only when U=0. To check the upper endpoint, ell<5 implies T<q, and ell=5 with d<0 gives n<=q+1. If ell=5,d=0, then n=q+2 and v>=1 (excluded u=v=0). For v=1 the digits are T=q,U=0; for v>1 they have T=q-1. The lower bounds follow from n>=43 and the floor formula. These bounds and the representative identity have general kernel proofs.

Because q is divisible by 16, n is congruent modulo 16 to n0=13(d+2ell). The hit is therefore
c_9(n0+delta+1)c_9(-2n0+ell-v).
It depends only on the exponent triple and q mod5. Counting the hits by lambda degree j=0,...,9 gives these exact integer vectors (coefficient parity is their reduction modulo 2):

| q mod5 | hit counts, in increasing degree | first q |
|---|---|---:|
| 1 | 0,11,2,0,2,0,2,8,2,0 | 16 |
| 2 | 0,0,5,3,3,3,3,4,0,4 | 32 |
| 4 | 0,0,2,6,5,4,4,6,0,0 | 64 |

For each row, direct use of the two-digit formula at its first q gives the same vector, with alpha inverse 100 modulo257, 814 modulo1025, and 807 modulo4097, respectively. The next q in each residue row is at least 256; the preceding stable formula proves every subsequent q, not merely those tested. The displayed moments follow, and the theorem is complete.

## 6. Independent review of pinned A96 manuscript

I checked the exact primary statement, including literal defining-sum identity (section 1), fibre equivalence, odd-half-degree collision, common character-sum cutoff and its assumptions (section 2), and every identity in the q=4 argument (section 3). The m=2 factors and normalization are established in section 4, and A96's L=(x^2 y+xy^3+y+xy+y^2+xy^2) is the numerator of P_1=W_1+1, namely A+D. The q-conjugate numerator is x^2 y L(y,x^-1). The order-five obstruction is exact, with no excluded denominator zeros. A96's original s=6 and s=8 weights are respectively residues {1,2} mod8 and {1,...,8} mod16, so the exact collapse in sections 5.1–5.2 applies unchanged. For its Laurent supports, d in [-40,0], v in [6,24], the same ell/delta computation works: the correction has absolute value <24, and n+delta<q even at ell=5,d=0 since v>=6. All three first q checks and all three stable hit counts 3,23,25 were independently reproduced by sparse polynomial multiplication and the direct cyclic l-sum. Each corresponding exponent a+bq is positive and below Q-1. Thus the original exact proof is valid independently of my new companion argument; **mathematical and statement ACCEPT**, completing the second distinct nonauthor mathematical review with A30. The q=4,e=4 positive example (n=817) in source Table 1 also agrees. The priority gate remains separate: on 2026-12-11 the external tracker [settled list](https://isitsolved.com/posed?status=settled) still reports work elsewhere, and its underlying proof was not retrieved. Do not increment the verified-original count.

## 7. Exact reproduction and formal boundaries

* [Lean](../formal/FK63Interpolation74.lean) blob `35f5d2312bff295fe58d73c805f9c36ba79df1ce`. Local Lean 4.36.0-rc2 with --error=hasSorry passed all 24 printed declarations, ordinary kernel decide, standard axioms only (propext, Classical.choice, Quot.sound as applicable; finite support counts use propext only). Key checks include the rational bridge, translated interpolation numerator, q-conjugate numerator, cyclotomic exclusion, q=4 cross-label condition, all-q digit bounds and congruences, all six exact hit vectors. For the finite support, encode x^(u+3)y^v lambda^j at bit (u+3)+32v+1024j. Each A multiplication shifts u by +1, B shifts by 0. Throughout u+shift in [0,18], v in [0,18], j in [0,9], so integer shifts and XOR implement multiplication without aliasing. Neither the finite-field/cardinality bridges, Weil bound, cyclic summation and Lucas argument nor the full theorem is claimed kernel-formalized.
* [Python](../sims/FK63Interpolation74.py) blob `e18ea072628d3d99554492808ae1bad81f51fea3`. Run with --fields. Independent sparse-set multiplication and direct cyclic coefficient sums agree with both finite and stable vectors; independent replay of A96's three coefficients PASS. The field code finds irreducible binary polynomials by Frobenius/gcd tests and primitive elements by prime-factor tests. Direct full-field q=4, e=2,4,6,8 for all four coefficients produced image sizes [13,13,7,7], [256,256,160,160], [3328,3328,1792,1792], [65536,65536,40960,40960]. For q=8,e=4, four zero output traces; for q=16,32,64 every base-field coefficient was checked on every normalized input (256,1024,4096 inputs respectively), agreeing with exact moments and the permutation classification. These are supplementary exact finite checks, not the general proof.
