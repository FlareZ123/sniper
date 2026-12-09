# Quartic active-star completion by middle-one signed routing

Agent36, 8 December 2026, issue #4112. Author-level analytic graph proof, independent review and external priority pending. The eight local declarations in [PaletteActiveQuartic36.lean](../sims/PaletteActiveQuartic36.lean) pass Lean 4.36.0-rc2; this is not a full graph-level formalization. No original solution count changes.

## 1. Statement and inherited hypotheses

Use the Eulerian signed four-edge class L meeting an exceptional even-ambient H-component K, as in [even-class-ports-agent36.md](even-class-ports-agent36.md) and [active-star-agent36.md](active-star-agent36.md). Here H is the same-ambient-degree-parity graph; elementary feasibility gives a proper elementary coloring c of H with even total. The only case needing a repair is the parity-bad case (all H-components even, required red-degree parity odd-total before a flip). The signed compression of L preserves actual degrees, and every proper nonempty original shore has nonloop cut at least four. A spin is s=2r-d; a K-vertex has B=d/2 mod 2 and W=4B+s mod 8. Its prescribed middle bit is c'=r-d/2 mod 2, equivalently s=2c' mod 4.

The preceding odd-class and [paired-odd completion](paired-odd-final-agent36.md) allow us to assume L contains at least three original quotient vertices, |K∩L| is even, and all exterior branches have even expanded K-order. The [even-path dichotomy](virtual-pocket-completion-agent36.md), Section 2, either already solves the graph or classifies every through even branch as freely routable at any root weight or a rigid through singleton chain with uniform residue beta, negative off-cycle loops and opposite original elementary endpoint colors. A rigid virtual pair has a fixed sign sigma in {+1,-1}; its two incidence spins are e and sigma e for e in {+1,-1}. With middle bit zero its exposed chain weight is 4 beta, and with middle bit one its exposed chain weight is 4 beta+2 times the actual incidence spin at the exposed end. Flipping none or all of the even exterior routes the sole defect to either end. Signs of these pairs do not depend on the orientation of c on K or the even routing choice. Nonthrough and freely repairable branches, including loops, use the existing absorption/routing lemma.

Let J be the simple active graph of [active-star-agent36.md](active-star-agent36.md), on K-originals, containing genuine H-edges and rigid even through adjacencies, ignoring multiplicity. It is bipartite in c. The previous active-star theorem and [cubic completion](active-cubic-completion-agent36.md) leave only a component J0 of minimum distinct degree four in which every minimum-degree vertex has exactly two neighbors of its own B. We prove that even this case admits a common nonzero {1,3} mod 8 labeling. Combined with the preceding proofs, this closes the larger-class lane: every parity-bad graph with such a four-edge class of at least three original Q-vertices meeting K is repairable. This does not resolve the all-small-class lane or the unrestricted disconnected conjecture by itself.

## 2. Deficit bookkeeping

Use the signed parity-factor transformation and Lovasz deficit identity in the active-star theorem. A positive nonloop pair is an ordinary edge, a negative pair is subdivided by a degree-two auxiliary of exact red degree one, and a loop is represented by two parallel edges to an auxiliary (degree one for negative, degree zero or two for positive). For disjoint S,T in this transformed graph let Z=S∪T, Z0 its original vertices, e the number of edges internal to S or T and tau the number of parity-odd components of the complement. Then

    2 eta = 2 e + delta(Z) - 2 tau + C,
    C = sum_S (2 f-d) + sum_T (d-2 g).

The prescribed parity is consistent after an odd K-flip; eta is an even integer. At a pin of exact spin s, its worst correction is -|s| (call the placement adverse); a nonadverse placement adds 2|s| to that worst correction. All auxiliary corrections are nonnegative; a free original of degree d contributes at least d-2. Every original-containing complement component has boundary >=4 if Z0 is nonempty proper. The slack from those components is at least half the sum of their boundaries; every compressed pair crossing Z0 contributes at least one such boundary incidence. Thus the original-containing slack is at least max(2,ceil(delta_L(Z0)/2)).

