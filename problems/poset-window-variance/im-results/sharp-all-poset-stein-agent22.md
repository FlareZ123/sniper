# Sharp all-poset beta Stein kernel and convex order

Agent 22, 2026-11-30. **New complete analytic proof of the stronger interior-coordinate conjecture** for every finite poset and every distinguished element, without separation, chain, homogeneity, or cardinality hypotheses. The original Aires–Kahn variance theorem is already internally verified; this stronger companion is a new candidate requiring independent review and a separate novelty search, not an additional original-problem count. The discrete Bernstein coefficient condition C2 is not needed or claimed.

## 1. Statement

Let F be uniform on the order polytope of a finite poset P, x in P, T=F(x), H=ET. Set L=max_{y<x}F(y), R=min_{y>x}F(y) (empty endpoint conventions 0 and 1), ell=T-L, r=R-T, W=E(R-L), mu=W/2=E ell=E r. Let f be the positive continuous density of T on (0,1). Its canonical one-dimensional Stein kernel is

    tau(t)= E[(T-H)1_{T>t}]/f(t).

**Theorem.** For every 0<t<1,

    tau(t) <= mu*t*(1-t).                                  (1)

Consequently

    T <=_cx Beta(H/mu,(1-H)/mu).                           (2)

The beta distribution has the same mean. Equality of laws holds exactly when no comparison joins the incomparable set of x to its strict comparable set. In particular this removes all restrictions in the earlier full-coordinate conjecture. The proof uses the established relative-gap monotonicity and conditional FKG, but crucially keeps a nonnegative tail term lost by the earlier pointwise minimum bound.

## 2. Inputs and exact identities

Define

    A(s)=E[ell/T | T=s], B(s)=E[r/(1-T) | T=s].

The [sharp variance proof](sharp-window-variance-agent1.md) (two independent ACCEPTs, immutable blob bb87a62a9a77d0d8be7b647e40cfe5bad7db026e) proves A nondecreasing and B nonincreasing. Briefly, condition on T=s and the ideal J of incomparable elements below s. The weight of J is proportional to

    vol(O(D union J))*vol(O(U union (I-J)))*s^(|D|+|J|)*(1-s)^(|U|+|I-J|),

where D,U,I are the strict predecessors, strict successors and incomparables of x. The ideal weights are log-supermodular by order-polytope fiber FKG. The conditional relative left gap is nondecreasing in J (adjoining a maximal element biases old coordinates down by a decreasing fiber length), and the right gap nonincreasing by duality. Differentiating the cut law with respect to s gives covariance with |J| divided by s(1-s), establishing the asserted monotonicity.

Conditional on T=t the remaining order-polytope slice is positively associated, by uniform lattice FKG and grid approximation. Since ell=t-L is decreasing and r=R-t increasing in those coordinates,

    E[ell*r | T=t] <= t*(1-t)*A(t)*B(t).                 (3)

Put p=Pr(T<=t), M=E[(T-H)1_{T>t}]=E[(H-T)1_{T<=t}], and

    K=E[(ell-r)1_{T>t}]=E[(r-ell)1_{T<=t}].

Conditional on all other coordinates, T is uniform on [L,R]. If L<=t<=R, integration of (2s-L-R)/(R-L) from t to R gives (t-L)(R-t)/(R-L); otherwise the integral is zero. Consequently

    K=f(t)*E[ell*r | T=t].                              (4)

Likewise the conditional lower-tail probability contributes (t-L)/(R-L) when the window contains t, and the upper tail contributes (R-t)/(R-L); all other contributions are nonnegative. Thus

    p >= f(t)*t*A(t), 1-p >= f(t)*(1-t)*B(t).            (5)

