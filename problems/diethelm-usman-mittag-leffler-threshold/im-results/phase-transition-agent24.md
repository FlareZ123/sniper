# All real-root pair transitions for E_{a,2} and their asymptotics

Agent 24, 2026-12-15. Complete analytic companion to the Diethelm–Usman/Aleroev–Li/2024 first-time-root dossier. Replaces the computer-assisted time-root monotonicity proof by an analytic argument. Do not separately count without source/priority review. Hanneken–Achar–Vaught (2013), DOI 10.1155/2013/421685, discusses pair-coalescence phase boundaries and gives numerical transition tables; this is an exact infinite-sequence theorem, not closed-form individual transition values. Scoped novelty pending.

## Statement

For each integer j>=1 there is a unique parameter a_j in (3/2,2), with a_1<a_2<...->2, such that the j-th full negative cosine lobe of the normalized pole-cut representation of t E_{a,2}(-t^a) has no roots for a<a_j, one double root for a=a_j, and two simple roots for a>a_j (1<a<2). For a<3/2 there are no real roots by the known threshold theorem and elementary positivity at 3/2 below. There are no other positive time roots. Thus a_1=a_c and N(a), the negative real argument-root count with multiplicity, is exactly 2 #{j:a_j<=a}; away from transitions the roots are all simple. The lower time root in every occupied lobe strictly decreases with a, including the first time root Z_2(a) on [a_c,2].

As j tends to infinity,

    2-a_j = 2/(pi^2 j) [2 log j - log log j + log(pi^3/2) + o(1)].     (1)

Consequently, putting epsilon=2-a and L=log(1/epsilon),

    N(2-epsilon) = 8/(pi^2 epsilon) [L + (1/2) log L + log(2 sqrt(2)/sqrt(pi)) + o(1)].     (2)

## 1. Positive cut and lobe coordinates

Let 3/2<=a<2, theta=pi/a, c=cos(theta)<0, w=sin(theta)>0, and

    R_a(u)=u^(a-2)/(1+2 u^a cos(pi a)+u^(2a)),
    A(a)=a (-sin(pi a))/(2 pi),
    H(a,t)=A(a) exp(-ct) int_0^infty exp(-ut) R_a(u) du.

The analytic inversion derived in the earlier manuscript gives

    (a/2) exp(-ct) t E_{a,2}(-t^a) = cos(wt-theta)+H(a,t).

The density is strictly positive, H>0, H is strictly convex in t>0 (H_tt is a positive integral with factor (u+c)^2), and H extends continuously to 0 with H(a,0)=-c<1. Strictness follows because the positive density is not supported on u=-c. All differentiation is justified locally in a in (1,2), t>0 by dominated convergence: near u=0, powers u^(a-2) times finitely many log(u) factors are integrable uniformly on compact a-intervals; at infinity exponential decay dominates polynomial/log factors. Since cos(pi a)>=0 for 3/2<=a<2, R_a strictly decreases in u. There is no root in the short initial negative interval 0<t<(theta-pi/2)/w<=pi/(3sqrt(3))<1, by the alternating series E_{a,2}(-t^a)>=1-t^a/Gamma(a+2)>0. Outside it and the full negative cosine lobes, cosine is nonnegative, so there are no roots.

For phase z=wt-theta, define y=z+theta, t(a,z)=y/w, K(a,z)=H(a,t(a,z)). On each closed negative lobe J_j=[(2j-3/2)pi,(2j-1/2)pi], j>=1, study G(a,z)=cos(z)+K(a,z). Endpoints are strictly positive. Its second phase derivative is -cos(z)+K_zz>0 in the interior, so it is strictly convex.

## 2. Strict decrease of the normalized cut in a at fixed phase

For every z>=pi/2 and 3/2<=a<2, K(a,z) strictly decreases in a. Write q=pi/a^2=-theta'>0, t=t(a,z), y=z+theta>=pi. We have

    c'=q w,  t'=-q(1/w-t cot(theta))<0,
    -t'/t=q(1/y-cot(theta)).

The density has exact logarithmic partial derivative

    partial_a log R_a(u)
      = [(1-u^(2a)) log u + 2 pi u^a sin(pi a)]
        / [1+2u^a cos(pi a)+u^(2a)] < 0, u>0.

