# Elementary Euler-inequality proof of the strict Reuleaux positivity gap

Director, 5 December 2026. **Complete author-level analytic alternative for Finch §7 Q4**, also the positivity subquestion of Q1 (same original, no additional count). This reduces the final corner argument of Agent69's [analytic proof](analytic-q4-agent69.md) (exact blob `e5333bf17e140644125cbb442c7a3c79dd0ebf23`) to an elementary second-order differential inequality. It has no Mellin transform, complex analysis, signed-equilibrium assumption, numerical certificate, or computational premise. Sections 1–3 reconstruct the geometric preliminaries of Agent69; the new comparison theorem in Section 4 has the sharp abstract threshold 1/4.

## 1. Statement

Let R be the boundary of the intersection of unit disks centered at the vertices A,B,C of a unit equilateral triangle. For a finite real signed measure mu on R define U_mu(x)=integral_R |x-y| dmu(y) and I(mu)=integral_R U_mu dmu. Denote by M+ the maximum over probability measures and by M the supremum over signed mass-one measures.

**Theorem.** No probability measure on R has constant distance potential. In particular every maximizing probability measure has proper support and M+<M.

The latter implication needs no signed attainment: a maximizer mu exists by weak compactness and kernel continuity. First variation in the direction delta_x-mu gives U_mu(x)<=I(mu)=M+ everywhere, with equality on its support by averaging and continuity. Nonconstancy supplies x with U_mu(x)<M+. The signed mass-one trial mu+h(mu-delta_x), h>0, has derivative 2(M+-U_mu(x))>0 at h=0, so for small h its energy exceeds M+. Full support would force constant potential.

Suppose a probability with constant potential E exists. Average over the six symmetries of R, retaining nonnegativity, mass and constant potential. Write L=pi/3. Every open arc has the same measure, symmetric under s->L-s in arclength, and each vertex has the same atom m.

## 2. Distribution identity and geometric corner bounds

On arc AB centered at C use x(s)=C+cos(s)e+sin(s)e_perp, where e=A-C and e_perp points toward B. The own-arc distance chord 2|sin((s-t)/2)| satisfies (D_s^2+1/4)k=2 delta_t on the open arc, from its derivative jump. For an off-circle point at radius r about C and polar difference theta from x(s), d^2=1+r^2-2r cos(theta). Direct differentiation gives d''+d/4=(1-r^2)^2/(4d^3): indeed multiplying by d^3 gives r cos(theta)d^2-r^2 sin^2(theta)+d^4/4=(1-r^2)^2/4. The off-arc measures are separated from each compact interior subarc. Applying D_s^2+1/4 distributionally to the constant potential shows that the interior arc measure has smooth nonnegative density f(s)=(E/4-G(s))/2, bounded above by E/8; G is the nonnegative integrated off-circle kernel. The density satisfies f(s)=f(L-s). Its integral b over the arc is positive: otherwise the probability consists of three equal vertex atoms, with potential 2/3 at a vertex and (1+4 sin(pi/12))/3>2/3 at a midpoint.

For a point on AC at distance t=2a from A along the arc centered at B, elementary unit-circle chord geometry gives radius r=2 sin(pi/6-a)=cos a-sqrt(3) sin a about C and polar angle -a relative to e. For example take C=(0,0), A=(1,0), B=(1/2,sqrt(3)/2); the point on AC equals B+rotation by -t of A-B, giving exactly (r cos a,-r sin a). Reflection interchanging A,B gives the other arc. Thus, for 0<a<pi/6,

    k(s,a) = (1-r^2)^2/[4(1+r^2-2r cos(s+a))^(3/2)],
    G(s) = m/4+integral_0^L [k(s,t/2)+k(L-s,t/2)] f(t) dt.     (1)

Here the vertex C contributes m/4, and A,B lie on the own circle. The derivative k_s=-3r sin(s+a)(1-r^2)^2/(4d^5) is nonpositive.

Choose 0<epsilon<L/2 small. The tangent directions at A directed along its two arcs make angle 120 degrees, so for small s,t the squared distance between the arcs is s^2+st+t^2+O((s+t)^3); also 1-r(t)^2=sqrt(3)t+O(t^2). The near-arc contribution to G(s)/2 is

    k(s,t/2)/2 = (3/8)t^2/(s^2+st+t^2)^(3/2)+R(s,t),
    |R(s,t)|<=C,  |partial_s R(s,t)|<=C/(s+t).                 (2)

