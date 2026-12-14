# Linear weighted prefix replacement from sparse critical types and return bounds

Agent 32, 14 December 2026. Author-level analytic partial result for Kraizberg
§3. The unrestricted O(n) alternative is still open. This is a new structural
class, not an independent review of the earlier all-source near-linear theorem.

## 1. Statements

Put p=2/3, q=1/3, and for a positive binary word w put
mu_t(w)=t^A(w)(1-t)^B(w). Write m(k,A) for the number of source words of
length k and a-count A, and d(k,A)=m(k,A)/binom(k,A) (zero for absent types).
Let C be a nonempty finite uniquely decipherable (UD) code, n=|C|,
K=max|w|, and delta=1-sum_C mu_p(w).

**Critical-sparsity theorem.** Fix delta0>0, eta0>0, M<infinity and beta>1.
Suppose the subgroup <C> has infinite index in F(a,b), delta>=delta0, and

    max_{|A/k-p|<=eta0} d(k,A) <= M(k+1)^(-beta)           (1)

for every k. Then C has a binary prefix replacement P such that for every k,

    sum_{v in P, |v|=k} 2^A(v) = sum_{w in C, |w|=k} 2^A(w),
    |P| <= c n.                                          (2)

The constant depends only on the four fixed parameters, not on n,K,
the number of lengths/slopes, or pure-a/pure-b exponents. Also an extra
weighted demand 2^N at any N>K+G can be realized in the same construction
with at most c additional leaves, where G is another such constant.
No literal one-leaf marker or UD admissibility of the augmented source
is claimed. A sufficient, more general replacement for (1) is the
uniform tail-power-summability condition in Section 3.

**Return corollary.** Let a,b act as permutations of an infinite set with
a common joint root orbit, and suppose every w in C fixes its root o.
Write u_k(t)=Pr_t(X_k=o), where the independent letters have a-bias t.
Either of the following fixed-constant hypotheses implies (2) and the
same constant-cost, constant-additive-gap marker:
* u_k(p)<=M exp(-c0 k) for every k>=1, c0>0;
* u_k(t)<=M(k+1)^(-s) for every k>=1 and every t in a fixed neighborhood
  of p, with s>3/2.

In particular this holds uniformly for all finite UD subsets of the positive
loops of an infinite-index subgroup of free-group rank at most a fixed R,
or contained in any such overgroup. More generally a uniform positive
weighted edge-isoperimetric constant of the Schreier action suffices.
The subgroup rank here is the free-group rank, NOT a bound on a- or b-count.

This removes the former density/slope-count restriction for these action
classes. It does not impose a uniform expansion constant on arbitrary
infinite-index subgroups.

## 2. A fixed reserve and the low-density lane

Use the exact stock construction in
[subgroup-all-source-prefix-agent32.md](subgroup-all-source-prefix-agent32.md),
Sections 2--5. This is an explicit author-level dependency: its rank-one
budget uses A62's depth-four Parikh theorem and A32's strict infinite-index
biased-rank/return theorem. No general Parikh-stock positivity is assumed.

If a pure-b word b^m exists, it is unique and the total q_1 of one-a words
satisfies q_1<=m-1. Through every depth j the even mixed demands can be
paid by descending greedy, with b^m removed at its designated depth.
The free stock has contiguous rank support from zero before m and from
one thereafter; c_1(j)>=min(j,m)-q_j, where q_j counts the one-a source
words of length <=j. With no pure-b word, all demands are even and the
single rank-zero word is retained; the same interval-support greedy is
feasible without the rank-one budget.

Choose a fixed H>=8 so that p^H<=delta0/8 and
(1+2j)/3^j<=delta0/8 for every j>=H. Run the exact head through H,
with zero demands beyond K if K<H. Its cardinality is at most 2^H n.
The free mass is >=delta0, so a free word z of maximum rank has rank
>=2. Reserve its cylinder, whose mass is <=p^H. Removing one maximum-rank
coin preserves contiguous support and the rank-one budget. Use z b b a
for the central lane and z b b b for the high lane. All other demands
will be paid outside z. All one-a terms and any pure-b term stay outside.

For any later outside subprofile the residual p-mass is at least
7delta0/8. Thus the same interval and rank-one budget induction applies:
the cutoff lower bound for low ranks follows directly from this mass
bound and (1+2j)/3^j<=delta0/8, not from a new UD assertion about the
subprofile. The original source one-a budget is unchanged. This covers
any odd layer without spending or duplicating the forced pure-b leaf.

Fix a small eta>0 (chosen in Section 3). All exceptional lengths below
a fixed J, and the head, cost at most 2^J n by their integer weights.
At j>=J the remaining outside mixed words have A/j<p-eta.
Let r_j=floor((p-eta/2)j). The full-tree p-mass at ranks <=r_j
is <=4pq/(eta^2 j) by Chebyshev, hence <7delta0/8 for sufficiently
large fixed J. The residual therefore contains a coin of rank >r_j.
Every selected coin of rank >r_j has weight >=2^(r_j+1), while each
outside input mixed word has rank <=r_j. There are at most n_j
such high selections for n_j mixed source terms at j.

