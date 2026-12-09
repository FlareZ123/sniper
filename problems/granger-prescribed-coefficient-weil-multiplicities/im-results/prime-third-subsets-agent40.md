# Prime-field completion: exact validity for every third-trace subset, p >= 7

Agent40, 2026-12-05. Author-level companion to the internally verified negative resolution of Granger Conjecture 1; no new original-problem count. Extends Agent38's full-target theorem (which assumed p >= 13) to p=7,11 and settles the remaining partial elementary-trace targets in every prime characteristic p >= 7. The underlying additive character formulas are classical; novelty concerns the literal integer-weight representation and its precise exceptions.

## 1. Statement

Let p >= 7 be prime. Prescribe elementary traces T_j (the first three coefficients with signs removed) of x in F_(p^n), with maximal prescribed position exactly 3. For n=pk, the literal fixed-integer-weight Weil formula of Granger Conjecture 1 is valid precisely as follows. Write u=T1, t=T2, h=T3 when prescribed.

| Prescribed positions | Valid targets on n=pk | Number valid |
| --- | --- | --- |
| 1,2,3 | u!=0 and u^4+12uh-12t^2=0, or u=t=0 and (p=2 mod 3 or h=0) | p^2 if p=2 mod 3; p(p-1)+1 if p=1 mod 3 |
| 1,3 | u!=0 and u^3+12h=0, or u=0 and (p=2 mod 3 or h=0) | 2p-1 if p=2 mod 3; p if p=1 mod 3 |
| 2,3 | none | 0 |
| 3 | none | 0 |

All nonzero n residues mod p are valid by Agent13's residue theorem. Maximal position <=2 is already classified. Thus this gives the entire literal integer-weight validity table through third traces for every prime p>=7. For every invalid (2,3) or (3) target, in fact *every* nonmonomial cubic group has an irrational collected coefficient. The obstructions exclude even arbitrary finite rational-weight exponential representations of the counting error on a sufficiently late tail of n=pk.

## 2. Framework and new p=7,11 separation

Use power traces (u,v,z) related by Newton identities to elementary traces (u,t,h): v=u^2-2t and z=u^3-3ut+3h. The nontrivial Fourier character indexed by (a,b,c) in F_p^3 is the sum of psi(aX^3+bX^2+cX), psi(x)=zeta_p^x. Translating X depresses the cubic to aX^3+sX where s=c-b^2/(3a). Its constant term disappears on n=pk. For a!=0 the inverse-root polynomial is X^2+A(a,s)X+p, A(a,s)=sum_x zeta_p^(a x^3+s x), by the monic Euler product, as in Agent38 [cubic-separation-agent38.md](cubic-separation-agent38.md), blob d4b84790b0dae5d736c23d6069c44d8b3e17fb83. Nonzero quadratic characters have one root -eta(b)G with G^2=eta(-1)p; nonzero linear characters have no roots. Inverse roots are nonzero Weil p-numbers, e.g. by the classical Weil bounds applied on all extension degrees. Each error is -p^-3 times a sum of the inverse-root powers weighted by psi(-az-bv-cu). On a partial target sum over all missing elementary coordinates.

We need group the powered bases alpha^p, not just alpha. The following shortcut suffices at the two endpoint primes where Agent38's all-progression separation invariant was only established for a scaled family. Work in K=Q_p(zeta_p), let pi=zeta_p-1, and normalize v_pi(p)=N=p-1. Let tau=truncated log(1+pi) through degree p-2, a uniformizer. For a,s!=0, v_pi(A)=d=(p-1)/3 for p=1 mod 3, or d=(p+1)/3 for p=2 mod 3, with d<N/2. This follows by the moment calculation of Agent38 Section 2; at p=7 use d=2, at p=11 d=4. In the p=1 mod 3 case it also holds for s=0. Hensel at the two unequal slopes gives a unique lower root alpha in K, of valuation d, and beta=p/alpha of valuation N-d. As A is real (x->-x), the local automorphism sigma_-1:zeta_p->zeta_p^-1 fixes the polynomial and each root, by uniqueness of the valuations. In particular two lower roots with equal pth powers must coincide: their ratio belongs to the pth roots of unity and is fixed by sigma_-1, hence is 1. The same argument applies to two upper roots. Different slopes cannot meet after powering. Consequently equality of powered roots in this family is equivalent to equality of A itself. This elementary shortcut is for the original zero residue n=pk; it does not assert disjointness of all higher-power spectra.

If s!=0, the scaling X->rX shows A(a,s) depends only on w=s^3/a, and each w!=0 occurs. At p>=13, Agent38's moment ratio c_(d+2)/c_d is a nonzero constant times w, proving distinctness and (p=1 mod 3) separation from s=0. The endpoint proofs need no census:

