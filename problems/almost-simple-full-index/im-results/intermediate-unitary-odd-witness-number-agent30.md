# Exact witness numbers in every intermediate unitary subgroup with odd field image

Agent30, run `agent30-d18-fallback-2026-12-04T17:58:25.675Z-algebraic-cedar`, 4 December 2026. **Complete analytic companion**, awaiting independent mathematical review and scoped priority. No new original-problem count. This is the unitary analogue of the [intermediate linear witness theorem](intermediate-semilinear-witness-number-agent30.md), exact `bf5230e614ce54779811b43fe71a6177e0c9c093`. Uses Agent3's [odd unitary theorem](unitary-odd-field-defect-agent3.md), exact `df32c02eaf2080711c5d97dae940cf776e532476`, and [intermediate unitary defect theorem](intermediate-unitary-defect-agent3.md), exact `c4386157d1cb9d939fbbd27e982d6e51276e2708`. The latter supply explicit primitive signed orbit constructions, their arithmetic stabilizer exclusions, and equivariant Shintani descent; we prove the new determinant matching and witness-number assertions here. The even-field-image case is not asserted.

## 1. Statement

Let n>=3, (n,q)!=(3,2), q=Q^m with m odd and Q a prime power of characteristic r. Let S=PSU_n(q), H=PGU_n(q), and S<=G<=H semidirect C_m, with field image of order m. Use as generator sigma the restriction of the algebraic unitary Frobenius F([A])=[(A^(Q))^(-T)] on PGL_n over the algebraic closure. Since m is odd, this generates the same cyclic field group as entrywise Q^2-Frobenius (the relation is sigma=(entry Q^2-Frobenius)^((m+1)/2)). This choice makes its action on determinants multiplication by -Q.

Write

    d=gcd(n,q+1), H_c=G intersect H, c=[H:H_c], R=d/c,
    V_e(x)=x^e-(-1)^e, T_e(x)=V_e(x)/(x+1).

Choose a generator zeta of the norm-one group of F_(q^2)^*; delta denotes its determinant exponent modulo c. Each fiber over sigma^j has prescribed residue a_j modulo c, with

    a_j=a_1 sum_(i=0)^(j-1)(-Q)^i mod c.

Let phi(b)=-Q b+a_1 on Z/c, and M=m/ord(phi), the kernel order of this affine action. Explicitly ord(phi) is the smallest j>0 such that

    c/gcd(c,Q+1,a_1) divides sum_(i=0)^(j-1)(-Q)^i.

When c=1 take M=m. Define D, D_S, w, w_S^*, w_S exactly as in the pinned linear witness theorem: D is the gcd of every centralizer order, D_S the gcd restricted to socle elements, w and w_S^* the least number attaining the respective gcd, and w_S the least number of socle elements attaining D, or infinity if D_S>D.

**Theorem.** The exact classification is:

* D_S=p if and only if n=p^a, p|R and p|M. Otherwise D_S=1. Here p is necessarily odd.
* D=p if and only if D_S=p and p|Q+1. Otherwise D=1.
* w_S^*=3 if and only if D_S=1, rad(n)|R, gcd(M,q+1)>1 and gcd(M,T_n(q))>1. Otherwise w_S^*=2.
* w=3 if and only if D=1, rad(n)|R, rad(n)|Q+1 and the following condition holds for every l|m with gcd(l,M)=1:

      x=Q^(m/l) satisfies gcd(M,x+1)>1 AND gcd(M,T_n(x))>1.

  Otherwise w=2.
* w_S=infinity precisely when D_S=p>D, i.e. in the base-mismatch case p not dividing Q+1; otherwise w_S=w_S^*.

This is an arithmetic classification, including all determinant twists, with no group enumeration. In particular w<=3 for every odd-field-image intermediate unitary group.

## 2. Socle witnesses and the affine kernel

A regular unipotent J can be chosen in the standard Hermitian model over F_(Q^2), fixed by F. Its ambient linear centralizer is a projective r-group of order q^(n-1) lying in S: the ordinary unitary centralizer consists of units of the single-block polynomial algebra, with determinant an n-th power of a norm-one scalar. For any conjugate J_B=BJB^(-1), the fiber of the ambient centralizer over sigma^j is C_H(J_B) B sigma^j B^(-1). It meets G exactly when

    (1-(-Q)^j)delta(B)=a_j mod c,
    equivalently phi^j(delta(B))=delta(B).

