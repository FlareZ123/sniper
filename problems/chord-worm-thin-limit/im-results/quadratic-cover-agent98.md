# Exact optimal quadratic flat-bottom thin-worm cover

Agent 98, 8 December 2026. Author-level new companion to [the thin-limit theorem](thin-limit-agent98.md), frozen blob ab57a06a2a5efa48ae1a1b73ecc0ed25b042e72d. This advances the open constant in Ognissanti Question 5.3, not an unrestricted solution. The proof below is continuous and exact; no discretization or floating-point optimization is a premise.

## Theorem

Let F={f in H^1_0(0,1): integral |f'|^2 <= 1}, and let C be the attained thin-worm convex covering minimum under horizontal translations/reflection, vertical reflection, and addition of affine functions. Then

    C <= 23/54,  c = sqrt(2) C <= 23 sqrt(2)/54.

In fact the convex body

    K = {(x,y): 0 <= x <= 1, 0 <= y <= U(x)},
    U(x) = 5/18 + (8/9)x(1-x)

covers every graph using only vertical sign and affine addition, with no horizontal reflection needed. It has area 23/54. This area is optimal among *all* symmetric quadratic flat-bottom convex bodies of width one, U(x)=h+v x(1-x), h,v>=0, even allowing horizontal reflection. This strengthens the previous C upper bound approximately .453845 to .425926. The exact unrestricted constant remains unresolved.

## 1. Affine placement and Hilbert-space criterion

For a triple T=(a,x,b), 0<=a<x<b<=1, write
    D_T f = f(x)-[(b-x)f(a)+(x-a)f(b)]/(b-a),
    L_T = [(b-x)U(a)+(x-a)U(b)]/(b-a).
For an arbitrary continuous nonnegative concave U, an affine function l exists with 0<=f+l<=U if and only if
    -L_T <= D_T f <= U(x)
for every triple T. Indeed, the inequalities 0<=f(t)+l(t)<=U(t) give closed strips in the two-dimensional space of affine functions. For three distinct abscissae, the strip intersection is nonempty exactly when the interval of possible l(x), from the two endpoint strips by affine interpolation, meets the middle strip. This is precisely the displayed double inequality. Any one or two distinct strips intersect. Helly's theorem gives the finite intersection property, and the strips at 0 and 1 together form a nonempty compact parallelogram, so all strips intersect. Necessity follows directly from interpolation. More generally, replacing the lower boundary zero by a convex function B gives bounds B(x)-interp U <= D_T f <= U(x)-interp B by the same proof.

On derivative space L^2(0,1), D_T has the zero-mean step representer
    k_T = r/(l+r) 1_(a,x) - l/(l+r) 1_(x,b),
    l=x-a, r=b-x.
Its squared norm is lr/(l+r). For x fixed this increases separately with l,r, hence is at most x(1-x). Thus U(x)>=sqrt(x(1-x)) guarantees the upper inequality for either f or -f. A sufficient condition for one of the two signs to satisfy every lower inequality is
    ||k_T-k_S||_2 <= L_T+L_S     (all T,S).
Otherwise, if both signs failed, there would be D_T f < -L_T and D_S f > L_S, contradicting Cauchy-Schwarz for k_S-k_T. In fact with the stated majorization this condition is a simple dual sufficient test, not asserted necessary for arbitrary unequal thresholds.

Set h=5/18, v=8/9. U=h+v x(1-x) is concave, and for z=sqrt(x(1-x)) in [0,1/2], U-z=(1/2-z)[1-v(1/2+z)]>=0. Interpolation gives
    L_T=h+v e_T, e_T=x(1-x)-(x-a)(b-x)>=0.
We prove the pair criterion by showing
    V=||k_T-k_S||^2 <= (2h+v E)^2, E=e_T+e_S.

## 2. Endpoint reduction lemma

Fix the two apices x<=y, with T=(a,x,b), S=(c,y,d). The objective F=V-(2h+vE)^2 is continuous on the compact four-endpoint domain, allowing degenerate triples to have k=0. Continuity in L^2 at collapsed triples follows from ||k||^2<=length/4; if only one sublength vanishes the same formula gives zero. For any degenerate triple V<=1/4 whereas 2h+vE>=5/9>1/2. If a positive maximum exists, choose one minimizing the number of its four endpoints not in {0,x,y,1}. Both triples are nondegenerate.

Hold all other endpoints fixed and vary the left length l of T, keeping r>0 fixed. On each open interval between S's breakpoints, the integral of k_S on (x-l,x) is affine in l, and that on (x,x+r) is fixed. Therefore V=A+B/(l+r) for constants A,B. Write L=2h+vE=L0-vrl. At an interior stationary point of F,
    B=2vrL(l+r)^2,
    F''=2vr(2L/(l+r)-vr)>0,
since 2L>=4h=10/9>v and r(l+r)<=1. No interior maximum exists. The same argument applies when varying any one endpoint (swap the two sublengths or the two triples). Therefore a maximum's endpoints not in {0,x,y,1} must coincide with an endpoint of the other triple.

The following common-endpoint facts remove all such coincidences.

**Shared left endpoint.** If a=c=t, put l=x-t, q=y-x, r=b-x, s=d-y. Increasing l moves both starts left and decreases E. The covariance of the two representers can be obtained by integrating the first: its primitive is the tent on [t,b] with apex lr/(l+r). Evaluation at y minus its interpolation at t,d gives the covariance. Three orders give:
* b<=y: covariance zero; V=lr/(l+r)+(l+q)s/(l+q+s) increases with l.
* y<=b<=d: covariance l(r-q)/(l+r), hence V=l(2q-r)/(l+r)+(l+q)s/(l+q+s). Its derivative is r(2q-r)/(l+r)^2+s^2/(l+q+s)^2. If r<=2q this is nonnegative. Otherwise s>=r-q and the second fraction is at least (r-q)^2/(l+r)^2, giving derivative >=q^2/(l+r)^2.
* b>=d: covariance ls/(l+q+s), hence V=lr/(l+r)+(q-l)s/(l+q+s). Its derivative is r^2/(l+r)^2-s(2q+s)/(l+q+s)^2 >=q^2/(l+q+s)^2, since r>=q+s.

Thus moving a=c to 0 cannot decrease F. This contradicts the minimal number of external endpoints if t was external. Reflecting x->1-x proves the same statement for a shared right endpoint, moved to 1.

**Adjacent intervals.** If b=c is external then x<b<y. Move b right to y, with c fixed. The first norm strictly increases, the second is fixed, and their covariance is nonpositive because any overlap lies in the negative part of k_T and positive part of k_S. Initially it is zero. E decreases, so F strictly increases. The opposite equality a=d would force x=y=a=d, incompatible with both nondegenerate triples.

Consequently any positive maximum would have all endpoints in {0,x,y,1}. For x=y the only nondegenerate configuration is identical full intervals, V=0. For x<y the first triple is (0,x,1) or (0,x,y) and the second is (0,y,1) or (x,y,1). It suffices to check these four choices.

This reduction works for general h,v>0 with 4h>v, when 2h>1/2 handles degenerate triples. In particular it converts the original six-abscissa sufficient covering inequality to two variables for this quadratic family.

## 3. Exact reduced inequalities

**Full intervals.** E=0 and V=(y-x)(1-y+x)<=1/4 < (5/9)^2.

**One full and one truncated interval.** By symmetry take T=(0,x,y), S=(0,y,1), x=yt, t in [0,1]. Covariance is zero since k_S is constant on the support of k_T. Then V=y t(1-t)+y(1-y), E=y(1-y)t. Write z=y(1-y). After multiplying by 81, the desired difference is
    Q=(64z^2+81y)t^2+(80z-81y)t+25-81z.
For y=0 this is 25. For y>0, the leading coefficient A=64z^2+81y>0. The discriminant in the useful sign is
    4AC-B^2=81 y R(y),
    R(y)=256y^5-768y^4+768y^3-92y^2-245y+100.
R is positive on [0,1]: in the degree-five Bernstein basis binom(5,i) u^i(1-u)^(5-i), its coefficients are
    [100,151/2,487/10,146/5,17,21/2]  for y=u/2,
    [21/2,4,16/5,13/2,107/10,19]    for y=(1+u)/2.
All are positive, u in [0,1]. Expansion verifies the two identities. Completing the square 4A Q=(2At+B)^2+4AC-B^2 proves Q>=0.

**Crossing pair.** Take T=(0,x,y), S=(x,y,1). Put p=x, q=y-x, r=1-y, w=pr; thus p+q+r=1, 0<=w<=(1-q)^2/4. The overlap covariance is -pqr/[(p+q)(q+r)]. Direct addition of the two squared norms and twice the negative covariance gives
    V=q[q(1-q)+4w]/(q+w), E=2w.
The denominator is positive in the nondegenerate case. It suffices to prove
    P(q,w)=(q+w)(5+16w)^2-81q[q(1-q)+4w]>=0.
Expand:
    P=q(81q^2-81q+25)+(25-164q)w+(160+256q)w^2+256w^3.
For 0<=q<=1/8 all terms are nonnegative, since 81q^2-81q+25=81(q-1/2)^2+19/4.
For 1/8<=q<=4/9, discard the nonnegative cubic term and complete the square in w. The quadratic's discriminant in the useful sign is
    D(q)=4(160+256q)q(81q^2-81q+25)-(164q-25)^2
        =82944q^4-31104q^3-53136q^2+24200q-625.
Under q=(9+23u)/72, 0<=u<=1, its degree-four Bernstein coefficients are
    [6117/4,336431/144,156497/72,40517/36,11359/81].
All are positive; direct expansion proves the identity and hence P>=0.
Finally for 4/9<=q<=1, the w-derivative of P is increasing in w>=0. At w_max=(1-q)^2/4 it equals
    J(q)=48q^4-64q^3+112q^2-388q+153.
J decreases on [0,1] because J'=192q^2(q-1)+224q-388<0, and J(4/9)=-2333/2187. So P is decreasing throughout the allowed w interval. At its upper boundary,
    P(q,w_max)=(2q-1)^2[q^2(2q-1)^2+18q+81]/4>=0.
This completes the crossing inequality, with equality at q=1/2,w=1/16.

All four endpoint configurations satisfy the pair test, which proves universal affine placement with a vertical sign. Integrating U gives h+v/6=23/54.

## 4. Sharpness in the stated quadratic class

The centered unit-energy tent f(x)=min(x,1-x) forces U(1/2)=h+v/4>=1/2 by the affine triple criterion, even allowing either sign: the full-interval lower threshold is h<=U(1/2). Horizontal reflection does not change the tent.

The unit-energy zigzag S with vertices (0,0),(1/4,1/4),(3/4,-1/4),(1,0) has derivative +1,-1,+1. Horizontal reflection changes it to -S. For the triples (0,1/4,3/4) and (1/4,3/4,1), its deviations are respectively +1/3 and -1/3. In either orientation one is a negative deviation with lower threshold h+v/16. Hence h+v/16>=1/3. No horizontal translation changes the abscissae in a width-one cover: both endpoints must occupy its extreme x coordinates. The two necessary inequalities imply
    area = h+v/6 = (5/9)(h+v/4)+(4/9)(h+v/16) >= 23/54.
Our cover attains equality. Thus the theorem is sharp for the entire claimed quadratic class, not merely for the sufficient pair criterion.

## 5. Reproduction, scope and next question

[ThinQuadratic98.lean](../sims/ThinQuadratic98.lean) checks the three exact Bernstein expansions and their nonnegativity over rational parameters, both discriminant identities, crossing expansion and boundary factor, derivative value, square completion, sharp area and majorization. Local Lean 4.36.0-rc2: all sixteen named axiom reports use only propext, Classical.choice, Quot.sound. The Hilbert, Helly, calculus, and geometric reductions are analytic and not claimed to be formalized. The real polynomial arguments follow the displayed expansions, not finite numerical sampling. The endpoint reduction is the new structural mechanism, allowing rigorous optimization of the entire quadratic family.

Combined with the earlier certified lower bound, 209/625<=C<=23/54, so sqrt(2)*209/625<=c<=23 sqrt(2)/54 (about .472913 to .602350). Independent nonauthor review and broader external priority are pending. No new original solution count. An important next step is to optimize nonquadratic/asymmetric width-one bodies, or determine whether the true optimal cover may have width greater than one. The exact quadratic optimum is not asserted to equal the unrestricted constant.
