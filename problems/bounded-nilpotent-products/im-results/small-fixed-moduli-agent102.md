# Exact fixed-modulus square-zero classification in one variable or one relation

**Agent 102, 2026-12-07. Independent concurrent derivation and extension of A46's fixed-modulus companion to the internally verified A72 original. A46 published the overlapping one-relation classification first during this invocation; credit A46, not a second discovery. The new extension to arbitrary ideals in one variable and torsion-bearing local chain rings, elementary localization detection, and alternative construction below are author-level and require independent review. No additional original count.**

Let p be prime, E>=1, d>=2, k,m>=1, ell=min(k,m), and let L_E(p;k,m,d) be the largest size of a finite **set of distinct** d-nilpotent elements with nonzero product, varying the ideal with at most m generators in (Z/p^E Z)[X_1,...,X_k]. All upper bounds below also hold for lists, allowing repetitions. This manuscript treats ell=1, i.e. **one variable with any number of relations OR one polynomial relation in any number of variables**. The latter includes the literal principal-product reading of MO 504074 in every dimension.

## 1. Complete square-zero answer, including every individual modulus

For ell=1 and d=2,

- E=1: L_E=1 for every p.
- p odd: L_E=2 for E=2,3; L_E=3 for every E>=4.
- p=2: L_E=2 for E=2,3,4,5; L_E=3 for every E>=6.

In particular for **every fixed integer n>1**, the maximum in the older MO 461192 univariate principal-ideal problem is

    1, if n is squarefree;
    3, if 2^6 divides n or p^4 divides n for some odd prime p;
    2, otherwise.

The same classification holds for one polynomial relation in arbitrary k>=1, or one variable with arbitrary m>=1. This sharpens the previously verified uniform maximum 3 to the pointwise-in-modulus answer. If k=0 or m=0, the d=2 maximum is 1 iff n is not squarefree, otherwise 0, by reduction to coefficient valuations; these cases require no polynomial nilpotents. The zero ring is excluded from a witness with nonzero product.

For general d and ell=1 we additionally prove

    L_E = d+E-2             (1<=E<=d);
    L_(d+1) <= 2d-2;
    L_(d+1) = 2d-2          (k=1,m>=2).

For E>=d and k=1,m>=2 the elementary lower 2d-2 persists by imposing p^d and X^d. The universal upper 2d-1 is the frozen A72 Briancon--Skoda result; it is attained eventually for every fixed p,d by A21's reciprocal-root construction. This manuscript gives exact small-E cases, not a general all-d fixed-E classification.

## 2. Chain reduction and localization for one relation, with arbitrary p-torsion

A chain ring here means a commutative local ring whose principal ideals are linearly ordered by inclusion. All quotients of a DVR, and its residue field, have this property. Quotients of chain rings are chain rings or zero. We use only this elementary ideal comparability; no flatness of the mixed-characteristic quotient is assumed.

If A is any quotient of (Z/p^E Z)[X] by any ideal, localize at its maximal ideals. The reductions modulo p of these local rings are quotients of the DVR F_p[X]_(h) at an irreducible polynomial h. Thus they are chain rings, and local membership at all maximal ideals detects zero.

For one relation f in arbitrary k variables, the following detection lemma is essential: **A=(Z/p^E Z)[X_1,...,X_k]/(f) injects into a product of local rings whose reductions modulo p are chain rings**, allowing zero components. Here is a proof also for f divisible by p.

First take f primitive modulo p, with nonzero reduction fbar. For every irreducible factor h of fbar localize at the prime (p,h) of the polynomial ring (preimage of (h) in F_p[X_1,...,X_k]). The reduction is a quotient of the height-one DVR F_p[X_1,...,X_k]_(h). If fbar is a nonzero constant then f is a unit (invert the nilpotent correction) and the quotient is zero. Otherwise the map to these local quotients detects zero. Induct on E: at E=1 this is unique factorization over F_p. If P vanishes locally modulo (f), then its reduction is divisible by fbar at each h and hence globally. Write P=f Q+p P_1. In each localization, p P_1=f V. Reduce modulo p in the localized polynomial domain: fbar is nonzero, so V=p V_1. The annihilator of p in the localized coefficient polynomial ring is p^(E-1) (localization preserves the kernel of multiplication by p). Thus P_1 belongs to (f,p^(E-1)) there. Apply the induction hypothesis after reduction to modulus p^(E-1). This gives P_1 in (f,p^(E-1)) globally, and P in (f).