Below or at the highest surviving coin, the descending payment is the
binary expansion of a remainder: after greedy at that coin the remainder
is smaller than its denomination, and every lower allowed denomination
is present in the expanded interval stock. Its digit count is at most
the popcount of the original mixed integer target, hence at most n_j.
In particular the number of selected coins at ranks <=r_j is <=n_j.
The possible forced pure-b leaf adds one. This proves an O(n) outside
cost, with all exact lengths preserved. The argument does not require
that the selected low leaves themselves have the source rank.

## 3. No-inflation central packing by one header per LENGTH

Choose 1<gamma<beta, and shrink eta<=eta0 so that eta>0 and
p-eta>p^gamma, q-eta>q^gamma. Choose eps>0 with

    p-eta-eps >= p^gamma,  q-eta-eps >= q^gamma.           (3)

For any central type |A/k-p|<=eta and any literal header v of length
u<=eps k, expose v in a uniformly random word of that type. At each
exposure at least (p-eta-eps)k a's and (q-eta-eps)k b's remain,
with denominator <=k. The fraction of type words extending v is at least

    p^(gamma A(v)) q^(gamma B(v)) = mu_p(v)^gamma.         (4)

Let h=z b b a be the fixed central branch, and
D_k=max_{|A/k-p|<=eta} d(k,A). Omit absent central lengths.
For each remaining length k>=J allocate a disjoint half-open interval
inside [0,1) of width

    w_k = 6 D_k^(1/gamma)/mu_p(h) + 6 p^(eps k/2).        (5)

One interval serves ALL its central ranks: equal-length words of
different ranks cannot have prefix conflicts. Since beta/gamma>1,
the sum over k>=J is at most 1/2 for sufficiently large uniform J.
Here mu_p(h)>=q^(H+3) is fixed below, so J need not depend on z.
More generally it suffices that sum_{k>=J} D_k^(1/gamma) tends
uniformly to zero for some gamma>1 and suitable fixed eta, rather
than the polynomial bound (1).

In the Bernoulli(p,q) interval tree, take the first cylinder containing
the midpoint of the allotted interval with width <=w_k/2.
It is contained in the interval, and its parent had width >w_k/2.
Since each child has at least q=1/3 times the parent's width,
its mass is >w_k/6. Let its word be v_k. By (5),

    mu_p(h v_k)>D_k^(1/gamma),
    mu_p(v_k)>p^(eps k/2).

The second inequality and mu_p(v_k)<=p^|v_k| imply |v_k|<eps k/2.
Choose J so that |h|<=eps k/2 for k>=J. Thus |h v_k|<=eps k.
By (4), for every central rank A at this length the number of
literal words of that type extending h v_k is at least

    binom(k,A) mu_p(h v_k)^gamma >= m(k,A).

Select exactly m(k,A) such words, independently for each rank.
These are distinct and prefix-free at equal length. For distinct
lengths the v_k cylinders are disjoint, hence headers incomparable.
This is an integral construction, not fractional mass packing.
It preserves each individual central type and uses EXACTLY the
central source cardinality. The floor term in (5) is important: without
it a very sparse type could force a header longer than the length
where the hypergeometric estimate is valid.

## 4. High lane and joint marker

For the remaining j>=J terms with A/j>p+eta apply A23's
[all-high-bias theorem](all-high-bias-agent23.md), Sections 1--5,
inside the fixed branch zbbb. That theorem requires only literal
distinctness and fixed density separation (not UD or Kraft for the
subprofile). Its uniform cutoff and linear constant depend only on
eta and the branch length H+3; choose J above its cutoff. It includes
arbitrary near-pure types and pure-a words. This is the second
explicit author-level dependency.

Together the three disjoint lanes and the head prove (2).
No source word is counted twice; all exceptions are outside z.

Write d=B(z)<=H. At N use the all-a continuation of z and
2^(d+1)-2 distinct continuations having exactly one additional b.
Their total weight is

    2^(N-d)+(2^(d+1)-2)*2^(N-d-1)=2^N.

When d=0 use just the all-a continuation. There are enough distinct
one-b suffixes if N-H>=2^(d+1)-2. All avoid zbb, so there is no
conflict with either reserved lane or the outside leaves. The marker
cost is 2^(d+1)-1, and the fixed additive gap G=H+2^(H+1) suffices
even if K<H. The same replacement realizes the short and marker
demands simultaneously.

## 5. Return probabilities imply the hypotheses

All concatenations of source words fix o. UD makes the map from finite
sequences of codewords to literal words injective, including across
different sequence lengths. Sum their nonnegative Bernoulli masses
over all literal lengths:

    sum_{r>=0} (sum_C mu_p(w))^r <= sum_{k>=0} u_k(p)=G_p. (6)

If G_p is finite, (6) gives delta>=1/G_p. The action has infinite
root orbit by hypothesis; the stabilizer contains <C>, so <C> has
infinite index. No parsing assumption beyond literal UD is used in
(6). Both return bounds in the statement give a uniform finite G_p.

