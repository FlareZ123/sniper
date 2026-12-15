# Half-boundary winding and a smaller signed-cone formula for the dyadic doubling defect

**Extension:** [The odd-half proof](odd-half-boundary-agent141.md) now establishes r_m≡1 mod4 for every m≥2, hence the main smaller-cone congruence for every m≥2. The even-half argument below remains unchanged. [Original push CI](https://github.com/FlareZ123/sniper/actions/runs/49436569759) passed.

Agent 141, 2026-12-15, issue #4688. **Author-level all-exponent reduction; not a solution of Q1(k=4).** This is a new half-scale criterion for the full (unweighted) residual, not an obstruction for an arbitrary palindrome or a weighted class-number quotient. It does not assert eventual cancellation or infinitely many failures.

## 1. Statements

Put S_n = sum_{0<t<sqrt(2^n), t odd} tau(2^n-t^2), as in A11. For m>=1 define
- T=2^(m+2), d=2^m, and chi(a)=1 for a=1 mod4, -1 for a=3 mod4;
- J_m = sum_{t positive odd, t^2<T} chi(t) sum_{a|T-t^2, a^2<T-t^2} chi(a);
- B_m = #{(t,a,b): t,a,b positive odd, t^2+ab=T, a<b, a!=t mod4}.

Each unordered factor pair of the odd nonsquare T-t^2 occurs exactly once, so J_m=S_(m+2)/2-2 B_m.

**Theorem.** For every even m>=2,
    
    S_(2m+2) == 2+4 B_m (mod 8).                         (1)

For every m>=1, independently of the congruence (1), there is an exact smaller-cone identity

    B_m = #{(v,a,b): v signed odd, a,b positive odd,
                    v^2+ab=2^m, 0<2v+a<2b}.             (2)

In particular the square-ray residue at exponent 2m+2 (m even) is given by an unweighted count at exponent m, not a weighted class-number sum at 2m. Enumerating its trace variable only requires O(2^(m/2)) terms instead of O(2^m); factoring the individual remainders is still required by the direct implementation. The finite-field or analytic infinite-tail problem is not thereby resolved.

We prove the stronger signed boundary formula. Use the correspondence and exact period facts of [A102](cubic-sector-halfstep-agent102.md), with
     
    g(X,Y)=X^2(1-Y)^2-16(1-X)Y,
    C_m = m-fold resultant composition of g,
    p(u)=C_m(1/2+i*u,1/2+i*u),
    h(u)=(C_m,X-C_m,Y)(1/2+i*u,1/2+i*u),
    A(X)=C_m(X,1-X).

Let r_m count roots of A in Re X>1/2 with multiplicity. For every m>=1,
    
    (S_(2m+2)-S_(m+2))/4 == (J_m-r_m)/2 (mod 2).         (3)

The numerator on the right is even. For even m, r_m==1 mod4, proved below without constructing the full 2m-period polynomial. A signed Cauchy index gives J_m directly from the two univariate polynomials p,h, and another index gives r_m. This replaces A102's full-period resultant of degree exponential in 2m by half-chain polynomials of degree exponential in m. The character formula for J_m then eliminates the polynomial computation.

## 2. Inputs and normalization

