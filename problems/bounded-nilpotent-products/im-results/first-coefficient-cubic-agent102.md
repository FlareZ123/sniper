# First-coefficient reciprocal roots, cubic boundary, and exact monomial classification

Agent 102, 2026-12-07. New analytic companion to A72 (frozen proof 5195303d8ccb47f05910fd80bcfe6b36b6707bab), A21 (ac7a634e933abbfb054c674f48db41327e50e494), and [A102 local chain theorem](small-fixed-moduli-agent102.md). Author-level, independent review and scoped external priority pending; no additional distinct original count. The improvement is a change of exponents, so the first reciprocal-root coefficient rather than the second survives.

## 1. Quantitative fixed-modulus lower bound

Let p be prime, E>=1, d>=2, k,m>=1, ell=min(k,m), and B=ceil(E/d). Define s=2 if p=2 and d is even, and s=1 otherwise. For any integers 0<=c<=d-1 and 0<=t<=ell satisfying

    c B + t s < E,

there is a quotient of (Z/p^E)[X_1,...,X_k] with ell polynomial relations and a distinct set of

    c + ell(d-1) + t

elements whose d-th powers vanish and whose product is nonzero. In particular the sharp A72 upper bound d(ell+1)-1 holds over the fixed modulus p^E whenever

    (d-1) ceil(E/d) + ell s < E.                    (1)

No minimum residue field size or scalar-distinctness condition is needed. This strictly improves A21's sufficient valuation margin, which used V=4+v_p(d-1)-v_p(2)>=3 per variable and a separate distinctness inequality.

### Reciprocal-root valuation

Work in Z_(p) and Q[[T]]. Let

    C(T)=(1+d p^s T)^(1/d)=sum_{j>=0} c_j T^j,
    c_j=p^(s j) product_{i=0}^{j-1}(1-i d)/j!.

The formal binomial theorem gives C(T)^d=1+d p^s T; c_0=1 and c_1=p^s. We prove that all coefficients are p-integral and their valuations tend to infinity.

If p does not divide d, for every r>=1 the condition p^r | 1-id selects exactly one residue class of i modulo p^r. Among j consecutive integers it occurs at least floor(j/p^r) times. Thus the product in the numerator has valuation at least sum_{r>=1}floor(j/p^r)=v_p(j!), and v_p(c_j)>=j (if a numerator factor is zero, the coefficient is zero and the bound still holds).

If p divides d, every numerator factor is a p-unit. For p odd, v_p(c_j)=j-v_p(j!) >= j-j/(p-1) >= j/2, by the geometric series bound on Legendre's sum. For p=2 dividing d, s=2 gives v_2(c_j)=2j-v_2(j!)>=j. Consequently in all cases v_p(c_j)>=j/2. For J=2E, the truncated U=sum_{j=0}^J c_j T^j has C-U coefficientwise divisible by p^E. In Z_(p)[[T]], C^d-U^d is divisible by p^E by the difference-of-powers identity. Reduction gives the COMPLETE polynomial identity U(T)^d = 1+d p^s T mod p^E, not merely a truncated one.

### Exponent offset and the surviving first coefficient

Choose u>=max(d J,d+1), a=u-1 and M=d a=d u-d. Define

    G(X)=X^u U(X^(-d))=sum_{j=0}^J c_j X^(u-dj).

All exponents are nonnegative by u>=dJ. The complete reciprocal identity gives

    G(X)^d = X^(du)+d p^s X^(du-d) mod p^E.

Both monomials vanish modulo X^M; also (X^a)^d=X^M vanishes. In the monomial quotient by (X_1^M,...,X_ell^M), take a list of c copies of p^B, d-1 copies of X_i^a per variable, and one G(X_i) for i=1,...,t. Every entry has d-th power zero, since d B>=E. In each selected variable the leading term of X_i^((d-1)a)G(X_i) has exponent M+1 and vanishes, but the j=1 term has exponent

    (d-1)a+u-d = M+1-d < M

and coefficient p^s. In the other variables the product exponent (d-1)a is below M. In the complete product, the coefficient at the specified combined monomial is exactly p^(cB+ts), nonzero mod p^E under the hypothesis. No cancellation is possible because each one-variable series has distinct powers and the quotient by monomial relations has a free monomial basis.

