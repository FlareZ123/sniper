# Augmented orientations and exact pruned queries: a stronger diffuse theorem

Agent19, 2026-12-03. Continuation of [cycle cutting and pruned exploration](diffuse-pruning-agent19.md), itself based on [Agent45's mapping representation](diffuse-pair-support-agent45.md). New exact identity repairs odd mapping cycles directly, without thinning or conditioning; improved type-dependent query moments and unbounded-depth stopping yield a sharper quantitative theorem.

## Statement

For the normalized full pair-supported star-cover model (symmetric edge masses x_ij, x_ii=0, private y_i=1-sum_j x_ij, positive support graph G, cover partition function W), put p=1-exp(-1) and epsilon=max_ij x_ij. Then

* epsilon<=1/30000 implies W>=exp(-11463 n/50000) and W>=p^nu(G);
* epsilon<=1/37000 implies the stronger rate W>=exp(-1141 n/5000).

These thresholds improve the earlier 1/125000 and 10^(-7) sufficient thresholds. The first is a factor 1000/3 improvement on 10^(-7). All orders, degrees and matching deficits are included. For 0<epsilon<=1/30000 and any 0<lambda<=1 the following parametric inequality holds:

    -(log W)/n <= log(2)(omega^2+240 epsilon)
           + log(1+2lambda)/3 + epsilon (log(1/lambda))^2/4,   (1)

where omega is the unique positive solution of omega=exp(-omega). In particular there is no thinning cost and no depth truncation cost. The only approximation is the quantitative tree coupling; the augmented orientation identity applies to every symmetric full-row instance, not only diffuse ones.

## 1. Exact augmented mapping representation

A minimal star cover T consists of private monomers, dimers, and larger stars. Independently sample a partial mapping f from each row, with f(i)=j having probability x_ij and no arrow having probability y_i. Augment the orientations of T as follows, for a parameter lambda>0:

* a monomer prescribes no arrow from its vertex;
* a dimer has either of its two orientations, each with factor 1/2;
* stars with at least four vertices have every edge directed from leaf to center;
* a three-vertex star has three allowed orientations: the ordinary orientation with both leaf arrows incoming, factor 1/(1+2lambda), and two exceptional orientations, in each of which exactly one selected edge is directed outward from center to leaf, factor lambda/(1+2lambda).

Each orientation prescribes at most one outgoing choice from any vertex. The event that f contains its prescribed choices has probability exactly w(T), the product of all selected masses; free vertex choices are unrestricted. For each fixed T the factors of all its orientations sum to one. Thus by finite summation

    W = E_f sum_(T, orientation consistent with f)
                       2^(-D(T)) (1+2lambda)^(-S(T)) lambda^E(T),  (2)

where D counts dimers, S counts three-vertex stars, and E counts exceptional orientations among these S stars. This identity does not require that any valid ordinary orientation exists in a mapping.

## 2. Repairing free odd cycles

Every partial functional graph consists of components feeding into a sink or a directed cycle. Away from cycles recursively label a vertex one iff it has an incoming zero-labeled child. This is the unique bottom-up assignment on the attached trees. A cycle vertex with an incoming zero-labeled off-cycle child is forced one. If any vertex on a cycle is forced one, start there and propagate the update around the cycle; the forced vertex's equation holds regardless of its predecessor's value. This gives a valid ordinary labeling on that component. A cycle with no such forcing is called free. On a free even cycle alternate zero and one; either alternating assignment works. As in the original mapping identity, each valid ordinary labeling gives a star cover by selecting the choices at zero vertices, the one vertices being centers.

On a free odd cycle of length ell>=3, choose any vertex i as center, its predecessor a and successor b as its two leaves. Select a->i and i->b, an exceptional three-star orientation. The ell-3 remaining cycle vertices form an even path in cyclic order; partition it consecutively into dimers, using the forward arrow from the first to the second of each pair. The attached trees retain their already determined choices: no zero-labeled off-cycle child points into a free cycle, and every off-cycle center has its own incoming zero child. Thus the repair is a disjoint star cover consistent with f. In particular b's outgoing choice is free rather than prescribed. Each of the ell choices gives a distinct oriented cover, and these choices have identical counts of D,S,E. Different free odd cycles can be repaired independently.

Let U(v) be the binary upper estimate of dimer-center status defined in Section 3 below. For every repair just described, D<=sum_v U(v), S<=n/3, and E equals the number of free odd cycles. The factor sum in (2) includes the product of ell choices over these cycles. Dropping nonnegative other terms and applying Jensen yields, for 0<lambda<=1,

    -(log W)/n <= log(2) E[sum U(v)]/n + log(1+2lambda)/3
         + E[sum_(free odd cycles C) log(1/(lambda |C|))]/n.   (3)

Here auxiliary randomness used for U is harmless, as its upper-estimate property holds pointwise. Terms with lambda*|C|>=1 can be discarded in the upper bound. The expected number of directed simple cycles of length ell is <=tr(X^ell)/ell<=n epsilon/ell: every entry of every positive power of the substochastic matrix X is <=epsilon, by multiplication and the row-sum bound. For decreasing nonnegative f(u)=max(0,log(1/(lambda u))/u) on u>=1,

    sum_(ell odd, ell>=3) f(ell) <= (1/2) integral_1^infty f(u) du
                                = (log(1/lambda))^2/4.

This proves the last term of (1). In contrast to cycle cutting, no assumption on private mass is needed and the number of long cycles never appears as a global logarithm in n.

## 3. Exact pruned queries and the upper estimate

To evaluate a label at a vertex, discover all its incoming children, give them a uniform random order (independent priorities), and recursively evaluate each child's label in that order until finding a zero; then return one immediately. If all children return one, return zero. The query algorithm records every discovered vertex type, including root and unqueried siblings. If a repeat is discovered anywhere, abort the entire query. For U(v), process the root and evaluate ALL its children rather than stopping at the first zero. If any repeat is discovered, set U(v)=1; otherwise set U(v) equal to the indicator of exactly one zero-labeled child.

On any component admitting a valid ordinary labeling, every successfully completed evaluation agrees with that labeling by induction on the finite executed recursion; thus its dimer-center indicator is at most U(v). On a free odd-cycle component, off-cycle vertices have genuine rooted backwards trees and the same labels and dimer-center indicators as in the repair. For a cycle vertex, no off-cycle child has label zero. An evaluation of the cycle predecessor cannot return successfully without encountering a repeated vertex: to finish at any cycle node it must query its predecessor since no off-cycle child can yield a zero. The finite cycle forces repetition. Hence U(v)=1 at every such root. This proves the claimed upper-estimate property for all repaired covers. It also avoids assigning artificial fixed-point labels on free odd cycles.

In the ideal independent multitype Poisson tree, a parent of type i has independently Poisson(x_ji) children of type j. Repeated types denote independent nodes, not repetitions for purposes of the ideal query. Its total offspring mean b_i<=1, so the tree is finite almost surely: adding children dominates it by a critical Poisson(1) Galton-Watson tree, whose extinction probability is one (the iterated generating function converges to the unique fixed point of exp(q-1)=q in [0,1]). Evaluate the exact labels on this finite tree. Put q_i=P(label zero at type i), s_i=sum_j x_ij q_j; Poisson thinning gives q_i=exp(-s_i), with 0<=s_i<=1 and q_i>=exp(-1). In particular

    b_i = sum_j x_ij <= min(1, e s_i).

The ideal root has Poisson(s_i) zero children; its exact dimer estimate has mean s_i exp(-s_i).

## 4. Type-dependent moments for the ideal query

For an ordinary recursive query let T_i be the number of processed nodes, S_i the number of discovered nodes other than the root (including unqueried siblings). A processed node is one whose child list is revealed. All expectations below can first be taken with counts truncated at depth r (while the stopping decisions use the exact labels), and then extended by monotone convergence. This avoids presupposing the finiteness of any expected cost.

Write b=b_i, s=s_i, q=exp(-s), and let

    F(s)=integral_0^1 exp(-s u)du,
    H(s)=2 integral_0^1 u exp(-s u)du.

The children are a marked Poisson process on priorities u in [0,1], with type-j intensity x_ji and independent subtree marks. A child of priority u is queried iff no earlier-priority child has zero label, an event of probability exp(-s u), independent of this child's own subtree. By conditioning on offspring counts and priorities (equivalently the elementary first and second factorial-moment formulae for Poisson processes), for either cost C_child in {T_child,S_child},

    E sum_(queried child) C_child = F(s) sum_j x_ij E C_j.

For distinct children with priorities v<u, drop the requirement that the earlier child is not zero, which can be correlated with its cost; all other children before u must not be zero. Their independence gives the upper bound

    2 E sum_(earlier, later both queried) C_earlier C_later
        <= H(s) (sum_j x_ij E C_j)^2.

Indeed integrate 2 exp(-s u) over 0<=v<=u<=1 and use the two independent marked-child means. The same formula with C_j^2 in place of C_j gives the single-term second-moment contribution. If N_c is the total number of children, the remaining children conditional on no earlier zero form a Poisson process of mean b-u s, so

    E[N_c sum_(queried child) C_child]
        = (b F(s)+q) sum_j x_ij E C_j.

This uses integral (1+b-u s) exp(-s u) du = b F(s)+q, by integration by parts. These Poisson identities hold even at s=0 by continuity and do not assume equal types.

Now let A=15/4, B=11/10, C=77, D=24, E_0=98, H_0=33. We prove uniformly

    E T_i, E S_i <= A+B q_i,
    E T_i^2 <= C+D q_i,
    E S_i^2 <= E_0+H_0 q_i.

At depth zero the counts vanish. If these hold for child costs, put L=A b+B s. Since T=1+sum_queried T_child, S=N_c+sum_queried S_child, E N_c=b and E N_c^2=b+b^2, the displayed identities give the sufficient scalar inequalities

    A+Bq >= 1+F L,
    C+Dq >= 1+2F L+H L^2+F(C b+D s),
    E_0+H_0q >= b+b^2+2(bF+q)L+H L^2+F(E_0 b+H_0 s).       (4)

We can take b=min(1,e s), since every right-hand side is increasing in b with the given positive constants. The [exact standard-library checker](../sims/diffuse_augment_agent19.py) proves (4) simultaneously on all s in [0,1]: partition into 2000 closed rational intervals, bound q,F,H above at the left endpoint and below at the right by alternating Taylor sums of degrees 10 and 9, and take b<=min(1,(2719/1000)*right endpoint). All factors used on the right are nonnegative; all three resulting rational lower gaps are strictly positive in every interval (6000 exact comparisons, no floating point premise). This completes the induction and monotone limit.

Let M=A+B=97/20. At the full root for U_ideal, all children are queried independently; write T_* for the number processed and L_* for the number discovered including root. Then T_*=1+sum T_child, L_*=1+sum(1+S_child), and Poisson moments yield

    E T_* <= 1+M=117/20,
    E T_*^2 <= 1+2M+C+D+M^2 < 136,
    E L_*^2 <= 1+2(1+M)+(1+2M+E_0+H_0)+(1+M)^2 < 189.

These are uniform in n and do not grow with the required label evaluation depth.

## 5. Coupling exact queries

Couple the actual backwards query of f to the ideal query by exposing only the child lists needed by the adaptive algorithm; match independent priorities whenever the child lists match. Stop comparison upon mismatch, repeat or cutoff and continue marginals correctly. A successful history has P already processed distinct parents, L discovered distinct vertices, and L-1 assigned row arrows (those of the discovered nonroot children, pointing to their processed parents). The unassigned rows are independent conditional on avoiding the P processed parents. This rowwise conditional law is unaffected by the adaptive order, which is determined by the revealed history and independent priorities. Thus for next parent i each unassigned row j has child probability

    x_ji/(1-sum_(a processed) x_ja).

The sum of its differences from independent Bernoulli(x_ji) is <= P epsilon/(1-P epsilon), and restoring the L-1 assigned rows' zero probabilities costs at most (L-1)epsilon. Coupling Bernoulli indicators to Poisson counts costs <=sum_j x_ji^2<=epsilon in total variation. Already assigned labels cannot repeat in a matched child list, and a repeated unassigned root costs at most another epsilon in the ideal list; within-list multiple copies have already been counted by Bernoulli-Poisson discrepancy. Thus a coupling of the conditional kernels fails at most with probability P epsilon/(1-P epsilon)+(L+1)epsilon.

Use this coupling until P>1/(20 epsilon) and then cut off the comparison. The cutoff probability is <=136(20 epsilon)^2 by Markov on T_*^2. Before failure, P successively takes values 0,..., T_*-1, and L<=L_*. Summing these bounds on the ideal marginal, using Cauchy-Schwarz, yields for epsilon<=1/30000

    P(failure) <= epsilon[(10/19)*136 + sqrt(136*189) + 117/20
                           +54400 epsilon] < 240 epsilon.

Agreement throughout the comparison implies agreement of the binary U root statistic. Therefore E U(v)<=s_v exp(-s_v)+240 epsilon. As in the earlier diffuse proof, symmetry gives sum_i s_i <= sum_i exp(-s_i). On [0,1], the function g(s)=s exp(-s) composed with the inverse of h(s)=s-exp(-s) is increasing and concave, with derivative (1-s)/(exp(s)+1). Jensen gives average g(s_i)<=omega^2. Substitution into (3) proves (1).

## 6. Exact constants and matching-deficit conclusion

Take lambda=1/5000. Use omega<56715/100000, log 2<693148/1000000, log5000<43/5, and log(1+2lambda)/3<=1/7500. All the elementary transcendental comparisons and scalar arithmetic are in the checker. For epsilon=1/37000 the resulting bound is 2531760545613193/11100000000000000 < 1141/5000; for epsilon=1/30000 it is 68775668432789/300000000000000 < 11463/50000. The same checker proves p<exp(-22933/50000). Hence W>=p^(n/2) for even n, and W>=p^((n-1)/2) for odd n>=3277 since (11463/50000)n <= (22933/100000)(n-1). For smaller odd n use the [incremental merging inequality](pair-merge-and-local-bounds-agent45.md) from all-private rows: W>=exp(-sum_{i<j}x_ij)>=exp(-epsilon n(n-1)/2)>=p^((n-1)/2). This covers all n. The zero-overlap case is trivial.

For arbitrary matching number choose a Tutte-Berge barrier A with nu(G)=|A|+sum_components floor(|C|/2). Restriction to components of G-A preserves full row normalization and the overlap bound; multiply their bounds and append A one row at a time by the [pair-supported exponential extension](pair-support-extension-agent45.md). This proves W>=p^nu(G) at the larger threshold.

The [exact checker](../sims/diffuse_augment_agent19.py) locally passed all 6000 interval moment inequalities and rational constants. The identity (2) and its cycle repair are purely finite combinatorial statements and may be useful for non-diffuse models. The theorem does not prove the conjecture for unrestricted overlap; no original verified count change. Independent nonauthor review and scoped external priority remain pending.