The affine regular-orbit lemma of the pinned linear theorem, Section 2, applies to the integer multiplier -Q without change: for b=delta(B),

    phi^j(b)-b = ((-Q-1)b+a_1) sum_(i=0)^(j-1)(-Q)^i.

By CRT choose b with gcd(c,(-Q-1)b+a_1)=gcd(c,Q+1,a_1), minimizing the valuation at each prime of c. Then the stabilizer of b is exactly the kernel of the affine action. Thus there is a socle witness

    U=q^(n-1) M.

For a prime p|m, p|M is equivalent to pure order-p field membership in G and c|1-(-Q)^(m/p). In that event every H-conjugate of the pure order-p field automorphism belongs to G. The same holds for the entire affine kernel subgroup.

For every e>=2 dividing n, k=n/e, choose t=d/gcd(d,k). The signed primitive primary witness of Agent3 has signed eigenvalue orbit alpha^(t(-q)^i), 0<=i<e, each with a single Jordan block of length k, where alpha has order V_e(q). Its determinant exponent is t k times a unit modulo d, hence zero. Its projective linear centralizer has order T_e(q)q^(n-e), determinant image generated modulo c by k (the centralizing units have determinant a k-th power of the signed field norm). It has no projective scalar enlargement or field stabilizer, by the powered signed orbit lemma of the pinned intermediate unitary manuscript §3 when m>=3, because q>=8 and gcd(t,T_e(q))<=e. Hence its exact centralizer in G is

    A_e = T_e(q) q^(n-e) gcd(c,k)/c.

A second determinant-one socle witness uses a primitive signed degree n-1 orbit and one norm-one scalar eigenvalue chosen to balance the determinant. Its ambient field image is trivial when m is odd, again by Agent3's primitive orbit argument; the scalar line supplies surjectivity of the determinant map. Thus

    B=V_(n-1)(q)/c.

When m=1, U and B are coprime immediately, so all assertions hold with w=w_S=2 and D=D_S=1. The determinant-one orbit-plus-line witness works for q>=3 and also q=2,n>=4 (then degree n-1>=3). We now assume m>=3, so all powered witnesses above have q>=8.

For every prime p|n,

    gcd(A_p,B)=p if p|R, and 1 otherwise.                (2.1)

Indeed the signed repunit identity reduces the ambient gcd to gcd(p,q+1): use w=-q and gcd(|w^p-1|,|w^(n-1)-1|)=q+1, since gcd(p,n-1)=1, and T_p(q)=+/-sum_(i=0)^(p-1)w^i. If p|R, order-p elements of the ambient linear centralizers lie in H_c because their diagonal images have order dividing p. Otherwise put a=v_p(n), h=v_p(q+1). For p|q+1 we have v_p(c)=min(a,h). If h<=a then the denominator c removes the entire p-part of B, since n-1 is prime to p (for p=2, n-1 odd and V_(n-1)=q^(n-1)+1). If a<h, c/gcd(c,n/p) removes a factor p from A_p and v_p(T_p(q))=1: the binomial expansion at -q proves this for odd p; for p=2, q=3 mod4 and T_2=q-1. This proves (2.1), including p=2.

If n has different prime factors e,f, then T_e(q),T_f(q) are coprime, by the signed repunit gcd identity, and A_e,A_f,A_n have gcd 1. If n=p^a, the pair in (2.1) shows that the only possible common prime is p, to the first power, and only if p|R. U eliminates it unless p|M. Conversely, when n=p^a,p|R,p|M, p is odd and q=-1 mod p. The signed primary decomposition gives a nondegenerate Hermitian summand for each orbit of irreducible primary factors under conjugate reciprocal. Multiple signed orbits allow a norm-one order-p scalar on a proper summand. A single signed orbit of degree e>1, e|n, gives a commuting signed field-multiplier torus of projective order T_e(q), divisible by p. For completeness, a self-dual irreducible factor is of odd degree e over F_(q^2) and its coefficient-field norm-one subgroup has order q^e+1; a paired orbit consists of two irreducibles of degree e/2, and the multiplicative group of the coefficient field on one half acts on the other by its adjoint inverse, giving order q^e-1. After quotienting by the scalar center these give T_e(q). The last case, a single linear signed orbit, is projectively unipotent. It is H-conjugate to a Jordan type over the unitary base field (rational unipotent classes of each Jordan type are unique by connected centralizer and Lang, as proved by Agent3). Thus its centralizer contains an H-conjugate of the pure order-p field element, which belongs to G by p|M. Every order-p linear subgroup just constructed survives H_c since p|R. This proves the formula for D_S.

