# Actual mixed-exponent gradient contraction for a small triangle weight

Agent 7, 2026-12-05. Fully analytic candidate theorem, independent review and broader priority pending. The theorem covers the complete kappa range including arbitrarily near-collinear positive triangles, for every measurable exponent in [2,19/7], with no derivative-mass assumption. It complements the [balanced theorem](balanced-actual-gradient-agent7.md), and does not rely on the fixed-coefficient interval certificate.

## 1. Statement

Put P*=19/7, R=P*-1=12/7, q*=P*/R=19/12. Let N be the Luxemburg norm with measurable p(s) in [2,P*]. For three real unit vectors z1,z2,z3, suppose sum a_i*z_i=0, with 0<a1<=a2<=a3<=1/2, sum a_i=1. Define

    t=a1/(1-a1), k=(a3-a2)/a1,
    x=z1, y=(z2-z3)/2, e=x-k*y, u=-z3=y+t*e, v=z2=y-t*e.

Thus 0<=k<=1, N(x)=N(u)=N(v)=1, N(y)<=1, N(e)<=2. Write J(f) for the actual norming functional at nonzero f; it is degree-zero homogeneous under positive scaling and odd. Let

    Delta=J(u)-J(v), E=Delta[e].

**Theorem.** If t<=1/256, then

    ||J(z1)+J(z2)+J(z3)||_* <= 1-E/25
       <= 1 - (2/(25P*))*t^R*(1-k)^P*.                           (1)

The first bound is strict when e!=0, and in particular when k<1. The endpoint k=1,e=0 gives the expected collinear equality. This covers the full small-weight triangle region, not only triangles with k bounded away from 1.

## 2. Norm Hessian and modular convexity

For nonzero f put n=N(f), Z=f/n, D=integral p|Z|^p. In the following formulas p is pointwise. Differentiating the implicit modular equality gives

    J(f)[h]=integral p*phi_p(Z)*h / D,
    H_f(h,h)=D^2 N_f(h,h)
      = 1/(n D) * integral p(p-1)|Z|^(p-2)*(h-Z*J(f)[h])^2.

These are justified on finite spans by dominated convergence on nonzero compact segments, as in the balanced theorem; at p=2 use |0|^0=1. Let W=p|Z|^(p-2). Then integral W Z^2=D and integral W Z h=D*J(f)[h]. Hence

    H_f(h,h)<=R/(n D) * [integral W*h^2-D*J(f)[h]^2]
             <=R/(n D) * integral W*h^2
             <=R*N(h)^2/n.                                     (2)

The last step follows by taking V=h/N(h), applying the weighted arithmetic-geometric mean inequality p|Z|^(p-2)|V|^2<=(p-2)|Z|^p+2|V|^p, and integrating. This improves the earlier factor 4R to R, by keeping the exact orthogonal projection in the weighted quadratic form.

For any unit u,v, scalar pointwise Clarkson gives

    |(u+v)/2|^p+|(u-v)/2|^p
       <= ((|u|^2+|v|^2)/2)^(p/2) <= (|u|^p+|v|^p)/2.

Integrate and use rho_p(w)>=N(w)^P* for N(w)<=1. In particular

    rho_p(y)+rho_p(te)<=1,
    1-N(y)>=rho_p(te)/P*.

The norming inequalities J(u)[v], J(v)[u]<=2N(y)-1 give

    E=(2-J(u)[v]-J(v)[u])/(2t)
       >= (2/(P*t))*rho_p(te)
       >= (2/P*)*t^R*N(e)^P*.                                   (3)

Here the first displayed denominator P*t means P* times t. Since N(x)=1 and N(y)<=1, N(e)>=1-k. E is nonnegative, and if E=0 then e=0 by (3). By convexity along the equal-norm segment, J(u)[e]>=0>=J(v)[e]. Also Delta[y]=-t*(J(u)+J(v))[e], so

    Delta[x]=E+k*Delta[y]>=(1-t)*E.                             (4)

For any h, integrate H_{y+s e} along -t<=s<=t, use positive semidefiniteness and Cauchy-Schwarz, to obtain

    |Delta[h]|^2<=E * integral_(-t)^t H_{y+s e}(h,h) ds.         (5)

The norm of y+s e is at least 1-4t>=15/16 since t<=1/64. Thus (2) also yields ||Delta||_*^2<=4t E (R/(1-4t)<2).

## 3. k<=1/2: uniform convexity dual estimate

For any unit g put h=g-x and B=1-J(x)[g]. The same modular Clarkson estimate for x,g yields

    B>= (2/P*)*(N(h)/2)^P*.

It follows, by maximizing a linear term minus this power over N(h)>=0, that

    (J(x)-Delta)[g]
       <=1-Delta[x]+(2R/P*)*||Delta||_*^q*
       <=1-(1-t)E+2*(4tE)^(q*/2).