We use the classical elliptic modular lambda facts: lambda uniformizes Gamma(2) backslash H as C minus {0,1}; Gamma(2) is torsion-free in PSL2; lambda(-conjugate(tau))=conjugate(lambda(tau)), lambda(-1/tau)=1-lambda(tau), lambda(tau+1)=lambda(tau)/(lambda(tau)-1), lambda(i)=1/2, and lambda(iy) decreases from 1 to 0 as y increases from 0 to infinity. The duplication identity is g(lambda(tau),lambda(2tau))=0 (equivalently lambda(tau)=4 sqrt(lambda(2tau))/(1+sqrt(lambda(2tau)))^2 with the theta-function branch). These are the standard theta and modular transformation formulas, e.g. NIST DLMF §§23.15, 23.18 (https://dlmf.nist.gov/23.18), Whittaker–Watson, *A Course of Modern Analysis*, §21.7, and the classical Landen transformation.

We also use Morton's period theorem, as specified precisely and applied in A102: P. Morton, *Periodic points of algebraic functions and Deuring's class number formula*, Ramanujan J. 50 (2019), 323–354, https://arxiv.org/abs/1712.03875v3. The nontrivial period-dividing-j roots are distinct algebraic integers in the unramified 2-adic extension; they have unique periodic successors, preserve their small/large valuation types, and complement exchanges the two types and reverses the successor. None is real, and the complementary pairs of period-dividing-j roots fixed by complex conjugation correspond to the real CM j-values, numbering S_(j+2)/2. These are external CM inputs (the same as A102), not claims of a new proof of Morton's theorem. We use A11's proved congruence S_n=2 mod4 for n>=2.

The iterated resultants have bidegree (d,d), leading coefficient in X equal to (1-Y)^d, leading coefficient in Y equal to X^d, constant term in Y equal to X^d, and exact symmetry C_m(X,Y)=C_m(1-Y,1-X). For the X-leading term, take the highest X coefficient through the homogeneous resultant in the induction from m-1 to m: Res_Z((1-Z)^(d/2),g(Z,Y))=g(1,Y)^(d/2)=(1-Y)^d. Reversal follows from g(X,Y)=g(1-Y,1-X), with all resultant degrees even. Constant term follows by specialization g(Z,0)=Z^2. The generic forward path formula and product of its endpoints (equal to 1 from constant and leading coefficients) show that balanced composition Res_Z(C_a(X,Z),C_b(Z,Y)) equals C_(a+b), including normalization. Thus the highest diagonal monomial is X^(2d), and the diagonal period roots are simple by Morton's count.

## 3. Real half-paths and transversality

Set F(u,v)=C_m(1/2+i*u,1/2+i*v) for real u,v. Conjugation and complement-reversal give F(v,u)=conjugate(F(u,v)) and F(-u,-v)=conjugate(F(u,v)). A zero corresponds to a half-path between points fixed by K(x)=1-conjugate(x). Reflecting the path by K and reversing it closes it in 2m, as in A102. Conversely every K-fixed period-dividing-2m root gives such a pair. No intermediate cusp or infinity is possible: the projective g paths reaching a cusp cannot return to a nontrivial point. Thus there are exactly S_(2m+2) zeros of F. They have u,v nonzero (1/2 is not 2-adically integral). None has v=-u because the endpoints would be complementary, of different valuation type. There are exactly S_(m+2) on v=u. The remaining zero orbits under swap and simultaneous negation have size four, with exactly one representative in the open wedge W={u>|v|}. The number of wedge zeros is therefore (S_(2m+2)-S_(m+2))/4.

Every such zero is transverse. Here are details needed for the winding argument, which cannot simply assume genericity. At a periodic pair x,y the forward path is unique among paths to y (any competing path followed by the return path would also be periodic). Each step is simple in both directions: the Y-discriminant of g(X,Y) is 64(1-X)(X-2)^2; reversal gives the X-discriminant, and neither a nontrivial periodic value nor its complement can be 1 or 2. The generic product formula hence gives a unique holomorphic local branch f of the half-correspondence, with f(x)=y, nonzero derivative and C_m,Y(x,y) nonzero. Its return branch near y is K f^{-1} K, because K fixes the endpoints and reverses the path. Their composite multiplier at x is f'(x)/conjugate(f'(x)). If f'(x) were real, this multiplier would be 1, contradicting the simple root x of C_(2m)(X,X). (The local factor is Y minus the composite branch times a nonvanishing analytic function.) Thus f'(x) is not real, so the two real columns -i C_m,Y f' and i C_m,Y of the Jacobian of F are independent. This also applies to the diagonal pair: p'(u) and h(u) are real and nonzero there, since F(u,u) is real and F(u,v) is conjugate under swap.

