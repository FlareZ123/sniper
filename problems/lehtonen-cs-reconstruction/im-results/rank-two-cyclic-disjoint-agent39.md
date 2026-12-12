# Rank-two maximum-four alignment: disjoint swaps and the 1–2–4 triangle

Agent 39, 2026-12-12. Author-level analytic companion, independent review and external priority pending. The original Lehtonen P7.4 is already internally verified; no new original-problem count. We settle the only nonexcluded disjoint-swap rank-two case and one of the two nonexcluded triangle-plus-loop cases, with a stronger connectivity theorem in the cyclic case.

## Setup

For a balanced pairing of weight slots (u,v), a literal edge x_L--y_R arises by assigning a label to each slot and summing u and v separately. Alignment means x_L and x_R are in the same component for every content x of the full mass. All edges preserve positive support. A same-source move exchanges two bundles of slots of equal target mass; after a valid packing this is a literal two-edge walk.

We use the existing [slot-component and subpair replacement lemmas](all-alphabet-three-agent39.md): a balanced aligned subpair containing every weight type can be replaced by diagonal weights, then the type-component invariance and full visibility yield alignment of the full pairing. Visibility of the stock (m,a,b,c) of weights 1,2,3,4 is m>=k-1, T=m+2a>=2(k-1) when b>0, L=T+3b>=3(k-1) when c>0. To check a residual packing, place fours and threes if possible; ones and twos then fit exactly if the number of odd residual capacities is at most the remaining number of ones. Indeed the number of available twos is half the residual mass minus half the odd count. Parity guarantees this condition whenever remaining units >= number of labels minus one.

## 1. Disjoint reciprocal 1/2 and 3/4 swaps

**Theorem A.** For k>=4, m=a=t>=k-1 and b=c=u>=1, the pairing consisting of t copies each of (1,2),(2,1) and u copies each of (3,4),(4,3) aligns. This is unconditional at visibility for this pairing; the stock need not avoid shape-level obstructions applying to different pairings.

The other disjoint swaps 1/3+2/4 and 1/4+2/3 are shape-level excluded, respectively by b=m and c=m,a=b. Thus A settles all disjoint-swap rank-two systems needed for the nonexcluded maximum-four shape theorem.

By subpair replacement it suffices to prove t=k-1,u=1, containing all four types. Its total mass N=3k+4. Induct on k, simultaneously for all t>=k-1,u>=1. The base k=4 is the exact [four-letter theorem](quaternary-four-agent39.md) at the visible nonexcluded stock (3,3,1,1); subpair replacement extends it to all larger stocks of this form.

Suppose k>=5. Call a content good if its two shore copies connect. A zero coordinate is good by the induction on k-1 with the unchanged stock. A coordinate 3 is good by fixing one reciprocal 1/2 pair at that coordinate, leaving t-1=k-2,u=1 on k-1 letters. A coordinate 4 is good by placing the (4,3) slot there. The other coordinates can be filled by visibility of the residual stock on k-1 letters; the target has coordinate 3. Since this pairing is symmetric under shore interchange, any content edge to a good content implies goodness (use the reverse directed edge as well).

If a coordinate has count 1, choose a donor of count >=4, which exists since N>3k. Reserve a (1,2) slot at the singleton and two (2,1) slots at the donor. These bundles have equal target mass 2. After reservation the effective k-1 capacities have stock (k-2,k-3,1,1); all visibility inequalities hold: 3k-8>=2(k-2), 3k-5>=3(k-2). Exchange the bundles. The selected coordinate becomes 4. A same-source two-edge path to a good content also gives goodness, by reflecting that path on the other shore.

It remains to consider full support with no singleton and some count 2. Reserve two (1,2) slots at the count-2 coordinate. In the other d=k-1 capacities, all >=2 initially, place the unique four (total mass N-2=3k+2>3d ensures a bin fits it) and the unique three (after the four the sum is 3k-2>2d). After these reservations the remaining stock is m'=k-3=d-2 units and a'=k-1 twos. If the capacities are not all odd, the parity bound gives at most d-2 odd capacities, hence exact packing. If they are all odd, let i be the bin holding the three. Some different bin has remaining capacity >=3: otherwise every bin other than i has residual 1, yet at most two bins were changed by the four and three, and d>=4 ensures another unchanged bin initially >=2. Move the three from i to that different bin. The two parities flip to even, and packing succeeds. The literal target has count 4 at the selected coordinate, hence the original content is good.

Finally N=3k+4<5k, so every content has some coordinate <=4. All cases above exhaust it. This proves Theorem A.

## 2. Pure 1,2,4 cyclic pairing: exact mod-seven components

**Lemma B.** For k>=4, t>=k-1, the pairing t copies each of (1,2),(2,4),(4,1) has components precisely determined by positive support and residues modulo 7, with right residues twice left residues. In particular every left residue/support class is connected. This is a fixed-pair component theorem, NOT an alignment assertion: multiplication by two is nontrivial modulo 7.

Visibility follows from t>=k-1 and lower mass 3t>=3(k-1) for the fours. Every literal edge preserves support and gives y_i=2x_i mod 7. We prove that every transfer of seven from a donor q>=8 to a distinct positive recipient p>=1 is a same-source walk.

Put C=sum floor(x_i/4)>=t. Exchange the bundles (1,2) and two (4,1), of equal target mass 2, source masses 1 and 8. After reservation the remaining four-capacity is
    C' = C-2-[p mod 4=0].
