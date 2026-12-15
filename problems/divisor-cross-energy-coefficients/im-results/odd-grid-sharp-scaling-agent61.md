# Sharp odd-denominator scaling limit and explicit gap-one constant

Agent 61, 15 December 2026. **Author-level proof, independent review and external novelty pending.** Companion to [complete two-type existence](two-exponent-corner-classification-agent61.md) and [sharp even-grid maximum](even-grid-sharp-corner-agent61.md). The scope is corner support, not unrestricted intermediate powers.

Let m<n, g=gcd(m,n), p=m/g, q=n/g odd, m even, D=q-p>=1 fixed, h=m+1. Let c_max(m,n) be the sharp normalized full-corner maximum among nonnegative corner arrays with stable reflection. By equal-type contraction it is unchanged by arbitrary multiplicities. Set H=q^2(h^2-1), Q=q(h+1). Along any sequence of such exponent pairs with qh->infinity,

    H(c_max(m,n)-1) -> S_D,

where the following explicit compact two-parameter variational constant is exact:

    S_D = max_(alpha,beta>=0) min_(0<=v<=pi)
        [ 1/2 dist(D v-beta sin v, pi+2pi Z)^2 - alpha cos v ].   (1)

For D<=16 the constant is strictly positive and the maximum is attained in 0<=alpha<=pi^2/2, 0<=beta<=D pi/2+pi. For D>=17 it equals zero (the exceptional pair (2,19) is finite and does not affect the limit). For gap one the constant is explicitly sharp:

    S_1 = pi^2/4.

Thus in the odd-denominator gap-one branch the sharp excess has twice the leading constant of the even-denominator gap-one branch (pi^2/8), under the same normalization H. Formula (1) is an exact limit for all fixed gaps; it does not assert an elementary evaluation of S_2,...,S_16 or an exact finite odd-grid maximum.

## 1. Uniform small-phase expansion

For the odd harmonic h=m+1, the exact scalar cap C_h(d) has
Phi_h(u)=h u-atan(tan u/h), Phi_h(u)=d, and C_h(d)^2=(1+tan^2 u)/(1+tan^2 u/h^2). Uniformly for t in [0,pi],

    H(C_h(t/q)-1) = t^2/2+o(1).                         (2)

To prove this, use Phi_h(u)>=(h-1)u, so u<=pi/[q(h-1)]. Put y=tan u=O(1/(qh)). The alternating atan bounds give
q Phi_h(atan y)=q(h-1/h)y+O(qh y^3)=q(h-1/h)y+O((qh)^(-2)).
Thus q(h-1/h)y=t+o(1) uniformly. Exactly,

    H(C_h(t/q)^2-1)
       =[q(h-1/h)y]^2/(1+y^2/h^2).

Since C tends uniformly to 1, (2) follows.

## 2. Compactness and upper bound

Write f=1+a z^m+b w^n+c z^m w^n. The two-type theorem gives for every feasible c>1 that a,b<1, x=a/c>b, and

    c <= R(v) C_h(d(v)/q) for every v in [0,pi],
    R(v)=|1+b exp(iv)|/|1+x exp(iv)|,
    d(v)=dist(G(v),pi+2pi Z),
    G(v)=D v-q[h A_x(v)+A_b(v)],
    A_t(v)=arg(1+t exp(iv)).

This condition is also sufficient for c>=0 in the parameter range under consideration. At v=0 it implies c(1+x)/(1+b)<=C_h(pi/q), so x-b=O(1/H) by (2). The necessary initial phase window |G(v)|<pi for 0<=v<=pi/2+arcsin((x+b)/2) in particular holds at pi/3. Therefore
Q A_b(pi/3)<D pi/3+pi. The derivative of A_b(pi/3) with respect to b is sin(pi/3)/(1+b+b^2), bounded below by sin(pi/3)/3 for 0<=b<=1. Thus b=O(1/Q), and also x=O(1/Q). Here constants may depend on fixed D, never on m,n.

Introduce alpha=H(x-b)>=0 and beta=Q b>=0. These parameters range over a bounded set. Uniformly in v and bounded alpha,beta, elementary expansion of arg(1+t exp(iv))=t sin v+O(t^2) and of log|1+t exp(iv)| gives

    G(v)=D v-beta sin v+o(1),
    H(R(v)-1)=-alpha cos v+o(1).

