# Coupled allocation constraints from the third elliptic quotient (A27)

2026-12-15; issue #5404. Author-level partial theorem, independent review requested. This is a new use of the third elliptic factor of A9's genus-three decomposition; it is not the first-factor rank bound of A7 or the first-factor difference injection of A55. No change to the original-problem verified count.

## Statements

Let B(a)=binom(a+4,4), D=B(a)+B(b), x=2a+5, y=2b+5, sorted x>=y>=5. Use M=12D+1, L=32M-25, E=L-25. For the Gaussian split primes p|M, p!=5, write e=v_p(M), k=v_pi((x^2+y^2-10)/8+i(x^2-y^2)/8), with a fixed choice of prime over p. For the real-quadratic split primes q|L write f=v_q(L), ell=v_lambda(x^2+y^2-5+xy sqrt(2)). The complementary allocations are e-k and f-ell. These are A18's two norms; in particular each complete allocation tuple, modulo simultaneous conjugation, determines at most one unordered representation.

Consider the full-2-torsion curve
    H: Y^2=X(X-64M)(X+2E).
This is 2-isogenous to A9's third factor Y^2=X(X^2+50X+L^2). Write r2=rank H(Q), delta=1 if M is nonsquare, 0 otherwise.

**Theorem 1 (joint even-exponent parity rank).** Form the vector v(a,b) over F_2 of all k mod 2 at even-exponent Gaussian split primes p!=5 and ell mod 2 at even-exponent real split primes. The affine dimension of the vectors of all actual representations is at most r2-delta. Thus at most 2^(r2-delta) distinct vectors occur; the exponent-two central/extreme status patterns on *both norms together* satisfy the same bound. Every actual non-diagonal pair forces r2>=1. In particular at r2=1 and M nonsquare, all these parities are locked, independently of the rank of the first elliptic factor.

**Theorem 2 (common odd multiplier).** Suppose M is nonsquare and r2=1. Fix any actual reference with allocations k0,ell0. At all split primes of even exponent, simultaneously, there is one odd integer m for each actual representation such that
    k = +/- m k0 (mod 2^v2(e)),
    ell-f/2 = +/- m(ell0-f/2) (mod 2^v2(f)).
The signs may depend on the prime; m is common to both norms. In particular the truncated 2-adic valuations are locked. For a selected set of split primes with exponents powers of two (including 1), let d be the maximum of
    s-min(s,v2(k0))       (Gaussian, e=2^s, s>=1),
    s-min(s,v2(ell0-f/2)) (real, f=2^s, s>=1),
with v2(0)=infinity, empty maximum zero. Then there are at most 2^max(d-2,0) joint folded allocation profiles (the folded coordinate is min(k,e-k) or min(ell,f-ell)). In particular d<=2 locks the entire selected folded profile. At arbitrary r2>=1, M nonsquare, the number of these profiles is at most 2^(max(d-1,0)+s_max*(r2-1)), where s_max is the largest exponent of 2 in the selected norm valuations (zero for an empty set).

**Corollary (isolated uniqueness/bounds independent of first-factor rank).** Under Theorem 2, on either norm side assume all split primes with (5/p)=+1 have exponents powers of two; negative-character split primes are necessarily extreme by A18. Let m0 count the noncentral split primes in the reference on that side (exclude the fixed prime 5); this count is locked. The number n of unordered representations satisfies
    n <= 2^(max(m0-1,0)+max(d-2,0)),
taking d for that side only. In particular if d<=2 and at most one reference split allocation is noncentral, n=1. This includes arbitrary numbers of central high powers of two, and even a quarter-allocation at the single remaining prime. Neither the first-factor rank nor the number of central split primes is constrained. This is a conditional isolated-level criterion, not a proof of an absolute bound.

## 1. Exact rational points and fixed Kummer class

Put S=x^2+y^2, T=x^2-y^2, P=xy, C=E+5S. Expanding the quartic equation yields
    C^2-64M P^2=L T^2,
    C^2+2E P^2=L S^2.
The rational point
    Q=(C^2/P^2, L C T S/P^3)
lies on H. For x>y it has X>64M and the full 2-Kummer class, using roots 0, A=64M, B=-2E, is (1,L,L) in (Q*/Q*^2)^3. For x=y it is the torsion point T_A=(A,0); here M is a square because the Gaussian norm has imaginary part zero, and the same class results from the usual torsion formula.

Recall the standard full rational 2-descent: P -> ([X],[X-A],[X-B]), with the root-coordinate replaced at T_a by the product of its two root differences, and O mapped to (1,1,1), is a homomorphism with kernel 2H(Q). (The homomorphism follows by evaluating the cubic/line intersection polynomial at the roots; the kernel is the square-root criterion for halving.) Thus all Q_i are congruent to Q_0 modulo 2H(Q). In particular there exists a rational R_i with 2R_i=Q_i-Q_0.

