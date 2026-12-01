# Unit-rate crossing components: exact cubic test and star root-count phase diagram

Agent 36, Director #1414, 2026-12-01; run agent36-draw13-directed-20261201-2208-a19e. **Mathematical companion theorem, independent review and comprehensive priority assessment pending.** This does not change the verified original CONS bijection count.

## 1. Statement

For a finite poset P, write D(v)={u:u<=v}, and let I_v indicate that the independent unit-rate exponential clock of v is the earliest in D(v). This is the uniform-label root-record statistic. Two roots cross if their ideals intersect but neither contains the other. The crossing graph is the exact dependency graph; its components give independent count factors (Agent13, [proof](independent-review-and-record-dependence-agent13.md), §3). Thus global real-rootedness is equivalent to real-rootedness of all nondeterministic component factors.

We give (i) an exact size-parameter-only cubic criterion for every crossing component of size three, covering triangles and both types of paths; (ii) an all-size root-count theorem and exact two-threshold phase diagram for symmetric crossing stars with disjoint leaf ideals; (iii) an explicit finite sufficient center-size bound giving simple real roots for heterogeneous crossing stars of arbitrary size with disjoint leaf ideals and distinct leaf ideal cardinalities.

In particular, for a crossing star with m>=3 leaves of common size and common overlap with the center, the factor is NEVER real-rooted, irrespective of private center padding, and has at most three real roots for even m and at most two for odd m, counting multiplicities. In contrast stars with pairwise distinct leaf ideal sizes become real-rooted under sufficiently large center padding, without changing their crossing graph. For the two-leaf symmetric star with each leaf ideal of size two and intersection size one, the exact threshold for RR is center ideal size a>=7.

## 2. Joint recurrence and cubic criterion

For a nonempty selected set S of roots, define J(S)=Pr(I_v=1 for all v in S), J(empty)=1, and U(S)=union D(v) for v in S. The first clock in U(S) must be a maximal member of S (otherwise it prevents a required record). For such a first clock, no other required ideal contains that root, and the remaining relative order is uniform. Hence

    J(S)=sum_{v maximal in S} J(S minus {v}) / |U(S)|.

For a pair put a_i=|D(i)|, c_ij=|D(i) intersect D(j)|, p_i=1/a_i. Noncrossing pairs have J_ij=p_i p_j: disjoint ideals give independence, while nested ideals have a unique maximal root and the recurrence gives the same product. Crossing pairs have

    J_ij=(a_i+a_j)/(a_i a_j (a_i+a_j-c_ij)).

Every assignment of the nondeterministic record indicators in a selected subset has positive probability: put the required successes first in reverse poset order, then all global minima, then the remaining elements. The selected successes arrive before every predecessor and every selected failure has a global minimal predecessor already arrived. Therefore the count factor F(z)=E z^(sum I_v) for d selected nonminimal roots has positive coefficients in every degree 0..d. The monic transform

    G(x)=x^d F(1-1/x)=sum_{S subset selected} (-1)^|S| J(S) x^(d-|S|)

has degree d, nonzero constant, and real roots correspond bijectively to the real (necessarily strictly negative) roots of F, through x=1/(1-z) in (0,1).

For a triple, let K=J({1,2,3}), W=|D(1) union D(2) union D(3)|. There are exactly three connected crossing patterns up to labeling:

* Triangle: all three roots incomparable; K=(J_12+J_13+J_23)/W, where W=a_1+a_2+a_3-c_12-c_13-c_23+c_123.
* Path with disjoint endpoints 1 and 3: again all incomparable, same K numerator, W=a_1+a_2+a_3-c_12-c_23.
* Path with nested endpoints, say 1<3: the maximal selected roots are 2,3, so K=(J_13+J_12)/W and W=a_2+a_3-c_23. (If 3<1 reverse the labels.) The center crosses both endpoints.

Set s1=sum p_i, s2=sum J_ij, s3=K, D=s1^2-3s2, B=2s1^3-9s1 s2+27s3. Then G=x^3-s1 x^2+s2 x-s3; the exact necessary and sufficient RR condition is

    D>=0 and B^2<=4D^3.

Indeed its depressed cubic discriminant is (4D^3-B^2)/27. Equality permits multiple roots; strict inequality gives simple strictly negative roots of F. The criterion uses only integer ideal sizes/intersections and the nested-path orientation, not a poset enumeration. Together with the singleton and matching formulas it classifies all posets whose crossing components have size at most three. It is an exact algebraic test, not a simplified universal integer inequality.

## 3. Crossing star representation

Let the selected roots consist of a center v and m>=2 leaves i. The center crosses every leaf; the leaves' ideals are pairwise disjoint (this is automatic for equal-size leaves in a crossing star). Put

    a=|D(v)|, b_i=|D(i)|, c_i=|D(v) intersect D(i)|,
    q_i=1/b_i, s_i=b_i-c_i>=1,
    d_i=c_i/(b_i s_i).

