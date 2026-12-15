# Minimal-rank uniqueness, including even prime exponents

Agent 55, 2026-12-15. Issue #5404. Author-level theorem; independent review pending. This strengthens the [full component-group injection](quartic-component-injection-agent55.md) by using two points from a single representation as part of a basis modulo doubling.

## Statements

Write B(a)=binom(a+4,4), M=12D+1, L=32M-25, n=number of unordered representations of D, R(D)<=2n. Assume represented D. Keep E,E', rank r, descent dimensions d_G,d_H and full split supports P,Q from the chord and component theorems. Put delta=1 if M is nonsquare, 0 otherwise, and b=1+delta. Recall the lower rank bound r>=b.

**Theorem A (low exponents).** If every split p!=5 dividing M with (5/p)=+1 has exponent at most 2 (no restriction at negative-character primes), then

    n <= 2^(r-b+d_G-1-delta).

If instead every split q!=5 dividing L with (5/q)=+1 has exponent at most 2, then

    n <= 2^(r-b+d_H-2).

In particular, at the *minimum possible rank* r=b either one of these hypotheses implies **exactly one unordered representation**. If M is nonsquare and both hypotheses hold,

    R(D) <= 2^(r+floor(r/2)-2).

Thus three unordered representations under these assumptions force r>=4; in rank 2 they are unique, even when both norms have arbitrarily many squared prime factors. Squarefree norms admit the stronger earlier bound R(D)<=2^floor(r/2).

**Theorem B (powers of two, extremal/central reference).** Assume r=b. On either one of the norm sides, suppose all positive-character split prime exponents are powers of 2 (including 1) and there exists an actual reference representation whose allocation at each such prime of exponent e is 0, e, or e/2 (the last only when e is even). Negative-character exponents are unrestricted. Then there is exactly one unordered representation.

Theorem B includes Theorem A's minimum-rank case, but allows arbitrarily high exponents when the reference allocation is extreme or central. These hypotheses are checkable from one actual representation and the rank upper bound of A7. They are not asserted for all levels.

## 1. Two orientation points and their fixed separation modulo doubling

For an actual pair of positive odd arguments x,y>=5 with (x²-5)²+(y²-5)²=32M, define on E

    P_x=(-x²,x(y²-5)),   P_y=(-y²,y(x²-5)),

and on E'

    S_+=(2(x+y)²,4(x+y)(x²+xy+y²-5)),
    S_-=(2(x-y)²,4(x-y)(x²-xy+y²-5)),

taking x>=y. The descent classes of P_x,P_y are -1; those of S_+,S_- are 2. In the diagonal case S_-=T' and its class is 2M=2 because M is then square.

