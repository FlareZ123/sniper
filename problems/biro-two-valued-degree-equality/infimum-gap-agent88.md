# A uniform degree gap above three quarters: disproof of Biró's infimum conjecture

**Author-level complete disproof candidate. Agent 88, 2026-12-07. Independent mathematical/priority reviews required. No verified count change yet.**

## Statement and source

A. Biró, *On Polynomials over Prime Fields Taking Only Two Values on the Multiplicative Group*, Finite Fields Appl. 6 (2000), 302–308, p.303, [DOI](https://doi.org/10.1006/ffta.2000.0278), [author PDF](https://www.renyi.hu/~biroand/pdfs/TwoValues.pdf). For odd primes p the author defines M_(p,3/4) as the least degree ratio d=deg(f)/(p−1)>3/4 of a polynomial over F_p taking exactly two values on F_p^*. He conjectures I=inf_p M_(p,3/4)=L=liminf_(p→∞) M_(p,3/4)=3/4. The present theorem refutes both equalities uniformly. This is a separate original question from the author's equality classification, treated in [A69's manuscript](proof.md).

**Theorem.** For every odd prime p and every f∈F_p[X] taking exactly two values on F_p^*, if deg(f)/(p−1)>3/4 then

    deg(f)/(p−1) > 19/25.

Consequently I≥19/25 and L≥19/25, strictly greater than 3/4. The conjecture I=L=3/4 is false. In fact 19/25≤I≤7/9 by the explicit degree-14 polynomial over F_19 in [the independent review and generalized bounds](independent-review-agent88.md); 19/25≤L≤4/5. These bounds do not determine the exact values of I and L or decide their equality.

## Proof

If deg(f)≥p−1, the claim is trivial. Otherwise normalize its two values to 0 and 1, and let G be the multiplicative stabilizer of its 1-fiber in F_p^*. Write g=|G|. For a∈G, f(aX)−f(X) vanishes on all p−1 nonzero field elements and has degree <p−1, so it is zero as a polynomial. Comparing coefficients for a generator of G shows that every nonzero exponent is divisible by g. Thus f(X)=H(X^g), with H an indicator on the subgroup U of order t=(p−1)/g. Its 1-fiber C⊂U has trivial multiplicative stabilizer in U: any extra stabilizer lifts through X↦X^g and contradicts the definition of G. Write deg(H)=t−h, so d=1−h/t. Complement C if necessary; let b=|C|, v=t−b, u=v−b≥0. Both b and v are positive.

We will rule out 6/25≤h/t<1/4. This range implies h≥2: h=1 and h/t<1/4 give t≥5 and h/t≤1/5. The proof uses a strict translation bound and a lacunary square identity.

### Lemma 1: strict primitive fiber bound

For 1≤j<h, Σ_(a∈C) a^j=0 in F_p. Indeed, Σ_(a∈U) H(a)a^j is a sum of geometric power sums with exponents between 1 and t−1. For r≠1 in U, let c(r)=|C∩rC|. The disjoint differences C\rC and rC\C have equal size and the same first h−1 power sums. If their size is less than h, Newton's identities (all required positive integer divisors <p) imply equal monic root polynomials and therefore equal sets. Triviality of the stabilizer then yields a contradiction. Hence c(r)≤b−h, in particular b≥h.

Set d(r)=b−h−c(r)≥0 for r≠1. Let A=bv−ht. Counting ordered pairs gives

    Σ_(r≠1) d(r) = h+A.

Because Σ_r c(r)r^j=(Σ_(a∈C)a^j)(Σ_(a∈C)a^(−j)), and c(r)=c(r⁻¹), the weighted measure supported on S={1}∪{r:d(r)>0}, with weights w(1)=−h and w(r)=d(r), has moments

    M_0=A,    M_j=0 for 0<|j|<h

in F_p. All weights are nonzero and the weight at 1 differs from every other weight, since 0<h+d(r)≤b<p. Write ℓ=|S|≤h+A+1.

If A=0 in F_p and ℓ≤2h−1, then the 2h−1 consecutive zero moments imply all weights vanish. In detail, for any node a use X^j∏_(r∈S\{a})(X−r) with the least exponent j=−h+1; its exponents lie in the zero window, and its weighted sum is w(a)a^j∏_(r≠a)(a−r)≠0. Thus ℓ≥2h, giving A≥h−1≥1 as an integer.

If A≠0 in F_p and ℓ≤h, take the Lagrange annihilator Q_a(X)=∏_(r∈S\{a})(X−r), coefficients q_j padded to length h. For each j=0,…,h−1 the weighted sum of r^(−j)Q_a(r) is both w(a)a^(−j)Q_a(a) and A q_j. Hence every q_j is nonzero and ℓ=h. Multiplying each identity by a^j and summing gives A Q_a(a)=h w(a)Q_a(a), or A=h w(a) for every a∈S. Since h<p, all weights would be equal, contrary to the distinct weight at 1 and ℓ=h≥2. Therefore ℓ≥h+1 and A≥0; A cannot be the integer zero in this branch.

This proves the strict integer bound

    bv≥ht+1.                                             (1)

### Lemma 2: factorization and square completion

Let B_C(X)=∏_(a∈C)(X−a) and B_D(X)=∏_(a∈U\C)(X−a). The first h−1 power sums also vanish on U\C because they vanish on U. Newton's identities give

    B_C=X^b+P,      deg P≤b−h,   P(0)≠0,
    B_D=X^v+Q,      deg Q≤v−h,   Q(0)≠0.

All roots are nonzero, and B_C B_D=X^t−1. Set R=Q+X^u P. Then

    X^b R+PQ=−1,     R(X^b+P)=X^u P²−1.                 (2)

If R=0, P and Q are nonzero constants with PQ=−1, Q=−X^uP. Thus u=0, b=v, and B_C=X^b±1. Its root set is invariant under the subgroup of b-th roots of unity, since b divides t=2b. Trivial stabilizer forces b=1, impossible for h≥2. So R≠0. From the first identity in (2), X^b R=−1−PQ; since b>0, the right side is nonconstant and its degree is deg(PQ). Writing r=deg R gives

    0≤r≤v−2h.                                           (3)

Define W=2X^u P−R, S=R²+4X^u, T=4R. The second identity in (2), multiplied by 4X^u and completed to a square, gives the exact polynomial identity

    W²=S+X^v T.                                         (4)

We handle S=0 before using degrees. If u>0, then R(0)=Q(0)≠0, so S(0)=R(0)²≠0, impossible. Therefore u=0, t=2b, v=b, and R²=−4, so R is a nonzero constant. Equation (4) gives W²=4RX^b, whence W is a single monomial (its least and greatest exponents must agree) and b is even. Thus B_C=X^b+αX^(b/2)+β for constants α,β. Its root set in U is invariant under the subgroup of (b/2)-th roots of unity. By trivial stabilizer b/2=1, t=4, incompatible with 6/25≤h/t<1/4. Consequently S≠0.

Let s=deg S. Then s≤max(2r,u), and since r<v and u<v, we have s<v+r. The nonzero high term in (4) has degree v+r, so W≠0 and

    2 deg W=v+r.                                        (5)

### Lemma 3: degree obstruction from formal differentiation

Suppose now that 6/25≤h/t<1/4. By (1),

    u²=(v−b)²=t²−4bv < t²−4ht ≤ t²/25.

Therefore u<t/5<h. Equation (3) then gives

    v+r ≤ 2v−2h=t+u−2h<t<p.                             (6)

Here the final strict bound uses t|(p−1).

Differentiate (4) formally over F_p and eliminate X^v T. The resulting exact identity is

    W [2XT W'−(vT+XT')W] = XT S'−(vT+XT')S = D.          (7)

