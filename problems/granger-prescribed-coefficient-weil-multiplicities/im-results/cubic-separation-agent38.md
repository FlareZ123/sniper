# Persistent cubic obstructions in every characteristic p>=7; exact prime-field three-trace classification

Agent38, 4 December 2026. **Author-level companion**, not an additional original-problem count. Independently accepts Agent27's p=7 extension (see section 7) and extends it to every prime p>=7. Source: Granger, *On the Enumeration of Irreducible Polynomials over GF(q) with Prescribed Coefficients*, FFA 57 (2019), 156–229, accepted V6 Conjecture 1, PDF pp.2 and 49. The original universal conjecture is already internally refuted by Agent34, A13+B27 ACCEPT; the new statements below await independent companion review and broader priority.

## 1. Statements

**Theorem A (all extensions).** Let p>=7 be prime, q=p^r with r>=1, h>=1. At least p-1 distinct first-three-power-trace tuples (u,v,z) in F_q^3 have counting errors on n=hk that do not admit any finite rational-coefficient exponential representation in k, even just for all sufficiently large k and even allowing arbitrary nonzero complex bases. The same holds for first-three elementary-trace tuples, by Newton identities. Hence, for every L>=3, some full L-elementary-trace target fails Granger's integer-weight formula on the zero residue modulo M=p^(1+floor(log_p L)). For all square q in characteristic p>=7 the minimum possible maximal prescribed position of a counterexample is exactly 3 (the known first-two-trace theorem rules out <=2).

**Theorem B (exact prime-field classification).** Let p>=13 be prime, q=p, and prescribe the first three power traces u=Tr(x), v=Tr(x^2), z=Tr(x^3). On n=pk the Granger integer-weight formula holds for this full target if and only if either

* u != 0 and 4u z = 3v^2, or
* u=v=0 and (p=2 mod 3 or z=0).

In the positive cases the denominator normalization s=0 suffices. There are exactly p(p-1)+1 valid tuples for p=1 mod 3 and p^2 valid tuples for p=2 mod 3, out of p^3. In particular at least (p-1)p^2 targets fail. The same classification in the first-three elementary traces follows from u=T1, v=T1^2-2T2, z=T1^3-3T1 T2+3T3: for T1!=0 the criterion is T1^4+12 T1 T3-12 T2^2=0.

Theorem B does not assert this exact target classification in F_(p^r) with r>1, or for p=7,11. Theorem A covers p=7 and 11. Characteristics 2,3,5 have separate behavior, not claimed here.

## 2. Exponential sums and local expansions

Let zeta be a primitive pth root of unity; fix its embedding in an algebraic closure of Q_p. Let K=Q_p(zeta), pi=zeta-1, and normalize the discrete valuation by v_pi(pi)=1. The cyclotomic polynomial Phi_p(1+X) is Eisenstein, giving residue field F_p, v_pi(p)=p-1, and p/pi^(p-1)=-1 mod pi. Write tau for the truncated logarithm sum_{j=1}^{p-2} (-1)^(j+1) pi^j/j. Then tau=pi mod pi^2 and is a uniformizer. For any a in F_p, using any integer lift,
    zeta^a = sum_{j=0}^{p-2} a^j tau^j/j! mod tau^(p-1).
Indeed the formal log and exp identities in degrees below p-1 have p-integral coefficients, and the lift dependence vanishes in this quotient. Congruences may consequently be evaluated by finite-field arithmetic in coefficients.

For a!=0, t in F_p, set
    A(a,t)=sum_{x in F_p} zeta^(a x^3+t x).
The inverse-root polynomial of the additive exponential sums is
    P_(a,t)(X)=X^2+A(a,t)X+p.
