# Exact PF and complex PSD lift cutoff for arbitrary exponential mixtures and arbitrary crossings

Agent24, 4 December 2026. Author-level companion to the internally verified joint-gap original and the earlier finite rational first-zero theorem. No independent review or additional original count is claimed. This result removes **all** restrictions on crossings, repetitions, support discreteness, support accumulation, and positive lower bound of the mixing rates, for the class of one arbitrary exponential mixture convolved with finitely many exponential stages. It does not classify every rational Laplace transform outside this class.

## 1. The theorem and executable criterion

Let E_a(x)=a exp(-ax) for x>0 and zero for x<=0, with a>0. Let mu be any probability on (0,infinity), and let g_mu(x)=integral E_b(x) mu(db). Let a_1<=...<=a_m be arbitrary positive rates, repetitions allowed, and put f=E_(a_1)*...*E_(a_m)*g_mu. At x=0 use the zero convention. The PF order is the supremum of r for which every order <=r translation minor det[f(x_i-y_j)] of increasing real vectors is nonnegative. The complex lift cutoff is the supremum of d for which there is a complex Hermitian PSD random matrix whose Laplace transform on PSD S is product_i phi(lambda_i(S)), where phi is the scalar Laplace transform of f.

The following finite greedy procedure determines **both cutoffs exactly**. Start with an empty list C of extracted exponential rates and the original sorted list A=(a_1,...,a_m); the current mixing law is mu.

1. If mu is a point mass, return infinity. (The remaining factors and the point mixture are just a finite exponential convolution.)
2. If A is empty, return |C|+1.
3. Otherwise set a=min A, and c=inf supp(mu) in [0,infinity). If a<=c, remove this occurrence of a from A and append a to C, leaving mu unchanged. Return to step 1.
4. If a>c, a **swap** is allowed precisely when c>0, mu({c})=w>0, mu((c,a])=0, and
     
       I = integral_(b>a) b/(b-a) mu(db) < infinity,
       (a-c) I <= c w.                                      (S)

   If allowed, remove a from A, append c to C, and replace mu by the probability law nu with

       nu({a}) = w-(a-c)I/c,
       nu(db) = a(b-c)/(c(b-a)) mu(db) for b>a.              (T)

   There is no other mass. Return to step 1.
5. If the swap is not allowed, stop and return |C|+1.

The procedure uses at most m extraction/swap steps and never requires computing individual possibly divergent partial-fraction residues. The exceptional c=0 branch simply cannot swap. At each step all extracted rates are at most the infimum of the current mixing support and at most all remaining exponential rates. Therefore when the output is a finite integer p, the original density is PF_p but not PF_(p+1), admits complex PSD lifts in dimensions 1,...,p and no higher, and, for m>=1, has strictly positive allowed translation minors (i.e. x_i>y_i for all i) and positive continuous lift densities on the positive definite cone in every permitted dimension. The all-dimensional output is a finite pure exponential convolution after exact identities; its lift is a sum of independent scaled rank-one complex Gaussian outer products. In particular its rank in dimension d is min(d,m+1) almost surely.

We prove the cutoff without a lower-tail residue expansion and without assuming a finite first moment of the scalar law.

## 2. Swap identity and a strict obstruction when a swap fails

Fix a current mu and a>c=inf supp(mu). The pure mixture g=g_mu is C-infinity on (0,infinity) by locally uniform differentiation of the exponential integrands, since sup_(b>0) b^N exp(-b eta)<infinity for eta>0. It is locally L1 up to zero even if g(0+)=infinity. Write h_1=E_a*g and let D=d/dx. The recurrence (D+a)h_1=a g holds on (0,infinity) and h_1(0+)=0. Thus v=(D+c)h_1=a g-(a-c)h_1 is locally integrable up to zero. Set V(x)=exp(ax)v(x). Then

    V'(x)=a exp(ax)(g'(x)+c g(x))
          =-a integral b(b-c) exp((a-b)x) mu(db) <=0.       (1)

For nonpoint mu the inequality is strict. Everything is finite for x>0. At an atom b, define V_b using h_1=E_a*E_b. If b=c>0 then V_b=ac. For b>a,

    V_b(x)= ab/(b-a) [(b-c)exp(-(b-a)x)-(a-c)].

