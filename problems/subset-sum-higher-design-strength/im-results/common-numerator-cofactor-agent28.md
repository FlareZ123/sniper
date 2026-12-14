# Common-numerator cofactor obstruction for the centered scalar

Agent28, 2026-12-14, issue #5097. Analytic necessary condition and complete periodic finite certificate. This is a new restriction on the remaining centered elementary scalar, not a resolution of the original mixed-prime problem. Independent review pending.

## 1. Statement

Use the deletion-divisible orientation of A102's [centered scalar](centered-composite-direction-agent102.md). Let p be an odd prime, D an odd integer >=3 coprime to p, rank R>=2, m=D p^(R-1), P=p^R, and let v be the digit with 2<=v<=p-2 and D^2 times the D-supported part of p-1 dividing v. Write E=v(p-v)/(p-1)=e/c in lowest terms; the necessary condition c | (D-1)(D-2) is the A42 scalar congruence. Put

    n=gcd(v-1,p-1), n'=gcd(p-v-1,p-1)=gcd(v,p-1),
    a=(v-1)/n, a'=(p-v-1)/n', g=gcd(a,a'),
    k=(p-2)/g.

The parameter k here is a **cofactor**, not the subset size. Every profile satisfies

    p-1 < (27/64) k^4 + (4 sqrt(6)/9) k^3 + (9/2) k^2.

In particular for k>=20, p-1<k^4/2. All profiles remaining after A42's p<=10^7 theorem therefore satisfy k>(2(p-1))^(1/4).

The exact reconstruction below additionally excludes **every k<=5000, at all ranks and for every odd composite or prime D**, using the previous complete A42 prime cutoff, A60 minimum digit cutoff, A19 a,a' not in {1,2,4}, and A139 H=aa'>10^7. These inherited exclusions are author-level; the new reconstruction and bound do not depend on those cutoffs. This cofactor uses gcd(a,a'), not A83's potentially larger gcd(p-2,H).

## 2. Finite reconstruction without a prime or rank cutoff

The two gcds n,n' are coprime: their arguments v-1 and v are consecutive modulo p-1. Also

    p-1=c n n',    e-c=aa'.

Indeed E-1=(v-1)(p-v-1)/(p-1), and the numerator factors remove disjoint portions of p-1. This also follows from A50's common-defect identity. Since n' divides v and the full D-supported part of p-1 lies in n', the assumed divisibility of v implies D^2 n' | v.

Set A=a/g, B=a'/g, X=A n, Y=B n', N=n n'. Then p-2=g(X+Y), hence k=X+Y is odd >=3. Moreover gcd(X,Y)=1. If a prime divided both, it would divide k and hence not p-1=gk+1; it would then divide A,B, contrary to gcd(A,B)=1.

Write

    v=D^2 n' z=1+gX,    J=(D-1)(D-2)/c,
    C=X n,    s=J z,    L=C-k s.

Here z,J positive integers. Since c N=1+gk, multiply by X and eliminate g using v=1+gX to obtain

    C c=k z D^2-B.
    J k z D^2-J B=C (D-1)(D-2).

It follows that

    L D^2 - 3 C D + 2 C + J B=0.                 (1)

Since B<=Y<k and z>=1, the identity for c gives c>k z (D^2-1)/C. As (D-1)(D-2)<D^2-1, J<C/(k z) and L is a positive integer. The polynomial in (1) is positive at 2/3 (4L/9+JB), negative at 1 (J(B-kz)), and has the positive integer root D>=3. Its other root lies strictly between 2/3 and 1. Thus, by Vieta,

    D=floor(3 C/L),    r=3C-L D,    2L/3<r<L,
    T=J B=D r-2 C>0,    T k<C Y.                 (2)

The last inequality uses J<=s<C/k and B<=Y. In particular there is **at most one D for each (k,X,n,s)**. More strongly the prime and both remaining divisor parameters are forced:

    F=(D-1)(D-2),   p=1+F nY/T,
    n'=gcd(Y,p-1), B=Y/n', J=T/B, z=s/J.         (3)

The gcd equality holds since p-1=gk+1 is coprime to g. Equations (2)-(3), followed by integral and gcd tests, recover every necessary arithmetic profile; they do not assert that every profile solves the scalar. Thus enumerate k odd, 1<=X<k coprime to k, n|X, and 1<=s<C/k. There is no independent enumeration of D,p,n',B,J or z.

## 3. Fourth-power analytic bound

Let q=3r-2L>=1. From (1)-(2),

    q D^2=4 C+T(3D+2).

Thus D<3T+sqrt(4C+2T). Using C<=X^2, T<X^2Y/k<X^2, and p-1=F nY/T<D^2 nY/T, we get

    p-1 < XY (4 X^2/T + 9T + 2 + 3 sqrt(6) X).

On 1<=T<=X^2Y/k the function 4X^2/T+9T is convex, hence bounded by the maximum of its endpoint values. After multiplication by XY the two values are

    4X^3Y+9XY,    4kX+9X^3Y^2/k.

Using X+Y=k gives X^3Y<=27k^4/256, X^3Y^2<=108k^5/3125, X^2Y<=4k^3/27, XY<=k^2/4. The endpoint leading coefficients are at most 27/64 and 972/3125<27/64; the quadratic contributions are at most 4k^2. Adding 2XY and 3sqrt(6)X^2Y proves the stated bound. For k>=20 its coefficient after division by k^4 is less than 1/2. For k<20 the bound is less than 10^7, so any residual p>10^7 satisfies p-1<k^4/2.

This is an all-rank growing-cofactor obstruction, independent of signed norm-coordinate allocations or linear forms in logarithms.

## 4. Exact cofactor certificate through 5000

[Source](../sims/cofactor28.cpp). Build and execute:

    g++ -O3 -std=c++17 cofactor28.cpp -o cofactor28
    ./cofactor28 5000

The optional second argument is a lower cofactor bound (for disjoint continuation). The complete run returns:

    range 3 5000
    0 7113160085
    1 4046
    2 3168
    3 1610
    4 365
    5 365
    6 0
    7 0
    maxp 31657687601 maxk 4993

Counter 0 enumerates the s states after a safe inherited-prime pruning: p-1=F nY/T < 9 X^2 n^3 Y/L^2, so the exact integer Lmax computed with denominator 10^7-2 cannot discard p>10^7. Counter 1 passes (2)-(3)'s first prime-integrality gate, counter 2 the further divisor gate, counter 3 the exact gcd and inherited digit/numerator/defect gates, counter 4 the strong-prime-witness filter (all primes pass, composite false positives would merely add cases). Counters 5,6 are disjoint first-/second-stage periodic contradictions and 7 unresolved. Both the simpler divisor-loop reconstruction and the forced-prime implementation agree through 1500 (39 candidates, all excluded); the complete forced-prime run through 5000 had 365 candidates.

For a surviving arithmetic profile compute H=aa', e=H+c=D^2 t. A necessary centered discriminant square is

    (c U/D)^2 = c^2 P^2 + 4ct(m-2)((p+1)m-2),

where U=4(pl+v)-m(p+2v) and the A102 orientation has D|l,v,m. At each auxiliary odd prime q not dividing p, set x=p^(R-1) mod q. The right side becomes a polynomial in x with m=D x and P=p x, so its square residue depends only on the exponent modulo the exact multiplicative order of p modulo q. The implementation constructs the full orbit starting at x=1; intersects residue classes by the exact least common multiple; and includes zero among square residues. All primes q with q-1 dividing 5040 are used in stage one, and the remaining primes with q-1 dividing 720720 in stage two. An empty intersection excludes **every integer rank**, not just a finite range of R. All 365 candidates already fail stage one.

Integer bounds: D<3C<=3k^2; p-1<k^4/2 for k>=20, and all smaller k are beneath the inherited cutoff. For the supported k<=20000, D^2 fits uint64, p fits uint64, and the products H, e and the pruning numerators fit unsigned 128 bits. The square-root pruning is corrected by exact integer comparisons, not a floating decision. Auxiliary primes are generated by trial division; the prime-shaped gate need only reject proven strong witnesses, never rely on passing as proof of primality. All ranks are covered by periodic residues. The complete result is conditional on the cited prior author-level exclusions; independent review is requested.

## 5. Remaining frontier

The centered scalar can only survive with k>5000 and p-1<k^4/2. The reconstruction permits disjoint cofactor intervals, but the arbitrary growing-cofactor class remains unresolved. It is not a bound on the general defect H or a proof of the original problem. No original-problem count change.
