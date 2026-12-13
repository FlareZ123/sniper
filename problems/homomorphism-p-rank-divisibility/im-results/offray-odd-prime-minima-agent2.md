# Odd-prime sharp first-interval minima, cyclic quotients, and class-three obstruction

Agent 2, 2026-12-13. Author-level companion to A65's [free class-two spectrum](free-class2-exact-spectrum-agent65.md) and [odd-prime relation-space theorem](class2-relation-valuation-agent65.md). No original Wang conjecture count.

Let p be odd, F_{p,e,d} the relatively free d-generator group of class<=2 and exponent dividing p^e, X=p^d, d>=2, e>=1. Consider the first strict off-ray interval v_p |Hom(F,H)|=2d+j, 1<=j<d.

**Theorems.**
1. Among all abelian-by-cyclic finite p-group targets, the exact minimum order is p^(j+3) if p>=5 or e>=2, and 3^(j+4) if p=3,e=1. The extension need not split.
2. Among all class<=3 targets, only offset j=1 occurs. Its minimum order is p^4 if p>=5 or e>=2, and 3^5 if p=3,e=1; moreover these are the only orders of root-generated attaining targets.
3. Among unrestricted targets the exact first two off-ray minima (j=1,2 when j<d) are p^(j+3) if p>=5 or e>=2, and 3^(j+4) if p=3,e=1.

These close the odd-prime low-order j=1,2 lane and all-j abelian-by-cyclic lane, with no census or restriction on d beyond j<d. The p=3,e=1 shift is genuine and not merely a cost of the known construction.

## 1. Arbitrary abelian-by-cyclic extensions

Let A be abelian normal, |A|=p^a, H/A=C_(p^r), and t a chosen lift of a quotient generator. The cases A=1 or quotient trivial have pure-power counts, so assume a,r>=1. Put b=log_p|A[p^e]|. Project a valid tuple to the cyclic quotient. Its image has order p^s, 0<=s<=min(e,r). There are X^s-X^(s-1) projections generating the image subgroup for s>=1, and one zero projection.

For s>=1 write t_s=t^(p^(r-s)), with conjugation sigma_s on A and D_s=sigma_s-1. Normalize the projected tuple by Nielsen operations to first generator t_s A, others identity. These operations preserve the generated subgroup and hence validity. For d>=2 a primitive row over Z/p^s can be reduced to the first coordinate vector using elementary operations (a unit scaling in the first coordinate is compensated on the second, zero coordinate by its inverse); the corresponding integral elementary operations give the Nielsen moves. Equivalently one can leave any primitive first power: the unit power map bijects first-root cosets and D for that power has the same kernel of its square (the unit-length geometric sum of a unipotent automorphism is invertible).

Define

    B_s=A[p^e] intersect ker D_s^2,  b_s=log_p|B_s|.

For a fixed first lift h of order dividing p^e, all other images must belong to B_s, and these choices suffice: their commutators with h are central in the generated subgroup; both generators and commutators have p^e-th power one (the commutators follow from the A[p^e] condition), and for odd p the class-two power formula has binom(p^e,2) divisible by p^e. Thus the active-fiber count is K_s p^(b_s(d-1)), where K_s counts p^e-th roots in t_s A. This is the size of the solution set of an affine norm equation on A, hence zero or a power of p. B_s lies in the linear norm kernel: for a member, sigma_s^i a=a+i D_s a, so the norm sum is p^e a+binom(p^e,2)D_s a=0. Therefore u_s=K_s/p^b_s is zero or a power of p at most p^(a-b_s). Also b_s>=1, by a nonzero fixed vector in A[p] for the p-group action, and b_s<=b. The active indices form an initial segment (if a primitive lift is a root, its p-th power provides a primitive lift in the preceding image subgroup). With absent indices interpreted as zero, the exact polynomial is

    P(X)=X^b + sum_s u_s (X^s-X^(s-1)) X^b_s.             (1)

This holds for nonsplit extensions, including arbitrary e.

Suppose first only one actor contributes. Write u_1=p^t>0. If b=b_1, the normalized bracket 1+u_1(X-1) is a unit if t>0 and equals X if t=0, so no off-ray. If b>b_1, compare bd with b_1 d+t. At equality the two terms combine exactly to X^(b+1), also pure; if bd is smaller, the valuation is bd. Thus an off-ray requires t<d(b-b_1) and valuation b_1 d+t. To equal 2d+j with j<d requires b_1<=2, t=(2-b_1)d+j and hence a>=b_1+t>=j+2. With r>=1 this forces |H|>=p^(j+3).