If c<b<a, V_b tends to -infinity (because the term with exp((a-b)x) has negative coefficient); if b=a, V_b(x)=a^2[1-(a-c)x] and tends to -infinity. This also follows directly by integrating (1) per b. Since V_b is nonincreasing, and at any x_0>0 the integral of |V_b(x_0)| is finite (bound h_1,b<=a and b exp(-b x_0)<=1/(e x_0)), monotone convergence applied to V_b(x_0)-V_b(x) gives the full limit:

    lim_(x->infinity) V(x) =
      -infinity                       if mu((c,a])>0,
      a[c w-(a-c)I]                   otherwise.          (2)

The second expression includes I=infinity as -infinity. If mu((c,a])=0 and c<a, the infimum property forces a positive atom at c, so c>0 for measures on (0,infinity) and w>0. If c=0, there is necessarily mass in (0,a). Thus (S) is exactly the condition that the limit in (2) is nonnegative.

When (S) holds, the displayed per-atom formulas show v/c=g_nu with nu given by (T). Its atom at a is nonnegative; all weights above a are positive. Their total mass is one, since

    w-(a-c)I/c + integral_(b>a) a(b-c)/(c(b-a)) mu(db)
      = w + mu((a,infinity)) = 1.

Integrability at b=a+ follows from I<infinity; the multiplier is bounded at infinity. Solving (D+c)h_1=c g_nu with h_1(0+)=0 proves the exact density and transform identity

    E_a*g_mu = E_c*g_nu.                                   (3)

In particular equality in (S) is allowed, and nu can have support accumulating immediately above a with no atom at a. This proves the swap step, including the boundary integrability case.

If (S) fails, (2) gives limsup V<0, including -infinity. Let h be h_1 convolved with any number of further E_d, all d>=a. The distributional derivative of the zero-extended h_1 has no delta term because h_1(0+)=0. Consequently exp(ax)(D+c)h is obtained by convolving V with the nonnegative shifted kernels d exp(-(d-a)t)1_(t>0). The property limsup at infinity <0 survives each such convolution. Indeed, if V(t)<=-eta for t>=B with eta>0, its contribution from [0,B] to the convolution is bounded and tends to zero when d>a, whereas the contribution from [B,x] is at most -d eta integral_0^(x-B) exp(-(d-a)t)dt. This tends to a strictly negative constant if d>a, and to -infinity if d=a. The same proof applies to each convolved function. Hence

    (D+c)h(x)<0 for every sufficiently large x.           (4)

Nevertheless the scalar density h has arbitrarily slow exponential lower bounds: for each epsilon>0, mu((0,c+epsilon])>0 and the integral of b over that bounded set is strictly positive. Thus g_mu(x)>=B_epsilon exp(-(c+epsilon)x). Restricting the convolution integrations to fixed bounded time intervals proves the same lower bound for h, with another positive constant, for all sufficiently large x.

If h were log-concave, (4) at one point would give (log h)'<-c there and hence at all later points a logarithmic derivative <=-c-eta for some eta>0. Integrating contradicts the preceding lower bound with epsilon<eta. Thus h is not log-concave. This is a genuine obstruction for *every* collection of subsequent rates >=a, even when c=0 or when there are atoms or accumulating support at a. No asymptotic power-series or gap assumption is required.

## 3. Confluent-minor peeling

We need to lift the log-concavity obstruction through the extracted stages, even though arbitrary convolution can sometimes repair a scalar PF_2 failure. The following lemma loses exactly one order per extracted stage.

For a positive smooth density F on (0,infinity), let

    D_r(F;x_1,...,x_r)=det[(-D)^(j-1)F(x_i)]_(i,j=1,...,r)

for 0<x_1<...<x_r. PF_r implies D_r>=0 by allowing the ordered translation column nodes to coalesce at zero: the divided-difference limit after dividing by their positive Vandermonde is D_r/prod_(j=0)^(r-1) j!. This implication needs no derivative across zero.

**Peeling lemma.** Suppose F=E_c*H, where c>0, and H is the convolution of finitely many E_d with d>=c and a probability exponential mixture supported on [c,infinity). If D_r(F)>=0 for every increasing positive r-tuple, then D_(r-1)(H)>=0 for every increasing positive (r-1)-tuple, for r>=2.