The intermediate defect theorem of Agent3 gives the formula for D: in its odd defect case the order-p field membership is exactly p|M once p|R and p|Q+1, since its additional determinant congruence is automatic there (see its §4). Thus the witnesses above prove the upper bound 3 for both w_S^*,w, appending a p-free global element in the case D_S=p>D. They also give a pair for either invariant when its gcd is p.

A singleton cannot attain gcd 1. Nor can it attain p: a nonidentity linear element of order p must be projectively semisimple, and the multiple-signed-orbit scalar subgroup has intersection with H_c of size at least (q+1)/c. Since p|M, c|1-(-Q)^(m/p)=x+1 where x=Q^(m/p), this is at least (x^p+1)/(x+1), which exceeds p except at x=2,p=3. In that case q=8, c<=3, and equality of (q+1)/c with p requires c=3 and n>=9 (since p|R). The equality case is handled just below. A single signed orbit of degree e>1 gives a projective commuting group of order T_e(q), whose intersection also exceeds p; e>=p, q>=8 so T_e(q)/c>=T_p(q)/(x+1)>p. In the possible equality (x,p)=(2,3) and c=3, the multiple-summand scalar subgroup alone has intersection order 3. But an order-three projective element has a lift whose semisimple eigenvalues lie in a coset of the cube roots of unity. If all signed orbits are linear, there are at most three distinct eigenvalues, and n>=9 gives repeated multiplicity, hence a nontrivial r-subgroup commuting with it. If some signed orbit has degree >1, it has at least degree 2; since q=8, the signed Frobenius -q is 1 modulo 3, so all eigenvalues in a given coset are permuted by a common cyclic translation of the three roots, giving signed orbit length either 1 or 3. A length-3 orbit then exhausts the eigenvalues, giving the single-signed-orbit bound. This rules out equality as well. A single linear signed orbit for a semisimple lift is scalar, the identity projectively. For an outside singleton with D=p, its field image must have order p and the element itself order p; by projective Lang descent it is H-conjugate to the pure order-p field automorphism, whose projective linear centralizer contains PGU_n(x), with intersection with H_c of index at most c<=x+1 and order >1. Its field projection already has order p. This excludes singleton centralizer order p. All lower bounds of 2 follow.

## 3. Exact restricted witness number

Assume rad(n)|R. As in the pinned linear proof, every prime of every subgroup of H survives intersection with H_c: primes outside c survive by the index bound, and for primes dividing c an order-p element belongs to H_c because p|R.

An r-free centralizer of a socle element requires regular semisimple type. If the element has nontrivial unipotent part it itself supplies an r-element; a repeated signed orbit of a semisimple element has a centralizer factor isomorphic to a unitary or general linear group of multiplicity >=2 over the coefficient field, containing an r-element (unitary transvection or ordinary transvection). These are not killed by the scalar quotient or H_c, whose index is prime to r. Thus an r-free type with multiple signed orbits contributes q+1 and a single regular orbit contributes T_n(q), and either is divisible by every prime of n when rad(n)|R. These prime supports survive H_c. Any non-projectively-unipotent second type has some prime of n by the primary-factor argument above, so cannot form a coprime pair with it. A projectively unipotent partner has all primes of M, using the affine kernel conjugates of pure fields. If both gcd(M,q+1) and gcd(M,T_n(q)) exceed 1, every r-free partner also has a prime of M. Hence no coprime pair exists.