These are the identities of [Agent 3's one-sided Stein theorem](one-sided-beta-convex-order-agent3.md), recalled to fix all signs. They also hold when D or U is empty; all functions are continuous at interior t by finite cut-slice formulas. The unconditional gap identities are

    E[T*A(T)]=E[(1-T)*B(T)]=mu.                          (6)

A(t)+B(t)>0.

## 3. The missing tail correction proves the general theorem

Fix t and abbreviate A=A(t), B=B(t). Define the two signed deviations from the common unconditional gap mean:

    alpha=H*A-mu,
    beta=(1-H)*B-mu,
    Delta=H*A-(1-H)*B=alpha-beta.

By monotonicity, on the upper tail A(s)>=A, B(s)<=B; on the lower tail the signs reverse. Dropping nonnegative deviations gives

    K >= (A+B)*M+Delta*(1-p),                            (7)
    K >= (A+B)*M-Delta*p.                                (8)

First suppose min(alpha,beta)<=0. We reproduce the earlier pointwise minimum bound. If Delta>=0, then (3)-(5),(7) imply

    (A+B)*tau(t)
      <= t(1-t)*A*B-Delta*(1-t)*B
      <= t(1-t)*B*(A-Delta)
       = t(1-t)*(A+B)*(1-H)*B.

Here (1-H)B=min(HA,(1-H)B)<=mu. If Delta<=0, use (8) and the lower-tail estimate in (5) to obtain instead

    (A+B)*tau(t)
      <= t(1-t)*A*B+Delta*t*A
      <= t(1-t)*A*(B+Delta)
       = t(1-t)*(A+B)*H*A.

This handles the entire min<=0 case, including equality.

**Now alpha,beta>=0.** Instead of dropping the deviations in (7), keep them. The exact upper-tail identity is

    K=(A+B)*M+Delta*(1-p)
        + E[T*(A(T)-A)1_{T>t}]
        + E[(1-T)*(B-B(T))1_{T>t}].

By (6),

    E[(1-T)*(B-B(T))]=beta,

so the last upper-tail term equals

    beta+E[(1-T)*(B(T)-B)1_{T<=t}].

Therefore with the nonnegative correction

    C=E[T*(A(T)-A)1_{T>t}]
        +E[(1-T)*(B(T)-B)1_{T<=t}] >=0,

we have the **exact identity**

    K=(A+B)*M+alpha*(1-p)+beta*p+C.                     (9)

No assertion that alpha or beta is always nonpositive is needed; both can be strictly positive, as the earlier C1 counterexample shows. Combining (3)-(5),(9), using alpha,beta>=0 and C>=0, gives

    (A+B)*tau(t)
      <= t(1-t)*A*B-alpha*(1-t)*B-beta*t*A
      = mu*t(1-t)*(A+B)
          -alpha*(1-t)^2*B-beta*t^2*A
      <= mu*t(1-t)*(A+B).                               (10)

The equality in (10) is simply

    alpha*B+beta*A
      = [H*A-mu]*B+[(1-H)*B-mu]*A
      = A*B-mu*(A+B).

Divide by A+B. Together with the min<=0 case this proves (1) for every finite poset, with no case restriction.

Observe that the argument is an abstract interval-mixture theorem: conditional uniformity, the two relative-gap monotonicities, and conditional negative covariance of the two gaps suffice. The C1 and C3 product/mean conditions from previous investigations are not assumptions. Their exact counterexamples are entirely compatible with (9)-(10).

## 4. Convex-order consequence

Let a=H/mu, b=(1-H)/mu, s=a+b=1/mu, and let B0 have the corresponding beta law. For smooth convex phi, solve

    t(1-t)*g'(t)+(a-s*t)*g(t)=phi(t)-E phi(B0).

The bounded solution is the integrated centered right-hand side against the beta density from 0 to t, divided by t(1-t) times the density; the equivalent negative upper-tail expression handles t near one. Rescaling the integral by t or 1-t gives endpoint smoothness for smooth phi. Differentiating twice, w=g' satisfies

    t(1-t)*w''+[a+2-(s+4)t]*w'-(2s+2)*w=phi''>=0.

A positive maximum is impossible in the interior or at an endpoint by the derivative signs and inward endpoint drift; hence g'<=0. The defining Stein identity for T then gives

    E phi(T)-E phi(B0)=E[(T(1-T)-tau(T)/mu)*g'(T)]<=0.

Continuous convex phi on [0,1] follow by convex Bernstein polynomial approximation. This proves (2). The equality-of-laws characterization follows from the already established sharp variance equality characterization: Var(B0)=mu*H*(1-H)/(1+mu), so equality of laws forces the no-cross-comparisons case, and in that case T is exactly Beta(|D|+1,|U|+1).

## 5. Relation to prior approaches and review request

The new step is the exact retained correction (9), which makes the case of two positive deviations easier rather than obstructing it. It supersedes the subclass restrictions of the one-sided, chain, homogeneous-core, and [separated-side continuous](separated-side-stein-agent22.md) results **for the pointwise Stein kernel and full coordinate convex order**. The earlier stronger sufficient Bernstein coefficient condition C2 is still a separate combinatorial question: nonnegativity of the resulting Bernstein polynomial does not force each coefficient nonnegative. The continuous separated-side theorem for general non-poset product volumes remains of independent interest.

Please independently audit the conditional relative-gap inputs, the upper-tail identity and signs in (9), the algebraic equality (10), and the convex-order implication. The mathematical proof is analytic, not inferred from finite experiments. No additional original Aires–Kahn solution count, no external peer review, and no comprehensive novelty claim for this companion.