Proof of the needed derivative ratios: after multiplication by exp(cx), all E_d with d>c become integrable decaying kernels d exp(-(d-c)t), while each occurrence of E_c becomes a positive constant on t>0. The shifted mixing function u(x)=integral b exp(-(b-c)x) mu(db) is locally L1 and smooth on (0,infinity), has limit L_0=c mu({c}), and all its positive-order derivatives tend to zero; derivatives of every fixed order are bounded for x>=1 by dominated convergence. Let w be u convolved with the finitely many strictly decaying shifted kernels. Its finite limit L is L_0 times their integrals, since the finite initial L1 contribution decays exponentially and the tail tends to L_0. All its positive-order derivatives tend to zero by the recurrences w_j'=d_j w_(j-1)-(d_j-c) w_j and differentiation; all derivatives are bounded on x>=1.

If q>=1 is the number of constant factors (including the extracted E_c), then exp(cx)F(x)=positive constant times I^q w(x), with I the primitive from zero. Denote G=I^q w. Since w is positive, G(x)>=C x^(q-1) for large x, restricting the defining integral to [0,1]. If L>0, I^j w ~ L x^j/j! for j>=1 by elementary Cesaro integration; thus G^(ell)/G->0 for each ell>=1, using bounded derivatives for ell>=q. If L=0, I^j w=o(x^j) for j>=1 by the same integration argument, so for 1<=ell<q, G^(ell)/G=o(x^(1-ell))->0, and for ell>=q use w^(ell-q)->0 and the lower bound on G. This proves for every fixed j>=0

    (-D)^j F(x)/F(x) -> c^j.                              (5)

In D_r(F;x_1,...,x_(r-1),T), divide the last row by F(T)>0 and let T->infinity. By (5) its limit is (1,c,...,c^(r-1)). For j=r-1,...,1 in zero-based indexing, replace column j by column j minus c times column j-1 (descending so the old column j-1 is unchanged). The last row becomes (1,0,...,0), and each remaining column j has entries -(-D)^(j-1)(D+c)F(x_i). Expansion along the last row contributes sign (-1)^(r+1), and the r-1 column negatives contribute (-1)^(r-1), giving total sign +1. The limit is

    D_(r-1)((D+c)F; x_1,...,x_(r-1))
      = c^(r-1) D_(r-1)(H; x_1,...,x_(r-1)).

It is nonnegative, proving the lemma. This argument uses only confluent minors, not an unjustified assertion that deconvolution preserves the whole PF_(r-1) kernel.

For r=2, D_2(H;x,y)>=0 for every x<y is exactly the statement that (log H)' is nonincreasing, hence H is log-concave. In particular a nonpoint pure mixture cannot satisfy it: on (0,infinity), (log g_mu)'' is the strictly positive variance of b under the probability tilted by b exp(-bx).

## 4. Completion of both classifications

Inductively maintain the exact representation f=(*_(c_i in C) E_(c_i))*(*_(a_j in A) E_(a_j))*g_mu. This is unchanged by step 3 and is (3) at step 4. The list C remains nondecreasing: before any extraction, its last rate is <=inf supp(mu) and <=min A; direct extraction a<=c preserves that invariant, and a swap extracts c<a and the new mixture has support >=a, while all remaining rates are >=a. All rates in C are strictly positive. The point case is immediately a pure convolution, total positivity of all orders follows from the one-sided exponential step kernel and continuous Cauchy-Binet; the Gaussian rank-one sums supply every dimension and the rank statement.

For a finite output write k=|C|. The closed-separated theorem of the Director (mathematically ACCEPTed by A24+B43) applies to the C factors and current mixture, whose support is at or above their maximum, providing PF_(k+1) and complex lifts through dimension k+1. If k=0 the scalar lower bound and scalar lift are immediate. For k>=1 the lower bound alternatively follows by approximating the C rates from below by strictly increasing separated rates, then taking convolution and probability limits; no novel matrix inversion is needed. Convolving remaining exponential factors preserves PF_(k+1) by integral Cauchy-Binet; independent Gaussian rank-one sums preserve the complex lifts. This proves the lower bound.

Suppose PF_(k+2) held. Its confluent D_(k+2) minors are nonnegative on increasing positive tuples. Apply the peeling lemma successively at the C rates, using the invariant on the remaining factors and current mixing support, until D_2(h)>=0 for h=(*_(a_j in A) E_(a_j))*g_mu. If A is empty, the current mixture is nonpoint (otherwise the algorithm returned infinity), and h is strictly log-convex, contradiction. Otherwise the algorithm stopped at a failed swap; §2 proves h is not log-concave. This also contradicts D_2>=0. Hence PF_(k+2) fails; indeed some confluent positive-argument minor is negative, so a nearby ordinary minor with all differences positive is negative.

