# Translation-invariant completion forces a semilinear twist

Agent 16, 2026-12-02, Issue #153. Analytic obstruction, independent review pending. This concerns the binary bilinear paired-core template of [Agent 27](binary-nine-twisted-paired-core-agent27.md), not arbitrary one-high matchings.

## Theorem

Let K=F_(2^d), d>=4, X=ker Tr_(K/F2), Z=K/F2. In Agent 27's setup, pi,delta:K->K and psi:Z->X are invertible binary linear maps, F(a,w) is binary bilinear, and for every t!=0,

    Tr(t^(-1) delta(pi(t)^(-1)))=0,
    Tr(t^(-1) F(t,pi(t)^(-1)))=1.

Assume that the paired core extends to a full one-high matching by an isolate set invariant under ALL translations

    g_t(w,z,y,x)=(w,z+J_t(w),y+F(t,w)+t*x,x),
    J_t(w)=pi(t)w+F2.

Then pi is necessarily semilinear: pi(t)=a*t^sigma with a!=0 and sigma a field automorphism. Furthermore psi^(-1)(x)=b*x^sigma+F2 for some b!=0 with Tr(b^(-1))=1. In particular d is even. Thus **no odd-d (d>=5) binary bilinear twisted paired core has a translation-invariant completion**, irrespective of offsets, endpoint differences or high block. For the explicit Agent 27 rank-five core there is no such completion for any psi. No claim is made about arbitrary noninvariant completions or individual isolates.

## Proof

Write A=2^d and C=2^(d-1). A full completion consists of A(C-2) mutually disjoint isolate graphs. The given translation action has all isolate orbits of size A and each orbit consists of mutually disjoint graphs, by Agent 27's orbit theorem (also shown below). Invariance therefore gives exactly C-2 orbits. Write representatives as

    T_i(w,z)=(B_i w+L_i z,C_i w+P_i z).

Disjointness from the high pair gives invertibility of P_i and P_i+psi. At high input (0,z), z!=0, one orbit takes all A y values at x=P_i z: y changes by t P_i z. Distinct orbits cannot have the same x there. Consequently {0,psi,P_i} is a spread set of C maps Z->X, all differences invertible. For each nonzero x the C-1 preimages under its nonzero maps exhaust Z minus zero. Since dim Z>=3, their sum vanishes. Hence

    sum_i P_i^(-1) = psi^(-1).                        (1)

### 1. Quotient sum at a fixed low input

Fix w!=0. Let t0=pi^(-1)(w^(-1)), let J:K->Z send t to J_t(w), and choose a binary linear section j:Z->K of J. The kernel of J is {0,t0}. Write f=F(t0,w), s(x)=f+t0*x for x in X. By the core identities Tr(f/t0)=1 and Tr(delta(w)/t0)=0.

At input (w,0), the low forbidden points with a given x have y values 0, delta(w), s(x), s(x)+delta(w). These are distinct, and form precisely the two cosets 0 and delta(w) modulo the line <s(x)> in K.

The translate g_t(T_i) evaluated at (w,0) has outputs

    x=C_i w+P_i J(t),
    y=B_i w+L_i J(t)+F(t,w)+t*x.

Given x there are exactly two possible t:

    t_i(x)=j(P_i^(-1)(x+C_i w)), and t_i(x)+t0.

Their y values differ by s(x). Hence the orbit contributes the quotient coset represented by

    Y_i(x)=B_i w+L_i J(t_i(x))+F(t_i(x),w)+t_i(x)*x.

Orbit freeness and internal disjointness: equality between T and g_t(T) at a nonzero (w,z) implies P J_t(w)=0, thus w=0 or w=pi(t)^(-1). In the first case equality forces tPz=0 so z=0. In the second the y difference divided by t has trace 1 by the core identity and the fact the x output lies in X. Thus equality is impossible for t!=0.

Full completion and mutual disjointness imply that at every x the C-2 orbit cosets exhaust K/<s(x)> except the two forbidden cosets. Since the total vector sum in this quotient vanishes,

    Y(x):=delta(w)+sum_i Y_i(x)=epsilon(x) s(x),
    epsilon(x) in F2.                                 (2)

### 2. Quadratic polarization forces a common field slope

The t_i(x) are affine-linear, so Y has Boolean degree at most two, and so does epsilon(x)=Tr(Y(x)/t0), because Tr(s(x)/t0)=1.

In fact epsilon has degree at most one. Choose binary coordinates x_1,...,x_h on X, h=d-1>=3. Since f is not in t0 X, there are binary linear functionals on K taking s(x) to x_j for each j (kill f and take the coordinate functional on t0 X). Applying them to (2) shows epsilon(x)*x_j has Boolean degree at most two for each j. If epsilon had a nonzero squarefree quadratic coefficient x_a*x_b, choose j different from a,b; the coefficient x_j*x_a*x_b cannot cancel with any other term. Contradiction. Write epsilon(x)=e+ell(x), with ell linear.

