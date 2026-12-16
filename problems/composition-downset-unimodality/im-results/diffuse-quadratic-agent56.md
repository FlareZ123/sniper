# Diffuse quadratic tails and concentrated strict-polygon profiles

Agent 56, 12 December 2026. **Author-level partial results**, independent review pending. This extends [spread-unit-runs-agent56.md](spread-unit-runs-agent56.md) beyond vanishing maximum quadratic share. It uses its quantitative tilted-defect estimates and the earlier nested-critical left slope. The complete original Vatter conjecture is not claimed.

## 1. Statements

Use the notation of the spread-unit paper: a bounded host (maximum at most M, at least 2) has r unit gaps of lengths a_i, including empty gaps. Sort L_i=a_i+1 decreasingly and put S^2=sum L_i^2. The actual maximum m can vary in [2,M].

**Theorem A (diffuse residual mass).** For fixed M and epsilon>0 there exists an integer K=K(M,epsilon) such that every host satisfying
    sum_(i>K) L_i^2 >= epsilon S^2
is rank-unimodal. Equivalently, a sequence of bounded hosts is eventually unimodal whenever
    lim_(K->infinity) liminf_(sequence) sum_(i>K) L_i^2/S^2 > 0.
This allows any fixed number of macroscopic gaps, provided a positive amount of quadratic mass survives outside every fixed number of them. The constant K is not evaluated.

**Theorem B (finite strict-polygon L2 profile).** Consider bounded hosts of unbounded weight. Suppose for some fixed k>=4 the first k normalized lengths L_i/S converge to p_i>0 with sum_i p_i^2=1, and
    max_i p_i < sum_(j != i_max) p_j.
Then the hosts are eventually rank-unimodal. The sum of the unmarked lengths or nonunit weights need not be o(S), so this is not implied by the finite L1 profile theorem [macro-unit-profiles-agent56.md](macro-unit-profiles-agent56.md).

The new results leave pure concentrated L2 profiles with too few macros or with a dominant interval, and some infinite concentrated profiles, as well as finite exceptions. In particular no effective bound for all bounded alphabets follows.

## 2. Inputs and capping majorization

All coefficients and signs are for total weight, not number of parts. Write S_q(z)=z+...+z^q, F=F_w, P=B_m(w)=1+(S_m-1)F. Recursively split at maxima q>=2; the leaves are exactly the unit gaps. At tilt t=exp(u) in the near-one interval I=[exp(-eta),exp(eta)] of the spread-unit paper, define
    h_i=min(L_i,1/|u|),   s^2=sum h_i^2
(with no cap at u=0). For a subtree v write s_v^2=sum_(leaves v) h_i^2, H_v=max_(leaves v) h_i, r_v=#leaves.

We use the proved estimates (5), (7), (8) of the spread-unit paper: at each containing defect B_p(v), p>max(v), and at the root product P, the tilted variance is comparable to s_v^2; cumulants of order j>=2 are O_j(sum h_i^j); the characteristic modulus is <=(1+c s_v^2 theta^2)^(-1/2), |theta|<=pi. Each bottom factor has value >=c h_i and >=a0>1; any subtree product has value >=product of its bottom factors. The exact internal conversion B_p=R P_q+1-R on the common annulus has bounded analytic R=(S_p-1)/(S_q-1), with normalized characteristic function
    phi_B(theta)=A_v(theta) product_children phi_Bchild(theta)+C_v(theta),
    |A_v|<=C, |C_v|<=C/P_q(t).
Its cumulant correction to the independent child sum is
    O_j(1+exp(-c r_v) H_v^(j-1))  (j>=1),
by the logarithmic derivative identity (7)-(8). The j=1 estimate uses the raw shifted moment bound there. The maximum depth is bounded by M.

**Cap-tail lemma.** For any K the normalized squared tail cannot decrease when all lengths are capped at a common c>0. For i<=K<j we have L_i>=L_j and
    min(L_i,c) L_j <= L_i min(L_j,c).