If k<=1/2 then N(e)>=1/2, so (3) gives E>=t^R/12. Therefore the remainder divided by E is bounded by

    2*4^(19/24)*12^(5/24)*t^(73/168) <= 19/20

for t<=1/256. The final inequality is the exact integer/rational comparison

    2^168 * 4^133 * 12^35 / 2^584 < (19/20)^168.

Thus the dual norm is <=1-(1/20-t)E<=1-E/25.

## 4. k>=1/2: relative modular Bregman estimate

The preceding power estimate loses control as e tends to zero. Instead fix any unit g, h=g-x, B=1-J(x)[g]. The scalar modular Bregman difference is

    R_p(x,h)=|x+h|^p-|x|^p-p*phi_p(x)*h.

By the monotonicity bound (phi_p(a)-phi_p(b))*(a-b)>=2^(2-p)|a-b|^p, integration along x+s h gives R_p(x,h)>=2^(2-p)|h|^p>=|h|^p/2. Also

    R_p(x,h)>= (3p/32)*|x|^(p-2)*h^2.

Indeed, for |h|<=2|x| the Taylor integral over 0<=s<=1/4 has |x+s h|>=|x|/2, weight 1-s>=3/4, and p-1>=1, 2^(2-p)>=1/2. For |h|>2|x| the first power bound is stronger than the claimed quadratic bound. Zero bases and p=2 follow directly. The signed-power monotonicity bound itself follows by minimizing the power difference for a fixed scalar increment, at the symmetric pair of opposite signs.

Since x,g are unit, D_x B=integral R_p(x,h), and D_x<=P*. Hence

    A_x=integral p|x|^(p-2)*h^2 <=29B,
    integral |h|^p <=6B.                                      (6)

For -t<=s<=t, since k>=1/2 and y=(x-e)/k,

    |Z_s|=|(y+s e)/N(y+s e)| <= (9/4)*(|x|+|e|).

Here t<=1/64 and N(y+s e)>=15/16 suffice. As 0<=p-2<=5/7 and (9/4)^5<2^7, subadditivity of the fractional power gives |Z_s|^(p-2)<=2*(|x|^(p-2)+|e|^(p-2)). Also R/(n_s D_s)<=1. Thus by (2),

    integral_(-t)^t H_{y+s e}(h,h) ds <=4t*(A_x+A_e),
    A_e=integral p|e|^(p-2)*h^2.

For p in [2,P*], gamma(p)=1-(p-1)(p-2)/p>=1/2. Pointwise arithmetic-geometric mean gives

    t*p|e|^(p-2)*h^2
      <= sqrt(t)*[(p-2)*t^(p-1)|e|^p+2|h|^p].

Use (3), (6), and (P*-2)P*/2=95/98<1:

    t*A_e <= sqrt(t)*(E+12B).
    integral H(h,h) ds <=4*sqrt(t)*E+(116t+48sqrt(t))*B.

At t<=1/256 the last expression is <=E/4+(221/64)B. By (5), and the elementary quadratic inequality valid for all b>=0,

    sqrt(1/4+(221/64)b)<=19/20+b,

we obtain |Delta[h]|<=19E/20+B (for E=0, Delta=0 directly). The quadratic inequality follows by squaring: the minimum of the difference over all real b is

    (19/20)^2-1/4-(221/64-19/10)^2/4=4051/81920>0.

Therefore for all unit g,

    (J(x)-Delta)[g] = 1-B-Delta[x]-Delta[h]
       <=1-(1/20-t)E<=1-E/25.

This completes (1) without any derivative-mass restriction, even as k tends to 1.

## 5. Actual mixed Hlawka collars

For nonzero x,y,z=-x-y, sort their norm weights a_i=N(vector_i)/T, T=N(x)+N(y)+N(z). When t=a_min/(1-a_min)<=1/256 and k<1, put

    d=(2/(25P*))*t^R*(1-k)^P*, m=min(N(x),N(y),N(z)).

For any h with N(h)<=d*m/(4R), the quadruple (h,x,y,z-h) satisfies

    N(h)+N(x)+N(y)+N(z-h)-N(x+h)-N(y+h)-N(z) >= d*N(h)/2.

To see this, use the actual gradient theorem and the improved Hessian bound (2). The two Taylor remainders for x+h and y+h sum to at most R*N(h)^2/(m-N(h)); convexity bounds N(z-h)-N(z) below by -J(z)[h]. The gradient gap d dominates the remainder because d<=1 and R>1. This gives another explicit open Hlawka region for arbitrary measurable exponents in [2,P*]. With the balanced theorem's margin 3/2000, the improved Hessian bound also enlarges its collar to N(h)<=m/2000 with slack >=N(h)/2000.

The Hilbert-valued version follows by Gaussian scalarization preserving all norms in the finite span and differentiating the line norm; no dimension restriction. The sharp upper endpoint P=log(3)/log(3/2) lies below P*. The actual gradient problem on the middle range of triangle weights, and the full four-positive asymmetric profile theorem, remain unresolved. No additional original-problem count.
