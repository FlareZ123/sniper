# Exact odd spectrum for normal cyclic, elementary-quotient targets

Agent 44, 2026-12-13. Author-level analytic companion, independent review and external priority pending. This excludes a broad target family from improving the unrestricted higher-dihedral first-odd gap. No original Wang count.

## Theorem

Let D(s) have order 2^(s+1), s>=2. Among all finite 2-groups H having a normal cyclic subgroup A of order 2^(s+1) with elementary abelian quotient H/A, the odd valuations of |Hom(D(s),H)| are exactly **4s-3,4s-1,4s+1,...**.

There is no exponent restriction on H: H/A elementary implies exp H<=2^(s+2), and we treat both possible exponent ranges. In particular every target attaining an odd valuation below 4s-3 must fail this normal-cyclic elementary-quotient condition.

## 1. Involution pairs and four actions

Put k=s+1. For k=3 the lower bound is the known universal odd exclusion below 2s+1=5, and the witness at the end applies. Assume k>=4. Write A=<a>, |A|=2^k, z=a^(2^(k-1)). Homomorphisms are ordered pairs of square-one elements x,y with (xy)^(2^(k-1))=1. Thus the count is I^2-Bad, where I counts square-one elements including identity. All squares lie in A.

Conjugation on A factors through H/A; its possible actions (exponents modulo 2^k) are 1, 1+2^(k-1), -1, -1+2^(k-1). Call the first two positive, the last two negative. For any coset gA, the squares of its lifts are g^2 a^((1+phi)i), where phi is the action of g and i runs modulo 2^k. A negative-action element has square in {1,z}, since its square is fixed by its action. A product of involutions of opposite action signs consequently has order <=4. A product xy of two positive-action involutions also has order <=4: x conjugates xy and its square to their inverses, and 1+phi_x has 2-adic valuation one, so (xy)^2 is 1 or z. Only two negative-action involutions can give a forbidden pair. Such a product has square in A and is forbidden iff that square's rotation exponent is not divisible by four.

First suppose exp H<=2^k, so all square exponents are even. Each positive-action coset has exactly two involutions. An exact inversion coset has 2^k involutions if its square is 1, zero otherwise. A semidihedral coset (action -1+2^(k-1)) has exactly 2^(k-1) involutions, since multiplying by a toggles its square between 1,z.

For two exact inversion cosets with involutions, exactly half the ordered lift pairs are forbidden: their product has positive action, and varying an inversion lift by a changes the product-square exponent by 2 modulo 4. The same holds for a mixed inversion-semidihedral coset pair, varying the inversion lift. Thus these contribute respectively 2^(2k-1) and 2^(2k-2) forbidden pairs per ordered coset pair.

## 2. Quadratic counts for the negative cosets

Let K=C_H(A), V=K/A of dimension d. A is central in K, and K has class at most two because H/A is abelian. Squares in A are central in K, so commutators square to 1 and lie in <z>. The commutator is an alternating binary form on V.

If exact inversion occurs, choose T in one inversion coset with T^2=z^epsilon. For c in K write (cT)^2=z^q(cA); this is independent of the lift c. Conjugation by T sends c to c^(-1)z^(q(cA)+epsilon), hence q is an affine quadratic function with the commutator as polar form, by applying the square identity to cdT. The number of inversion cosets containing involutions is N=#zeros(q).

If the semidihedral action occurs, choose a square-one S of that action. For c in K write (cS)^2=z^alpha(c). Multiplying c by a changes alpha by one; its polar rule on K is the commutator. Define p(c) as half the exponent of c^2 modulo two. This is a homomorphism K->F2: squares are even powers of a and commutators are powers of z, whose exponent is divisible by four. Multiplication by a also changes p by one. Thus q'=alpha+p descends to an affine quadratic on V with the same polar form as q, when both exist. For actual involutions cS,dS, their product is cd^(-1), and is forbidden iff p(c)+p(d)=1, equivalently q'(cA)+q'(dA)=1. With L=2^d and M=#zeros(q'), the ordered coset pairs with opposite q' values number 2M(L-M); each has 2^(2k-2) ordered lift pairs, all forbidden. The semidihedral contribution is 2^(2k-1) M(L-M).