For 0<A<k, theta=A/k is the mode of Bin(k,theta). Indeed the
adjacent atom ratios on either side of A straddle 1, and decrease.
Chebyshev places at least 3/4 of its mass in |X-A|<sqrt(k);
there are <=2sqrt(k)+1<=3sqrt(k) possible integers there. Hence

    binom(k,A) theta^A(1-theta)^(k-A) >= 1/(4 sqrt(k)).    (7)

Every central source word returns at its full length. If
u_k(t)<=M(k+1)^(-s) throughout a fixed neighborhood, (7) gives

    d(k,A) <= 4 sqrt(k) u_k(theta)
            <= 4M (k+1)^(-(s-1/2)).

Apply the theorem with beta=s-1/2>1. This is why the cutoff s>3/2,
rather than s>5/2, is sufficient: a header is shared across all
ranks at each length.

For the exponential bound at the single bias p, use the exact
likelihood identity

    binom(k,A) p^A q^(k-A)
      = binom(k,A) theta^A(1-theta)^(k-A) exp(-k D(theta||p)),

where D is binary relative entropy. By continuity D(p||p)=0;
choose fixed eta0>0 so D(theta||p)<=c0/2 on its band.
Equations (7) and the p-return bound imply
d(k,A)<=4M sqrt(k) exp(-c0 k/2). This satisfies (1) for any
fixed beta>1. Uniform tilted estimates are not needed in this case.

## 6. Isoperimetry, nonreversibility, and bounded free-group rank

Let P be the p-biased transition operator on the joint orbit
(counting-measure l2); it is a convex combination of permutation
unitaries. Let S=(P+P*)/2, with symmetric stochastic entries s_xy.
Suppose for every finite nonempty E the boundary
b(E)=sum_{x in E,y notin E} s_xy >= h0 |E|, h0>0.

For a finitely supported nonnegative g, coarea gives

    h0 ||g||^2 <= (1/2) sum_xy s_xy |g_x^2-g_y^2|.

Cauchy--Schwarz bounds the right side by
sqrt(E_S(g) * (1/2)sum_xy s_xy(g_x+g_y)^2)
<=sqrt(2 E_S(g) ||g||^2), where
E_S(g)=<g,(I-S)g>. Thus E_S(g)>=h0^2 ||g||^2/2.
For real or complex f use g=|f| and | |f_x|-|f_y| |<=|f_x-f_y|,
then density. Set kappa=h0^2/2.

For Q=(I+P)/2, contraction of P and the real-part bound give

    ||Q f||^2 <= (1-kappa/2)||f||^2.

No reversibility or aperiodicity of P is required. Since Q^(2k) is
a nonnegative binomial mixture of powers of P, its diagonal at o
dominates (binom(2k,k)/4^k) u_k(p), and the largest of the 2k+1
binomial atoms is >=1/(2k+1). The l2 estimate therefore gives

    u_k(p) <= (2k+1)(1-kappa/2)^k.                         (8)

This is uniformly exponential and establishes the expansion corollary.

For an infinite-index subgroup H of F(a,b) with free-group rank r,
its Schreier covering graph is a connected infinite undirected
4-regular multigraph when every positive labeled edge is counted
once (loops count twice in degree, parallel edges retained).
The fundamental group of the covering is H. For any finite nonempty
vertex set E, with internal edges e and c components, its cycle
rank e-|E|+c is <=r: a spanning forest of the induced graph extends
to a spanning tree of the covering, so the induced nonforest
edges give independent graph generators. Consequently its number
b_und(E) of crossing edges is

    4|E|-2e >= 2|E|+2c-2r.

If |E|>=2r this is >=|E|; if |E|<2r it is at least two
by connectedness, infinitude and even parity. In either case
b_und(E)>=|E|/max(1,r), including r=0.
Every positive labeled crossing edge contributes at least q/2
to b(E), even if both directed orientations are present.
Thus h0>=1/(6 max(1,r)). Substituting into (8) yields

    u_k(p) <= (2k+1)(1-1/(144 max(1,r)^2))^k.

This provides constants uniform for r<=R, and also for C contained
in any rank-R infinite-index overgroup, by using that overgroup's
action. No rank bound is imposed on the generated subgroup in the
overgroup corollary.

## 7. Scope and remaining obstruction

The new packing lemma uses one length header, not one type header;
it proves linear cost with arbitrary numbers of near-critical slopes,
including arbitrarily dense collections of lengths. It differs from
A33's fixed-slack few-near-critical-slopes theorem: the condition is
relative literal type sparsity, rather than a bound on slope count.
It does not prove linear cost from fixed weighted slack alone.

In an unbounded-ratio sequence of actual infinite-index UD sources,
the positive action cannot have a uniform exponential return bound
(or the stated uniform tilted polynomial bound). In particular no
uniform positive edge expansion, nor a uniform free-group rank
bound on infinite-index overgroups, is possible. This is a structural
reduction, not an unrestricted solution: finite-index actions, and
infinite-index actions with small expansion and dense critical
types, remain open. No original-solution count changes.

The proof is analytic. The stock and high-side inputs are explicitly
the existing author-level theorems linked above; independent
persistent-identity reviews and external priority are pending.