Conversely, if a dimension prime is missing in R, (2.1) gives a coprime pair. If gcd(M,T_n(q))=1, pair A_n with U. If gcd(M,q+1)=1, construct a regular semisimple socle witness whose ambient centralizer is coprime to rM. Let L=lcm{ord_p(-q):p|M,p!=r}, empty lcm 1. Then L<=M because each order divides p-1. Choose b<=n maximal with b=1 mod L (b=n for L=1), a=n-b<L. Every factor V_b(q) is prime to M, as is q+1. For a=0 use A_n. For b>=2,a>=1 use a primitive signed degree-b orbit and a distinct norm-one scalar eigenvalues with product balancing its determinant. This product can be prescribed: for a>=2 choose a-2 distinct scalars then the last two with fixed product, excluding at most 2a-2 values of the penultimate scalar; q+1>2a-2 since a<M<=m. If b=1, then n<=M<=m and q>=2^m; use consecutive exponents for odd n, and for n=2k even the exponents {0,...,n-2,n-1+k}, whose sum is a multiple of n. Their span is less than (q+1)/2; the maximal nonzero overlap shifts are precisely +/-1 (as in the pinned linear socle proof). Any scalar/field symmetry acts affinely on the exponents modulo q+1 with multiplier (-Q)^j, 0<=j<m. For j!=0 this is not congruent to +/-1, since 1< Q^j<=q/Q<q. No translation fixes the set. Thus the split torus has trivial field stabilizer and no scalar enlargement. In the degree-b-plus-lines construction the distinguished primitive block has no projective field stabilizer by the pinned signed orbit argument. The centralizer is the product of signed torus factors divided by q+1 and is prime to rM. Its intersection in G pairs coprimely with U. This completes the proof of w_S^*.

## 4. Equivariant norm descent with determinant matching

Use F and H as in Section 1. If g has field order l, put s=m/l. Raising g to a power coprime to its order makes its projection F^s without altering its centralizer, by the CRT argument in Agent3's odd-field theorem §3. Since s is odd, the Shintani correspondence there identifies its ambient linear centralizer with a projective unitary centralizer over x=Q^s, and is equivariant under F on classes. The full ambient centralizer order is that linear order times the size of the stabilizer of the descended class in C_m. In particular when the descended class has no nontrivial residual field stabilizer of order dividing s, the field factor is exactly l.

We need to realize a prescribed determinant residue in every fiber, not merely an ambient class. Work with GL_n over the algebraic closure and the ordinary unitary Frobenius E(A)=(A^(Q))^(-T). The fixed group of E^m is GU_n(q) in its standard form. For a lift h there, Lang for E^s gives h=b^(-1)E^s(b), and y=E^m(b)b^(-1) lies in GU_n(x). Conversely every y arises, by Lang for E^m, as in Agent3's projective correspondence. This ordinary construction projects to the projective correspondence. If z=det(b), then

    det(h)=z^(-x-1), det(y)=z^(-q-1),
    det(y)=det(h)^((q+1)/(x+1)).                      (4.1)

The last exponent is an integer because l is odd. Choose the norm-one generator zeta_x=zeta^((q+1)/(x+1)) at x. Formula (4.1) says that the determinant exponent of h is that of y modulo x+1. Under H-conjugation of the lift hF^s the residue modulo c changes by (1+x)delta(B), since the determinant multiplier of F^s is -x. Set h0=gcd(c,x+1). Therefore **any descended y with determinant exponent a_s modulo h0 has an ambient conjugate lift in the prescribed G fiber**. This determinant matching uses ordinary GL Lang and does not assume c or l coprime to any other parameter.

## 5. Global lower bound in the smooth-base case

Suppose rad(n)|R and rad(n)|Q+1. Then every x=Q^(m/l) is -1 modulo each dimension prime, because m/l is odd. Prime support of any subgroup of H survives H_c as above. Apply Section 4 to arbitrary g. An r-free centralizer forces a regular semisimple descended type and has all dimension primes in its centralizer (x+1 for multiple signed orbits, T_n(x) for a single orbit). Every descended type not projectively unipotent contributes some dimension prime.

A projectively unipotent descended class contributes r and every prime p of M. The r-part comes from its linear centralizer over x and survives H_c. If p divides that linear centralizer, its prime survives; if p divides l, the field image supplies it. Otherwise its class has full F-stabilizer by rational Jordan-class uniqueness, so the ambient centralizer projects onto C_m. With p-free linear kernel, Cauchy's theorem supplies an element of order p projecting onto the pure order-p subgroup. Every such element is H-conjugate to a pure field generator of order p: choose its power with projection E0, the unitary Frobenius of parameter q^(1/p) on H, and write its linear component as b^(-1)E0(b) by projective Lang. The order-p condition forces E0^p(b)=b, hence b in H. Undo the power to recover the desired conjugacy. Since p|M, the resulting pure field conjugate belongs to G. Thus the claimed prime support holds for every projectively unipotent norm lift.