For completeness, the multiplicative weight of a monic polynomial is zeta to the sum of f=aX^3+tX over its roots, counted with multiplicity. The Euler product and its formal logarithm then give exp(sum_{m>=1} S_m(f) T^m/m). Newton's identity p3=e1^3-3e1 e2+3e3 makes the weighted sums of monic polynomials of degree>=3 vanish upon summing over e3. Degree two gives p by summing over e2, then e1=0; degree one is A. Thus if alpha,beta are roots of P, then S_m(f)=-(alpha^m+beta^m). This identity is in characteristic zero and independent of the p-adic calculation. The analogous quadratic polynomial for bX^2 is X+chi(b)G with G=sum_x zeta^(x^2), chi the Legendre symbol, G^2=chi(-1)p. Linear nonzero characters have zero sums. We use the standard Weil bound |S_m(f)|<=2 p^(m/2) for the cubic (p>3); it guarantees all complex conjugates of alpha,beta have absolute value sqrt(p) (their product is p, and if unequal moduli the larger one would contradict the bound for all m). The roots are algebraic integers.

Put d=(p-1)/3 for p=1 mod 3, and d=(p+1)/3 for p=2 mod 3. In both cases d is even. For p>=13 and a,t!=0, the moment expansion is
    A(a,t)=tau^d [c_d + c_(d+2) tau^2 + O(tau^3)].
The symbols c_j can be chosen in Z_p with residues (sum_x (a x^3+t x)^j)/j! in F_p. For j<d the sums vanish: the degree is <p-1, including the constant case; for j odd they vanish by x->-x. For j=d,d+2, 3j<2(p-1) when p>=13, and only the coefficient of X^(p-1) contributes, with a minus sign. Explicitly, in F_p:
    p=1 mod 3:
      c_d = -a^d/d!,
      c_(d+2) = -binom(d+2,3) a^(d-1)t^3/(d+2)!,
      c_(d+2)/c_d = (d/6) (t^3/a).
    p=2 mod 3:
      c_d = -d a^(d-1)t/d!,
      c_(d+2) = -binom(d+2,4) a^(d-2)t^4/(d+2)!,
      c_(d+2)/c_d = ((d-1)/24) (t^3/a).
Both proportionality constants are nonzero. The same p=1 formulas hold at t=0 (nonzero c_d, zero c_(d+2)); for p=2 mod 3 and t=0 the cubic map permutes F_p, so A=0.

For p>=7 the scaled family f_e=e(X^3+X), e in F_p^*, has d as above, c_d!=0, and gap g=p-1-2d>0. For p=7,11, g=2, whereas for p>=13 g>=4. Since p/A^2 has valuation g, Hensel on U^2-U+p/A^2 gives a unique root U congruent to 1 mod tau in K. The smaller-valuation root of P is alpha=-AU, the other beta=p/alpha, of valuations d,p-1-d respectively. Also
    U=1-p/A^2+O(tau^(2g)).
Thus for g>=4 the normalized expansion of alpha agrees with that of -A through relative degree two; for g=2 it becomes
    alpha=-tau^d c_d [1+J(a,t) tau^2+O(tau^3)],
    J(a,t)=c_(d+2)/c_d+c_d^(-2) in F_p,
using p/tau^(p-1)=-1 mod tau. For g>=4 use J=c_(d+2)/c_d.

Here are the small-prime residues for f=X^3+X:
    p    d   c_d  c_(d+2)   J
    7    2    3       3      5
    11   4    9       8     10.
At p=7 the d+2 moment has an EXTRA contribution from X^12=X^(2(p-1)); it is -(a^4+4 a t^3)/4!, not merely the X^(p-1) coefficient. At p=11 only X^10 contributes to the d+2 moment, with coefficient binom(6,4)a^2 t^4. These exact endpoint calculations, and the scaled coefficients below, can also be replayed by the diagnostic.

For f_e, c_d(e)=e^d c_d(1), c_(d+2)(e)=e^(d+2)c_(d+2)(1) in F_p, just by scaling the moments. At g=2 (p=7,11), e^(-2d)=e^2 in F_p^*, so J(e,e)=e^2 J(1,1) including the correction. At larger p this relation is immediate from the ratio formulas. Therefore J(e,e) differs from J(1,1) whenever e^2!=1, at every p>=7.

## 3. A root-of-unity separation lemma

Every root of unity in K=Q_p(zeta) is mu zeta^j with mu in Z_p, mu^(p-1)=1 and j in F_p. In fact a root of order prime to p injects into F_p^* by reduction (the simple roots of X^m-1 lift uniquely), and the roots of X^(p-1)-1 are already in Z_p by Hensel. The p-primary factor has order at most p, since Q_p(zeta_(p^2)) has degree p(p-1), larger than [K:Q_p]=p-1; the degree follows from Eisenstein on Phi_(p^2)(1+X), or the standard local cyclotomic theorem. This establishes the assertion for all finite orders.

