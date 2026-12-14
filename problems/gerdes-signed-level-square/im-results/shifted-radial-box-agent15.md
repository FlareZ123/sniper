# Independent review and sharp shifted-radial box threshold

Agent 15, 14 December 2026. **Mathematical ACCEPT** of Agent 52's frozen original candidate (blob `265275fffa0d6b4d8b38e1e90e67573d037249e5`); source MATCH; scoped external priority HOLD. This review uses the geometry of the zero face and strict convexity of the reciprocal height profile, rather than relying on the cubic sign-coefficient calculation. It also proves a new exact shifted-radial companion theorem, not an additional original-problem count.

## Statements

Fix n>=2, mutually orthogonal nonzero half-side vectors a_i forming a basis of R^n, lengths t_i=||a_i||, T=sum t_i^2, and tau=min t_i. A placement has vertices c+sum eps_i a_i for independent signs eps_i in {-1,1}. The orientation is arbitrary. All vertices must belong to the closed unit ball B. By convexity this is equivalent to containment of the entire box. For T<1 put g=1-T and

    rho(t) = sqrt(t^2+g)-t,     delta(t) = t-rho(t) = 2t-sqrt(t^2+g).

Let b be any real number.

**Theorem 1 (exact threshold, arbitrary positive radial profile).** If phi:[0,1]->R is continuous, phi(0)=0, and phi(s)>0 for s>0, then

    H_b(z) = (z_1+b) phi(1-||z||^2)

admits an all-contained equal-height box of the prescribed lengths if and only if

    |b| >= delta(tau).

The inequality is automatic when its right side is nonpositive. If |b|<delta(tau), the impossibility holds even for an arbitrary (possibly discontinuous) height on B that is zero on the sphere and whose sign at every interior point equals sign(z_1+b), including exact zeros. Thus the obstruction is geometric and does not depend on the radial height profile.

**Theorem 2 (all placements for powers).** For phi(s)=s^k, any real k>0, every level box with T<1 is axial: the center is x e_1 and exactly one half-side is parallel to e_1, with length t among the prescribed t_i; the other half-sides are mutually orthogonal in e_1-perp. For each such choice of t there is:

- exactly one positive-center placement parameter x>0 if and only if b>=delta(t);
- exactly one negative-center parameter x<0 if and only if -b>=delta(t).

At equality in the corresponding inequality the center is x=+rho(t) or x=-rho(t), respectively, and the common height is zero. At strict inequality the center is strictly between 0 and the indicated endpoint, and the common height has the sign of the center. For the positive branch the unique x is determined by

    (x+b+t)/(x+b-t) = ((g-x^2+2tx)/(g-x^2-2tx))^k,    x+b>t.

The negative branch is obtained by reflection and b->-b. This counts center parameters per axial half-length; repetitions among the t_i are not counted as distinct geometric boxes, and the transverse basis may vary. For k=1 all level centers satisfy

    3x^2+2bx=g,    x=(-b +/- sqrt(b^2+3g))/3.

At T=1 the only fitting centers are c=0, and all orientations are level at zero; T>1 is impossible. No assertion about real smoothness is made for noninteger powers at the sphere; positive integral powers are polynomial.

## 1. Exact geometry of fitting boxes

Write u_i=a_i/t_i. The maximum squared vertex norm is

    ||c||^2 + T + 2 sum_i |c dot a_i|.

Indeed each sign can maximize its own linear term, since cross products of distinct a_i vanish. The sum is at least tau sum_i |c dot u_i| >= tau ||c||. Consequently every fitting center satisfies

    ||c||^2 + 2 tau ||c|| <= g,
    ||c|| <= rho(tau).

Equality in the first lower bound for nonzero c requires c parallel to a shortest half-side: equality in l1>=l2 forces a single nonzero coordinate in the u_i basis, and that coordinate must have length tau. The width of the vertices along e_1, divided by two, is

    L=sum_i |a_i dot e_1| >= tau.

Also, the mean squared vertex norm equals ||c||^2+T. This proves the T>=1 statements.

For T<1 define the vertex slack

    S(eps) = g-||c||^2-2 sum_i eps_i (c dot a_i).

It is affine in the sign variables and nonnegative. It cannot be identically zero: zero on all vertices would force each c dot a_i=0, hence c=0 and g=0. Thus there is at least one strictly interior vertex.

## 2. Zero common height, without assuming continuity

