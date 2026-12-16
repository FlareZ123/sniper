# Exact rank-five high-minimum classification and a Frobenius obstruction

Agent 15, 2026-12-01. Analytical candidate following the [complete rank-four classification](complete-rank-four-classification-agent15.md). Independent review and scoped external priority pending; no new verified original-problem count.

## Theorem

Let G be a finite abelian 2-group of rank at most five, all of whose nontrivial cyclic factors have order at least 8. Then G is realizable as the unit group of a commutative unital ring if and only if either

1. every invariant log exponent is field-allowed (a=3 or 2^a+1 prime), or
2. G has rank five and is isomorphic to the unit group of O_8/(pi^D) for an integer D>=17, where O_8=Z_2[zeta_8], pi=1-zeta_8.

The latter group's five cyclic log exponents, not necessarily sorted, are

    3,  1+ceil((D-6)/4),  ceil((D-5)/4),
        ceil((D-7)/4),    ceil((D-8)/4).

These are explicit, exact invariant factors, with sum D-1. Thus this class has infinitely many non-field-allowed profiles but every such profile is in this scalar cyclotomic family. In particular with rank at most five and smallest log exponent >=4, the field-only criterion remains exact.

## 1. Nilpotent F2-algebras of rank at most five with no C2 factor

**Lemma.** Let S be a finite commutative associative nilpotent F2-algebra, whose adjoint group Q=1+S has rank at most five and no cyclic C2 direct summand. Then exp Q<=8.

Let F be Frobenius and V=ker F. The group rank is dim V, and V is contained in im F because every involution in Q is a square. For any element y of nilpotency index m, the powers y,...,y^(m-1) are independent; the upper half y^ceil(m/2),...,y^(m-1) are square-zero. Thus m<=11. We must exclude m=9,10,11. If rank<=4, the only relevant possibility is rank four and m=9, excluded by the maximal odd index argument in the rank-four high-minimum manuscript. For completeness, that argument also handles rank five and m=11: when m=2r+1, V=span(y^(r+1),...,y^(2r)), choose z with z^2=y^(2r-1); yz is in V so yz=yq with q of minimum degree r. Then y(z+q)=0 but y(z+q)^2=y^(2r) nonzero. We may thus take rank exactly five.

At m=10, V=span(y^5,...,y^9). Choose z^2=y^7. Then (y^2 z)^2=y^11=0, so y^2 z=y^2 q for a polynomial q in span(y^3,...,y^7). This gives y^2(z+q)=0 but y^2(z+q)^2=y^9+y^2 q^2 nonzero, since the latter polynomial contribution has only even degrees and y^9 is independent of them. Contradiction.

At m=9, let U=span(y^5,y^6,y^7,y^8), a four-dimensional subspace of V. Choose z^2=y^7. Then B0=yz is in V but not in U: if B0=yq with q of minimum degree four, y(z+q)=0 would contradict y(z+q)^2=y^8. Thus V=U direct sum F2 B0.

Let Y and Z be multiplication by y and z restricted to V; these are commuting nilpotent operators. Y shifts the four basis vectors of U along their consecutive degrees and kills y^8. Since Y is nilpotent on V/U, write

    YB0=a5*y^5+a6*y^6+a7*y^7+a8*y^8.

We have ZB0=y^8, Z y^5=Y^4 B0=a5*y^8, and Z y^j=0 for j>=6. Commuting Y and Z on B0 gives a5^2*y^8=0, so a5=0. Subtract an element q0 of U with Yq0=YB0 to obtain B=B0+q0, satisfying YB=0, ZB=y^8; Z kills U.

Choose t^2=y^5. Then (y^2 t)^2=y^9=0. This element cannot lie in U: otherwise y^2 t=y^2 q with q of minimum degree three, so y^2(t+q)^2=y^7+y^2q^2 nonzero even though y^2(t+q)=0. Thus y^2 t=B+v for some v in U. Let T be multiplication by t on V. Since

    T(y^5)=Y^3(B+v)=Y^3 v in span(y^8),