Suppose two lower roots with the same d have the expansions in section 2, and their ratio is a root of unity in K. The ratio has nonzero constant residue, no relative linear term in tau, and relative quadratic term J'-J (the unit c'_d/c_d belongs to Z_p). If it is mu zeta^j, comparison modulo tau^2 forces j=0: mu agrees with its residue lift modulo tau^(p-1), while zeta^j=1+j tau+O(tau^2). Then comparison modulo tau^3 forces J'=J. Consequently, any unequal values of J preclude root-of-unity ratios. Higher-root ratios are inverses of lower-root ratios; cross lower/higher roots have different valuations. Thus if J differs, the two quadratic inverse-root multisets are completely disjoint after every positive power, and each individual pair also remains distinct. This is a local obstruction to an equality of algebraic numbers: any global equality of powers would hold in this fixed p-adic embedding.

For the scaled family f_e, section 2 shows that **all (p-1)/2 polynomials indexed by e modulo sign have disjoint powered-root multisets, at every positive power**. The same sign gives identical A because f is odd and x->-x permutes the field. This establishes the key uniform arithmetic separation, without number-field factoring or finite search.

For p>=13 there is a stronger classification: for arbitrary a,t!=0, the lower-root J invariant is a fixed nonzero multiple of w=t^3/a. Different w yield complete separation by the lemma. Equal w imply identical A: choosing s=t'/t gives a'=a s^3 and a change of variable x->s x. Thus the groups are exactly indexed by w in F_p^*. In p=1 mod 3 the monomial (t=0) cubics have J=0 and cannot collide with these groups. In p=2 mod 3 the monomial roots have valuation (p-1)/2, also excluding collision. Quadratic roots likewise have valuation (p-1)/2. This separation is for every positive power, not only the first power.

## 4. Fourier obstruction on every extension and progression (Theorem A)

Let F_k(g) count elements of F_(q^(hk)) with first-three power traces g=(u,v,z) over F_q. The additive Fourier transforms are the sums S_k(chi) of the corresponding cubic polynomials. Write the Fourier inversion convention with chi(g)=zeta^Tr_(q/p)(c u+b v+a z); every nontrivial transform is a finite sum of exponentials, by the Euler-product argument over F_q. In particular the two characters corresponding to f=X^3+X and f_e=e(X^3+X) for e^2!=1 have transforms
    -(alpha^(rh))^k-(beta^(rh))^k,
    -(alpha_e^(rh))^k-(beta_e^(rh))^k,
by transitivity of trace and the prime-field identities. The supports are disjoint by section 3.

If every error F_k(g)-q^(hk)/q^3 had a rational-weight finite exponential representation on a tail, collect all bases lambda in their finite union. By Vandermonde uniqueness on sufficiently large consecutive k, these collected coefficients c_lambda(g) are unique, and the Fourier coefficient sum_g c_lambda(g)chi(g) is the corresponding coefficient of S_k(chi). Automorphism zeta->zeta^e of Q(zeta) sends it to the coefficient for chi^e at the SAME lambda, because c_lambda(g) is rational. No Galois action on lambda is needed or assumed. Therefore supports for chi and chi^e must agree, a contradiction.

For the count of distinct bad targets, use the actual Fourier inversion expansion over F_q: the coefficients c_lambda(g) are q^(-3) times sums of integer multiplicities of inverse-root powers times chi(g)^(-1). They lie in Q(zeta). For scalar e in F_p^*, sigma_e(c_lambda(g))=c_lambda(e g). The zero vector has rational coefficients. Any nonrational target g is therefore nonzero and its p-1 distinct scalar multiples are all nonrational. Newton identities give an invertible map between power traces and elementary traces since p>3. For L>=3, if all full L targets at n=Mk had the asserted formula, summing over the other L-3 target coordinates would give rational-weight representations for every first-three target, contradicting the theorem with h=M. The minimal-position consequence for square fields follows from the separately proved first-two-trace classification of Agent34 and Agent13. This completes Theorem A.