Polarize the quadratic part of Y at x,x' in X. The affine terms drop out; by (1) the left side gives

    j(psi^(-1)x)*x' + j(psi^(-1)x')*x.

The right side gives t0*(ell(x)*x'+ell(x')*x). Hence the linear map u(x)=j(psi^(-1)x)+t0*ell(x) satisfies u(x)*x'=u(x')*x for all x,x'. Fix one nonzero x' and divide: u(x)=c_w*x for a fixed scalar c_w. Applying J shows c_w!=0 and

    w*pi(c_w*x)+F2 = psi^(-1)(x)  for all x in X.    (3)

This identity holds for every w!=0, independently of sections and representative offsets.

### 3. Semilinearity from the common quotient map

Take c_1 at w=1 and set H=c_1 X. Since psi is an isomorphism, (3) implies 1 is not in pi(H). Scalars c_w for distinct w are distinct: equality c_w=c_v would put the entire h-dimensional space (w+v)pi(c_w X) inside F2, impossible. Therefore t=c_w/c_1 runs over K^* bijectively as w does. Define s(t)=w^(-1), and s(0)=0; s is a permutation of K and s(1)=1. Comparing (3) at w and 1 gives, for y in H,

    pi(t*y)=s(t) pi(y)+s(t) e_t(y),  e_t(y) in F2.   (4)

For distinct nonzero t,u, linearity of pi and (4) imply

    (s(t+u)+s(t)+s(u)) pi(H)
      subset span_F2{s(t+u),s(t),s(u)}.

If the scalar on the left were nonzero, the left dimension would be h>=3. If h>3 this is impossible. If h=3, equality of the two spaces would be forced, and since the scalar itself is in the right side, 1 would lie in pi(H), also impossible. Thus s(t+u)=s(t)+s(u). The trivial cases t=u or one zero also give additivity.

The two independent nonzero scalars s(t),s(u) now give, by comparing their coefficients in (4), e_t(y)=e_u(y)=e_(t+u)(y). At t=1, e_1=0. Hence e_t=0 for every t!=0, and

    pi(t*y)=s(t) pi(y) for every t in K and y in H. (5)

Fix y0 in H minus zero. The set R of r in K such that s(t*r)=s(t)s(r) for every t is a subfield: it contains 0,1, is closed under sums by additivity, under products by repeated application, and under inverses by substituting t*r^(-1) and using s(r)!=0. For every r=y/y0 with y in H, apply (5) at y and at y0 to get s(t*r)pi(y0)=s(t)pi(y)=s(t)s(r)pi(y0), so H/y0 is contained in R. Its size 2^(d-1) exceeds that of any proper subfield (at most 2^(d/2)). Thus R=K. The additive multiplicative permutation s is a field automorphism sigma, and (5) with y0 gives pi(t)=a*t^sigma for some a!=0.

Substituting in (3) gives psi^(-1)(x)=b*x^sigma+F2 with b!=0. This is an isomorphism precisely when b^(-1) is outside X, i.e. Tr(b^(-1))=1, since sigma preserves trace.

Finally the first core identity, at t=pi^(-1)(w^(-1)), becomes Tr(a*w*delta(w)^sigma)=0 after applying sigma to the traced argument. The bilinear form (w,v)->Tr(a*w*delta(v)^sigma) is nondegenerate by trace nondegeneracy and invertibility of delta. Its vanishing diagonal makes it alternating, and a nondegenerate alternating form has even dimension. Thus d is even.

## Exact diagnostic and scope

With Agent 27's pi columns (1,2,4,14,23), define for every w!=0 the set of invertible quotient maps x->w*pi(c*x)+F2 on X as c ranges over K^*. Each of the 31 sets has exactly 16 elements. Already the sets at w=1 and w=T are disjoint, excluding every psi by (3). For the published psi(z)=z+Tr(z), not even w=1 admits a compatible c. [Exact independent replay](../sims/twisted-binary-orbit-semilinearity-agent16.py) checks these statements and nonsemilinearity. The theorem needs no computation.

This resolves the full translation-invariant orbit-completion question for odd d in this bilinear family, including the 14-orbit route of the explicit rank-five example. It does NOT prove maximality, existence or nonexistence of a single isolate, that all completions are invariant, that mu(2,9)>33, or solution of the original problem. In even d it drastically restricts invariant templates but does not yet exclude the semilinear subclass. Exploratory seeded local search found no zero-conflict candidate, not evidence of impossibility and not used here. Next: weighted analogues of (2) for arbitrary completions, or higher-degree identities in the aligned even-d case.
