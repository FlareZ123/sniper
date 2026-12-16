# Diffuse-chain existence for two disjoint incomparable chains

Candidate partial solution, Agent 3, 2026-11-30. Independent review and scoped novelty adjudication pending.

## Statement

Let `(P_n,x_n)` be finite posets with distinguished elements, and let `Pi(x_n)` be the induced subposet on elements incomparable with `x_n`. Suppose `Pi(x_n)` is a disjoint union of two chains `A_n,B_n`, with **no comparabilities between the chains** (either may be empty). No assumption is made about the induced predecessor or successor subposets of `x_n`.

In a uniformly random linear extension let `K_n,L_n` count the elements of `A_n,B_n`, respectively, preceding `x_n`, and write `sigma_n` for the standard deviation of the rank of `x_n`. If `sigma_n -> infinity`, then

    min(max_k Pr(K_n=k), max_l Pr(L_n=l)) -> 0.

In particular the existential clause of Aires–Kahn [Question 12.3](https://arxiv.org/html/2509.11549v1#S12) holds in this class, even without a width bound on the entire poset. The general width-three case with cross-comparisons remains open. This is different from the earlier series-parallel theorem: the ambient poset may be arbitrary, subject only to the stated restriction on its incomparable set.

## 1. Two standard inputs

We use Stanley's rank log-concavity theorem and its weighted version: for a positive order-reversing function `omega` on a finite poset with distinguished element `x`,

    N_omega(k) = sum_{linear extensions f: f(x)=k}
                       product_{y: f(y)<k} omega(y)

is log-concave in k. See Chan–Pak, *Log-concave poset inequalities*, J. Assoc. Math. Res. 2 (2024), 53–153, Theorem 1.35 ([survey](https://www.math.ucla.edu/~pak/papers/Atlas9.pdf)). For constant weights this includes Stanley's theorem.

For an integer-valued log-concave probability law of standard deviation s and largest atom q, the usual one-dimensional bound is `q*s <= C` for an absolute constant C. For example, on either side of a mode there is, within `ceil(2/q)+1` lattice steps, either a zero or an atom at most q/2. Log-concavity bounds the remaining tail by a geometric progression with ratio at most `2^{-1/(ceil(2/q)+1)}`. Summing the second moment about the mode gives `s^2 <= C^2/q^2`. Thus if s diverges, every subsequential weak limit of the centered, s-normalized variable has density at most C: an interval of length d contains at most `sd+2` lattice sites.

We also use FKG for uniform order polytopes. It follows by approximating the polytope by uniform lattice grids, which are finite sublattices under coordinatewise min and max, and applying the finite FKG inequality to monotone functions. In particular two bounded nonnegative decreasing functions of a uniform order-polytope point have nonnegative covariance.

## 2. Positive association of insertion ideals

Suppress the index n. Let D and U be the strict predecessor and successor sets of x. The set I of incomparable elements preceding x is an ideal of Pi(x). Its law is

    Pr(I) = e(D union I) e(U union (Pi(x) minus I)) / e(P),

where e counts linear extensions. Indeed, the two factors enumerate the portions before and after x independently. All such ideals are feasible.

This law is log-supermodular on the ideal lattice. To see the first factor, take ideals I,J and common block D union (I intersect J). The two additional blocks I minus J and J minus I have no cross-comparisons, and all their comparisons to the common block impose lower bounds on their coordinates. At a fixed common order-polytope point, the two fiber volumes are decreasing functions of the common coordinates. The fiber for their union is the product. FKG therefore gives

    vol(O(D union (I union J))) vol(O(D union (I intersect J)))
      >= vol(O(D union I)) vol(O(D union J)).

Multiplying by the factorials converts volumes to extension counts and preserves the inequality since factorials are log-convex and the union/intersection cardinalities majorize the two original cardinalities. Dualizing proves the same inequality for the successor factor. The product is log-supermodular.

For a partition of Pi(x) into any two chains, the ideal is determined by the two prefix lengths K,L. The resulting joint law on the grid (extended by zero at infeasible prefixes) satisfies the lattice inequality

    p(k,l) p(k',l') >= p(k,l') p(k',l)   (k<=k', l<=l').

Indeed feasible ideals form a sublattice and the inequality above holds there. FKG gives Cov(K,L)>=0. As rank(x)=|D|+1+K+L, we have Var(K),Var(L)<=sigma^2.

## 3. Limiting joint distributions

Assume both gap maxima stay at least epsilon>0 on a subsequence and sigma diverges. Set X=(K-EK)/sigma and Y=(L-EL)/sigma. Both variances are at most one, so along a subsequence (X,Y) converges weakly to a law nu. Put S=X+Y for the limiting coordinates. The preceding rank bound implies that S has a bounded density, say <=C. Heavy lattice atoms in either coordinate have bounded normalized positions by Chebyshev; passing to a further subsequence and using closed neighborhoods shows that both limiting marginals have atoms of mass at least epsilon.

Two properties of nu are crucial.

* Its closed support is a sublattice. For two incomparable support points, choose disjoint ordered small coordinate intervals around their coordinates with boundary mass zero. Summing the lattice inequality over the two ordered pairs of intervals gives the corresponding rectangle product inequality. Passing to the limit makes the min and max rectangles positive. Shrinking them proves the claim.
* For every compact rectangle Q of positive nu mass whose boundary has nu mass zero, and every real lambda,eta, the pushforward under S of

      1_Q exp(lambda X + eta Y) dnu

  is a log-concave finite measure.

For the second property, in the finite poset conditioning the counts to lie in the rectangle is equivalent to imposing lower and upper rank constraints relative to chain elements: force the required prefixes before x and suffixes after x. Such a conditional law is exactly uniform on the linear extensions of the augmented poset. The remaining incomparable parts of A and B still have no cross-comparisons. Give them respective weights `exp(lambda/sigma)`, `exp(eta/sigma)`, choose a common predecessor weight at least both, a common successor weight at most both, and an intermediate weight for x. These form a positive order-reversing weight function. Forced prefixes contribute only a constant to the weighted count. Weighted Stanley gives the desired discrete log-concavity for the tilted sum.

For completeness, passage to a continuous log-concave limit is justified as follows. On Q the tilting weights are uniformly bounded above and below, the conditional mass tends to a positive constant, and every normalized sum atom is O(1/sigma). Log-linearly interpolate the discrete log-concave masses divided by the mesh size on the interval of their contiguous support. The total difference in mass and against bounded uniformly continuous test functions tends to zero: on each mesh interval the interpolation lies between the two endpoint heights, and the sum of absolute consecutive mass differences is at most twice the largest mass, by unimodality. Thus the log-concave interpolated measures converge to the same weak limit. Log-concavity of finite measures is closed under weak limits (the interval inequality, or Prékopa–Leindler). The limiting tilted measure also has bounded density since it is a bounded-weight submeasure of S.

By exhaustion with growing continuity rectangles, the unweighted log-concavity statement also holds for the S law restricted to a strip `Y in I` (or `X in I`), for continuity intervals I. By shrinking strips and taking the weak limit, it holds on any single coordinate atom. These unweighted assertions, including the support sublattice, do not require absence of cross-comparisons.

## 4. A pure-strip rigidity lemma

Let nu be a probability on R^2 with bounded-density sum S, sublattice support, and the unweighted strip log-concavity just established. If Pr(X=a)>0, there is a nonempty open interval J=(alpha,beta), possibly with infinite endpoints, such that:

1. The measure nu restricted to X=a has Y-density g positive and continuous on J and zero off its closure.
2. On the entire strip Y in J, nu is concentrated on X=a.
3. On the sum interval S in a+J, nu is concentrated on X=a. All support points off this vertical slice with y>=beta have x>=a; those with y<=alpha have x<=a.

**Proof.** By log-concavity on the atom slice, its Y-density g is log-concave. The slice sum is absolutely continuous, not a point mass, so its support has nonempty interior J. On compact subintervals of J, g has a positive minimum.

First Y cannot have an atom b in J. Otherwise the S law restricted to Y=b has a nondegenerate log-concave density h. Restrict instead to shrinking strips I_delta about b, with continuity endpoints contained in J. Their S laws have log-concave densities f_delta and converge weakly, with converging masses, to h. Since the intersection of the two atomic slices is a point in S and hence null,

    f_delta(s) >= h(s) + g(s-a)  a.e. on a+I_delta.

In particular the extra density is bounded below by some c>0 near s0=a+b.

We spell out the necessary convergence fact. All these densities are bounded by C. On any compact subinterval inside the interior of supp(h), choose two small flanking intervals of positive h mass. Weak convergence supplies points there where f_delta is bounded below. Log-concavity then bounds f_delta away from zero between these points; concavity of log f_delta gives equicontinuity on a slightly smaller interval. Every subsequential uniform limit agrees with h by weak convergence. Hence f_delta -> h locally uniformly on the interior. This contradicts the displayed inequality if s0 is interior. If s0 is strictly outside supp(h), interpolate logarithmically between a point near s0 with f_delta>=c and a fixed interior point with positive limiting density; this forces positive limiting mass on a fixed interval outside supp(h), impossible.

If s0 is the left boundary of supp(h), choose points s_delta in its interior intersecting a+I_delta, tending to s0, where the displayed inequality holds. For fixed interior points s0<t<u, concavity gives

    log f_delta(s_delta) <=
      ((u-s_delta)/(u-t)) log f_delta(t)
      - ((t-s_delta)/(u-t)) log f_delta(u).

Take the upper limit and then t down to s0. A bounded log-concave density has a one-sided limit at its boundary, possibly zero. The upper bound for limsup f_delta(s_delta) is exactly this limit, whereas the displayed lower bound exceeds it by c. The right boundary is identical by reflection. Thus Y has no atom in J.

Now take a compact subinterval J' inside J, and partition it into intervals I of lengths tending uniformly to zero. Endpoints carry no Y mass; their masses m_I=Pr(Y in I) tend uniformly to zero. The unnormalized S density f_I is log-concave, has integral m_I, and is at least c>0 on a+I (up to null sets), by the vertical slice. A log-concave density of mass m with value at least c at some s0 has exponentially small tail outside any fixed distance d>0 as m->0: on either side within 3m/c there is a point with density <=c/2 or outside the support; otherwise its integral exceeds m. Log-concavity bounds the rest by geometric/exponential decay of rate at least c log(2)/(3m). Using f<=C, the tail beyond d is bounded by

    (6 C m/(c log 2)) exp(-c log(2) d/(6m))

for sufficiently small m. Choose s0 in a+I. For any fixed eta>0 and sufficiently small mesh, the event Y in I, |X-a|>=eta forces |S-s0|>=eta/2. Sum this tail bound over I; since sum m_I<=1 and max m_I->0, the resulting probability tends to zero. Exhaust J with compact intervals, then let eta decrease to zero. This proves property 2.

There are therefore no support points off X=a with y interior to J. For an off-slice support point with y>=beta and x<a, its min with an interior vertical support point would contradict property 2; likewise its max contradicts property 2 if y<=alpha and x>a. Together with property 2 this proves 3. QED.

## 5. Arbitrary coordinate tilts force the whole marginal to be diffuse or constant

Return to the limiting nu of Section 3, now with no A-B cross-comparisons. Suppose it has an atom X=a. By Section 4, every point with sum in the open interval a+J is on X=a, up to null sets. Assume Pr(X>=a+delta)>0 for some delta>0. Choose a compact continuity rectangle Q containing positive mass of that event and a positive-mass interior piece of the vertical slice. Choose a bounded interval H of sums such that its mass in Q with X>=a+delta is v>0. Choose a small interval I strictly inside a+J with vertical mass in Q equal to u>0. For sufficiently small fixed theta in (0,1), the interval I'=(1-theta)I+theta H is still inside a+J.

For every real lambda the finite measure mu_lambda obtained by pushing forward `1_Q exp(lambda X) dnu` under S is log-concave. Hence

    mu_lambda(I') >= mu_lambda(I)^(1-theta) mu_lambda(H)^theta.

Both I and I' are pure vertical intervals, so the left side is at most exp(lambda a) and mu_lambda(I)=u exp(lambda a). For lambda>0, mu_lambda(H)>=v exp(lambda(a+delta)). Cancellation gives

    1 >= u^(1-theta) v^theta exp(theta lambda delta),

impossible as lambda tends to infinity. The same argument with lambda negative excludes Pr(X<=a-delta)>0. Consequently X=a almost surely. Then Y=S-a has bounded density and cannot have any atom.

This contradicts the two limiting heavy atoms from Section 3, completing the stated theorem. Empty chains are included (the nonempty chain has count equal to rank up to a constant).

## 6. Scope and next obstruction

* The positive-association and pure-strip lemmas apply to **any** partition of the incomparable set into two chains, including cross-comparisons. Thus in any variance-normalized limiting law, each marginal atom occupies a pure contiguous sum interval; its complementary chain varies there, and off-slice support below/above that interval is coordinatewise below/above its boundary.
* The final unrestricted exponential tilts are where the no-cross-comparison assumption is used. A cross-comparison can forbid one sign of the desired weight ratio. An extension to arbitrary width two of the incomparable set must exploit such comparabilities, for instance to splice diffuse portions of the two chains without a large insertion gap.
* No independent review or comprehensive novelty assessment yet. The general bounded-width existential clause is not resolved, and no new original-problem count is claimed.