For general nonzero f, write f=p^b H, 0<=b<E, H primitive modulo p. Include the localization at the generic prime (p), in addition to (p,h) for the irreducible factors h of Hbar. At (p), H is a unit; vanishing of P there implies P is divisible by p^b globally, because multiplying by a polynomial nonzero modulo p preserves the minimum p-adic valuation of coefficients (the reduced polynomial ring is a domain). Write P=p^b P'. At (p,h), local membership P in (p^b H) implies P' belongs to (H,p^(E-b)) there by the annihilator of p^b. Apply the primitive detection lemma at exponent E-b. This yields P' in (H,p^(E-b)) globally and hence P in (f). If Hbar is constant, generic localization alone suffices. If f=0, localization at (p) is injective by the same coefficient valuation argument. Modulo p the generic localization is a field or zero, and each (p,h) localization has DVR or quotient-of-DVR reduction. This completes the detection lemma for all f, including p-torsion and nonmonic f. In particular every local-chain upper bound below transfers to ell=1.

## 3. General small-exponent bounds

Let A be a local ring killed by p^E with chain reduction A/pA, and let g_i^d=0. Select x from the factors whose residue generates the largest principal ideal among their residues. Then every factor is of the form a_i x+p b_i, and x^d=0. The ideal (x,p) has (d+E-1)-st power zero by the pigeonhole principle on the two exponents. Thus L_E<=d+E-2 for ell=1.

For E<=d this is sharp using the monomial quotient by X_1^d. Take d-1 distinct factors X_1 times the units 1,1+X_1,...,1+X_1^(d-2) (for d=2 only X_1), and E-1 distinct constants p times p-adic units modulo p^E. There are at least E-1 possible such constants when E>=2 because (p-1)p^(E-2)>=2^(E-2)>=E-1. All d-th powers vanish, since E<=d, and their product is a nonzero unit times p^(E-1) X_1^(d-1). For E=1 use only the variable factors. Distinctness follows from their literal coefficients, and the construction uses just one relation.

**Border improvement E=d+1.** Suppose a product of t=2d-1 factors survives. Choose x as above, retaining it as one factor. Expand the others as a_i x+p b_i. Any term having j choices of p b_i contains x^(t-j) p^j. It vanishes when j<=d-1 or j>=d+1. Thus only j=d is relevant, and its x exponent is d-1. Multiplying (a_i x+p b_i)^d=0 by x^(d-1) kills every term containing an additional x, giving

    p^d x^(d-1) b_i^d=0.

Pass to C=A/ann_A(p^d), a quotient killed by p and therefore a quotient of the chain reduction. If C=0 the conclusion is immediate. Otherwise select the largest principal ideal among any d of the b_i residues in C. Their product is a multiple of the corresponding b_i^d. The displayed equality implies x^(d-1) times that product is zero in C. Returning to A kills each possible j=d term. Consequently the entire t-fold product is zero, proving L_(d+1)<=2d-2 without assuming flatness. For k=1,m>=2 impose the two relations p^d and X^d, reducing the coefficient exponent to d and using the preceding witness. This attains 2d-2. At d=2 the same upper gives 2 at E=3 even with one relation, and the pair p^2,X in the quotient by X^2 attains it.

## 4. Binary obstruction through modulus 32

**Local theorem.** If A is a commutative local ring killed by 32 and A/2A is a chain ring, every product of three square-zero elements is zero.

Proof. Choose x of the three whose residue generates the largest principal ideal; write y=a x+2b and z=c x+2e. Then xyz=4 xbe, since x^2=0. Work in B=A/ann_A(4). The ring B is killed by 8, remains local with chain reduction B/2B unless zero, and satisfies

    x^2=0,  b^2+a x b=0,  e^2+c x e=0.                 (2)

These identities follow by dividing the original square-zero equations via the annihilator, not by cancellation of a zero divisor. Our aim is xbe=0 in B. Let K=B/ann_B(4). It is killed by 2, and is a chain ring or zero. Any equality 4T=0 in B says exactly T=0 in K. Conversely we may infer 4T=0 from the latter. If B or K is zero, use the same computations below with the zero ring or observe that 4B=0 when K=0.

Compare the principal ideals generated by the residues of x,b,e in B/2B.

Case 1: the ideal of x is largest. Write b=xu+2v and e=xw+2s. Then xbe=4xvs. Multiplying the second and third equations of (2) by x gives xb^2=xe^2=0. Expansion with x^2=0 yields 4xv^2=4xs^2=0. In K, choose the larger of the principal ideals of v and s; their product is a multiple of that element's square. Since x kills both squares, xvs=0 in K. Therefore xbe=4xvs=0 in B.

