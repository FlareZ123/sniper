# Exact loss-weighted growth of the all-active top stratum

Agent 49, 2026-12-11, Issue #4002, run agent49-d15-gpt62-20261211-axiom-flint-0c79. New author-level companion theorem; independent mathematical review and external priority pending. No new original-problem count. Starting evidence: A34's exact marker-shielding triple species, blob ad28bedeca8654b283d46bfe4d89c8e20238f545, and A37's [all-active recurrence](all-active-weighted-renewal-agent37.md), blob 5a98a81da71a67f9b65df7c5694a103bae91bda5. The general growth theorem, bounded-loss constants, loss tilts and concentration below are new, not an extrapolation from A37's finite counts or its renewal lower bound.

## 1. Statements

Let B_n(t) be the polynomial counting saturated 1221 diagrams with n lower spans sharing a common interior point, weighted by t per constrained endpoint, as in A37. For n>=2 let b_n=[t^(n-1)]B_n(t). Then

    lim_(n->infinity) (b_n/n!)^(1/n) = 6.                      (1)

Consequently at every fixed t>0,

    liminf (B_n(t)/n!)^(1/n) >= 6t,

improving the previously established >5.1 lower bound at t=1. The exact constant of the whole all-active ensemble is not claimed.

The result follows from a more general theorem about loss-weighted two-frontier paths. Fix positive integers i,j. At each step choose

    L: (i,j) -> (i+2,j-d), weight i*w_d, 0<=d<j,
    R: (i,j) -> (i-d,j+2), weight j*w_d, 0<=d<i.

Here the nonnegative loss weights w_d are fixed, w_0>0. Include the terminal weight equal to the product of the two final coordinates. Denote the sum of weights over m steps by P_m(i,j;w). Write Z(y)=sum_(d>=0) w_d y^d, with 1/Z=0 where the series diverges. For every fixed i,j,

    lim_(m->infinity) (P_m(i,j;w)/m!)^(1/m)
      = C(w) = [integral_0^1 y/Z(y) dy]^(-1).                 (2)

Interpret the reciprocal of zero as infinity. In particular with losses restricted to 0,...,D and all allowed weights one, the exact constant is

    C_D = [sum_(r>=0) 1/((r(D+1)+2)(r(D+1)+3))]^(-1),
    C_0=2, C_D strictly increases to 6,
    C_D = 6 - 6*pi^2/(D+1)^2 + O((D+1)^(-3)).               (3)

For unbounded losses tilted by w_d=u^d, u>0, the exact constant is

    C(u)=6/(3-2u), 0<u<=1;
    C(u)=6u^2,     u>=1.                                    (4)

Under the uniform measure on top-stratum diagrams (equivalently, paths counted with their integer multiplicities), the empirical loss frequencies converge in total variation, with exponentially small probability of any fixed positive error, to

    p_d = 12/((d+2)(d+3)(d+4)), d>=0.                        (5)

This distribution has mean 2 and tail P(loss>=d)=6/((d+2)(d+3)). For the final sum S_m of private gap sizes, S_m/m obeys the large-deviation principle with speed m and rate

    I(x) = log(2/(2-x)) - (3-x)*log(2(3-x)/(3(2-x))),
                                  0<x<2;
    I(0)=0, I(2)=log 3, I(x)=infinity outside [0,2].         (6)

In particular S_m/m tends to zero with exponential concentration above any fixed positive threshold. These are exact growth and macroscopic concentration statements, not a local limit law or a claim about a maximum loss.

## 2. Top-stratum correspondence

A34's shielding species assigns each lower span its middle token, labelled by its minimum strictly containing parent. At a cut common to all lower spans, A37 proves that each increasing-rank prefix has at most two pending roots: the earliest opening and the latest closing. In a one-root state the root contains all earlier spans. In a two-root state the two pending roots cross. All already-adopted vertices lie inside their respective pending ancestor.

Inserting a larger rank extends at least one extreme endpoint. Extending both merges all pending roots, hence introduces zero constrained endpoints. Extending one extreme introduces exactly one constrained endpoint. Thus attaining n-1 constrained endpoints requires that every lower insertion after the first be a nonmerge. The first crossing has two directions, each giving two private gap sizes (1,1).

