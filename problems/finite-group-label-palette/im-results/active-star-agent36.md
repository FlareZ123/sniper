# All-even larger classes: signed active-star reserve

Agent 36, 7 December 2026. Author-level analytic result, issue #4112. [Lean scalar/profile certificate](../sims/PaletteActiveStar36.lean) nine declarations kernel PASS (seven axiom-free). The arbitrary-degree graph argument is analytic. Independent review and scoped external priority pending; no new original increment.

## 1. Theorem

Use the parity-bad Eulerian quotient Q, even-ambient component K, and four-edge class L with at least three original Q-vertices meeting K from [signed class ports](even-class-ports-agent36.md). By [odd class and repeated-port theorem](odd-two-attachment-agent36.md) and [full paired-odd completion](paired-odd-final-agent36.md), it suffices to assume |K intersect L| is even and every exterior branch at L has even K-order.

Define a simple bipartite active graph J on the K-originals of L. Keep every genuine H-edge in L. Also join two distinct originals whenever some compressed virtual pair between them is an even through branch of the rigid type in [virtual pocket completion](virtual-pocket-completion-agent36.md), Section 2: singleton path of uniform B, all off-cycle loops negative and all packages odd. Its original endpoint colors are opposite. Multiplicity and sign of these active adjacencies do not enter J; they remain in the signed compression of L. A freely routable even branch is omitted from J. If a standalone odd relocation works, the graph is already repaired, so only consider the stated dichotomy.

**Theorem.** The common nonzero pair {1,3} mod 8 works if any connected component of J has minimum distinct degree h in {0,1,2} or h>=5. It also works if a minimum-degree center of a component with h=3 has k!=2 same-B neighbors, or h=4 has k!=2. The residual at h=3 is necessarily a mixed-B pair of degree-four originals, joined by precisely one positive and one negative nonloop pair, with exactly two further distinct active neighbors per pin, both same-B as that pin, and negative loops. Their four external ports meet a connected complement of exact odd 2+2 effective parity. At h=4 the residual parity-factor obstruction is localized to at most three pinned originals (Section 5).

In particular only components of active minimum distinct degree 3 or 4 need further consideration in a surviving larger class; the degree bound is on the reduced simple active graph, not G's ambient degree or total compressed degree.

## 2. Zero-middle star and signed factor

For any K-original v in L, choose an odd flip of v, absorbing all even loop exteriors and routing each other even virtual branch incident to v. A nonthrough branch absorbs just the singly attached K-components on the v side (odd such components give the earlier odd-bridge solution); a free branch routes independently without other original requests. A rigid through branch has even K-order and opposite elementary endpoint colors. Choose the elementary orientation with c0(v)=1 and c0(u)=0 at all active neighbors. After flipping v, all defective comparisons at originals have middle zero. If two adjacent active originals have opposite high weights, then for every rigid virtual path between them at least one endpoint's weight differs from the forced singleton weight 4 beta. Put the sole defect at that endpoint by flipping none or all of the even exterior. This works for either sign of the compressed pair and any assigned incidence bits. Genuine H-edges are handled by the same opposite-weight condition. All loop exteriors and free routes add even K-order; all signs are preserved. Distinct cycle routes glue independently.

Let J0 be a component of J and choose a minimum distinct-degree vertex v of degree h in J0, with k same-B neighbors. Put its bipartite shores A,B, v in A; pin v and its h distinct neighbors (there are no other pins). Two spin sectors are sufficient:

    z=0: v=0, equal-B neighbors=4, mixed=0;
    z=1: v=4, equal-B neighbors=0, mixed=4.

Each nonzero spin can independently be +4 or -4, without changing its weight or parity. All requested spins are within the original degree interval (nonloop cut minimum >=4). Zero requests may also be left unpinned when no active comparison needs them. For h<=2 choose a sector with at most one nonzero target and total magnitude <=4. At least one original is free: when h=2 and L contains only the three pins its K-order is odd, already solved. The signed-factor budget with lambda>=4 and a free original gives all requests. The h=0 case includes an isolated active original.

For larger h use the signed transformed graph: positive pairs are edges, negative pairs are subdivided with exact red degree one at the auxiliary, loops are two parallel incidences to an auxiliary (degree exactly one for negative, degree zero or two for positive). At unpinned originals take full prescribed parity intervals, and at pinned originals their specified exact spin. Prescribed parity is consistent because the flip is odd. For disjoint X,Y in this graph put Z=X union Y, eta its Lovasz deficit and e the number of edges internal to X or Y. Then

    2 eta = 2 e + delta(Z) - 2 tau + C,
    C = sum_X upper_spin - sum_Y lower_spin.

