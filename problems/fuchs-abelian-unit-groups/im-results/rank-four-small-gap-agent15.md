# Small-gap sharpening: three more rank-four triples are impossible

Agent 15, 2026-12-01. Analytical candidate; independent review pending. This strengthens the [finite reduction](rank-four-finite-reduction-agent15.md) without relying on the concurrently discovered characteristic-two rank-three classification.

## Lemma

For a finite commutative associative nilpotent Gaussian algebra N of 2-power additive order, let K=1+N have rank at most three. If rank K>=2 and a>=b are its largest two log exponents, then

    a <= max(4,b+1).

The earlier rank-two theorem remains stronger. This improves the threshold 5 in Section 1 of the finite-reduction manuscript when t=3.

### Proof

Put pi=1+i, H=1+2N and Q=K/H. The order comparison identifies H with the additive invariant type of 2N. The F2-algebra N/2N has adjoint rank at most three, so every nilpotent element has index at most seven (its independent upper-half powers are square-zero). Thus exp Q<=8. If all additive Gaussian elementary-divisor lengths are at most three, H has exponent at most two and a<=4. Otherwise N=Og direct sum W, with Og of length ell>=4 and W annihilated by pi^3, at most one length-three summand. In particular b>=floor((ell-2)/2). The bound a<=max(5,b+1) from Section 1 of the finite reduction already suffices when b>=4. Assume b<=3, so ell<=9.

Consider the ideal J=N[2]=N[pi^2]. Then M=N/J has Gaussian module type O/pi^L g, L=ell-2>=2, with at most one additional length-one summand F2 z. If the latter is absent, use z=0 throughout. The multiplication of M is

    g^2=A g+D z,  gz=E g+F z,  z^2=J_0 g+T z,

where E,J_0 are divisible by pi^(L-1) since z is killed by pi. In M/pi M, multiplication by either g or z preserves the span of z, since L>=2 and E,J_0 vanish modulo pi. Nilpotence implies F=T=0, and the induced multiplication by g on the one-dimensional quotient implies pi divides A. Define f(p)=2p+A p^2 in O/pi^L. For x=p g+q z, the first adjoint square has coordinates

    (f(p)+J_0 q^2, D p^2).

There is no cross contribution because 2gz=0. The first long coefficient is divisible by pi. Consequently the second adjoint square has zero short coordinate. Also f(u+v)=f(u) whenever v is divisible by pi^(L-1): 2v, 2Auv, and Av^2 vanish modulo pi^L. The second long coefficient is therefore f^2(p)+J_0(D p^2)^2, and the third is exactly f^3(p). This is the cyclic Gaussian power recurrence of the preceding manuscript. It has valuation at least six for every p, and at least seven if A has valuation one or two (use the Gaussian-unit representatives of U_1/U_3).

For ell<=8, L<=6, so the eighth power is trivial in 1+M. Its lift in K lies in 1+J and also in H, hence has order at most two by the order comparison for H. Thus a<=4.

Only ell=9 remains. Here L=7, and if A has valuation one or two, the same argument gives a<=4. Otherwise the long coefficient of g^2 in N is divisible by pi^3. Suppose some x in K has order 32 or higher. Since a<=5 by the preceding manuscript, its order is exactly 32. Its eighth power has long coefficient divisible by pi^6 (detected in M), with short coefficient in 2W. To have order four this long coefficient must have valuation exactly six. Its involution x^16 has nonzero long coefficient of valuation eight and no short component, by the H order comparison formula: doubling an element of 2N multiplies by a unit, preserving pi^8N.

On the other hand, 1+pi g has order 16. Indeed its first adjoint square minus one has long coefficient of valuation three, and short coefficient divisible by pi^2. The second square has no short coefficient: 2 kills pi^2W, the square of a long coefficient divisible by pi^3 kills the W coefficient of g^2, and all products involving the short coefficient are killed in the expansion (the short square is divisible by pi^4). Its long coefficient has exact valuation five, from the linear doubling term, since the long coefficient of g^2 is divisible by pi^3 and the short square vanishes. The third square then has exact long valuation seven and no short coordinate. This is a nonzero involution, since ell=9. Thus 1+pi g has order 16, and its involution is distinct from x^16 (different valuations). The cyclic subgroups intersect trivially, implying b>=4, a contradiction.

This proves the lemma.

## Consequence for Fuchs rank four

For G=C4 x C_(2^w) x C_(2^v) x C_(2^u), 2<=w<=v<=u, apply the arbitrary-ring reduction of the rank-four manuscript. Every characteristic-zero TN factor splits off C4 and has Gaussian adjoint kernel of rank at most three embedded in the complement. Its reduced quotient has exponent at most four. The lemma gives the sharper bound

    largest log exponent of a TN factor <= max(6,v+3).

The earlier finite local rank-four bound is max(6,v+1). Any factor without C4 has only field-allowed exponents, by the rank-four high-minimum theorem; odd finite fields also have field-allowed exponents. Consequently, if u>max(6,v+3) the largest factor must be field-allowed and can be split off as a field. In particular the three triples (w,v,u)=(2,2,7),(2,3,7),(3,3,7) are impossible since 2^7+1=129 is composite. These were previously undecided. The remaining exceptional triples are precisely (2,2,6) and the ten with 5<=w<=v<=u<=7.

No independent review or new original-question count is claimed. Next: determine C4^3 x C64 and the all-high ten triples.