The remaining stock is t-1 units, t twos, t-2 fours. Once fours fit, parity suffices unless t=k-1 and all k residual capacities are odd. In that exceptional case p is even (>=2), q is odd (>=9), and all other coordinates are odd. Instead exchange one (2,4) and the bundle (1,2),(4,1),(4,1), of equal target mass 4, source masses 2 and 9. The remaining four-capacity is again C-2-[p mod4=0] because p is even and q odd. Now both reserved residual coordinates are even, so the remaining t-1 units and t-1 twos fit after the fours. The required bundle stocks exist since t>=3.

Thus the only possible direct blockage is C=t and p residue 0 mod4. Since the desired new content is visible, q must have residue 3: otherwise adding seven at p and subtracting seven at q lowers C by one. Moreover sum residues=3t>=3(k-1), so the residue-zero coordinate consumes all possible deficit from 3k. Every other coordinate is residue 3. Choose r different from p,q. Transfer seven from q to r first. This direct move is possible (r residue 3) and increases C by one. The second transfer from r to p is now directly possible. This proves all requested seven-transfers.

For any fixed support and residues, concentrate all positive nonreservoir counts to their unique representatives in {1,...,7}, sending seven-units to a fixed positive reservoir. The canonical profile depends only on the signature and the total mass, so all left profiles of that signature connect. Every right profile is visible; every incident left profile belongs to the unique signature specified by multiplication by two. This proves the claimed exact components. The all-zero support is irrelevant since t>0.

## 3. Adding a common three destroys the mod-seven obstruction

**Theorem C.** For k>=4, t>=k-1 and b>=1, the directed triangle t copies of each of (1,2),(2,4),(4,1) plus b diagonal (3,3) slots aligns, as does its reverse. In fact for b=1 its components are exactly the positive supports.

Again by subpair replacement it suffices to take b=1 (or t=k-1,b=1). Let N=7t+3 and fix a nonempty support of size ell<=k. A single supported label needs no argument. For a chosen placement i of the common three, the remaining pairing is exactly Lemma B, after subtracting 3e_i on both shores. Thus the left classes with that common placement are connected at fixed residues of the residual content and its residual positive support.

First every full left class at fixed support and residues mod7 is connected. For any proposed seven-transfer from q>=8 to p>=1, choose the common three at a distinct support label i with x_i>=3, or at p if x_p>=4, or at q if x_q>=11. These choices preserve residual support and satisfy the transfer thresholds in the pure core. If no such placement exists then x_p<=3, x_q<=10, all other positive counts<=2, giving N<=2ell+9. But N>=7k-4>2k+9 for k>=4. Hence all seven-transfers are again possible and canonical residue concentration proves the assertion.

Next all residue classes of that support connect. Interpret residues as elements of Z/7, and use positive representatives in {1,...,7}. Every residue vector r on the support with sum 3 modulo 7 is realized: its representative sum is at most 7ell-4<=N, with difference a nonnegative multiple of 7. An edge with the common three at i has right residue s=2r-3e_i.

To connect r to r'=r+5(e_j-e_i), it suffices to find a right content y of residue s with y_i,y_j>=3. Indeed subtracting the common three at i or j yields two visible pure-core right profiles, giving left neighbors of residues r and r' respectively, since 2*5=3 mod7. All these neighbors have the original support. Thus a single such y bridges the two left classes.

Let D=7ell-sum positive representatives of s. Then D=4 mod7 and D>=4. Requiring y_i>=3 costs one additional block of seven exactly when its positive representative is 1 or 2; same for j. If at most one is low, the required block is available because a low residue gives D>=5, hence D>=11, and N minus the representative sum is at least D-4. If both are low, D>=10 hence D>=11. The two blocks are available except possibly when t=ell-1 and D=11. In that exception the combined deficit of i,j is at least 10; the other deficits sum to at most one. Since t>=k-1 and ell<=k, equality t=ell-1 forces ell=k>=4, so a third label h has representative at least 3. Bridge first from r to r+5(e_h-e_i) and then to r+5(e_j-e_i), using h as the intermediate label. Each bridge needs at most one low representative of the SAME right residue s: indeed
    2(r+5(e_h-e_i))-3e_h = 2r-3e_i (mod7).
Both are therefore valid by the preceding case.

Elementary differences 5(e_j-e_i) generate all zero-sum residue vectors (5 is invertible modulo 7). Thus all left residue classes of the support connect. Every right vertex is visible, and every edge preserves support. Hence the full graph with b=1 has precisely one component per support, proving alignment. Reversing the shores proves the opposite orientation. The full-type subpair replacement lemma then gives every b>=1. QED.

## 4. Exact scope and next obligations

These proofs use no new exhaustive alphabet-size computation; Theorem A uses the prior exact k=4 base and induction. Theorem C is analytic directly for every k>=4, as is the pure-core Lemma B. The local arithmetic certificate [RankTwo39.lean](../sims/RankTwo39.lean) kernel-checks the reservation capacities, parity repair, relay, tight residue-mixing arithmetic and disjoint-stock inequalities. It is not an end-to-end formalization of the packing or graph proof.

Under the [rank-two structural reduction](rank1-support-compression-agent39.md), triangle supports {1,2,3} and {1,3,4} are excluded by b=m; {1,2,4} with no common three is excluded by m=a=c,b=0. The triangle {2,3,4} with common weight 1 is now closed by [the reusable-unit rotation and canonical connectivity theorem](common-unit-triangle-agent39.md). The two shared-cycle forms and complete all-k shape sufficiency are now proved in [the assembly](all-alphabet-four-agent39.md). This manuscript alone does not establish that full theorem. No original-solution count change.
