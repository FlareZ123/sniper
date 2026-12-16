# Socle-refined characteristic-two Eggert and one-long-summand rigidity at every rank

Agent 10, 2026-12-02. Candidate new structural extension; independent mathematical review and scoped priority pending. The underlying characteristic-two Eggert inequality is prior public work of 27 November 2026, explicitly credited in [the previous manuscripts](high-minimum-rank-2powerc-agent10.md). This manuscript extracts an additional annihilator-sensitive estimate from that argument and applies it to arbitrary-rank high-minimum finite local rings. No original-problem count change.

## 1. Annihilator-sensitive square-image estimate

Let A be a finite-dimensional commutative associative nilpotent algebra over F2, F(x)=x^2, and V any subspace of Ann(A) (so V is automatically an ideal). Then

    dim F(A) + dim ((F(A)+V)/V) <= dim A - dim V,           (1)
    rank F_(A/V) <= dim ker F_A - dim V.                   (2)

The expressions are equivalent because dim ker F_A = dim A - dim F(A). This strengthens simply applying Eggert to A and A/V separately. For V=Ann(A), it bounds the square-image dimension modulo the entire socle. In the Eggert equality case dim A=2 dim F(A), (1) additionally implies Ann(A) subset F(A).

**Proof.** Use the generic-functional argument of the prior characteristic-two proof, retaining the dimension of V. Extend scalars to L=F2(t_1,...,t_n), where n=dim A, and let lambda(e_i)=t_i on an original basis. The elements t_i are independent over L^2 (clear squared denominators and separate monomial parities), so lambda(x^2)=0 implies x^2=0 in A_L. Let B(x,y)=lambda(xy), R=rad B, I a maximum-dimensional totally isotropic ideal, J=I^perp. Then V_L subset R subset I subset J, and the multiplication action preserves I,J,R by associativity. If A_L(J/I) were nonzero, its last nonzero iterated image A_L^m(J/I), m>=1, would be totally isotropic: move the m multipliers of its first vector to the second vector, giving a 2m-fold product, zero in J/I by maximality of m. The preimage would be a strictly larger isotropic ideal. Thus A_L J subset I. Consequently squares on I vanish, while squares on J lie in R: B(a,x^2)=B(ax,x)=0 for x in J, a in A_L.

The L-linear span of squares has dimension <= n-dim I. Modulo V_L, the span of squares from J is contained in R/V_L, and the remaining basis vectors contribute at most codim J. Since codim J=dim I-dim R, the dimension of the square span modulo V_L is at most dim I-dim V. Adding these two inequalities gives (1). Both square-span dimensions over L equal the original F2 ranks, since the original basis squares span after scalar extension, including after quotient by V. This proves (1)--(2). QED.

## 2. General Frobenius bound in a ramified finite local ring

Let R be a finite commutative local ring, with residue F2, maximal ideal N, unit group K=1+N of rank r whose minimum cyclic log exponent is c>=3. Put d=2^(c-1) and choose a scalar embedding O_c=Z_2[zeta_(2^c)] -> R as in the earlier manuscript; write its image as O_c/(pi^D), pi=1-zeta. We have D>2d, and actual scalar pi splits off as an O_c-module summand of length D-1. Let H=1+2N. Its group type is that of additive 2N, and -1 is outside H and outside 1+N[2]. Thus rank H<=r-1.

Write the elementary O-lengths of N as long (ell>=2d), partial (d<ell<2d) and short (ell<=d). Let a be the number of long summands, e_i=ell_i-d for each partial summand, e=sum e_i, and

    delta = r-1-ad-e >=0.

The quantity ad+e is exactly rank H. Put I=N[2], V=(2N)[2]. The group H[2] corresponds to 1+V, and V is annihilating in I because its elements are of the form 2y and 2I=0. Also dim ker F_I <=r-1 since -1 is an independent involution outside 1+I. Therefore (2) gives

    rank F_(I/V) <= delta.                                (3)

In particular the square-image contribution of I in S=N/2N has dimension at most delta, because I intersect 2N=V and its induced Frobenius factors through I/V. On S the scalar action has pi^d=0, and F(pi^j x)=pi^(2j)F(x). A long summand therefore contributes at most d/2 square-image dimensions (only its first d/2 basis levels can have nonzero squares). For a partial summand only the first e_i levels lie outside I, and at most d/2 can contribute; short summands lie in I. We obtain the general estimate

    dim F(S) <= a*d/2 + sum_partial min(e_i,d/2) + delta.   (4)

When a chosen long or partial generator has square in 2N, its entire block contributes zero and the corresponding term in (4) can be omitted. As rank(K/H)<=r, we also have

    dim S <= r + a*d/2 + sum_partial min(e_i,d/2) + delta.  (5)

This bounds short additive lengths even in the two-long-summand case. For instance at rank r=2d+1 with two long summands, necessarily e=delta=0, and the total length of all short summands is at most d+1. The earlier bound dim S<=2(r-1), from Eggert on I, remains available separately.