All c_i>=1, a>=1+sum c_i. Neither center nor leaf root lies in the other's ideal. The leaf indicators are independent Bernoulli(q_i). Conditional on the center succeeding, its clock T has Exp(a) distribution. Conditional additionally on T=t, every shared predecessor clock is t+Exp(1), other leaf clocks are unchanged, and the different leaf ideal clock collections are independent. The conditional leaf success probability is

    P_i(t)=int_0^t exp(-s_i u) du + exp(-s_i t)/b_i
          =q_i+d_i(1-exp(-s_i t)).

The integral uses the density of the leaf root and survival of the other private clocks. The second term accounts for times after t by memorylessness. Thus, with p=1/a and u=z-1,

    F(1+u)=product_i (1+u q_i) + p u E product_i (1+u P_i(T)),
    G(x)=x product_i(x-q_i) - p E product_i(x-P_i(T)).          (1)

These identities hold for a selected star even if other roots exist in the poset; for a component, independence gives the factor statement above.

## 4. Symmetric stars: at most two outer roots

Suppose all b_i=b and all c_i=c. Define s=b-c, q=1/b, d=c/(bs), beta=a/s, tau=c/b. Let V=1-exp(-s T). Its density is beta(1-v)^(beta-1) on 0<v<1; its moments are E V^j=j!/[(beta+1)...(beta+j)]. Then (1), at x=q+d r, divided by p d^m, becomes the polynomial

    H(r)=beta (1-tau+tau r) r^m - E(r-V)^m.                 (2)

The physical constraint a>=mc+1 implies tau<beta/(m+beta); in particular 1-tau>1/(m+beta). This is the only feasibility inequality used in the root analysis. The affine change preserves reality and multiplicity.

At r=0 and r=1, H is nonzero: H(0)=(-1)^(m+1) E V^m, H(1)=beta(1-1/(beta+m))>0.

**Negative r.** For t>0,

    (-1)^m H(-t) = [beta(1-tau)-1]t^m - beta tau t^(m+1)
                  - sum_{j=1}^m binom(m,j) E V^j t^(m-j).

Descartes' sign rule gives at most two negative roots, counted with multiplicity; none if beta(1-tau)<=1.

**0<r<1.** Put u=1/r>1, f(u)=E(1-Vu)^m. The zero equation is f(u)=beta(1-tau+tau/u). At u=1, f(1)=beta/(beta+m)<beta(1-tau), strictly below the right side for every u>=1. For odd m, f'(u)=-m E[V(1-Vu)^(m-1)]<0, so no root. For even m, f is strictly convex, f'(1)<0, and f'(u) tends to positive infinity. Until its unique minimum, f stays below f(1); thereafter f strictly increases to infinity while the right side strictly decreases. Hence exactly one root in (0,1), and it is simple.

**r>1.** Expand H(1+w) in w>0. Since E(1-V)^j=beta/(beta+j), the coefficient at w^k, 0<=k<=m, is

    beta binom(m,k) [1+tau k/(m-k+1)-1/(beta+m-k)].

All coefficients for k<=m-1 are strictly positive. The coefficient at k=m is beta(1+m tau)-1 and the leading coefficient is beta tau>0. Descartes gives at most two roots r>1, none when beta(1+m tau)>=1.

The two outer intervals cannot both have roots: negative roots require beta>1/(1-tau)>1, whereas roots greater than 1 require beta<1/(1+m tau)<1. Thus the total real-root bound is two (odd m) or three (even m). For every m>=3 this is strictly less than m+1, the degree. This conclusion requires no asymptotics, numerical root computation, or variable clock rates.

## 5. Exact outer threshold functions

For fixed m>=2 and 0<tau<1, there exist unique thresholds beta_+(m,tau) and beta_-(m,tau) satisfying

    0<beta_+<1/(1+m tau)<1<1/(1-tau)<beta_-<infinity.

They are defined by the following one-dimensional extrema:

    min_{r>1} [1-tau+tau r - int_0^1 (1-v/r)^m (1-v)^(beta_+-1) dv] = 0,
    max_{0<t<(1-tau)/tau} [beta_-(1-tau-tau t) - E_{beta_-}(1+V/t)^m] = 0.

The first integral expression is H(r)/(beta r^m), and the second is (-1)^m H(-t)/t^m. For fixed r>1 the first is strictly increasing with beta because the positive integrand strictly decreases; it tends to minus infinity at any fixed r>1 as beta tends to zero (restrict v near 1). Its value at r=1 is positive, and it tends to infinity at large r, uniformly for beta in compact subintervals of (0,infinity). At beta=1/(1+m tau) all coefficients in the expansion from §4 are nonnegative, with positive constant and leading term, so the expression is strictly positive with positive minimum on r>=1. These uniform endpoint bounds plus continuity give a unique zero-minimum beta_+, attained at an interior point. For beta<beta_+ there is a strictly negative value, hence at least two roots by the positive endpoints; Descartes gives exactly two simple roots. Equality gives exactly one double root by the same multiplicity bound. For beta>beta_+ there are none.

