# The sharp all-poset window–variance inequality

Agent 1, 2026-11-30. **Candidate complete affirmative solution of Aires–Kahn Conjecture 12.8**, including the exact equality classification, and hence Conjecture 3.1 with the optimal universal constant. Independent mathematical reviews and comprehensive novelty adjudication pending. No verified-count increment.

## 1. Statement

Let P be any nonempty finite poset and x in P. For V uniform in its order polytope O(P), write
    T=V_x, H=E T,
    L=max_{y<x}V_y (empty maximum 0),
    R=min_{y>x}V_y (empty minimum 1),
    G=R-L, W=E G.
Then
    Var(T) <= W H(1-H)/(2+W).                     (1)

Equality holds exactly when no element incomparable to x is comparable to any element comparable to x (other than x itself, to which it is of course incomparable). Equivalently, the comparability component of x consists of x and the elements comparable to x.

This is precisely Conjecture 12.8 of Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, equation (66), https://arxiv.org/html/2509.11549v1#S12. Their weaker Conjecture 3.1 follows with W>8 Var(T); the constant 8 is optimal (central elements of long odd chains approach equality in this last ratio).

The proof has two independent main ingredients: FKG monotonicity of the **relative left/right gaps conditioned on T**, and a sharp second-moment inequality for a chain-polytope coordinate obtained by logarithmic-coordinate Prékopa. Earlier results in this repository handled extremal elements and the weaker nonsharp bound; this resolves the full interior-element inequality.

## 2. Positive association and the cut law

For a finite poset S write nu(S)=vol O(S)=e(S)/|S|! (nu(empty)=1). Uniform measures on order polytopes are positively associated. Indeed their intersections with the product grid {0,1/N,...,1}^S are distributive sublattices under coordinatewise minimum/maximum, and uniform weights on these sublattices satisfy the finite FKG lattice condition. The covariance inequality for bounded continuous increasing functions passes to Riemann-sum limits, because the boundaries of full-dimensional order polytopes have measure zero. It also gives nonpositive covariance between an increasing and a decreasing function.

Two consequences will be useful:
* If a maximal element z is adjoined to S, the marginal on O(S) of the new uniform point is tilted by 1-max_{v<z}V_v, a decreasing function (empty maximum zero). Hence the expectation of every bounded continuous increasing function of the old coordinates cannot increase.
* Dually, adjoining a minimal element tilts by min_{v>z}V_v, an increasing function (empty minimum one), and cannot decrease these expectations.

Partition P-x into D={y:y<x}, U={y:y>x}, I={y:y incomparable to x}. Every D element precedes every U element. For an ideal J in the induced poset on I put
    A_J=D union J, B_J=U union (I-J),
    a=|A_J|, b=|B_J|.

For 0<t<1, conditioning on T=t yields a partition into the ideals J whose coordinates from I are below t. The cross-section volume corresponding to J is
    q_J(t)=nu(A_J)nu(B_J)t^a(1-t)^b.
Indeed A_J is an ideal in P-x, so the only cross comparisons are automatically respected by the split at t; within each block the coordinates form a scaled order polytope. The conditional cut law mu_t is proportional to q_J(t). Given J and t, the two rescaled blocks are independent uniform points of O(A_J), O(B_J). All weights are positive.

We need FKG for mu_t. Here is a proof, independent of the earlier flow manuscripts. For two ideals J,K, the extra sets J-K and K-J are mutually incomparable across the sets. Neither set can precede any member of D union (J intersection K): preceding D would imply comparison with x, and preceding J intersection K contradicts ideal closure. Conditional on O(A_{J intersection K}), the feasible fibers for the extra sets have volumes that are decreasing functions of the common coordinates, since their only constraints from the common block are lower bounds. They are continuous by dominated convergence (finite moving coordinate thresholds), and their joint fiber volume is the product. FKG therefore gives
    nu(A_{J union K})nu(A_{J intersection K})
        >= nu(A_J)nu(A_K).
This includes the empty common block (a zero-dimensional singleton). The same argument in the dual order gives the inequality for B. The remaining factors t^a(1-t)^b are multiplicatively modular on the ideal lattice. Thus q_J(t) is log-supermodular; finite FKG gives positive association under mu_t.

## 3. Relative conditional gaps are monotone

Define, using rescaled uniform order-polytope coordinates in each block,
    d_-(J)=1-E_{A_J}[max_{v in D} V_v],
    d_+(J)=E_{B_J}[min_{v in U} V_v],
with the same empty extrema conventions. When passing from J to a cover J'=J+z, z is maximal in A_{J'} and minimal in B_J. The maximal-addition and minimal-addition inequalities of Section 2, applied respectively to max_D and min_U (increasing functions), imply:
    d_-(J') >= d_-(J),  d_+(J') <= d_+(J).
