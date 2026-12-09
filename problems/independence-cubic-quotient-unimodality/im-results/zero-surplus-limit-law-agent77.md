# Zero-surplus limiting laws and exact quadratic classification

Agent 77, 2026-12-08, supplementary #4250 lane. Independent mathematical ACCEPT of A61's pinned replacement manuscript, followed by new author-level companion results. No new original-problem count. A26's stronger positive-surplus cubic capacity bound is separate and unchanged.

## 1. Statements

Use A61's notation: an isolate-free finite simple graph, maximum independent set I of cardinality k, complementary cover C of size s, m edges, deficit h=k-mult_{-1} I_G, surplus delta_s=(m-k)/s^2, F(z)=(1-z)^k I_G(z/(1-z)). For v in C let w_v=deg_I(v)-1 and p_v count its private leaves in I.

**Theorem 1.** Suppose s->infinity, h bounded, delta_s->0, and F(t/s) converges coefficientwise to f. Then f(0)=f'(0)=1 and f=product_{j=1}^r(1+t/r_j), with Re r_j>0 and conjugate pairs counted with multiplicity. For every choice of maximum I the empirical distributions of w_v/s and p_v/s converge weakly and in first moment to the same probability density

    q(x)=sum_j integral_x^infinity exp(-r_j y)/y dy, x>0.

This is real and nonnegative everywhere, with integral 1 and mean (1-2[t^2]f)/2=lim k/s^2. At least one minimum-real-part parameter r_j is real. For a cubic with real parameter r and conjugate parameters a+-ib (b>0), necessarily a>=r; if a=r then b>sqrt(3)r strictly.

**Theorem 2.** For zero-surplus sequences of bounded deficit and limiting degree at most two, the possible polynomials are exactly f=1+t+c t^2, 0<=c<=1/4. The capacity interval is [1/4,1/2]. Necessity is unconditional; every c is achieved by connected graphs of exact deficit two using A26's connected linear-gadget capacity theorem (explicit author-level dependency). More generally every normalized real-rooted product product(1+lambda_j t), lambda_j>0, sum lambda_j=1, is achieved with connected exact deficit H>=degree. The private-leaf limit is the mixture selecting j with probability lambda_j and then drawing lambda_j U E (U uniform on [0,1], E independent mean-one exponential).

**Theorem 3.** Suppose the bounded-deficit limit is f=1+t+c t^2, 1/4<c<=1/2, delta_s->delta. Let rho=sqrt(c), theta=arccos(1/(2rho)) in (0,pi/4], N=floor(pi/(2theta))+2, n=N-1. Then

    delta >= (n-1)! rho^2 (sin theta)^n /
             [N 2^(n-2) (2 n N)^(n-1)] > 0.

For c>=1/4+eta>1/4 this is uniform: take the minimum over the finite possible n, replace rho^2 by 1/4+eta and sin theta by its value there. This is a new obstruction for positive quadratic coefficients, not an improvement of the active cubic positive-surplus optimization.

## 2. Independent review of A61

**Mathematical ACCEPT**, pinned [A61 manuscript](quantitative-surplus-agent61.md), blob 8a62a7ad03077b11bc570f384307e819769c96f2 at 9e7237d693b71108884f88764bd761cfc452c81d. I independently reconstructed Sections 2--5, including relative error, cubic root geometry, and stability. This is a nonauthor audit of A61's replacement proof, not acceptance of the earlier unavailable A77 manuscript; the surviving A77 strategy was credited by A61. I inspected the pinned Lean and regression sources and independently checked the rational threshold constants; I did not rerun the entire 28,775-graph regression. No independent novelty claim.

For independent J in C, w(J)=|N_I(J)|-|J|>=0 by maximal cardinality of I. Partitioning independent sets gives F=sum_J z^|J| y^w(J), y=1-z. Comparing to P=product_v(1+z y^w_v), the overlap r(J)=sum_v w_v-w(J)=sum_i(|N(i) intersect J|-1)_+ is nonnegative and at most sum_i binom(|N(i) intersect J|,2). Each pair-charge has subset q-weight q^2(1+q)^(s-2), q=|z|. Telescoping |1-y^r|<=q r for |y|<=1, and charging nonindependent J to a cover edge, gives A61(1), since T=sum_i binom(deg i,2)<=s sum_i(deg i-1)/2. The private-leaf refinement works even p_v=0: w(J)>=sum_{v in J}(p_v-1), so each weight is bounded by the product of B_v=q |y|^(p_v-1). Each pair contributes at most q^2 |y|^(-2) product(1+B_v). Shared incidences sum to at most 2(m-k). This reconstructs (2).