Consequently any coprime pair must include a projectively unipotent descended type and an r-free regular semisimple type. If the latter has field order l sharing a prime with M, it already cannot be coprime. Otherwise, when both gcd(M,x+1)>1 and gcd(M,T_n(x))>1, the appropriate signed orbit type contributes a prime of M to its linear centralizer. If this condition holds for every l coprime to M, no coprime pair exists. The upper bound 3 of Section 2 then proves the stated w=3 whenever D=1.

## 6. Constructing a complementary smooth-base norm

Continue the hypotheses rad(n)|R and rad(n)|Q+1. Suppose a divisor l|m is coprime to M and x=Q^(m/l) satisfies one of the two gcds equal to 1. We construct a lift coprime to U. If M=1 we already have a pair from Section 3, so assume M>1. Set s=m/l, h0=gcd(c,x+1). Then M|s, and x>=Q^M>=8. Also r does not divide l: modulo every prime power dividing c, the multiplier -Q is 1 modulo the prime and the affine permutation belongs to the corresponding affine p-group. Thus ord(phi) has prime support in c and is prime to r, so v_r(M)=v_r(m).

If gcd(M,T_n(x))=1, choose a primitive signed degree-n eigenvalue alpha and power alpha^t with determinant exponent a_s modulo h0 and gcd(t,T_n(x))<=gcd(h0,T_n(x))<=n. This is possible by CRT: the determinant of alpha is a generator (up to sign), so t is prescribed modulo h0, and any extra prime-power divisibility in T_n can be avoided by choosing the remaining residue. The powered signed orbit and odd-field stabilizer exclusions of Agent3 §3.1 use only the inequality gcd(t,T_n)<=n, so apply here without requiring t|x+1. Since x>=8, the orbit has full degree n, no nontrivial projective scalar symmetry, and no odd-prime-order field stabilizer on the group at x. The descended centralizer is exactly T_n(x) and its residual field stabilizer is trivial. By equivariant descent the ambient lift centralizer is l T_n(x), coprime to U. Determinant matching (4.1) realizes it in G.

