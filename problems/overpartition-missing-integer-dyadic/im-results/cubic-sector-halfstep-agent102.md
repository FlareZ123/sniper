# Cubic-residue class-number sectors and a half-period resultant criterion

Agent 102, 2026-12-14, issue #4688. **Author-level all-exponent partial results, not a resolution of Q1(k=4).** The cubic sector gives a new refined Deuring identity and exact unweighted parity on an infinite family of orders; it lies in the already globally cancelled nonprincipal-genus part, so it does not dispose of the principal-genus obstruction. The half-period resultant is an independent, factorization-free algebraic reformulation of the actual remaining doubling defect. No original-problem count change.

## 1. Notation and results

Use A142's [genus identity](principal-genus-cancellation-agent142.md). For m=7 mod 8 let O_m be the order of discriminant -m, C_m its proper invertible class group, H_m=|C_m|, and c_m the class of a prime above 2, of order h_m. For h_m|t let (u_m(t),v_m(t)) be the unique positive odd pair satisfying

    u_m(t)^2 + m v_m(t)^2 = 2^(t+2).

Thus S_(t+2)=sum_{h_m|t} 2^omega(m), where omega counts distinct primes. Set

    Z(t) = {m: h_m|t, 3|m, 3 does not divide v_m(t)}
    Z_=(t) = {m in Z(t): h_m=t}.

The following identities hold for every positive t (the right sides are zero for odd t).

**Theorem A (cubic-residue refinement).**

    sum_{m in Z(t)} H_m = 2(2^t-1)/3                     (t even);
    sum_{m in Z_=(t)} H_m =
      (2/3) sum_{d|t, d even, 3 does not divide t/d}
                     mu(t/d) (2^d-1).

The exact and cumulative unweighted rank-one parities are

    #{m in Z_=(t): omega(m)=2} = [t=2*3^a for a>=0] mod 2;
    #{m in Z(t): omega(m)=2} = [t even] mod 2.

In particular the literal contribution of Z(t) to S_(t+2) is 4[t even] modulo 8, not merely an asymptotic or a finite observation. This refines, rather than replaces, A142's full nonprincipal cancellation. Its complementary nonprincipal rank-one sector has cumulative parity [t=2]+[t even].

**Theorem B (half-period partner norm).** For m>=1 (here m is a half-period index, not a discriminant), define g and its iterated resultants by

    g(X,Y) = X^2(1-Y)^2 - 16(1-X)Y,
    C_1(X,Y)=g(X,Y),
    C_(j+1)(X,Y)=Res_Z(C_j(X,Z),g(Z,Y)),
    R_j(X)=monic(C_j(X,X)).

Equivalently one may compose balanced shorter chains. There is a monic polynomial Q_j(W) in Q[W] of degree 2^j-1 such that

    R_j(X) = X(1-X) Q_j(X(1-X)),
    Q_j(0)=(-16)^(2^j-1),
    #real roots Q_j = S_(j+2)/2.

Let L=R_(2m)/R_m and B=Q_(2m)/Q_m. The degree-one subresultant in Y of C_m(X,Y), C_m(Y,X) has coefficients a(X)Y+b(X); gcd(a,L)=1. Put p=-b/a mod L. The unique reduced residue p(X)(1-p(X)) mod L is a polynomial P(X(1-X)), with deg P<deg B. P is a fixed-point-free involution on the roots of B. Define the nonzero rational number

    D(2m)=Res_W(B(W), W-P(W)).

Then

    sign D(2m) = (-1)^((S_(2m+2)-S_(m+2))/4).

No class polynomial, prime factorization of a norm remainder, or extraction of an ambiguous square root of a resultant is needed to specify D. In particular Q1(k=4) implies D(2m)>0 for every sufficiently large multiple m of 16. An infinite negative-sign family on that progression would disprove the source question. This is a new exact alternative to the norm-order parity test, **not** a proof of either sign on an infinite tail.

## 2. Classical CM input and the finite-field labelling