Square and sum over cross pairs. If A,B are the original kept and removed squared masses, and A',B' the capped ones, then A'B<=AB', hence B'/(A'+B')>=B/(A+B). Sorting ties arbitrarily causes no change to the statement. In particular the diffuse-tail hypothesis of Theorem A holds uniformly for all near-one tilts. This is stronger than just the maximum-share inequality (4) of the spread paper.

## 3. All subsequential centered limit laws

Consider any sequence of near-one tilts with s->infinity. Pass to subsequences so the sign of u is fixed, t has a limit, the sorted h_i/s converge for every fixed index to lambda_i>=0, and Var_t(X_P)/s^2->V. Then sum lambda_i^2<=1 and V is bounded between two strictly positive constants.

For every lambda_i>0 the leaf scale diverges and u->0. The leaf defect
    B_(p,a)(z)=z^(a+1)+(S_p-z) H_a(z)
has the tilted mixture description from the spread paper. Its exceptional term has mass O(1/h_i); the bounded shift Z in {2,...,p} disappears after division by h_i. The distance from the favored endpoint, divided by h_i, tends along further subsequences to a density proportional to exp(-gamma x) on [0,b], with gamma in [0,1], b in [1,infinity], b=infinity requiring gamma=1. In fact if b>1 then gamma=1, and if gamma<1 then b=1. This follows by the geometric-sum Riemann approximation, with exponential tails when b is large. All centered moments converge, by the uniform higher-moment estimates in the spread paper. Thus the centered leaf divided by s converges to a centered (possibly reflected) truncated exponential variable Z_i with variance v_i between c lambda_i^2 and C lambda_i^2. Each Z_i/lambda_i has uniformly bounded exponential moments in a fixed neighborhood of zero: either its uncentered distance lies in [0,1], or it has a rate-one exponential truncation on [0,b] with b>=1. All Z_i are taken independent. A zero lambda contributes no variable.

There exists a centered Gaussian N of variance tau^2>=0, independent of them, such that
    (X_P-mu_P)/s  =>  N + sum_i Z_i,
    tau^2=V-sum_i v_i,
    c(1-sum_i lambda_i^2) <= tau^2 <= C(1-sum_i lambda_i^2).
Here and below constants may depend on M. We prove this identification, including the variance of the Gaussian remainder.

First fix K with lambda_K>0 and expand along the ancestor paths of the first K leaves only, stopping at all other exposed subtrees. There are at most KM conversion nodes. The variance corrections at each are O(1+s), so the total divided by s^2 tends to zero. The frontier independent sum includes the K exposed leaf variables, and its remaining factors have variance between c and C times the sum of their squared scales, exactly s^2-sum_(i<=K) h_i^2. Thus
    c(1-sum_(i<=K)lambda_i^2)
      <= V-sum_(i<=K)v_i
      <= C(1-sum_(i<=K)lambda_i^2).
For finitely many positive lambdas take all; for none apply the original variance bound. Otherwise let K increase to infinity. This proves the claimed variance interval and convergence of sum v_i.

For each j>=3, telescope all conversion corrections through the bounded-depth tree. At each depth the number of nodes is <=r<=s^2 and sum H_v^(j-1)<=sum h_i^(j-1)<=s^(j-1). The total error is O_j(M(s^2+s^(j-1)))=o(s^j). Hence the normalized j-th cumulant differs from the sum of normalized leaf cumulants by o(1). The tail beyond K is bounded by C_j (h_(K+1)/s)^(j-2)<=C_j (K+1)^(-(j-2)/2), since the scales are sorted. Each fixed positive-lambda leaf converges in moments; zero-lambda ones vanish. Thus the limiting higher cumulants are exactly sum_i kappa_j(Z_i).