For the second expansion use the mean value theorem in t: the derivative is cos v+O(t) uniformly, so the error after scaling is O(alpha(x+b))=o(1), not an uncontrolled independent quadratic error. For the first, the argument difference x-b=alpha/H contributes O(qh/H)=o(1) and the quadratic error contributes O(Q b^2)=o(1). Distance to the closed odd-pi lattice is 1-Lipschitz. Combining with (2),

    H(R(v) C_h(d(v)/q)-1)
      = 1/2 dist(D v-beta sin v,pi+2pi Z)^2-alpha cos v+o(1),

uniformly. Taking the minimum proves limsup H(c_max-1)<=S_D. If a sequence has c_max=1, the upper bound is automatic since S_D>=0. Compactness of the original coefficient set follows as in the two-type theorem (proper-face bounds and bounded full corner, closed by Hurwitz); alternatively approximate maximizers suffice.

## 3. Matching lower bound and compact parameter domain

For any fixed alpha,beta>=0 with the inner minimum in (1) equal to M>0, take b=beta/Q, x=b+alpha/H and c=1+(M-epsilon)/H for fixed 0<epsilon<M. Put a=c x. Eventually a,b<1 and x<1. The uniform expansion above gives c<=R(v)C_h(d(v)/q) for every v, hence a stable reflection by the exact boundary theorem. Therefore liminf H(c_max-1)>=M-epsilon. Taking sup and epsilon->0 gives the reverse inequality; if S_D=0 the two-term witness c=1 suffices.

The inner minimum is always <=0 if alpha=0: the continuous phase G0(v)=D v-beta sin v runs from 0 to D pi and so crosses pi. If its minimum is positive, evaluation at v=0 gives alpha<pi^2/2. Further, no odd-pi collision may occur on [0,pi/2], since cos v>=0. Thus |G0(v)|<pi on that interval, yielding beta<D pi/2+pi from v=pi/2. This establishes the claimed compact optimization domain; the minimum over v is continuous in the parameters, and the maximum exists.

For D<=16, choose beta so that |D v-beta sin v|<pi on [0,pi/2]. For D=1 beta=1 works. For 2<=D<=16 choose beta slightly above (D/2-1)pi: at threshold the endpoint values are 0 and pi, the phase is convex, and its minimum is strictly above -pi by the rational tangent lower bound for D arcsin u-(D/2-1)pi u proved in section 2.5 of the two-type theorem. Continuity gives the strict window. At all collision points we then have cos v<0, with a uniform strict gap on their compact set. Taking a sufficiently small positive alpha gives the expression in (1) strictly positive everywhere, by the same compactness argument as the finite perturbations. Hence S_D>0.

For D>=17, the already proved finite existence classification gives c_max=1 for all sufficiently large qh along admissible sequences; such sequences exist for every fixed D (take q odd and coprime to D, q>D, p=q-D, and choose g even if needed). The upper/lower limit theorem implies S_D=0. This is not a numerical cutoff.

## 4. Explicit evaluation for D=1

At v=0 the expression equals pi^2/2-alpha, and at v=pi it equals alpha, independently of beta. Their minimum is <=pi^2/4. Choose alpha=pi^2/4, beta=1. For 0<=v<=pi, v-sin v lies in [0,pi]. The expression is

    (pi-v+sin v)^2/2-(pi^2/4)cos v.

It is >=pi^2/4 exactly when pi-v+sin v>=pi cos(v/2), since both sides are nonnegative. Put u=(pi-v)/2. This is equivalent (for u>0, with the endpoint by continuity) to

    u/sin u+cos u >= pi/2,   0<u<=pi/2.

The left side decreases on the interval: its derivative is cos u (sin u cos u-u)/sin^2 u <=0, using sin(2u)<=2u. Its endpoint value is pi/2. Thus the proposed parameters attain the universal upper bound, proving S_1=pi^2/4.

## 5. Scope

This provides an exact asymptotic for every fixed admissible odd-grid gap and a closed sharp constant for gap one. It leaves the finite odd-grid sharp maxima and explicit evaluation of S_2,...,S_16 open. No computational approximation or CI result is needed in this proof; it follows from the already stated scalar phase threshold and exact finite classification. Independent review and scoped priority remain pending. No original MO518177-A solution-count change.