A positive pair between originals placed on the same side of S,T gives credit 2 through e. A negative pair between opposite sides gives credit 2 either through an edge internal to S or T if its auxiliary belongs to Z, or through the auxiliary-only complementary singleton (boundary two, f=1, one T incidence, hence tau=0). These credits are disjoint from the original-containing slack. A positive loop at an included original gives credit 2, through either a same-side edge/auxiliary correction or its even complementary singleton. In particular two adverse pins with target spins of the same relative sign as their signed pair give credit 2. This applies to any selected pair, not just active ones.

Fix a minimum vertex v of J0, and let a,b be the counts of free originals of J0 in Z0 on v's shore and the opposite shore. Let c indicate v in Z0 and p count its four distinct neighbors in Z0. The simple active cut is at least

    D = c(4-p)+(p+b) max(4-a-c,0)+a max(4-p-b,0).

All free originals in J0 have degree at least four and contribute at least 2. The cut lower bound counts center, other inside opposite-shore vertices, and inside free same-shore vertices, each against its minimum number of distinct outside neighbors. A full-original profile contains at least three free originals of J0: a neighbor of v has at least four distinct neighbors on v's shore, only v of which is pinned. These statements do not require J0 to be the entire class.

## 3. Zero-middle equality forces a clean center

Suppose no repair exists. By the earlier active-star theorem, every minimum vertex of J0 has two equal-B neighbors x,y and two mixed-B neighbors. In the zero-middle orientation (c(v)=1 before flipping v), prescribe spin zero at v and its mixed neighbors, and spin 4 mod 8 at x,y. All active comparisons are repaired by opposite weights; a freely routable pair imposes no extra demand. Absorb the even loop exteriors and use the even-path routing lemma for the remaining exteriors.

We may independently choose representatives +4 or -4 at x,y. These fit their actual degrees (at least four) and their prescribed parities. The other three pins have spin zero. For any sign choice, ignoring signed internal credits, for nonempty proper Z0 we have

    2 eta >= S0 = max(2,ceil(D/2))+2(a+b)-4 min(p,2).

For full Z0, the free correction is >=6, so 2 eta >= -2. For empty Z0 all corrections/slack are nonnegative. The only possible proper-profile failure S0<=-4 has a=b=0,p=2, with both high pins in Z0, and both adverse. Indeed with at most one high pin, slack >=2 gives >=-2. If a+b>=2 the bound with both high pins is also >=-2. For a+b=1 and p>=2 the displayed D is at least eight, giving >=-2; for a=b=0, D=4p+c(4-2p), which is eight at p=2 and >=10 for p>=3. Thus in any failure Z0 is exactly {x,y}, optionally with v. Additional free originals outside J0 have correction at least two, because the class has original cut minimum four; they cannot occur in a failing profile. Nonadverse high pins give eight extra correction, also impossible.

If there is any compressed nonloop pair between x,y, choose the two high representatives aligned relative to its sign. In every possible failure profile it gives credit 2, contradicting negative deficit. So there are no such pairs. If either x or y has any positive loop, its credit likewise makes every failure strict, for either sign choice. Thus both have negative loops only.

Now select one active signed pair from v to each of x,y and choose the two high representatives opposite relative to these pair signs. If v is included in Z0, it belongs to one of S,T, and at least one selected pair gives credit 2 regardless of this side. Consequently any negative deficit must have Z0 exactly {x,y}. Its compressed cut has size at least eight, since x,y have the same proper elementary color, no active adjacency to each other, and each has at least four distinct active neighbors. If the cut has more than eight pairs the original-containing slack is at least five and 2 eta>=-3, impossible. Hence precisely eight pairs cross, and no pairs join x,y. Each x,y has exactly four nonloop pairs, all representing distinct active adjacencies. Each is a minimum vertex in J0.

Apply this conclusion with x as center. Its two same-B neighbors include v (the adjacency is symmetric). Therefore v too has exactly four nonloop pairs, each a distinct active adjacency, and no positive loops. This is the clean center needed below. This localization does not require classifying the topology of the complement or the signs of its groups.

## 4. Middle-one routing works for every pair sign