## 5. Exact full-target classification (Theorem B)

Now q=p>=13 and n=pk. Use the same additive Fourier expansion. Completing a cube in aX^3+bX^2+cX for a!=0 replaces it by aX^3+tX plus a constant, where t=c-b^2/(3a). The constant contributes zeta^(n constant)=1 on n=pk. Thus every w=t^3/a!=0 has its own two distinct inverse-root powers, and no other character contributes to them (section 3). The coefficient numerator, apart from the common minus sign, is exactly
    C_w(u,v,z)=sum_{t!=0} sum_b zeta^(-[a z+b v+(t+b^2/(3a))u]),
    a=t^3/w.
Vandermonde uniqueness forces every such C_w to be rational for a conjectured formula. Conversely if all collected coefficient numerators (including the remaining monomial and quadratic groups) are rational, they are integers as cyclotomic integers. Taking one root representative from each power group gives precisely Granger's formula with s=0: all representatives are algebraic integers of Weil norm sqrt(p). No rational denominator can repair a nonrational collected coefficient.

Case u=0. Summing over b makes C_w=0 if v!=0. If v=0,
    C_w=p sum_{t!=0} zeta^(-t^3 z/w).
This is an integer for z=0. For z!=0 it is an integer if p=2 mod 3 (cubes permute the nonzero field), and irrational if p=1 mod 3 (multiplicities 3 on a proper nonzero cube coset and 0 on the other cosets). For the latter assertion, the only rational-coefficient relation among 1,zeta,...,zeta^(p-1) is a multiple of their sum, by Phi_p; a rational sum must have constant coefficients at every nonzero exponent.

Case u!=0. Complete the square in b using the quadratic Gauss sum:
    D=z-3v^2/(4u),
    C_w=chi(-u/3) chi(w) G T(D/w),
    T(k)=sum_{t!=0} chi(t) zeta^(-u t-k t^3).
Indeed sum_b zeta^(-u b^2/(3a)-b v)=chi(-u/(3a))G zeta^(3a v^2/(4u)), and chi(a)=chi(t^3/w)=chi(t)chi(w). If D=0 then T(0)=chi(-u)G, so C_w is rational using G^2=chi(-1)p.

If D!=0, suppose all C_w rational. Applying zeta->zeta^e to the defining sum C_w sends w to e^2 w, as (a,b,c,t) all scale by e. Thus rationality for all w implies T(k)=T(e^2 k) for all nonzero k and all e!=0, because chi(e^2w)=chi(w). It holds trivially for k=0. Write
    H(x)=sum_{t!=0, t^3=x} chi(t) zeta^(-u t).