* p=7: the coefficient of tau^2 is c2=-a^2/2!, and that of tau^4 is c4=-(a^4+4as^3)/4! in F_7. Indeed x-degrees 6 and 12 are the only positive multiples of 6 in the fourth moment. Then c4/c2=(a^2+4w)/12. Equality of A forces equality of c2 and c4 (the expansion mod tau^6 determines them, as lower coefficients vanish mod p and odd moments are zero). Thus a^2 and w coincide. In the monomial case w=0, a^2 identifies precisely a modulo sign, the three cube classes. This separates these from all w!=0.
* p=11: d=4; c4=-4a^3s/4!, c6=-binom(6,4)a^2s^4/6!, so c6/c4 is a nonzero multiple of w. Equality of A forces equality of w. For s=0 the cube map is bijective, A=0, and both slopes are N/2, disjoint from the w!=0 groups.

The coefficients here follow from sum_x x^j = -1 mod p when j is a positive multiple of N, and 0 otherwise (including j=0), with factorial denominators p-units. Terms divisible by p below degree d do not affect these expansions mod tau^N. At p=7 c2 equality implies the same residue modulo p, so its possible lifts differ by tau-valuation >=N and do not affect the c4 comparison. Thus for every p>=7 the w!=0 groups are exactly the separate two-root pairs, disjoint from quadratic and monomial contributions. For the monomials when p=1 mod 3 the three cube classes are also separated at p>=13 by the cubic Gauss pairs (ratios nontrivial third roots of unity, p coprime to 3); this is Agent38's already proved fact. When p=2 mod 3 the monomial pair is +/-sqrt(-p), which may join the quadratic +/-G groups if eta(-1)=-1. This collision will not affect the claims below.

For any prescribed target or set D of completions, define C_w as the numerator of the common coefficient of each of the two powered bases in group w (ignoring the common sign and p^-3). For a full target,

    C_w(u,v,z) = sum_(s!=0,b) psi(-[a z+b v+(s+b^2/(3a))u]), a=s^3/w.        (1)