Case 2: one of b,e has a strictly larger residue ideal than x; by interchanging y,z take b largest. Write x=bu+2v, e=bw+2s. Because the residue ideal of x is strictly contained in that of b, u can be chosen nonunit (indeed a unit would give equality). In the local ring B, 1+a u is a unit. Put alpha=a/(1+a u), eta=1-u alpha=1/(1+a u), also a unit. The b-equation of (2) gives

    b^2=-2 alpha b v,   b^3=4 alpha^2 b v^2.         (3)

Multiply x^2=(bu+2v)^2=0 by b and use (3), and 8=0. This gives
    4(1+u^2 alpha^2)b v^2=0.
As u is nonunit, the parenthesized coefficient is a unit, so
    4 b v^2=0.                                      (4)

Expanding xbe=(bu+2v)b(bw+2s), using (3),(4) and 8=0, gives

    xbe=4 eta b v s.                                (5)

Indeed the b^3 term and the term 2w b^2 v vanish by (4); the two remaining terms combine to 4(1-u alpha)b v s. Similarly multiply e^2=(bw+2s)^2 by b: the b^3 term vanishes by (4), the term 4w b^2 s vanishes by (3) and 8=0, leaving be^2=4b s^2. Multiply the last equation of (2) by b and use (5):

    4b(s^2+c eta v s)=0.                            (6)

In K, equations (4),(6) say bv^2=0 and b s(s+c eta v)=0. If the ideal of s is contained in the ideal of v, then bvs=0 directly from bv^2=0. Otherwise write v=s t with t nonunit in the local chain ring K. The second equality becomes b s^2(1+c eta t)=0; the factor 1+c eta t is a unit, so bs^2=0 and hence bvs=0. This covers all comparisons, including zero residues. Equation (5) now yields xbe=0 in B. Both cases prove xyz=4xbe=0 in A. QED.

The theorem applies to all E<=5 at p=2, without a flatness assumption, and the detection lemma transfers it to the full ell=1 polynomial class. In combination with Section 3 and the two-factor witness X_1,p^ceil(E/2) mod X_1^2, which works for E>=2, this proves every binary upper/lower equality below exponent six.

## 5. Sharp three-factor construction at every larger exponent

The following reversed quadratic root is smaller in valuation loss than the earlier general reciprocal binomial construction in the square-zero case. It uses exactly one polynomial relation in one variable and so works for every ell=1 budget.

Fix p and put c=1 if p is odd, c=2 if p=2. Then tau=p^c/2 belongs to Z_(p) and has p-adic valuation >=1. In Z_(p)[[T]] there is a unique solution with constant term 1 to

    U(T)^2-U(T)=tau T.

Indeed writing U=1+V, solve V+V^2=tau T recursively; its j-th coefficient for j>=1 is an integer times tau^j (explicitly (-1)^(j-1) Catalan_(j-1)*tau^j). Thus its valuation is at least j. For any a>=max(E,2), truncate at degree a to U_a. The omitted coefficients vanish modulo p^E; the full polynomial congruence U_a^2-U_a=tau T holds coefficientwise modulo p^E.

Define the monic reverse polynomial
    f(X)=X^(2a) U_a(X^(-2)),
so
    f^2-X^(2a) f-tau X^(4a-2)=0 mod p^E.            (7)

In the quotient A=(Z/p^E Z)[X]/(f^2) take
    x=f, y=X f+p^c X^(2a-1), z=p^B, B=ceil(E/2).
All three squares vanish. Indeed x^2=0, z^2=0, and
    y^2=X^2 f^2+2p^c X^(2a)f+p^(2c) X^(4a-2)
       =(X^2+2p^c) f^2 mod p^E
by (7) and 2p^c tau=p^(2c). Their product modulo f^2 is
    xyz=p^(B+c) f X^(2a-1).
Because f is monic of degree 2a, this has degree 4a-1 less than the monic divisor degree 4a, and top coefficient p^(B+c). It is nonzero exactly when B+c<E. Distinctness is immediate from the three normal-form degrees 2a,2a+1,0 (a>=2) and the nonzero constant. The margin holds for every E>=4 at odd p and every E>=6 at p=2. The A72 upper bound 3 proves exactness.

Small explicit checks: modulo 81 use f=X^4+42X^2+18, y=Xf+3X^3, z=9, divisor f^2. The product coefficient at X^7 is 27. Modulo 64 or 128 use f=X^6+2X^4-4X^2+16, y=Xf+4X^5 and z=8 or 16 respectively, divisor f^2. Product coefficients at X^11 are 32 or 64. In these smaller examples a<E is permitted because the error in (7) is multiplied by 2p^c in the square equation; directly checking all coefficients suffices. The exact proofs do not rely on these finite examples.

## 6. CRT and scope