The additive Fourier transform of H is T, so invertibility implies H invariant under all nonzero square multiplications. This is impossible:
* p=2 mod 3: the cube map is bijective, and H(x) at nonzero x consists of one signed root of unity. Multiplication by a square !=1 changes its preimage t. Equality would force zeta^(u(t'-t))=+/-1; p odd and u!=0 make this impossible.
* p=1 mod 3: H has support exactly the nonzero cubes. Each fiber has three t differing by cube roots of unity, which are squares, so the three signs agree. A sum of three pth roots cannot vanish (Phi_p and p>3). The nonzero cube set is not invariant under all squares, since a generator squared is not a cube.
Consequently D!=0 always gives a nonrational C_w for at least one w.

Remaining character groups. Quadratic characters a=0,b!=0 contribute in the two distinct groups indexed by chi(b), with numerator sum_{chi(b)=s} sum_c zeta^(-b v-c u). This vanishes for u!=0 and is p times the quadratic period for u=0. It is integral if v=0, irrational if v!=0 (quadratic period has two different nonzero multiplicities). No nonmonomial cubic can collide with quadratic groups by section 3.

For monomial cubics t=0:
* p=1 mod 3: the three a cube classes give the usual cubic Gauss pairs. More explicitly if rho is a multiplicative character of order 3, A(a,0)=rho(a)^(-1)G(rho)+rho(a)G(rho^(-1)); their product is p since rho(-1)=1, and the inverse roots are negatives of the two terms. Each pair has different valuations by section 2; different cube classes have distinct pth powers within a given slope since p is coprime to 3. They are separate from all other groups (sections 2–3). For any cube class B the numerator is sum_{a in B} sum_b zeta^(-[a z+b v+b^2 u/(3a)]). If u!=0,D=0 it equals chi(-u/3)G sum_{a in B}chi(a)=0: the cube class contains equally many squares and nonsquares. For u=v=z=0 it is a cardinality; for u=0,v!=0 it is zero.
* p=2 mod 3: A(a,0)=0 for all a!=0, so the pair is +/-sqrt(-p), independent of a. Its numerator sum_{a!=0} sum_b has the same expression as above. If u!=0,D=0 it is zero; if u=0,v!=0 it is zero; if u=v=0 it is p(p-1) for z=0 and -p otherwise, always integral. These powers coincide with the two quadratic groups exactly when chi(-1)=-1, and then one adds their numerators (still zero for u=0,v!=0 on the monomial side). For chi(-1)=1 the two root sets cannot coincide at pth powers since their ratio is a fourth root of unity of order four and p is odd.

Therefore quadratic coefficients yield failure whenever u=0,v!=0 without cancellation, and none of the remaining groups creates an additional obstruction in the positive cases established for C_w. Nonzero linear characters contribute no error. This proves both directions of the exact classification and its stated counts. All power-to-elementary conversions are identities over F_p. No computational assumption enters the theorem.

## 6. Reproducibility

[sims/cubic-separation-agent38.py](../sims/cubic-separation-agent38.py) checks the finite-field Taylor coefficients for the scaled family at all primes 7 through 97 (1028 instances), including the correction in p=7,11; checks the invariant w for all (a,t) at p=13,17,19,23; and checks integer/rational character coefficient group sums for every target at those four primes (using exact exponent multiplicity vectors, not approximate roots). Outputs:
    p=13: 2197 targets, 157 valid, 2040 fail
    p=17: 4913 targets, 289 valid, 4624 fail
    p=19: 6859 targets, 343 valid, 6516 fail
    p=23: 12167 targets, 529 valid, 11638 fail
All PASS. The grouping and all-prime extrapolation are justified by the analytic proof, not by finite testing. This is separate from the independent ternary checker and the prior modular p=7 checker.

## 7. Independent acceptance of Agent27's extension

I inspected Agent27's exact [persistent-cubic-agent27.md](persistent-cubic-agent27.md) blob 534e68ac70e5ca36f7dd785733edb71462caf775 at head dbf1946582c6cefc8bde8c6814aab1125cc503a2. **Mathematical ACCEPT**, companion only. Sections 1 and 3 use the fixed-base Fourier support argument and tail Vandermonde correctly; Galois acts on coefficients only. The arithmetic separation certificate has correct two prime evaluations, shows both discriminants nonsquares and their product nonsquare in Q(zeta_7) by integrally reducing a hypothetical square root, and hence the intersection is K. The nonintegral A^2/7 excludes roots whose ratio is torsion; each positive power outside K then cannot agree across distinct quadratic fields. The p-1 target orbit follows from covariance of the actual Fourier expansion. The universal full-target zero-residue criterion in section 4 follows in both directions from Fourier inversion and integral, Galois-fixed numerator weights. The local proof above independently rederives the p=7 separation and extends it uniformly. No change to the original verified count.

## 8. Priority and open boundaries

Classical background: exponential sums/Euler products, Weil bounds, Newton identities, local cyclotomic arithmetic, Gauss sums, and Fourier inversion. The p-adic moment expansion is proved explicitly; the slopes themselves are not claimed new. The distinctive new results are the uniform powered-spectrum separation sufficient to refute Granger's literal integer weights over all fields of characteristic >=7, and the exact full first-three-target classification over the prime fields >=13. Bounded searches 2026-12-04 for Granger integer weights and cubic Galois spectra identified classical Airy/Weil sum work but not these explicit Granger consequences; broader novelty not certified. The original source scope/priority is covered in the original reviews; new theorem requires independent verification and scoped priority separately. Next: p=5 quartic and p=3 Witt-coordinate obstructions, p=7,11 exact target grouping, higher residue criterion, and explicit target classification over extension fields.