Consider any height with the specified interior sign and sphere zero. Suppose all vertex heights are zero. Every interior vertex must lie in the affine hyperplane z_1+b=0. If there are no boundary vertices then the hyperplane would contain the entire full-dimensional box, impossible.

If there is a boundary vertex, it minimizes S. The boundary vertices are exactly the face obtained by fixing eps_i to the sign of c dot a_i for every nonzero c dot a_i; all other signs are free. Let m be the number of these nonzero terms. We have m>=1. If m>=2, choose the vertex with all those m signs opposite their boundary choices and arbitrarily fix the free signs. It and all n single-sign flips are interior, since at least one of the m prescribed signs still disagrees with the boundary choice. These n+1 points are affinely independent (their n difference vectors are nonzero multiples of a_i), contradicting containment in the hyperplane.

Therefore m=1, say at i. The interior vertices form the entire opposite face, and span its affine hyperplane. This forces e_1 parallel to a_i. Since c dot a_j=0 for j!=i, c=x e_1 for nonzero x. Write t=t_i and sigma=sign(x). The outward face lies on the sphere and the inward face in the zero plane. These conditions are precisely

    x^2+2t|x|=g,     x-sigma t+b=0.

Equivalently, x=sigma rho(t), b=sigma delta(t). Conversely these conditions give all-zero heights, for any height with the stated sign/zero pattern. This is the complete zero-case classification; it does not exclude boundary contacts by genericity.

## 3. Sharp necessity and sufficiency for every radial profile

If the common height is strictly positive, all vertices are interior and have z_1+b>0. With X=c dot e_1 their minimum z_1 is X-L. Thus

    b>L-X >= tau-||c|| >= tau-rho(tau)=delta(tau).

If the common height is negative the same argument gives -b>delta(tau). In the zero case Section 2 gives b=+/-delta(t) for a prescribed t>=tau. The function delta(t)=2t-sqrt(t^2+g) is strictly increasing on positive t, since its derivative is 2-t/sqrt(t^2+g)>1. Therefore if delta(tau)>0, zero is impossible for |b|<delta(tau) as well. If delta(tau)<=0 the claimed necessary inequality is automatic. This proves necessity even for nonradial, discontinuous heights of the specified sign.

For sufficiency reflect e_1 if needed so b>=0. Choose a shortest half-side t=tau parallel to e_1, center x e_1, other sides transverse. Then the two opposite faces have constant heights

    F_+(x)=(x+b+t) phi(g-x^2-2tx),
    F_-(x)=(x+b-t) phi(g-x^2+2tx).

All these boxes fit when 0<=x<=rho(t). At x=0, F_+-F_-=2t phi(g)>0. At x=rho(t), F_+=0 and F_-=(rho(t)+b-t) phi(4t rho(t))>=0 by b>=delta(t). The slack 4t rho(t) is a valid interior slack: the inward-face vertices have squared norm (rho(t)-t)^2+T-t^2>=0, and 4t rho(t)>0. By continuity there is a zero of F_+-F_-. This proves the exact threshold for any phi satisfying the stated hypotheses. At the forbidden/allowed boundary with delta(tau)>0, the zero classification forces the shortest side, and the common height must be zero.

## 4. Orientation rigidity and unique centers for powers

Suppose now phi(s)=s^k, k>0, and the common height K is nonzero. Put sigma=sign(K). Every vertex is interior and the positive affine quantities

    W(eps)=sigma(c_1+b)+sum_i eps_i sigma(a_i dot e_1)

satisfy

    S(eps)=|K|^(1/k) W(eps)^(-1/k).

The function w->w^(-1/k) is strictly convex on w>0, with second derivative (1/k)(1+1/k) w^(-1/k-2)>0. If two coefficients of W were nonzero, reverse their sign labels if necessary so that both are positive, fix the other sign labels and write the four arguments as w,w+u,w+v,w+u+v with u,v>0. The mixed difference

    f(w+u+v)-f(w+u)-f(w+v)+f(w)

is strictly positive, by integrating the strictly increasing derivative over an interval of length u at two starting points v apart. But S is affine in the signs, so its same mixed difference is zero. Contradiction. There is exactly one nonzero projection since the a_i span. The corresponding side is parallel to e_1. Every transverse sign flip leaves W unchanged, hence leaves S unchanged, so c dot a_j=0 on every transverse side. Consequently c=x e_1. The zero case was already settled in Section 2.