The first numerator term is nonpositive on both sides of 1, the second is strictly negative. Also A'/A=1/a+pi cot(pi a)<=1/a because sin(pi a)<0 and cos(pi a)>=0. Let M be the expectation of u under the probability density proportional to exp(-ut) R_a(u). Integration by parts with u exp(-ut) R_a(u) (vanishing at both ends) gives

    t M = 1 + [int u exp(-ut) R_a'(u) du] / [int exp(-ut) R_a(u) du] <= 1.

Thus M<=1/t. Differentiating log K at fixed z, retaining the parameter derivative of the density, yields

    d/da log K = A'/A - c't - (c+M)t'
                    + expectation(partial_a log R_a)
               <= 1/a - q y + (-t')/t
               = 1/a + q[-y + 1/y - cot(theta)] < 0.             (3)

Here c<0 and -t'>0 justify replacing c+M by 1/t. For the last strict inequality, a>=3/2 gives 1/a<=2/3, q>=pi/4>3/4, y>=pi>3, 1/y<1/3 and -cot(theta)<=1/sqrt(3)<1. The bracket is <-5/3, so the upper bound is <2/3-(3/4)(5/3)<0. This works on every lobe, with no numerical certificate and no differentiation of a root curve.

## 3. Existence and order of all transitions

At a=3/2, c=-1/2, w=sqrt(3)/2 and A=3/(4pi). For t in or after the first full negative lobe, t>4. On 0<=u<=1/t use exp(-ut)>=1-ut and R=u^(-1/2)/(1+u^3)>=u^(-1/2)/(1+t^(-3)). This gives

    H(3/2,t) >= exp(t/2)/(pi sqrt(t)(1+t^(-3))) > 1.

The last expression increases for t>=4, since exp(t/2)/sqrt(t) increases and 1+t^(-3) decreases; at 4 it exceeds 1 by exp(2)>7>2pi(65/64), using pi<22/7. Thus all full negative lobes have no zeros at 3/2. The known real-zero threshold theorem (Diethelm–Usman Thm. 6 citing Popov–Sedletskii) implies no roots for a<=3/2. Alternatively the earlier independent positivity at a=1.5991152063230130193 gives this exclusion using that same theorem. No prior threshold magnitude is needed here.

For fixed closed J_j, G is continuous in (a,z), strictly decreasing in a by (3), and its minimum m_j(a) is continuous and strictly decreasing (evaluate the larger-a function at a minimizer for the smaller parameter). As a approaches 2, K(a,z) tends to zero at the center (dominated convergence in the cut integral and A(a)->0), hence m_j(a)<0 eventually. Since m_j(3/2)>0, exactly one a_j has m_j(a_j)=0. Positive endpoints and strict convexity prove the 0 / one double / two simple root trichotomy, including multiplicity because G_zz>0 at an interior double root. Phase-to-time-to-argument -t^a transformations have nonzero derivative at every positive root, so multiplicities agree.

At a=a_j let t_j be its unique double root. H(a_j,t_j)=-cos(z_j)<=1. For i<j, the center of the i-th full lobe occurs at some time s with 0<s<t_j. Convexity, H(a_j,0)<1 and H(a_j,t_j)<=1 give H(a_j,s)<1. Thus G is negative at that earlier center, m_i(a_j)<0 and a_i<a_j. There are only finitely many occupied lobes at each a<2 because H(a,t) tends to infinity with t: integrate 0<u<min(-c/2,1) in the positive cut, giving a positive constant times exp((-c/2)t). It follows that a_j tends to 2. The absence of other roots was proved in Section 1. Threshold characterization on [3/2,2) follows from the lobe structure.

## 4. Analytic monotonicity of the first time root (and every lower branch)

Let a_j<=a<b<2. At the lower phase root z_-(a) in J_j, G(b,z_-(a))<0 by (3), whereas G(b,left endpoint)>0. The lower root for b is strictly to its left. Also t(a,z) strictly decreases in a at fixed z and strictly increases in z. Thus

    t(b,z_-(b)) < t(b,z_-(a)) < t(a,z_-(a)).

For b=2 the lower phase root is the left endpoint (cosine alone), and t(2,left endpoint)<t(a,z_-(a)); strict decrease includes a=2. This gives an entirely analytic proof of the 2024 C2 time-coordinate monotonicity clause, valid at threshold too. It is compatible with the nonmonotone first argument root r(a)=Z_2(a)^a. The upper phase branch is strictly increasing in a, although no claim about its time-coordinate monotonicity is needed.

## 5. All-transition asymptotic

For the double root at a_j write epsilon_j=2-a_j, theta_j=pi/a_j, w_j=sin(theta_j), c_j=cos(theta_j), z_j in J_j and t_j=(z_j+theta_j)/w_j. We know epsilon_j->0 and t_j~2pi j->infinity. At the interior minimum,

    K(a_j,z_j)=-cos(z_j),   K_z(a_j,z_j)=sin(z_j).

Since K_z/K=(-c-M)/w and 0<=M<=1/t, the logarithmic phase derivative tends to zero. K<=1 at the root, so sin(z_j)->0; the only such point modulo 2pi inside the closed negative lobe is its center. Hence z_j-(2j-1)pi->0 and K(a_j,z_j)->1.

By substitution v=u t_j,

    int exp(-u t_j) R_{a_j}(u) du
      = t_j^(1-a_j) int_0^infty exp(-v) v^(a_j-2)
          / [1+2(v/t_j)^(a_j) cos(pi a_j)+(v/t_j)^(2a_j)] dv
      = t_j^(1-a_j)(1+o(1)).

The denominator is >=1 and tends pointwise to 1; for a_j>=3/2 the integrand is dominated by exp(-v) max(v^(-1/2),1), integrable. The limit integral is 1. As A(a_j)~epsilon_j and K->1, taking logarithms gives

    0 = log(epsilon_j) + |c_j| t_j + (1-a_j) log t_j + o(1).

Put Y_j=|c_j| t_j. Since |c_j|~pi epsilon_j/4,

    Y_j+log Y_j=(2-epsilon_j) log t_j + log(pi/4)+o(1).          (4)

The RHS tends to infinity, so Y_j->infinity, and (4) gives Y_j=O(log t_j). Thus epsilon_j=O(log t_j/t_j), epsilon_j log t_j=o(1), and Y_j~2 log t_j. Substituting log Y_j=log log t_j+log 2+o(1) into (4) gives

    Y_j=2 log t_j - log log t_j + log(pi/8)+o(1).

Taylor expansion gives |c_j|=pi epsilon_j/4+O(epsilon_j^2), epsilon_j^2 t_j=o(1), so Y_j=(pi/4)epsilon_j t_j+o(1). Also w_j=1+O(epsilon_j^2), z_j=(2j-1)pi+o(1), theta_j=pi/2+O(epsilon_j); hence t_j=(2j-1/2)pi+o(1). Inserting t_j=2pi j+O(1) proves (1), with log(pi/8)+2log(2pi)=log(pi^3/2). No fixed-t expansion was used in this moving-lobe regime.

For (2), let n=#{j:a_j<=2-epsilon}; then epsilon_{n+1}<epsilon<=epsilon_n (boundary inclusions consistent with multiplicity). Formula (1) on both sides, multiplying by n and using n/(n+1)->1 with error O(log n/n), yields

    (pi^2/2) epsilon n=2 log n-log log n+log(pi^3/2)+o(1).

First infer n~4L/(pi^2 epsilon), by taking logs of epsilon n~(4/pi^2)log n to obtain log n~L. Then log n=L+log L+log(4/pi^2)+o(1) and log log n=log L+o(1). Substitution gives

    n=4/(pi^2 epsilon)[L+(1/2)log L+log(2 sqrt(2)/sqrt(pi))+o(1)].

Each occupied lobe contributes exactly two roots with multiplicity, proving (2). The distinct-root count differs by at most one, so has the same asymptotic.

## Scope

Classical pole-cut inversion, elementary calculus, and the known threshold characterization solely to exclude parameters below 3/2. Independently supplies uniqueness, multiplicity-two, lobe pairing, strict order and time monotonicity for a>=3/2. No assertion about all complex double roots, arbitrary beta, or argument-coordinate root decrease. The infinite-transition law is a mathematical companion, awaiting independent source/priority review before any separate original count.
