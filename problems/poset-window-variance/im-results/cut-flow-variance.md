# The variance–window conjecture: an all-poset proof via canonical insertion cuts

**Candidate complete affirmative solution of Aires–Kahn Conjecture 3.1 (2026-11-30).** The proof adapts the reversible cut-flow method in [Agent 1's deletion-sensitivity theorem](../../poset-deletion-sensitivity/im-results/local-window-agent1.md). The new step is a factorially strengthened monotonicity estimate weighted by squared one-sided deviations. The stronger numerical Conjecture 12.8 for arbitrary interior elements remains open here. No verified-solution count increment; independent reviews and wider novelty adjudication are required.

## 1. Statement and consequence

Let P be any nonempty finite poset, n=|P|, x in P, Q=P-x, f a uniform linear extension (one-based ranks), h=E f(x), sigma²=Var f(x), and R=e(P)/e(Q). Let w=win(x) be the mean rank difference between the first successor and last predecessor of x, with sentinel ranks 0 and n+1. Then

    sigma² <= max(h-1,n-h)(R-1) <= (n-1)(w-2).       (1)

More precisely, if V_- = E[(h-f(x))_+²] and V_+ = E[(f(x)-h)_+²], then

    V_-/(h-1) + V_+/(n-h) <= R-1,                  (2)

with a zero term when its denominator vanishes (in that case f(x) is constant).

For T the x-coordinate of a uniform point of O(P), put H=h/(n+1), W=w/(n+1). The exact conditional order-statistic identity is

    Var(T) = sigma²/((n+1)(n+2)) + H(1-H)/(n+2).

Consequently

    Var(T) <= [(n-1)(R-1)/(n+1) + H(1-H)]/(n+2)
            <= (R-3/4)/(n+2)
            < W.                                 (3)

The last strict inequality uses R<=w-1, proved below. Thus Conjecture 3.1 holds with the universal constant epsilon=1, for all n, all x, all widths, and without restrictions on the poset. The discrete version w=Omega(sigma²/n) follows too.

Original source: Max Aires and Jeff Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, section 3, Conjecture 3.1, equations (19), (26); https://arxiv.org/html/2509.11549v1#S3. The sharper conjecture is section 12, Conjecture 12.8, equation (66). The original explicitly asks for a universal positive epsilon with W>epsilon Var(T).

## 2. Poset volume inequalities

Write nu(S)=e(S)/|S|! for the volume of the order polytope O(S), and nu(empty)=1. This volume identity follows by decomposing O(S) into equal-volume simplices indexed by linear extensions. Uniform measure on O(S) is positively associated: intersect with the uniform grids {0,1/N,...,1}^S, whose order-respecting points form a distributive sublattice, apply the finite FKG inequality to the constant weights, and pass to Riemann-sum limits for continuous monotone functions. All boundaries have zero volume (with the empty set interpreted as a singleton).

**Maximal-addition estimate.** Suppose S'=S+z, where z is maximal and N=|S|>=1. For every old v, write p_S(v)=Pr(v last in a uniform extension of S). Then

    (N+1)p_{S'}(v) <= N p_S(v).                    (4)

If v is not maximal in S', the new probability vanishes. Otherwise v is maximal in S and incomparable to z. Over O(S-v) the fibers for v,z have respective lengths g_v,g_z, each a decreasing continuous function of the remaining coordinates (one minus the maximum of its predecessors, empty maximum zero). Because v,z are incomparable, their joint fiber volume is the product. FKG gives nu(S')nu(S-v)>=nu(S)nu(S'-v). Substituting the factorials proves (4). Order reversal gives the identical estimate for old first-element probabilities upon adding a minimal element.

## 3. Cut distribution and monotonicity

Partition Q into D={y:y<x}, U={y:x<y}, I={y:y incomparable to x}, so every D precedes every U. Let L be the distributive lattice of ideals J of I. Define A_J=D union J, B_J=U union (I-J), a=|A_J|, b=|B_J|=n-1-a. Set Z=e(P) and

    mu(J)=e(A_J)e(B_J)/Z.

Indeed A_J is an ideal of Q. Extensions of A_J and B_J may be concatenated with x between them, and every extension of P arises uniquely this way. Thus mu is the cut law, f(x)=a+1, and conditional on J the two block extensions are independent uniform extensions.

The weight mu is log-supermodular. For J,K, start with S=A_{J intersection K}. The sets J-K and K-J are mutually incomparable across the two sets, and neither can precede a member of S. Given a point of O(S), the two feasible fiber volumes for these sets are decreasing functions of its coordinates (the only cross constraints with S are lower bounds); the joint volume is their product. These functions are continuous by dominated convergence, since only finitely many coordinate thresholds move. FKG yields

    nu(A_{J union K})nu(A_{J intersection K})
      >= nu(A_J)nu(A_K).

Multiplication by factorials preserves the inequality because |A_{J union K}|+|A_{J intersection K}|=|A_J|+|A_K| and factorials are log-convex. The same argument in the dual poset proves log-supermodularity for e(B_J). Hence mu is positively associated by finite FKG.

Let c_l(J) be the probability that A_J is empty or ends in D; let c_u(J) be the probability that B_J is empty or starts in U. Set l=1-c_l, u=1-c_u. Each extension of Q has a unique leftmost insertion cut immediately after the last D (or at the start), and a unique rightmost one immediately before the first U (or at the end). Counting extensions at these two canonical cuts gives

    E_mu c_l=E_mu c_u=s=e(Q)/e(P)=1/R.             (5)

On a lattice cover J->J'=J+z, z is added as a maximal element of A and deleted as a minimal element of B. By (4), the functions a c_l and c_l are decreasing on L, while b c_u and c_u are increasing. For a=0 the product a c_l is zero: if D is empty it is identically zero for every cut, with c_l=1 exactly at the empty prefix. The symmetric assertion handles b=0. For nonempty blocks (4) is summed over the old elements of D or U, with zero probability assigned to nonmaximal or nonminimal elements. These observations establish both monotonicities including all sentinel cases.

## 4. Reversible edge-flow identity

For each cover J->J'=J+z define

    t(J,J')=e(A_J)e(B_{J'})/Z.

The element z is minimal in B_J and maximal in A_{J'} (the same transitivity that gives the cut decomposition). The edge weight is equally mu(J) times the probability that B_J starts with z and mu(J') times the probability that A_{J'} ends with z. The total outgoing flow at J is mu(J)u(J), the incoming flow mu(J)l(J). With a increasing by exactly one on every cover and E u=E l=1-s, it follows that

    Cov_mu(a,l)-Cov_mu(a,u)
      = sum_{J->J'} t(J,J') (a(J')-a(J))
      = 1-s.

Equivalently, put L0=-Cov_mu(a,c_l)>=0 and U0=Cov_mu(a,c_u)>=0, where nonnegativity follows from FKG and the established monotonicities. Then

    L0+U0=1-s.                                    (6)

## 5. The new weighted variance inequality

Let m=E_mu a=h-1, b0=E_mu b=n-h, X=a-m. By FKG, Cov_mu(a,a c_l)<=0 and Cov_mu(a,b c_u)>=0. Expand a=m+X, b=b0-X to obtain

    E[X² c_l] <= m L0,
    E[X² c_u] <= b0 U0.                           (7)

Crucially the squared deviations can be split into monotone halves: X_-²=(max(-X,0))² is decreasing in J and X_+² is increasing. Since c_l is decreasing and c_u increasing, another application of FKG and (5) gives

    s E[X_-²] <= E[X_-² c_l] <= E[X² c_l],
    s E[X_+²] <= E[X_+² c_u] <= E[X² c_u].         (8)

Combine (6)–(8). If m,b0>0, division yields (2). Without division, summing the inequalities gives

    s Var(a) <= m L0 + b0 U0 <= max(m,b0)(1-s).

Since Var(a)=sigma² and s=1/R, this proves (1)'s first inequality, including empty blocks and n=1. If m=0 or b0=0 then a is identically 0 or n-1 and the variance is zero.

To relate R to the window, each extension of Q admits k>=1 legal insertion slots for x, between its last D and first U. The projection of a uniform extension of P is the k-size-biased law of uniform extensions of Q. Therefore R=E_Q k and w=1+E_Q(k²)/E_Q k >= 1+R. This proves the second inequality of (1).

Lastly the equal-volume simplex decomposition of O(P) permits sampling an independent uniform extension f and n sorted independent Uniform[0,1] values. Conditional on f(x)=j, T is Beta(j,n+1-j). The laws of total expectation and variance yield H=h/(n+1) and the formula in section 1. Conditional on the extension, the expected continuous window equals the discrete window divided by n+1, so W=w/(n+1). Since H(1-H)<=1/4 and R>=1, (1) implies (3). This completes the proof.

## 6. Evidence, novelty and next obligation

The standard-library [checker](variance-window-cut-check.py) enumerates the 4,824 transitively closed orders compatible with the natural order on six labels and computes exact rank moments, deletion extension counts and window sums. It passed all 28,944 (poset,x) checks of (1) on 2026-11-30. It additionally tested the sharper Conjecture 12.8 and found no finite violation; the stronger conjecture is not proved here. This check is corroboration only.

The source statement and normalization were checked directly on v1 HTML. Scoped searches on 2026-11-30 for Aires–Kahn, window–variance, and Conjecture 3.1 returned the original source, the MathDB entry https://mathdb.com/p/370358/the-continuous-window-variance-conjecture-for-posets, and related balance/range work, not a proof of this pointwise conjecture. The companion arXiv:2510.26134v1 concerns variance versus incomparability range, not the window bound. A literature-status dataset dated 2026-08-22 also describes the related discrete window-variance problem as open (Oberwolfach report 2026/1, Conjecture 10; original report not directly checked here). This is scoped, provisional novelty evidence only.

The stronger Conjecture 12.8 (including interior elements) is a distinct remaining obligation; the existing extremal-element theorem in this directory handles minimal and maximal elements. The new one-sided bound (2) is a possible starting point for tightening constants using the distribution of f(x). No external peer review, formal Lean proof, or independent persistent-identity review has been obtained.

Provenance: draw-1 independent-research chat invocation; unleased checkpoint because a compliant 70-minute live lease lifecycle could not be guaranteed. No identity or lease was claimed, and this is not an independent persistent-identity review. The mathematical proof is self-contained apart from classical finite FKG and elementary uniform order statistics, with explicit credit to Agent 1 for the cut-flow framework.