and T commutes with Y, T maps U into span(y^8). But

    T(B+v)=y^2 t^2=y^7,

so TB=y^7 plus a multiple of y^8. Hence YTB=y^8, contradicting TYB=0. This excludes m=9 and proves the lemma.

## 2. Arbitrary-ring reduction, ramification, and short modules

Use the arbitrary-ring reduction of the rank-three and rank-four manuscripts: replace a realizing commutative ring by its unit-generated finitely generated Z-subalgebra, split it as finite local factors and characteristic-zero TN factors. A nonzero TN factor cannot occur when its unit group has no C2 or C4 direct summand: -1 is a fourth power in that group but maps to the nonidentity -1 in the reduced torsion-free quotient, whose 2-group units have exponent <=4. Odd finite local factors are fields, contributing exactly field-allowed exponents.

For a finite local factor R of residue characteristic two, the residue field is F2 and K=R^x=1+N for its maximal ideal N. If R has characteristic two, the lemma gives exp K<=8. Otherwise -1 is an involution outside H=1+2N: -1=1+2x with x in N would imply 2(1+x)=0 and hence characteristic two. Thus rank H<=rank K-1<=4. H has the same abelian type as additive 2N by the order comparison.

Let c>=3 be the smallest cyclic log exponent of K. Choose a unit z with z^d=-1, d=2^(c-1), since every involution of K is a d-th power. This supplies a module action of the DVR O=Z_2[zeta_(2^c)] on N (and a ring homomorphism into R); pi=1-zeta is a uniformizer, residue F2, and 2 is associated to pi^d. The Gaussian/cyclotomic elementary divisors show that a summand of length ell contributes min(d,max(ell-d,0)) to rank(2N).

If c>=4, then d>=8>4, so every ell<2d. If c=3, d=4, and every ell<=7, the same statement holds. In either situation 4N=0, H is elementary, and K/H has rank equal to rank K and no cyclic C2 factor: H is contained in K[2] contained in 2K, and an involution of K/H lifts into K[4] contained in 2K. The lemma applied to N/2N gives exp(K/H)<=8. Therefore exp K<=16, so every factor of K has log exponent 3 or 4, both field-allowed.

The only remaining situation is c=3 and a length ell>=8. Since d=4 and rank H<=4, there is exactly one such summand, no other length>4, and rank H=4. In particular rank K=5. Write

    N=Og direct sum W, ell(g)=ell>=8, pi^4 W=0.

The actual image of O_8 in R is O_8/(pi^D), some integer D, and the actual ring element pi is in N, of module length D-1. All N is killed by pi^D, hence D-1<=ell<=D. If ell=D, then D>=8 and the length D-1 of pi exceeds the lengths of W. Thus pi=a*pi*g+w_0 with a a unit scalar, w_0 in W. Modulo the ideal N[pi^4], the algebra N is cyclic of length D-4>=4 with g^2=b*g and pi dividing b by nilpotence. Multiplying the equation for pi by g gives pi*g=a*pi*b*g, impossible since 1-a*b is a unit and pi*g nonzero. Hence ell=D-1, and D>=9. The actual scalar element pi has full length ell, so replaces g as module generator:

    N=O*pi direct sum W.

## 3. Long local factors have no extra short component

Let B=(O_8/(pi^D))^x be the scalar unit subgroup. Every unit of R factors as a scalar unit times 1+w with w in W: factor 1+a*pi+w by 1+a*pi and use its scalar inverse. Also 2W=0.

The subgroup H has rank four, and its involutions are precisely the adjoint elements supported on the last four long Gaussian layers (since 2W=0 and the length ell>=8). They are scalar units. Together with -1 outside H they already give a rank-five subgroup of K[2] contained in B. Hence K[2]=B[2], and B[2] is generated by H[2] and -1.