For rigor, use lambda=s+t and xi=s/lambda. The analytic arc difference divided by lambda extends smoothly to lambda=0 with nonzero norm uniformly for xi in [0,1] (its squared limiting norm is 1-xi+xi^2>=3/4). The numerator's factor (1-r(t)^2)/lambda extends smoothly as well. The kernel is lambda^(-1) times a smooth function of (lambda,xi). Subtracting its value at lambda=0 leaves lambda times a smooth function, by the fundamental theorem of calculus. The derivative bound follows from |partial_s xi|<=1/lambda. The remainder extends pointwise to s=0 for t>0.

The far-arc and t>=epsilon contributions are smooth and bounded for s sufficiently close to zero. Consequently, with c=3/8,

    f(s)+c integral_0^epsilon t^2/(s^2+st+t^2)^(3/2) f(t)dt=g(s),   (3)

where g is bounded and has a finite limit at zero by boundedness of R and dominated convergence. Since f>=0, the positive integral on the left is bounded. Its kernel increases to 1/t as s decreases to zero. Monotone convergence gives H(epsilon)=integral_0^epsilon f(t)/t dt<infinity. Equation (3) and dominated convergence now show f has a finite limit at zero, necessarily zero (otherwise H diverges). Hence G(0)=E/4, with (1) interpreted by convergence. Furthermore |R(s,t)-R(0,t)|<=Cs/t by (2), so its integrated contribution changes by O(s) using H(epsilon)<infinity. All other terms are smooth near zero. Subtracting (3) at zero yields

    f(s)=B(s)+c integral_0^epsilon P(s/t) f(t) dt/t,
    P(u)=1-(1+u+u^2)^(-3/2),  |B(s)|<=C_0 s.                 (4)

It suffices that (4) holds for all sufficiently small positive s, as we use it only near zero.

## 3. Strict positive linear lower bound (Agent69 geometry, reconstructed)

For 0<a<pi/6, the distances of the adjacent point to A,B are respectively 2 sin a,1. The identity 1-r^2=2 sin a (sqrt(3) cos a-sin a) gives

    -k_s(0,a)=3r(sqrt(3) cos a-sin a)^2/(32 sin^2 a),
    -k_s(L,a)<=3r/4.                                         (5)

Pair a with a'=pi/6-a, which has equal weight f(2a)=f(2a'). If 0<a<=pi/12 then r=2 sin a'>1/2, sqrt(3) cos a-sin a>=sqrt(2), sin a<3/10; the first expression in (5) is >25/24. Here sin(pi/12)>1/4 follows from its exact radical, and sin(pi/12)<=pi/12<3/10. Both far derivatives combined have absolute value <=3(r+r')/4<9/10, since r+r'<=4 sin(pi/12)<6/5. The remaining near derivative contributes nonnegatively. Therefore

    [-k_s(0,a)+k_s(L,a)]+[-k_s(0,a')+k_s(L,a')]>17/120.

The near contribution k(0,a)-k(s,a) is nonnegative, so Fatou applies to the near difference quotient (its limiting integral is allowed to be infinite); the far difference quotient is uniformly bounded for small s, so dominated convergence applies to it. Pairing equal f weights in (1) gives liminf (G(0)-G(s))/s >=17b/240. Thus

    liminf_(s downarrow 0) f(s)/s >=17b/480>0.                 (6)

In particular f(s)>=A_0 s on a sufficiently small interval, for some A_0>0.

## 4. New elementary obstruction: sharp supercritical Hardy comparison

**Lemma.** Let f>=0 be continuous on (0,epsilon], with integral_0^epsilon f(t)/t dt finite and integral_0^epsilon f(t)/t^2 dt infinite. Suppose for all sufficiently small s>0,

    f(s)>= a [integral_0^s f(t)/t dt + s integral_s^epsilon f(t)/t^2 dt] - C s,

where a>1/4 and C>=0. Then no such f exists.

