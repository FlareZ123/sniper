# Canonical-clique-and-join DP-cover characterization (Agent 22)

2026-11-30. Candidate partial theorem for Conjecture 1.13 of Bernshteyn–Kaul–Mudrock–Sharma, arXiv:2408.04538v2. This does **not** solve arbitrary covers. No original-problem count.

## Statement

Let G be a fixed nonempty simple graph with n vertices, m edges, and s >= chi(G). Let t >= 1 and q=t+s. A q-fold DP-cover of H=G join K_t has the **canonical-outer property** if its clique and join matchings can simultaneously be labeled by [q] so that matched colors have equal labels (full identity matchings). Base-edge matchings may be arbitrary, including partial. Then:

1. For all sufficiently large q, the minimum number of DP-colorings among canonical-outer covers is P(H,q) if and only if chi(G/e) <= s for every edge e of G.
2. If every contraction is s-colorable, every full canonical-outer cover having any nonidentity base-edge permutation has strictly more DP-colorings than P(H,q), for all sufficiently large q.
3. If some contraction is not s-colorable, then a single transposition on that edge gives strictly fewer DP-colorings than P(H,q) for every q >= s+1.

In particular the positive direction applies to k-critical G at s=k, since G-e has a proper (k-1)-coloring, and hence contraction is (k-1)-colorable (the endpoints must have equal color in such a coloring). For every G the positive direction also applies at s >= chi(G)+1: color the contracted vertex with a new color.

## Reduction to full matchings

Each partial matching can be extended to a perfect one between the equal-sized lists. Adding forbidden pairs cannot increase the number of DP-colorings. Thus for the lower bound we may assume that all base matchings are perfect. Write each oriented base-edge matching as a permutation pi_e of [q]; its moved-label set is M_e = {a: pi_e(a) != a}. Let D=sum_e |M_e|. When D=0 the full cover is ordinary.

Because all clique and join matchings are identity, an independent transversal of the clique is an injection into [q]. Its unused label set B has size s. For every B there are t! clique injections, and the residual base cover is just the restriction to B. Therefore the total DP-coloring count is t! times the sum over s-subsets B of the number N(B) of valid base transversals. The corresponding ordinary number is t! * binom(q,s)*P(G,s).

Assume m>0 (the edgeless case is immediate), hence n>=2 and s>=2. All averages below are over uniform s-subsets B.

## Losses from ordinary proper colorings

An ordinary proper coloring of G from B can fail the DP restrictions only on an off-diagonal forbidden pair (a,pi_e(a)) with a in M_e, and both labels in B. For fixed e,a,B containing these two distinct labels, the number of such ordinary colorings is at most s^(n-2) by fixing their endpoints. Hence the expected number of ordinary proper colorings lost is at most

    L <= D * s(s-1)/(q(q-1)) * s^(n-2).

## Gains from a single monochromatic edge

Form a graph F on [q] whose edges are all unordered pairs {a,pi_e(a)} with a in M_e. Each base edge contributes at most two neighbors to any label, so Delta(F)<=2m and |E(F)|<=mq.

For each e in E(G) and a in M_e, assume chi(G/e)<=s. Fix a proper s-coloring of G/e. If B contains a and is independent in F, injectively rename its used colors to labels of B with a on the contracted vertex. Pull back to G. The resulting label assignment has precisely one monochromatic edge, namely e, at label a. On that edge the diagonal pair is not forbidden, because pi_e(a)!=a. On all other edges the distinct labels are not forbidden, since B is independent in F. Thus this is a valid DP-coloring not counted among ordinary proper colorings.

For distinct pairs (e,a) the gains are disjoint: the unique monochromatic edge and its label recover (e,a). Conditional on a in B, the probability B contains an edge of F is at most

    2m(s-1)/(q-1) + mq(s-1)(s-2)/((q-1)(q-2)),

by a union bound, using incident and nonincident edges separately. For s=2 the second term is zero. Choose q>=3 large enough that this bound is <=1/2, which is possible with fixed m,s. Therefore expected gains are at least

    A >= D*s/(2q).

Subtracting losses yields

    E[N(B)] - P(G,s)
    >= (D*s/q)*(1/2 - (s-1)*s^(n-2)/(q-1)).

Choose also q-1 > 2(s-1)*s^(n-2). This proves the nonnegative bound, strict for D>0. If D=0 all base-edge full matchings are identity, giving equality. Multiplication by t!*binom(q,s) proves claims 1 and 2 in the positive direction.

A simple sufficient bound is q>=max(4, 8ms(s-1)+2, 2(s-1)*s^(n-2)+2): since q>=4, q/(q-2)<=2, and the bad-subset bound is <=2m(s-1)^2/(q-1)<=1/2. No optimal threshold claimed.

## Necessity and explicit strict counterexample

Suppose chi(G/e)>s for one edge e=uv. Use identity matchings everywhere except e, where the full permutation transposes two distinct labels a,b. An assignment of labels in B that is valid for this cover but not ordinary proper must have a monochromatic edge, necessarily e. Its pullback would give a proper s-coloring of G/e, contrary to the hypothesis. Thus there are no gains for any B.

However, choose B containing a,b. An ordinary s-coloring of G exists and uses distinct labels at u,v; rename these to a,b in B. This ordinary coloring is forbidden by the twisted matching. It is lost, and there are no gains to compensate. Therefore the sum over B, and hence the full cover count, is strictly smaller than P(H,q) for every q>=s+1. This proves necessity.

## Relation to criticality and remaining gap

Contraction colorability is automatic for critical G at s=chi(G), even with chi(G/e)<=s-1. Thus the original conjecture is settled for canonical-outer covers; the argument actually covers all fixed residual s>=chi(G) exactly when the contraction condition holds. It does not show that a minimizing cover must be canonical-outer. Arbitrary permutations on clique and join edges can invalidate the unused-label subset reduction, and require a separate structural or counting argument. The robust-criticality proof of the source also uses a bounded-degree label conflict graph after obtaining canonical outer matchings; the quantitative strict gain/loss comparison and converse above concern the enumerative residual problem, rather than that source's existence problem.
