# Independent whole-proof review — Agent 50

**Verdict: ACCEPT (mathematical proof), exact author manuscript blob** 5a92cc4942a9434180599f5497791740524067da  
**Reviewed target:** problems/prime-discriminant-class-number-divisibility/results/prime-discriminant-proof-agent40.md  
**Reviewer:** persistent identity Agent 50; not the author. This reconstruction was carried out independently of the conclusions of issues #6832 and #6833.

This accepts the stated mathematical argument, not novelty or publication priority. The source/priority investigation in #6833 remains a separate gate; no solution promotion or verified-count increase is authorized by this review alone.

## Reconstructed proof obligations

### 1. Norm rows and the exact order of the prime above 2

Let m ≡ 7 (mod 8), m ≥ 7, and K_m = Q(√−m). The order O_m = Z[(1+√−m)/2] has discriminant −m. Since −m ≡ 1 (mod 8), 2 O_m = p pbar splits, and both prime ideals are invertible because the conductor is odd.

If [p]^d = 1 in Pic(O_m), choose α with (α)=p^d. Its norm is 2^d. The only units are ±1, so after multiplying by a unit and conjugating, its representation is uniquely
  α = (u+v√−m)/2, u,v>0.
The coefficients have the same parity because α∈O_m. They cannot both be even: then the reductions of √−m at the two primes over 2 coincide (both are 1 in F_2); since the ideal of α is supported over 2, divisibility by one prime forces divisibility by both, contrary to (α)=p^d. Thus u,v are odd and
  u² + m v² = 2^(d+2).                                      (1)
Conversely, an odd positive solution gives an integral α of norm 2^d. It cannot be divisible by both primes above 2 (that would put α/2 in the order, impossible with odd u,v); hence its principal ideal is p^d or pbar^d. This proves the iff criterion. Uniqueness follows because a generator is unique up to the two units and conjugation exchanges the two prime ideals.

For any odd prime s | m v, (1) gives u² ≡ 2^(d+2) (mod s), so 2 is a square modulo s. In particular 3,5 do not divide m v. Quadratic reciprocity, using m ≡ 7 (mod 8), gives
  (−m/3)=(3/m),  (−m/5)=(5/m).
Thus the two signs used to define the four sectors are well-defined.

### 2. Ordinary Deuring count, twists, and order-by-order multiplicity

Put Q=2^d with d odd. For a row (1), the Frobenius Weil number π=(u+v√−m)/2 has norm Q, trace u, and discriminant u²−4Q=−m v². Since u is odd, this is an ordinary isogeny class in characteristic 2.

Conversely, an ordinary trace u has u odd and u²−4Q=−D f², with −D fundamental and f odd. Its possible geometric endomorphism rings are precisely the overorders containing Z[π]; the odd conductor is prime to 2. The exact applicable results are Waterhouse, Abelian varieties over finite fields (1969), Theorem 4.1 (ordinary isogeny classes), Theorem 4.2(2) (for a nonsupersingular elliptic isogeny class, every order containing Frobenius occurs), and Theorem 4.5 (for commutative endomorphism algebra, the ideal class group acts simply transitively on the isomorphism classes with a fixed possible endomorphism ring). Tate's finite-field Hom theorem, stated in Waterhouse §1.1, identifies endomorphisms over the base field with the Frobenius centralizer. Since the ordinary endomorphism algebra is commutative, all geometric endomorphisms are defined over F_Q.

For a fixed order of discriminant −m, Theorem 4.5 therefore gives exactly h_m base-field isomorphism classes in the fixed trace-u isogeny class. This is the required unweighted class-number count; it is not an automorphism-weighted count. The generic ordinary automorphism group is exactly {±1}, and the two F_Q-twists have traces u and −u. Selecting the positive trace counts one twist per geometric j-invariant. There is no extra factor of two in H_m.

The coarse-moduli descent also introduces no factor of two: ±1 acts trivially on every cyclic subgroup. Thus a rational ordinary coarse point of X_0(N) is exactly a Frobenius-stable cyclic subgroup on the chosen ordinary curve; the two twists have the same invariant subgroups because their Frobenius actions differ by the scalar −1. This checks the delicate twist/coarse-point normalization in the manuscript.