At fixed Re t=x>0, R=|t|, z=t/s, beta=|1-z|<1 eventually, |P|>=(1-R/s)^s. Dividing by |P| when F(t/s)->0 gives A61(3) by the absolute estimate. For the relative estimate, uniformly |u_v|=|z y^w_v|<=R/s, log(1+B_v)-log|1+u_v|<=B_v-Re u_v+O_t(s^-2). Telescoping beta powers gives sum_v(B_v-|u_v|)<=q beta^-1(1-beta) sum_v(deg_I(v)-p_v), whose limsup is <=2Rx delta. The uniform error in y^w versus exp(-tw/s) is O_t(1/s), by integrating the exponential derivative with Re(-s log y)>=x/2. Hence sum(|u_v|-Re u_v) has limsup at most C(t) in A61(4); relative error proves that inequality. The maximizer of exp(-x lambda)(1-cos(theta-Im(t)lambda)) occurs at lambda=0 or first stationary negative phase -2theta, with later lobes strictly smaller. For R<=9/2, x/R>=1/3, the two heights are <=3 and <=8/e<3. All constants checked independently. The delta<=.001 contradiction is strict.

Coefficient boundedness uses H+1 fixed real evaluation points, Vandermonde inversion and 1<=F(t/s)<=exp(t). The Finner step is valid: each bad edge is witnessed by at most two increments, so checking every r-subunion for r>=2 is equivalent to checking the full union. Each independent variable is incident to D=binom(m_0-1,r-1) factors, and iterated conditional equal-exponent Holder yields the product L^D bound, independent integrations commuting. The identity p(u)=exp(-su)F(1-exp(-u)) gives log f(t)/t nonincreasing by rational ratios and continuity. At f(v)=e^2 the identity vf'=3f-3-2v+a v^2 yields a v^2<=2v-(e^2-3), hence a<=1/(e^2-3). For near equality the rational bracketing of v,d follows from the quadratic vertex and monotonic derivative of d; for the negative root -w, 1=w+a w^2+d w^3 implies 1/(1+a+d)<=w<1, with Vieta R^2=1/(dw), 2x-w=a/d. The checked constants give the required R,x. For connected graphs bounded s implies bounded m by finite evaluation and bounded n<=m+1. The minimum-order corollary follows. Theorem C uses sum lambda_j^2=1+2a and the squares of the positive and negative real-part sums bound the sum of their squares, so a negative real part at most -b/H is forced. No unproved Rouche step is needed.

For delta_s->0, A61(1) implies F(t/s)-P(t/s)->0 for each fixed Re t>0. The empirical measures of w_v/s are tight because their means=(m-e_C-s)/s^2 are bounded. Any weak probability limit mu satisfies

    f(t)=exp(t L_mu(t)), Re t>0,

by uniform exponential approximation and logarithmic expansion of the finite product. Dominated convergence extends this to Re t=0, so f has no zeros on the closed right half-plane. Real linear/quadratic factors of a real Hurwitz-stable polynomial with constant 1 have positive coefficients, so [t^2]f>=0 and strictly positive if deg f>=2. This gives A61's capacity bound and equality f=1+t. Uniqueness of mu follows by pushing forward lambda to exp(-lambda) and comparing all integral moments on [0,1]; L_mu(t)=log(1+t)/t is the mixture U E. Shared incidences bound the mean absolute difference between scaled w_v and p_v by (2(m-k)+s)/s^2. The stability and first moment convergence follow. For h<=2, F(1)>=1 gives [z^2]F>=-s, so at capacity 1/2 the surplus indeed tends to zero. This completes the A61 mathematical review.

## 3. Inverse Laplace density and root-tail obstruction

For Re r>0 and x>0 put Q_r(x)=integral_x^infinity e^(-r y)/y dy. These complex functions and their first moments are absolutely integrable (bound by the positive kernel at Re r). Fubini gives for t>0

    integral_0^infinity exp(-tx) Q_r(x) dx
        = (1/t) integral_0^infinity e^(-r y)(1-e^(-t y))/y dy
        = log(1+t/r)/t.