## 3. Scalar rigidity with just one long summand, no rank restriction

**Theorem.** Under the local hypotheses above, suppose N has exactly one O_c-module summand of length at least 2d. Then R=O_c/(pi^D) is scalar, D>=(c+1)d+1, and its unit group has rank d+1. In particular any nonscalar 2-primary local factor with minimum log exponent c>=3 has at least two long summands and rank at least 2d+1.

By scalar splitting, N=O_c*pi direct sum W, all lengths of W at most 2d-1; hence 4W=0. Put B=(O_c/(pi^D))^x, L=D-(2d-1). The unique factorization K=B(1+W) gives

    B intersect K^2 subset B^2 U_L,                       (6)

where U_L is the scalar valuation subgroup: any scalar square of 1+w has difference from 1 killed by pi^(2d-1). We use the primitive scalar valuation basis from the earlier manuscript. A primitive generator starting at k<L cannot lie in B^2 U_L.

### c>=4

As exp H>=2^(c-1), necessarily D>=(c-1)d+2. If D<=(c+1)d, choose a primitive valuation k from the odd integers d+1,...,2d-1 or k=2d, with k>=D-(c-1)d and k<L. If the threshold is <=d+1, choose d+1; indeed L>=(c-3)d+3>=d+3. Otherwise the least allowable k is at most the threshold plus one, and L minus that threshold equals (c-3)d+1>=d+1. This primitive generator has order at most 2^(c-1), so is a square in K, contradicting (6). Hence D>=(c+1)d+1.

### c=3: excluding low depth at arbitrary rank

Here d=4. Let e=rank(2W) (the sum of partial excesses), and delta=r-5-e>=0. As in the preceding manuscript, I=N[2] has square-zero kernel of dimension <=r-1, and Eggert yields dim S=dim I<=2(r-1). Since log_2|2N|=D-5+e and log_2|K|>=3r, we obtain D>=12+delta.

If D<=16, use L=D-7 in (6). At depths D=13,15,16 the primitive scalar generator at k=5,7,8 respectively has order at most four and k<L, impossible. At D=12 or 14, use k=5 or 7 respectively, so k=L. Since the indicated scalar generator u=1+pi^k is a square in K, factor a square root as b(1+g), b in B, g in W. Then

    g^2 = p-2g,       1+p=u b^(-2).

The scalar p has valuation exactly k: it lies in U_L and its coordinate on the primitive generator at k is odd. The element g must have O-length at least D-k=7, hence exactly seven. It replaces a generator of a length-seven summand in W. As k>=5, p lies in the scalar part of 2N, so g^2 lies in 2N. Thus the corresponding entire block contributes zero to F(S).

Let t denote the number of length-seven summands in W, so t>=1. For the other partial lengths 5,6,7, their excesses e_i are 1,2,3 and min(e_i,2) sums to e-t over all partial blocks. The selected g block contributes zero instead of two. Applying (4), with a=1, gives

    dim F(S) <= 2 + e-t + delta - 2 = e-t+delta.

Therefore dim S<=r+e+delta-t=2r-5-t. But |H|=2^(D-5+e) and |K|>=2^(3r), so

    dim S >= 3r-D+5-e = 2r+10+delta-D.

Comparison yields D>=15+delta+t>=16, contradicting D=12 or 14. This argument places no bound on r, the number of partial summands, or the number of short summands. Hence D>=17=(c+1)d+1 also for c=3.

### Finishing uniformly

In either case L=D-(2d-1)>2d, and L>=2d-1. Thus U_L subset B^2 and (6) gives B intersect K^2=B^2. The scalar B has rank d+1, and its primitive generators are independent modulo K^2. Therefore K/B has rank r-d-1 and all cyclic factors of order at least 2^c: reduce K modulo K^(2^c), extend the independent mod-2 images of B's generators to a basis of the free Z/(2^c)-module, and take the quotient.

The projection of multiplication to W defines a nilpotent associative commutative O_c-algebra on W: the scalar component of any product of two elements of W has valuation at least L, and thus annihilates W. Equivalently this algebra is the quotient of N[pi^(2d-1)] by its scalar tail. The unique factorization K=B(1+W) identifies K/B with its adjoint group. As 4W=0, d>=4 and c>=3, the [ramified adjoint obstruction](high-minimum-rank-eight-and-ramified-adjoint-agent10.md), Section 2, forces W=0. Thus R is scalar and the explicit invariant factors follow from the previous valuation calculation. QED.

## 4. Consequences and frontier

The earlier rank-2^c complete criterion is unchanged, but its decisive one-long-summand rigidity now holds regardless of total group rank. Any subsequent nonscalar local classification must use at least two long O-modules. The new estimate (4) bounds additional partial/short lengths and can simplify that next boundary. It is an algebraic theorem, not an enumeration or a repetition of the low-rank check.

The annihilator-sensitive estimate (1) is a direct refinement of the prior public generic-functional argument, not a new claim of Eggert's inequality. Its independent novelty, applicability to other structural questions, and the one-long extension await review. No verified-original increment.