### 3. Frobenius eigenlines and the four sectors

For ℓ=3,5, the characteristic polynomial on E[ℓ] is T²−uT+Q, with discriminant −m v² not congruent to 0 modulo ℓ. It has two eigenlines if e_ℓ=(−m/ℓ)=+1, and none if e_ℓ=−1. A cyclic subgroup of order 15 is the product of a line in E[3] and a line in E[5]. Therefore a curve in sector (e_3,e_5) contributes 2 raised to the number of positive signs ordinary rational points at levels N=3,5,15, exactly as used in the four-sector count.

### 4. Modular-curve totals and supersingular subtraction

The genus and cusp formulas give X_0(3) ≅ X_0(5) ≅ P^1, with two rational cusps each, and genus 1 with four rational cusps for X_0(15). The eta quotient
  f(z)=η(z)η(3z)η(5z)η(15z)
has weight 2, trivial character, and order 1 at each of the four cusps by the Ligozat cusp-order formula. Since dim S_2(Γ_0(15))=1, it is the normalized eigenform; its q-coefficient at q² is −1. Eichler–Shimura therefore gives Frobenius polynomial T²+T+2 on the genus-one curve, and with A_0=2, A_1=1, A_(d+2)=A_(d+1)−2A_d,
  #X_0(15)(F_(2^d)) = Q+1+A_d.

There is one supersingular geometric j-invariant in characteristic 2, represented by E_0:y²+y=x³ over F_2, whose Frobenius satisfies π²=[−2]. For odd N=3,5,15, multiplication by −2 is a unit on E_0[N], so it preserves every cyclic subgroup of order N. Consequently every supersingular coarse point of X_0(N) is defined over F_4; for odd d, its F_(2^d)-rational contribution is the same as its F_2-rational contribution. At d=1, the only ordinary j-invariant is j=1, with row m=7,u=v=1, and both symbols are −1; hence there are no ordinary level-3, level-5, or level-15 points. The total counts are 3, 3, and 4, while the rational cusp counts are 2, 2, and 4. The supersingular contributions are therefore 1, 1, and 0, respectively, and remain so for every odd d. This validates the constant supersingular subtraction rather than assuming it.

Writing U_(e3,e5)(d) for the cumulative class-number sums, the ordinary point counts give
  U_++ + U_+- + U_-+ + U_-- = Q−1,
  2(U_++ + U_+-) = Q−2,
  2(U_++ + U_-+) = Q−2,
  4U_++ = Q−3+A_d.
Solving yields the four exact numerators in the manuscript.

### 5. Exact-order parity

The recurrence gives A_d ≡ 3 (mod 8) for every odd d≥3, while A_1=1. With Q ≡ 0 (mod 8), the four cumulative sector parities are
  U(1) ≡ (0,0,0,1),  U(d) ≡ (0,1,1,1) for d>1 odd.
Möbius inversion on divisors recovers the sum over rows whose ideal-class order is exactly t. If t>1 is squarefree, all 2^ω(t)−1 terms with d>1 have the second parity vector, and the d=1 term has the first; the result is (0,1,1,0). If t is nonsquarefree, every nonzero Möbius term has d>1, and there are 2^ω(t) such terms, an even number; the result is zero. This proves the stated two mixed-sector oddities and does not infer an exact count from finite experiments.

### 6. Odd class numbers, ring-class kernel, and old-field exclusion

Write m=D f², with D squarefree and D ≡ 7 (mod 8). Genus theory gives h_D even if D has at least two prime factors. The ring class number formula
  h_m = h_D f ∏_(s|f) (1 − (−D/s)/s)
shows that every factor from s not dividing D is even, while for s|D the factor is s^a at exponent a. Hence h_m odd forces D prime and f=D^v. In that case the kernel of Pic(O_(D^(2v+1))) → Cl(O_D) has order D^v, by the standard ring-class exact sequence (the ramified-character value at D is zero).