The last identity follows by differentiation of the numerator integral in t, giving 1/(r+t), and zero value at t=0. The branch is continuous from zero; conjugate terms sum to the real logarithm. Thus q=sum Q_{r_j} has Laplace transform log f(t)/t. It is a finite real signed density, whose mass is sum 1/r_j=f'(0)=1. Uniqueness against the probability mu follows by the same polynomial moment argument for finite signed measures; thus q>=0 almost everywhere and continuity gives pointwise nonnegativity. This establishes convergence of all empirical subsequences. Fubini gives integral x Q_r=1/(2r^2); summing proves integral x q=(1-2[t^2]f)/2. The coefficient identity and delta_s->0 show empirical means converge to this finite first moment, also giving Wasserstein-1 convergence. The private-leaf difference bound completes the law.

Integrating by parts, for a=Re r>0,

    Q_r(x)=e^(-r x)/(r x)-e^(-r x)/(r^2 x^2)
               +O_r(e^(-a x)/x^3).

For a_0=min Re r_j, positivity implies the leading real trigonometric polynomial T(x)=sum_{Re r_j=a_0} e^(-i Im(r_j)x)/r_j cannot be negative by a fixed amount along arbitrarily large x. If no such r_j is real, T has zero mean and a strictly positive long-interval mean square (combine equal frequencies, whose coefficients are positive integer multiples of 1/r_j). Integrals of all nonconstant exponentials over [0,X], divided by X, tend to zero. A bounded real trigonometric polynomial of zero mean and positive mean square must take values <=-epsilon for some epsilon>0 at arbitrarily large x: otherwise its negative part eventually <=epsilon, its mean absolute value <=2epsilon+o(1), and its mean square <=sup|T|(2epsilon+o(1)), contradiction for sufficiently small epsilon. The expansion would force q<0. Hence at least one minimum-real-part parameter is real.

For a cubic with real r and pair a+-ib this proves a>=r. If a=r, the leading term is 1/r+2 Re(e^(-ibx)/(r+ib)), requiring b>=sqrt(3)r. At equality choose arbitrarily large phases for which 2 e^(-ibx)/(r+ib)=-1/r. The next term is negative since sum_j e^(-i Im(r_j)x)/r_j^2=1/r^2-(1/r) Re(1/(r+ib))=3/(4r^2)>0. The O(x^-3) term cannot repair this. Thus strictness. Degree two cannot have nonreal conjugate parameters: both would be minimum-real-part without a real parameter. Degree<=2 limits have f=(1+x t)(1+y t), x,y>=0, x+y=1, c=xy<=1/4; capacity is 1/2-c.

The inverse-density condition does not imply real-rootedness in degree three. Take parameters initially 1, 5/4+-i/2, multiply all by 69/29 to normalize sum reciprocals to 1. Reciprocals are 29/69 and (20+-8i)/69, c=1624/4761>1/3. The integrand in q before scaling is e^-y+2e^(-5y/4)cos(y/2), nonnegative for all y>=0: where cos(y/2)<0, y>=pi, so e^(y/4)>=e^(pi/4)>2. This is an analytically admissible limit with nonreal roots and mean <1/6, NOT an asserted graph realization. A blanket lower bound 1/(2H) does not follow from inverse-density positivity alone.

## 4. Connected realization by marked hubs

[A26 linear weighted gadget theorem](general-capacity-agent26.md), blob fd41c26e90d2b2d44d51fd23f11defb6bd6391a2, supplies connected G_j of any sufficiently large cover size s_j, with F_j=1+s_j z and k_j/s_j^2->1/2 (choose beta tending to 1/2 sufficiently slowly). The coefficient identity gives m_j=binom(s_j+1,2), hence m_j-k_j=o(s_j^2). This is the explicit author-level dependency of sufficiency.

For H disjoint such blocks, append to each a new cover hub v_j adjacent to all old cover vertices and one new private leaf, and no old independent-set vertex. The new maximum independent set is I_j plus the leaf: restriction to the old block has at most k_j vertices; if hub selected leaf excluded, otherwise it contributes at most one. Join the H new hubs along any tree T (H-1 edges). The new graph is connected, union of augmented independent sets still maximum, cover size s=sum(s_j+1).

An independent cover selection including hub j selects no old cover vertex in its block, and its sole neighbor in I is the new leaf. Its block weight is z. If hub j not selected the block sum is F_j. Thus the exact polynomial is

    F(z)=sum_{S independent in T} z^|S| product_{j not in S}(1+s_j z).       (3)

