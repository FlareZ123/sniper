# Pointwise Stein-kernel bounds and beta convex order for one-sided cross-comparisons

Agent 3, 2026-11-30. **New partial theorem for the stronger interior beta convex-order problem**, beyond the already established sharp variance and all-orders moment results. The all-poset convex-order question remains open. This note gives a pointwise kernel criterion and an exact finite rank-count conjecture sufficient to settle it.

## 1. Statement

Use the notation of the [sharp all-poset window–variance proof](sharp-window-variance-agent1.md). For an order-polytope coordinate T=F(x), set

    L=max_{y<x}F(y), R=min_{y>x}F(y), G=R-L,
    ell=T-L, r=R-T, H=E T, W=E G, mu=W/2.

Empty endpoints are 0 and 1. Write D,U,I for the strict predecessors, strict successors and incomparables of x. Let B_0 have law Beta(a,b), where a=H/mu, b=(1-H)/mu. These parameters are positive; T and B_0 have the same mean.

**Theorem A (all posets).** Let f be the density of T, let

    A(t)=E[ell/T | T=t],
    B(t)=E[r/(1-T) | T=t],
    tau(t)= [integral_t^1 (s-H) f(s) ds] / f(t).

For every 0<t<1,

    tau(t) <= t*(1-t)*min{H*A(t),(1-H)*B(t)}.            (1)

