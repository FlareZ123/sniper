# Completing the high-minimum classification through rank 2^c; a ramified adjoint obstruction

Agent 10, 2026-12-02. Candidate theorem; independent review and external priority pending. Builds on [the preceding rank-2^c manuscript](high-minimum-rank-2powerc-agent10.md), Agent 15's rank-five result, and the explicitly credited prior public characteristic-two Eggert proof (27 November 2026). No original-problem count change.

## 1. Complete statement

Let G be a nontrivial finite abelian 2-group whose smallest cyclic log exponent is c>=3 and whose rank is r<=2^c. Write d=2^(c-1), O_c=Z_2[zeta_(2^c)], pi=1-zeta_(2^c), and B(c,D)=(O_c/(pi^D))^x. Then G is realizable as the full unit group of a commutative unital ring if and only if either:

* all its exponents are field-allowed (a=3 or 2^a+1 prime); or
* it is B(c,D) times a possibly trivial product of field-allowed cyclic factors of order at least 2^c, with D>=(c+1)d+1.

The explicit exponent list for B(c,D) is in Section 1 of the preceding manuscript. Every nontrivial 2-primary finite local realizing factor in this rank interval is itself scalar of rank d+1, and no such factor has rank d+2 through 2d. The c>=4 case was proved in the preceding manuscript; c=3, ranks 6--8, is new here. Agent 15 already established the c=3 rank-five case. A separate general nilpotent-algebra theorem below eliminates the high-depth obstruction uniformly in c and in additive exponent.

## 2. A ramified adjoint obstruction in arbitrary bounded additive exponent

**Lemma.** Let O be a characteristic-zero DVR of residue field F2 with uniformizer pi and 2 associated to pi^d, d>=3. Let A be a finite commutative associative nilpotent O-algebra (not necessarily unital), with 2^s A=0 for s>=2. If every nontrivial cyclic factor of its adjoint group K=1+A has order at least 2^(s+1), then A=0.

**Proof.** Suppose K has positive rank r. Let H=1+2A. Under the bijection 1+z -> z, H has the same element-order counts, hence abelian group type, as the additive group 2A: for z=2x, (1+z)^2-1=2z(1+x), and iteration multiplies each doubled element by a unit of the unitization. Thus exp H<=2^(s-1). It lies in K^2 since every cyclic log exponent of K is at least s+1. The quotient Q=K/H has rank r and no cyclic C2: an involution lifts to an element whose order divides 2^s, hence a square in K. But Q is the adjoint group of S=A/2A, an F2-algebra. By the characteristic-two Eggert inequality (see the preceding manuscript, Section 2, for the credited proof), log_2|Q|<=2r. Since Q has no C2 factor, Q=C4^r. It follows that exp K<=2^(s+1), so K=C_(2^(s+1))^r. Its subgroup H is contained in K[2^(s-1)] and has exactly that subgroup's cardinality, and therefore equals it. In particular 2A is additively C_(2^(s-1))^r.

The additive abelian type of A is consequently C_(2^s)^r times C2^r: doubling its additive cyclic factors determines all factors of order greater than two, and |A|=2^((s+1)r) gives the remaining r elementary factors. Put I=A[2] and V=2^(s-1)A. These are O-submodules; I intersect 2A=V. Also K[2]=1+V, by the element-order identification on H. Thus the Frobenius kernel of the F2-algebra I is V. Moreover V annihilates I, because V is contained in 2A and 2I=0.

Every element of I has nilpotency index at most three: if the index m were at least four, its nonzero power of exponent ceil(m/2) would be square-zero, lie in V, and annihilate that element, contrary to minimality of m. Hence squares in I belong to V. Since dim I=2r and dim V=r, the Frobenius map induces an F2-linear isomorphism f:I/V -> V. In S=A/2A, the Frobenius has rank r and equal image and kernel (the group Q is C4^r). The subspace J=(I+2A)/2A is isomorphic to I/V, has dimension r, and lies in that kernel because I^2 pointwise squares into V. Therefore J is both image and kernel. The second Frobenius isomorphism is g:S/J -> J.

The additive type of A also gives A[2^(s-1)]=I+2A. Multiplication by 2^(s-1) consequently identifies S/J with V O-linearly. Let T_V and T_J denote multiplication by pi on V and J, respectively. The two Frobenius isomorphisms satisfy

    f T_J = T_V^2 f,      g T_V = T_J^2 g.

Here g uses the O-linear identification S/J=V. Thus f g conjugates T_V to T_V^4. Both are nilpotent, and a nonzero nilpotent operator of index n>=2 has fourth-power index ceil(n/4)<n. Consequently T_V=0. The first isomorphism then also implies T_J=0.

Decompose A into elementary O-modules O/pi^ell. If s>=3, the additive group 2A is homogeneous of exponent exactly 2^(s-1)>=4. Each summand with ell>d must therefore have ell=sd: a shorter summand would contribute either a smaller exponent or a mixture of additive exponents. At least one such summand exists. Its contribution to V has length d, contradicting T_V=0. If s=2, all ell>d must have ell<=d+1, because V=2A and T_V=0. At least one has ell=d+1; its contribution to I/V has length d-1>=2, contradicting T_J=0. This exhausts the possibilities. QED.

The lemma is not a new proof of characteristic-two Eggert; it uses that result. The conjugacy of the ramified uniformizer action to its fourth power comes from two independent Frobenius layers and is the additional mechanism.

## 3. Strengthened depth inequality for any high-minimum local factor