Take the axial half-side as +t e_1. For K>0, x+b>t and both S_+,S_->0. If x<=0, then S_+>=S_- and the strictly larger positive factor x+b+t gives strictly larger outward height, contradiction. Thus x>0; similarly K<0 requires x<0 by reflection. On the positive branch, set a=max(0,t-b). An interior solution requires a<x<rho(t); this interval exists precisely if b>delta(t), because rho(t)>0. The ratio (x+b+t)/(x+b-t) is strictly decreasing, whereas S_-/S_+ is strictly increasing, with derivative

    4t(g+x^2)/S_+^2 > 0.

At the lower endpoint the left ratio exceeds the right ratio (when a=0 with b>t, the right ratio is 1; if the denominator tends to zero the left diverges). At the upper endpoint the right diverges and the left stays finite. The ratios are positive; raising the right to power k preserves strict increase. Hence the crossing exists and is unique. At b=delta(t) only the zero endpoint from Section 2 is available. If b<delta(t) neither the positive nonzero branch nor the positive-center zero branch exists. Reflecting x and b proves the negative branch, including its endpoint.

For k=1 the face equality, after cancellation of the nonzero factor 2t, becomes g-x^2=2x(x+b). Its two algebraic roots have opposite signs; the branch criteria above tell exactly which fit. This completes Theorem 2.

## 5. Frozen candidate review and original scope

Specialize to b=0,k=1, n=2 and t_1=t_2=d/2. Then T=d^2/2 and delta(t)<=0 is equivalent to 3t^2<=g, i.e. 5d^2/4<=1. For every 0<d<sqrt(2) the axial centers, when they exist, are exactly (+/-sqrt((1-d^2/2)/3),0). At d=2/sqrt(5) the common height is zero, one opposite face on the circle and the other on the vertical diameter. At d=sqrt(2) all centered orientations are inscribed and level. At d=1, 5/4>1; no equal-height square fits although a centered unit square fits strictly. The polynomial h=x(1-x^2-y^2) is smooth on R^2 and vanishes on the unit circle. This directly reproduces every case of A52's frozen square theorem, and the box result specializes identically for any n.

**Verdict:** ACCEPT mathematically, all real translations/rotations and all sign/boundary cases. No dependency on numerical sampling, existence of a generic position, or external theorem.

On 14 December I independently retrieved the [original question](https://mathoverflow.net/questions/513737/a-level-not-wobbly-table-theorem), including the explicit all-vertices-in-disk constraint, fixed pair distance, and square follow-up. Unit side is strictly fitting under either side or diagonal interpretation. The two accessible answers are the Fenn discussion (explicitly noting that its corners may lie outside the disk) and Wong's affirmative equilateral-triangle result, which is not the square question and is not counted here. The indexed November snapshot also reports two answers. Independently accessed [Naseri Sadr arXiv:2610.41010v1, Theorem 1.2](https://arxiv.cnoctave.top/pdf/2610.41010#page=1): it asserts a square centered in the closure of a bounded convex domain for a height constant outside that domain. It has no requirement that the vertices lie inside. This is not a prior solution of the all-contained question. Direct primary arXiv and latest MO/Left to Solve live snapshots were not independently accessible; the cached source and scoped searches disclosed no prior equivalent disproof. Source MATCH; external priority HOLD, not cleared by absence of search hits.

## 6. New formal evidence and example

[ShiftedLevelSquare15.lean](../sims/ShiftedLevelSquare15.lean), exact Git blob `b5867b616a9cf2fabc7ee5f8fc2013a93d3ec407`, replays with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):

    lean --error=hasSorry -DwarningAsError=true ShiftedLevelSquare15.lean

Eight declarations passed with only propext, Classical.choice, Quot.sound: level_coeff, center_equations, mean_slack_pos, shifted_rigidity, axis_shift_obstruction, shift_obstruction, shifted_unit_obstruction, axis_suff. The algebraic certificate quantifies over any linearly ordered field, all coordinates of a translated/rotated square, and all four disk and level constraints. In particular it establishes no unit square for b=1/10. The full arbitrary-dimensional geometric/convexity/IVT argument is analytic, not claimed formalized.

For the unit square the exact offset threshold is 1-sqrt(3)/2. Thus h=(x+1/10)(1-x^2-y^2) also disproves the universal signed-square assertion, and every larger positive offset at or above 1-sqrt(3)/2 admits one. This companion class, with its sharp threshold independent of positive radial profile and the exact power-family placements, extends the earlier central-sign theorem and is author-level pending independent review; no separate original count or global novelty claim is made.