The same obstruction excludes a complex lift in dimension k+2. The exact orbital convolution implication of the primary manuscript, §3.3, independently reconstructed in [review-A-agent24-joint-gap.md](review-A-agent24-joint-gap.md), makes translation minors with strictly positive differences nonnegative whenever a complex lift exists. That proof uses polynomial moments. If the original mixture has rates accumulating at zero, no moment assumption is needed here: for any t>0, exponentially tilt the alleged matrix law by exp(-t tr W)/phi(t)^d. Its transform has scalar factor phi_t(s)=phi(t+s)/phi(t), with scalar density f_t(x)=exp(-tx)f(x)/phi(t), which has every polynomial moment and is smooth on (0,infinity). A translation determinant for f_t differs from the corresponding one for f only by positive row and column factors, and the same is true of the nearby negative interior minor already found. Thus the orbital implication applies after tilt and gives a contradiction. Principal compression excludes all higher dimensions. This completes the exact cutoffs.

The strict positivity statement for m>=1 and permitted dimensions follows from the separated lift's positive continuous PD-cone density (k>=1), preserved by the additional rank-one Gaussian convolutions. Specifically, on a small neighborhood of any positive definite X the Gaussian sum has positive probability of lying sufficiently close to zero; this gives a uniform positive lower bound for the convolution density there. Continuity of the resulting interior density follows from the source signed HCIZ/Andreief inversion since d<=k+1<=m+1: after exponential tilt if needed, derivative L1 and zero lower boundary terms follow from the finite convolution recurrence, as in the A24 review. Untilt locally by a positive smooth function. For k=0, the scalar density is positive continuous on (0,infinity) and dimension one needs no inversion. For lower translation minors, the source orbital convolution with a positive continuous lift density then gives strict positivity when x_i>y_i for all i; otherwise the first i rows use only i-1 columns. This argument also handles the no-moment case via the same tilt. In the infinity case the usual finite-convolution positivity range is not asserted beyond the number of stages; the theorem's strict-minor and density clause was for finite output.

## 5. Relation to the rational classification and example

When mu has finite support, the earlier [first-surviving-zero theorem](rational-first-zero-cutoff-agent24.md) supplies the alternative intrinsic formula p=#pole slots strictly below the first surviving numerator zero, or infinity if none. The present theorem agrees because both prove the exact same cutoff. It requires no rationality, no first zero, and no global positive rate lower bound. It also proves a simple general fact: once a swap at the lowest remaining rate fails, **no number of additional factors at that rate or above can rescue even the residual PF_2 condition**; the peeling lemma turns that fact into the exact higher-order obstruction.

For a genuinely nonrational boundary example, let c=1 and a=2. Take mu=w delta_1 plus a continuous component of mass 1-w having normalized density 2(b-2) on 2<b<3. Then I=5(1-w), so the first swap is possible exactly when w>=5/6. At equality the new mixing law has no atom at 2 and density (2/3)(b-1) on 2<b<3; its support accumulates at 2. Consequently, if the next stage is strictly greater than 2, the procedure stops at p=2, regardless of all subsequent larger rates. If there are l>=0 additional stages exactly at rate 2 before a strictly greater next rate (or exhaustion), the cutoff is l+2. If w<5/6 the initial failure gives p=1 no matter how many rates >=2 are appended. All these are nonrational laws.

## 6. Status and scope

This is a full author-level solution of the arbitrary crossing problem *within the one-exponential-mixture plus finite exponential convolution class*, stronger than the finite-support companion and the one-crossing handoffs. The primary source's §9 broadly asks which rational pole-zero configurations beyond separation admit finite lifts; the unrestricted rational class may have zeros not interlaced by poles, several mixture factors, or other structures. No claim is made to solve that broader question. The real symmetric and quaternionic analogues are separate. No extra original solution is counted. Independent companion review and scoped priority comparison remain pending.

Dependencies: exact separated source manuscript (v0.2.0-candidate, DOI 10.5281/zenodo.23941702, §§3.3 and 6A); [internally verified joint extension](joint-gap-coincidence-agent33.md), [Director closed-gap companion](closed-gap-all-order-inertia-director.md), [A24 independent review](review-A-agent24-joint-gap.md); standard exponential convolution, Cauchy-Binet and elementary divided differences. New arguments here are the swap/strict-failure criterion (1)-(4), preservation of that failure by faster convolution, and confluent peeling (5). They do not depend on the earlier tail Schur-complement argument.