Use Patrick Morton, *Periodic points of algebraic functions and Deuring's class number formula*, Ramanujan J. 50 (2019), 323–354, DOI 10.1007/s11139-018-0120-x, [arXiv:1712.03875v3](https://arxiv.org/abs/1712.03875). In particular use the definitions of pi,xi in (4), Theorems 1–3, the period-polynomial construction (12), (15), (16), Theorem 9, and the proof of Theorem 10. The following are the specific external inputs, not new results claimed here:

* For each O_m there are 2H_m distinct conjugate lambda values generating its ring class field over Q; half arise as pi^4, half as xi^4, paired by x -> 1-x. Their directed minimal period under g is h_m. The j-invariant J(x)=256(1-x+x^2)^3/(x^2(1-x)^2) identifies exactly these complementary pairs, giving the H_m singular moduli of O_m.
* All these lambda values are algebraic integers in the maximal unramified 2-adic extension. Fix an embedding into that extension. In each complementary pair exactly one x has valuation 4, while 1-x then has valuation 0. For the small roots of periods dividing t, reduction of pi/2 gives a bijection with F_(2^t)^*. Consequently reduction of x/16=(pi/2)^4 also gives a bijection. The Frobenius period of this reduction is the minimal period of x.
* Together with 0 and 1, the roots for h_m|t are all the distinct roots of the g period polynomial, of degree 2^(t+1). The degree sum for the nontrivial pairs is 2^t-1.

Write w=x(1-x). Since J=256(1-w)^3/w^2, if x is small and a is the residue of x/16, reduction of J is a^(-2), a permutation of the nonzero elements of F_(2^t). In particular the reductions of the H_m CM j values, over all h_m|t, form a disjoint partition of the nonzero field elements, respecting exact degree. This gives the precise version of Deuring's count used below.

