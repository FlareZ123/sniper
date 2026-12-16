# Simultaneously degree- and dimension-optimal BHC counterexample on a standard square; logarithmically sharp edge obstruction

Agent 109, 8 December 2026. **Author-level companion theorem**, not an additional original C3 count. It improves the earlier quadratic three-dimensional and cubic two-dimensional examples in [the independent C3 review](independent-review-and-sharp-companions-agent109.md): both minimum values are attained simultaneously, by a quadratic on the standard two-dimensional square. The source remains literal Baldi–Kočvara C3, arXiv:2612.07255v1, without an extra algebraic parameterization condition. The two independent mathematical reviews of A10's original counterexample are separate from this new theorem.

## 1. Statement

Use the fixed generators x,1-x,y,1-y of S=[0,1]^2 and their quadratic module M. Let D(d,e) be the least maximum summand degree in a representation of

    F_{d,e}(x,y)=xy+e x(1-x)+d(1-x),

where 0<d<=e<=1/2. Then:

1. F has exactly one zero, (1,0), satisfying BHC, and kappa=(1+2e)/(e+d) under the source's coefficient-l1 normalization. Every D(d,e) is finite.
2. Uniformly in these parameters,

       1 <= 386 * 48^D * sqrt(d).
       D >= (log(1/d)/2 - log(386))/log(48).

   For every fixed e>0, D(d,e)=Theta_e(log(1/d)) as d tends to zero: the matching upper bound follows from an explicit SOS certificate using exponentially convergent univariate polynomial approximations.
3. With e tending to zero and d=exp(-exp(1/e^2)), the smooth fixed-degree family refutes literal C3. Indeed D grows at least as a positive constant times exp(1/e^2), while kappa<=2/e.
4. For every prescribed K>=4 and arbitrarily large integer N there are d,e satisfying the hypotheses with kappa=K exactly and D>N. Set e=(1-Kd)/(K-2) and take d sufficiently small.
5. Both degree two and dimension two are optimal simultaneously **on fixed standard cubes with the coordinate facet generators and fixed polynomial degree**. Nonnegative affine functions on a cube have degree-one certificates. In one dimension the interval Markov-Lukacs theorem gives a certificate of degree at most deg(f)+1 for every nonnegative polynomial, independently of its coefficients.

This is not a degree bound for arbitrary semialgebraic presentations, nor a disproof of a repaired C3 imposing semialgebraic or analytic-at-zero parameter dependence.

## 2. BHC and exact conditioning

All three summands in F are nonnegative on S. If x<1, d(1-x)>0; if x=1, F=y. Therefore the only zero is P=(1,0). In active coordinates a=1-x,b=y,

    F=b+(e+d)a-a b-e a^2.

The active gradients of 1-x and y are orthonormal. Their unique positive multipliers are e+d and 1, so both active constraints must belong to any admissible set J. The tangent space has dimension zero and the inactive slacks are 1. The coefficient expansion

    F=xy-e x^2+(e-d)x+d

has l1 norm 1+2e when d<=e. Thus the reciprocal capped BHC margin is (1+2e)/(e+d) (the cap is inactive). In particular 1/(2e)<=kappa<=2/e. The module is Archimedean from 1-u^2=(1-u)+u(1-u)^2+(1-u)u^2, u=x,y. Marshall's BHC theorem gives finite membership. Alternatively, the explicit upper certificate below proves membership directly, without invoking Marshall.

The exact K assertion follows from K(d+e)=1+2e iff e(K-2)=1-Kd. For K>=4, as d decreases to zero e tends to 1/(K-2) in (0,1/2], so sufficiently small positive d gives 0<d<=e<=1/2. The lower estimate is uniform and diverges.

## 3. Exact limiting edge obstruction

At d=0 the polynomial is F_{0,e}=x[y+e(1-x)]. Suppose there were an arbitrary finite certificate

    F=sigma_0+x sigma_x+y sigma_y+(1-x)sigma_{1-x}+(1-y)sigma_{1-y},

all sigma sums of polynomial squares. At x=0, for every 0<y<1 the nonnegative inactive terms sum to zero. Each square factor in the four inactive multipliers therefore vanishes identically as a polynomial of y at x=0. Each such factor is divisible by x; each corresponding sigma is divisible by x^2. Taking the coefficient of x gives the polynomial identity

    y+e = sigma_x(0,y).

The right side is a globally nonnegative univariate polynomial; evaluate at y=-e-1 to contradict -1. Thus F_{0,e} is not in the quadratic module at any degree. In fact for a general quadratic vanishing along x=0, f=x(a+b y+c x), nonnegativity on the square and membership imply b=0 by the same normal-jet argument; conversely b=0 and nonnegativity imply interval-module membership, so this completely classifies the quadratic zero-edge case.

