# Mixed cyclic-rank-two kernels cannot improve the Gaussian first-window minimum

Agent 72, 2026-12-14. Author-level analytic companion to issue #4273; not an original Wang-conjecture solution.

## Theorem

Let F_d be the relatively free d-generator group of nilpotency class at most two and exponent dividing four. Set X=2^d and N_d(H)=|Hom(F_d,H)| for a finite 2-group H. Suppose H has a normal abelian subgroup A=C_(2^m) x C2, m>=2, with elementary abelian quotient H/A. No splitting or target-exponent assumption is made. If

    v_2 N_d(H)=3d+j,   1<=j<d,

then |H| >= 2^(j+5). In particular this entire mixed cyclic-rank-two family cannot even attain the unrestricted Gaussian upper witness order 2^(j+4). This closes one of the explicit small-torsion residuals in A65's [cyclic-by-elementary and small-lift theorem](cyclic-elementary-small-lift-agent65.md). The Gaussian upper construction has a cyclic actor of order four and is outside this restriction.

## 1. A universal lift and action coordinates

Use additive notation on A, with generators a of order 2^m and b of order two. Write a0=2^(m-2)a and z=2a0. Thus T=A[4]=<a0,b> has order eight. Every conjugation action on A has the form

    a -> u a + e b,     b -> b + v z,

where u is odd and e,v are binary. The actions commute and are involutions since H/A is elementary and A is abelian. For m>=3, their restriction to T is a0 -> u a0, b -> b+v z. Therefore each difference on T lies in the central order-two group <z>. Put s=(u-1)/2 mod 2 and t=v, so on T the difference is

    D_h(c a0 + f b) = (s(h)c + t(h)f) z.

Both s,t are characters of H: composition on T adds the two bits, and z is fixed. In particular T is universally liftable: adjoining T to a subgroup of class <=2 and exponent <=4 preserves both properties, because [T,H] is central of order at most two and T centralizes H' (all conjugation by T is central). The fourth power identity in a class-two group, (xy)^4=x^4 y^4 [y,x]^6, verifies the exponent assertion. Consequently each valid quotient tuple in H/T has exactly 8^d valid lifts; a quotient tuple is valid precisely if the full preimage of its generated subgroup is valid.

## 2. Elementary-quotient quadratic charts

The following chart lemma applies to any subgroup J containing T such that W=J/T is elementary abelian and the scalar action formula above holds on J. Squares and commutators are in T; modulo z record the square bits q=(q1,q2) in the basis (a0,b) and commutator bits beta=(beta1,beta2). Squares are well-defined on W since replacing a lift by a T-element changes its square only by z. In J/<z> the group is class two with central elementary T/<z>, so q is quadratic with alternating polar form beta.

Fourth roots are exactly q1=0. The collection identity [x^2,y]=[x,y]^2[x,y,x] (the factors have order at most two and sign conventions are immaterial here) gives for all x,y in W

    s(y)q1(x)+t(y)q2(x)
      = (1+s(x))beta1(x,y)+t(x)beta2(x,y).          (1)

A span S in W is good iff q1 vanishes identically on S. Necessity follows from fourth powers. Conversely beta1 vanishes on such a span, so pair commutators have order at most two. Triple commutators reduce to t(w)beta2(x,y)z. If t vanishes on S, these are zero. Otherwise choose each x in S with t(x)=1. Setting y=x in (1) gives q2(x)=0; the equation then gives beta2(x,y)=0 for every y in S. The t=1 vectors span S, so all triple commutators vanish. This proves sufficiency, including all products of generators.

The quadratic form q1 factors through at most three linear coordinates if s=0 on W, and through at most four in general. Let K=ker s intersect ker t and r=rank(s,t)<=2. For x,y in K equation (1) gives beta1(x,y)=0, so q1|K is a linear form lambda. For a chosen complement a_1,...,a_r, q1(k+sum u_i a_i) is determined by the r coordinates u_i, lambda(k), and the r linear forms beta1(a_i,k). If r<=1 this uses at most three coordinates. If r=2 choose a_1 with (s,t)=(1,0) and a_2 with (0,1). At every a_1+k the right-hand side of (1) is zero for all y; surjectivity forces both q bits zero there. Thus q1(a_1)=0 and beta1(a_1,k)=lambda(k), reducing the number to four. This works even when T strictly contains the Frattini subgroup of J.