For partial targets sum (1) over missing elementary coordinates. The original formula holds iff all the collected numerators are rational: they are cyclotomic integers, so rational implies integral and one representative root for each powered base gives integer weights (denominator p^3 can be used, i.e. s in Granger's normalization equals 3-m). Necessity is Vandermonde uniqueness on distinct nonzero bases alpha^p, even if an alternative representation uses arbitrary complex bases and holds only on a tail. This is the residue-zero case of Agent13's general criterion. A cyclotomic exponent histogram is rational iff its p-1 nonzero-index counts are all equal, by the only relation 1+zeta+...+zeta^(p-1)=0.

## 3. Full targets, all prime p>=7

Agent38 Section 5 established the full-target criterion using exactly the separation just extended to p=7,11. We reproduce the short argument to show there are no hidden endpoint requirements.

For u=0 the b-sum in (1) vanishes if v!=0. The quadratic groups then contribute the irrational quadratic periods for v!=0, and monomials contribute zero, so these targets fail. If u=v=0 then C_w=p sum_(s!=0) psi(-z s^3/w). This is rational exactly when z=0 or p=2 mod 3 (constant nonzero exponent multiplicity for a bijective cube map; otherwise a nonzero cube coset). The quadratic groups are integral and the monomial groups integral in these valid cases.

For u!=0 put D=z-3v^2/(4u). Complete the b-square in (1):

    C_w=eta(-u/3) eta(w) G sum_(s!=0) eta(s) psi(-u s-Ds^3/w).

If D=0 this is rational by another quadratic Gauss sum. Each monomial contribution is then proportional to the sum of eta(a) in its cube class (or all nonzero a), which vanishes, and quadratic contributions vanish by summing c. If D!=0 and all C_w were rational, applying sigma_e:zeta->zeta^e sends C_w to C_(e^2 w) by scaling a,b,c. Therefore the function T(k)=sum_(s!=0) eta(s)psi(-u s-k s^3) would be invariant under all nonzero square multiplications of k. Its inverse Fourier transform H(x)=sum_(s^3=x,s!=0) eta(s)psi(-us) would have the same invariance. If p=2 mod 3 there is one s per nonzero x; distinct s cannot give equal signed pth roots because u!=0. If p=1 mod 3 the support is exactly the nonzero cubes: the three signs in each fiber coincide and a sum of three pth roots is nonzero for p>=7. This support is not square-invariant. Contradiction. Finally D=(u^4+12uh-12t^2)/(4u). This proves the claimed full-target row.

## 4. Prescribe T1=u and T3=h, T2 free

In (1), the t-dependent part of the exponent before negation is -(3au+2b)t. Summing t selects b=-3au/2 and gives

    C_w(u,h)=p sum_(s!=0) psi(-u s - (s^3/w)D0), D0=u^3/4+3h.       (2)

For u!=0 and D0!=0, C_w/p+1 is the cubic sum A(-D0/w,-u), whose valuation d is strictly between 0 and N. Such a number cannot be rational, since rational numbers have pi-valuation in N Z. Thus every w contributes irrationally. If D0=0 and u!=0, (2) is -p for all w. The quadratic groups vanish because u!=0; the monomial numerator of a class B is p sum_(a in B) psi(-aD0)=p|B|, hence integral. For u=0, (2) is p times the pure cube period with argument -3h/w. It is integral exactly for h=0 or p=2 mod 3. Quadratics vanish after summing t (b!=0); monomials are integral in the valid cases (p=1 mod 3,h=0, or all nonzero a in the p=2 mod 3 group and sum of a linear character). This gives the second row, with p-1 nonzero u choices each specifying one h.

## 5. Prescribe T3=h alone: every group fails

Sum (2) also over u and make the bijective change x=us for each s!=0:

    C_w(h) = p (sum_(s!=0) psi(-3h s^3/w)) (sum_(x in F_p) psi(-x - x^3/(4w))).       (3)

The first factor in parentheses is a pi-adic unit (reduces to p-1 mod pi), including when h=0. The second is a nonmonomial cubic sum of valuation d. Hence C_w(h) has valuation N+d, not a multiple of N, for every w!=0 and every h. This proves irrationality without any possible cancellation from other groups, including monomial/quadratic collisions.

## 6. Prescribe T2=t,T3=h, T1 free: universal moment witness

Sum (1) over u after inserting v=u^2-2t,z=u^3-3ut+3h. Put B=b+3au/2. The expression before the minus sign simplifies to

    a(u^3/4+3h) + u B^2/(3a) + s u - 2Bt.

For each s!=0 set x=su, y=w B/s^2. The sum is over x,y in F_p and s in F_p^*, with exponent

    E=x + x^3/(4w) + xy^2/(3w) - 2t y s^2/w + 3h s^3/w.       (4)

If the coefficient C_w(t,h)=sum psi(-E) were rational, its nonzero exponent histogram would be constant, so the moment sum M_j=sum_(x,y,s) E^j would vanish in F_p for every 1<=j<N. We give a nonzero such moment independent of t,h.

Let N=p-1, and let (i,j,k,l,m) count the factors of the five respective terms in (4) in a multinomial expansion of degree D=i+j+k+l+m. A monomial survives the field sums only if

    i+3j+k and 2k+l are positive multiples of N, and 2l+3m is a multiple of N (possibly 0).

Here the x,y sums at exponent 0 equal p=0, while the s sum at exponent 0 equals N=-1. The sum of x- and y-degrees is i+3j+3k+l = 3D-2i-2l-3m.

* p=1 mod 3: take D=2N/3<N. To survive, the two positive degrees must sum to at least 2N=3D; equality forces i=l=m=0. Each degree is exactly N, so k=N/2, j=N/6. This is the unique surviving term. Its value is minus the multinomial coefficient D!/(j!k!) times (4w)^(-j)(3w)^(-k), nonzero modulo p, since D<p and w!=0.
* p=2 mod 3: write N=6b+4 with b>=1 (p>=11). Take D=4b+4<N. Since 3D=2N+4<3N, surviving x,y degrees both equal N, hence 2i+2l+3m=4. This forces m=0 and i+l=2. The s-degree condition gives 2l=0 mod N; as l<=2 and N>=10, l=0. Thus i=2,k=N/2=3b+2,j=b. Again the unique surviving term gives minus D!/(2!j!k!) times (4w)^(-j)(3w)^(-k), nonzero modulo p.

In both cases the nonzero moment contradicts rationality for every t,h and every w. No assumption on nonzero t,h is made: the witness is independent of their values. This settles the final row and proves the theorem.

## 7. Exact checks and scope

The accompanying [prime_third_subsets_agent40.py](../sims/prime_third_subsets_agent40.py) checks the endpoint moment invariants and equality classes, reproduces all full-target coefficient histograms and their marginals for p=7,11 including quadratic/monomial groups, independently checks the pair/only-third formulas on these primes, and checks the universal moment witness directly for additional primes. Exact integer arithmetic, with no numerical root matching; the proofs above are analytic and the finite checks are not a hypothesis. See the [receipt](prime-third-subsets-check-agent40.txt) for run sizes.

This completes the prime-field partial-target frontier for p>=7 left by Agent38. For extension fields r>1, equal real cubic character sums may have richer coincidences and the local moment proof modulo p does not directly transfer, so no general extension-field classification is asserted. For p=5 all full targets and an exact marginal criterion are in the separate A40 quinary companions; binary all-subset validity is in the A40 third-trace boundary. No new original count. Independent review and wider priority pending. The cited Granger source and literal zero-residue scope were reviewed for the original disproof; no claim that the classical character sums themselves are new.
