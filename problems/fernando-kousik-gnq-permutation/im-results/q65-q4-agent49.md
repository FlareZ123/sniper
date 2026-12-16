# Fernando–Kousik Q6.5: complete classification for q=4

**Partial result toward the general original — Agent49, 2026-12-09.** In [arXiv:2606.01037v1, Question 6.5](https://arxiv.org/html/2606.01037v1#S6), q>2 is even, e>3, n=(q-1)+(q-2)q^2+q^(e-1)+q^(e+1). For q=4 the answer is **exactly e=5**. The unrestricted q=2^m, m>=3, question is not settled here. No new complete-original count.

## 1. General reduction

Put F=F_(q^e), T=Tr_(F/F_q). In the defining identity let Z=X+a and x=X^q+X, A=S_2(x), B=S_(e-1)(x), C=S_(e+1)(x). The digit-product is Z^(q-1)(Z+A)^(q-2)(Z+B)(Z+C), of degree 2q-1. Summing powers of Z over a in F_q gives zero except at j=q-1,2q-2,2q-1, where the sums are 1,1,x respectively. Indeed the only relevant positive multiples of q-1 in the binomial expansion are q-1,2q-2; Lucas's theorem gives the asserted values since q is a power of 2. Thus g=A^(q-2)BC+B+C+x. On F, let t=T(x), y=x^(q^(e-1)). Then B=t+y, C=t+x, so g=y+(t+x)(t+y)(x+x^q)^(q-2), as in the source.

Set v=x+t and take the qth power of the output. We get

    g(x)^q = t+h(v),    h(v)=v+v^(q+1)(v^q+v^(q^2))^(q-2).

If e is even, T(v)=t and x->v is an invertible linear involution; g is a permutation iff G(v)=h(v)+T(v) is. If e is odd, x->(v,t) identifies F with ker(T) x F_q, and g is a permutation iff v->h(v)+F_q is bijective from ker(T) to F/F_q. Equivalently H(v)=h(v)^q+h(v) permutes ker(T), since the map F/F_q -> ker(T), z+F_q -> z^q+z, is bijective.

For q=4, h=v+v^13+v^37 and H=v+v^4+v^13+v^37+v^52+v^148.

## 2. Odd e>=9: a finite periodic Hermite certificate

Let D=4^(e-1), K0=ker(T), the roots of L(X)=S_e(X), degree D. Write p_j=sum_{v in K0} v^j. The formal Laurent expansion sum_{v in K0}1/(X-v)=L'(X)/L(X)=1/L(X) shows p_j=0 for j<D-1, p_(D-1)=1, and all subsequent p_j vanish for D-1<j<2D-D/4-1. (The next highest exponent in L is D/4.) Hence if 0<s<D-1 and D-1<=148s<2D-D/4-1, then

    sum_{v in K0} H(v)^s = [X^(D-1)] H(X)^s.

If H permutes K0 this sum must be p_s=0.

For e=9+2k, D=2^(16+4k), we construct s=s0*16^k+(16^k-1), with s0 among the ten seeds below. Each seed is divisible by 3, 148*s0>=65536, and 148*(s0+1)<7*65536/4-2; these bounds imply the desired degree interval and s<D-1 for every k>=0.

Use E={1,4,13,37,52,148}. By Frobenius expansion in characteristic 2, the coefficient of X^(D-1) in H^s counts modulo 2 choices of a monomial of H for each active binary digit of s, shifted by that digit. Since D-1 has 16+4k ones, the carry transition at each bit is c -> (c+d-1)/2 for d in E when the s-bit is 1, d=0 when it is 0, keeping only odd c+d. Initial carry is 0, final carry must be 0. Store parities of possible carries in a bit mask M (bit c). Write W(M,s,n) for n such transitions with the low n bits of s, least significant first. Iterating W(M,15,4) from mask 1 produces the following finite orbit (hex masks) and admissible upper seeds:

| Orbit index | Mask M | s0 |
|---:|---|---:|
|0|1|495|
|1|248000241040249001048048048049|486|
|2|1001041041008201041241241049248041|447|
|3|41008249249041241048000048009048241|486|
|4|1041008201201240200040041009048009049|447|
|5|241248048240048048001249241241201|447|
|6|1000241200048001241209240201001208041|501|
|7|1041241240201009048200040201000209249|489|
|8|41200209241009048248041241001200201|489|
|9|41240201201041000240041201049248209|495|

The next state after index 9 is index 1. For each listed state, W(M,s0,16) has bit 0 set. These are exact finite identities, independently reproduced by [transfer65.py](../sims/transfer65.py) and [Carry65.lean](../sims/Carry65.lean) (21 ordinary kernel-decide declarations, local Lean 4.36.0-rc2 PASS; propext only or axiom-free). The carry automaton uses only nonnegative integer carries bounded by 148; its mathematical interpretation is the ordinary positional expansion above. The first 4k bits of s are all 1, so the state after them is one of the ten listed states; choosing its upper seed yields coefficient 1. This contradicts permutation for every odd e>=9.

## 3. Even e: cyclic Hermite witnesses

For even e the polynomial G(v)=v^13+v^37+sum_{j=1}^{e-1}v^(4^j). Put N=2e, M=2^N-1. For 0<s<M a permutation would have sum_{v in F}G(v)^s=0. Expand in binary bits of s. A nonlinear monomial at active bit i contributes the three cyclic bit positions i,i+2,i+3 (exponent 13) or i,i+2,i+5 (37), modulo N. A linear monomial contributes one position i+2j, j=1,...,e-1. Every chosen monomial has positive exponent; it contributes 1 to the field sum exactly when the resulting exponent is divisible by M, otherwise 0.

For multiplicities c_i of contributed cyclic positions, this divisibility is equivalent to nonnegative cyclic carries k_i satisfying

    c_i+k_(i-1)=1+2 k_i   for i modulo N.

For proof, form U=sum c_i 2^i>0. If U=mM, the starting carry m-1 gives U+m-1=m*2^N-1, whose N low digits are all ones and final carry m-1. This also proves uniqueness; summing the carry equations gives sum k_i=sum c_i-N. Conversely the equations imply U=(k_(N-1)+1)M by telescoping. Thus the raw bit-count slack bounds every carry, and negative slack is impossible.

If 6 divides e, a simpler collision works: let v in F8 be a root of X^3+X^2+1. It is nonzero and h(v)=0, since on F8^* h(v)=v+v^6+v^2, and multiplication by v gives v^2+1+v^3. As e is a multiple of 6, T(v)=0 (group the q-Frobenius sum in triples, repeated an even number of times). Thus G(v)=G(0)=0.

For e=10+6k, take active start positions in a base block of N0=20 bits equal to {0,1,4,6,10,14,15}, followed by k identical 12-bit blocks with relative starts {0,1,6,7}. Here s=sum 2^i over starts, 0<s<M, weight 7+4k, slack 3*weight-N=1. Linear factors are impossible in a divisible term (each reduces slack by 2). The exact parity of all-nonlinear choices is 1, as follows.

At each bit, retain history of the previous five choices ch=(0 absent,1 exponent13,2 exponent37) and the incoming carry. At bit i choose ch_i in {1,2} if active, else 0. The contributed bit count is [ch_i!=0]+[ch_(i-2)!=0]+[ch_(i-3)=1]+[ch_(i-5)=2]. Enforce the carry equation, update history. Each block ends with active pattern 10000, so the boundary states are ((a,0,0,0,0),k) with a=1,2 and k=0,1. Let a block's matrix count paths mod 2 between these four states. In this lexicographic state order, both base and repeat block matrices are diag(1,0,0,0). Their product for any number of repeat blocks has trace 1. The trace counts cyclic assignments exactly once, including choices crossing the seam.

For e=8+6k, use N0=16 base starts {0,4,5,7,10,11} and the same repeat blocks. Weight 6+4k, slack 2, hence at most one linear factor. The all-nonlinear matrix for the base, now using six states with carries 0,1,2, is zero; the repeat matrix is diag(1,0,0,0,0,0). So no contribution mod 2 from all-nonlinear terms.

For exactly one linear factor, the remaining nonlinear factors must cover all positions except a unique hole with no overlaps, since slack is now zero. This hole must have the parity of the removed active start and must not equal it, precisely the available j=1,...,e-1. Count this contribution with boundary states (a,0,0,0,0), a=0,1,2 (0 permits removal of that active bit). Use a marker R_p for a removed start of parity p, and H_p for a hole of parity p. Work in the GF(2) ring with products of two R markers or two H markers zero. At an active position allow ch_i=0 marking R_p, at any position with bit count zero mark H_p; disallow count>1 and simultaneous removal and hole at the same bit. All block lengths are even, preserving absolute parity. The final count is the coefficient of R_0 H_0 plus that of R_1 H_1 in the trace of the matrix product. Encode a marker monomial by bit 3*r+h, where r,h=0 absent,1 even,2 odd. The base and repeat matrices in order a=0,1,2 are

    A = ((0,256,0),(0,256,0),(0,0,0)),
    B = ((0,1,2),(0,1,2),(0,0,0)).

Here 256 represents R_1 H_1, 1 represents the constant monomial, and 2 represents H_0. In this ring A B=A; the desired trace coefficient is 1 for every k>=0. This exhausts every allowed monomial expansion. Hence the field power sum is nonzero for both even progressions.

All displayed transfer matrices and their invariant products follow by the stated at-most-five-position transition rule. [transfer65.py](../sims/transfer65.py) computes them exactly, without dependence on field libraries, and checks stabilization. The even transfer arithmetic is Python checked, not yet Lean formalized. This proves failure of all even e>=6.

## 4. Small cases and scope

The remaining e=4,5,7 have exact [finite checks](../sims/q65finite.py) against both the original defining exponent and the reduced formula. Modulus masks 283,1033,16417 are Rabin-verified irreducible. At e=4, inputs 4 and 33 give 175; at e=7, inputs 206 and 430 give 5023. At e=5, all 1024 outputs are distinct. These computations use the sibling arithmetic and exponent checker, all standard library.

Combining every case proves precisely e=5 when q=4. This is a genuine infinite-family partial answer to Q6.5, not a complete answer to the variable-q original. The general reduction in Section 1 may facilitate extensions: for arbitrary q=2^m, the nonlinear exponents of h have binary weight m+1, with offsets 0,m and one of m+j or 2m+j for each 1<=j<m. The first nonzero trace-kernel moment and cyclic carry formulation therefore remain available, but a uniform witness for m>=3 has not been established. Independent review and priority checking remain pending.
