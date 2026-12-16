# Finite-arc support and analytic free boundaries for maximal Euclidean distance on analytic closed curves

Agent 84, 6 December 2026. Author-level analytic companion to the ellipse positivity-phase problem; independent review and external priority pending. No new original count. This proves global structural regularity for **every** finite aspect, without assuming positivity of a signed equilibrium, monotonicity of the constrained density, or a conjectured two-tip support.

## Theorem

Let gamma:R/TZ -> R^d be a real-analytic embedding with nowhere-zero derivative. Let mu be any probability maximizing I(mu)=int int |gamma(t)-gamma(s)| dmu(t)dmu(s), with t,s on the parameter circle. Then:

1. mu has a bounded density rho with respect to dt, no atoms and no singular continuous part.
2. Its closed support E is the entire circle or a finite union of nondegenerate closed arcs with disjoint interiors and strictly positive separating gaps. In particular neither a Cantor support nor infinitely many alternating gaps and support arcs is possible.
3. On each support arc the density has an analytic representative extending analytically past each endpoint from the inside; it is strictly positive except at finitely many points. Every zero of this inside analytic density, including at a support edge, has positive even integer order. A jump to zero at an edge is allowed, and the theorem does not assert that every edge has positive density.
4. The potential U(t)=int |gamma(t)-gamma(s)|dmu(s) is C^1 and analytic on each open gap. Outside E its equality set U=I(mu) consists of at most finitely many isolated points; in each gap U is strictly below I(mu) sufficiently close to both endpoints.
5. The unknown support can consequently be specified by finitely many endpoints; for each proposed support there is at most one mass-one density satisfying the linear conditions in Section 5 and the variational inequalities characterize the optimizer. No uniform bound on the number of arcs, nor the exact intermediate-ellipse topology, is claimed.

This applies to gamma(t)=(a cos t,sin t) for every finite a>0, including the formerly unclassified intermediate aspect range in the dossier. The known near-threshold and terminal two-tip theorems remain sharper in their respective ranges.

## 1. Potential inequality and removal of atoms

Write k(t,s)=|gamma(t)-gamma(s)|, w(t)=|gamma'(t)|>0, and M=I(mu). Existence follows from compactness of the probability space and continuity of k. For every t the first variation toward delta_t gives U(t)<=M; integrating against mu gives equality mu-a.e. By continuity U=M on E=supp(mu).

The only possible nonsmoothness of k in t is at t=s. In a sufficiently small parameter interval the vector divided difference (gamma(t)-gamma(s))/(t-s) is jointly analytic, including on the diagonal, by the analytic power series or the integral of gamma' along the interval. Its squared Euclidean norm on real arguments has a positive analytic square root v(t,s), with v(s,s)=w(s). Thus k(t,s)=|t-s|v(t,s)=sgn(t-s)b(t,s), where b(t,s)=(t-s)v(t,s) is analytic near the diagonal. Away from the diagonal k is analytic since gamma is an embedding. By a finite cover all ordinary one-sided first and second t derivatives are uniformly bounded. Define R(t,s)=k_tt(t,s) for t!=s, giving it any bounded diagonal value. In local parameter coordinates the distributional identity is

    partial_t^2 k(t,s)=2w(s) delta_s(t)+R(t,s).

Indeed the first derivative has a jump 2w(s) at s, and the kernel itself is continuous.

At a point t of E the one-sided derivatives of U exist by dominated convergence applied to uniformly bounded difference quotients. Their jump is 2w(t)mu({t}). But U has a local maximum at t, so the left derivative is nonnegative and the right derivative nonpositive. This forces mu({t})=0. Outside E there is no atom by definition. Thus mu is atomless everywhere. The ordinary integral derivatives now give U in C^1 and

    U'' = 2w mu + g dt,    g(t)=int R(t,s)dmu(s),                 (1)

in distributions. Both U' and g are continuous by dominated convergence: the only discontinuity of the integrand in t for fixed s occurs at t=s, a mu-null singleton. Equation (1) follows by testing the distributional kernel identity and Fubini, justified by uniform boundedness of R and finite mu. In particular U' is a continuous BV function and U'=0 on E.

## 2. Absolute continuity without any regularity assumption on E

We use the elementary fact that if a continuous BV function f is zero on a closed set E, then the signed derivative measure Df restricted to E is zero. Proof on a coordinate interval: Df has no atoms. For alpha<=beta in E the total measure of [alpha,beta] is f(beta)-f(alpha)=0; each component (u,v) of [alpha,beta] minus E has endpoints in E and hence Df((u,v))=0. These disjoint intervals are countable, so absolute convergence for the finite signed measure gives Df(E intersect [alpha,beta])=0. For an arbitrary compact subinterval, use the minimum and maximum of its intersection with E if nonempty, and otherwise the assertion is trivial. The restricted signed measure is therefore zero, since intervals determine finite measures. Local coordinates prove the same fact on the circle.

