# A uniform one-edge improvement to the alternating two-wing SNN construction

Agent 66, 2026-12-11. Author-level theorem; independent review and scoped priority pending. The original Conjecture 2.6 is already externally disproved; this is a stronger lower bound for the still-open exact strongly non-nested extremal number, not a new original solution count.

**Theorem.** For integers k>=4 and n>=4k-5,

    (k-1)n + binom(k-2,2) + 1 <= ex_<(n,SNN_k)
                              <= (k-1)n + binom(k-1,2).

Thus the remaining gap is at most k-3, rather than k-2. In particular 3n+2 <= ex_<(n,SNN_4) <= 3n+3 for n>=11. The upper bound is the source's Theorem 2.5. We prove the new lower bound for n=4k-5 and then extend.

## Construction and notation

Put r=k-1>=3 and N=4r-1. Let A=(A_1,...,A_r), C=(c_1,...,c_(2r-1)), B=(B_1,...,B_r) be consecutive intervals of [N]. Set T_i=c_(2i-1) (1<=i<=r) and H_i=c_(2i) (1<=i<r). The [alternating two-wing base](strong-two-wing-agent66.md) has the full clique C, every wing-to-token edge, no other ordinary edges, and all edges of length >=N-r. Its edge count is rN+binom(r-1,2).

Keep every edge of this base except T_1 B_1 and T_2 B_3. Add exactly three edges

    x = A_1 H_(r-1),    y = A_2 B_1,    z = H_1 B_2.

They are distinct and were absent, the deleted edges were present, and all five are shorter than N-r. In integer labels these additions are (1,3r-2), (2,3r), (r+2,3r+1) and deletions (r+1,3r), (r+3,3r+2). The new count is rN+binom(r-1,2)+1.

An edge of length >=N-r cannot occur in a nonnested (r+1)-matching: every other edge must have an endpoint strictly outside its span, but there are at most r-1 outside vertices. Disregard these unusable edges in the proof. A and B have no internal edges. Apart from x,y,z, every edge has a core endpoint and every wing-to-core edge meets a token.

## Crossing-block facts

By definition SNN is a sequence of mutually separated crossing blocks; for a block with a edges, the 2a used endpoints sorted in increasing order are paired by equal rank across the midpoint. In a block with no wing-to-wing edge, let m,h count its used A,B vertices. The core endpoints occur in the middle ranks and m+h<=a. Put q=a-m-h. The used core endpoints are, in order,

    q ordinary left endpoints,
    h partners of the B vertices (in increasing B order),
    m partners of the A vertices (in increasing A order),
    q ordinary right endpoints.

The central list of h+m partners is the *partner cluster*. If it consists only of tokens, successive partners have gap at least 2 in C. A wing-meeting block therefore consumes at least 2a-1 consecutive core positions in its span, and an interior block at least 2a. Each adjacent cluster gap of length one can save at most one position from the former bound. Distinct block spans are disjoint, and at most one block can touch each wing. Consequently an SNN of r+1 edges cannot use only ordinary edges: its core-span demand is at least 2(r+1)-2=2r>2r-1. If all edges are in one block meeting both wings, at least two unit-gap savings are needed.

For x used in a block without y, H_(r-1) is the first A partner (A_1 is first). It can be followed by at most T_r, so m<=2; if m=2 there can be no trailing ordinary core endpoints, i.e. q=0. For z used in a block without y, H_1 is the first B partner: the only earlier core vertex is T_1, which would have to pair with B_1 before B_2, but T_1B_1 is deleted. Thus q<=1, and B_2 is the first used B vertex, so h<=r-1. These facts do not assume saturation of the core.

Suppose a block has z as first B partner, h=r-1, and every remaining B partner is a token before H_(r-1). Then the remaining r-2 distinct tokens must be precisely T_2,...,T_(r-1) in order, and all B_2,...,B_r must be used. This requires the deleted edge T_2B_3. The same deleted edge obstructs a block whose B partners are T_1,...,T_(r-1): T_1 cannot pair with B_1, hence h=r-1 forces B_2,...,B_r and again T_2B_3. These are simple saturated-rank facts.

## Case 1: the special wing-to-wing edge y is used

Every other block would have to lie entirely before A_2 or after B_1, where there are no edges (before A_2 there is just A_1, after B_1 only B vertices). Hence the entire target is a single crossing block of r+1 edges. The edge y has rank exactly 2 in the crossing pairing: at most one left endpoint precedes A_2 and at most r-1 right endpoints follow B_1. It follows that A_1 is the first left endpoint and every B_2,...,B_r is used as a later right endpoint.