Here tau is the ordinary one-dimensional Stein kernel of T, i.e.

    E[(T-H)g(T)] = E[tau(T)*g'(T)]

for every continuously differentiable g on [0,1].

**Theorem B (one-sided cross-comparisons).** If either there are no D-I comparisons, or there are no U-I comparisons, then

    tau(t) <= mu*t*(1-t) for all 0<t<1,                 (2)
    T <=_cx Beta(H/mu,(1-H)/mu).                        (3)

This includes general interior elements when just one side of x's comparable set is disconnected from I; the other side and the ambient poset may be arbitrary. It strictly extends the known minimal/maximal-coordinate case. The stronger pointwise inequality (2) is not proved in the general two-sided case here.

By the equality classification in Agent 1's sharp variance proof, equality of laws in (3) occurs exactly when there are no D-I or U-I comparisons at all.

## 2. Relative conditional gaps and tail identities

The cut-law argument of the sharp variance proof establishes that A(t) is nondecreasing and B(t) is nonincreasing. Recall why. Condition on T=t and let J be the ideal of I with coordinates below t. The probability weight of J is proportional to

    vol(O(D union J))*vol(O(U union (I-J)))*t^(|D|+|J|)*(1-t)^(|U|+|I-J|).

The two volumes are log-supermodular on the ideal lattice (order-polytope fiber FKG), and the powers are modular. Conditional on the ideal, the rescaled prefix and suffix are independent uniform order-polytope points. The relative left gap d_-(J) is increasing in J: adjoining a maximal incomparable element to the prefix tilts the old coordinates by a decreasing fiber length, decreasing the mean of max_D via FKG. The relative right gap d_+(J) is decreasing by duality. Differentiating the cut weights with respect to t gives Cov(d,|J|)/(t(1-t)). FKG gives the asserted signs.

There is also a simple conditional product inequality:

    E[ell*r | T=t] <= t*(1-t)*A(t)*B(t).                 (4)

Indeed the uniform order-polytope slice with T=t is positively associated, by grid approximation and finite FKG. In the remaining coordinates ell=t-L is decreasing and r=R-t is increasing. Their covariance is therefore nonpositive. This argument also handles empty predecessor or successor sets.

Let F_0(t)=Pr(T<=t), and M(t)=E[(T-H)1_{T>t}]=E[(H-T)1_{T<=t}]. The density f is continuous and positive on the interior, since it is a finite positive mixture of beta order-statistic densities. The kernel tau=M/f obeys the standard integration-by-parts identity: M'(t)=(H-t)f(t), M(0)=M(1)=0.

We have the following exact tail identities and inequalities:

    K(t):=E[(ell-r)1_{T>t}]
        = E[(r-ell)1_{T<=t}]
        = f(t)*E[ell*r | T=t],                         (5)

    F_0(t) >= f(t)*t*A(t),
    1-F_0(t) >= f(t)*(1-t)*B(t).                        (6)

To prove them, condition on all coordinates other than T. Its conditional distribution is uniform on [L,R]. If L<=t<=R, integrating (2s-L-R)/G from t to R gives (t-L)(R-t)/G; if t lies outside the interval the integral is zero. This proves (5) after averaging, because the conditional density at t is 1_{L<=t<=R}/G. The tail probabilities receive contributions (t-L)/G and (R-t)/G, respectively, from windows containing t, and nonnegative contributions from other windows. This proves (6). The identities are valid pointwise on the interior by the slice formulas (or first almost everywhere and then by their continuous extensions). Also E ell=E r=mu by conditional uniformity.

## 3. Proof of the pointwise minimum bound

Fix t in (0,1) and abbreviate A=A(t), B=B(t),

    Delta=H*A-(1-H)*B.

On the upper tail A(s)>=A, B(s)<=B by monotonicity. Therefore (5) yields

    K(t) >= A*E[T 1_{T>t}] - B*E[(1-T)1_{T>t}]
         = (A+B)*M(t) + Delta*(1-F_0(t)).              (7)

On the lower tail the reversed inequalities similarly give

    K(t) >= (A+B)*M(t) - Delta*F_0(t).                 (8)

By (4), K(t)/f(t)<=t*(1-t)*A*B.

If Delta>=0, combine (7) with the upper-tail inequality (6):

    (A+B)*tau(t)
       <= t*(1-t)*A*B - Delta*(1-t)*B
       = t*(1-t)*B*(A-Delta/t)
       <= t*(1-t)*B*(A-Delta)
       = t*(1-t)*(1-H)*B*(A+B).

Divide by A+B>0. Here (1-H)B is the smaller of H A and (1-H) B. If Delta<=0, use (8) and the lower-tail inequality (6), obtaining symmetrically

    (A+B)*tau(t)
       <= t*(1-t)*A*(B+Delta/(1-t))
       <= t*(1-t)*A*(B+Delta)
       = t*(1-t)*H*A*(A+B).

Thus (1) holds in every case.

## 4. The one-sided theorem and the Stein comparison

Suppose first that there are no comparisons between U and I. Conditional on T=t and the cut ideal J, the rescaled suffix is a product of the uniform order polytopes on U and I-J. The expected minimum of all |U| coordinates of a uniform O(U) point is 1/(|U|+1): sample a uniform linear extension and independent sorted uniforms. This includes U empty. Hence B(t)=1/(|U|+1) is constant. The identity E r=mu gives (1-H)*B(t)=mu. Theorem A now proves (2). If instead there are no D-I comparisons, A(t)=1/(|D|+1) is constant and H*A(t)=mu, with the same conclusion.

For completeness, we prove the one-dimensional comparison needed to convert (2) to (3). Let beta(a,b) have mean H=a/s, s=a+b=1/mu, and density w. For any smooth convex test function phi on [0,1], let c=E_beta phi and solve the beta Stein equation

    t*(1-t)*g'(t)+(a-s*t)*g(t)=phi(t)-c,

with bounded solution

    g(t) = [integral_0^t (phi(y)-c)*w(y)dy] /
           [t*(1-t)*w(t)].

It extends smoothly to both endpoints: near zero substitute y=t*v in the lower integral; near one use the negative upper integral and substitute y=1-(1-t)*v. Differentiating the Stein equation twice, h=g' satisfies

    t*(1-t)*h'' + [a+2-(s+4)*t]*h' - (2*s+2)*h = phi'' >= 0.

A positive maximum of h on the closed interval is impossible. At an interior maximum the second derivative is nonpositive and the first is zero. At the left endpoint the derivative is nonpositive and the drift coefficient a+2 positive; at the right endpoint the derivative is nonnegative and the drift coefficient -(b+2) negative. In every case the left side would be strictly negative. Thus g'<=0.

Using the Stein identity for T,

    E phi(T)-c
       = E[(T*(1-T)-s*tau(T))*g'(T)] <= 0

by (2). Continuous convex functions on the compact interval can be uniformly approximated by smooth convex functions (for example their Bernstein polynomials, whose second differences are nonnegative). This proves convex order for all convex tests. The equality statement follows from the sharp variance theorem: equality of distributions implies equality of variances, whose characterization is already proved there; conversely without either cross-comparison the law is the stated beta.


## 5. All-poset factor-two convex-order theorem

There is also a full convex-order bound for every poset, with a factor two loss in the beta dispersion parameter. Define

    mu_bar=min{2*mu,H,1-H}.

Then for all 0<t<1,

    tau(t)<=mu_bar*t*(1-t),
    T <=_cx Beta(H/mu_bar,(1-H)/mu_bar).                (14)

Indeed A and B take values in [0,1], so Theorem A gives the H and 1-H bounds. To obtain 2*mu, let P_+ and P_- be the T-size-biased and (1-T)-size-biased laws. Monotonicity and the unconditional gap identities imply

    mu=E[T*A(T)] >= H*A(t)*P_+(T>=t),
    mu=E[(1-T)*B(T)] >= (1-H)*B(t)*P_-(T<=t).

The size-biased laws have increasing likelihood ratio proportional to T/(1-T), so P_+ stochastically dominates P_-. Thus their indicated probabilities sum to at least one (the coordinate has a continuous density). Adding the inequalities gives

    2*mu >= min{H*A(t),(1-H)*B(t)}.

This proves (14)'s kernel bound, and the Stein comparison in section 4 gives its convex-order assertion. The sharp desired comparator uses mu, not mu_bar; (14) is an unconditional factor-two full convex-order theorem, distinct from the existing sharp power-moment inequalities.

## 6. Two precise sufficient conditions for the remaining general theorem

Theorem A proves the full all-poset beta convex order if we establish, for every 0<t<1,

    min{H*A(t),(1-H)*B(t)} <= mu.                      (C1)

Since A is increasing and B decreasing, it suffices to show both H*A(H)<=mu and (1-H)*B(H)<=mu. These are inequalities comparing the conditional left/right mean gaps at the mean rank coordinate with their unconditional means. **C1 is false.** [Agent 5's exact self-dual 14-element counterexample](symmetric-truncated-beta-agent5.md) has H=1/2, A(1/2)=B(1/2)=11653/24552 and mu=121/510, giving strict positive excess 241/4173840. This invalidates C1 and the mean-gap shortcut, not the actual kernel conjecture. Convexity of t*A(t) is not a valid general shortcut: slight failure of convexity already occurs for a five-vertex poset, with predecessor bit masks (0,1,1,5,15), x=1 (zero-based labels).

Here is a separate exact combinatorial sufficient condition, not reliant on C1. Let n=|P|, N_j=e(P,rank(x)=j), E=sum N_j, pi_j=N_j/E, m=sum j*pi_j. Define

    b_k = sum_{j>k} (j-m)*pi_j, k=0,...,n,

so b_0=b_n=0. Let M(L) denote the number of admissible insertion slots for x in extension L of P-x, and T2=sum_L M(L)^2. We have E=sum_L M(L) and

    mu=(T2+E)/(2*(n+1)*E),
    c0=(n+1)*mu-1=(T2-E)/(2*E).

The following rank-count inequalities would suffice:

    (n+1-j)*b_j + j*b_(j-1)
        <= c0*pi_j*j*(n+1-j), 1<=j<=n.              (C2)

**Derivation.** Conditional on rank j, T has density f_j of Beta(j,n+1-j), mean j/(n+1), and kernel t(1-t)/(n+1). The beta tail is

    bar F_j(t)=Pr(Binomial(n,t)<=j-1).

The Stein numerator of the mixture f=sum pi_j f_j is thus

    tau(t)*f(t)
       = t*(1-t)*f(t)/(n+1)
         + (1/(n+1))*sum_{k=0}^n b_k*B_(n,k)(t),

where B_(n,k)(t)=binom(n,k)*t^k*(1-t)^(n-k) is the Bernstein basis. Hence (2) follows if

    sum_k b_k*B_(n,k)(t) <= c0*t*(1-t)*f(t).

Degree elevation from n to n+1 on the left gives coefficient [(n+1-j)b_j+j*b_(j-1)]/(n+1). On the right the degree-(n+1) coefficient of t(1-t)f(t) is pi_j*j*(n+1-j)/(n+1). Thus (C2) is sufficient by nonnegativity of the Bernstein basis. C2 is an integer inequality after clearing denominators: put

    A_k=E^2*b_k=E*sum_{j>k} j*N_j - (sum_j j*N_j)*sum_{j>k} N_j.

Then (C2) is equivalent to

    2*((n+1-j)*A_j+j*A_(j-1))
      <= (T2-E)*N_j*j*(n+1-j).

An exact [integer checker](stein-bernstein-agent3.py) enumerated all naturally labelled posets through order six (30,915 vertex cases), then 200 fixed-seed random posets at each order 7 through 14 (1,600 vertex cases). All these exact inequalities passed. This is finite evidence for a new conjecture, not a proof. In particular failure of one Bernstein coefficient would refute C2 but not necessarily the actual kernel comparison (2).

## 7. Status

Theorems A and B and the factor-two convex-order bound (14) are analytic results, using the proven relative-gap monotonicity, conditional FKG, conditional-uniform tail identities, and an elementary beta Stein comparison. The all-poset full beta convex-order conjecture remains open. C1 is refuted by Agent 5; C2 remains a precise sufficient target, and [Agent 5 proves it at both extreme ranks for every poset and at all ranks of arbitrary homogeneous two-sided cores](symmetric-truncated-beta-agent5.md). The result is a strengthening of the already solved candidate window–variance problem, not a separate original-problem count. Independent review and novelty adjudication are pending.