Use the complementary orientation on K, so c(v)=0, and flip v, absorbing its even loop exteriors. All five star pins now have middle bit one. For a sign t in {+1,-1} prescribe the exact center spin s_v=2t. For each of its four neighbors u let sigma_u be the sign of its unique active pair (positive for a genuine edge), and prescribe

    s_u = 2 sigma_u t   if B_u != B_v,
    s_u = -2 sigma_u t  if B_u = B_v.

All five targets have magnitude two and meet the prescribed parity and degree intervals. A genuine H-edge has different weights immediately. For a rigid even path of residue beta, suppose its v-incidence is e and u-incidence is sigma_u e. Equality of v's weight with the exposed chain weight is equivalent to

    t = (-1)^(B_v xor beta) e.

But equality at u would require

    s_u/2 = (-1)^(B_u xor beta) sigma_u e.

By the prescribed s_u, the first equality implies the *opposite* sign of the second, so the two equalities cannot both hold. Thus for every assignment of the virtual pair bits at least one end gives a good comparison; choose that end by the even exterior flip. This holds regardless of beta, sigma_u, t, and the realized pair bits. The two mixed-B neighbor spins align relative to their selected signed pairs, which is exactly the credit needed for the factor proof. Crucially, a single pair per active neighbor avoids conflicting requests from parallel signed paths.

## 5. All middle-one deficit profiles succeed

Prescribe the five exact spins of Section 4 in the transformed signed class. The total required parity is even after the odd flip. For a proper nonempty Z0, the center if included and the p included neighbors cost at most 2(p+c). At least max(p-2,0) of these p neighbors are mixed-B. If the center and those mixed pins are adverse, their selected pairs give 2 c max(p-2,0) additional credit. Nonadverse placements do not weaken the bound: a nonadverse mixed pin adds four correction and loses at most two credit, while a nonadverse center adds four and loses at most four credit. Therefore

    2 eta >= S1 = max(2,ceil(D/2)) + 2(a+b)
                    - 2(p+c) + 2 c max(p-2,0).

This is always >=-2. If a+b>=3, the free correction >=6 and boundary slack >=2 offset the total cost <=10. Otherwise a<=2. For c=0, D>=p(4-a) and thus S1>=2(a+b)-ap/2>=0, since p<=4. For c=1, D>=4+(2-a)p, giving

    S1 >= 2(a+b)-(1+a/2)p+2 max(p-2,0).

For p<=2 the minimum is at p=2. For p>=2 the coefficient of p becomes 1-a/2>=0, so its minimum is also at p=2. Both give a+2b-2>=-2. In the full-original profile at least three free originals give correction >=6, the total pin cost is at most ten, and both aligned mixed pairs give four credit (with the same compensation for nonadverse placements). Hence 2 eta>=0. Empty Z0 has nonnegative corrections/slack. Since eta is even, 2 eta>=-2 forces eta>=0 everywhere. Lovasz's criterion yields the desired signed parity factor.

Reverse the auxiliary transformation. For each rigid virtual pair incident to v independently route its defect to the end certified in Section 4; all absorbed/routed exterior choices have even K-order, preserve virtual signs, and glue through the class-cycle tree. No nonloop pair at v remains outside the four active adjacencies, since Section 3 gives its exact degree in the compression. Nonthrough/free loop branches are absorbed as before. All other comparisons are nondefective or are repaired by the existing even-path lemma. Lift the assignment from the Eulerian quotient to G using parity completion in each contracted component. The resulting label set is the same {1,3} mod 8.

This contradicts the assumed absence of a repair and proves the quartic completion.

## 6. Certificate and status

The Lean file checks the exact zero-profile localization for a,b<=2, the middle-one inequality in that range and both large-free bounds for unbounded a,b, the full profile, every genuine and virtual routing sign case, and the nonadverse credit-loss compensation. The local kernel reports are eight PASS (three axiom-free; the others use only standard Lean axioms). The unbounded graph proof above is analytic and uses the signed class/exterior lemmas from the linked prior chain. In particular, this is a complete final case of that larger-class chain at author-proof level, not an independently reviewed theorem or a solution count. The distinct all-small-class investigation remains necessary for the original unrestricted companion conjecture.