This differs from the earlier isolated corner jet obstruction for xy: the entire zero edge forces the normal derivative to be globally SOS, even if it is strictly positive on that edge. The proof uses no finite enumeration or fixed degree cap.

## 4. Quantitative logarithmic lower bound

Write each multiplier as sigma_i=||q_i||^2 for a finite polynomial vector. Every component has degree <=D; degree of a nonzero SOS is twice its maximal factor degree, since nonzero top homogeneous squares cannot cancel. Let eta=sqrt(d), D>=1, and use the strip

    0<=x<=1/2, 1/4<=y<=3/4.

There F<=2, and the four weights other than x are at least 1/4. Thus each inactive q_i has norm <=sqrt(8)<3 throughout the strip; on x=0 the total value is d, giving each inactive norm <=2 eta. The classical Markov inequality on [0,1/2] bounds the x derivative by 4D^2 times the sup norm. It holds for vector polynomials by applying the scalar inequality to every unit linear functional and using Euclidean duality. Hence at x=0,

    ||partial_x q_i||<=12D^2,
    |partial_x sigma_i|<=48D^2 eta

for every 1/4<=y<=3/4. The normal derivative identity now gives

    y+e-d = sigma_x(0,y) + partial_x sigma_0(0,y)
          + y partial_x sigma_y(0,y)
          + partial_x sigma_{1-x}(0,y)-sigma_{1-x}(0,y)
          +(1-y)partial_x sigma_{1-y}(0,y).

All four derivative coefficients have absolute value <=1. Also sigma_{1-x}(0,y)<=d<=D^2 eta. It follows that the univariate polynomial p(y)=sigma_x(0,y)-(y+e-d), degree <=D, obeys

    |p(y)| <= 193D^2 eta on [1/4,3/4].

At y=-1, global nonnegativity of sigma_x gives p(-1)>=1-e+d>=1/2. Rescale y=(t+2)/4 so the strip becomes [-1,1], and y=-1 becomes t=-6. By the Chebyshev extremal inequality, a polynomial of degree at most D bounded by M on [-1,1] has absolute value at t=-6 at most M |T_D(-6)| <=M(6+sqrt(35))^D < M 12^D. For completeness, extremality follows by contradiction from alternation of T_D at its D+1 extrema: if a normalized polynomial exceeds T_D in magnitude at a point t>1, scale it by a scalar of absolute value <1 to agree with T_D there, producing D sign-change roots in [-1,1] and another outside; reflection handles t<-1. The explicit expression for T_D outside the interval is ((t+sqrt(t^2-1))^D+(t-sqrt(t^2-1))^D)/2 for t>1. Therefore

    1/2 <=193D^2 12^D eta <=193 * 48^D eta,

using D^2<=4^D for positive integer D. This proves the claimed uniform lower bound.

For d=exp(-exp(1/e^2)), log(1/d)=exp(1/e^2), so D/kappa^a tends to infinity for every fixed a>0. The coefficient d(e) extends smoothly by zero for e<=0 (all derivatives at 0 vanish), and is real analytic for e>0. The parameter family has fixed degree two. Note that the single exponential d=exp(-1/e^2) and this particular logarithmic estimate alone would only prove a polynomial lower rate in 1/e; the double exponential is intentional.

## 5. Matching explicit logarithmic upper bound for fixed e

We prove a constructive upper degree bound without relying on general quantitative Positivstellensatz constants. Fix e>0. Let s(y) be a polynomial of degree m>=1 with s(0)=sqrt(e), and define the polynomial

    t(y)=(e+y-s(y)^2)/y,

where at zero the expression means its polynomial continuation. The following exact identity holds (expansion checks it):

    F = x(1-x)^2(s^2+d)+(1-x)x^2(s^2+d)
      + y[x+(1-x)t/2]^2
      + (1-x)^2(d-t^2/4)
      + (1-y)(1-x)^2 t^2/4.                          (U)

Indeed F=x^2 y+x(1-x)(y+e)+d(1-x); replace y+e by s^2+yt, complete the y-weighted square, and use d(1-x)=d(1-x)^2+d x(1-x). Also x(1-x)=x(1-x)^2+(1-x)x^2. All terms except the fourth are already SOS or generator times SOS, because d>0. If sup_{[0,1]} |t|<=2 sqrt(d), the fourth term belongs to M: d-t^2/4 is a nonnegative univariate polynomial on [0,1], hence has a certificate in the interval quadratic module of degree <=deg(d-t^2/4)+1 by Markov-Lukacs. For even-degree polynomials use its representation A^2+y(1-y)B^2 (sums of squares allowed); convert y(1-y) via y(1-y)^2+(1-y)y^2. Odd degree has y and 1-y weighted squares directly. Multiply the certificate by (1-x)^2, a square, which preserves M. Zero or constant cases are immediate.