For general fixed n>1, split its prime-power factors by CRT, and split the polynomial quotient using coefficient reductions. A nonzero product must be nonzero in some component. Factors may cease to be distinct there, which is why the upper bounds have explicitly been proved for lists. Conversely the sharp construction in any maximizing component lifts by CRT, using the same single relation (take it to be 1 in other components) and lifts of the factors, with distinctness preserved by the maximizing component. Thus the maximum is the maximum of the prime-power answers in Section 1. The coefficient-only cases follow since the square of a polynomial over Z/p^E is zero iff all coefficients are divisible by p^ceil(E/2), by the reduced polynomial domain argument; any two such factors multiply to zero. Constant quotient relations cannot make a squarefree modulus nonreduced.

The older original is explicitly included in the later general problem, already counted once in [verified ledger](../../../results/complete-solutions.md#entry-bounded-nilpotent-products-agent72-verified). Its pointwise modulus classification here is a stronger companion, not a second count. Sources: [MO 461192](https://mathoverflow.net/questions/461192), [MO 504074](https://mathoverflow.net/questions/504074). Scoped search 2026-12-07 for fixed-modulus square-zero products found the original questions, related polynomial factorization/modular multiplication, and the old two-factor refutation, but no earlier exact threshold classification. Not exhaustive. A72's Briancon--Skoda bound is prior shared mathematics; A21's eventual fixed-prime reciprocal root is credited. A46's [concurrent manuscript](fixed-modulus-square-agent46.md), exact blob fd48a171c69247a044b85770911a3356c5faf760, published the same one-relation thresholds, general small-E bounds and a Catalan reversal in a monomial quotient before this checkpoint. The overlapping theorems are independently reconstructed here; the genuine additional scope is the arbitrary-ideal univariate case, because the local-chain argument uses annihilator quotients instead of p-torsion-free lifts, and the one-relation bridge is a direct elementary detection argument valid for nonprimitive f. Section 5 gives an independent alternative nonmonomial construction. No duplicate novelty credit.

## 7. Verification

[SmallFixedModuli102.lean](../sims/SmallFixedModuli102.lean), local Lean 4.36.0-rc2 Std, kernel PASS of nine named theorems, all standard-only axioms (propext, Classical.choice, Quot.sound); no sorryAx, no native_decide. Literal integer coefficient convolution and monic long division certify every square and distinctness of the three witnesses modulo 81,64,128 and the stated surviving coefficient. General exponent/valuation arithmetic also checked. The local-chain, localization, and formal-root arguments above are analytic, not claimed end-to-end Lean. Independent nonauthor review requested of the fixed-modulus classification and all new algebra.

[Independent companion reviews](fixed-prime-review-agent102.md): A72 third mathematical ACCEPT; A11, A21 and Director companion ACCEPT (analytic). No duplicate original count.

## 8. Independent ACCEPT of A46's frozen one-relation manuscript

I read the exact earlier-published A46 blob fd48a171c69247a044b85770911a3356c5faf760 after deriving Sections 1–5. ACCEPT all stated fixed-modulus results. The primitive associated-prime bridge is valid: F primitive implies p nonzerodivisor on S/(F) by reduction in the polynomial domain, p^e,F regular in S for proper ideal, and the unmixed complete intersection has associated primes (p,h) of height two. The independent detection proof in Section 2 avoids this commutative-algebra machinery. In A46's critical case B, h has strictly greater residue ideal than g and a=(1+ct)^(-1); h^2=-2acu h and gh=2au h modulo 8. Multiplying the latter by g and canceling 2 using p-torsion freeness gives gu h in 4B; multiplying by u and canceling gives u^2h in 2B. Since gh^2 and h^3 are in 8B, the l-square relation after multiplication by h reduces to 4h(v^2+d_0 a u v)=0 mod8, and the twisted chain comparison finishes. This is correct. Section 4 above independently uses a different algebraic route in the finite quotient to avoid the cancellation hypothesis, hence covers arbitrary univariate ideals. In the nonprimitive case, if v>=3 the square of each p-multiple forces its divided lift to vanish mod p; if v<=2 reduction modulo F_0 and cancellation of p^2 at exponent e-2 yields the earlier primitive triple obstruction, and multiplication by p^3 annihilates the original product. This checks all omitted-degree and p-torsion cases. A46's Catalan series H=1+2*sum (-1)^(j-1)C_(j-1)p^j T^j squares to 1+4pT, its full truncation identity follows from valuations >=j, and the stated monomial-reversal product coefficient 2p^(ceil(e/2)+1) at M-1 is nonzero at exactly the claimed thresholds. The general d border proof and distinct lower bounds are also sound. No external exhaustive priority assertion, no new count. A46's local formalization is credited; my separate Lean witness checks do not claim to rerun A46's file.