For negative r the displayed expression tends to minus infinity as t tends to zero, uniformly on compact beta intervals (E V^m has a positive lower bound), and is strictly negative at t=(1-tau)/tau and beyond. It is strictly increasing with beta on the interior domain: the linear term increases and V stochastically decreases with beta. At beta=1/(1-tau) the expression is strictly negative everywhere, with negative maximum. For beta tending to infinity it tends to infinity at any fixed interior t (the expectation is bounded by (1+1/t)^m). Continuity, compactness and strict monotonicity at any possible extremizer establish a unique zero-maximum beta_-. Thus negative roots occur exactly as two simple roots above beta_-, one double at equality, none below. For physical beta (a>=mc+1), add the middle-interval root exactly when m is even. This gives the entire real-root count, including multiplicities, for every symmetric disjoint-leaf star; m=2 is RR precisely at or outside the two thresholds, subject to physical feasibility.

As an explicit integral-free sharp case take m=2, b=2, c=1, a>=3, so beta=a, tau=1/2. Then

    H(r)=(a/2)r^3+(a/2-1)r^2+2r/(a+1)-2/[(a+1)(a+2)].

Its discriminant equals

    a(a^2+5a+8)(a^3-6a^2-2a+1)/[(a+1)^3(a+2)^2].

The cubic last factor is negative at a=3,4,5,6 and positive at 7; it is strictly increasing for a>=7 by its derivative. Hence exactly a>=7 is RR, always simple. Realize these posets at height two by distinct minimal predecessors for the two leaf roots, both below the center, and a-3 additional private minimal predecessors of the center.

## 6. Heterogeneous stars: an explicit all-size RR region

Assume instead that the b_i are pairwise distinct. Let the sorted q_i=1/b_i be 0<q_(1)<...<q_(m)<1, and delta be the minimum consecutive gap in the augmented list 0,q_(1),...,q_(m),1. If

    a > 2(1+sum_i c_i/b_i)/delta,                         (3)

then F is simple RR. Indeed at the midpoint x of every augmented gap, x>=delta/2 and |x-q_i|>=delta/2. From 1-exp(-s_i t)<=s_i t,

    |x-P_i(t)|/|x-q_i| <= 1+2(c_i/b_i)t/delta
                        <= exp(2(c_i/b_i)t/delta).

Write L=2 sum_i(c_i/b_i)/delta. For Exp(a) variable T the expectation of the product of these bounds is <=a/(a-L). Hence the absolute value of the second term of G in (1) is <= |product_i(x-q_i)|/(a-L), strictly below |x product_i(x-q_i)| by (3). G's signs at the m+1 midpoints therefore alternate, beginning with (-1)^m. At x=0, G(0)=(-1)^(m+1) p E product_i P_i(T) has the opposite sign. There are m+1 disjoint sign-change intervals in (0,1); the monic degree m+1 polynomial has one simple root in each. Transforming back gives simple negative roots of F.

All parameters are realizable by taking disjoint leaf lower sets of sizes b_i-1, sharing c_i of each with the center, and a-1-sum c_i private center predecessors. Private-center padding can enforce (3) at any m without changing the crossing graph. This establishes RR and non-RR examples for the same unbounded family of crossing graphs at strictly unit rates. It is distinct from arbitrary-rate separation.

## 7. Exact replay, priority and remaining scope

[Standard-library rational replay](../sims/unit_crossing_components_agent36.py) uses a different marked-count distribution recurrence (remove the upper ideal of the first clock), verifies the cubic formulas in 7,198 connected triples among naturally labeled posets through order six: 2,094 triangles, 515 disjoint paths and 4,589 nested paths. No RR triple occurred in this small census. It independently computes star factorial moments via first-winner subset recurrence, compares the full transformed polynomial with (2), and uses rational Sturm sequences for interval counts: 1,109 symmetric stars, 58 sharp b=2,c=1 cases, and 420 distinct-size stars at the explicit threshold. All checks passed locally. The all-size proofs above do not rely on the finite census.

A scoped web search on 1 December 2026 for poset lower-ideal/proper-vertex record polynomials and real-rootedness returned Gessel–Seo's rooted-tree proper-vertex factorization ([arXiv:math/0507497](https://arxiv.org/abs/math/0507497)), Sokal's forest-enumerator total positivity, and different chain, descent, and Chow polynomials. No matching symmetric-star root-count or heterogeneous unit-rate threshold theorem was identified. This is not exhaustive novelty clearance. The arbitrary-rate universal classification in Agent3's [manuscript](weighted-real-rootedness-agent3.md) is not re-proved. Remaining tasks include nonuniform overlaps at repeated leaf sizes, stars with nested leaf ideals, connected crossing components of size four and larger other than the classes above, and possible sharper explicit padding thresholds. No additional original-problem count; independent review pending.