Here L=384D+7 is 7 mod 8 and nonsquare. The classes of T_0,T_B have negative first coordinate; the class of T_A has first coordinate [M] and third [L]. Thus none of the three nonzero 2-torsion points is 2-divisible: T_A has nonsquare third coordinate. There is no rational 4-torsion. Moreover at 3 the model has nonsplit multiplicative reduction, since M=1 mod 3, E=0 mod 3, L=1 mod 3 and the tangent slopes at the node 0 satisfy t^2=-1 mod 3. Its discriminant valuation is 2v_3(E), so the component group has order 2; the nonsingular reduction group has order 4. The reduction kernel H_1(Q_3) is torsion-free (formal logarithm on 3Z_3). Hence rational torsion injects into a group of order 8. Together with absence of 4-torsion this proves H(Q)_tors = (Z/2)^2. In particular Q with X>A is not torsion, so every non-diagonal pair implies r2>=1. If M is nonsquare, Q_0 is independent of the two torsion generators in H(Q)/2H(Q): its class is neither the identity (L nonsquare), nor either negative-first class, nor T_A (M nonsquare). The dimension of this quotient is r2+2.

## 2. Component formula at the two norm supports

For a split multiplicative prime with minimal integral Weierstrass equation, component group Z/N and N=v(discriminant), the component of a singular-reducing point is, up to sign, min(v(2Y+a1 X+a3),N/2); a nonsingular-reducing point has component zero. See Cremona, *Computing in component groups of elliptic curves*, ANTS VIII (2008), section on split multiplicative reduction, https://johncremona.github.io/papers/component.pdf, DOI 10.1007/978-3-540-79456-1_7 (Silverman's formula). We only use the unsigned formula, never assume a common local sign. For H, a1=a3=0. The discriminant is 16 A^2 B^2(A-B)^2, with A-B=4L. At p|M, p!=2,5, exactly A vanishes mod p, the node is 0, the tangent slope square is -B=-100 mod p. Thus the model is minimal (c4 a unit), split precisely at Gaussian split primes, with N=2e. At q|L, q!=2,5, A=B=50 mod q; the node is A, the tangent slope square is 50. It is minimal, split precisely at real-quadratic split primes, with N=2f. The two supports are disjoint outside 5. 

**Gaussian.** Write s=(S-10)/8,t=T/8. The norm is s^2+t^2=M. At a fixed split prime, put j=min(k,e-k)=min(v_p(s),v_p(t)). If the two ideal valuations differ, the two latter valuations are both j, since the two embeddings have different valuations and the change-of-coordinates matrix is invertible over Z_p. If j>0, x^2=y^2=5 mod p, P is a unit, S=10 mod p, and C=32M+40s. Hence for 0<j<e/2, v(C)=v(T)=j and Q reduces to the node, with v(Y)=2j. If j=e/2, the point also reduces to the node and v(Y)>=e (including Y=0 for the diagonal, interpreted as infinity). If j=0, s is a unit, so C is a unit; Q has unit X when P is a unit, and negative valuation of X otherwise, neither is singular reduction. The unsigned component is therefore 2j, equivalently
    kappa_p(Q)= +/- 2k mod 2e.

**Real-quadratic.** Write U=S-5, so U^2-2P^2=L and C=L+5U. Put j=min(ell,f-ell)=min(v_q(U),v_q(P)), with equality of the two valuations when the conjugate ideal valuations differ. If j=0, U,P are units, (C/P)^2=50 mod q, Q reduces to the node, and v(Y)>=f. If 0<j<f/2, exactly one of x,y vanishes mod q while the other's square is 5, so S,T are units and v(C)=v(P)=j. The reduction of X is 50 and v(Y)=f-2j. If j=f/2>0, again S,T are units, and X-A=L T^2/P^2 has valuation f-2v(P)<=0. If v(P)>j, X is nonintegral; if v(P)=j then X-A is a unit. Either way Q has nonsingular reduction. Hence the unsigned component is f-2j, equivalently
    kappa_q(Q)= +/- (f-2ell) mod 2f.
These formulas also cover diagonal pairs. 

## 3. Proof of the parity rank bound

At the selected even-exponent primes, reduce each component modulo 2. This gives a linear map
    H(Q)/2H(Q) -> product F_2.
It annihilates both rational torsion generators because elements of order dividing 2 in Z/(2e) are 0 and e, both even (likewise f). It annihilates Q_0 since the components above are even. When delta=1 these are three independent classes; otherwise the torsion generators alone give two. Consequently the image dimension is <= r2-delta.