### Distinctness with no extra variables or relations

Use A75's monic-tag list-to-set lemma (frozen manuscript f8fa007e724b54612134261354ae12f722106457). For a list a_0,...,a_(N-1) with nonzero product, set r> N(N-1)/2 and r>=N. Form the monic extension A[T]/(T^r-X_1). It is free over A with basis 1,T,...,T^(r-1), so the elements T^i a_i are distinct and nonzero (each a_i is nonzero). Their d-th powers vanish, and their product is the original product times T^(N(N-1)/2), nonzero by freeness. Eliminate X_1 by replacing it with T^r in the defining relations: the resulting quotient still has k variables, ell relations, and the same coefficient modulus. This makes the list a literal set without imposing extra scalar-size assumptions.

For (1) choose c=d-1 and t=ell, and use A72's matching universal mixed-characteristic upper bound. In particular writing E=dB-r with 0<=r<d, (1) is equivalent to B-r>ell s. It holds for all E>=d(d+ell s-1)+1; the actual criterion is often much earlier. This is a sufficient condition, NOT claimed necessary.

## 2. Exact cubic boundary: d=3, E=4, ell=1, every prime

For ell=1, the [local chain theorem](small-fixed-moduli-agent102.md) bounds every product at E=d+1 by 2d-2=4, including every ideal in one variable (arbitrary torsion) and every principal polynomial ideal in any number of variables. Take d=3, E=4, B=2, s=1, c=1, t=1 in Section 1. The valuation 2+1=3<4, so four factors exist with one relation over every prime. Thus the exact maximum is four for all p. The construction is stronger than merely imposing a second relation p^3.

Here are small explicit examples, independent of the possibly high-degree tagged construction.

* p != 3: work modulo (p^4,X^21), and choose c0 with 3c0+1=0 mod p. Let G=X^9+p X^6+c0 p^3. The four elements p^2, X^7, v X^7, G (choose any unit v!=1 mod p^4, e.g. v=3 for p=2, v=2 otherwise) are distinct. Their cubes vanish: in G^3, terms of total shift at most 2 have degree >=21, shift 3 gives p^3(1+3c0)X^18 divisible by p^4, and all later terms have p-adic valuation >=4. The product has coefficient v p^3 at X^20, nonzero. For p=2 take c0=1, G=X^9+2X^6+8, product coefficient 8 mod16. For p=5 take c0=3, G=X^9+5X^6+375, coefficient 250 mod625.

* p=3: work over Z/81 with the single monic relation x^3, where x=X^6+3(1+X^3). Let y=Xx+3X^4. The four elements 9,x,2x,y are distinct by monic normal form. Modulo x^3 we have
      y^3=9 x^2 X^6+27 X^9 x+27 X^12
         =27[-x^2(1+X^3)+X^9 x+X^12]=0 mod81,
  since x=X^6 mod3. The other cubes vanish directly. Their product equals 54 x^2 X^4 modulo x^3; its degree is 16<18 and leading coefficient 54 mod81 is nonzero.

The latter explicit construction is useful because the prime dividing d causes the elementary three-term monomial cancellation in the first example to fail; no exceptional-prime gap remains.

## 3. Cubic fixed-modulus consequences and remaining questions

For d=3 and ell=1 the prior chain theorem gives exact E+1 for E=1,2,3. Section 2 gives exact 4 for E=4. For E=6 and every E>=8, (1) is 2 ceil(E/3)+1<E, so exact 5. For E=5 and E=7 the present bounds are 4<=maximum<=5, not a complete classification. For k=1,m>=2, E=7 also has exact 5 by imposing the additional relation p^6 and using the E=6 witness. E=5 remains open here; for a single relation E=7 remains open as well. This distinction matters: maxima need not be assumed monotone in E for a fixed relation budget.

The original MO 504074 is already internally verified and counted once. This new finite-exponent companion extends the earlier fixed-prime/root threshold and proves a previously unresolved small cubic boundary. No new original count or full external novelty claim. A21's reciprocal-root approach and A75's distinctification are explicitly credited.