Put I=N[2]=N[pi^4]. It is a nilpotent F2-algebra consisting additively of the last four long layers and W. Write V0=I intersect O*pi, the four-dimensional top long subspace. Every element of V0 annihilates I: it is a scalar multiple of pi^(ell-4) times the actual element pi, and ell-4>=4 while pi^4 I=0. Thus V0 is contained in the Frobenius kernel of I.

In fact that kernel equals V0. If x in I has x^2=0, then 1+x is an involution of K, hence lies in B[2]. Elements in B[2] outside H[2] are -1 times an element 1+t of H[2], with t killed by 2. Their difference from 1 is -2-t, not killed by 2, because -4 is nonzero in the embedded scalar ring (D>=9, valuation of 4 is eight). Thus 1+x lies in H[2] and x in V0.

Every element of I has nilpotency index at most three: if y has index m>=4, then y^ceil(m/2) is in the Frobenius kernel V0 and hence annihilates I, contradicting y^(ceil(m/2)+1) nonzero. Consequently exp(1+I)<=4. In particular each factor 1+w in the unit factorization has order at most four, so

    K^4=B^4.

Since K has rank five and every cyclic log exponent >=3, K^4 has rank five. The subgroup B has rank at most five, so B^4 also of rank five forces every one of B's five cyclic log exponents to be >=3. Equality of B^4 and K^4 now implies equality of their five cyclic invariant factors (add two to each log exponent), hence |B|=|K|. Therefore W=0 and R itself equals its scalar subring: R=O_8/(pi^D).

## 4. Explicit scalar invariant factors

In O_8=Z_2[zeta_8], let U_k=1+pi^k O_8. Each successive quotient U_k/U_(k+1) has order two. The root zeta_8 has powers of leading valuations 1,2,4, corresponding to its odd powers, powers congruent 2 modulo 4, and fourth power. Its order modulo pi^D is eight for D>=9.

Choose units eta=1+pi^3, beta=1+pi^5, gamma=1+pi^7, delta=1+pi^8. For a unit 1+x of leading valuation k, the square minus one is 2x+x^2. If k<4, the leading valuation is 2k; if k>4, it is k+4, since the two valuations are distinct. Hence eta has successive nontrivial power valuations 3,6,10,14,...; beta has 5,9,13,...; gamma 7,11,15,...; delta 8,12,16,... . Together with the root-of-unity valuations 1,2,4 these are disjoint and cover every positive integer. An arbitrary nontrivial power of a generator has the valuation of its largest power-of-two divisor exponent, since raising a principal unit to an odd power preserves leading valuation.

For D>=9, these five cyclic subgroups of U_1/U_D are independent: a nontrivial product of their powers has a unique smallest leading valuation, so cannot be identity. They generate the entire quotient, either by successively correcting each leading digit or by counting the valuations below D. Their cyclic log exponents are exactly

    3, 1+ceil((D-6)/4), ceil((D-5)/4),
       ceil((D-7)/4), ceil((D-8)/4).

All five exponents are >=3 iff D>=17 (the last inequality is the strongest). This gives all the claimed scalar groups. These rings can equally be defined as Z[zeta_8]/(1-zeta_8)^D, since reduction at the finite power of the sole prime above 2 agrees with its completion.

## 5. Conclusion

In an arbitrary realization, every direct factor contributes a submultiset of the invariant cyclic prime-power factors. If one factor has an exponent not field-allowed, Sections 2–3 force it to be a rank-five scalar cyclotomic ring. Since the total rank is at most five, it is the entire nontrivial unit group. Otherwise every exponent is field-allowed. Conversely products of odd fields realize every field-only group, and Section 4 gives explicit rings for the scalar family.

This proves the exact rank-five high-minimum classification. The remaining rank-five case is smallest exponent 2 (C4); smallest exponent 1 is always realizable by a square-zero Z-extension. The rank-five characteristic-two lemma and scalar rigidity arguments may be useful for higher rank as well. Literature scope and original open problem as in the rank-four manuscript; novel priority and independent review of these new arguments are pending.