The independent series sum Z_i converges in L2, and it has an exponential moment in a neighborhood of zero. Indeed for centered Y=Z_i/lambda_i the uniform exponential moment bound gives E exp(vY)<=1+C v^2 for |v| sufficiently small, by Taylor's formula; multiplying over the independent leaves bounds the moment generating functions of all partial sums by exp(C v^2 sum lambda_i^2). The bound for both signs and Fatou's lemma on an almost surely converging subsequence of the L2 sums gives an exponential moment for the limit. Uniform exponential integrability on a smaller interval also justifies convergence of all moments and of the cumulants of the partial sums. Adding the independent Gaussian gives a moment-determinate law with mean zero, variance V, and precisely the limiting higher cumulants of the root. The root's centered normalized moments are uniformly bounded in every fixed order by its cumulant bounds; tightness and convergence of moments along weak subsequences therefore identify every weak limit with that law. This proves the assertion.

Every Z_i is log-concave as a probability measure; convolution and weak limits preserve log-concavity (the classical Prékopa-Leindler theorem). Thus the non-Gaussian part is log-concave (possibly a point mass). A nondegenerate log-concave probability measure on the real line has a log-concave density positive on the interior of its interval support.

## 4. Fourier pruning with a diffuse residual

Assume a sequence satisfies the diffuse-tail hypothesis in Theorem A. Choose epsilon>0 smaller than the positive limiting tail infimum. For every fixed cutoff K, eventually the original tail mass is >=epsilon S^2. By Section 2, the same statement holds for capped mass with s^2. In particular r->infinity, s->infinity, and for every fixed small delta>0 the leaves with h_i<=delta s have total squared mass at least epsilon s^2 eventually: at most floor(delta^(-2)) leaves can exceed delta s.

Fix a desired integer J>=5, set beta=epsilon/16, and choose delta^2<=beta/(2J). Mark these small leaves (h_i<=delta s). Starting with the root product, expand an exposed internal conversion only if its marked squared mass exceeds beta s^2. There are at most M/beta such expansions, since subtrees at one depth are disjoint. No marked leaf itself exceeds this threshold. On the main term the frontier has total marked mass >=epsilon s^2, each factor containing at most beta s^2. Partition the frontier into eight groups, greedily reaching beta s^2 in each of the first seven (then each is at most 2 beta s^2); the last has at least beta s^2. The characteristic envelope from Section 2, applied with each subtree's full scale at least its marked scale, gives a product bound C(1+c s^2 theta^2)^(-4), after multiplying the bounded conversion multipliers.

Every expanded node has marked mass >beta s^2 and each marked leaf squared scale <=beta s^2/(2J). Greedily partition its marked leaves into J groups each with squared mass at least beta s^2/(2J). The product of bottom factors of any such group is >=c times its quadratic scale: use the maximum h leaf (factor >=c h) and the remaining factors >=a0>1; max h times sqrt(group size) bounds that scale, and a0^(group size-1) dominates the square root uniformly. Thus P_q(t)>=c_J s^J at any expanded node. Any term containing a residual conversion has magnitude O_J(s^(-J)), since all other characteristic factors have modulus <=1 or bounded conversion multipliers, and only a bounded number of expansions is made. The same grouping of all marked leaves gives P(t)>=c_J s^J. Therefore
    |phi_P(theta)| <= C(1+c s^2 theta^2)^(-4)+C_J s^(-J),
    P(t)>=c_J s^J.
After scaling y=s theta this is integrable even with weight y^2, with residual weighted integral O(s^(3-J))->0. All statements are uniform along the sequence and its arbitrary near-one tilts. This extends Fourier pruning in the spread-unit proof without expanding individual macroscopic leaves unnecessarily.

Moreover for the limit law of Section 3, for each fixed K the tail of effective squared shares has liminf >=epsilon. Consequently sum lambda_i^2<=1-epsilon and tau^2>=c epsilon>0. This Gaussian remainder is essential for the following curvature argument.

## 5. Strict log curvature under Gaussian smoothing