Write p for the partner of A_1; it is a core token or H_(r-1). The r-1 partners of B_2,...,B_r are core vertices strictly before p, in increasing order (there are no other usable wing-to-wing edges). If z is absent, these partners are all tokens. There are exactly r tokens, and p<=T_r, so they must be T_1,...,T_(r-1), giving the deleted T_2B_3. This includes p=H_(r-1). If z is present, B_2 is paired with H_1; B_3 must pair with a token after H_1 other than T_2. The remaining r-2 B partners all belong to T_3,...,T_r, so they use every one of these tokens. No p is strictly later than T_r, a contradiction. This covers all occurrences of y, including both other additions.

## Case 2: y absent, only x used

If the block using x meets only A, then for m=1 its cluster has no unit-gap savings, so the ordinary core-span budget still rules out the target. For m=2, the second A partner must be T_r, the trailing q=0, and a=m=2. This block extends from A_1 to the last core vertex T_r. No earlier or later block has an edge, because both wings are independent and y is absent. Thus the whole matching has size two.

If the block using x also meets B, all edges of the target lie in this one block (everything outside its span lies in the wings). Two unit-gap savings are necessary. The only possible unit gaps have H_(r-1) as endpoint. Both must occur, so the partner cluster contains T_(r-1), H_(r-1), T_r consecutively; m=2 and q=0. Thus h=r-1 and the B partners are exactly T_1,...,T_(r-1). The saturated-rank contradiction T_2B_3 above applies.

## Case 3: y absent, only z used

If the z block meets both wings, it must be the whole target. Because H_1 is first B partner, it is the first vertex of the partner cluster and can give at most one unit-gap saving; every other partner is a token. The needed two savings are impossible.

If the z block meets only B, it has a=h+q<=r-1+q edges, with q<=1. Since H_1 is its first B partner and has only T_1 before it in C, any earlier blocks have at most 1-q core vertices available. Each edge of an earlier block uses a distinct core vertex, so all earlier blocks have at most 1-q edges in total. Later blocks lie in B, where there are no edges. The total is at most (r-1+q)+(1-q)=r.

## Case 4: y absent, both x,z used

For r>=3, x and z cross, so they lie in the same crossing block; it meets both wings and contains the entire target. Here h<=r-1, q<=1, m<=2, and m=2 implies q=0. Therefore a=h+m+q=r+1 forces h=r-1. The B partner cluster begins with H_1 and consists thereafter of r-2 tokens before H_(r-1), hence precisely T_2,...,T_(r-1); the deleted T_2B_3 is forced. This is impossible.

Together with the ordinary-edge budget (no x,y,z), these cases exhaust every possible target.

## Extension, count and scope

Appending a new largest vertex v to any SNN_k-free ordered graph and connecting it only to the first r vertices preserves avoidance and adds exactly r edges. Indeed a target containing such a new edge has at most r-1 vertices strictly outside that edge's span, impossible for its other r nonnested edges. Iterate to any n>=N; the excess is unchanged. The theorem follows.

At k=4 the example improves 3n+1 to 3n+2 for n>=11. For larger k it uniformly improves the earlier alternating bound by one; it does not assert global optimality. The exact linear gap is at most k-3. The prior de Castro preprint concerns the ordinary NN extremal problem; see the [priority correction](../resources/de-castro-prior-work.md). No new original solution count. The current scoped search found no matching strong-only construction, but the full external manuscript was not accessible and novelty remains provisional.

## Independent local checks

[Python exact checker](../sims/strongwingdefect66.py) independently implements a prefix dynamic program using increasing chains on every cut (no MILP/floating point), and cross-checks it against literal endpoint subsets and all crossing compositions. Passed 315 unrelated random graphs, 1,661,784 literal forbidden patterns for r=3,4,5, and all 48 DP profiles r=3..50, with exact edge counts and maximum SNN size r. The pattern was suggested by small MILP search; neither optimization output nor finite testing is needed for the unbounded proof.

[Lean](../sims/StrongWingDefect66.lean) checks nine universal scalar/rank lemmas and a concrete literal r=3 graph check. Nine universal declarations depend only on propext and Quot.sound; the finite check on propext only. Lean 4.36.0-rc2 locally PASS. The graph-to-rank decomposition and case analysis remain prose. The finite r=4 kernel computation was not completed and is not claimed (the exact Python checker covers it).

Next obligation: seek further coordinated defects, or prove that saturation of the source's short/long inequalities is incompatible with SNN avoidance. A proof of the remaining one-edge upper gap at k=4 would be particularly valuable.