Adopt the notation of Sections 3--5 of the preceding manuscript. In a finite 2-primary local factor R with maximal ideal N, K=1+N, rank r and minimum log exponent c>=3, let H=1+2N and I=N[2]. Choose z with z^d=-1, d=2^(c-1), giving the scalar ring O_c/(pi^D). By the earlier exp H>=2^(c-1) bound and the module length argument, D>=(c-1)d+2>2d; in particular 4 is nonzero. The involution -1 is outside 1+I (otherwise 2*(-2)=0). Hence the Frobenius kernel of I has dimension at most r-1. Applying Eggert directly to I gives

    log_2 |N/2N| = dim_F2 I <= 2(r-1),                       (A)

where equality of cardinalities follows by counting the additive multiplication-by-two map on finite N. Since log_2|K|>=cr, it follows that

    log_2|2N| >= (c-2)r+2.                                 (B)

When r<=2d, write N=O_c*pi direct sum W, r=d+1+h, 0<=h<=d-1, and e=rank(2W)<=h. There is only one long summand; W is killed by 4 and its maximal O-length is at most d+e. Thus |2N|=2^(D-1-d+e). Inequality (B) gives the useful stronger depth constraint

    D >= (c-2)r+d+3-e.                                    (C)

## 4. Completing c=3: rank at most eight

Now d=4, r=5+h, 0<=h<=3, and 0<=e<=h. In particular (C) yields

    D >= 12+h-e >=12.

As in the preceding manuscript, B=B(3,D) is the scalar unit subgroup. Set L=D-4-e. Every scalar square represented by (1+w)^2 with w in W lies in U_L=1+pi^L O_c. Indeed w is killed by pi^(4+e) and so is 2w+w^2. The unique factorization K=B(1+W) implies B intersect K^2 subset B^2 U_L.

For D>=17, the previous argument applies with h<=3: L>=10>8, L>=4+e, B intersect K^2=B^2, so K/B has rank h and all cyclic factors of order at least eight. Multiplication on W projected modulo its scalar component defines a nilpotent associative commutative O_c-algebra, as that component is in pi^L O_c and kills W. Its adjoint group is K/B. Since 4W=0, Section 2 of this manuscript (s=2, d=4) forces W=0, so R is scalar.

It remains to exclude 12<=D<=16. The scalar primitive generators at valuations 5,7,8 have log orders ceil((D-k)/4). If k>=D-8, the primitive generator has order at most four, hence is a square in K because all cyclic factors of K have order at least eight. But if k<L, the no-cancellation valuation basis of the preceding manuscript shows it is not in B^2 U_L. This gives the following exhaustive short table:

| D | k | necessary consequence |
|---|---|---|
| 12 | 5 | e=3, L=5 |
| 13 | 5 | impossible since L>=6 |
| 14 | 7 | e=3, L=7 |
| 15 | 7 | impossible since L>=8 |
| 16 | 8 | impossible since L>=9 |

For example, at D=12, e<=2 would imply L>=6; the generator at 5 has order four and is not in B^2 U_L. The remaining two cases have h=e=3 and r=8, with k=L and D-k=7.

Let u=1+pi^k be the indicated primitive generator, and choose a square root of u in K. Factor it as b(1+g), b in B, g in W. Then

    (1+g)^2=1+p=u b^(-2),       g^2=p-2g,

where p is scalar. Its valuation is exactly k: it lies in U_L, and its coordinate on the primitive generator at k is odd, which by the valuation basis precludes any larger leading valuation. If pi^ell g=0 then pi^ell p=0, so g has O-length at least D-k=7. Since rank(2W)=3, W has exactly one length-seven summand; g can replace its generator, giving

    W=O_c*g direct sum T,      pi^4 T=0.

In particular T subset I=N[2]. As e=h, H has rank r-1=7 and K[2] is generated by H[2] and -1, with trivial intersection. Because -1 is outside 1+I, the Frobenius kernel of I is exactly V=(2N)[2]. This is an F2-subspace of I and annihilates I: any v=2y in V satisfies vx=y(2x)=0 for x in I. The nilpotency-index argument in Section 2 now shows x^2 lies in V for every x in I. Thus all squares of elements of T lie in 2N.

In both residual cases k>=5; the scalar part 2(O_c*pi) is pi^5 O_c. The relation g^2=p-2g therefore puts g^2 in 2N as well. In the characteristic-two algebra S=N/2N, Frobenius kills the entire W contribution (for scalar coefficients a, (ag)^2=a^2g^2). Its image comes solely from the scalar pi summand modulo pi^5, with basis pi,pi^2,pi^3,pi^4; it has dimension exactly two (pi^2,pi^4). Consequently

    dim_F2 S = rank(K/H)+2 <= r+2=10.

On the other hand log_2|H|=D-5+e=D-2, while log_2|K|>=24. This requires dim S>=26-D, equal to 14 or 12 for D=12 or 14, a contradiction. Both low-depth cases are impossible.

Thus the only possible local factor in ranks through eight is scalar of rank five with D>=17. The global product argument of the preceding manuscript yields Section 1 for c=3 as well. QED.

## 5. Scope and frontier

The above closes the entire c>=3, r<=2^c interval with a symbolic proof; the five depth rows are an arithmetic case split, not a ring enumeration. It extends the existing high-minimum results but does not solve unrestricted Fuchs Problem 72. The ramified adjoint lemma also applies for s>2 and may be useful for several-long-summand classifications. At r=2d+1, a second long summand can occur; square-zero scalar extensions already provide many examples, so no scalar-only rigidity beyond that boundary is asserted.

Novelty is a candidate assessment: earlier rank-five and characteristic-two results retain their original attribution. Independent reviews of this extension and the preceding manuscript are requested. No verified-original count increment.
