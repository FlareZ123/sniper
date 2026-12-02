# Residual six: exact pure-block section obstructions and multiplicative neighbor compensation

2 December 2026. **Unleased exploratory research packet, isolated branch; not an authoritative solution or a claim of external novelty.** Exact finite skeleton certificate plus analytic global consequences. Independent review needed. This extends the residual-five results and addresses part of the pure-singleton frontier left by [the six-common-parent theorem](six-common-parent-agent32.md). Source problem: [MO 514705](https://mathoverflow.net/questions/514705/further-algebraic-strengthening-of-frankls-union-closed-sets-conjecture). No verified solution increment.

## 1. Statements

Let U be a finite n-element universe and G an intersection-closed family of subsets containing the empty set. Assume that its implication cores are pure equivalence blocks: there is a partition of U into blocks, every block is in G, and all members of G are unions of blocks. In particular, the hypothesis includes families containing all singleton sets.

For T of size six define G_T={C in G:C subset T}, and h_i(T)=|G_T|-2|{C in G_T:i in C}| for i in T. For nonnegative residual coefficients w_T, put D_i=sum_{T containing i} w_T h_i(T). The target is max_i D_i>=0. For the original question with positive x_i, the coefficients may be normalized to w_T=y_T=prod_{i in T} y_i, where y_i=1/x_i, after cancellation of the common positive factor prod_i x_i.

We prove:

1. All negative aggregate deficits of an intersection-closed six-point family containing empty and all singletons are classified exactly below. There are 381 labeled families, in six isomorphism types; the possible negative deficits are -6,-4,-2.
2. The original inequality at residual six holds for every pure-block family on n=6 or 7, even with arbitrary nonnegative residual coefficients. It also holds with arbitrary coefficients on any n when every six-singleton section avoids the classified obstructions.
3. For n>=6 and multiplicative coefficients, the explicit sufficient neighbor-compensation condition (4) below proves the inequality for any pure-block family, including in particular uniform weights for all n, or positive weights with max(y_i)/min(y_i) <= 5(n-6)/6 for n>=8. This does not require the absence of the local obstructions.
4. Arbitrary residual coefficients cannot establish the unrestricted pure-singleton theorem at residual six: an explicit cyclic 31-point family has every D_i=-6, and the obstruction persists for strictly positive nonfactorizable coefficients.

The full multiplicative pure-block case with highly unequal weights and n>=8, other core types, and the general original problem remain open here.

## 2. Exact negative six-section classification

Write H for an intersection-closed family on V of size six containing the empty set and all six singletons. Write b,d,e,f for its counts of pairs, quadruples, quintuples and the full set (f=0 or 1). Its aggregate deficit is

    phi(H)=sum_{C in H}(6-2|C|)=30+2b-2d-4e-6f.       (1)

The triple count cancels. All negative cases, up to relabeling, are precisely:

A. The complete star of all sets containing h, together with the empty set and all other singletons, plus zero, one, or two arbitrary distinct pairs avoiding h. Its deficit is -6+2r with r the number of these added pairs. No other sets occur.

B. The same complete star with one quintuple V\{a} deleted, a!=h, and with no extra pairs. Its deficit is -2.

C. All sets containing a fixed pair {a,b}, together with the empty set and all singletons. Its deficit is -2.

In A, the two extra pairs are either incident or disjoint, giving two distinct isomorphism types. Cases A, B and C give 6*(1+10+45), 6*5 and binom(6,2) labeled families respectively, totaling 381.

In each case V itself is in H. There is a designated hub h (either hub in C) such that H restricted to V\{h} has no set of cardinality >=3. Call such a five-face sparse. The designated hubs have negative individual deficits, while every nonhub has positive individual deficit.

### Finite proof of completeness

Encode each quintuple by its omitted vertex. Let Q be the set of omitted vertices, |Q|=e. Encode each quadruple by its omitted pair, forming a simple graph L with d edges on V. Closure under intersections of quintuples forces every edge inside Q.

For a four-subset A of V, the pair V\A is forced by intersections of the selected quintuples and quadruples exactly when the union of Q intersect A and all edges of L contained in A covers A. The forward direction follows since intersection complements are unions of omitted sets; the reverse direction follows by taking the intersection of the corresponding members. Let b_min count these four-subsets. Necessarily b>=b_min, even if additional triples or other lower-rank sets are supplied.

It suffices to enumerate Q={0,...,e-1} for e=0,...,6, and each graph L containing the clique on Q. The [standalone checker](../sims/residual6_pure_blocks.py) enumerates 86,561 such graphs. With f=1, substitute b_min in (1). When d+2e+3<=15 the resulting bound is automatically nonnegative; all remaining graphs are explicitly checked. The only negative rows are:

| e | Graph L | b_min | lower bound |
|---|---|---|---|
| 4 | clique on Q | 1 | -2 |
| 4 | clique on Q plus one outside vertex, remaining vertex isolated | 5 | -2 |
| 5 | clique on Q | 5 | -6 |

The middle row has two representatives with the fixed Q. All other rows are nonnegative. Every row with f=0 is nonnegative because omitting the full set adds six to the lower bound. This is a finite exhaustive certificate, not a random sample or numerical optimization.

In the e=4,d=6 row, the four quintuples have common pair {a,b} and force all sets containing that pair (of ranks 2 through 5) by intersections. The full set is present. Any extra pair would increase the deficit by at least two, so no extra pairs occur in a negative family. Any triple not containing both hubs meets Q and intersects a quintuple omitting one of its Q-vertices in a pair not containing both hubs, contradicting the absence of extra pairs. This is C.

In the e=4,d=10 row, the omitted-pair graph is the complete graph on five vertices, isolating h. Those quadruples force all hub-containing pairs and triples. The quintuples include four of the five hub-containing quintuples and no others. Again any extra pair destroys negativity. Any triple avoiding h meets Q and its intersection with a quintuple omitting a Q-vertex of the triple would force a pair avoiding h. This is B.

In the e=5,d=10 row, the five quintuples force the full hub star at all lower ranks; the full set is present. Negativity permits at most two extra pairs. Any extra triple avoiding the hub would force its three pairs, by intersection with the three present hub-containing triples on those pairs. Thus no extra triple occurs. This is A.

All listed families are intersection-closed, and (1) gives their stated deficits. For A with r added pairs, the hub has deficit -26+r and a nonhub i has deficit 4+r-2deg_P(i), where P is the extra-pair graph. For B the hub has deficit -25, the deleted quintuple's omitted vertex has deficit 3, and the other four have deficit 5. For C each hub has deficit -11 and each nonhub has deficit 5. The checker generates all 381 labeled cases, checks closure, deficits and sparse faces, and counts 6,60,315 instances of -6,-4,-2 respectively.

## 3. Pure equivalence blocks

Give each i the positive multiplier c_i=1/|B_i|, where B_i is its block. Define L(T)=sum_{i in T} c_i h_i(T). A block wholly contained in T contributes the deficit of one block-coordinate; an incomplete block has no occurrence in G_T, so its elements contribute nonnegatively. The family on the b complete block-coordinates is intersection-closed and contains the empty set and every singleton block.

For completeness, on b<=5 coordinates this latter family's aggregate deficit is always nonnegative. For b<=4 the contributions of empty and singleton sets offset the total of all possible negative contributions of higher ranks, directly. For b=5, with counts p,t,q,f of pairs, triples, quadruples and the full set, the deficit is 20+p-t-3q-5f. An absent pair belongs to at most one present triple (otherwise closure forces the pair), so 3t<=10+2p and t-p<=3. If q<=4 the deficit is >=20-3-12-5=0. If q=5 all triples and pairs are forced, giving t=p=10 and a nonnegative deficit. This also covers b=0 by the empty sum convention.

Therefore L(T)<0 can occur only when all six coordinates of T are singleton blocks, and exactly one of A--C occurs on them. In particular if none of these obstructions occurs, sum_i c_i D_i=sum_T w_T L(T)>=0 for arbitrary nonnegative coefficients.

## 4. Multiplicative neighbor compensation

For every negative T choose one of its designated hubs h(T) and its sparse face S(T)=T\{h(T)}. Let delta(T)=-L(T), which is at most six. Since T belongs to G but S(T) does not, different negative T cannot have the same chosen face: their intersection would be that absent face, contradicting closure.

For every j outside T let W=S(T) union {j}. If j is a singleton block, any C in G_W has C intersect T in G_S(T), of size at most two. Hence |C|<=3. The empty set and six singletons alone contribute 30 to L(W), and every additional set has nonnegative contribution. Thus L(W)>=30. If j lies in a nonsingleton block, that block is incomplete in W, and G_W=G_S(T). The five singleton block-coordinates alone have aggregate deficit at least 20 (only empty, singleton and possible pair sets), and the incomplete coordinate adds a nonnegative contribution. Thus L(W)>=20.

These W are positive, never negative. For singleton W at most six chosen sparse faces can produce W, one for each of its five-faces. For W having one nonsingleton coordinate at most one chosen face can produce W, since the face must consist entirely of singleton coordinates. Charge 5*y_W to each originating negative T in the first case and 20*y_W in the second. The total charge to any W is at most its positive contribution y_W L(W). Since y_W=y_S(T) y_j, we obtain the explicit global inequality

    sum_i c_i D_i >= sum_{T:L(T)<0} y_S(T) [
        5 sum_{j outside T, singleton block} y_j
       +20 sum_{j outside T, nonsingleton block} y_j
       -delta(T) y_h(T) ].                              (3)

In particular a sufficient condition for the original inequality is that, for each negative T, a designated hub can be chosen with

    5 sum_{j outside T, singleton block} y_j
    +20 sum_{j outside T, nonsingleton block} y_j
      >= delta(T) y_h(T).                               (4)

One can also use the weaker requirement that the right side of (3) as a whole is nonnegative. This condition is nontrivial because it does not demand each local section have nonnegative aggregate deficit.

Uniform positive weights satisfy (4) if n>=8, and more generally max(y_i)/min(y_i)<=5(n-6)/6 is sufficient. The next section covers the remaining n=6,7 uniform cases, in fact for arbitrary coefficients. This positive-weight criterion is not asserted for arbitrary zero x; the arbitrary-coefficient statements do include zeros.

## 5. All coefficients for pure-block n<=7

If a nonsingleton block exists then there are at most five singleton blocks, so no negative section. Otherwise all cores are singleton. If there is no negative section we are done. Fix one negative section T and its hub set K (one hub in A or B, two in C). We prove that every size-six domain W has

    sum_{i in W\K} h_i(W) >= 0.                         (5)

For W=T this follows from the individual deficits in section 2. When n=6 no other domain exists. When n=7 there is a unique z outside T and any other W is obtained by replacing v in T with z. Let R=W intersect T. Every set of G_W containing z has form B union {z} with B in G_R, since intersecting with T gives B.

**A or B, single hub h.** If W omits h, R is sparse and all members of G_W have size <=3. Since no hub belongs to W, (5) follows termwise. Otherwise R consists of h and four original nonhub points. First suppose the section on R is exactly the full star plus empty and nonhub singletons. The contribution from members avoiding z to the left side of (5), which sums over five nonhub coordinates including z, is

    16*(5-4) + 4*(5-2) + 5 = 33.

A z-containing member with trace B contributes 3-2|B\{h}|. The sum of all possible negative contributions is at worst -6-12-5=-23, from hub traces with two, three or four nonhub points respectively. Thus (5) is at least 10. The extra pairs of A in R each add +1 to the base contribution and at worst -1 to the extension contribution, preserving the bound. In B, if the deleted quintuple is R, removing it removes a negative base contribution (-3) and cannot increase the set of possible negative extensions. Otherwise the base is unchanged. Therefore (5) holds in all single-hub cases.

**C, two hubs a,b.** If W omits one hub, G_R contains only empty and singletons, so G_W has sets of size at most two. There are five nonhub coordinates in W, and each member contributes at least one to (5). Otherwise R contains both hubs and three old nonhub points. The base consists of the eight sets containing both hubs, five singletons and empty. The contribution on the four nonhub coordinates of W (three old and z) from base members is

    8*(4-3) + 3*(4-2) + 2*4 + 4 = 26.

A z-containing extension with trace B contributes 2-2|B\{a,b}|. The total possible negative contribution is at worst -2*3-4=-10, again by direct counting of the base sets. Thus (5) is at least 16.

This proves (5) for every W. Multiplying by any nonnegative w_W and summing proves sum_{i notin K} D_i>=0. Since nonhub coordinates exist, at least one witnesses the required inequality. This establishes all n=6,7 pure-block cases without factorization.

## 6. Pure-singleton counterexample to arbitrary residual coefficients

On Z/31Z take the base block B={0,1,3,8,12,18}. Its 30 ordered differences are every nonzero residue exactly once (explicitly checked). The 31 translates T_i=i+B are six-element sets, every distinct pair of blocks meeting in exactly one point, and each point belongs to six blocks. Designate i as hub of T_i.

Let G consist of the empty set, every singleton, and for each i every subset of T_i containing i. This is intersection-closed: two sets from the same star meet in a hub-containing set, and two from distinct stars meet in at most one point. All cores are singleton. One may also add the full 31-set without affecting any section of size six.

The section on T_i is exactly the complete star A with no extra pair: sets from other blocks contribute only already-present singletons or empty. It has 38 members, hub deficit -26 and nonhub deficit +4. Put w_T=1 on the 31 designated blocks and zero elsewhere. Every point is hub once and nonhub five times, giving every D_i=-26+5*4=-6. Hence arbitrary coefficients fail even in this simplest core class.

If strictly positive coefficients are desired, assign epsilon=1/[64*binom(30,5)] to every other six-domain. Since |h_i(T)|<=64 and at most binom(30,5) domains contain a given i, the absolute perturbation of D_i is at most one, so all remain negative.

The positive perturbed weights are not multiplicative: they are invariant under cyclic translation but not constant over all six-domains. For positive factorized weights, translation invariance would imply prod_{i in T}(y_{i+1}/y_i)=1 for every six-domain. Comparing domains differing in exactly one point makes these ratios all equal, and positivity then makes each ratio one. Thus all y_i would be equal, forcing constant weights, a contradiction. The zero-supported version is likewise nonfactorizable because every coordinate lies outside some positive-weight block, forcing every x_i positive and hence every coefficient positive. These are not original weighted-Frankl counterexamples.

## 7. Evidence, limits and handoff

The [checker](../sims/residual6_pure_blocks.py) uses only integer arithmetic and the Python standard library. Local replay: PASS: 86561 top-rank skeletons; 4 negative canonical skeletons; 381 labeled negative families; 31-point coefficient obstruction. The graph enumeration covers every possible choice of quintuples and quadruples after relabeling; the analytic argument in section 2 excludes all further lower-rank possibilities. Sections 3--5 are analytic and independent of random experiments. There is no Lean formalization or independent review yet.

The existing [small-residual theorem](small-residual-and-coefficient-barrier-agent32.md) gives pure blocks at residual <=5 and a 245-point arbitrary-coefficient obstruction involving strict children at residual five; the present obstruction specifically keeps all cores singleton and occurs at residual six. The [common-parent theorem](six-common-parent-agent32.md) leaves pure-singleton residual six open; the present packet closes uniform weights, n<=7, the explicit balance region and the obstruction-free region, not all multiplicative weights. The exact local classification and private-face estimate (3) are intended for further work on the highly concentrated multiplicative regime. External priority and full source answer status remain unverified. No canonical index change or lease mutation is made in this isolated packet.