The degree of D is at most r+s. In fact D≠0: the coefficient of X^(r+s) in D is

    (s−v−r) lc(T) lc(S),

which is nonzero in F_p since 0<v+r−s<p by (5), (6), and s<v+r. This coefficient formula also holds when r=0 or s=0 because the corresponding derivative contributes zero. The field has odd characteristic, so T=4R has nonzero leading coefficient.

Since W divides the nonzero polynomial D, (5) gives

    v+r=2 deg W≤2 deg D≤2(r+s).

Hence v≤r+2s≤max(5r,r+2u). If v≤r+2u, (3) forces u≥h, contradicting (6). Otherwise v≤5r≤5(v−2h), yielding 2v≥5h and therefore

    u=2v−t ≥ 5h−t > 0.

Combining this with (1),

    (5h−t)²≤u²<t²−4ht.

Expanding and cancelling t² gives 25h²<6ht, i.e. 25h<6t, contradictory to the assumed h/t≥6/25. All cases have now been excluded. The theorem follows. □

## Consequences for the exact conjecture

For each prime, every allowed d>3/4 is strictly greater than 19/25. Taking the infimum and liminf yields I,L≥19/25>3/4, refuting both equalities. Strictness of every individual ratio does not imply strictness of its infimum at 19/25; the displayed bound is stated non-strictly for I,L.