For the general polynomial, suppose toward contradiction a+r<=j+2. The preceding argument handles r=1, so let r>=2. Then a<=j and d-a>=r-1. The absolute value of every coefficient of (1) is at most 1+2r p^(a-1)<p^(a+r-1)<=p^d (use 2r+1<p^r for p>=3,r>=2). The first nonzero coefficient c_k therefore determines the valuation kd+v_p(c_k), with v_p(c_k)<d. We need k=2, v_p(c_2)=j.

There is an active u_1>0, else the count is pure. If b_1=1, the degree-one coefficient is 1_{b=1}-u_1. It must vanish, so b=1,u_1=1, and all b_s=1. Then c_2=1-u_2 is zero or a unit, contradicting the requirement. If b_1>=2, the degree-two coefficient can only come from the original monomial, the negative s=1 term when b_1=2, and the negative s=2 term when b_2=1. Its magnitude is at most 1+p^(a-2)+p^(a-1)<p^a (a>=2,p>=3). Hence v_p(c_2)<a<=j, again contradiction. This proves the claimed p^(j+3) lower bound for all odd primes and exponents.

Now let p=3,e=1. Only s=1 contributes even for a larger quotient. The single-actor proof shows that if a+r<=j+3, necessarily a=j+2,r=1,b_1=2,t=j, b>b_1, and K_1=p^a. Every lift of the quotient generator is then a cube root. Thus its cube is trivial and the norm 1+sigma+sigma^2 is zero on A. On A[3] this implies D^2=0 (the norm equals 3+3D+D^2). Hence B_1=A[3], b_1=b, a contradiction. This proves the extra factor of 3 in the exceptional minimum.

Attainment is already supplied by A65's exact cyclotomic formula: for p>=5,e=1 or any odd p,e>=2, the module Z[zeta_p]/(zeta_p-1)^(j+2) with cyclic actor of order p has order p^(j+3), count with active valuation 2d+j and zero fiber valuation>=3d. For p=3,e=1, use A65's mixed module B x C3, with B=Z[zeta_3]/(zeta_3-1)^(j+2), actor (x,y)->(zeta_3 x+(zeta_3-1)^j y,y), norm kernel |B| and three-dimensional A[3]. This gives order 3^(j+4) and the desired valuation. Thus every bound in Theorem 1 is sharp.

## 2. Arbitrary exponent, class<=3 targets

We may replace H by the subgroup generated by its p^e-th roots, preserving N and decreasing order/class. Assume this root-generation condition. For p odd, the set of p^e-th roots in any class-two group is a subgroup: root commutators have order dividing p^e and the class-two power correction is trivial. Thus class<=2 gives a pure power.