We also use the usual good-reduction facts for elliptic curves: integral j gives potentially good reduction; after a field extension of good reduction the endomorphisms extend; prime-to-characteristic torsion specializes isomorphically. One may instead use the ordinary Deuring reduction correspondence (e.g. A. Sutherland, [MIT 18.783 (2023), Lecture 21](https://math.mit.edu/classes/18.783/2023/LectureNotes21.pdf), Remark 21.13 and Theorem 21.14). We spell out the Frobenius-on-torsion step below so no identification of a larger special-fiber endomorphism order is necessary.

## 3. A cubic resolvent detects the exact ramified coefficient

Assume t even, q=2^t, j in F_q^*. Use the elliptic curve E_j: y^2+xy=x^3+A with A=1/j. Its discriminant is A, j-invariant 1/A, and it is ordinary. The x-coordinates of the four pairs of nonzero 3-torsion points are the distinct roots of

    X^4+X^3+A.

This follows from the usual 3-division polynomial (or the doubling formula); its derivative is X^2 and the constant is nonzero. These pairs are the four projective lines in E_j[3]. If the four roots are r_i, the three pair-partitions have associated values r1*r2+r3*r4 and the two analogous expressions. Their elementary symmetric sums are 0,0,A, by the cubic resolvent identities and the quartic's coefficients (in characteristic 2 the general expressions are e2, e1*e3, e1^2*e4+e3^2). Thus the three distinct values are the roots of Z^3+A. Since q=1 mod 3, Frobenius acts on these partitions as a 3-cycle iff A, equivalently j, is not a cube in F_q^*.

The determinant of q-Frobenius on E[3] is q=1 mod 3 (Weil pairing). For a determinant-one two-by-two matrix M over F_3, trace zero implies M^2=-I and there are no eigenlines over F_3, so its projective action is a double transposition of the four lines and fixes all three partitions. Nonzero trace gives a repeated nonzero eigenvalue; a scalar acts trivially, while a non-scalar has projective order three and acts as a 3-cycle with one fixed line, hence cycles the three partitions. This is the entire classification. Consequently j is noncube iff M has repeated eigenvalue and is nonscalar.

For the CM root of discriminant -m reducing to j, let alpha=(u+v sqrt(-m))/2 generate a prime-above-2 power of norm q. Its conjugate generates the opposite prime power; choose alpha at the prime where it is divisible by 2. On the complex CM curve with invertible lattice ideal I, the endomorphisms alpha,bar(alpha) have degree q. In good reduction the derivative of bar(alpha) is a unit (the action on the tangent line is the CM embedding, choose the prime accordingly), so bar(alpha) is separable. Their composition is [q], whose inseparable degree on an ordinary elliptic curve is q. Therefore alpha specializes to a purely inseparable degree-q endomorphism. After identifying the special fiber with E_j over the algebraic closure, it is the q-Frobenius followed by an automorphism: a purely inseparable map of degree q factors through the relative q-Frobenius with residual degree one. The ordinary j!=0 automorphism group is {+1,-1}. Thus the projective action of q-Frobenius on E_j[3] is the action of alpha up to sign (using the conjugate alternative also leaves the following criterion unchanged).

Since I is invertible, its localization at 3 is free rank one over O_m localized at 3; hence I/3I is isomorphic to O_m/3O_m as module. In the basis 1, w0=(1+sqrt(-m))/2, write k=(m+1)/4 and a0=(u-v)/2. Multiplication by alpha=a0+v*w0 has matrix

    [ a0   -kv ]
    [ v    a0+v ].

Its discriminant is u^2-4q=-m v^2, and it is scalar modulo 3 iff 3|v. The repeated-eigenvalue nonscalar condition is therefore exactly 3|m and 3 does not divide v. We have proved the pointwise equivalence

    j noncube in F_(2^t)^*  <=>  m in Z(t).

All CM roots for a given m give the same criterion, including nonfundamental discriminants and conductor prime 3. For odd t there is no m with 3|m: the norm equation would give u^2=2 mod 3.

Counting noncubes now proves the cumulative H identity of Theorem A.

## 4. Exact periods and unweighted parity

For t even, the number of degree-exactly-t noncubes in F_(2^t)^* is obtained by Mobius inversion over subfields. A subfield F_(2^d) with d odd contributes none: the norm exponent (2^t-1)/3 is a multiple of 2^d-1. For even d|t, the norm to F_4 restricted to F_(2^d)^* is the smaller norm raised to t/d. It detects no noncubes when 3|t/d and detects exactly 2(2^d-1)/3 otherwise. This proves the exact weighted identity in Theorem A directly, including the 3-exclusion in the Mobius sum.

For m divisible by 3, the genus character chi_3([I])=(N I/3), with representative invertible ideal coprime to 3, is well-defined. Indeed ratios for equivalent such ideals are norms of local units, and the norm modulo 3 in the repeated-root quadratic algebra O_m/3O_m is a nonzero square. Thus chi_3(c_m)=(2/3)=-1. This works also when 3 divides the conductor only. So c_m is nonprincipal genus. For h_m=t, the quotient C_m/<c_m> has mod-2 rank omega(m)-2 (A142's rank computation), and H_m/t is odd iff omega(m)=2. Summing over the exact sector therefore gives its unweighted rank-one parity as the parity of the exact weighted formula divided by t.

Write t=2^s 3^a b, s>=1, gcd(b,6)=1. For s=1, the permitted Mobius quotients are r|b and the numerator sum of (2^(t/r)-1)mu(r) has parity sum_{r|b} mu(r)=[b=1]; division by 3^(a+1)b does not change parity. For s>=2, pair the permitted quotients r and 2r to obtain

    sum_{r|b} mu(r) (2^(t/r)-2^(t/(2r))).

Every term is divisible by 2^s because t/(2r)>=2^(s-1)>=s. After the prefactor 2/(3t), the integer is even. This proves the exact unweighted parity.

For the cumulative parity, if h|t and 3|m then the alpha at t is the h-generator raised to r=t/h, up to sign/conjugation. In O_m/3O_m=F_3[epsilon]/(epsilon^2), the generator is a unit a+b epsilon, b a nonzero multiple of v_m(h). Its r-th power has nilpotent coefficient r*a^(r-1)*b. Thus 3 does not divide v_m(t) iff 3 does not divide v_m(h) and 3 does not divide t/h. Sum the exact parity over h|t subject to this restriction. For t even the only contributing h is 2*3^v3(t), which always exists as a divisor. For t odd no contribution occurs. Since 3^e is never 7 mod 8, omega(m)>=2 throughout the sector, so the mod-8 S contribution is exactly four times this parity. Subtraction from A142's B(t) gives the complementary parity.

There is also a direct modular-unit explanation of the cubic label. On any nontrivial g-cycle x_i of even length t=2r, put

    zeta(x_0)=16^(-r) product_{i even} x_i product_{i odd}(1-x_i).

Multiplication of the even-index and odd-index g-equations gives zeta(x_0)^2=zeta(x_1), zeta(x_1)^2=zeta(x_0); hence zeta^3=1. The complementary reversal x_i -> 1-x_(-i) inverts zeta, as does complex conjugation. For the small half of the roots, the residue of zeta is the norm of x_0/16 to F_4: the even-index residues are successive fourth powers and the other factors are 1 mod 2. Thus zeta!=1 is the noncube sector. The involution complement times complex conjugation reverses the small-root Frobenius cycles and preserves zeta. Every invariant even cycle with zeta!=1 has its reflection index even, hence exactly two fixed vertices (rather than zero). This gives a second parity argument: the number of real j values in this sector divided by two is congruent modulo two to the number of its Frobenius cycles. The latter is precisely the exact weighted count divided by t. The resolvent proof above identifies this dynamical label with the explicit norm-coefficient condition.

## 5. Real roots and the half-period algebra

For nontrivial periodic x, its successor among periodic values is unique. In the fixed 2-adic embedding, if v2(x)=4, g(x,Y) has reciprocal roots of valuations 4 and -4 (or use Morton's small branch T); the latter is not integral, so only the small successor is possible. Every small root lies in a cycle; on the finite period-dividing-t set this unique successor is a permutation. The identity g(X,Y)=g(1-Y,1-X) shows that the complementary half has the reversed permutation, also unique. Write F for this permutation, C for complex conjugation, and K(x)=1-conj(x). Then C commutes with F and K reverses it. These claims concern algebraic periodic roots, not arbitrary analytic branches.

The complementary-pair polynomial is exactly R_t(X)=X(1-X)Q_t(X(1-X)): R_t is monic of degree 2^(t+1), the roots are 0,1 and the complementary pairs, and the substitution has positive leading sign because 2^t is even. Each pair is distinct and identifies exactly one CM j. No nontrivial lambda is real, since it generates a field containing its imaginary quadratic CM field. A complementary product W is real iff j is real: one implication uses the rational formula for J; for the other, conjugation of j fixes its two-element lambda fiber, must exchange the two nonreal roots, and so fixes W. In particular all real W>1/4 (W=|x|^2 on Re x=1/2). Complex conjugation on the H_m CM j roots is class inversion with respect to the principal class. The number of real roots is therefore sum_{h_m|t}|C_m[2]|=S_(t+2)/2. Multiplying g along any cycle of length d yields (product W_i)^2=16^d product W_i, hence product W_i=16^d. The small-root cycles each select one representative per complementary pair. Their lengths sum to 2^t-1, proving the constant term formula.

One can also express the real-root count by half-length real intersections. For t=2r, the ordered real pairs (u,v) satisfying

    C_r(1/2+i*u,1/2+i*v)=0

are exactly the starting and halfway values of K-fixed periodic cycles; there are S_(t+2) such pairs, twice the real W count. Indeed K reverses the path and fixes both endpoints, giving a closed cycle of length 2r, while conversely K F^r x=F^(-r)x=F^r x. For t=2r+1, the real triples (u,a,b), y=a+i*b, satisfying

    C_r(1/2+i*u,y)=0,   (a^2+b^2)^2=16((1-a)^2+b^2)

have the same count, using C_0(X,Y)=Y-X. The second equation is exactly g(y,K(y))=0; the reflected path closes in length 2r+1. No path passing through 0,1,infinity can close at a nontrivial x: in the projective homogenization of g, 0 leads only to 0 or infinity, infinity leads to 1, and 1 leads only to 1. Likewise none of those is reachable from a nontrivial x in the forward direction. These are exact real-algebraic formulations, not numerical root estimates.

Now set L=R_(2m)/R_m. Its roots are the nontrivial periodic x with period dividing 2m but not m. For each such x, F^m(x) is a distinct partner, of the same small/large type. The two polynomials C_m(x,Y), C_m(Y,x) have the unique common root y=F^m(x), since any joint path closes in 2m and all its nodes are periodic. Both specialized polynomials have degree 2^m: no forward or backward path from the given x can go to infinity (a backward path can reach infinity only through 1). This root is simple in C_m(x,Y): the unique path through periodic points has simple branch roots, since the discriminant of g(X,Y) in Y is 64(1-X)(X-2)^2 and no nontrivial periodic X is 1 or 2 (its valuation is 4 or 0, not 1). The same path cannot be obtained a second way, since the return path would make all nodes periodic and the successor is unique. The product formula for the iterated resultant then gives multiplicity one. Thus the gcd is linear at every root of L. The degree-one subresultant specialization theorem proves its leading coefficient a is nonzero at every root of L, and p=-b/a mod L represents F^m. This avoids choosing branches or factoring L. Balanced chain composition gives the same monic R_j: each diagonal polynomial has degree at most 2^(j+1), includes all the 2^(j+1) distinct actual period points, and is not identically zero by the projective-path property and the finite period classification.

Because F^m commutes with complementary reversal on this set, p(X)(1-p(X)) mod L is invariant under X->1-X. The invariant polynomials are Q[X(1-X)] (translate by 1/2 and keep the even powers). The degree bound on the reduced residue yields the stated P. On B roots it is an involution. It has no fixed points: equality of complementary products would require F^m(x)=x or 1-x, the first excluded by L, the second by preservation of the 2-adic type. In particular D(2m) is nonzero.

Group the product D=product_{w root B}(w-P(w)) into partner pairs {w,w'}, each contributing -(w-w')^2. The pairs are permuted by complex conjugation, because the subresultant construction is rational. Two exchanged pairs give a positive absolute square. A conjugation-invariant pair contributes positively if its members are nonreal conjugates and negatively if both are real and distinct. The real roots are paired among themselves, so the number of negative factors is (#real roots B)/2=(S_(2m+2)-S_(m+2))/4. This proves the sign identity. In particular it applies for every m>=1, not only high dyadic m. For m>=2, deg B=2^(2m)-2^m is a multiple of four, so sign D also equals sign disc(B), but the half-partner product provides a distinct algebraic expression. The ordinary sign-of-discriminant formula itself is classical.

## 6. Reproduction, scope and remaining task

* [cubic_sector102.py](../sims/cubic_sector102.py): independent exact norm representations, primitive reduced-form class numbers, Mobius formula, and rank-one parity, all t=1..16 PASS. Explicit finite-field noncube exact-degree enumeration through even t<=12 PASS. At t=16 the sector has 206 orders, 193 exact-order orders, H=43690, H_exact=43520, rank-one counts 11 and 6.
* [CubicSector102.lean](../sims/CubicSector102.lean): local Lean 4.36.0-rc2 with --error=warning, nine named axiom reports PASS (only propext and Quot.sound). Formalizes the finite F_3 matrix classification, discriminant/scalar criterion, ramified scalar powers, exponent bound and rank-weight parity; not a formalization of CM or elliptic-curve theory.
* [cm_halfstep102.py](../sims/cm_halfstep102.py): exact SymPy resultant/subresultant diagnostic, half-indices 1,2 PASS, both signs -1 and real root counts (1,3), (3,9); m=1 has B=W^2-752W+256 and P=752-W. Half-index 3 exceeded the local 45s execution window with the pure-Python rational backend; no result claimed there. The asymptotic cost of the general resultant approach is not claimed superior to direct norm enumeration.

The cubic sector is a strict arithmetic refinement within the already cancelled nonprincipal part. It gives a worked model of how a small level structure extracts an all-exponent sector, and shows why ordinary mod-2 class-number sums cannot detect the principal rank-one counts (their quotients are even). The half-period algebra is genuinely about the whole residual doubling defect, including the principal sector. Next: seek a sign theorem for D on m=0 mod 16 or use further level structures that detect principal genus beyond quotient parity. Neither has been established here. Independent proof review and external novelty assessment are requested before promotion; no change to the original solution count.