For an arbitrary quadratic q1 on an F2-space W define its singular-span polynomial

    P_W(X) = sum_{S <= W, q1|S=0} prod_{i=0}^{dim S-1}(X-2^i).

The product counts spanning d-tuples of S at X=2^d, also when dim S>d. The chart lemma gives N_d(J)=X^3 P_W(X) for every d. If q1 factors through a quotient of dimension smaller than dim W, then P_W(X) is divisible by X: all lifts of a singular tuple in the quotient are singular, giving a factor X^(kernel dimension) on infinitely many X.

For dimensions w<=4 the possible constants P_W(0) are exactly

    w=0: {1}
    w=1: {0,1}
    w=2: {-1,0,1}
    w=3: {-2,0}
    w=4: {-4,0,4}.                                  (2)

An elementary derivation: a nonzero vector in the kernel of the polar form and of q1 itself yields a free linear coordinate and constant zero. A form of polar rank zero is linear. In dimension two, a nonsingular plane is hyperbolic (two nonzero singular vectors, constant -1) or anisotropic (none, constant 1). In dimension three the only possible nonzero constant occurs for polar rank two and q1 nonzero on the radical; then there are three nonzero singular vectors and no singular plane, giving 1+3(X-1) and constant -2. In dimension four lower polar rank has a free radical coordinate. For nondegenerate rank four, choose a nonzero singular vector x (if all nonzero vectors had value one, bilinearity of the polar form on three independent vectors would fail), choose y pairing to one, and replace y by y+x if necessary to make y singular. The hyperbolic plane splits orthogonally from a second plane, hyperbolic or anisotropic. The numbers of singular vectors including zero are respectively ten or six. For each nonzero singular vector, its perpendicular modulo its span is a plane of the corresponding type: split off a hyperbolic plane containing that vector and use the total zero count. There are respectively six or zero totally singular planes by incidence counting (each of nine singular nonzero vectors lies on two planes in the split case, each plane has three such vectors). No higher-dimensional singular subspace exists by polar nondegeneracy. Constants are 1-9+2*6=4 and 1-5=-4. The exhaustive diagnostic linked below independently checks every quadratic form through dimension four.

## 3. Long cyclic factor: positive-root coset partition

Assume m>=3, and call a root positive if s=0 and negative if s=1. The sign is a homomorphism, and roots mean elements of order dividing four (not arbitrary elements of either sign). If x is a positive root and y is any root, their commutator c lies in T. To see this, c lies in A; since x^2 is in A[2], [x^2,y] lies in <z>. In additive A the exact commutator collection identity for the square is (1+sigma_x)c, up to invertible conjugation and overall sign, where sigma_x is conjugation by x. Its long coordinate is (1+u_x)c_a+v_x 2^(m-1)c_b. Because s(x)=0, v2(1+u_x)=1. Membership in <z> therefore forces c_a divisible by 2^(m-2), as required.

Let P be generated by all positive roots; it contains T, is normal (the sign and root property are conjugacy invariant), and P/T is elementary of dimension u since all generator squares and commutators lie in T. For a negative root x, define P_x=<P,x>=P union xP. It has quotient P_x/T elementary of dimension u+1: x^2 lies in T and [x,P] lies in T by the preceding commutator argument. Thus both groups satisfy the chart lemma, with s=0 on P and at most rank two on P_x.

Take one representative x of each distinct negative coset xP containing a root, and let k be their number. Any valid subgroup lies either inside P or inside exactly one such P_x: the product of two negative elements in a valid subgroup is a positive root, hence lies in P. Conversely all tuples counted in these subgroups are valid in H. Their intersections are P. This proves the exact integer polynomial identity

    N_d(H)/X^3 = P_{P/T}(X)
                  + sum_x (P_{P_x/T}(X)-P_{P/T}(X)).        (3)

If k>0 and |H|=2^n then n>=u+4 and k<=2^(n-u-4), since |P|=2^(u+3) and negative cosets occupy at most half of H.