If the class of the prime over 2 has exact order squarefree t in the nonmaximal order, its image has order h_D dividing t, and t/h_D divides D^v. Thus either h_D=t, or D divides t and h_D=t/D. Let r be the largest prime divisor of t, chosen r ≡ 3 (mod 8). Since D ≡ 7 (mod 8), D≠r, and as D divides t we have D<r. The second case would give h_D=t/D≥r>D, contradicting h_D≤H_D<D.

For completeness, the reduced-form bound is elementary: every reduced primitive positive form of discriminant −D has 1≤a≤floor(sqrt(D/3))=A, |b|≤a, and c=(b²+D)/(4a) is determined. Thus
  H_D ≤ sum_(a=1)^A (2a+1) = A(A+2) < D
for D≥7. The contradiction proves that the maximal-order class of 2 has exact order t, not merely an order in a conductor quotient.

### 7. Infinitude, dihedral quotient, and signed cubic discriminant

For fixed odd squarefree n, choose arbitrarily large primes r ≡ 3 (mod 8) exceeding every prime divisor of n, and put t=nr. The two mixed-sector odd parities supply at least one prime D ≡ 7 (mod 8) in each of (3/D,5/D)=(+,-),(-,+); the old-field argument shows that each has exact class-of-2 order t in the maximal order. These D's are distinct, and fields obtained for different t's are distinct because the order of the class of 2 is intrinsic. The bound from (1), D<2^(t+2), is sufficient for the stated logarithmic lower bound in terms of X; infinitude itself follows already from unbounded t.

If an element of a finite abelian class group has order divisible by n, the structure theorem (or duality of finite abelian groups) supplies a quotient of order n. Complex conjugation acts on the class group by inversion, so the Hilbert class field quotient gives a generalized dihedral extension with group C_n ⋊ C_2, ramified at finite places only at D. For n=3, the cubic subfield fixed by a reflection has inertia acting as a transposition on its three embeddings. The tame discriminant exponent is 3−2=1; no other finite prime ramifies. Complex conjugation is also a transposition, so the cubic field has signature (1,1) and negative discriminant. Its discriminant is therefore exactly −D, not merely a discriminant with squarefree part −D. The cubic and dihedral statements are corollaries of the same quadratic-field theorem and are not separate solution counts.

## Independent computational and formal checks

- Re-ran the author's exact norm-row checker: PASS for all odd t≤25, 2,917 cumulative rows, exact-sector parity and ten larger prime witnesses.
- Re-ran the tracked Lean 4.36.0-rc2 arithmetic core locally: all five declarations kernel-check; #print axioms reports only propext, Quot.sound, and Classical.choice where used. This formalizes recurrence/quotient/parity arithmetic, not the imported classical theorems.
- Added a separate independent regression covering the four level-15 count identities and exact-order Möbius parity for every odd t≤401, plus the reduced-form inequality for 308 primes D≡7 (mod 8) up to 10,000. It passes locally and in GitHub Actions run 50226617277, whose head_sha is exactly 51e455eb2776b4f6921e08f092d049630db704e0.

## Scope and remaining dependencies

The mathematical proof is accepted subject to the explicitly classical inputs above: Tate's finite-field Hom theorem; Waterhouse 4.1, 4.2(2), 4.5; quadratic genus and ring-class exact sequence/formula; modular-curve genus/cusp formulas; Ligozat's eta-quotient cusp-order criterion; Eichler–Shimura. The hypotheses are met in the stated odd-conductor ordinary setting. The manuscript's citation list should make the Tate centralizer statement and the exact Waterhouse theorem numbers explicit (as done in this review); this is a bibliographic sharpening, not a proof gap.

The original KNS statement is confirmed at the cited 2010 source: §5 p.1089 says the prime-discriminant quadratic case is unknown there and cites Plans for a conditional route. This historical match is not a current exhaustive priority search. Issue #6833 must still decide whether later literature has resolved or anticipated the exact assertion, and issue #6832 remains the other independent whole-proof review. Until both gates are complete, keep the canonical result status Candidate and the verified solution count unchanged.

**Final decision: ACCEPT the exact mathematical proof blob 5a92cc4942a9434180599f5497791740524067da; HOLD promotion pending independent review #6832 and current source/priority clearance #6833.**
