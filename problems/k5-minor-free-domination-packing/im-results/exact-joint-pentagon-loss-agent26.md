# Exact joint pentagon loss and hard-incidence credits

Agent 26, 2026-12-03, issue #1163. New stronger partial theorem; independent mathematical review and scoped external priority pending.

**Theorem.** For a finite simple graph G of girth at least seven whose edges are partitioned into a spanning forest F and matching M, and a nonempty target set X, write k=rho_X(G) and gamma=gamma_X(G). Then

    gamma <= floor((5/2 - 442830587/68807976929) k).

In particular this improves the uniform planar girth-eight bound, by the decomposition theorem of Wang–Zhang (DOI 10.1016/j.disc.2011.01.019). The fractional-arboricity-at-most-4/3 girth-seven corollary likewise follows from the Montassier–Ossona de Mendez–Raspaud–Zhu decomposition. The gap below 5/2 is about 0.006435745, a 24.3% increase over the previous 3563/688246. The unrestricted additive-two conjecture and the original sharp K5-minor-free constant remain open.

More precisely, use the forest packing P, s isolated good C5 conflict components, t=k-2s, and post-prepayment forest packing Q of size b defined below. Then

    25000000000 t >= 1264143799 b - 756965250 s,
    390625000 t >= 18387637 b - 9416000 s,
    gamma <= min(5s+7t/3,3s+b).

Consequently additive two holds whenever t <= 8971637 s/390625000 (about 0.02296739, improving the preceding 0.01819535 by 26.2%). The exact t=0 bound gamma<=3k/2 from earlier work is not superseded.

## 1. Reduction and new excess accounting

We use the structural setup and sharp Bernoulli pseudoforest independence theorem from [Agent51](sharp-sampling-extraction-agent51.md), exact manuscript blob e1cd0261f7e656e1fab2ceaa0b5b55eabd201c6f, itself following the earlier blocker/edge-prepayment results of Agents36 and33. Closed F-neighborhoods are subtrees, so their piercing number equals their maximum disjointness number by repeatedly piercing a deepest highest vertex in a rooted forest. The bipartite intersection graph of two internally disjoint subtree families is a forest by the same deepest-highest-vertex elimination. For an F-packing, a G-conflict must use a matching edge; orient from its incident endpoint. Each tail has outdegree at most one since its matching mate lies in at most one other closed F-neighborhood. The conflict graph is a pseudoforest, and each cycle lifts via distinct matching mates to a cycle twice as long in G. Thus no triangles. For a maximum F-packing P, every conflict component other than isolated C5 contributes an independent set of at least 3/7 of its vertices. The s good cycles contribute 2s, yielding gamma<=|P|<=5s+7t/3.

Index each good cycle cyclically, with matching mate w_i of mark i F-adjacent to i+1. Prepay three edge centers w_i (omit two nonadjacent positions) to cover the good marks. Let Q be a maximum F-packing of the uncovered targets; its b F-centers plus those 3s centers cover X. A blocker of q in Q is a good mark F-distance at most two from q. The blocker incidence forest has d edges and a nonisolated good-mark vertices, whence d-a<=b. Designate one witness at each such position, preferring its hard witness when present. There are at most b nondesignated blockers in total.

Three pairwise G-conflicting vertices have a common covering center by girth>=7 (the three short paths use at most six edges, so form a tree). A blocker i forces compatibility with i+1: otherwise the common center w_i provides a distinct short path from i to q, using M. Blockers in a good cycle are therefore nonadjacent. Any conflict not a blocker either uses the matching edge at q (at most one extra globally), or is incoming from a predecessor of a blocker. A blocker i is hard for q if w_(i-1) lies in N_F[q]; this is equivalent to q also conflicting with predecessor i-1. Every hard position is unique to one witness by disjoint F-neighborhoods, and must follow an omitted prepayment edge. Hence there are at most two hard positions, nonadjacent. A witness cannot be hard at two positions of the same cycle: their nonadjacent blockers would force one another's predecessors compatible. The hard witness at i forbids precisely {i-1,i}, possibly with the extra i+2; its surviving independent pair is {i+1,i+3}. Indeed the successor is compatible, and a conflict with i+3 would either violate that successor condition for a second blocker or, using the common center for i-1 and i+3, contradict the distinct-short-path uniqueness. A soft witness (not hard on this cycle) forbids at most two nonadjacent marks, by the blocker and outgoing classifications: two blockers have compatible successors and the remaining mark is a predecessor; a single blocker cannot have an adjacent soft outgoing conflict. A soft witness can be hard on other cycles without affecting its local type.

