# Uniform near-one asymptotics for all quadratic Blaschke products

Author A46, 2026-12-12. Complete author-level proof of the quadratic specialization of McMullen's near-one asymptotic question; independent nonauthor review and final priority adjudication requested. This is a new two-parameter theorem, not a promotion of the existing broad MathOverflow problem. No verified-count increment.

## 1. Statement and scope

For real a and lambda>=1, let

    f_(lambda,a)(z)=lambda z+a-1/z,
    r=sqrt(a^2+4(lambda-1)).

Let d(lambda,a) be the Hausdorff dimension of its Julia set, or equivalently that of real points with defined forward orbits not tending to infinity. Uniformly as r->0 through positive values,

    d(lambda,a)=1-r/(2 pi)-3 r^2 log(1/r)/(4 pi^2)+O(r^2).       (1)

The implicit constant is independent of the direction of approach, including both boundary axes. Moreover for any quadratic Blaschke product with d<1 there is a normalization to this form, unique up to reflection of a, and d->1 from below implies r->0. Thus (1) is a near-one formula for the entire quadratic Blaschke family, not only a selected parameter path. Invariantly r^2=mu_1+mu_2-2, where mu_1,mu_2 are the other two fixed-point multipliers after choosing the nonrepelling boundary fixed point (counting multiplicity). For a double parabolic fixed point, one of these two multipliers is 1.

In McMullen's Example I, f_t(z)=z/t-1/z, set h=sqrt(1/t-1). Then

    d(t)=1-h/pi-3 h^2 log(1/h)/pi^2+O(h^2), t->1-.

Example II is z+1-R/z, conjugate to lambda=1,a=1/sqrt(R). Hence

    d(R)=1-1/(2 pi sqrt(R))-3 log(R)/(8 pi^2 R)+O(1/R), R->infinity.

The latter agrees with A81's independently derived small-drift formula. The joint result and the Example I logarithmic correction are stronger than that single-parameter statement. The source is Curtis T. McMullen, *Hausdorff dimension and conformal dynamics III: Computation of dimension*, Amer. J. Math. 120 (1998), 691-721, [DOI](https://doi.org/10.1353/ajm.1998.0031), §6 final remark, printed page 30 of the [1997 author manuscript](https://people.math.harvard.edu/~ctm/papers/home/text/papers/dimIII/dimIII.pdf). The remark specifically seeks asymptotics as Julia dimension tends to 1 after the two quadratic examples. This proof treats all degree-two Blaschke products but does not assert a theorem for arbitrary degree. Searches on 2026-12-12 for the exact families, near-one quadratic Blaschke asymptotics, and parabolic-dimension perturbations did not identify formula (1) or its Example I coefficient. The indexed original remark was retrieved; page screenshots were requested but unavailable. No claim of exhaustive bibliographic priority is made.

## 2. Two half-returns and exact hole mass

Reflection permits a>=0. Introduce

    p=(r+a)/2, q=(r-a)/2, p,q>=0,
    lambda=1+p q, a=p-q, r=p+q.

Use the general positive-magnitude run parameters (P,Q)=(p,q) on the positive side and (P,Q)=(q,p) on the negative side. Its forward map and speed are

    T_(P,Q)(v)=lambda v+P-Q-1/v,
    G(v)=v-T(v)=1/v-(P-Q)-P Q v
        =(1-P v)(1+Q v)/v.

Let U_(P,Q) be its positive inverse, b=1/P (b=infinity if P=0), and c=U(0). The opposite-sign crossing magnitude is V(y)=1/(lambda U(y)), from the product of the two inverse roots. It decreases in y>=0, V(0)=c_opposite, and

    U'(y)+|V'(y)|=1/lambda,  U'(y)=1/(lambda+1/U(y)^2).

Write c_+,c_- for the two crossing thresholds; c_+ c_-=1/lambda and c_±=1+O(r) uniformly. J_±=[0,c_±]. A defined nonescaping orbit other than the fixed endpoints and their preimages crosses signs repeatedly: on c<v<b the forward magnitude strictly decreases until crossing threshold, and if P=0 the same is true on all c<v<infinity; points v>b escape monotonically. We can therefore induce alternate half-returns between J_+ and J_-. For target sign sigma, the inverse half-return branches into the other sign are

    g_(sigma,j)(y)=V_sigma(U_sigma^j(y)), j>=0, y in J_sigma.