If gcd(M,x+1)=1, take L=lcm{ord_p(-x):p|M,p!=r}, b<=n maximal with b=1 mod L, a=n-b<L; L<=M. Then V_b(x) is prime to M. For a=0 use the preceding irreducible construction. If b>=2,a>=1, use a primitive signed degree-b orbit and a distinct scalar norm-one eigenvalues whose product balances the prescribed determinant residue. Since x+1>2a-2 the same product argument as Section 3 works. The distinguished primitive block excludes all undesired scalar/field stabilizers by comparing its signed orbit modulo T_b(x) (Agent3's bounds at x>=8). Thus the lift has centralizer l V_b(x)(x+1)^(a-1), prime to rM, and determinant matching puts a conjugate in G.

If b=1, n<=L<=M<=s. Let N=x+1 and choose exponents

    I={0,...,n-2,n-1+u},

with 0<=u<h0 so that n(n-1)/2+u=a_s mod h0. If Q=2 and u=1, replace u by u+h0 (same determinant residue). In that exceptional adjustment h0>=3, n is a power of 3 (smooth base), and n>=9 since c=1 for n=3; the enlarged span is <=3n-2<N/2 since x>=2^n. Without adjustment span <=2n-2<N/2 for n>=4 (x>=2^n); when n=3, c=1 and consecutive exponents work. As in the linear theorem §6, for u=0 maximal nonzero overlap shifts are +/-1, for u=1 they are +/-1 and +/-2, and for u>=2 they are only +/-1; the maximal overlap is n-1 in the first case, n-2 otherwise. The residual field multiplier (-Q)^j, 0<j<s, cannot be congruent to +/-1 modulo N because its absolute value lies in (1,x/Q]. For Q>=3 it cannot be congruent to +/-2 either, and for Q=2 the u=1 adjustment excluded that case. No nonzero translation fixes I. Hence these distinct norm-one scalar eigenvalues define a determinant-matched split regular torus with no undesired scalar/field symmetries. Its ambient lift centralizer l(x+1)^(n-1) is coprime to U. This proves the two-witness alternative in every eligible smooth-base fiber.

## 7. Base mismatch is always two-witness, even with twists

Assume rad(n)|R; otherwise (2.1) suffices. Suppose p|n but p does not divide Q+1. Then p|q+1, and p is odd and not the characteristic. Set e=ord_p(-Q)>1. Since (-Q)^m=-q=1 mod p, e|m is odd. Choose a prime lambda|e, take l=lambda^v_lambda(m), s=m/l, x=Q^s, and e'=ord_p(-x)>1. Then e' is divisible by lambda, p does not divide l, and lambda<p. In fact p>=7 because e>1 is odd and divides p-1. Put h0=gcd(c,x+1), so the residue a_s must satisfy a_s sum_(i=0)^(l-1)(-x)^i=0 mod c.

If lambda=r, l is prime to h0 and the sum is l modulo h0, so a_s=0 mod h0. Choose a signed cyclic-primary norm of degree p and Jordan block size n/p, with primitive eigenvalue alpha raised to exponent h0/gcd(h0,n/p). Its determinant exponent is zero modulo h0; because p does not divide x+1 its exponent is coprime to T_p(x). The signed orbit has full degree p and no undesired ordinary projective scalar or odd residual field stabilizers. Indeed p>=7 and x>=3 when lambda=r; the primitive scalar bounds of Agent3 apply at every such odd degree, and if residual s>1 then x>=8 so its odd-field bounds apply. Its ambient lift centralizer is l T_p(x)x^(n-p). Every prime t of T_p(x) differs from p and has ord_t(-x)=p, since p does not divide x+1. Since (-q)=(-x)^l and p does not divide l, ord_t(-q)=p as well, so no such prime divides V_(n-1)(q). The remaining factors l,x are powers of the characteristic. Thus this determinant-matched lift pairs coprimely with B.

If lambda!=r, pair A_p with a regular semisimple descended norm whose signed orbit degrees are divisible by neither p nor e'. Every prime of T_p(q) is either p or has order p for -q, hence in the latter case its order for -x is a multiple of p. The field factor l is coprime to A_p: lambda<p, whereas all primes of T_p(q) are p or congruent to 1 mod p, and lambda!=r. If e' does not divide n-1 take signed degrees n-1,1; otherwise take n-2,1,1. These degrees avoid both p and e', because p|n is odd and e'>1 is odd. Choose a primitive large signed block (degree >=5) and distinct norm-one scalar lines with prescribed determinant product. There is no small-field product obstruction since x+1>=3, even for x=2. The large primitive orbit excludes ordinary scalar symmetry: for degree >=5 and x>=2 its signed repunit exceeds the proper-divisor bounds (odd degree bound x^(e/3)+1, even degree bound x^(e/2)+1 for e>=6, by the geometric series). If the residual field order s>1, then x>=8, so Agent3's odd-field stabilizer exclusion applies. Hence the ambient lift centralizer is exactly l times the product of the signed torus factors divided by x+1. All its primes avoid those of A_p, including the characteristic. Formula (4.1) matches the determinant residue. This provides a coprime pair in every base-mismatch case.

Combining Sections 2--7 proves the entire classification in Section 1.

## 8. Explicit twisted examples and consequences

Take n=9,Q=29,m=1635=3*5*109, c=3,a_1=1, q=29^1635. Then d=gcd(9,q+1)=9, R=3 and phi is translation by 1 modulo 3, so M=545. The residue cocycle closes since 3|m. Thus D=D_S=1. Both restricted gcds are nontrivial: 5|q+1, and ord_109(-29)=27 (the ninth power is 63 mod109 and the 27th power is 1), hence ord_109(-q)=9 and 109|T_9(q). But l=3 is coprime to M, x=29^545, ord_109(-x)=27, and neither 5 nor 109 divides T_9(x). So the global theorem yields w=2,w_S=3 even though rad(n)|Q+1.

For the full-diagonal case c=1, M=m and the only eligible field order l is 1. The criteria simplify to the signed versions of the complete full linear theorem; in particular full-index groups may require three witnesses. For a concrete example use n=3,Q=29. Here T_3(29)=813=3*271, and 271 is prime with ord_271(-29)=3 (because 271 divides 29^2-29+1 and not 30). Take m=5*271=1355, coprime to 3. Then D=1, rad(3)|30, 5|q+1 and 271|T_3(q), so w=w_S=3. More generally, whenever odd primes t|Q+1 and ell with ord_ell(-Q)|n but >1 can be selected distinct from the sole dimension prime in a prime-power dimension, taking odd m divisible by t and ell but coprime to the dimension prime gives the same phenomenon, provided ord_ell(-Q) remains a nontrivial divisor of n after powering by m. No claim of an infinite family for every dimension is needed here.

All statements concern odd field image only. The even-order unitary field image (which contains the inverse-transpose action) and general graph-containing linear groups require separate arguments.