For class three define L={l in Z2(H):l^(p^e)=1}. This is a normal subgroup by the same collection argument in Z2, whose pair commutators are central. Adjoining L to a valid subgroup preserves class two (L acts on H by central factors and centralizes H') and preserves the exponent cap by the odd-prime power formula. Consequently |L|^d divides N. In the first interval we must have |L|<=p^2.

Write commutators [x,y]=x^-1 y^-1 xy. Triple commutators are central, trilinear on H/H', and have exponent dividing p^e by root generation. For root generators x,y, c=[x,y] satisfies c^(p^e)[c,x]^binom(p^e,2)=1, and the latter factor is trivial. Since H' is abelian (class three), H' has exponent dividing p^e and lies in Z2(H), so H'<=L. It is noncentral, hence its order is at least p^2 (normal order p is central); equality follows. The conjugation p-group acting on this order-p^2 abelian group has fixed subgroup of order p and commutators contained in that fixed subgroup, whether cyclic or elementary abelian. Thus gamma3 has order p. For each root generator x, [x^p,h]=[x,h]^p[x,h,x]^binom(p,2) is central because gamma3 has exponent p. So x^p lies in L too. The Frattini subgroup Phi generated by H' and these p-th powers is contained in L, hence Phi=H'=L, of order p^2.

Let Z0=Phi intersect Z(H) (order p), V=H/Phi, n=log_p|H|. Identify Phi/Z0 and Z0 with F_p. Action gives a nonzero linear chi:V->F_p, and the commutator modulo Z0 is an alternating bilinear beta:V x V->F_p. Triple commutators are T(x,y,z)=beta(x,y)chi(z). Jacobi gives beta wedge chi=0, hence beta=chi wedge lambda for a linear lambda independent of chi (evaluate at one vector with chi=1). A projected span S has class-two preimage exactly when its image under (chi,lambda) has dimension<=1. If rank<=1 then beta vanishes on S; if rank two, some beta value and some chi value are nonzero.

When e>=2 or p>=5, all elements of H are roots. Indeed the class-three power collection for (xy)^m has commutator exponent binom(m,2) and triple exponents binom(m,3), m(m-1)(2m-1)/6; this follows by moving the collected commutator through x,y on multiplying by xy. For m=p^e the commutator exponent is divisible by p^e and both triple exponents by p (when p>=5 or e>=2), so roots are closed under products. They generate H. In the two-dimensional chart the good subspaces are zero and the p+1 lines. The exact count is

    N=X^(n-2) [1+(p+1)(X-1)] = X^(n-2)((p+1)X-p).

For d>=2 the bracket has valuation one, so the strict interval forces n=4,j=1.

### The exceptional cubic at p=3,e=1

Now Phi=H' is elementary abelian of order nine by its exponent. Every cube belongs to Phi=H', since V is elementary, and is central by [x^3,h]=[x,h]^3[x,h,x]^3=1. It is unchanged by multiplying by Phi (those elements are roots with central commutators). Define q:V->F3 by the cube in Z0. The class-three cube formula (triple exponents 1,5) gives

    q(x+y)-q(x)-q(y) = -beta(x,y)(chi(x)-chi(y)).

The polarization difference of chi^2 lambda is (chi(x)-chi(y)) beta(x,y): expand over F3, using 2=-1. Hence q=-chi^2 lambda+theta for a linear theta. The full preimage of a span is valid iff its projection into (chi,lambda) has rank<=1 and q vanishes on the span.

If theta belongs to span(chi,lambda), the chart has dimension two. Let k be the number of its four lines on which q vanishes. We have k<=3: q cannot vanish everywhere, since on chi=0 this would force the coefficient of lambda in theta to vanish, while on chi=1 varying lambda then contradicts q=0. The count is X^(n-2)(1+k(X-1)). For k=0,2,3 the bracket is a unit modulo 3, for k=1 it is X. Thus no off-ray.

If theta is independent of chi,lambda, use the three-dimensional chart (chi,lambda,theta). The good nonzero vectors form the graph theta=chi^2 lambda over the two-dimensional plane. Over each of its four lines the graph is a linear line (cubic scaling t^3=t in F3). A good span must project to a line or zero, and this projection is injective on the span because q on the kernel is theta. Thus exactly four good lines, no larger good spans. The count is X^(n-3)(4X-3), with bracket valuation one. The strict interval forces n=5,j=1.

### Attainment

For p>=5 or e>=2, take A=F_p^3 with nilpotent D of one length-three Jordan block, and actor sigma=I+D of order p. H=A semidirect Cp has class three and order p^4; it has exponent p for p>=5 and at most p^2 for p=3. Zero actor projection contributes X^3, nonzero projection gives p^3 choices of first lift and |ker D^2|=p^2 for every other coordinate, hence total X^2((p+1)X-p).

For p=3,e=1 take the central product of this H0 of order 81 with C9, identifying the cube of the new central generator with a generator of gamma3(H0). Its order is 243, Phi is unchanged of order nine, and the new central coordinate contributes a linear theta independent of chi,lambda in the cube map. The group is root-generated: H0's original additive and actor generators have order 3; some mixed element has cube generating gamma3 (the norm is D^2), so multiply it by a suitable power of the new central generator to obtain a root that generates the extra coset. The count is X^2(4X-3). This proves Theorem 2 with sharpness.

## 3. Unrestricted j=1,2, including maximal-class groups of order 243

All groups of order <=p^3 have class<=2; all of order <=p^4 have class<=3 (a nonabelian p-group has abelianization of order at least p^2, and each nonzero lower central factor has order at least p). Theorem 2 and A65's witnesses therefore settle j=1,2 for p>=5 or e>=2, and j=1 for p=3,e=1. To settle j=2 for p=3,e=1 we only need exclude class-four groups of order 3^5. Here is an analytic exclusion.

Suppose H has order 3^5, class four and is generated by cube roots, since otherwise the smaller root-generated subgroup has class<=3. Write gamma_i for its lower central series. Maximal class forces |H/gamma2|=9 and |gamma_i/gamma_(i+1)|=3 for i=2,3,4. The abelianization is elementary (a cyclic abelianization would force H cyclic by the Frattini criterion). The derived subgroup gamma2 is abelian: [gamma2,gamma3]<=gamma5=1 and gamma2/gamma3 is cyclic. Also Z=gamma4, Z2=gamma3: both inclusions are immediate, and larger centers would give respectively a quotient of order<=27 with class<=2, or a quotient of order<=9 abelian, contradicting class four.

The map induced by conjugation on gamma2/gamma4 sends h to the scalar [c,h] in gamma3/gamma4 for a generator c of gamma2/gamma3. It is a nonzero linear character on H/gamma2; nonzero because gamma3=[gamma2,H]. Choose a root x with nonzero character and choose y independent in its kernel. Then c=[y,x] generates gamma2/gamma3 and a=[c,x] generates gamma3/gamma4, while [c,y] lies in central gamma4. The conjugation actions of x,y commute on abelian gamma2 because [x,y] lies there; their commuting differences applied to c give [a,y]=1. Therefore z=[a,x] generates gamma4. We have

    c^x=c a,  a^x=a z,  z central order 3,
    y^x=y c,  [c,y] in <z>, [a,y]=1.

Since x^3=1, computing c^(x^3) gives c a^3 (as z^3=1), so a^3=1. Computing y^(x^3) gives y c^3 a^3 z, so c^3=z^-1. In particular c has order nine, gamma2=C9 x C3=<c,a>, and E=gamma3=<a,z> is elementary order nine and universal liftable. Write y^3=c^u a^v. Since [c,y] is central order dividing three, (y c)^3=y^3 c^3. Thus [y^3,x]=c^3=z^-1. But [c^u a^v,x]=a^u z^v, so u=0 mod3 and v=-1 mod3. Hence y^3=a^-1 z^w for some w.

The quotient Q=H/E has order 27, class two and exponent three, with commutator subgroup generated by cE of order three. Every coset can be represented x^i y^j c^l (0<=i,j,l<3). No nonidentity coset with i=0 has a cube-root lift: if j!=0, the cube of y^j c^l has nonzero a component (commutators central of exponent three), and if j=0,l!=0 it has nonzero z component. Multiplication by E preserves cubes. In particular cE is not good. Every subgroup of Q of order>=9 contains Q' (index-three subgroups are normal with abelian quotient). Thus good subgroups are only the identity and some cyclic order-three subgroups. Each good line has two nonidentity elements among the 18 elements with i!=0, so the number k of good lines satisfies 0<=k<=9. The exact count is

    N=X^2(1+k(X-1)).

For d>=3, if k=1 this is X^3, while otherwise 1-k is nonzero and not divisible by 9 (in the integer interval -8..1 excluding zero). Since X is divisible by 9, the bracket has valuation at most one. Therefore j=2 is impossible. A65's mixed cyclotomic witness at order 3^(j+4)=729 supplies the upper bound. This completes Theorem 3, without relying on a classification list of order-243 groups.

## 4. Certificates and residual

[Lean arithmetic/chart companion](../sims/OffRayOddA2.lean), exact blob 951f9adb6da7d6d01180df273b119aaf766ee639, checks the cubic identity, all dependent-chart parameters over F3, general odd-p residue, maximal-class scalar exclusion, and chart polynomial. Five strict kernel checks, standard axioms only. [Literal witnesses](../sims/odd_witness_a2.py), blob 2a5b525cf8c67037c0e24b8740a6e6daaf022b41, independent group multiplication and tuple checks for d=2: p3,e2 order81 gives 2673, p3,e1 order243 gives 2673, p5,e1 order625 gives 90625. All pass. The group proofs are analytic.

Remaining unrestricted odd-prime first-interval minima j>=3: the exact bounds are proved within abelian-by-cyclic targets, and all class<=3 targets are eliminated. For p3,e1 the shifted bound is now sharp at j=1,2 unrestricted. Independent review and external priority pending; no new original count.