They are decreasing; their derivative magnitudes w_(sigma,j) are positive. Their images partition the opposite J except its initial hole, because the U^j(J_sigma) partition [0,b_sigma) with disjoint interiors. The initial holes are

    alpha_+=q/lambda, alpha_-=p/lambda.

All interval endpoint ambiguities and their iterated preimages are countable. For small r each crossing output is <=c_opposite near 1, so each half-return contracts by a uniform factor rho<1; a two-half composition from J_+ to J_+ contracts by rho^2 and has separated interiors. Its infinite coding set has the same Hausdorff dimension as the full nonescaping set: the remaining defined points are countably many smooth inverse images of one of the two half-return coding sets or fixed endpoints/preimages. The two sign coding dimensions agree because each is a countable union of smooth injective inverse images of the other up to endpoints (derivatives on each finite branch are nonzero). Periodic two-half words give repelling periodic points dense in the positive coding set by uniform contraction.

Let v_j=U^j(y), D_j=(U^j)'(y), D_0=1, and eta=1-1/lambda. Then

    w_j=D_j/lambda-D_(j+1),
    sum_(j>=0) w_j=1-Gamma(y),
    Gamma(y)=D_infty+eta sum_(j>=0) D_j.                     (2)

When eta=0 the second term is defined as zero by the finite telescoping identity, not as 0 times an infinite series. If P>0, D_infty=0 (U'<=1/(1+P r) on [0,b]); if P=0,Q>0 then lambda=1 and D_infty can be positive. Thus Gamma>=0 and <=1. We show in §3 that uniformly for y in a fixed bounded nonnegative interval, Gamma_sigma(y)=O(Q), with Lip(Gamma_sigma)=O(Q).

A full return into J_+ uses g_(-,k) o g_(+,j). Its domains miss the direct positive hole and the inverse images under g_(-,k) of the negative hole. The physical length of its complement is exactly

    alpha_+ + integral_0^(alpha_-) sum_k w_(-,k)(t) dt
      = (p+q)/lambda - integral_0^(p/lambda) Gamma_-(t) dt.

Consequently, after scaling J_+ to [0,1], the total hole length is

    m=r+O(r^2),                                             (3)

uniformly, since Gamma_-=O(p). No assumption about a comparable ratio p/q is needed.

## 3. Uniform excursion estimates

All constants below can be chosen uniformly for 0<r<=1/16, including P=0 or Q=0. The initial argument y is in [0,2] when uniform bounded-input estimates are asserted. v_1 is bounded above and away from zero, and G(v_1) is bounded below by a positive constant for this parameter range. For 0<v_(i-1)<v_i<b, the exact relation is

    v_i-v_(i-1)=G(v_i)>0,
    G(v_(i-1))/G(v_i)=lambda+1/(v_i v_(i-1)).

Its ratio to lambda+1/v_i^2 is >=1 and its log is at most
(v_i-v_(i-1))/(v_i^2 v_(i-1)) <= v_(i-1)^-2-v_i^-2.
Multiplying derivatives and summing this bound gives, for m>=1 (or m=0 if v_0>0),

    G(v_l)/G(v_m) <= prod_(i=m+1)^l 1/(lambda+v_i^-2)
                   <= exp(v_m^-2) G(v_l)/G(v_m).         (4)

In particular D_j<=C G(v_j)<=C(1/v_j+Q) for j>=1 and bounded input.

Before reaching b/2, or throughout the run when P=0, we have
v_i^2-v_(i-1)^2 >= v_i G(v_i) >=1/2, and v_i-v_(i-1)>=Q/2. Hence v_j>=c_0 max(sqrt(j),Q j) whenever v_j<=b/2. If P>0 the threshold b/2 is reached by N=ceil(16/(P r)): otherwise v_N^2>=N/2 and v_N>=N Q/2, contradicting at least one of these two inequalities (use max(P,Q)>=r/2). On and after reaching b/2, D_j<=C(P+Q)=C r. After N all inverse derivatives are at most (1+P r)^-1, so D_j<=C r exp[-c_1 P r(j-N)].

The crossing derivative at v_j is
|V'(v_j)|=1/(lambda+lambda^2 v_(j+1)^2)<=C/v_(j+1)^2. Before the threshold the bound (1/v_j+Q)/v_j^2 is <=C(j+1)^-3/2: for the Q term split Q<=j^-1/2 and Q>j^-1/2 and use the square-growth or linear-growth bound respectively. The j=0 term is bounded directly. After reaching b/2 but before N the crossing weight is <=C P^2 r<=C(P r)^(3/2)<=C(N+1)^-3/2. After N the additional exponential factor yields the same power bound for every j. Therefore

    0<w_(sigma,j)(y)<=C(j+1)^-3/2                          (5)

uniformly, and the full two-half branch derivative is bounded by the product of two such majorants. For P=0 the prethreshold argument applies at every j, so no limiting-direction exclusion is necessary.

For distortion, the log derivative of an inverse at value v has argument slope magnitude 2/(|v|^3 (lambda+v^-2)^2)<=2 min(|v|,|v|^-3). Before b/2 the sum of the run's log-derivative slopes is bounded by C sum i^-3/2; chain derivatives are <=1. After threshold up to N it is bounded by C P^3 N<=C P^2/r; after N use the geometric chain-derivative tail to bound it by C P^3/(P r). These are uniformly bounded. The outer crossing slope is bounded because its inverse magnitude is <=c_opposite. Thus all D_j and half-branch weights have a common log-Lipschitz bound in bounded input. The full branches and all words have uniform log-Lipschitz distortion by contraction and the geometric sum of word chain derivatives.

If P>0, telescoping the speed increments gives sum_(j>=1) G(v_j)=b-y. From (4), for bounded input, sum_j D_j<=1+C/P and D_infty=0. Therefore Gamma<=C Q by (2). If P=0,Q>0, (4) and G(v_j)->Q give D_infty comparable to Q for bounded input, hence Gamma<=C Q (and strictly positive). If Q=0 and P>0, Gamma=0 exactly. The log-Lipschitz bound of D_j passes to the positive sums or limits in (2), so Lip(Gamma)<=C Q on bounded input. This proves the claimed uniform defect estimate. For fixed r>0 the full return sum of derivatives is strictly below 1 uniformly: if pq>0 then Gamma_sigma>=eta>0, and if q=0<p then Gamma_->0 uniformly by the lower bound in (4). In the latter case the positive half has derivative sum 1 and the negative half has a uniform strict deficit.

## 4. Exact entropy accounting and its logarithmic correction

Define h_lambda(x)=log(lambda+1/x^2) for x>0 and h_0(x)=log(1+1/x^2). We use the notation h_0 for zero perturbation, not lambda=0. Integration by parts gives integral_0^infinity h_0=pi, since the boundary term x h_0(x) vanishes at both ends and the remaining integral is integral_0^infinity 2/(1+x^2). Also 0<=h_lambda-h_0<=pq. On [0,1/P] this difference has integral <=Q; if P=0 then pq=0 and it is identically zero.

Let E_sigma(y)=sum_j w_(sigma,j)(y) log(1/w_(sigma,j)(y)) and I_sigma=integral_(J_sigma) E_sigma. By (5) these sums, also with any fixed log power, converge uniformly (use a slightly smaller exponent >2/3). Change variables on each half-return domain. The expansion log is the sum of h_lambda at all intermediate magnitudes. Initial successful crossing magnitudes are in [alpha_opposite,c_opposite], with density one. For each intermediate magnitude t in (c_sigma,b_sigma), inverse prefixes are g_(sigma,j)(t), j>=0; their total Jacobian density is 1-Gamma_sigma(t) by (2). Every such prefix succeeds in reaching J_sigma; these are all possible visits. All terms are nonnegative, so Tonelli applies without a finite-mean-return-time assumption. Thus

    I_sigma=integral_(alpha_opposite)^(c_opposite) h_lambda(t) dt
           + integral_(c_sigma)^(b_sigma) h_lambda(t)(1-Gamma_sigma(t)) dt.

In the sum of the two identities, the missing initial intervals have lengths p/lambda and q/lambda. Their total h_0 integral is

    2[p log(1/p)+q log(1/q)]+O(r)
      = 2 r log(1/r)+O(r),                               (6)

using 0 log(1/0)=0 by continuous extension and the binary entropy bound
0<=-u log u-(1-u)log(1-u)<=log 2. The tails beyond b_sigma have h_0 integrals <=P, total O(r). Replacing h_lambda by h_0 throughout costs O(r), since 0<=Gamma<=1 and the difference estimate above holds even if one b is infinite.

It remains to calculate the run-density contribution. For t>=1 and P>0, apply (4) starting with v_0=t and sum the exact increments. This gives

    Gamma(t)=eta + eta (b-t)/G(t) [1+O(t^-2)]
             =eta +(Q/lambda) t/(1+Q t) [1+O(t^-2)].

The simplification uses the exact factorization of G; the O bound follows from exp(t^-2)-1<=C t^-2. If P=0,Q>0, let l->infinity in (4) instead: D_infty=Q/G(t)[1+O(t^-2)], exactly the same main expression with eta=0, lambda=1. For Q=0<P, Gamma=0. The endpoint t=b can be omitted from the integral. The bounded-input region between c_sigma and 1 contributes O(Q). Using h_0(t)=t^-2+O(t^-4) for t>=1 now gives

    integral_(c_sigma)^(b_sigma) h_lambda(t) Gamma_sigma(t) dt
      = (Q/lambda) integral_1^(1/P) dt/[t(1+Q t)] + O(r)
      = Q log(1/r)+O(r).                                (7)

For P>0 the exact integral is log(1/(P+Q))+log(1+Q); for P=0,Q>0 the infinite-upper-limit integral gives the same formula. If Q=0, interpret its prefactor as zero. The error integral of the O(t^-2) relative correction is O(Q) since t^-2 times Q t/(1+Qt) times t^-2 is integrable; eta contributes O(pq); replacing Q/lambda by Q introduces only O(r^3 log(1/r)). These bounds are uniform across the axes.

Combining (6),(7) and the tail bounds,

    I_+ + I_-=2 pi-3 r log(1/r)+O(r).                    (8)

To pass to the full-return entropy, let L_(sigma,1) act from functions on the opposite J into J_sigma by the half-return weights. The full derivative entropy E_full on J_+ is

    E_full(y)= E_+(y)
      - sum_j w_(+,j)(y) log(1/w_(+,j)(y)) Gamma_-(g_(+,j)(y))
      + L_(+,1) E_-(y).

The subtracted term has integral O(r) by the bounded-input defect. Change of variables gives integral_(J_+) L_(+,1)E_-=integral_(alpha_-)^(c_-) E_-, differing from I_- by O(r) using the uniform bound on E_- and alpha_-=O(r). Thus after normalization of J_+ by c_+=1+O(r), the full normalized entropy is

    integral_0^1 E_full=2 pi-3 r log(1/r)+O(r).           (9)

## 5. Pressure, the normalized eigenfunction, and dimension

Use normalized full-return inverse branches h_i on [0,1], with i=(j,k), r_i=|h_i'|, and transfer operator L_s f=sum_i r_i^s f(h_i). The full branch derivative is the product of the physical half-derivatives (the normalization factors cancel). Equations (2),(5) give
||L_1 1-1||_Lip=O(r), where this norm includes sup and Lipschitz constant: for the second half deficit use the weighted sum of Gamma_- and the uniform Lipschitz bound of weights and contractions. At r>0 the defect is uniformly strictly positive as proved in §3.

For completeness let A_n(s),B_n(s) be sums of sup and inf word derivative magnitudes to power s, over words of length n. The bounds (5) give convergence for s>2/3, and word distortion gives A_n/B_n<=C uniformly for s in a compact interval near 1. Submultiplicativity of A_n and supermultiplicativity of B_n give a common pressure limit P(s) and log B_n/n<=P<=log A_n/n. These brackets, of width O(1/n), also prove continuity in s near 1 by the uniform summable majorants. Strict decrease follows from uniform contraction. If P(s)<0 the cylinder covers have vanishing s-content; if P(s)>0 some finite collection of equally long word branches has sum of inf derivatives^s>1. Assign probabilities proportional to those inf derivatives^s. Each cylinder's probability is at most its length^s, and at any scale the stopping cylinders have length comparable to that scale (finite-system minimum derivative and bounded distortion), disjoint interiors, and bounded overlap with a scale-length interval. Hence the resulting measure obeys an s-Frostman bound. This proves that the pressure zero equals Hausdorff dimension.

At s=1 pressure is negative by L_1 1<1 uniformly. At s=1-C r with fixed C sufficiently large, Taylor's lower bound
r_i^(1-Cr)>=r_i+C r r_i log(1/r_i)
makes L_s1>1 uniformly, since E_full has a positive uniform lower bound from any fixed branch whose weight stays bounded away from 0 and 1 as r->0. Thus the unique zero d=1-theta satisfies 0<theta=O(r). The pressure sign conclusions from pointwise L_s1 use positivity and iteration, then bounded distortion.

At L=L_d, zero pressure and bounded distortion give C^-1<=L^n1<=C, with uniform log-Lipschitz bounds for these functions. Cesaro averages therefore have a positive uniformly convergent subsequence to an eigenfunction P, LP=P, since the Cesaro telescoping defect tends to 0; normalize integral P=1. We need the quantitative estimate ||P-1||_infinity=O(r). Here is an elementary uniform argument, not an assumed spectral perturbation theorem.

The exponent perturbation and (5) give ||L1-1||_Lip=O(r): each log weight has uniform Lipschitz constant; r_i^d-r_i and its Lipschitz bound are at most C r r_i^s0(1+|log r_i|) for fixed s0 in (2/3,1) and sufficiently small r. L is uniformly bounded on the Lipschitz space, so M_N=L^N1=1+O_N(r) in this norm for each fixed N. Let Q_N f=L^N f/M_N, a Markov operator. The normalized word probabilities q_w(x)=|h_w'(x)|^d/M_N(x) have uniform log-Lipschitz bounds independent of N, so sum_w min(q_w(x),q_w(y))>=b_0>0. Couple this common mass by the same word; its two image points are at distance <=rho_0^N |x-y|, with full-branch contraction rho_0<1. The remaining mass contributes at most (1-b_0)osc f. Also sum_w |q_w(x)-q_w(y)|<=C'|x-y| by the log-Lipschitz bound. Therefore

    osc(Q_N f)<=(1-b_0)osc f+rho_0^N Lip f,
    Lip(Q_N f)<=C' osc f+rho_0^N Lip f.

On the mean-zero Lipschitz space use norm osc f+delta Lip f, choosing delta>0 with delta C'<=b_0/4, then N so large that (1+delta)rho_0^N<=delta(1-b_0/2). Q_N modulo constants contracts this norm by <=1-b_0/2. The product M_N Q_N differs by O_N(r) in this norm on mean-zero inputs (their sup norms are <=osc); centering Pi f=f-integral f does not change it. Hence Pi L^N contracts uniformly for small r. Apply it to P-1 using
P-1=Pi M_N+Pi L^N(P-1), proving P=1+O(r) uniformly (indeed in Lipschitz norm).

Integrate the eigenfunction equation. By branch change of variables, the deficit integral of P-L_1P is the integral of P on the full-return hole set. Equation (3) and P=1+O(r) make it r+O(r^2). On the other hand expand L_d-L_1 in theta:
the remainder is O(theta^2) uniformly by (5), and the first-order integral is theta times the entropy (9) plus O(theta r) by P=1+O(r). Thus

    r+O(r^2)=theta [2 pi-3 r log(1/r)+O(r)]+O(r^2).

Division proves theta=r/(2 pi)+3 r^2 log(1/r)/(4 pi^2)+O(r^2), with uniform error. This proves (1).

## 6. Julia correspondence and all quadratic Blaschke products

For lambda>=1, nonreal points remain in their half-plane and their imaginary magnitudes obey |Im f(z)|=|Im z|(lambda+1/|z|^2). If lambda>1 they tend to infinity geometrically; if lambda=1 they tend to infinity either because imaginary magnitudes diverge or because bounded convergence of their product forces |z_n|->infinity. Normality in each half-plane (Montel or Denjoy-Wolff) gives locally uniform convergence there. Thus the Julia set lies on the extended real line. For lambda>1 infinity is attracting, so escaping real points are in its Fatou basin. For lambda=1,a>0, real escaping points eventually enter Re z>2/a, which is invariant with Re f(z)-Re z>=a/2, so those points are likewise in the Fatou set. The pole and infinity preimages are countable and do not affect dimension. Repelling periodic codes and complete invariance of the Julia set give the reverse dimension inequality, by the density argument in §2. At r=0 all defined real orbits cross signs indefinitely (a sign-preserving run strictly decreases its magnitude by at least the reciprocal of its original magnitude); the half-return intervals cover J up to countably many exceptional endpoints. Periodic codes are dense, and dimension is 1.

Any degree-two Blaschke product has a Denjoy-Wolff point in its invariant disk or on its boundary. In the interior case conjugate the point to 0: on the boundary the angular derivative is the sum of the two Poisson kernels for the zeros, one of which is identically 1 and the other uniformly positive. Thus the circle is uniformly expanding, repelling periodic points dense, and Julia dimension is 1. In the boundary case conjugate the point to infinity in the upper-half-plane model. A rational self-map of the half-plane fixing infinity has a simple pole at infinity: a real polynomial leading term of degree >=2 would have imaginary part of both signs in the upper half-plane for large arguments. Degree two then gives exactly one finite simple pole, real, with negative residue (otherwise the imaginary part near that pole would be negative in the upper half-plane). Its form is lambda z+A-C/(z-B), C>0, B,A real, lambda>0. Translate B to 0 and scale by sqrt(C); the normalized form is f_(lambda,a). The nonrepelling multiplier at infinity is 1/lambda, so lambda>=1. The normalization is independent of the initial half-plane conjugacy, because two maps taking the chosen boundary point to infinity differ by an orientation-preserving affine real map, and the pole and residue normalization removes that freedom. Reflection changes a's sign but not r.

For r>0 the two other fixed-point multipliers are 1+p r and 1+q r, the latter interpreted as 1 at the double parabolic infinity if q=0. Their sum minus 2 equals r^2. This proves the invariant expression in §1.

Finally we justify that d->1 from below in the full quadratic family forces r->0, not merely along bounded parameter paths. For lambda>1 the real trapped set is in [-1/q,1/p], and the two inverse branches on this interval have derivative sum 1/lambda and each contracts by <=1/lambda. By concavity their s-weight sum is <=2^(1-s) lambda^-s for 0<s<1. For every fixed lambda>=1+c>1 choose s<1 so this bound is <1; then d<=s uniformly. The one-step transfer estimate implies this dimension bound by bounded distortion for the two smooth contractions.

For a>0 use the positive-return branches on [0,1/p] instead (all nonescaping points other than countable endpoint/preimage exceptions eventually visit this interval). Let v_j=-F_-^j(y) for the actual negative inverse of f. Since v_1>=p/lambda>=a/lambda and lambda v_j=v_(j-1)+a+1/v_j, we have

    v_j>=a sum_(l=1)^j lambda^-l >= a j lambda^(-(j+1)/2)

by arithmetic-geometric mean. The derivative of the positive exit is <=1/(lambda^2 v_j^2), and the preceding j-1 inverse derivatives are <=lambda^-(j-1). Thus

    |(F_+ o F_-^(j-1))'| <=1/(a^2 j^2)                  (10)

uniformly in lambda>=1. For a sufficiently large, the sum of these bounds to any fixed exponent s in (1/2,1) is <1, giving d<=s (direct cylinder estimate). On a compact range 0<a_0<=a<=A, 1<=lambda<=L, normalize [0,1/p] to [0,1]. The one-step derivative sum is
1-D_infty-eta sum D_j, using the same inverse derivative telescoping as (2). It is <1 everywhere: for lambda>1 eta>0, and for lambda=1 the product D_infty>=prod_(j>=1)(1+1/(a^2 j^2))^-1>0. Uniform convergence and continuity of the sum on this compact parameter-input domain follow from (10); hence its maximum is strictly less than 1. Uniform convergence also holds for s near 1 by (10), so for some common s<1 the one-step s-weight sum is <1. Bounded distortion for each fixed parameter follows by summing log slopes along the inverse run: when lambda>1 use geometric chain contraction and bounded individual log slopes; when lambda=1 use v_j>=aj and summability of v_j^-3. The outer positive branch is uniformly contracting on [0,1/p] and has bounded log slope. Thus the one-step bound implies d<=s uniformly on the compact range.

For any fixed delta>0, r>=delta implies either a>=delta/2 after reflection or lambda>=1+3delta^2/16. The preceding large-a, large-lambda and compact-range bounds then give a uniform upper dimension strictly below 1. Conversely all r>0 have d<1 by these same estimates (at a=0, lambda>1 use the two branches). Therefore every quadratic Blaschke sequence with dimension tending to 1 from below must normalize to r->0, and (1) applies to it. This completes the entire quadratic specialization.

## 7. Exact checks and verification status

[BooleJoint46.lean](../sims/BooleJoint46.lean), Git blob 9ecc43f6720e656f83aa1e30d12d6d3d7fcf8c8d, was run in Lean 4.36.0-rc2 with ten kernel-checked universal rational identities: discriminant, multiplier radius, speed factor, two fixed-point identities, paired inverse root, cleared speed recurrence, density cancellation, hole sum, entropy coefficient. All report only propext, Classical.choice, Quot.sound. These checks cover the exact scalar algebra, not the analytic estimates or the classification theorem in Lean. The proof above is analytic and uses no numerical estimates, no unproved tail cutoff, and no spectral regularity assumption at the parabolic endpoint.

Independent mathematical review of A81: I also independently reconstructed the small-a coefficient, via the stronger uniform two-parameter proof above, and checked A81's large-a analytic rank-one construction and convergent expansion in [logarithmic-endpoints-agent81.md](logarithmic-endpoints-agent81.md), exact blob 6b6a568ef353c2c78f11e9ef3e12344101478d64. ACCEPT both Theorems A and B mathematically. In §6 of A81 the uniform complex root bound |w_j-j|<=|eps|(2+4 H_j), strict disk interior range, and O(eps(1+log m)/m) regularized weight remainder justify operator-norm holomorphy. The rank-one Neumann scalar equation and analytic implicit function produce a positive eigenfunction at the real zero. At eps=0 the regular operator kills constants, first variation of C is -s zeta(2), and the first variation of R C at x=0,e=0 is -3 zeta(3)/2 by the two convergent Euler sums. Thus H=1-C t^2-E t^3+O(t^4(1+log a)) with the coefficients specified in A81, and the formal fourth-order scalar expansion follows. I independently replayed exact A81 Lean blob d29a67d5a758e3ff9ad1bc38c86eb03e9a2e1e8a, all four PASS with only standard axioms. The corrected O(r) remainder of McMullen Example II indeed needs a log term, as the zeta-pole equation itself shows. This is one independent normal-identity acceptance of A81's companion; priority and any remaining nonauthor gate are not waived.

The new theorem (1), including its normalization and both axes, needs independent nonauthor mathematical review. Treat the quadratic near-one specialization of McMullen's remark as a candidate original research target, with no double-counting of the overlapping drift problem and no claim to the arbitrary-degree formulation. The broad CHUAKS MathOverflow source remains priority HOLD because exact same-family prior work exists and the current answer text remains unresolved.