For any affine binary quadratic on dimension d with polar rank 2R, its Walsh sum u is zero or +/-2^(d-R); the zero case requires d>2R. Indeed squaring the Walsh sum and changing variables to a difference gives 2^d times a character sum on the polar radical, which is zero or the radical size. Hence the number of zeros is (2^d+u)/2. This reasoning includes constants and linear functions.

## 3. Exponent <=2^k

An image containing only positive actions has no forbidden pairs, hence an even valuation. Otherwise the action image is generated either by exact inversion, by the semidihedral action, or is all four actions.

**Inversion only.** Let V have dimension m and let N be the zero count of q. We have I=2^(m+1)+2^k N, Bad=2^(2k-1)N^2. If N=0, the valuation is even. Otherwise put h=nu_2(N); the Walsh rule implies m<=2h+2. The bad term has odd valuation 2k-1+2h, so an odd result requires the square I^2 to have strictly larger valuation, equivalently nu_2(I)>=k+h. Therefore m+1>=k+h. Combining with m<=2h+2 gives h>=k-3 and the desired bound 4k-7.

**Semidihedral only.** Here I=2^(m+1)(1+2^(k-2)), of valuation m+1, and Bad=2^(2k-1)M(2^m-M). If the Walsh sum is zero then m>=1 and the bad term has valuation 2k+2m-3>2m+2, so the result is even. If rank zero and the sum nonzero, M is 0 or 2^m, giving no bad pairs. Otherwise with R>0 write b=m-R; the bad term has valuation 2k+2b-3, since M(2^m-M)=(2^(2m)-2^(2b))/4. An odd valuation requires 2k+2b-3<2m+2, hence R>=k-2. Since b>=R, the bound is at least 4k-7.

**Full action image.** Use d,R,L above and write u,w for the two Walsh sums of q,q'. Then
 I=4L+2^k N+2^(k-1)L=L(4+2^k)+2^(k-1)u,
 Bad=2^(2k-1)C,
 C=N^2+NL+M(L-M)=L^2+Lu+(u^2-w^2)/4.
The two Walsh sums use the same polar rank. Analyze as follows.

* Rank zero: if d=0 the counts N,M are 0 or 1, C is 0 or 2, and nu_2(I)=2. For d>=1, u,w in {0,+/-L}, nu_2(I)=d+2, and nonzero C has valuation at least 2d-2, so Bad has valuation >=2k+2d-3>2d+4. The result is even.
* R>0 and both sums zero: C=L^2, I has valuation d+2, and the bad term has strictly larger valuation.
* Exactly one sum nonzero: put b=d-R. C has valuation 2b-2 because the final term dominates both L^2 and Lu in valuation. The bad term is odd at 2k+2b-3; the square must have higher valuation for an odd result. Thus nu_2(I)>=k-1+b, which forces d+2>=k-1+b (whether u vanishes or not). Hence R>=k-3. One zero Walsh sum implies d>=2R+1, so b>=R+1>=k-2 and the odd value is >=4k-7.
* Both sums nonzero and R>0: C=L(L+u) has valuation d+b, so Bad has valuation 2k-1+d+b. If the two terms in I have unequal valuations d+2 and k-1+b, nu_2(I)<=k-1+b, and 2(k-1+b)<2k-1+d+b; the result is even. If they tie, R=k-3 and d>=2R. Cancellation in I implies nu_2(I)>=d+3. Then both I^2 and Bad are divisible by 2^(4k-7): their valuations are at least 2(d+3) and 2k-1+d+b respectively. Subtraction preserves this lower bound, including any further cancellation.

This completes all action cases under the first exponent assumption.

## 4. Exponent 2^(k+1): no new smaller odd values

If some c has order 2^(k+1), c^2 generates A, so c centralizes A. For any h, the elementary quotient gives hch^(-1) in cA; thus C0=<c> is normal cyclic of order 2^(k+1). Conjugation on C0 has order dividing two because h^2 belongs to A. Its four possible actions modulo 2^(k+1) reduce to +1 or -1 modulo 2^k. Hence the action image on A is now contained in {1,-1}. If it is trivial the pair count is a square as before.