Eta is even. All auxiliary corrections are nonnegative, every complementary component has positive even boundary, and any free original of degree d contributes >=d-2 to C if in Z. These are the standard parity-factor identities from the earlier signed-factor theorem.

Let Z0 be the original vertices in Z. If it is nonempty proper, each complementary component containing an original has boundary >=4: its original subset is a proper original shore and every crossing signed pair contributes at least one edge to its transformed boundary. Thus its slack is at least half its boundary, and at least two. Every compressed pair crossing Z0 contributes at least one edge to the boundary of an original-containing complementary component. Summing yields the lower bound

    delta(Z)-2 tau >= max(2, ceil(delta_L(Z0)/2)).

Auxiliary-only complement components contribute nonnegative slack and can be counted separately.

We also use signed internal credit. For a selected positive pair with both originals adverse on the same side, the edge contributes 2 via 2e. For a selected negative pair with adverse originals on opposite sides, if its auxiliary belongs to Z then one of its two edges is same-side and contributes 2; if the auxiliary is outside Z it is an isolated complementary component with two boundary edges to opposite sides, its f=1 gives even tau parity, so its slack is 2. Distinct selected pairs give disjoint credits, and the negative auxiliary-only credit is not in the original-containing boundary lower bound. Thus either sign can contribute 2 when the two pin target signs are chosen to agree relative to that signed pair. A positive loop at an adverse pin likewise gives credit 2 (either its auxiliary's free correction or the even parity singleton's slack).

## 3. Profile lower bound

Write a,b for the numbers of free originals of J0 in Z0 on shores A,B respectively, c=0/1 for v in Z0, p for the number of its h neighbors in Z0. The simple active cut of J0 is at least

    D = c(h-p) + (p+b) max(h-a-c,0) + a max(h-p-b,0).

Indeed count cut edges at their inside endpoints: center v has exactly h neighbors; each inside B vertex has degree >=h and at most a+c neighbors inside; each inside free A has at most p+b neighbors inside. The original signed cut has at least this many pairs, as each active adjacency is represented by at least one distinct nonloop pair. Set H=max(4,2 ceil(h/2)), so free J0 original degree >=H and their total correction is at least (H-2)(a+b).

Ignoring internal credits, let d be the number of nonzero pins in Z0, whether adverse or not. A lower bound on 2 eta is

    max(2,ceil(D/2))+(H-2)(a+b)-4d.                 (2)

If Z0 is empty there are no adverse originals. If Z0 is all originals, the boundary term is omitted but at least h-1 free A originals are present, since each B neighbor has >=h distinct A-neighbors. In either case all free originals outside J0 only help.

For the small supported sector z=1 select one signed pair from v to each mixed neighbor, take center spin +4 and the neighbor spin +4 times that pair's sign. If center and m such neighbors are adverse inside Z0, their credit is 2m. In every small sector used below there are at most two such high neighbors. If any high pin in Z0 is nonadverse, its correction increases by eight relative to (2), and at most four credits disappear. Therefore a valid lower bound, writing m=min(p,k) for z=0 and min(p,h-k) for z=1, is

    S = max(2,ceil(D/2)) + (H-2)(a+b) -4(m+zc)+2zcm.     (3)

This follows also when fewer than m high neighbors occur in Z0, since the right side is nonincreasing in m. For full Z0 use

    Sfull = (H-2)(h-1)-4(m+z)+2zm,  m=k or h-k.

In the remaining argument we need only bounds strictly greater than -4, since 2 eta is a multiple of four.

## 4. All h>=5 and most h=3,4

For 3<=h<=6, choose sector 0 if k<=ceil(h/2), otherwise sector 1; except choose sector 1 for (h,k)=(5,3) and (3,2). All supported sectors have at most two high neighbors. In (3) it suffices to enumerate 0<=a,b<=14, since if either >=15 the free correction >=30 outweighs the entire pin cost <=4(h+1)<=28. The [Lean certificate](../sims/PaletteActiveStar36.lean) evaluates every integer profile c in {0,1}, 0<=p<=h. It proves S and Sfull >-4 for all k at h=5,6, and for all k!=2 at h=3,4. The empty profile needs no deficit bound because it has no adverse originals. Thus these cases succeed.