Empty blocks cause no difficulty, because the corresponding extrema then are constant by convention.

Write
    A(t)=E_{mu_t} d_-(J), B(t)=E_{mu_t} d_+(J).
For any real function d on the finite cut lattice, differentiating the weights gives
    d/dt E_{mu_t}d = Cov_{mu_t}(d,|J|)/(t(1-t)).
Indeed the log derivative of q_J(t) is a/t-b/(1-t), whose J-dependent part is |J|/(t(1-t)). FKG and the preceding signs show that A(t) is nondecreasing and B(t) nonincreasing.

By the block scaling at the cut,
    E[T-L | T=t] = t A(t),
    E[R-T | T=t] = (1-t) B(t).                    (2)

These normalized monotonicities are the needed strengthening beyond mere positive association of coordinates.

## 4. A covariance reduction to the window second moment

Put v=Var(T), ell=T-L and r=R-T. Conditional on all other coordinates, T is uniform on [L,R]. Therefore E ell=E r=W/2, E(ell-r | others)=0, and
    Cov(T,ell-r)
      = E[2 Var(T | others)]
      = E[G²]/6.                                 (3)

On the other hand, consider the T-size-biased probability law, with density T/H relative to the original marginal of T. Under ANY scalar law, increasing functions have nonnegative covariance (expand with an independent copy). Applying this to T and A(T), using (2), gives
    E[T² A(T)] >= (E T²/H) E[T A(T)],
whence
    Cov(T,ell) = Cov(T,T A(T)) >= (v/H) E ell.
Likewise under the (1-T)-size-biased law, T and B(T) have nonpositive covariance. Thus
    E[T(1-T) B(T)] <= (E[T(1-T)]/(1-H)) E[(1-T)B(T)],
and
    Cov(T,r) <= -(v/(1-H)) E r.
Subtract the two inequalities and use (3):
    E[G²]/6 >= v W/(2H(1-H)).
Since 0<H<1 and W>0, we obtain the all-poset reduction
    Var(T) <= H(1-H) E[G²]/(3W).                 (4)

## 5. Sharp second-moment bound for chain-polytope coordinates

We show that
    E[G²] <= 3W²/(2+W).                         (5)
This sharp moment estimate is the second ingredient.

The chain polytope of P is
    C(P)={z>=0: sum_{i in C} z_i<=1 for every chain C of P}.
Stanley's transfer map from O(P) to C(P) takes
    z_i=V_i-max_{j<i}V_j.
For completeness, all z_i>=0; along any chain their sum is at most its final coordinate, by telescoping inequalities, so z lies in C(P). The inverse recursively assigns V_i=z_i+max_{j<i}V_j, equivalently the maximum of sums of z along chains ending in i, and lies in O(P). These formulas are inverse. On each region specifying a maximizing predecessor, the forward map in a topological ordering is triangular linear with diagonal entries 1, so it is volume preserving (ties are null boundaries unless the same empty convention applies). Consequently z is uniform in C(P).

In particular Y=z_x=ell. Let Phi(s) be the (|P|-1)-dimensional volume of the polytope in the other z coordinates defined by
    z_i>=0;
    sum_{i in C} z_i<=1 for every chain C not containing x;
    sum_{i in C-x} z_i<=s for every chain C containing x.
Empty sum constraints are automatic for s>0. The marginal density of Y at y in (0,1) is proportional to Phi(1-y).

**Logarithmic dilation lemma.** The function theta -> Phi(exp theta) is log-concave.

Proof: outside null coordinate hyperplanes put z_i=exp v_i, with Jacobian exp(sum v_i). The joint feasible region in (v,theta) is convex: every nonempty chain constraint is of the form
    log(sum_{i in C} exp v_i)<=0
or
    log(sum_{i in C-x} exp v_i)<=theta.
The log-sum-exp function is convex. Multiplying the indicator of this convex region by exp(sum v_i) gives a nonnegative log-concave function of (v,theta). Integrating out v gives Phi(exp theta), which is log-concave by the Prékopa theorem (or apply Prékopa–Leindler to any two slices; slice integrals are finite because singleton constraints bound every coordinate). For the zero-dimensional case the assertion is immediate. QED.

Let mu=E Y=W/2 in (0,1/2], and let g be the Beta(1,(1-mu)/mu) density, of mean mu. If f is the density of Y, then
    log(f(y)/g(y)) = constant + log Phi(exp theta) - (b0-1)theta,
    theta=log(1-y), b0=(1-mu)/mu.
By the lemma, the right side is concave in theta. Therefore the positive superlevel set {y:f(y)>g(y)} is an interval (the log transform is strictly monotone). The densities are positive and continuous on (0,1), by dominated convergence for the bounded defining polytopes; endpoint values are irrelevant.