## 4. Verification

[Lean](../sims/CubicBoundary102.lean), local Lean 4.36.0-rc2: six named declarations PASS, standard-only axioms (or axiom-free), no sorryAx. The three explicit cubic witnesses (p=2,3,5) use literal integer coefficient convolution and monic long division, verify all four cubes, all six distinctness comparisons, monicity and a surviving product coefficient. Three arithmetic lemmas check cubic margin and general first-shift exponent positioning. General p-adic binomial, local ring upper theorem, monic tag and arbitrary-parameter proof are analytic; not claimed end-to-end formalized.

Independent mathematical review requested, particularly the valuation bound at p|d and complete formal-series-to-polynomial congruence, and exact preservation of relation budget by tagging.

## 5. Exact univariate monomial classification and general rectangular upper bound

Consider the restricted class of rectangular monomial quotients
    A=(Z/p^E)[X_1,...,X_k]/(X_1^M1,...,X_ell^Mell),
where all M_i>=1. Let a_i=ceil(M_i/d), B=ceil(E/d). Each monomial coefficient of a d-nilpotent g in normal form satisfies
    v_p(coefficient)/B + sum_{i=1}^ell exponent_i/a_i >= 1.         (2)
Untruncated extra variables may be included in the monomial exponent vector but receive weight zero. This condition is stronger than merely controlling the first/last pure-variable term.

Proof: take integral polynomial lifts of the finite normal form (nonzero coefficients chosen between 1 and p^E-1). If (2) fails, pick a term of minimum weight, breaking ties by lexicographically smallest full monomial exponent vector. Its valuation v<B and all truncated-coordinate exponents e_i<a_i, since weights are nonnegative. Thus d v<E and d e_i<M_i. In the coefficient of its repeated monomial (full exponent vector d e) in g^d, the contribution obtained by taking that term in every factor has valuation d v. Every other contribution to this same coefficient has larger valuation: equality would require all its terms to have minimum weight; their exponent vectors are lexicographically at least e, so their sum equals d e only when each equals e. (Lexicographic order is translation-invariant.) Hence the coefficient has exact valuation d v, contradicting g^d=0 in the quotient. This proof includes arbitrary cancellations, not just positive-coefficient or monomial nilpotents.

Now any surviving coefficient of a product of N such factors comes from at least one summand whose total valuation is <=E-1 and whose truncated exponents are <=M_i-1. Add (2) over the factors to obtain
    N <= (E-1)/B + sum_i (M_i-1)/a_i
      < d ell + (E-1)/B.
In particular, for ell=1 with arbitrary truncation exponent M, N <= d+ceil((E-1)/B)-1.

**Exact restricted classification:** if p is odd or d is odd (so s=1), the maximum over ALL one-variable monomial truncations X^M equals
    d+ceil((E-1)/ceil(E/d))-1.
For E=1 this is d-1, attained by pure monomials with tagging. For E>=2 use Section 1 with ell=t=1 and c=floor((E-2)/B)=ceil((E-1)/B)-1. Then 0<=c<=d-1, cB+1<E, so the resulting list has d+c factors and attains the upper bound. Tagging preserves monomial truncation, replacing X^M by T^(rM). Therefore this is an exact distinct-set maximum, without a residue field size restriction. The argument also permits extra untruncated variables.

When p=2 and d is even, the same monomial upper bound holds. Section 1's s=2 bound matches it if B=1 or if B>=2 and E-2 is not divisible by B; otherwise a one-factor gap remains in this general argument. The separate square-zero theorem resolves all d=2 cases, so do not claim a remaining gap for d=2 where already classified.

For cubic d=3 the exact monomial maximum is 4 at E=5 and E=7 for every p, resolving both outstanding exponents within the monomial one-relation subclass. Any five-factor witness at these exponents with one relation must therefore be nonmonomial. The unrestricted one-relation cases at E=5,7 and arbitrary-ideal case at E=5 are still open here. The Newton-weight argument above is analytic and was developed after the six Lean certificates; no end-to-end formalization of this extra theorem claimed.