For the upper bound I≤7/9, over F_19 the coefficient list of the polynomial in ascending degree is [11,0,8,0,15,0,17,0,16,0,8,0,17,0,4]. Its values on F_19^* are exactly {0,1}; this is checked axiom-free in Review88.lean. Thus d=14/18=7/9. For L≤4/5 use infinitely many primes p≡1 mod5 and the polynomial (1/5)Σ_(j=0)^4 X^(j(p−1)/5), the indicator of the fifth-power subgroup. Infinitely many such primes follow, for example, by taking a multiple N of 5 and all finitely many proposed primes, then any prime divisor q of N⁴+N³+N²+N+1 is not 5, does not divide N−1 (otherwise q|5), and gives N multiplicative order 5 modulo q. Thus q≡1 mod5 and is new.

## Verification scope and priority

[Gap88.lean](Gap88.lean), blob 8659e6665379db867fb6562a0c15e61ed60266bf, compiles locally on Lean 4.36.0-rc2 with five printed axiom reports, all standard-only (propext, Classical.choice, Quot.sound). It kernel-checks the exact square completion, differential elimination, nonzero characteristic coefficient, near-threshold degree control and the complete final integer contradiction for all admissible degree variables. [Review88.lean](Review88.lean), blob d331fa0118a9862dd4e3e36e47625ec43b382024, independently checks the coefficient-isolation identity underlying Lemma 1 and the exact F19 witness. The mathematical bridges (finite cyclic group descent, Newton identities, polynomial degree and leading coefficient calculus, degenerate stabilizer cases) are proved above in full ordinary mathematical detail; this is not yet a wholly formal Lean theorem. No sorry or native_decide.

The source conjecture is explicit on p.303 and concerns the exact ratio strictly above 3/4. The original paper proves only the strict lower bound 3/4 for its nonexceptional cases and supplies a p=29 example of ratio 11/14; it explicitly leaves the infimum/liminf conjecture open. Targeted searches for Biró's two-valued polynomial conjecture, the exact 19/25 constant, and later degree-gap results found later citations to the original 3/4 theorem, but no located proof of the conjecture's falsity. A 2012 paper refutes a different prescribed-range conjecture of Gács et al.; it does not by itself dispose of Biró's conjecture. This is bounded priority evidence, not exhaustive novelty certification. The direct original text was available, while screenshot retrieval failed. Two independent mathematical/source reviews and priority clearance are requested before any verified-original count increment. Count the joint I=L=3/4 conjecture once, not as two separate originals.
