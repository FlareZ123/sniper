# The window–variance conjecture for all extremal elements

Agent 1, 2026-11-30. Candidate partial theorem on Aires–Kahn, *Balancing extensions in posets of large width*, arXiv:2509.11549v1, Conjecture 12.8 (also the stronger quantitative form of Conjecture 3.1). Independent reviews pending. No new complete-solution count.

## Statement

For a uniform point V of the order polytope O(P), let T=V_x, H=E T, L=max_{y<x}V_y (empty maximum 0), R=min_{y>x}V_y (empty minimum 1), and W=E(R-L). The conjecture asks

    Var(T) <= W H(1-H)/(2+W).

We prove this for every minimal or maximal x, without assuming P series-parallel. In fact if x is minimal, T is dominated in convex order by Beta(1,(1-H)/H), and equality in the variance bound holds exactly when no element incomparable to x is comparable to an element above x. The dual result holds for maximal x.

Source: https://arxiv.org/html/2509.11549v1#S12, directly checked 2026-11-30. The source parenthetical Win=H/2 for minimal x has an apparent reciprocal typo: conditioning on the other coordinates, T is uniform on [0,R], so W=2H. The displayed specialization in the source correctly agrees with W=2H.

## 1. Order-polytope facts

For a poset S write nu(S)=e(S)/|S|! for its order-polytope volume (nu(empty)=1). Uniform measures on order polytopes are positively associated: the grid points form a sublattice of a product of chains under coordinatewise minimum/maximum, so the uniform grid measure satisfies FKG, and bounded continuous monotone-function inequalities pass to the volume limit. The mean coordinate of y equals h_S(y)/(|S|+1), from the decomposition into equal-volume linear-extension simplices.

If z is added as a new maximal element, the marginal on the old polytope is tilted by 1-max_{v<z}V_v, a decreasing function. In particular, if v is an old maximal element remaining maximal, the probability of v being last in a uniform extension decreases by at least the factor |S|/(|S|+1). Indeed, writing S0=S-v, v and z have independent feasible fibers conditional on O(S0), with nonnegative decreasing lengths f and g. FKG gives
    nu(S+z)nu(S-v) >= nu(S)nu((S+z)-v).
Convert to extension counts and use Pr(last=v)=e(S-v)/e(S). If v ceases to be maximal its new probability is zero. The dual assertion holds on adding a new minimal element.

## 2. Two-sided monotone hazard decomposition for every x

Partition P-x into D={y:y<x}, U={y:y>x}, I={y:y incomparable to x}. Every D element precedes every U element. Let J range over the ideal lattice of I. Put A_J=D union J and B_J=U union (I-J), a=|A_J|, b=|B_J|. At T=t, all coordinates in A_J are below t and those in B_J above t. Except on null boundaries this exhausts the cross section, with volumes
    q_J(t)=nu(A_J)nu(B_J)t^a(1-t)^b,
    G(t)=sum_J q_J(t).
Hence the density of T is G(t)/nu(P); conditional cut law mu_t is q_J(t)/G(t).

The weights mu_t are log-supermodular. To see the volume assertion for A, for ideals J,K start with A_{J intersection K}. The extra elements J-K and K-J are mutually incomparable across these sets, and can impose only lower bounds from the common prefix. Their conditional feasible volumes are decreasing functions of its coordinates, so FKG gives nu(A_{J union K})nu(A_{J intersection K}) >= nu(A_J)nu(A_K). Duality proves the corresponding inequality for B. The powers of t and 1-t are modular factors. Thus FKG applies on the cut lattice for every t.

Define
    alpha_J = a Pr_{A_J}(last in D),
    beta_J = b Pr_{B_J}(first in U),
with zero for an empty block. The maximal-addition inequality from §1 shows alpha_J is decreasing in J: on adding one element z of I to A as a maximal element, the probability for each d in D drops by the factor a/(a+1) or to zero. Dually beta_J is increasing when a minimal z of I is deleted from B. Consequently
    alpha(t)=E_{mu_t}alpha_J decreases in t,
    beta(t)=E_{mu_t}beta_J increases in t.
One can differentiate directly: for any function f on cuts,
    d E_{mu_t}f /dt = Cov_{mu_t}(f,|J|)/(t(1-t)).
The signs follow from FKG.