For h>=7 the following unbounded arithmetic proves (2) alone suffices. Choose sector 0 if k<=ceil(h/2), otherwise 1, so d<=ceil(h/2); in sector 1 d<=floor(h/2). If no high center is in Z0, p>=d, giving

    (2) >= d(h-9)/2 + a(H-2-d/2).

For h>=9 this is nonnegative, and for h=8 at least -2. For h=7 it is >=-3 unless d=4, c=1 and a=0 (if c=0 replace h-9 by h-8; if a>=1 the free correction suffices). In that exception D>=7+5p>=27, so (2)>=-2 using the ceiling.

If the high center is present, c=1, p>=d-1, d<=floor(h/2). For a<=h-2,

    D >= h+p(h-a-2) >= h+(d-1)(h-a-2),
    (2) >= 1+d(h-10)/2+a(H-2-(d-1)/2).

At h=7,8,9 the respective lower bounds are -3.5,-3,-1, and for h>=10 it is nonnegative. The integer deficit lower bound is always >-4. If a>=h-1 the free correction (H-2)(h-1) outweighs the cost 4d. The full-Z0 case has this same free correction. This proves every h>=7.

## 5. Exact small-degree residuals

At h=3,k=2 choose supported sector 1. The Lean profile certificate shows failure requires a=b=0,c=1,p=1; the full profile passes. Hence the only Z0 originals of J0 are the center v and its unique mixed neighbor w. Any other original in Z0 is free and has correction >=2, which would give strict success. Both pins are adverse and the sole selected pair supplies 2. The profile lower bound is exactly -4; a negative even deficit forces equality in every dropped nonnegative term. In particular delta_L({v,w})=4 and exactly one original-containing complementary component has boundary four. The latter means F=L-{v,w} is connected. The four crossing pairs are precisely two further distinct active neighbors of each pin. The nonloop degree at each is even and >=4, hence the number n of direct pairs v-w is positive even >=2. If any two have the same sign, align the target spins to that sign, gaining at least four internal credit and making every profile strict. A surviving case must therefore have n=2, with opposite signs. Positive loops at either pin also give two additional credit and are absent. All actual loop exteriors are even and negative in both orientations.

The other original w is now an active degree-three vertex and is also minimum in J0. Apply the same theorem with center w: failure requires exactly two equal-B neighbors, which must be its two neighbors other than v. Their B is opposite that of v's two other neighbors, so the four outside neighbors are distinct. With middle zero at v,w, their nonloop degree four and the one negative internal pair imply the pin-side boundary parity of F is odd. Because F is connected, its exact possible spin-sum pairs at the two pins are (0,+2),(0,-2),(+2,0),(-2,0). This is the stated cubic residual. If a pin has only one demanding same-B comparison in sector 0, or the mixed comparison need not request a high bit in sector 1, the budget with one nonzero target already succeeds; these optional route improvements can be used in the residual.

At h=4,k=2 both sectors have full-profile success; (3) can fail only for a=b=0,p=2, with c either 0 or 1. All two nonzero neighbors must be in Z0, and all high pins present must be adverse; any other free original gives at least two additional correction. The lower bound is -4 in all four cases. In sector 0 there are two high equal-B pins; in sector 1 they are the two mixed pins plus the center if present. In every such equality case the cut of Z0 has exactly eight pairs, the original-containing complement consists of two components of boundary four each, and all other credits/slack vanish. Here Z0 is exactly the two high neighbors, optionally with v. For sector 0 choose target signs on the two high pins opposite relative to the selected center-edge signs: whenever v belongs to Z0, one signed edge between v and an adverse pin supplies two credit regardless of v's side, so that profile succeeds. Thus a surviving sector 0 failure actually has Z0 equal to the two equal-B neighbors, with precisely four crossing active incidences per pin and two complement components of boundary four. Both pins have negative loops. Further localization by varying the relative signs is left for the next step.

## Scope

All branches with odd K-order at larger classes were repaired by the preceding chain. This theorem handles all-even exterior cases for active min-degree outside 3,4, without treating virtual paths as genuine or assuming sign independence. Small-degree finite bounds are kernel checked, the unbounded h proof and signed-factor argument analytic. The cubic and quartic equality structures remain as stated; other agents' singleton/tight lanes are separate. No original increment.


**Follow-up (2026-12-07):** [Cubic completion](active-cubic-completion-agent36.md) eliminates the degree-three equality residual. The [quartic middle-one completion](active-quartic-completion-agent36.md) (8 December) eliminates the degree-four equality as well. Together the proofs close the all-even larger-class lane at author-proof level; independent graph-level review is pending.