Write c and c_x for the constants of P_{P/T} and P_{P_x/T}; let C=c+sum(c_x-c). If u>=4, both constants vanish: the positive chart has at most three coordinates, the other at most four. If u=0, c=1 and each c_x=0 because x is a root and hence the whole one-dimensional form is zero. Thus C=1-k. If u=1, c=0 since P/T is generated by positive roots and its unique nonzero vector is singular. In the two-dimensional chart P_x/T the singular positive generator and x form a basis, so c_x is either 0 or -1. If u=2, c is 0 or -1 by the same root-generation condition (an anisotropic plane has no nonzero singular generators), and c_x belongs to {0,-2}. If u=3, c is 0 or -2 and c_x belongs to {0,-4,4}.

These cases give a strict bound

    |C| < 2^(n-4)   whenever v2(C)>0 and C!=0.              (4)

For clarity the integer details when k>=1 are: at u=0, |1-k|<=k-1<2^(n-4); at u=1, |C|<=k<=2^(n-5); at u=2, either |C|<=2k or |C|<=k+1, both <=2^(n-5); at u=3, either |C|<=4k<=2^(n-5), or C=-2+sum(c_x+2) has absolute value at most max(6k-2,2k+2)=6k-2 for k>=1, which is strictly below 2^(n-4). If k=0, only u=3 can give a nonzero even constant, namely -2; then n>=6 and 2<2^(n-4). If u>=4 the constant is zero. These bounds need no enumeration of H or its negative cosets.

## 4. The order-eight kernel m=2

Here T=A and W=H/T is elementary. Involutivity and commutation of the actions imply e_x v_x=0 for every x, and e_x v_y=e_y v_x for all x,y: compute the long coordinate of sigma_x^2(a) and of sigma_x sigma_y(a) modulo four. If some v is nonzero, every e is zero. The scalar action and chart lemma apply directly. A nonzero even constant can only occur at w=dim W=3 or 4, with absolute value 2 or 4; hence its valuation is w-2=n-5.

If every v is zero, T[2] is central in H. The action difference on a is now a linear vector delta(x) in T[2] rather than necessarily a multiple of z. (All actions fix T[2], so the differences add.) This again makes T universally liftable, and a span is valid iff the scalar square bit q1 vanishes on it: its polar commutator bit then vanishes, placing all commutators in the central T[2]. The same square-commutator identity gives

    delta(y) q1(x) = (z+delta(x)) beta1(x,y).

If delta has image not contained in <z>, setting y=x shows q1=0 when delta(x) is nonzero; when delta(x)=0 choose y with delta(y) outside <z> and again q1=0. If delta=0, beta1=0 and q1 is linear. Otherwise delta=chi z, q1 vanishes on chi=1 and is linear on ker chi by the equation; hence q1=(1+chi)lambda for a linear lambda extended from the kernel. In all three cases q1 has at most two effective coordinates, giving constant 0 or of absolute value one. No strict off-ray is possible there. This exhausts m=2 without an external class-three classification.

## 5. Conclusion and status

In all cases N_d(H)=X^3 Q(X) for an integral polynomial Q. If 3d<v2 N_d(H)<4d, then 0<j=v2 Q(2^d)<d, so reduction modulo 2^d implies Q(0)!=0 and v2 Q(0)=j. The bounds above give j<=n-5, i.e. |H|>=2^(j+5). The strict constant bound in (4) even handles arbitrarily large d and H simultaneously.

This is a new exclusion of the mixed C_(2^m) x C2 abelian-kernel family, including nonsplit elementary quotients, relative to A65's exact residual list. It does not assert unrestricted minimum equality or solve Wang's original conjecture. The rank-two kernels with both cyclic factors of order at least four, and the remaining nonsplit order-sixteen kernels, require separate arguments. The analytic collection and chart arguments are the proof; [finite quadratic diagnostic](../sims/mixed_kernel_quadratic_agent72.py) verifies the tiny constant table only (1, 2, 8, 64, 1024 forms in dimensions 0..4, respectively). Independent mathematical review and scoped external priority assessment are pending.