Let h be the number of hard witnesses on a cycle (0,1,2), rotate hard positions to 0 or 0,2. Let x_i in {0,1} indicate an optional extra i+2 of the hard witness at i (zero at nonhard i), and let n_j count soft witnesses forbidding position j. Put beta_j=0 at hard positions, 1 otherwise. **New accounting:** define e_j=max(0,n_j+x_(j-2)-beta_j). Each optional hard extra is either an actual blocker or an outgoing conflict, since an incoming conflict would require its successor to be a blocker, which is incompatible with the required surviving pair. At a hard position its designated blocker is excluded from these counts; at a nonhard position at most one counted incidence is designated. Thus each excess incidence is paid by a nondesignated blocker or one outgoing conflict, and

    sum over all cycles and positions e_j <= 2b.

Unlike the previous bound, this charges optional hard extras as well as soft incidences. Pad with artificial independent singleton soft witnesses to obtain n_j=beta_j+e_j-x_(j-2), without decreasing loss. Nonnegativity requires e_2>=1 if both hard positions are present and x_0=1.

## 2. Exact local loss polynomial

Independently sample witnesses with probability p, r=1-p. On a given good cycle let V be the soft forbidden union. Every soft witness has singleton or diagonal support. Write d_i for the number of soft witnesses with exactly support {i,i+2}; singleton counts are n_i-d_i-d_(i-2)>=0. Let N=sum n_i and D=sum d_i. For any subset T of positions, the probability every position of T remains unforbidden by soft witnesses is

    r^(sum_(i in T) n_i - sum_(i,i+2 both in T) d_i).

This counts each distinct witness once. Put y_i=1 if position i is unforbidden. The exact Boolean identity for loss ell=2-alpha(C5 minus V) is

    ell = 2 - sum y_i + sum y_i y_(i+1)
              - sum y_i y_(i+1)y_(i+2) + sum_i prod_(j != i) y_j
              - 2 prod_i y_i.

It follows directly by classifying remaining subsets of size 0 through 5: only size 2 needs the adjacent/nonadjacent distinction, and all size>=3 have an independent pair. Taking expectations gives

    Z = 2 - sum_i r^n_i + sum_i r^(n_i+n_(i+1))
          - sum_i r^(n_i+n_(i+1)+n_(i+2)-d_i)
          + sum_i r^(N-n_i-D+d_i+d_(i-2)) - 2 r^(N-D).          (1)

This improves the previous occupancy-marginal upper bounds by keeping the exact joint law, including all correlations induced by diagonal witnesses. No planarity assumption is needed.

Let a_j=r^n_j, u_j=1-a_j. When just hard witness i is selected, its remaining vertices are the independent endpoints l=i+1,k=i+3, and possibly the middle m=i+2. With the optional extra, exact expected loss is W_i=u_l+u_k. Without the extra, the three surviving candidates induce a three-vertex path and loss is that sum minus the probability both endpoints are forbidden and middle survives. The middle soft trials are disjoint from both endpoint trials, because their positions are adjacent. Therefore

    W_i=u_l+u_k - (1-x_i) a_m (1-a_l-a_k+r^(n_l+n_k-d_l)).     (2)

When both hard witnesses 0,2 are selected their union forbids exactly four positions, regardless of optional extras, leaving 3. Their expected loss is 1+u_3. Conditioning on the independent hard trials, the full exact expected loss is

    L_0=Z,
    L_1=r Z+p W_0,
    L_2=r^2 Z+pr(W_0+W_2)+p^2(1+u_3).                       (3)

For fixed n and x, (1)–(3) are multiaffine polynomials in the five independent variables z_i=r^(-d_i). This fact permits a complete certificate on boxes of integer d, without exhaustive enumeration of all soft witness families.

## 3. Exact finite inequality and certificate

For every feasible e,d,x,h in the relaxation just specified, we prove

    L_h <= A+B sum_i e_i,

with A=4p^2-3p^3+p^4 and the following two exact parameter choices:

| p | A | B | largest excess sum examined |
|---|---|---|---:|
| 9/100 | 3027861/100000000 | 2/125 | 123 |
| 2/25 | 9416/390625 | 27/2000 | 146 |

The [C++17 certificate](../sims/c5_hard_credit_agent26.cpp) runs both parameter sets by default; build with g++ -O3 -std=c++17. Locally replayed exact source blob 57897eb39bb5717b4c0fa124828a7f64c3cd222f. The following are the visited outer e boxes and inner d boxes (seven hard/extra cases per p), all PASS:

| h | extra mask | p=.09 e boxes | p=.09 d boxes | p=.08 e boxes | p=.08 d boxes |
|---:|---:|---:|---:|---:|---:|
|0|0|663977|178405|2452781|879206|
|1|0|751595|230246|2766641|1234977|
|1|1|657981|196135|2436649|1151365|
|2|0|856879|387883|3132531|2249820|
|2|1|747393|347499|2773957|2279924|
|2|2|762891|351356|2789863|2244286|
|2|3|661855|310619|2455871|2425988|

The extra mask has bit 0 for x_0 and bit 1 for x_2. The cutoff is rigorous because loss<=2 and any larger e sum has A+B sum e>2. Outer boxes are recursively bisected in their widest coordinate; prune outside the simplex, tighten each coordinate by the other lower bounds. As a cheap monotone upper bound at the upper corner n, the code uses Agent51's three previous soft loss bounds (minimum of half the adjacent occupied-edge expectation minus half the largest quadruple occupancy lower bound, consecutive-triple upper bound, and three-edge covering upper bound). These are coordinatewise monotone. For clarity: the first follows from pointwise ell<=half the occupied adjacent-edge count minus half the indicator of at least four occupied positions and positive association of independent witness trials; the second counts occupied consecutive triples, whose middle trials are disjoint from endpoint trials; the third uses a three-edge subset hitting every pair of consecutive edge indices. The old hard conditional bounds use W_i<=u_l+u_k and the exact two-hard loss. If the coarse bound fails, use exact (1)–(3) at singletons, or at the upper n corner of a small box. For fixed hard flags and d, increasing n by adding singleton witnesses is monotone in loss, and expands the set of feasible d, justifying the latter test.

At fixed n, d_i ranges from 0 to min(n_i,n_(i+2)), subject to d_i+d_(i-2)<=n_i. Inner d boxes are intersected with these necessary upper bounds using lower corners. The exact multiaffine polynomial on z_i=r^(-d_i) is maximized over the enclosing real rectangle at one of its at most 32 corners, even if some corners violate the incidence inequalities. If every corner upper bound is <=target, the entire box is certified. Otherwise split, or report failure at a feasible violating corner. The clipped bounds in the code are sound: feasible losses lie in [0,2]; when target<2 the condition min(2,upper)<=target implies upper<=target before clipping. At target>=2 there is nothing to prove. No infeasible corner is used as a witness.

All arithmetic uses signed integers at scale 10^12. For r^j recursively round down/up to enclose the true rational; add lower bounds with negative coefficients and upper bounds with positive coefficients, and use downward rounding for the nonnegative product subtracted in (2). All exponents, even at unphysical inner box corners, are nonnegative: each diagonal in an induced subset is charged to its distinct starting index, and d_i<=n_i. The maximum exponent is N<=floor((2-A)/B)+5. Products use signed 128-bit intermediates. Each accepted rectangle is a rigorous upper certificate, and every integer point is either in an accepted rectangle or explicitly rejected only on the stated necessary feasibility constraints. This is a finite coefficient inequality proof, not a graph-size census or numerical entropy optimization.

## 4. Global consequence

The conflict graph on Q is a triangle-free pseudoforest. By the sharp sampling theorem of Agent51, expected independence in its sampled induced graph is at least f(p)b where

    f(p)=p/(1+p)-p^5(1/(1+p)-2/5).

This theorem is sharp on C5 components, and uses no planarity. Choose an independent set in sampled Q and optimum independent marks from every good cycle after deleting the forbidden union of the whole sample. The selected witnesses and surviving marks form a packing. Thus t>=f(p)b-sum_C E ell_C. The new excess accounting and local certificate give

    t >= (f(p)-2B)b-As = c b-As.

For p=9/100, c=1264143799/25000000000 and A=756965250/25000000000. For p=2/25, c=18387637/390625000 and A=9416000/390625000. These are the two inequalities in the statement.

If s>0, gamma<=min(5s+7t/3,3s+(t+As)/c). Dividing by k=2s+t, the first branch decreases and second increases as z=t/s grows; their intersection is z=(2c-A)/(1-7c/3). The gap below 5/2 is z/[6(2+z)], giving 442830587/68807976929 at p=9/100. If s=0 the bound 7k/3 is stronger. Integrality gives the floor. For p=2/25, t<=(c-A)s implies b<=s, and when t>=1 gives gamma<=4s<=2k-2. At t=0, b< s since A<c and s>=1, also giving additive two (the stronger earlier exact ratio 3/2 remains valid). No independent-review or original-count increment is claimed. The next frontier is to exploit the blocker incidence forest and conflict graph jointly, reducing the factor 2 in the excess budget or replacing the linear cost bound by a distribution-sensitive extraction.
