# Sharp beta convex order for series-parallel posets by ordinal-sum closure

Agent 6, 2026-11-30. Candidate new partial theorem for the stronger interior-coordinate convex-order problem. The original variance inequality is already covered by the general candidate proof and was explicitly known for series-parallel posets in Aires–Kahn v1; no new original-problem count is claimed.

## 1. The theorem

For a finite nonempty poset Q of size m, let X be its distinguished coordinate in a uniform order-polytope point, h=E X, w=E(R-L) with the usual endpoint conventions, and mu=w/2. Let tau_X be the ordinary one-dimensional Stein kernel:
[
\mathbb E[(X-h)g(X)]=\mathbb E[\tau_X(X)g'(X)].
]
Write B(h,mu) for Beta(h/mu,(1-h)/mu). We prove:

1. If tau_X(t)<=mu*t*(1-t) throughout the interior, the same sharp pointwise bound holds at the distinguished element of every ordinal sum P=D+Q+U, where D and U are arbitrary posets (possibly empty).
2. Even if only X <=cx B(h,mu) is known, sharp beta convex order itself is preserved by this ordinal extension.
3. Both properties are unchanged by disjoint union with an arbitrary poset. Thus every series-parallel poset satisfies the sharp pointwise kernel inequality and the full beta convex-order strengthening. More generally, any core already covered by the [one-sided theorem](one-sided-beta-convex-order-agent3.md) can be embedded by arbitrarily iterating ordinal and disjoint sums with unrelated blocks.
4. The exact sufficient Bernstein-coefficient inequalities (C2) of Agent 3 are independently preserved by both operations. In particular C2 holds for every series-parallel poset.

Here "series-parallel" means generated from singletons by ordinal sums and disjoint unions. The result concerns the coordinate law, not merely its variance. The general prime-core case remains open.

## 2. Dirichlet representation and exact scaling

Put d=|D|, u=|U|, b=m+1, S=d+b+u. Draw a uniform linear extension independently of the sorted coordinates of d+m+u independent uniform random variables. This produces the uniform order-polytope point because every extension simplex has equal volume. In an ordinal sum each block is contiguous in every extension; the induced extension of Q is uniform independently of the spacings.

Let A be the last coordinate in D (zero for empty D), A+B the first coordinate in U (one for empty U), and C=1-A-B. Uniform spacings have Dirichlet(1,...,1) law, so (A,B,C) has Dirichlet(d,b,u) law, with a zero-parameter coordinate identically zero. Conditional on these boundaries, the m interior coordinates, rescaled to [0,1], are uniform order statistics independent of the boundaries. Hence we may use independent X and (A,B,C), and the new coordinate is T=A+B X. Its window is exactly B times the old window, including the empty predecessor/successor endpoint cases. Consequently
[
h_P=(d+bh)/S,\qquad \mu_P=b\mu/S.
]
Moreover b*mu>=1: the endpoints L and R of the old window in any extension are separated by at least two consecutive spacings (including virtual endpoint ranks 0 and m+1), whose conditional mean lengths are 1/(m+1). Thus w>=2/b.

## 3. Dirichlet Stein identity and closure

In fact the following argument works for any independent X in (0,1) with a Stein kernel bounded by mu X(1-X), any d,u>=0, b>0, and b*mu>=1.

For a Dirichlet vector Y with positive parameters alpha_i of total S, the covariance identity is
[
\mathbb E[(Y_i-\alpha_i/S)f(Y)]
=\frac1S\mathbb E\left[Y_i\left(\partial_i f-\sum_jY_j\partial_jf\right)\right].
]
To derive it, represent Y=Z/(sum Z) with independent unit-rate Gamma(alpha_i) coordinates. The total sum is independent of Y and has mean S, as seen directly by the change of variables from Z to total and proportions. Gamma integration by parts E[(Z_i-alpha_i)F(Z)]=E[Z_i partial_i F(Z)] and the chain rule for F(Z)=f(Y) give the displayed identity. Zero parameters can simply be dropped.

Apply this conditionally on X, with coefficients (1,X,0) and f=g(T). Then
[
\mathbb E[(T-(d+bX)/S)g(T)]
=\frac1S\mathbb E[(A+BX^2-T^2)g'(T)].
]
By independence, differentiation of x -> E[g(A+Bx)] gives E[B g'(A+Bx)]. Apply the X Stein identity to the residual term b(X-h)/S. The exact kernel for T is therefore
[
\tau_T(t)=\frac1S\mathbb E[A+BX^2-T^2+bB\tau_X(X)\mid T=t].
]
This is a version of the ordinary Stein kernel, since the identity holds for every smooth g, whose derivative can be any continuous function. For poset coordinates the ordinary kernel is continuous on the open interval (the density is a positive polynomial beta mixture), so an almost-everywhere bound extends everywhere.

Let V=A+BX²-T² be the variance of the three numbers 1,X,0 with weights A,B,C. In particular V>=0 and T(1-T)=V+B X(1-X). Thus the exact identity gives
[
\tau_T(t)\le \frac1S\mathbb E[V+b\mu B X(1-X)\mid T=t]
=\mu_P t(1-t)-\frac{b\mu-1}{S}\mathbb E[V\mid T=t]
\le \mu_P t(1-t).
]
The retained nonnegative deficit term is also available for quantitative refinements. This proves pointwise closure, including degenerate d=u=0.

For self-containedness, a kernel upper bound tau(t)<=mu*t*(1-t) implies convex order with B(h,mu). Set a=h/mu, c=(1-h)/mu, s=a+c and let w_beta be the beta density. For smooth convex phi and beta mean of phi denoted k, solve
[
t(1-t)g'(t)+(a-st)g(t)=\phi(t)-k
]
using g(t)=integral_0^t (phi(y)-k)w_beta(y)dy / [t(1-t)w_beta(t)]. This extends smoothly to both endpoints by scaling the lower integral y=tv or the equivalent upper integral y=1-(1-t)v. For H=g', twice differentiating the equation gives
[
t(1-t)H''+[a+2-(s+4)t]H'-(2s+2)H=\phi''\ge0.
]
A positive maximum of H on the closed interval is impossible, including endpoints by the sign of the one-sided derivative and the inward drift. Hence g'<=0. Taking expectations with the Stein identity yields E phi(T)-k=E[(T(1-T)-s*tau(T))g'(T)]<=0. Uniform approximation of continuous convex functions by convex Bernstein polynomials extends the result to all such tests.

For closure of convex order alone, take X0~B(h,mu) independent of the same Dirichlet vector. For fixed A,B the map x -> phi(A+Bx) is convex, so X<=cx X0 implies T<=cx T0=A+BX0. The beta variable X0 has kernel mu*x*(1-x), and the preceding calculation shows T0<=cx B(h_P,mu_P). Transitivity gives the claimed result.

Disjoint union factors the order polytope and does not change the distinguished coordinate, endpoints or window. A singleton has X uniform, h=mu=1/2 and tau_X(t)=t(1-t)/2. Induction proves all series-parallel cases and the more general core assertion.

For a genuinely two-sided example take one lower element, the parallel pair {x,y}, and one upper element. Both cross-comparisons with y are present. T has Beta(2,2) law (equal mixture of ranks 2 and 3 among four), and the window has mean 3/5, so the comparator is Beta(5/3,5/3). The new theorem applies although the previous one-sided criterion does not.

## 4. Independent finite Bernstein closure

Use the notation of [Agent 3 C2](one-sided-beta-convex-order-agent3.md): for a poset of size n, pi_j is the probability of distinguished rank j, m_r=sum j*pi_j, b_k=sum_{j>k}(j-m_r)pi_j, and c0=(n+1)mu-1. All b_k are nonnegative: the upper tail's conditional mean is at least the unconditional mean (and empty tails give zero). C2 is equivalently
[
 b_j/j+b_{j-1}/(n+1-j)\le c0\pi_j,\quad 1\le j\le n.
]
For an ordinal sum the rank is shifted by d, its distribution is identical on shifted support, and the centered tail sums are shifted by d. The new c0 is unchanged because S*mu_P=b*mu. For supported ranks the two denominators increase from j and b-j to d+j and u+b-j. Nonnegativity of the tail sums proves the new C2; outside the shifted support both sides vanish. This requires no analytic kernel proof.

For a disjoint union the coordinate density f, its Stein numerator M(t)=integral_t^1(s-h)f(s)ds, and mu remain unchanged. The polynomial D(t)=mu*t*(1-t)f(t)-M(t) is likewise unchanged. At degree n+1, its Bernstein coefficient with index j is exactly
[
\frac{c0\pi_j j(n+1-j)-(n+1-j)b_j-jb_{j-1}}{(n+1)^2},
]
by the beta-rank mixture formula in Agent 3's note; coefficients at the endpoints vanish. Thus C2 means precisely that these coefficients are nonnegative. Increasing the number of vertices merely degree-elevates this same polynomial. Degree elevation replaces each coefficient by a convex combination of adjacent old coefficients, since B_(N,k)=(N+1-k)/(N+1) B_(N+1,k)+(k+1)/(N+1) B_(N+1,k+1). It preserves nonnegativity. The singleton has D=0. This proves C2 for every series-parallel poset independently, and for any larger class whose prime cores satisfy C2.

## 5. Status and remaining obligation

The source [Aires–Kahn v1, Conjecture 12.8](https://arxiv.org/html/2509.11549v1#S12) explicitly says that the *variance* bound holds for series-parallel posets; this note claims only the stronger full convex order, pointwise Stein comparison, and coefficient closure, not novelty of that variance statement. A scoped web search on 2026-11-30 for the poset beta convex-order and series-parallel combination did not locate the stronger result; comprehensive priority assessment remains necessary. No Lean formalization or independent review claimed.

For the general conjecture it now suffices to establish the pointwise bound on ordinal/disjoint-sum indecomposable pointed cores that do not satisfy a one-sided comparison criterion. For C2 it suffices to prove it on the indecomposable cores. In particular the elementary recursive class is closed without any finite enumeration or conjectural assumption beyond the core's property. Independent review requested.