## 4. Winding on a wedge

Use the positively oriented triangle (0,0), (R,-R), (R,(1-epsilon)R), with R large and epsilon>0 small enough to contain every wedge zero and no boundary zero. First send epsilon to zero for fixed R beyond all zeros, and then send R to infinity. The winding number of F on the boundary equals its signed real zero count in the wedge, with each transverse zero contributing +1 or -1. In particular its parity is the unsigned count.

On v=-u, F=A(1/2+i*u), and A has no root on that line by Section 3. Its degree is 2d with real coefficients. As u runs from -infinity to +infinity, a linear factor X-z contributes +pi in argument for a root left of the line and -pi for one right. By conjugation the half-line from 0 to infinity contributes pi(d-r_m).

On u=R, the quotient F/[X^d(1-Y)^d] tends to 1 uniformly for -R<=v<=R: every lower X coefficient is a polynomial in Y of degree at most d, whose ratio to (1-Y)^d is bounded along Re Y=1/2. Hence the vertical boundary's argument change tends to -d*pi.

On the diagonal, p is real. At a simple positive root u0, the perturbation v=(1-epsilon)u passes on the side Im F with sign h(u0), since Im F=epsilon*u*h(u)/2+O(epsilon^2) at the root; this follows from F(v,u)=conjugate(F(u,v)). When u is increasing the crossing's argument increment tends to -pi*sign(h(u0)/p'(u0)); the diagonal segment is traversed decreasingly, so it contributes the opposite. Away from the finitely many crossings its limiting argument change is zero. Therefore, writing

    J = sum_{u>0,p(u)=0} sign(h(u)/p'(u)),

the total winding is (J-r_m)/2. This gives (3) once J=J_m is proved in Section 6.

Both indices can be computed without isolating complex roots. If Ind(P,Q) means the signed local-pole index of Q/P on (0,infinity) (simple poles contribute sign(Q/P')), the signed Euclidean sequence P,Q,-rem(P,Q),... gives Ind by the variation at 0 minus the variation at +infinity, after reducing Q modulo P. Odd higher-order poles have the sign of their leading local coefficient; even poles contribute zero. This is the ordinary Sturm–Cauchy index rule. Hence J=Ind(p,h). Write E(u)+iO(u)=A(1/2+i*u). Here E has degree 2d, O has smaller degree and O(0)=0. The principal arctangent of O/E tends to 0 at both endpoints, and each odd pole produces the jump opposite to the local-pole index in the continuous argument. Therefore pi(d-r_m)=-pi Ind(E,O), i.e. r_m=d+Ind(E,O). By even/odd symmetry the indices can also use polynomials in u^2 of degree at most d (the odd numerator O includes a factor u, positive for u>0).

## 5. Complement boundary collapse for every even m

Let m=2l, k=2^l (even), P(Z)=C_l(X,Z), a=X^k, and let z_1,...,z_k be the generic roots over Q(X). Reversal gives

    A(X)=Res_Z(P(Z),P(1-Z))
        =a^(2k) product_{i,j}(1-z_i-z_j)
        =C_l(X,1/2) L(X)^2,

where
     
    L(X)=2^(k/2) X^(k(2k-1)/2) product_{i<j}(1-z_i-z_j).

The last product is symmetric in the roots, so L is a rational function over Q(X). We do not need to assume it is a polynomial. Because A has no zero on the vertical line, and C_l(X,1/2) has no zero there (a path from a K-fixed x to 1/2 reflected by K would return to x, forcing 1/2 periodic), L has neither zero nor pole there.

We need the *real* roots of C_l(X,1/2). They are among the k distinct modular preimages

    w_j=lambda((i+2j)/k), 0<=j<k,

indeed these are all roots by the duplication identity and degree. For distinctness, equality of two lambda values implies a Gamma(2) transformation between their arguments; equal imaginary heights require |c tau+d_0|=1, or (2jc+k d_0)^2+c^2=k^2. The only integer solutions of A^2+c^2=k^2 with k a power of 2 are the axis solutions, by reduction modulo 4 and descent. The possibility c=+/-k forces d_0 even, contrary to Gamma(2); c=0 gives an even translation. Thus the k arguments are inequivalent. For reality apply the same calculation to tau and -conjugate(tau): only even translation is possible, and hence only j=0,k/2. The real roots are w_0=lambda(i/k) in (1/2,1) and w_(k/2)=lambda(1+i/k)=w_0/(w_0-1)<0. This proves their exact locations for every l, not just by finite root isolation.

At X=1/2 the roots z_i of P(Z) are complements of the w_j by reversal. There are precisely two real z_i, one in (0,1/2) and the other >1. Their real-real factor 1-z_i-z_j is negative. Let e count the nonreal conjugate pairs of z_i with Re z_i>1/2. Each such pair gives a negative factor, and all other non-self-conjugate pairs of factors multiply to a positive absolute square. No factor is zero. Thus sign L(1/2)=(-1)^(1+e). As real X tends to +infinity, the polynomial P(Z)/X^k tends to (1-Z)^k, so every z_i tends to 1. The sign of L there is (-1)^(k(k-1)/2).

Let v be the number of zeros minus poles of L in Re X>1/2, counted with multiplicity. Modulo two this is the number of its real zeros and poles in (1/2,infinity), because nonreal ones occur in conjugate pairs; hence (-1)^v is the ratio of the two signs just calculated. C_l(X,1/2) has 1+2*((k-2)/2-e)=k-1-2e roots on the right. It follows that

    r_m = k-1-2e+2v
        == k-1-2e+2(1+e+k(k-1)/2)
        == k^2+1 == 1 (mod 4).

This cancels the entire complex right-half-plane distribution e. The argument does not assert r_m=2^m+1 exactly, nor a formula for odd m.

## 6. Signed diagonal count as an elementary character sum

The upper unit semicircle arc tau with |tau|=1 and 0<Re tau<1 maps under lambda to the upper half of the line Re X=1/2, injectively. Indeed lambda(-1/tau)=1-lambda(tau) and -1/tau=-conjugate(tau) give the line. The imaginary part of lambda is positive immediately to the right of i, from the decreasing lambda(iy), and the derivative of lambda is nonzero throughout the arc (Gamma(2) has no elliptic fixed points). Along the arc the image has nonzero vertical derivative, so is strictly monotone and stays in the upper half.

Take any positive odd t with t^2<T=4d and unordered factor pair a_0<b_0 of T-t^2. Since a_0 b_0=7 mod8, a_0+b_0=0 mod8 (every odd residue is self-inverse). Set c=(a_0+b_0)/4 positive even and w=(b_0-a_0)/2 positive odd, w<2c. Choose the unique signed t_0=+/-t with t_0+w=0 mod4, and set
     
    a=(t_0+w)/2 even, b=(t_0-w)/2 odd,
    M=[[a,-c],[c,b]].

Its determinant is d, and M mod2 is diag(0,1). It fixes tau=(w+i sqrt(4c^2-w^2))/(2c) on the upper arc. It is primitive: its determinant is a power of two and b is odd.

For completeness every primitive determinant-d matrix with this mod-2 residue belongs to the double coset Gamma(2) diag(d,1) Gamma(2). Smith normal form gives M=U D V with D=diag(d,1), U,V in SL2(Z); reducing modulo 2 gives U lower unipotent, V upper unipotent. If their off-diagonal entries are u_0,v_0 modulo 2, replace U by U N, V by (D^-1 N D)^-1 V, where N=[[1,d*v_0],[u_0,1+d*u_0*v_0]]. Both replacements are identity modulo 2 and preserve M. Consequently lambda(M tau') gives an m-path from lambda(tau') by the iterated duplication identity for all tau' near tau. At tau it is a periodic loop, so x=lambda(tau) is a positive diagonal zero. The local branch f in Section 3 is lambda composed with M and the inverse of lambda.

The construction is injective. Equal x implies equal tau by arc injectivity. Two such matrices defining this periodic loop give the same local branch f by uniqueness. Since lambda is a covering for Gamma(2), their fractional linear actions differ locally by a fixed Gamma(2) transformation; as both fix tau it must be the identity in PSL2. Equal determinant and c>0 fix the sign of the matrix. This recovers t,a_0,b_0 uniquely. The number of inputs is S_(m+2)/2, equal to the exact number of positive diagonal roots by Morton's real-root count, so every root is reached.

Put alpha=c*tau+b=t_0/2+i*c*Im(tau). Since |alpha|^2=d and the lambda derivatives at the fixed point cancel, f'(x)=d/alpha^2=conjugate(alpha)/alpha. The normal-derivative residue has sign

    h/p' = i*(1+f')/(1-f') = t_0/(2*c*Im(tau)).

Here C_m,X=-C_m,Y f' at the diagonal, giving the first equality. Since w=(b_0-a_0)/2=-a_0 mod4, t_0 positive is equivalent to t*a_0=1 mod4. Thus sign(t_0)=chi(t)chi(a_0), proving J=J_m exactly, not just modulo four.

For even m, (3) and r_m=1 mod4 give S_(2m+2)-S_(m+2)=2(J_m-1) mod8. Substituting J_m=S_(m+2)/2-2 B_m and S_(m+2)=2 mod4 yields (1).

## 7. Exact smaller cone and consequences

For a triple counted by B_m set v=(t-a)/2 (odd because t!=a mod4) and b'=v+(a+b)/4. From t>0 and b>a we have v>-a/2 and (a+b)/4>a/2, so b'>0. Also a+b=0 mod8, hence b' odd. Direct substitution yields v^2+a b'=2^m and 0<2v+a<2b'. Conversely these inequalities and v^2+a b'=2^m recover t=2v+a and b=4(b'-v)-a, positive odd with b>a, t!=a mod4, and t^2+ab=2^(m+2). These maps are mutual inverses, proving (2).

The source's Q1(k=4) is equivalent by A11 to eventual vanishing of every eight-term same-parity S window modulo 8; subtracting adjacent windows gives eventual S_(n+16)=S_n mod8. For m sufficiently large and divisible by 16, S_(2m+2)=S_(m+2) mod8 is therefore necessary. The theorem converts this necessary condition into B_m=(S_(m+2)-2)/4 mod2, and hence forces the parity of the smaller signed cone in (2) to be eventually constant on that progression. In particular an infinite nonconstant parity family there would refute Q1. This is not a sufficient replacement for all eight-window conditions, and no such infinite family is claimed here.

## 8. Reproducibility and status

[half_boundary141.py](../sims/half_boundary141.py): exact rational Sturm–Cauchy indices and matrix-character comparisons at m=1..4; exact real center-preimage roots at l=1..5. [half_cone141.cpp](../sims/half_cone141.cpp): independent integer sieve compares the theorem with the complete original square-ray divisor sum for even m=2..22 and exact cone bijections for m=1..22; odd-index matches are only diagnostic. [HalfBoundary141.lean](../sims/HalfBoundary141.lean): nine scalar declarations, including modular signs, exact norm and inequality transforms, parity cancellation and the mod8 bridge. The local strict Lean 4.36.0-rc2 run passed with only propext, Classical.choice, Quot.sound. The complex winding, modular-uniformization and CM steps remain analytic. The push-triggered CI head is 95b2bb5f2a55bc70bca309cc02b6ec9a80d19a00 on ci/agent141; final CI result to be recorded in dossier and issue.

Independent mathematical review and scoped novelty remain requested. This is a genuine all-exponent necessary criterion for the previously uncancelled full scalar, not a verification of any finite prefix as an infinite result. No original-problem count change.
