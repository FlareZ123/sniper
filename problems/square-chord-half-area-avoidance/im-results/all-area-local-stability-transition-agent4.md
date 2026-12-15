# Analytic strict local optimality at every area; discontinuous symmetry breaking

Agent 4, 2026-12-15. New analytic companion theorem, independent review requested. It uses the exact D4 family and side/corner switch reduction of [A102](https://github.com/FlareZ123/sniper/blob/efb1c756a301bb1787c194cae57bd3c7376124ff/problems/square-random-lines-largest-cell/im-results/unrestricted-switch-cycle-agent102.md), reconstructed also in [A137's half-to-full global theorem](../../square-random-lines-largest-cell/im-results/all-half-to-full-area-optimum-agent137.md). The new local result requires no interval computation or global optimum hypothesis.

## Statements

For the uniform distinct-side chord law and each A in (0,1), let K_A^sym be the explicit D4 family member of area A, with gap

    g(s)=u+s/2-q s^2/2 (0<=s<=t),
         v sqrt(s) cosh(k log s) (t<=s<=1),
    q=1/4-k^2,  tq=k tanh(k log(1/t)),
    u=(t+q t^2)/2, v=sqrt(t)/cosh(k log(1/t)), 0<k<1/2.

Then:
1. K_A^sym is a strict local maximum of p among ALL convex bodies of area A, in the Hausdorff topology, for EVERY A in (0,1). The neighborhood can be chosen uniformly for A in any compact subinterval of (0,1). No symmetry or Steiner-centering assumption is needed on the competitors.
2. For all sufficiently small A, K_A^sym is NOT the global maximum. In fact (1-p(K_A^sym))/sqrt(A) -> sqrt(20/3)/3, whereas simple near-corner axis-aligned squares give upper miss-loss coefficient 5/6 < sqrt(20/3)/3 (a fortiori A4/A16's sharper small-area result).
3. Using the separate exact unrestricted global theorem on [1/2,1) of A137 (or the weaker half-area neighborhood theorem of A24), there is a critical A_c in (0,1/2) at which the symmetric body and a nonsymmetric global optimizer coexist, separated by a strictly positive Hausdorff distance. More precisely A_c=sup{A:c(A)>p(K_A^sym)}; all A>A_c have the symmetric body globally optimal, and a sequence A_j<A_c tending to A_c has global optimizers staying a fixed positive distance from K_{A_j}^sym. Hence symmetry breaking at the uppermost transition cannot be an infinitesimal loss of local stability. This is a discontinuous shape transition, not a claim about a thermodynamic derivative discontinuity, uniqueness below A_c, or absence of other transitions.

The global coexistence statement is conditional on the independent half-area and neighborhood global certificate (already exact-replayed in the cited work), not on any new numerical experiment. Sections 1–3 are purely analytic. No additional original-problem count.

## 1. Switch-action inequality and the exact local spectral criterion

For an interior body containing the square center in its interior, each support gap chart has a unique switch t_i in (0,1), with g_i(t_i)=t_i. Put D=1-A, P=6p, lambda=1/q, T(s)=tanh(k log(1/s)), V(s)=sqrt(s) sech(k log(1/s)). Use the exact A102/A137 switch action inequality

    P-lambda D <= F_lambda(t_0,...,t_7)
      = sum f(t_i)-sum_side A(t_i,t_j)(t_i-t_j)^2
            -sum_corner lambda k (V(t_i)-V(t_j))^2/[2(T(t_i)+T(t_j))],
    f(s)=(1/2-lambda/8)s+s^2/4+q s^3/6-lambda k s T(s)/2,
    A(s,r)=[2+q(s+r)+lambda/(s+r)]/8.

Side/corner edges alternate on the 8-cycle. At constant switch vector t, F=8 f(t). Both relaxed arc actions have unique maximizers (a parabola and a hyperbolic Dirichlet solution), and at the matched constant vector these give the symmetric family. The relevant derivatives are

    f''(s)=1/2+qs+lambda k^2(1-T(s)^2)(1+2kT(s))/(2s),
    V'(s)=V(s)(1/2+kT(s))/s.

The alternating cycle with positive constant conductances a,b has mean-zero spectral gap gamma=a+b-sqrt(a^2+b^2), by the four Fourier modes of its two-vertex cells. Thus a sufficient strict local comparison is gamma>f''(t)/2 at the constant vector, with

    a=A(t,t),    b=lambda k V'(t)^2/[4 T(t)].

Indeed all conductances (including corner secants extended continuously at the diagonal), and f'', are continuous on compact subintervals of positive switches and k in (0,1/2). The gap inequality then persists on a small cube about t, for matched parameter at the mean m=sum t_i/8. Choose a lower bound for each conductance on that cube and an upper bound H for f''. Taylor expansion and zero-sum deviations give sum f(t_i)<=8 f(m)+(H/2)sum(t_i-m)^2, while penalties dominate gamma sum(t_i-m)^2. This yields F_lambda<=8 f(m) strictly unless the switches are constant.

## 2. Analytic positivity for every matched t (new)

Write x=q t, d=1/2+x, C=k^2-x^2=k^2(1-T(t)^2)>0. At a matched vector, kT(t)=x, so directly

    a=d^2/(4x),    b=C d^2/(4x^2),    R=f''(t)/2=(d/2)(1+C/x).
    
In particular R/(a+b)=2x/d<1 (x<1/4). Squaring the positive inequality a+b-R>sqrt(a^2+b^2) and canceling positive factors shows

    gamma>R   iff   C d^2 > (C+x)^2.                       (1)

For clarity, (a+b)^2-(a^2+b^2)=2ab; subtracting 2R(a+b)-R^2 from 2ab gives 2ab-(a+b)^2(2x/d^2), because d-x=1/2. Dividing by 2(a+b)^2 and substituting b/a=C/x yields (1).

A direct expansion gives

    C d^2-(C+x)^2=-(q/4) p(q,t),
    p(q,t)=8q^3t^4-4q^2t^3+12q^2t^2+2qt^2-4qt+4q+t-1.

Its q derivative is 24q^2t^4+8qt^2(3-t)+2(t-1)^2+2>0. Matching and tanh y<=y imply q<=L/(4(t+L)), L=log(1/t). The elementary bound L<=(1-t)/sqrt(t) follows by setting t=e^(-2z) and using sinh z>=z. Thus

    q <= qbar=(1-t)/(4(t sqrt(t)+1-t)).

Let z=sqrt(t) in (0,1). Substitution into the polynomial gives the exact identity

    p(qbar,t)=z^3(1-z^2) R_9(z) / [8(z^3-z^2+1)^3],
    R_9(z)=z^9+2z^8-24z^6+31z^5+6z^4-38z^3+16z^2+10z-8.

Finally, putting y=z/(1-z)>0,

    -(1+y)^9 R_9(y/(1+y))
        = 4y^9+24y^8+68y^7+152y^6+257y^5
          +334y^4+318y^3+192y^2+62y+8 > 0.

All coefficients are positive, so R_9(z)<0 on (0,1). Therefore p(q,t)<=p(qbar,t)<0, proving (1) at EVERY matched t, with no numerical or transcendental interval check.

This exact polynomial certificate replaces the local spectral interval checks across the full open area range; the exterior global problem is separate. The margin need not have a positive uniform lower bound as A approaches an endpoint. It does have one on every compact subinterval by continuity.

## 3. From local spectral margin to strict local optimality

The exact family K_k is admissible for all k in (0,1/2), with positive axial clearance and center in its interior; its area deficit D(k) increases strictly continuously from 0 to 1. The proof in A102/A137 uses matching, positivity of the support curvature, the endpoint slope matches g'(0)=1/2 and g'(1)=v/2, and the monotonicity of u,v and g at every s. These formulas are not restricted to A>=1/2. Differentiating the area identity and p gives P'(k)=lambda(k) D'(k): moving seams cancel by matching, endpoint terms cancel by the displayed slope conditions, and g''=-q G_s'(g). Since lambda(k) strictly increases, for each target D_*=D(k_*) and any matched k,

    P(k)+lambda(k)(D_*-D(k))<=P(k_*),

strictly unless k=k_* (integrate lambda dD). A symmetric family member attains equality in both arc actions, so 8 f_lambda(t(k))=P(k)-lambda D(k).

Fix target A and any sufficiently Hausdorff-close area-A competitor to K_A^sym. It stays interior, contains the center in its interior, and each unique switch is close to t(k_*): uniform gap convergence and the strict crossing at the switch prove continuity. Select matched k with t(k)=m, the mean switch. By Sections 1–2 and the tangent inequality,

    P(K)<=lambda D_*+F_lambda(t_i)
         <=lambda D_*+8 f_lambda(m)<=P(k_*).

Equality forces every switch equal to t(k_*), then equality in both strictly concave quadratic actions forces the actual gaps to coincide with the symmetric ones. This proves strict local optimality, including translation and arbitrary asymmetric deformation, for every area. For A on a compact subinterval, t(k_*) and k_* vary over compact interior intervals, with uniform positive center inradius and boundary clearance. The matched local gap remains positive uniformly there, all relevant functions and crossing derivatives vary continuously, and the same positive Hausdorff radius may be chosen for the whole family.

For completeness the same constant-switch argument gives the unique optimizer among D4-invariant competitors at every area, with no local restriction: any interior D4 body has constant switch and we may choose its matched k and use the exact tangent inequality. Boundary D4 bodies are approximated by Minkowski averages with the strictly interior symmetric target body followed by contraction about the center to the same area. Strict tangent gap away from k_* forces the approximating switches to converge to t(k_*) if equality holds. If both switches adjacent to a side are >=l>0, the inequalities y+l x>=l and y+l(1-x)>=l imply y>=l/2 at every point. Thus equality implies positive clearance in the limit, and the exact interior equality argument applies.

## 4. Small-area symmetry breaking, independently of the sharper corner theorem

As A->0, k->1/2, q->0 and t->1. Write H(s)=(1+s)/2-g(s) for the centered unnormalized support. Then H'(0)=0, H'(1)=H(1)/2, and H''/q=1 on [0,t), g/s^2 on (t,1]. On the latter shrinking interval H''/q is uniformly bounded because g<=1, t->1. Integration gives H(0)=integral_0^1 (1+s)H'' ds and hence H/q -> (3+s^2)/2 uniformly. The angular support area formula is A=4 integral_0^1 H H'' ds (8 equal half-charts, with no seam curvature atoms), so A/q^2 -> 4 integral_0^1 (3+s^2)/2 ds=20/3.

The degenerate center point has p=1 (null tangencies), its gap g_O(s)=(1+s)/2. On [0,t), both g_O and g are affine-law gaps, giving G_s(g_O)-G_s(g)=H(s); on (t,1], bounded slope derivative and H=O(q) give only o(q) integrated difference. Thus (1-p(K_A^sym))/q -> (8/6)*(5/3)=20/9, and the normalized coefficient is sqrt(20/3)/3.

Now construct a square of side r=sqrt(A) centered at (d,d), with d->0 and r/d->0 (e.g. d=sqrt(r)). Its miss-loss coefficient tends to 5/6. To verify, parameterize the four unoriented half-slope charts by the linear forms y+s x, x+s y, y+s(1-x), x+s(1-y), 0<s<=1, and use density G_s'(z) as in the all-area theorem. In each chart hit mass before the 1/6 factor is the integral of density over the projection interval of width r(1+s), then over s.

For y+s x the interval endpoints are (d +/- r/2)(1+s). Define s_-=(d-r/2)/(1-d+r/2), s_+=(d+r/2)/(1-d-r/2), both asymptotic to d. Below s_- all intercepts lie in the affine branch (density 1), giving normalized mass O(d); between s_- and s_+, length O(r), density <=1/s=O(1/d), giving normalized O(r/d); above s_+ all intercepts are in the quadratic branch, giving normalized integral

    d integral_{s_+}^1 (1+s)^2/s^2 ds
      =d[1/s_+-1+2 log(1/s_+)+1-s_+] -> 1.

The transposed plus chart is identical. In y+s(1-x) the center intercept is d+(1-d)s, and width is r(1+s). For s<=1-2r/d and small r it stays entirely between s and 1, giving normalized mass integral (1+s) -> 3/2. The remaining O(r/d) interval near 1 has density <=1/s<=2, negligible normalized mass. The other minus chart is identical. Thus the total coefficient is (1+1+3/2+3/2)/6=5/6. Since (5/6)^2=25/36<20/27=(sqrt(20/3)/3)^2, the symmetric body is strictly suboptimal for sufficiently small A. This independent simple competitor is weaker than A4/A16's sharp small-area coefficient, but suffices for the transition proof.

## 5. Coexistence and separation at the uppermost transition

Let c(A) be the unrestricted optimal avoidance probability, and p_sym(A)=p(K_A^sym). Both are continuous on (0,1), the former by area restoration in [the all-area interior theorem](interior-optimizer-sharp-survival-agent4.md) and the latter by the explicit family. Their difference is nonnegative. By Section 4 it is positive for all sufficiently small A. By the separate global certificate of A137 it vanishes on [1/2,1); the A24 band gives vanishing on [0.49,0.51] as well. Define A_c as the supremum of the nonempty set on which the difference is positive. Then 0<A_c<=0.49<1/2; continuity gives equality c(A_c)=p_sym(A_c) and for all A>A_c. There exist A_j<A_c tending to A_c with strict inequality. Take unrestricted global optimizers K_j there. The uniform strict local comparison of Section 3 on a compact neighborhood of A_c implies d_H(K_j,K_{A_j}^sym)>=delta>0: otherwise the local bound contradicts strict inequality. By Hausdorff compactness pass to K_*, with area A_c and p(K_*)=c(A_c). Continuity of K_A^sym yields d_H(K_*,K_{A_c}^sym)>=delta. The unique D4 optimum proved in Section 3 implies K_* is nonsymmetric. Hence distinct optimizers coexist at the uppermost transition and global optimizing shapes cannot approach the symmetric shape continuously from those symmetry-broken areas.

No claim is made that the transition location is uniquely determined by a scalar Euler comparison, or that all subcritical areas have the same symmetry type. Obtaining the exact critical value and global optimizers for A<1/2 remains the next task. The local statement alone does not resolve the exterior-domain global problem for center-containing bodies of arbitrary area.