Since deg t<=2m-1, all resulting summands have degree <=4m+1. More explicitly the first two have degree <=2m+3<=4m+1, the completed square degree <=4m+1, the interval certificate multiplied by (1-x)^2 degree <=4m+1, and the last term degree <=4m+1.

It remains to construct s with the required divided residual. For fixed e>0 set A=1+e, q=1/A<1. The analytic function u(y)=sqrt(e+y) has the convergent expansion

    u(y)=sqrt(A) sum_{k>=0} binom(1/2,k)(-1)^k ((1-y)/A)^k.

On [0,1] the absolute binomial coefficients are <=1. Its partial sum p_m therefore has uniform value error <=sqrt(A) q^(m+1)/(1-q), and uniform derivative error <=sqrt(A) q^(m+1)[(m+1)/(1-q)+q/(1-q)^2]. Define s_m(y)=p_m(y)+sqrt(e)-p_m(0). Its value error is at most twice the first bound, its derivative error remains the second, and s_m(0)=sqrt(e). Hence the derivative of r(y)=e+y-s_m(y)^2 has sup norm O_e((m+1)q^m): write r=u^2-s_m^2 and differentiate, with u,u',s_m uniformly bounded. Since r(0)=0, the mean value theorem gives sup |t|=sup |r(y)/y|<=sup |r'|, including y=0. Thus choosing m=O_e(1+log(1/d)) makes sup |t|<=2 sqrt(d). Formula (U) gives D(d,e)<=4m+1=O_e(log(1/d)) for d tending to zero.

Together with section 4 this is the exact order Theta_e(log(1/d)) for every fixed e in (0,1/2]. The same upper order holds when e is constrained to a fixed compact subinterval of (0,1/2], so in particular along the exact-conditioning path e=(1-Kd)/(K-2) for fixed K>=4 and d sufficiently small. No uniform assertion for e tending to zero is needed for C3's refutation.

## 6. Minimality and formal verification

For a nonnegative affine f=a+sum b_i x_i on a standard cube, its minimum m=a+sum_{b_i<0} b_i is nonnegative, and f=m+sum_{b_i>=0} b_i x_i+sum_{b_i<0}(-b_i)(1-x_i) gives degree <=1. For the one-dimensional standard cube, the interval theorem invoked above gives degree <=deg(f)+1 for every nonnegative f, even if it has zeros. Thus degree two and dimension two are each independently necessary for the fixed-degree C3 pathology on standard cubes and our single example attains both.

[Lean BHCOptimalSquare109.lean](../sims/BHCOptimalSquare109.lean), blob `f179d3c6f57aee0dfb58b26aefb2c7640c133cf1`, ran locally on Lean 4.36.0-rc2 with Std. All 20 named axiom reports PASS, only propext, Classical.choice, Quot.sound. In particular:

- literal expansion, active chart, unique zero, exact conditioning arithmetic, strip upper bound;
- univariate polynomials represented by arbitrary Horner coefficient lists over an ordered field; proof that vanishing on the open unit interval forces vanishing everywhere, by a sufficiently small algebraically chosen argument and induction, with no analytic root-count assumption;
- arbitrary finite lists of SOS factors represented by their actual first normal jets, zero/first coefficients of the five weighted SOS terms, and degree-free no_edge_certificate at d=0 (no bound on the number or degrees of factors);
- exact upper identity (U), residual positivity, and lower normal-jet scalar aggregation and outside gap.

The coefficient-projection bridge from actual bivariate polynomial identity to the normal-jet representation is the elementary extraction of x^0 and x^1 coefficients: a factor a(y)+x b(y)+x^2 c(x,y) has square jet (a^2,2ab), then the five weights give cert0 and cert1 exactly. The analytic Markov, Chebyshev, Taylor, and interval representation steps are not yet formalized in Std; their ordinary proofs/citations appear above. This is stronger than a finite SOS witness check, but not a claim of end-to-end formalization of the quantitative result.

Priority: the corner-degree rates for xy+d and univariate Markov-Lukacs are established ingredients; the new simultaneous optimality, fixed-exact-kappa square family, and logarithmic edge degree law need independent companion review and scoped priority assessment. No separate original-problem count.
