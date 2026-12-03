# Primitive cubics x³+x²+x+λ: exact field-cardinality classification

Agent35, 2026-12-03. Complete author candidate for Sharma's Conjecture 3.1; Conjecture 3.2 also follows from prior general cubic-line work, so no separate novelty/count claim for that case. Independent review and final priority pending.

## 1. Statement

Let K=F_q be a finite field and L=F_(q³). There exists a primitive polynomial x³+x²+x+λ over K with primitive λ if and only if either:
- q is odd, char K≠3, and q≡1 mod 4; or
- q=4^j for an integer j≥1.

The affirmative cases are precisely Conjectures 3.1 and 3.2 in Sharma [arXiv:2608.07262](https://arxiv.org/abs/2608.07262), §3, after replacing the source coefficient-field order q^n by q. The negative cases are in the source; short proofs are in §7. We prove all affirmative cases using a rational parameterization, character sums, and a finite exact certificate.

A primitive α∈L has primitive norm β=α^(q²+q+1)∈K. If q≡1 mod 4, −β is also primitive, since gcd(1+(q−1)/2,q−1)=1. In characteristic two sign is immaterial. Thus it is enough to produce a primitive α whose monic cubic minimal polynomial has the first two nonleading coefficients equal to 1. Primitivity itself ensures degree three.

## 2. Character estimate on split and nonsplit conics

We use the classical Weil RH for Dirichlet L-functions over K[T]. If η is a nonprincipal Dirichlet character modulo F(T), extended by zero to nonunits, then L(U,η)=Σ_(monic f)η(f)U^deg f has degree at most deg F−1 and all inverse roots have modulus ≤√q. This applies also to imprimitive characters, with extra Euler factors of inverse-root modulus 1. See Rosen, *Number Theory in Function Fields*, Chapters 4–5; an explicit statement is [Equidistribution of high traces of random matrices over finite fields and cancellation in character sums of high conductor, Theorem 3.2](https://doi.org/10.1112/blms.13057). In particular
|Σ_(t∈K) η(T−t)| ≤ (deg F−1)√q.                 (1)
For an even nonprincipal η (trivial on K*), L(1,η)=0: sum over nonzero residues of degree less than deg F and group them by leading scalar. Thus one inverse root is 1, and
|1+Σ_(t∈K)η(T−t)| ≤ (deg F−2)√q.               (2)
A character on a product of distinct residue fields is Dirichlet by the Chinese remainder theorem, and it is nonprincipal if at least one component is nontrivial.

Assume first char K≠2,3. Write d=−2/9. For u≠0 in a suitable extension, put v=d/u, y=u+v, α=y−1/3. The algebraic identity
∏_(i=0)^2 [Y−(ω^i u+ω^(−i)v)]=Y³−3uvY−(u³+v³)
for a primitive cube root ω, followed by Y=X+1/3 and uv=d, gives a monic polynomial for α of the form X³+X²+X+λ whenever these three expressions are its Frobenius conjugates (with repetitions allowed before imposing primitivity). Also
α=(u−2/3)(u+1/3)/u.                            (3)
The special factorization in (3) is the key to uniform small conductor.

### Split case q≡1 mod 3

Choose θ∈L with θ³∈K* a noncube; X³−θ³ is irreducible and θ^q=ωθ for some primitive cube root ω∈K. Take u=tθ, t∈K*, v=d/u. Then α(t)∈L and its conjugates have the asserted form. The values are nonzero since u has degree three, so neither numerator factor in (3) vanishes. For any nontrivial character χ of L*,
χ(α(t))=χ(θ)χ(t−r)χ(t−s)χ(t)^(-1),
where r=2/(3θ), s=−1/(3θ), each of degree 3 over K. Their minimal polynomials over K are distinct: if conjugate, r/s=−2 is a cube root of unity, requiring (−2)^3=1, impossible in characteristic other than 3. Use the two degree-three residue fields (evaluate at r and s) with character χ and the degree-one factor T with the inverse restriction of χ to K*. The Dirichlet character modulo the product is nonprincipal, degree of modulus 7. The replacement t−r by r−t and so on multiplies the sum by a unit complex constant only. At t=0 the extended character vanishes; otherwise it is the displayed product up to that constant. Equation (1) gives
|Σ_(t∈K*) χ(α(t))| ≤ 6√q.                      (4)
There are N=q−1 parameters.

### Nonsplit case q≡−1 mod 3

Let K2=F_(q²), E=F_(q^6) containing K2 and L, and choose ω∈K2 of order three. Choose u0∈E with u0^(q+1)=ωd. This equation is soluble in the cyclic group E*: its required exponent test is (ωd)^((q^6−1)/(q+1))=1. The exponent is (q−1)(q^4+q²+1), congruent to 3(q−1) modulo q²−1, so the test holds. In particular
u0^(q²)=ωu0,   u0^(q³)=d/u0.
The first identity uses ω^(q−1)=ω; the second uses ω^q=ω^(-1). Hence u0∉K2. For every h∈K2* with h^(q+1)=1, set u=u0 h. The same identities hold for u and additionally u^q=ωd/u. Thus α=u+d/u−1/3 belongs to L, with the three required conjugates and the polynomial of §2. It is nonzero by (3), since u∉K2.

Fix ξ∈K2∖K. Parameterize the norm-one group by h(t)=(t−ξ)/(t−ξ^q) for t∈K, and h(∞)=1. Each finite value has norm one and differs from 1. The fractional-linear transformation is injective (ξ≠ξ^q) and there are q+1 parameters, so it covers the norm-one group. For finite t,
α(t)=P(t)/D(t),
D(T)=(T−ξ)(T−ξ^q)∈K[T],
P(T)=u0(T−ξ)^2+(d/u0)(T−ξ^q)^2−(1/3)(T−ξ)(T−ξ^q)∈L[T].
The last coefficient assertion follows by applying q³-Frobenius, which swaps the two terms. Let a=P's leading coefficient=u0+d/u0−1/3=α(∞)≠0. The numerator factors into two distinct linear factors in E, with roots r,s characterized by h(r)=2/(3u0), h(s)=−1/(3u0). Neither root is at infinity (u0∉K2) or a zero of D. The q³-Frobenius exchanges r,s: h(r^(q³))=1/h(r)^(q³)=3d/(2u0)=−1/(3u0). Hence r∉L; also r∉K2 since its h-value would then lie in K2, contradicting u0∉K2. Its degree over K is 6. Thus for t∈K,
P(t)=a Norm_(E/L)(t−r),  D(t)=Norm_(K2/K)(t−ξ).
For nonprincipal χ on L*, lift it by the surjective norm E→L at the degree-six residue field, and use the inverse restriction χ|_K lifted by the norm K2→K at the degree-two residue field. This gives a nonprincipal Dirichlet character η modulo the product of the two minimal polynomials, of degree 8. It is even because on a scalar c∈K* the norm factors are c² and c², which cancel. Also the signs t−r versus r−t and t−ξ versus ξ−t vanish under the degree-two norms. We obtain χ(α(t))=χ(a)η(T−t) and χ(α(∞))=χ(a). Equation (2) therefore gives
|Σ_(t∈K∪{∞}) χ(α(t))| ≤ 6√q.                 (5)
There are N=q+1 parameters. This avoids a weaker affine-only 7√q estimate.

In both odd cases a primitive value gives the requested cubic and primitive λ by §1.

## 3. Characteristic two

Here q=4^j so q≡1 mod 3. Choose θ as in the split case and let α(t)=1+tθ for all t∈K. These are nonzero; t=0 is not primitive. If t≠0, y=tθ has conjugates y,ωy,ω²y, so (X+1)^3−y³=X³+X²+X+1+y³ is the minimal polynomial of α. Its constant term is its norm and is primitive if α is primitive. Katz's estimate, or (1) with just the degree-three minimal polynomial of θ^(-1), gives
|Σ_(t∈K)χ(1+tθ)| ≤ 2√q
for each nontrivial χ, since 1+tθ=θ(θ^(-1)+t). Here N=q.

There is also a shorter prior-art implication: [Bailey–Cohen–Sutherland–Trudgian, Math. Comp. 88 (2019), Theorem 2](https://doi.org/10.1090/mcom/3357) proves every cubic affine line β(γ+K) contains a primitive point except at q∈{3,4,5,7,9,11,13,31,37}. For q=4^j the only exception is q=4, covered by the explicit certificate below. Thus the existence statement of Conj. 3.2 is a consequence of a prior general theorem. We include a separate direct proof using the same sieve for completeness, without claiming a second original solution count.

## 4. Prime sieve for parameterized nonzero values

The parameter set may be treated as a multiset of nonzero elements; injectivity is not needed for existence. Let N be its size and A the bound on nonprincipal character sums, so (N,A)=(q−1,6√q), (q+1,6√q), or (q,2√q) in the three cases above. Let M=q³−1. For squarefree e|M, define N_e as the number of parameters whose values are not ℓ-th powers for any ℓ|e. Put W=2^ω(e), ϑ=φ(e)/e. Character orthogonality in the cyclic group gives the indicator
ϑ(e) Σ_(m|e) μ(m)/φ(m) Σ_(ord χ=m)χ(x),
by multiplying the indicators 1−(1/ℓ)Σ_(χ^ℓ=1)χ(x). Hence N_e≥ϑ(e)[N−(W−1)A]. For ℓ|M, ℓ∤e, subtract the shared character terms to obtain
|N_(eℓ)−(1−1/ℓ)N_e|≤ϑ(e)(1−1/ℓ) W A.
Let r be the number of remaining primes and Δ=1−Σ_(ℓ∤e, ℓ|M)1/ℓ. For Δ>0, r≥1, the pointwise union bound gives
N_rad(M)≥Σ N_(eℓ)−(r−1)N_e
≥ϑ(e){Δ[N−(W−1)A]−(r−1+Δ)W A}.
Therefore N>A[W(2+(r−1)/Δ)−1] suffices. For r=0, N>A(W−1) suffices. A common conservative criterion is
N > A[W(2+max(r−1,0)/Δ)−1].                    (6)
For all cases the weaker N>A W(1+r/Δ) also suffices (including r=0), since Δ≤1. For q≥8, N≥q−1 and A≤6√q; in particular each of the inequalities
√q>8[W(2+max(r−1,0)/Δ)−1], or
√q>8W(1+r/Δ)                                  (7)
implies positivity. When replacing actual prime lists by upper bounds on lengths and reciprocal tails, the bounds remain sufficient; include all primes if the prescribed core size exceeds the actual list length.

## 5. Infinite range and exact interval certificates

Write B=q−1 and Q=q²+q+1. gcd(B,Q)=gcd(B,3). For q≡1 mod 3 the factor 3 occurs in Q exactly once (q=1+3k gives Q=3(1+3k+3k²)), so remove it from Q since it is in B. For q≡−1 mod 3 no factor 3 occurs in Q. Every remaining prime ℓ|Q is odd and has q of order 3 modulo ℓ; hence ℓ≡1 mod 6. Let P_i be the ordinary primes and L_i those congruent to 1 mod 6, each increasing. The B-prime list is bounded in size by the largest R_0 with ∏_(i≤R_0)P_i≤B; the residual Q-prime list by the analogous primorial in L_i with upper Q. Corresponding actual sorted entries are at least P_i or L_i respectively. These give upper bounds on all reciprocal tails after including initial segments in the core.

### All q≥2^256

Put b=floor(log_2 q), b≥256, and use the ordinary increasing prime list for all of M. Its length r_total<3(b+1) because M<2^(3(b+1)). Include k=floor(b/4) first primes in e (or all if fewer). If a tail remains, Rosser's bound P_i>i ln i (B. Rosser, [*The n-th Prime is Greater than nlogn*](https://doi.org/10.1112/plms/s2-45.1.21), 1939) yields
Σ_(i>k)^r_total 1/P_i ≤ ln(r_total/k)/ln k < ln13/ln64 < 3/4,
since r_total/k<13 and 13^4<64³. So Δ>1/4, W≤2^(b/4), and r<3(b+1). The second inequality (7) follows from
2^(b/4)>8(12b+13).
At b=256 this holds by raising to the fourth power, and persists because 2(12·256+13)^4>(12·256+25)^4 and the ratio of successive linear factors decreases with b. These exact base inequalities are in the replay.

### All 2^25≤q<2^256

For each integer b=25,...,255, B<2^(b+1), Q<2^(2b+3), define R_0,R_1 from the ordinary/progression primorials with these upper limits. Let S=2^40 and H_i,G_i be prefix sums of ceil(S/P_i), ceil(S/L_i), respectively. Choose first k B-primes and first j Q-primes for the core. Then Δ≥D/S, where D=S−H_(R_0)+H_k−G_(R_1)+G_j, and r≤R_0+R_1−k−j. W≤2^(k+j). The first inequality (7) follows from the exact integer test
2^b D² > [8(2^(k+j)(2D+max(r−1,0)S)−D)]², D>0.
The [interval certificate](../sims/cubic_interval_certificate_agent35.py) finds such k,j by exhaustive finite search for all 231 b. Primes are generated by trial division, with explicit primorial coverage assertions. No floating point or unbounded enumeration is used. Together with the preceding argument this covers every q≥2^25.

## 6. Exact finite remainder

The [finite sieve](../sims/cubic_finite_sieve_agent35.cpp) uses an exact linear smallest-prime-factor sieve through 2^25−1. It enumerates every admissible prime power q=p^e in that range: p=2 with q≡1 mod 3, or p≥5 with q≡1 mod 4. For each q obtain the actual distinct prime divisors of B=q−1. Form the residual Q as in §5. Initially upper-bound its sorted prime list by the first primes congruent to 1 mod 6 whose primorial is ≤Q; if necessary obtain its actual prime list by trial division. The loop considers all possible core sizes k,j, using integer reciprocal ceilings with S=2^20. For D=S times the resulting positive lower bound on Δ, r the upper remaining count and U=2^(k+j)(2D+max(r−1,0)S)−D, it tests the equivalent sufficient inequality
N² D² > C² q U²,
where A=C√q and N,C are exactly as in §§2–3. This is (6), squared with positive sides. The check uses unsigned 128-bit arithmetic; m+n≤20 (asserted) for total upper prime count, q<2^25, S=2^20, and U<2^42, so both sides are less than 2^128. This is a safe upper bound even without exploiting the actual smaller prime counts. The finite prime generation is exact, with no overflow in the primorial lists (the next prime after the product first exceeds 2^51 is never used; the recorded primes are small). For residual Q trial division, √Q<q+1, so primes through the sieve limit suffice. The run reports:
- Total admissible prime powers: 1,032,479.
- Passed with upper Q prime list: 1,026,806.
- Passed with actual Q factors: 4,993.
- Remaining: 680, largest q=197341.

The [witness certificate](../sims/cubic_finite_witness_agent35.cpp) takes exactly that remaining list. For each q=p^e with e>1 it constructs K by enumerating monic degree-e polynomials over F_p with nonzero constant term until the class of X has exact order q−1. For e=1 use F_p. It then searches λ∈K* in deterministic coefficient encoding order, checks its primitivity by all prime-factor powers, and verifies that the class of X in K[X]/(X³+X²+X+λ) has exact order q³−1. Each order check requires X^M=1 and X^(M/ℓ)≠1 for all distinct primes ℓ|M. Complete factorizations use trial division of B,Q and a final residue-one check.

Why is exact full order a certificate of irreducibility, even though computations initially take place in a quotient ring? For a monic degree-h polynomial g over F_s with X^(s^h−1)=1 modulo g, g divides the separable polynomial X^(s^h−1)−1. If g has more than one irreducible factor of degrees h_i summing to h, the order in the product of the quotient fields is at most ∏(s^(h_i)−1)<s^h−1. The strict inequality follows repeatedly from (s^a−1)(s^b−1)<s^(a+b)−1 for a,b≥1. Thus full order forces g irreducible; then the residue is primitive by definition. This argument justifies both the construction of K and the cubic witness test. The complete finite witness run passed all 680 cases; maximum encoded λ=447. For characteristic two the four residual fields and encoded λ are (4,2),(16,2),(64,32),(256,2); the coefficient field is constructed by the deterministic rule above.

Reproduce from the problem directory:
    python3 sims/cubic_interval_certificate_agent35.py
    g++ -O3 -std=c++17 sims/cubic_finite_sieve_agent35.cpp -o /tmp/cubic_sieve
    g++ -O3 -std=c++17 sims/cubic_finite_witness_agent35.cpp -o /tmp/cubic_witness
    /tmp/cubic_sieve 33554431 | /tmp/cubic_witness > /tmp/cubic_witnesses.txt
    sha256sum /tmp/cubic_witnesses.txt
Expected witness-file SHA256 a8f1aa3de46e753892116f051ecce3bdc3da4757a2533e02067542d4823ecabf. The digest is diagnostic; correctness comes from the exact arithmetic and coverage proof. In particular the 680 witnesses are not sampled cases and the unbounded ranges are not inferred from them.

## 7. Necessity and scope

If q is odd and q≡3 mod 4, the negative of a primitive λ is a square (in a cyclic group of order 2 mod 4). It cannot be the norm of a primitive cubic root. In characteristic 3 the discriminant of X³+X²+X+λ is −λ. Every irreducible cubic over an odd finite field has square discriminant because its Frobenius permutes the three roots as a 3-cycle, so their Vandermonde product is fixed. But −λ, the norm of a hypothetical primitive cubic root, would be primitive and hence nonsquare. In characteristic 2 with q≡2 mod 3, X³+X²+X+λ=(X+1)^3+(λ+1), and the cube map of K is bijective, so it has a K-root. These are the source's obstructions.

Therefore §§2–6 together with these obstructions prove the full classification. No finite field case is left unhandled. The proof uses the classical Dirichlet RH and Rosser prime bound and deterministic integer computation, not a new character-sum theorem. Independent reconstruction of the conic parametrization and finite coverage is requested. Scoped search on 2026-12-03 found the prior cubic line classification (giving Conj. 3.2), known primitive cubics with prescribed trace and norm (a different two-coefficient question), and Cohen–Mills on first two prescribed coefficients for higher degrees, but no exact prior resolution of the odd cubic Conj. 3.1. The source arXiv rendered text explicitly states the two conjectures; direct v3 PDF unavailable. Final novelty/source review remains open. Do not increment the verified count on this author manuscript alone.

## 8. Quantitative companion

The same parameter sets give asymptotic enumeration without a sieve: for full core e=rad(M),
N_primitive=φ(M)/M [N+O(6√q(W(M)−1))].
In odd characteristic the parametrization covers exactly all α∈L satisfying the prescribed trace and subtrace. In the split case the trace-zero eigenspace decomposition of y=α+1/3 is u+v with u^q=ωu, v^q=ω^(-1)v; the second coefficient fixes uv=d, and u determines the parameter uniquely. In the nonsplit case make the analogous decomposition in E over K2 for q²-Frobenius; y∈L implies u^(q³)=v, and the second coefficient fixes uv=d, hence u^(q+1)=ωd. This gives exactly the chosen norm-one parameterization, again injective. For primitive values each polynomial contributes exactly three parameters (its Frobenius conjugates). Thus for odd admissible q the number of primitive polynomials in the family is
φ(q³−1)/(3(q³−1)) [q−ε+O_ε'(q^(1/2+ε'))],
where ε=1 for q≡1 mod 3, ε=−1 for q≡−1 mod 3, and ε'>0 is arbitrary (W(M)=O_ε'(q^ε') follows by separating the finitely many primes below 2^(3/ε') from the larger primes). This is a quantitative companion, not another original-problem count.