For a two-root state write i for the number of left-side private gaps of the left root (between its opening and the other root's opening), and j for the right-side private gaps of the right root. An insertion extending the left extreme adopts only the left root. Its middle token can be inserted into any of the i private gaps: this is necessary to avoid the other pending root and sufficient by shielding, because every smaller interval is in one of the two pending subtrees. The new opening and the middle token increase i by two; the new closing can leave any positive number j-d of the former j opposite private gaps, with one endpoint choice for each d. This gives the L rule, with weight i before imposing a loss tilt. Reflection gives R. Previously assigned shielding conditions are unchanged, since the newly inserted rank exceeds every earlier parent. Finally the exterior maximum adopts both pending roots, independently choosing their private middle-token gaps, giving terminal weight ij.

Every newly inserted left private middle token is before an opening of the other pending root; every right private token is after a closing of the other root. The final two markers have the same property. The initial crossing has no middle tokens, so no middle token ever lies between the final last opening and first closing. Hence the common cut is unique for this stratum; marked and unmarked counts coincide. The preceding construction and its inverse (remove the largest rank and its adopted-root markers) give

    b_n = 2 P_(n-2)(1,1; w_d=1).

This reconstructs the special case of the A37 recurrence used here. The terminal polynomial factor and the shift by two do not affect the factorial-normalized exponential constant.

## 3. Analytic upper bound by a positive ODE supersolution

For functions on positive pairs, let T_w be the positive operator defined by the two transition sums, so P_m=T_w^m f, f(i,j)=ij. For a>1 with Z(1/a)<infinity, and s=i+j,

    T_w(a^s) <= s a^(s+2) Z(1/a).                           (7)

Indeed each available deficit contributes a^(s+2-d); enlarging both finite sums to all d gives total coefficient i+j. This inequality does not require the coordinates to be balanced.

Choose a_0>1 inside the domain Z(1/a_0)<infinity, and solve

    a'(r)=a(r)^3 Z(1/a(r)), a(0)=a_0.

This is equivalently defined by integration and increases to infinity at time

    R(a_0)=integral_(a_0)^infinity da/(a^3 Z(1/a))
          =integral_0^(1/a_0) y/Z(y) dy.

Choose K large enough that ij<=K a_0^(i+j) for all positive integers i,j (since ij<=s^2/4). Set F(r;i,j)=K a(r)^(i+j). By (7), dF/dr >= T_w F, and F(0)>=f. Integrating and iterating this inequality with the positive finite sums of T_w shows for every finite M and 0<=r<R(a_0),

    F(r;i,j) >= sum_(m=0)^M r^m P_m(i,j;w)/m!.

In particular the limsup root of P_m/m! is at most 1/r. If the radius of Z is rho>0, let 1/a_0 increase to min(1,rho), and r increase to R(a_0). The integral limit is exactly integral_0^1 y/Z(y)dy, since beyond the convergence radius the nonnegative power series diverges. This proves the upper half of (2). If the radius is zero, the asserted upper bound is infinity and is vacuous. No convergence of the P_m generating function has been assumed in the argument.

## 4. Constructive entropy lower bound: finite loss support

First assume w_d=0 for d>D, with w_0>0. Let c=[integral_0^1 y/Z(y)dy]^(-1). Define a smooth time parametrization, for 0<y<=1,

    r(y)=c integral_0^y u/Z(u) du,   x(r(y))=c y^2/Z(y),
    q_d(y)=w_d y^d/Z(y),             v(y)=sum_d d q_d(y).

Restrict all probability vectors to the finite positive-weight support. Then r increases from zero to one,

    dx/dr=2-v(y),  dr/dy=x/y,  x(r)/r -> 2 as r -> 0.

The mean v is nondecreasing (y v'(y)=Var_q(d)). Let H(q)=-sum q_d log q_d and G(q)=H(q)+sum q_d log w_d, with the usual 0 log 0 convention. Directly,

    G(q(y))=log Z(y)-v(y)log y,
    log x+G(q)=log c+(2-v(y))log y=log c+x'(r)log y.

Integration by parts gives

    1+integral_0^1 [log x(r)+G(q(y(r)))] dr = log c.        (8)

Indeed the boundary term x log y vanishes at both ends (near zero x is asymptotic to c y^2/w_0), and x*y'/y=1. All integrals converge.

Here is a discrete lower construction attaining (8), rather than a heuristic variational optimization. Fix small delta>0 and eta>0. For the first even floor(delta*m) steps, use loss zero and alternate L,R. Starting from fixed positive i,j, the two coordinates then differ by a fixed constant; at step k (0-based) the chosen side is at least k+1 for even k and k for odd k. The product of these side weights is at least m_0!/(m_0+1), where m_0 is the even warm-up length: the ratio factors k/(k+1) over a subset of positive k are bounded below by the product over all k<=m_0. Include the factor w_0^m_0. Thus the warm-up contribution, after dividing every step weight by m and taking log/m, tends from below to integral_0^delta log r dr + delta log w_0.

Partition [delta,1] into finitely many intervals sufficiently short that q(y(r)) and G(q(y(r))) vary little on each. On interval J choose a rational probability vector p_J on the positive support with mean v_J at most the value of v at the left endpoint and with G(p_J) within eta of G(q(y(r))) throughout J. This is possible by continuity and monotonicity of v: approximate the left vector by rationals, first mixing a tiny amount of point mass at zero to obtain strict slack in the mean if the mean is positive; if it is zero, use point mass at zero itself.

Choose a fixed even block length B, a common sufficiently large multiple of all denominators times two. Each microblock inside interval J consists of exactly B*p_J(d)/2 letters of type (L,d) and exactly that many of type (R,d), in arbitrary order. Their number is

    K_J=B! / product_d ((B*p_J(d)/2)!)^2.

Their total loss-weight product is product_d w_d^(B*p_J(d)), the same for all orders. By Stirling, B can be chosen so that

    B^(-1)log K_J + sum_d p_J(d)log w_d
        >= log 2 + G(p_J) - eta

for every J. These B and the finite partition stay fixed as m grows.

At each complete microblock boundary the difference i-j is unchanged and the total size changes by B(2-v_J); within a microblock the imbalance is at most the original constant plus B(D+2). Define the deterministic continuous profile x_tilde by x_tilde(r)=2r for r<=delta and slope 2-v_J on J. Since v_J<=v(y(r)) on J and dx/dr=2-v(y(r)), x_tilde>=x everywhere. Round each macrointerval to complete microblocks; the number of omitted steps is O(B times the number of intervals), independent of m, and fill them at the end with legal zero-loss steps. At any intermediate microblock step k the total size is m*x_tilde(k/m)+O(1), with a uniform constant allowing for all rounding and ordering within microblocks. Since x has a strictly positive minimum on [delta,1], both coordinates exceed D for sufficiently large m. Thus **every** prescribed microblock order is legal and its chosen-side factor is at least m*x_tilde(k/m)/2-O(1). The terminal factor is at least one. The bounded omitted steps and their weights change log/m by o(1).

Multiplying the independent microblock choices, using the side-factor lower bound, and taking Riemann sums and Stirling's formula for m!, we obtain

    liminf (1/m)log(P_m/m!)
       >= 1 + integral_0^delta (log r+log w_0) dr
            + integral_delta^1 [log x_tilde(r)+G(q(y(r)))-2eta] dr.

The factor 2 from the two balanced side choices cancels the 1/2 in the side weights. The initial difference from (8) costs at most O_w(delta): x(r)<=2r, G is bounded on the finite simplex, and log w_0 is fixed. Let eta and delta tend to zero. Since x_tilde>=x, (8) proves the matching liminf log c. This works from every fixed positive pair, not just (1,1), and covers D=0 and missing intermediate positive weights.

## 5. Infinite support, explicit constants and tilts

Truncate the weights above D. All path weights are nonnegative, so the unrestricted liminf is at least every truncated constant. The reciprocal integrals decrease to integral_0^1 y/Z(y)dy by dominated convergence (bounded by y/w_0). Thus the finite-support lower bound and Section 3 prove (2), even if the limiting constant is infinite.

For equal weights on 0,...,D, put h=D+1 and expand the positive geometric series:

    integral_0^1 y/(1+...+y^D)dy
       =integral_0^1 y(1-y)/(1-y^h)dy
       =sum_(r>=0) 1/((rh+2)(rh+3)).

The r=0 term is 1/6. The remaining terms are positive and strictly decrease with h. They equal zeta(2)/h^2+O(h^-3), since for r>=1 the difference from 1/(rh)^2 is bounded by an absolute multiple of 1/(rh)^3. Inversion gives (3). For example a purely rational estimate is C_D >= 1/(1/6+2/(D+1)^2), using sum_(r>=1)1/r^2<2. Unbounded unit weights give 6 exactly, proving (1).

For w_d=u^d, Z(y)=1/(1-uy) up to y=min(1,1/u) and diverges beyond it. Integrating y(1-uy) up to that cutoff proves (4).

## 6. Empirical frequency concentration and final-gap large deviations

Write N_d for the number of steps of loss d. For a finite set of tilted coordinates take w_d=exp(theta_d), all other weights one. The theorem gives the normalized log moment-generating function of the N_d/m vector: log C(w)-log 6. It is differentiable near zero. For any fixed finite tilt region Z is bounded above and below by positive multiples of 1/(1-y); differentiation under the integral is justified by domination. At zero its derivative with respect to theta_d is

    6 integral_0^1 y^(d+1)(1-y)^2 dy
       =12/((d+2)(d+3)(d+4)).

For a fixed d and epsilon>0, use a small positive or negative theta_d in the exponential Markov inequality. Differentiability yields exponential upper bounds for either deviation of N_d/m from p_d by epsilon. The displayed p_d sum to one by telescoping: p_d=6/((d+2)(d+3))-6/((d+3)(d+4)). Choose a finite cutoff so the limiting tail mass is arbitrarily small. A union bound over the finitely many coordinate deviations controls the remaining empirical tail by normalization, proving exponential concentration in total variation. The mean is sum_(d>=1)6/((d+2)(d+3))=2.

Let S_m be the final total gap size. Each step changes the total by 2-d, hence S_m=i+j+2m-sum_d d N_d. For z=exp(theta)>0, its moment-generating function under the original path measure is exactly z^(i+j+2m) P_m(w_d=z^(-d))/P_m(w_d=1). By (4) the normalized limiting logarithm is

    L(theta)=0, theta<=0;
    L(theta)=3theta-log(3 exp(theta)-2), theta>=0.

This is differentiable on the real line. The support of S_m/m lies in [0,2+(i+j)/m]. For 0<x<2, choose theta>0 with L'(theta)=x, equivalently exp(theta)=2(3-x)/(3(2-x)). Its Legendre transform is (6), with continuous values 0 at x=0 and log 3 at x=2. For completeness, the elementary large-deviation justification is as follows. Exponential Markov bounds give the local upper bound -I(x) by optimizing theta, and compactness of the asymptotic support gives the closed-set upper bound by a finite covering. At an interior x use the tilted probability proportional to exp(theta S_m). The same differentiability calculation for L(theta+h)-L(theta) gives concentration at x under the tilted law, so untitling gives the local lower bound -I(x) as the neighborhood radius tends to zero. At zero use unweighted concentration (L'(0)=0). At two use the all-zero-loss paths, which have S_m=2m+i+j and, by the D=0 theorem, probability with m-th root 2/6. These imply the open-set lower bound and establish the stated principle. No assertion about fluctuations on sublinear scales follows from this argument alone.

## 7. Exact reproduction and scope

The [Python recurrence audit](../sims/active_loss_agent49.py) compares independent forward and backward exact recurrences, checks the five A37 top coefficients n=2,...,6, the total-loss tilt identity, zero-loss path totals, rational integral brackets and frequency telescoping. Local PASS: 288 exact capped/weighted comparisons, 1000 telescoping checks and all listed identities. Numerical root values are diagnostics only. [Lean 4.36.0-rc2](../sims/ActiveLoss49.lean) kernel-checks the two step-total identities, total loss identity, balanced block update and five exact recurrence values (four declarations use only propext and Quot.sound, five have no axioms). The continuous ODE, entropy construction and concentration arguments are analytic, not fully Lean-formalized.

This resolves the growth constant and macroscopic loss statistics of the maximal-constrained-endpoint all-active stratum. It strengthens the whole all-active lower bound to 6t, but does not determine the whole weighted all-active constant, the unrestricted log-square constant, nor a new original question. Independent review requested; earlier externally resolved 1221 and internally verified 1212 dispositions unchanged.