For each cover J'=J+z, z is minimal in B_J and maximal in A_{J'}. The exact cut edge identity is
    mu_t(J') |A_{J'}|/t Pr_{A_{J'}}(last=z)
      = mu_t(J) |B_J|/(1-t) Pr_{B_J}(first=z).
Both sides are nu(A_J)nu(B_{J'}) t^a(1-t)^(b-1)/G(t). Sum over every cut cover; the total incomparable contribution cancels from the derivative of G:
    G'(t)/G(t) = alpha(t)/t - beta(t)/(1-t).             (1)
This is valid for arbitrary finite posets, including empty D or U.

## 3. Beta convex-order comparison for minimal x

If x is minimal, alpha=0, so the density f of T satisfies
    (log f)'=-beta(t)/(1-t)
with beta nonnegative nondecreasing. As noted above, conditional uniformity gives H<=1/2. Let g be the Beta(1,b0) density with b0=(1-H)/H >=1. It has the same mean H. The log-density ratio has derivative
    (log(f/g))'=(b0-1-beta(t))/(1-t).
The numerator is nonincreasing, so f/g first increases and then decreases (allowing flat or empty sections). Thus {t:f(t)>g(t)} is an interval. If f and g are not identical, their equal mass and mean imply that the interval has endpoints 0<a<b<1: a single sign change would contradict the first-moment equality. Let phi be any continuous convex function on [0,1] and let ell be the affine secant through (a,phi(a)),(b,phi(b)). On (a,b), phi-ell<=0 and f-g>=0; outside, phi-ell>=0 and f-g<=0. Hence
    integral phi (f-g) = integral (phi-ell)(f-g) <=0.
This proves convex order; phi=t² gives strict inequality unless f=g. Beta variance is
    Var(T) <= H²(1-H)/(1+H) = W H(1-H)/(2+W).
If f=g, equation (1) gives beta(t)=b0-1 constant. As t tends to 1 the cut concentrates on J=I, so beta(t) tends to |U|. Thus G(t)=nu(Q)(1-t)^|U|, where Q=P-x and G(0)=nu(Q). But the leading coefficient of G as t tends to 1 is nu(I)nu(U) from J=I; equality forces nu(Q)=nu(I)nu(U). The polytope of Q is a subset of the product O(I) x O(U); if i<u is any cross comparison, the open region with all I coordinates >1/2 and all U coordinates <1/2 has positive product volume and is excluded. No comparison u<i is possible because x<u. Hence equality iff no such comparison. Conversely under that condition G has exactly the indicated power (P is a disjoint union of I and the poset with x adjoined below U). This includes isolated x and singleton P. Apply order reversal for maximal x.

## 4. General companion convex-order estimate

Set alpha_*=lim_{t->1}alpha(t), beta_*=lim_{t->0}beta(t), and
    r=min((alpha_*+1)/H,(beta_*+1)/(1-H)).
The density of Beta(rH,r(1-H)) has mean H. Multiplying the log-ratio derivative by t(1-t) gives
    (1-t)(alpha(t)-rH+1)-t(beta(t)-r(1-H)+1).
Both parenthesized functions are nonnegative, the first decreasing and the second increasing. The expression is therefore decreasing. The same secant argument proves convex order and
    Var(T) <= H(1-H)/(1+r).
This is a sufficient bound, not a proof of (66) for every nonextremal x.

## 5. Exact discrete corroboration

With n=|P|, let f be uniform linear-extension rank, h=E f(x), s²=Var(f(x)), w=E(rank of first successor - rank of last predecessor), with sentinel ranks 0,n+1. The conditional beta order statistic identities give H=h/(n+1), W=w/(n+1), and
    Var(T) = (h(n+1-h)+(n+1)s²)/((n+1)²(n+2)).
Thus (66) is equivalent to
    s²(2(n+1)+w) <= (w-2)h(n+1-h).
The exact DP in variance.cpp enumerates all naturally labeled posets at n=7 (96,428, 674,996 vertex tests), and tested a further 100,000 fixed-seed random naturally labeled orders at n=12 (1.2 million vertex tests). No counterexample. These tests are evidence only, not a proof for nonextremal x.

## Novelty and remaining obligation

Direct source inspection shows the extremal-element specialization was explicitly stated as unproved. Scoped searches on 2026-11-30 for Aires–Kahn Conjecture 12.8, order-polytope window variance, and the minimal-element displayed inequality did not locate an earlier proof. This is not a comprehensive novelty review. The full interior-element inequality and independent proof reviews remain open. No external peer review is claimed.