We use a simple continuous lemma, stated slightly more generally for Section 7. Let f be a C^2 probability density, positive on an interval, zero off its support, with strictly decreasing score r_f=f'/f on the interior. Assume f,f',f'' bounded and at any finite support boundary f=f'=0. A positive-variance Gaussian satisfies these hypotheses (no finite boundaries). A gamma density of integer shape at least 4 on the positive half-line, shifted by a constant, also satisfies them. Let nu be log-concave. If nu is a point mass, f*nu has strict log curvature on its interior. Otherwise write g for its log-concave density, supported on (a,b). It is bounded, of bounded variation (unimodality), with a.e. derivative g'=r_g g, r_g nonincreasing, and possible finite endpoint jumps. Fix x with H=(f*g)(x)>0, and let Q_x have density f(x-y)g(y)/H. On its interval support r_f(x-y) is strictly increasing in y.

In distributional integration by parts,
    H'= integral f(x-y) dg(y),
    H''= integral f'(x-y) dg(y),
where dg=r_g g dy + g(a+)delta_a - g(b-)delta_b (omit infinite endpoints). Also H'/H=E_Q r_f(x-Y). Subtracting the squared logarithmic derivative gives
    (log H)'' = Cov_Q(r_f(x-Y),r_g(Y))
       + [f(x-a)g(a+)/H]*(r_f(x-a)-E_Q r_f)
       - [f(x-b)g(b-)/H]*(r_f(x-b)-E_Q r_f).
If an endpoint is outside f's positive support its contribution is zero, including boundary values by f=f'=0; use this interpretation instead of the undefined score there. These integrations are valid because g is BV, f and its derivatives bounded, and the score integrals on the interior are integrable (for the product r_f r_g use f' bounded and integral |g'| finite). Both endpoint terms are nonpositive. The covariance is nonpositive by the independent-copy identity 2Cov(A,B)=E[(A-A')(B-B')], and strictly negative unless r_g is constant a.e. on the conditional support, by strict increase of r_f(x-y).

For a Gaussian f, the conditional support is the whole support of g. If r_g is constant there, g is exponential-affine throughout (local absolute continuity of log g), and integrability requires at least one finite boundary with nonzero one-sided value. Its endpoint term is strictly negative. Thus (log H)''<0 everywhere for Gaussian smoothing of any log-concave probability measure.

For f a positive gamma density shifted by d, the conditional support is (a,min(b,x-d)). The same strictness holds if nu has finite negative exponential moments of every order. If r_g is constant on that interval and a is finite, g(a+)>0 and the lower endpoint term is strictly negative because x-a>d. If a=-infinity, log-affinity on the entire left half-tail contradicts finiteness of all negative exponential moments. Therefore the gamma conclusion holds under this one-sided moment assumption. Reflecting gives the corresponding negative-gamma statement.

The limit density G of Section 3 with tau^2>0 is smooth, positive everywhere and has (log G)''(0)<0 by the Gaussian case of this lemma.

## 6. Same-saddle differences and Theorem A

Take any integer saddle n=mu_P(t) in the near-one interval. Let I_l=t^(n+l) f_(n+l)/P(t), l=-1,0,1. The coefficient integral (11) in the spread paper is valid on the full common annulus:
    I_l=(1/(2 pi)) integral exp(-i(n+l)theta)
           (P(t exp(i theta))/P(t)-1/P(t)) E(t exp(i theta)) dtheta,
    E(z)=1/(S_m(z)-1).
Pass to a subsequence of constant m, with t->t_*. Put y=s theta. The centered characteristic function tends to that of G by Section 3. Section 4 supplies weighted integrability, and the term 1/P(t) is negligible even after integrating the y^2 weight. Dominated convergence using |exp(ix)-1|<=|x| and |2 cos x-2|<=x^2 gives
    s I_0 -> E(t_*) G(0),
    s^2 (I_1-I_0) -> E(t_*) G'(0),
    s^2 (I_(-1)-I_0) -> -E(t_*) G'(0),
    s^3 (I_1+I_(-1)-2I_0) -> E(t_*) G''(0).
The derivative formulas follow from Fourier inversion with integrable y^2 weights. By the exact determinant identity
    I_0^2-I_(-1) I_1
      =-I_0(I_1+I_(-1)-2I_0)-(I_1-I_0)(I_(-1)-I_0),