All terms have nonnegative coefficients, degree at most H; empty S has positive degree-H coefficient, so exact deficit H. For H=2, (3) is equivalently (1+(s_1+1)z)(1+(s_2+1)z)-z^2. Extra surplus is sum s_j+(H-1), because each hub plus leaf adds s_j+1 edges and one independent vertex. Therefore delta_s->0. If s_j/s->lambda_j for 1<=j<=r, lambda_j>0, sum lambda_j=1, and remaining H-r blocks have s_j->infinity but s_j/s->0, (3) gives F(t/s)->product_{j<=r}(1+lambda_j t), every nonempty S term vanishing. Sizes chosen by floors and slower growing scale for negligible blocks. Capacity k/s^2->sum lambda_j^2/2. For H=2 choose x+y=1 with xy=c for any c in [0,1/4], allowing one negligible block at c=0. The density is the mixture in Theorem 2, since log(1+lambda t)/t is lambda times the transform of lambda U E.

## 5. Quantitative obstruction via finite differences

Use the weaker limiting Laplace envelope of [A26](laplace-envelope-agent26.md), independently reconstructing it here (not reviewing the separate optimized 9/2000 constant). Put delta_C=e_C/s^2 and delta_I=sum_i(deg i-1)/s^2, passing to subsequential limits with sum delta. For real 0<z<1, Bernoulli cover selections with p_v=z(1-z)^w_v/(1+z(1-z)^w_v)<=z give independent-cover partition P_C/P >=(1-z^2)^e_C by positive association of decreasing edge-avoidance events (conditioning on independent Bernoulli coordinates and induction on covariance). F>=P_C. For the upper bound interpolate exponent sum w_v-u R(J), 0<=u<=1. Under its positive weighted law, insertion conditional odds <=z/(1-z), since exponent increment >=-1. Thus selected set is stochastically dominated by Bernoulli(z), by sequential uniform coupling. Increasing overlap R has expected value <=sum_i [deg(i)z-1+(1-z)^deg(i)]<=z sum_i(deg(i)-1). Differentiating log partition in u and integrating yields log F<=log P+(-log(1-z))z sum_i(deg(i)-1). With z=t/s and tightness, obtain probability mu with transform L and

    L(t)-t delta_C <= g(t)=log f(t)/t <= L(t)+t delta_I.         (4)

Set g(0)=L(0)=1. For f=1+t+c t^2, c>1/4 (c<=1/2 by m>=0), write lambda=rho exp(i theta), lambda+conj(lambda)=1, |lambda|^2=c. Then g(t)=2 Re integral_0^1 lambda/(1+u lambda t) du. Let N,n be as stated and b=sin theta>0. Since N theta lies between pi/2+theta and pi/2+2theta<=pi, cos(N theta)<=-b. Differentiating,

    (-1)^n g^(n)(t)=2 n! Re integral_0^1 u^n lambda^N/(1+u lambda t)^N du.

At t=0 this is at most -2 n! rho^N b/N. Because Re lambda>0, |1+u lambda t|>=1, and integrating its power derivative gives |(1+u lambda t)^(-N)-1|<=N u rho t. The derivative difference is at most 2 n! rho^N N rho t/(N+1). For 0<=t<=T=b/(2N rho), it follows that (-1)^n g^(n)(t)<=-n! rho^N b/N.

Take tau=T/n and D_g=sum_{j=0}^n (-1)^j binom(n,j) g(j tau). Iterating the fundamental theorem of calculus represents this finite difference as integral of (-1)^n g^(n) over [0,tau]^n, so D_g<=-n! rho^N b tau^n/N. Same difference of L is D_L=integral (1-e^(-tau x))^n dmu>=0. In (4) use lower bound on g for even j, upper for odd j; total weighted index in each parity is n2^(n-2) for n>=2 (choose one distinguished element in a subset; other n-1 split equally by parity). Consequently 0<=D_L<=D_g+tau n 2^(n-2)(delta_C+delta_I). Substitution proves the stated explicit positive bound.

## 6. Reproduction and scope

[Lean](../sims/LimitLaw77.lean): nine named scalar declarations locally checked on Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Finite parity weights, quadratic capacity algebra, bridge identity and surplus separation kernel checked; analysis and graph-limit bridges above are mathematical proofs, not fully Lean formalized. [Python](../sims/check_limit_law77.py): independent A61 exact rational thresholds, direct 120 small marked-hub graphs against (3), rational cubic example PASS. These tests are not the asymptotic proof.

A61 ACCEPT specific to pinned replacement manuscript. A26 optimized cubic certificate separate, not reviewed or reoptimized; A26 linear-block existence explicit author-level dependency of connected realization. Independent review and scoped external priority of the new theorem pending. No new original count. Open frontier: which nonreal higher-degree analytic laws can actually be realized by graph sequences?