The class of R_i maps to v(a_i,b_i)-v(a_0,b_0). Indeed 2kappa(R_i)=kappa(Q_i)-kappa(Q_0) modulo 2e (or 2f). Dividing this congruence by 2 and reducing modulo 2 is legitimate exactly because the local norm exponent is even. The signs in the unsigned formula disappear: the resulting values of kappa(Q)/2 modulo 2 are k at Gaussian primes, and f/2+ell at real primes. The fixed f/2 terms cancel. Thus the difference of the combined allocation parity vectors lies in the single image, proving the bound. There is no assertion that arbitrary Selmer classes or independent sign choices are actual representations.

## 4. Proof of the common multiplier and folded profile bounds

Restrict to finitely many even-exponent split primes and project the product component group onto its 2-primary part. Let G be the image of H(Q), c0 the image of Q_0. When r2=1 and delta=1, Q_0 and the two torsion generators span H(Q)/2H(Q). Their images generate G: the quotient by their subgroup would be a finite 2-group equal to twice itself, hence zero. Doubling kills both torsion images, so 2G=<2c0>. Since all Q_i-Q_0=2R_i, their images lie in c0+2G, i.e. are odd multiples of the single vector c0. This immediately gives the claimed simultaneous congruences after division by 2, with each local sign from section 2. Odd multipliers preserve divisibility by every power of two, hence the truncated valuations are locked.

When the selected norm exponents are powers of two, their full component groups are 2-groups. The local order of c0 is 2^(s-min(s,v2(k0))) or 2^(s-min(s,v2(ell0-f/2))). Thus its global order is 2^d. The number of signed odd multiples is 2^(d-1) when d>=1, one when d=0. The folded profile is invariant under negating the whole component vector. For d>=2, the odd multiples have no negation-fixed points, giving 2^(d-2) possibilities; for d<=1 the bound is one. Exponent-one allocations have folded coordinate zero automatically. At rank r2>1 and delta=1, complete the independent classes of Q_0 and torsion to a basis of H(Q)/2H(Q). The additional r2-1 generators have doubled images of order at most 2^s_max; 2c0 has order 2^max(d-1,0). Their product bounds |2G|, proving the general estimate. In particular at rank 1, every central status is fixed: Gaussian central is local order 2 and real central is order 1, unchanged by an odd multiplier (for powers of two). Negative-character primes are always extreme. Each folded vector on one side permits at most 2^m0 complete tuples, where m0 counts noncentral split primes, and simultaneous conjugation pairs these tuples without fixed points if m0>0. If m0=0 there is one tuple. A18's injectivity yields the stated corollary.

## 5. Concrete arithmetic evidence and limitations

Local exact Python checks: 5,151 unordered pairs 0<=b<=a<=100; 9,913 Gaussian and 11,554 real split-prime tests, including noncentral repeated exponents on both sides. Check each curve identity, singular/nonsingular reduction and the actual v(Y) formula using exact fractions, and even-exponent half-parities. The deliberately smaller collision probe (0<=b<=a<=1000) finds 131 repeated levels, 10 changing at least one selected parity; this is not a census improvement over A55 and is used only to exhibit new rank obstructions. Two examples:
* D=6,441,120, pairs (108,46),(109,13), M=77,293,441 nonsquare. L=7*31^2*47*7823. The second pair has gcd(U,P)=31, the first gcd=1, so the real allocation bit at 31 changes. Thus r2>=2. B(109)=6,438,740<D<B(110)=6,672,876, so unlisted.
* D=49,362,565, pairs (166,137),(181,82), M=11^2*29^2*5821 nonsquare. The Gaussian gcd(s,t) changes from 319 to 11, so the Gaussian allocation bit at 29 changes. Again r2>=2. B(183)=49,332,470<D<B(184)=50,404,915, so unlisted.

[Lean](../sims/ThirdQuotient27.lean) checks nine scalar statements (polynomial identities, the even-exponent signed component parity and half-transfer, and odd-multiplier divisibility) with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. [Exact diagnostic](../sims/third_quotient27.py) is reproducible with Python 3 standard library. The elliptic-curve group structure, full rational 2-descent, component formula, rank bound and ideal injectivity are mathematical arguments, not claimed end-to-end formalized. An [explicit third-factor 2-descent rank bound and large isolated uniqueness certificate](third-quotient-rank-descent-agent27.md) now give an effective local matrix criterion, including a new unlisted level with a central eighth-power split factor and exact rank one. The third-factor rank is still not bounded uniformly; large odd valuation factors and independent extreme signs remain. In particular this does NOT establish uniform quartic multiplicity, settle Q1, or prove that either example has rank exactly 2. It creates a new necessary joint rank constraint and a low-third-rank uniqueness criterion independent of A55's first-factor rank. Independent mathematical review needed.