the scaled determinant s^4 tends to E(t_*)^2 [G'(0)^2-G(0)G''(0)]>0. The exponential tilt cancels from the sign. Thus strict rank log-concavity holds uniformly at all near-one integer saddles, by contradiction along subsequences.

The assembly is exactly as in Sections 6-7 of the spread paper, but now requires only r->infinity outside the near-one interval. At fixed tilts >1 the normalized analytic family and variance comparable to r give uniform strict LC on any compact positive-tilt interval bounded away from 1. The compressed-embedding deficit bound gives a fixed t_R reaching beyond the universal descending tail. The nested-critical paper supplies the increasing prefix through floor(mu_P(t_c)) for any fixed subunit t_c>alpha_m. These intervals overlap by growing numbers of ranks since the derivative of the saddle mean with respect to log t is the variance, bounded below by c r. Hence the prefix, strict-LC middle, and descending suffix establish eventual unimodality for every diffuse-tail sequence.

If no finite K in Theorem A existed, choose for each K a counterexample with squared tail after K at least epsilon S^2. Its r>=K+1, and for every fixed cutoff K0 the tail is eventually >=epsilon. This contradicts the preceding sequential theorem. Thus a finite K(M,epsilon) exists.

## 7. Concentrated finite L2 profiles (Theorem B)

We give the additional Fourier and curvature argument when the quadratic mass is entirely concentrated on finitely many gaps. Assume the strict-polygon hypothesis of Theorem B. If r stays bounded on a subsequence, bounded M implies nonunit weight bounded; compactness and the finite L1 profile theorem already give eventual unimodality. Otherwise take r->infinity. We only need near-one saddles, since the outside assembly is valid for r->infinity.

**Four-mark Fourier lemma.** Suppose k>=4 specified leaves have h_i>=c s. Expand only the internal conversions on paths to these leaves, at most kM nodes. For an exposed node with j marked leaves, its normalizer P_q(t)>=c_j s^j by the product of those bottom factors. Consequently its residual is O(s^(-j)), bounded by C(1+s|theta|)^(-j) on |theta|<=pi. A marked leaf has characteristic modulus <=C/(1+s|theta|) by its envelope; an unmarked factor has modulus <=1. Induction on the expanded nodes, using bounded multipliers, gives
    |phi_P(theta)|<=C(1+s|theta|)^(-k),   P(t)>=c s^k.
These bounds suffice for Fourier inversion including second derivatives; the integrated residual of the root -1/P(t) is O(s^(3-k))->0. In particular no unweighted normal approximation is substituted for derivative control.

Take an arbitrary sequence of near-one integer saddles and a subsequence of one of the following two regimes.

(i) |u|S is bounded. Then s/S is bounded below by a positive constant (at least one original macro has h_i comparable to S), and the unmarked capped squared mass divided by s^2 tends to zero. All k marked leaves have h_i comparable to s, so the four-mark lemma applies. By Section 3 the Gaussian residual vanishes. Pass to limits for s/S and u s. Each centered macro is a translate of a tilted uniform interval with limiting full length l_i=lim a_i/s proportional to p_i. All share the same exponential tilt rate gamma=lim u s. Their convolution density is therefore a translate and normalization of
    exp(gamma x) U(x),   U=1_[0,l_1]*...*1_[0,l_k].
The strict polygon condition holds for the l_i.

We show (log U)''<0 on the entire open support. Let L be the largest l_i, R=sum others>L and g the convolution of the other k-1 interval indicators. By the interval-spline sign argument in the macro-unit paper, g is positive inside [0,R], its plateau has width strictly less than L, and it is strictly monotone off that plateau inside its support. Since k>=4, g is C^1 and vanishes with its derivative at its finite endpoints. It is piecewise polynomial and log-concave. The identity U(x)=integral_(x-L)^x g(y)dy gives U'=g(x)-g(x-L), U''=g'(x)-g'(x-L). Thus
    U''-(U')^2/U
      =g(x)(r_g(x)-U'/U)-g(x-L)(r_g(x-L)-U'/U).
Terms at zero endpoints are interpreted as zero. Here U'/U is the g-weighted mean of its score over the integration interval clipped to the support, since g vanishes at support boundaries. The nonincreasing score makes both displayed terms nonpositive. Both endpoints cannot be outside the positive support for an interior x because L<R. Equality would force the score constant throughout the clipped interval. If clipped at a support boundary this contradicts g tending to zero there and log-affinity. If wholly interior, log-affinity of the piecewise polynomial forces it to be constant (an exponential equals a polynomial on an interval only for exponent zero), giving a plateau of width at least L, impossible. The same argument covers equality at a support endpoint. Thus the inequality is strict. Multiplication by exp(gamma x) and translation do not change the strict logarithmic curvature. The centered tilted convolution has its mean in the interior, so the determinant in Section 6 is strictly positive by the four-mark lemma.

(ii) |u|S tends to infinity. Put c_u=1/|u|. All k original macros are now capped at c_u. If s/c_u->infinity, the largest effective share tends to zero. The diffuse pruning and limit proof at these particular tilts applies with residual fraction one, giving Gaussian curvature and strict LC. Otherwise take a subsequence with s/c_u tending to a finite rho>=sqrt(k). Since s>=sqrt(r)->infinity, c_u->infinity and u->0. The k marked leaves have h_i/s->1/rho, while a_i/c_u->infinity, so their distance limits are full rate-one exponentials, all reflected in the same orientation if u>0. Their independent centered sum is a translate of a signed gamma density of shape k and rate rho. The remaining limit law nu is log-concave by Section 3.

For positive orientation (u<0) every other macro variable has a finite lower endpoint and admits all negative exponential moments, since it is a centered truncated exponential or an exponential on the positive half-line. The infinite independent sum retains this property: for each fixed negative parameter, the finitely many large lambda terms have finite moment generating functions, and the tail products are bounded by exp(C v^2 sum lambda_i^2) by the uniform small-parameter estimate in Section 3. Fatou on the L2-convergent sums proves finiteness. The Gaussian part also has these moments. For negative orientation reflect the argument. By the gamma curvature lemma in Section 5 the convolution density has strict log curvature at every interior point, including its centered mean zero. The four-mark lemma again gives the determinant limit of Section 6. (If nu is degenerate, the gamma alone has strict curvature.)

The regimes exhaust all subsequences, and in each the log-concavity determinant is eventually positive. Uniformity at all near-one saddles follows by contradiction. Combine with the increasing prefix and outer right LC/tail intervals exactly as in Section 6. This proves Theorem B.

## 8. Evidence and limits

Exact scalar replay [check_diffuse_gap56.py](../sims/check_diffuse_gap56.py): 430,948 cap-tail fraction inequalities and 1,000 seeded greedy grouping instances PASS. [DiffuseGap56.lean](../sims/DiffuseGap56.lean) checks five integer/natural scalar steps with strict Lean 4.36.0-rc2 --error=hasSorry, standard axioms only. No claim that these finite checks formalize the distributional, log-concavity or Fourier analysis.

The mathematical inputs are the nested-critical and spread-unit manuscripts at exact blobs 2f6483f622bb4573f8cafed39397f9c927b92906 and b4e20e86bbee06bfb5cb3229e6197976394b324b, and the finite macroscopic profile proof cc01f9befd36b8546bd6464c17ff94b6c6791221. The classical convolution/weak-limit closure of log-concave probability measures is used via Prékopa-Leindler; strict curvature here is proved directly, not assumed from that closure. Original scope: Vatter Conjecture 2.6, DMTCS 28:1 no.10, arXiv:2602.16355, unrestricted composition downset rank-unimodality. Independent proof review and external priority not cleared. The significant remaining asymptotic obstruction is a concentrated profile with a limiting uniform plateau or too few macros for the weighted Fourier envelope. Finite exceptions and unbounded alphabets also remain. No solved-original count changes.