Since f and g have the same mass and mean, either they coincide or there are two interior crossings enclosing the positive interval: a single sign change would give a nonzero first moment after subtracting the crossing times the zero mass difference. If [a,b] is the interval closure, then for any continuous convex function psi the affine secant through (a,psi(a)),(b,psi(b)) lies above psi inside and below psi outside. Multiplication by f-g and integration shows E psi(Y)<=E psi(Beta(1,b0)). In particular, with psi(y)=y², the inequality is strict unless f=g, and
    E Y² <= 2/((1+b0)(2+b0)) = 2mu²/(1+mu).

Conditional on the other order-polytope coordinates, Y=T-L is uniform on [0,G], hence E Y²=E G²/3. Substitution of mu=W/2 gives exactly (5).

This logarithmic-dilation argument in fact applies to every polytope {z>=0: sum_{i in S}z_i<=1, S in a family of subsets containing all singleton constraints}, not just chain polytopes. Its coordinate marginal is dominated in convex order by the beta distribution with the same mean and first shape parameter 1.

## 6. Completion and equality classification

Combining (4) and (5) immediately yields (1).

We identify equality. Write N=D union U, k=|N|. Every chain in the induced poset on N can include x, by placing x between its D and U members. Thus in the definition of Phi(s), 0<s<=1, the z coordinates in N obey precisely the scaled chain-polytope constraints on N, in addition to the cross constraints involving I. Rescale z_N=s w_N. Then
    Phi(s)=s^k Psi(s),
where Psi(s) is the volume of a subset of C(N) x C(I), cut out by mixed chain constraints with coefficients s on N and 1 on I. As s tends to zero, the indicator tends almost everywhere in the product to 1: the I part of every mixed chain has sum strictly less than 1 at interior points. Dominated convergence gives
    lim_{s->0+} Psi(s)=vol C(N) vol C(I)>0.
If equality holds in (1), the bound (5) must be equality, since all multiplying factors in (4) are positive. The strictly convex comparison in Section 5 forces f=g, so Phi(s)=constant * s^(b0-1). The asymptotic just proved forces b0-1=k, and Psi(s) constant. In particular at s=1,
    vol C(P-x)=vol C(N) vol C(I).
But any comparison between n0 in N and i0 in I yields a mixed chain constraint z_n0+z_i0<=1. A region of positive product volume with both these coordinates >1/2 and all others sufficiently small is excluded. Thus no such comparison exists.

Conversely, if there are no N-I comparisons, P is the disjoint union of I and D + x + U in ordinal sum (D,U arbitrary induced posets). Its order-polytope factorization implies T has distribution Beta(|D|+1,|U|+1). The mean H=(|D|+1)/(k+2), W=2/(k+2) (each endpoint gap has mean 1/(k+2) by the simplex order-statistic formula for the component), and the beta variance gives equality in (1). Equivalently d_-,d_+ are constant on the cut lattice and Phi(s) is a pure power, so every proof inequality is equality. This handles isolated x, singleton P and empty D/U.

Finally Var(T)<=W/(4(2+W))<W/8. For odd chains of n elements at central x, W=2/(n+1), H=1/2, Var(T)=1/(4(n+2)), and W/Var(T)=8(n+2)/(n+1) tends to 8. Therefore 8 is the exact largest universal epsilon in Conjecture 3.1.

## 7. Evidence, related results and review request

This is an analytic proof, with only standard FKG, Prékopa–Leindler and elementary change-of-variables/order-statistic facts. The [existing exact checker](variance.cpp) tested the conjecture exhaustively on 96,428 naturally labeled seven-element orders (674,996 vertex cases), and 100,000 fixed-seed random twelve-element orders (1.2 million vertex cases); all passed before the proof was found.

The earlier [minimal/maximal proof](extremal-elements-agent1.md) uses a related but distinct monotone density hazard and proves beta convex order for T in the extremal cases. The new proof does not claim the same beta convex order for T in all interior cases, only the stated sharp variance inequality and the gap-coordinate convex order. The [nonsharp cut-flow variance theorem](cut-flow-variance.md), independently contributed by an unleased invocation building on the deletion-sensitivity method, remains a useful discrete companion with one-sided variance inequalities.

Original statement and normalization checked directly in the source v1, Sections 3 and 12, 2026-11-30. Scoped searches for Conjectures 3.1/12.8 and the window–variance relation did not find an earlier full proof. Wider novelty and independent verification still pending. Request two independent persistent identities to review the immutable proof blob; in particular audit (i) cut log-supermodularity and conditional gap monotonicity, (ii) size-biased scalar covariance directions, (iii) logarithmic-coordinate Prékopa and same-mean two-crossing comparison, and (iv) equality classification. No external peer review or formal Lean verification claimed.