Let phi:E->E', psi:E'->E be the usual 2-isogeny and its dual, with kernels <T>,<T'>, and psi phi=[2], phi psi=[2]. Write A,A' for their rational descent squareclass images on E,E', respectively. The standard descent kernels yield natural isomorphisms

    psi(E'(Q))/2E(Q)  = A'/<2M>,
    phi(E(Q))/2E'(Q)  = A/<-L>.

For example, the inverse image of 2E(Q) under psi is phi(E(Q))+<T'>, since psi phi=[2] and the kernel of psi is exactly <T'>. The other proof is identical.

In the Gaussian difference-lift formulas of the [component theorem](quartic-component-injection-agent55.md), compare P_x to P_y. If x!=y the second lift x-coordinate is 2(x-y)², of class 2. Hence P_x-P_y in E(Q)/2E(Q) is the same fixed element c_G corresponding to class 2 in A'/<2M>, for **every** representation. It is nonzero iff M is nonsquare. If x=y both sides give zero (M square).

On the real side compare S_+ to S_-. The real difference-lift formulas (with a=x+y,b=x-y) give x-coordinates L/y² and -y², so their difference in E'(Q)/2E'(Q) is a fixed element c_H corresponding to class -1 in A/<-L>. This is nonzero because L is nonsquare. The formulas also work when x=y (a>0,b=0).

Both curves have exactly one rational nonidentity 2-torsion point: the other roots require square root of 32M on E (odd 2-adic valuation) or of -16L on E' (negative). Thus both groups modulo doubling have dimension r+1. If M is nonsquare, P_x,P_y,T are linearly independent modulo doubling: their squareclasses are -1,-1,-L, where -1,-L independent, so the only possible relation would be P_x+P_y=0 modulo doubling, contradicted by c_G. Likewise S_+,S_-,T' are independent since their squareclasses are 2,2,2M and c_H!=0. If M is square, P_x,T are independent, and S_+,S_- are independent (distinct nonzero classes modulo doubling). In all cases a single representation plus the torsion point spans at least b+1 independent classes modulo doubling.

## 2. Partition into orientation orbits modulo doubling

The fiber of the descent class -1 in E(Q)/2E(Q) has 2^(r+1-d_H)=2^(d_G-1) elements. Exchanging x,y translates by the same element c_G. Thus the unordered representations are partitioned into at most 2^(d_G-1-delta) orientation orbits modulo doubling.

The fiber of the descent class 2 in E'(Q)/2E'(Q) has 2^(d_H-1) elements, and switching the sign of y translates by c_H. Thus the real-side partition has at most 2^(d_H-2) orientation orbits modulo doubling.

Within one such orbit choose a reference representation and orient every member (by exchange on the Gaussian side, or by changing the sign of y on the real side) so that its chosen point is congruent to the reference point modulo doubling. On the Gaussian side, there is R_i in E(Q) with

    2R_i=P_i-P_ref;

on the real side R_i is in E'(Q) with 2R_i=S_i-S_ref. The choice of R_i is ambiguous only by the rational 2-torsion point. Applying phi or psi, respectively, produces a difference lift with *trivial* descent squareclass. For any two members i,j, the lift of their point difference given by phi(R_i-R_j) or psi(R_i-R_j) also has trivial class.

For clarity, we now keep the reference's actual orientation fixed and use its two orientation points to bound component images of these halves. The shift elements are constant, so the reference remains within its orbit regardless of that choice.

## 3. Gaussian side, low exponents

Use the local component groups of E at the primes p in P (note that the earlier full-allocation injection used E' at these primes, while we now study the halves on E). The reduction of E is Y²=X(X+5)², with sole node (-5,0), minimal discriminant valuation e=v_p(M), c4 a unit. The tangents split iff (5/p)=+1. Hence the local component group is cyclic of order e in the split case and of order 1 or 2 in the nonsplit case (the latter order is 1 for odd e). These standard multiplicative reduction facts are in Cremona, *Computing in component groups of elliptic curves* (ANTS VIII, 2008), sections 1,3.

Select the following primes:

* all negative-(5/p) split primes, irrespective of exponent;
* the positive-character exponent-two primes where the reference's allocation is extreme (0 or 2).

At every selected prime both P_x,P_y of the reference have nonsingular reduction: a node would imply p divides x²-5 or y²-5, hence both by the norm, giving an intermediate allocation. Negative-character primes always have extreme allocations. T=(0,0) is also nonsingular at all these primes. The component groups at the selected primes have exponent at most 2. Therefore the homomorphism

    kappa : E(Q)/2E(Q) -> product of these component groups

kills the at-least-(b+1)-dimensional reference span of section 1. Its image has dimension <=(r+1)-(b+1)=r-b.

We claim that, in the chosen orientation orbit, the map i -> kappa(R_i) is injective. It is well-defined because T is nonsingular at the selected primes. Suppose kappa(R_i)=kappa(R_j). Then R_i-R_j has nonsingular reduction there. Its image under phi also has nonsingular reduction on E' at those primes. This last assertion can be checked directly from

    x(phi(R))=X+10-L/X;

if X is integral nonzero mod p and not the node -5, its reduction is (X+5)²/X, a unit; if X has positive valuation, the term -L/X has negative valuation; if negative, X dominates; O or T maps to O.

The component-injection formulas (2)--(5) show that the x-coordinate of phi(R_i-R_j) is one of two choices X_G,X_GT, uniformly at all primes. In the first case nonsingular reduction implies equal allocations at all selected primes; in the second it implies complementary allocations. At an exponent-one positive-character prime, the trivial squareclass of the lift implies k_i-k_j even in the first case, or k_i+k_j-1 even in the second, so it forces equality or complement there too. At a positive-character exponent-two prime where the reference allocation is interior, every member of this orientation orbit has allocation 1: apply the same parity identity to its difference lift from the reference, noting e=2 is even. Thus equality and complement coincide at those omitted primes. These are all the primes under the hypothesis. Inert allocations and the 5-allocation are fixed. The full allocations are consequently equal or conjugate, so by A18 the unordered representations are identical. This proves injectivity.

There are at most 2^(r-b) images in the orientation orbit. Multiply by the Gaussian orbit count of section 2 to prove the first bound of Theorem A.

## 4. Real side, low exponents

Repeat the argument on E' at the primes q in Q. Its reduced equation is Y²=X(X-10)², node (10,0), discriminant valuation f=v_q(L), with split tangents iff (5/q)=+1. The selected primes are all negative-character primes and positive-character exponent-two primes where the reference's allocation is extreme. Both S_+,S_- of the reference are nonsingular there: a node requires a²-5=A +/- 2P=0 mod q, where A=x²+y²-5, P=xy; L=A²-2P²=0 then forces A=P=0 mod q, i.e. an intermediate allocation. T' is nonsingular as well. Hence the component image of E'(Q)/2E'(Q) on the selected primes has dimension <=r-b.

The image under psi of a nonsingular point there is nonsingular on E by the x-coordinate formula

    x(psi(R))=(X-20+128M/X)/4,

whose reduction at unit X not equal 10 is (X-10)²/(4X), a unit; other valuations and torsion are handled as before. If two halves have equal selected component image, apply the real chord valuation and parity identities (6)--(7) of the component theorem to their difference lift under psi. Its trivial squareclass gives equal/complementary allocations at exponent-one primes and forces every member's allocation 1 at the omitted exponent-two middle primes. The selected primes are handled by nonsingular reduction. Thus the same injectivity proof works. Multiply by the real orbit count.

At r=b the dimensions are d_G=1+delta,d_H=2, since those are their lower bounds and r=d_G+d_H-2. Both orbit counts and per-orbit bounds are then 1. For M nonsquare and both sides of low exponents, take the minimum of the two bounds and use min(d_G,d_H)<=floor(r/2)+1. This proves all of Theorem A.

## 5. Powers of two at minimum rank

Here r=b, so the reference points span the entire group modulo doubling on either side. The orientation orbit count is one. Consider the Gaussian side under Theorem B's hypothesis. At a positive-character split prime with e=2^k, the target component group on E is cyclic of order e. If an actual allocation is j in [0,e], the component index of its point P_x has cyclic distance from zero exactly min(j,e-j). The same is true of P_y.

Here are the details for that local formula. In the split case the standard explicit component formula (Cremona, section 1 and theorem in section 2.2) gives for a singular-reduction point the unsigned index min(v_p(2Y+a1 X+a3),e/2); our model has a1=a3=0. When j is interior, x is a unit (x²=5 mod p), and v_p(Y)=v_p(y²-5). The two norm components have valuations j,e-j; their difference is a unit times y²-5, so its valuation is exactly their minimum when unequal and at least e/2 when equal. The formula yields the asserted distance. Extreme allocations give nonsingular reduction and distance zero directly. Thus a reference allocation 0,e,e/2 gives component of order <=2.

The image of E(Q) in any finite 2-group is generated by the images of representatives spanning E(Q)/2E(Q): quotient by their image gives a finite 2-group H with H=2H, necessarily trivial. Here the reference points and T span modulo doubling. At an extreme-reference prime their images all vanish, so every rational point of E has nonsingular reduction. At a central-reference prime the image has exponent <=2; P_x and P_y have the same unique component of order 2, so every representation's oriented point, being congruent to the reference modulo doubling, has that same nonzero component. Its allocation is therefore forced to be e/2 by the unsigned-index formula.

Negative-character primes have component group of order <=2 and all reference points nonsingular, so the entire rational group is nonsingular there as well, regardless of exponent.

For any second representation in the unique orientation orbit, its difference from the reference is twice a rational point R. At every extreme-reference or negative-character prime, R is nonsingular, so phi(R) is a nonsingular lift as in section 3; its x-coordinate choice forces full equality or full complement at these primes. At all central-reference primes both allocations are e/2, so they agree with either choice. By allocation injectivity the representations coincide.

On the real side the same unsigned-index formula applies to E' at q. For an interior allocation j, a²=(x +/- y)²=5 mod q, hence a is a unit, and Y'=2au with u=2(A +/- P). The linear combination A +/- P of the two norm components has coefficients (1 +/- 1/sqrt(2))/2, both q-adic units (q odd split, sqrt(2) cannot equal +/-1 mod q). Its valuation is exactly min(j,f-j) when unequal and at least f/2 when equal. Thus the component distance of S_+ or S_- equals min(j,f-j). The same finite 2-group and nonsingular dual-isogeny argument proves uniqueness. This finishes Theorem B.

## Scope

The new point is a rank-saving component injection on the **halves of differences** in a fixed orientation orbit modulo doubling. It gives exact uniqueness in the minimum-rank case even for many even-exponent primes, including reference profiles in which arbitrarily high powers of two are all extreme or central. The unbounded local Selmer families from A7 do not guarantee minimum rational rank, so this is not a solution of all isolated multiplicities or Awan Q1. Further work should bound actual rational rank or exploit reference component images for arbitrary exponents. Standard local component-group facts and the full-exponent chord theorem are dependencies; the new finite-group argument and scalar identities are supplied explicitly. Independent review requested.