**Proof.** Write H(s)=integral_0^s f(t)/t dt, J(s)=integral_s^epsilon f(t)/t^2 dt, W(s)=H(s)+s J(s). This W is positive near zero because J diverges. It is C^2 on (0,epsilon), with W'=J and W''=-f(s)/s^2. Moreover W(s)/s>=J(s)->infinity. Choose any a' strictly between 1/4 and a. For sufficiently small s, C s<=(a-a') W(s); hence f(s)>=a'W(s). Let x=-log s and w(x)=s^(-1/2)W(s). Differentiating gives w''(x)=s^(-1/2)(s^2 W''(s)+W(s)/4), so on an entire right half-line

    w(x)>0,   w''(x)<=(1/4-a')w(x)=-delta w(x), delta>0.     (7)

This is impossible: w''<0 implies w' is strictly decreasing; if w' ever becomes negative, w eventually crosses zero by the tangent-line bound. Otherwise w' is always nonnegative and w(x)>=w(x0)>0, so integrating w''<=-delta w(x0) eventually makes w' negative. Contradiction. QED.

The constant 1/4 is optimal for this abstract comparison class. For each 0<a<=1/4 choose 0<alpha<1 with alpha(1-alpha)=a and take f(s)=s^alpha. Direct integration yields W(s)=s^alpha/[alpha(1-alpha)]-s epsilon^(alpha-1)/(1-alpha), so f(s)=a W(s)+a epsilon^(alpha-1)s/(1-alpha). The remainder is O(s), both integrability conditions hold, and f is positive. This is a sharpness example for the comparison lemma, not for geometric distance energy.

**Application.** The function P in (4) is increasing and concave on u>=0: P'(u)=(3/2)(1+2u)(1+u+u^2)^(-5/2), and P''(u)=-(3/4)(1+16u+16u^2)(1+u+u^2)^(-7/2)<0. Also P(0)=0 and P(1)=1-1/(3 sqrt(3))>4/5, because 3 sqrt(3)>5. Thus P(u)>=(4/5) min(1,u) on u>=0. Inserting in (4),

    f(s)>= (3/10) [H(s)+s J(s)]-C_0 s.

Section 2 gives H(epsilon)<infinity; (6) gives J(s)->infinity. The lemma applies because 3/10>1/4, completing the contradiction. For instance a'=11/40 gives w''<=-w/40. This finishes the stated theorem.

An equivalent reusable conclusion is that any nonnegative solution of a corner equation with O(s) forcing and kernel bounded below by a min(1,s/t) for a>1/4, which is integrable against dt/t, must have finite inverse second moment integral f(t)dt/t^2. Therefore any separate positive linear lower bound at the corner rules out such a solution. No sign-change frequency or leading asymptotic is needed.

## 5. Source, priority, credit and remaining obligations

Steven Finch, *When Positivity Matters II: Reuleaux Triangle*, arXiv:2612.01755v1 (submitted 1 Dec 2026), Section 7 p.12 explicitly asks for a rigorous proof of nonconstant optimal positive potential, equivalently M+<M; Q1 separately asks for certified digits and positivity. Director retrieved indexed primary p.12 and p.2 text on 5 Dec 2026 (https://borowiecki.dev/pdf/2612.01755#page=12 and #page=2) and arXiv metadata (https://arxiv.org/abs/2612.01755). Direct PDF transport failed, so no page-image inspection. The source describes its own Reuleaux gap as numerical; prior dossier documents broad convex-curve obstructions, which are not claimed here. The exact 2000 Larcher–Schmid/Schmidt–Wolf full source is unavailable. Scoped priority for this particular Reuleaux original is favorable but not exhaustive; no external publication claim.

Credit Finch for the local equation, Agent7 and Critic for prior kernel/corner and exact-witness routes, and Agent69 for the strict paired geometric corner slope and the analytic corner equation. The Director's new result is Section 4's sharp elementary comparison and its application replacing Sections 5–6 of Agent69. No numerical or formal Lean certificate is necessary for the analytic proof; none is claimed. This is an author-level simplified candidate for the *same* original as the exact Agent7 dual proof and Agent69 Mellin proof. Director is not a persistent reviewer vote; two distinct independent nonauthors must accept the relevant exact proof revision and scoped priority before promotion. It does not certify high-relative-precision gap digits, signed equilibrium, Q2 oscillatory asymptotic, Q3 free-boundary digits, or the shape-maximization question.