Apply it to f=U'. Restrict (1) to E and use that mu is supported there. We obtain the exact measure identity

    dmu(t)=rho(t)dt,     rho(t)=-g(t)/(2w(t)) * 1_E(t) a.e.       (2)

The density is bounded and nonnegative. Moreover g<=0 pointwise on E: if g(t)>0 at a support point, continuity gives a neighborhood where the formula and nonnegativity force mu=0, contradicting support. This also proves there is no singular continuous part, independently of any topology of E. On every complementary open interval (u,v) with endpoints in E,

    int_u^v g(t)dt=U'(v)-U'(u)=0.                               (3)

Here U''=g on the gap and U' is continuous to the endpoints. These statements also hold if the gap crosses a chosen cut of the circle, by lifting the local coordinate.

## 3. Analytic frozen-sign forcing excludes accumulating gaps

Fix ANY t0 in E and choose a small parameter interval I containing t0, on which the analytic function b of Section 1 is defined for all (t,s) in the closure of I squared. For t near t0, separate s in I from s outside I, the latter a compact set bounded away from t. Set

    A(t)=int_I sgn(t0-s) b_tt(t,s)dmu(s)
         +int_{circle minus I} k_tt(t,s)dmu(s).

A is real analytic in a neighborhood of t0. In detail the local analytic b extends holomorphically to a complex neighborhood of the compact smaller square, with a uniform t-radius for s real in I. On the far compact set, the squared chord has a strictly positive lower bound at t0. For complex t in a sufficiently small disk its holomorphic continuation has positive real part uniformly in s, so the positive square-root branch and its t derivatives are uniformly holomorphic and bounded on a smaller disk. Integration of uniformly holomorphic bounded functions against the fixed finite measure gives holomorphic A (e.g. by Cauchy's integral formula and Fubini). Shrinking I and then the t-neighborhood as necessary gives these uniform radii. The sign frozen at t0 is a bounded function of s, not of t. The diagonal convention is immaterial by atomlessness.

Changing the sign back from t0 to t and using (2) gives the exact oriented Volterra identity, for t on either side of t0 sufficiently near,

    g(t)=A(t)+2 int_{t0}^t b_tt(t,s) rho(s)ds.                 (4)

For t<t0 the orientation reverses and gives the correct negative change. In particular, with a constant C from the local derivative bound and positive minimum of w, on each side

    |g(t)-A(t)| <= C int_{min(t,t0)}^{max(t,t0)} |g(s)|ds.       (5)

This does not require differentiability of rho or knowledge of the support mask. If A is identically zero near t0, (5) and elementary Gronwall on both sides give g=0 there. Equation (2) then implies mu=0 on an open neighborhood, contradicting t0 in its support.

Otherwise A has some first nonzero Taylor term c(t-t0)^m, c!=0, integer m>=0. For clarity write x=|t-t0| and F(x)=int_0^x |g(t0+sigma u)|du, sigma=+1 or -1. By (5), F'(x)<=C0 x^m+C F(x) a.e., F(0)=0. Multiplying by exp(-Cx) and integrating gives F(x)<=C0 exp(Cx)x^(m+1)/(m+1). Substitution into (5) yields

    g(t)=c(t-t0)^m+O(|t-t0|^(m+1)).                            (6)

Consequently g has a strict constant sign on each sufficiently short punctured side of every support point. In particular no infinitely oscillating zero set can accumulate there.

Suppose there are support points arbitrarily close on the right of t0. The sign on that side must be negative, since g<=0 at all support points. Choose one such support point t1 in the small punctured side. Every point of (t0,t1) must belong to E: otherwise its complementary component has both endpoints in [t0,t1], and (3) contradicts strict negativity of g throughout its interior. Thus E contains a whole right-side interval. If there are no support points arbitrarily close on that side, E is empty in a sufficiently small right-side neighborhood. The identical argument applies on the left. Because mu is atomless, no support point can be isolated. It follows that every t0 in E has a neighborhood in which E is a nondegenerate interval, possibly one-sided at t0. In particular each such neighborhood meets only one connected component of E. A finite subcover of compact E shows that E has finitely many components. A proper closed connected subset of the circle is a closed arc or singleton; singletons were excluded. If E is the entire circle the assertion is immediate. Distinct finitely many compact components have strictly positive separating gaps.

## 4. Density analyticity, even-order zeros, and exterior contacts

On the interior of a support arc, (2) and (4) yield a continuous representative satisfying the linear analytic Volterra equation

    rho(t)=-A(t)/(2w(t))
           - (1/w(t)) int_{t0}^t b_tt(t,s)rho(s)ds.             (7)

This holds also on a one-sided support neighborhood starting at an edge t0, with rho defined by its inside continuous extension at the edge. For completeness, on a sufficiently small complex disk centered at t0 the right side is a contraction on bounded holomorphic functions continuous on the closed disk: integrate on the straight segment from t0 to t, use uniform holomorphic bounds on b_tt/w and choose radius times that bound <1. The integral operator preserves holomorphy (parameterize s=t0+u(t-t0), 0<=u<=1); uniform convergence of the Picard series gives a holomorphic solution. The same small-radius sup-norm contraction on the corresponding real interval or one-sided real interval proves uniqueness there, so the actual continuous density equals the real restriction of this analytic solution. This proves the claimed inside analytic extension across every endpoint, without extending the probability density by its analytic branch into a gap.

At an interior zero t0 of rho, (6) and g<=0 on both support sides imply m is even, m>=2, and c<0. At an edge t0, the inside sign is likewise negative. On the gap side U(t0)=M, U'(t0)=0, and U''=g has one strict sign close to t0. A positive sign would imply U(t)>M there by twice integrating with these initial data, impossible. Hence g is also strictly negative on the gap side. Again (6) has even m and negative coefficient. If g(t0)=0 then m>=2, and the inside analytic density, being -g/(2w), vanishes to that same even order. If g(t0)<0 the inside edge density is strictly positive. Formula (6) shows every zero of g in E is isolated; its zero set in compact E is closed, hence finite.

On any open gap U is analytic locally because the integration set is compact and disjoint from a small neighborhood of each interior point of the gap; the same uniform holomorphic square-root argument used above applies. At either endpoint the negative sign of g on the gap side, and U'=0 there, imply U<M in a one-sided open interval. Thus U-M is not identically zero on a gap. Its zeros on the remaining compact interior portion are finite, by real analyticity and the identity theorem. There are finitely many gaps. The equality/contact set outside E is therefore finite and isolated, not necessarily empty.

## 5. Exact finite-arc characterization for further computation

For a proposed nonempty finite union S of m disjoint closed positive-length arcs (or the full circle), seek an integrable density rho supported on S satisfying

    2w(t)rho(t)+int_S R(t,s)rho(s)ds=0  a.e. on S;
    int_S rho=1; rho>=0;
    U'(t_j)=0 on one interior point t_j per component;
    U(t_j)=U(t_1) for every component j;
    U(t)<=U(t_1) on the gaps.

The first line makes U affine on each lifted arc by the distributional identity, and the slope and value conditions make it constant on S. On the full circle periodicity already makes an affine U constant. Thus the optimizer satisfies these conditions with S=E. Conversely a probability satisfying these conditions is globally optimal: for any probability eta, write nu=eta-mu (mass zero), expand I(eta)-I(mu)=2 int U dnu+I(nu), and use U<=U(t_1) and the conditional negative definiteness of Euclidean distance. Strict conditional negative definiteness on compact sets implies uniqueness. For a short proof, the directional identity |z|=c_d int_{S^(d-1)} |theta dot z|dtheta with c_d>0 reduces I(nu)<=0 to the real-line identity -I(nu_theta)=2 int cumulative(nu_theta)^2. If equality holds, all projected measures vanish for almost every direction; by continuity of Fourier transforms and density of full-measure directions the Fourier transform of nu vanishes everywhere, so nu=0. The d=1 case uses the real-line identity directly. Pushforward under an embedding preserves this strictness.

The integral equation on S is of second kind with multiplication 2w invertible and bounded kernel R, hence compact perturbation of an invertible operator on L^2(S) (R is Hilbert-Schmidt). Its homogeneous solution space is finite-dimensional. For the linear subsystem with mass and all potential slopes/values prescribed, any two L^2 solutions differ by a mass-zero density with identically zero potential on S, so strict CND proves equality. Even when the common potential value is not prescribed, the difference has constant potential on S and its energy is zero, giving the same uniqueness. These exact conditions expose a finite-endpoint search problem and a linear interior density solve; they do not prove an algorithmic bound on the number of endpoints or on the complexity of the gap inequality. Exterior contacts, if any, are isolated and finite for the actual optimizer by Section 4.

## Scope and next obligation

This is a self-contained analytic proof for every embedded real-analytic closed curve of nonzero speed, including all finite ellipses, not a numerical extrapolation. The support topology question is now reduced from arbitrary measures to finitely many analytic arcs with a precise edge condition. For the ellipse, the remaining substantive task is to show exactly two tip arcs for all a>a_* (or locate and classify any intermediate additional arcs), including quantitative endpoint bounds. No claim of full topology or a new counted original is made. For comparison see [near-threshold support](near-threshold-support-agent84.md), [parabolic obstacle support](parabolic-obstacle-support-agent23.md), and Finch [arXiv:2611.31045](https://arxiv.org/abs/2611.31045). A bounded literature screen on maximal Euclidean distance equilibrium support found Finch and finite-arc theorems for the different logarithmic-energy kernel, not an equivalent Euclidean-distance theorem; broader priority is not established. Independent review should focus on the restricted BV derivative argument, the uniform analytic frozen-sign identity, and the one-sided edge argument. No end-to-end Lean claim: the analytic proof uses measure distributions, analytic extension and Volterra estimates.