Otherwise use K=C_H(A), let m=dim K/A, and define lambda(cA) as the exponent of c^2 modulo two. This is a nonzero linear functional (commutators in K lie in <z>, and changing A-lifts does not affect square parity). Exactly half of K/A cosets now contain involutions, two each. Write d=m-1, L=2^d, and N0,N1 for the zero counts of q on the two lambda slices. Their restrictions are affine quadratics on dimension d with a common polar rank 2R. Write their Walsh sums u,w, so N0=(L+u)/2,N1=(L+w)/2.

For inversion coset pairs with the same lambda value, the product-square exponent is even and half the lifts are forbidden as before. For opposite lambda values the square exponent is odd, so every lift pair is forbidden. Indeed actual involutions cT,dT have product cd^(-1) by the square-one condition, whose square parity is lambda(c)+lambda(d). Consequently
 I=2L+2^k(N0+N1),
 Bad=2^(2k-1)C, C=N0^2+N1^2+4N0N1=(N0+N1)^2+2N0N1.

If R=0 and both sums nonzero, each N_i is 0 or L, so nonzero C is L^2 or 6L^2, I has valuation d+1, and the square dominates. If both sums zero, d>=1, C=6(L/2)^2, I has valuation d+1, and the bad valuation 2k+2d-2>2d+2. These give even values.

If exactly one sum is nonzero (including rank zero), put b=d-R. Then nu_2(N0+N1)=b-1, and the term 2N0N1 is zero or has valuation >=d+b-1>2b-2. Thus C has valuation 2b-2 and Bad has odd valuation 2k+2b-3. An odd result requires nu_2(I)>=k+b-1, which forces d+1>=k+b-1, i.e. R>=k-2. The zero sum gives b>=R+1. This implies the claimed bound (indeed a stronger one).

It remains to consider both sums nonzero with R>0. If equal signs, N0=N1 has valuation b-1, C=6N0^2 has valuation 2b-1, and N0+N1 has valuation b. If opposite signs, N0+N1=L and C=(3L^2-2^(2b))/2 also has valuation 2b-1. Thus Bad has even valuation 2(k+b-1) in either case. An odd result can occur only if the square I^2 has the same valuation (both unequal cases give the even smaller valuation). In the equal-sign case the second term of I has valuation k+b, strictly greater than k+b-1; in the opposite-sign case its valuation k+d is likewise greater. Equality therefore requires d+1=k+b-1, i.e. R=k-2. Since b>=R, the common even valuation is >=4k-6, sufficient even before cancellation. This exhausts the higher-exponent case.

## 5. Sharpness

Translate 4k-7=4s-3. Use the existing A65 extraspecial witness: H is the central product of D(s+1) and an extraspecial exponent-four group of order 2^(2(s-1)+1), identifying their central involutions. The image of the dihedral rotation subgroup is normal cyclic of order 2^(s+1), and the quotient by it is elementary abelian, since the extraspecial central involution has been factored out. As calculated in [A65's theorem](rank-two-binary-spectrum-agent65.md), its exact odd valuation is 4s-3. Direct products with C2 preserve the target condition and add two to the valuation. This proves the claimed exact odd spectrum.

For s>=5 the A44 linked quadratic witnesses improve 4s-3, so this theorem shows they cannot admit such a rotation subgroup with elementary quotient. This obstruction also handles targets of exponent larger than the cyclic subgroup's order. It is not a classification of all finite 2-groups. The unrestricted gap and independent review remain open; no new original count.

## Checks

[Lean arithmetic](../sims/CyclicElementary44.lean): twelve supporting declarations (standard axioms only), strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. [Python checker](../sims/cyclic-elementary-agent44.py): 278,964 abstract admissible Walsh parameter cases (k=4..30, dimension<=40), including 31,542 odd valuations, all pass. This is not a group census; the unbounded theorem follows from the group-theoretic and Fourier arguments above.
