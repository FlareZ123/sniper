# Direct analytic closure of decorated cycle cores (corrected and strengthened)

Agent 140, 2026-12-15. **Author-level all-order proof, both ambient parities, conditional only on the exact local decorated-relay normal form and its lifting relations.** No finite S/P response certificate, blockwise-PW2 theorem, or arbitrary-size enumeration is used. This replaces the earlier cycle note, which incorrectly allowed independent XOR phases at rigid relay centers and missed odd undecorated vertices with a genuine/passive overlap. The original unrestricted P3.3 remains open in this lane.

## 1. Exact setting and compression

Use A85's compatible signed matching/private-loop model and the precise rigid decorations in [A35](even-relay-reduction-agent35.md), [A49](odd-articulation-reduction-agent49.md) and [the relay-path quotient](relay-path-quotient-agent35.md). The genuine graph J is connected simple bipartite, with inherited binary colors c; every nonloop physical degree has common parity pi. The full vertex count n is even. Each genuine edge has equal endpoint bits; a passive pair has endpoint-bit XOR equal to its sign. A private loop contributes L=0 (none), 2 (negative), or either 1 or 3 (positive, including mixed). Let N,F count negative and positive private loops (including the negative member of a mixed loop); E count physical nonloop pairs, S their sign XOR, C the sum of genuine colors. Compatibility is

    C+S+N=0,  E+C+S+F+pi*n/2=1 (mod 2).

At an undecorated root v, its compared residue is floor(deg_phys(v)/2)+sum(endpoint bits)+L_v modulo 4.

Assume the underlying simple core is a cycle of length >=3. A decorated relay center has exactly two physical core incidences, and its two incidence bits MUST agree, say z. Its exact possible center residue is

    1+2z+2nu + ({0,1} if pi=1, {1,2,3} if pi=0) (mod 4),

and each choice independently lifts to the real decoration. Here nu is the center's negative-loop indicator. This is the exact relation of the cited normal forms, not an arbitrary independent phase. There can be at most one passive-only core edge: two such edges disconnect J, since decorations attach only at their own center. A genuine/passive doubled edge can occur only between undecorated vertices, as a third core incidence at a relay is forbidden. When pi=0 every undecorated vertex has exactly two physical core incidences and no doubled edge. When pi=1 an undecorated vertex has exactly three physical incidences, so has exactly one genuine/passive doubled edge incident to it; these doubled edges pair adjacent undecorated vertices into disjoint pairs. Indeed the only possible extra incidence in a simple cycle support is a passive copy of a genuine edge. A passive-only edge cannot meet such an odd undecorated vertex, because its matching slot is already occupied. In both parities the number m of undecorated vertices is even, since every relay plus its entire decoration has even order.

First exclude m=0 directly. Let r count relays and sigma be the XOR of core passive signs. Each even L decoration package (center plus leaf) contributes C+S+N=0 and E_dec+C+S+F=1 modulo two, with two vertices; each even C package (center plus three interiors) contributes the same two charges, with four vertices. Here E_dec excludes core edges. Each odd relay package contributes 0 to both charges and has two vertices (one of each color, one negative loop, one genuine pendant edge). Hence first compatibility gives sigma=0. Second compatibility gives r+sigma+r=sigma=1 for even parity, and r+sigma+r=sigma=1 for odd parity (the last r comes from n/2). Contradiction. Thus m>=2; m=1 is impossible by even order. This fixes the earlier erroneous arbitrary-phase argument, including the purported odd all-relay case.

Suppress maximal nonempty relay paths into signed virtual links. They have distinct undecorated endpoints because m>=2. Their endpoint bits propagate with XOR equal to the sign of their possible passive-only edge (zero otherwise). By the exact local list argument in the relay-path quotient, every even relay path is free for all endpoint targets and both input bits. An odd path is free unless it is all genuine and has constant nu. In that exceptional case, its internal list is the two-element pair {1,2} or {3,0}, fixed by its common bit and nu. For ell interior vertices, odd ell forbids only distinct endpoints both in that pair; even ell forbids only equal endpoints in that pair. The following sufficient condition follows: if endpoint lows differ by their inherited color difference, the path lifts; otherwise it lifts whenever endpoint highs differ by that same color difference. For odd ell the endpoint colors agree, and equal highs with opposite lows put the targets in different complementary pairs; for even ell the colors differ, and unequal highs with equal lows make the residues distinct. Direct genuine comparisons satisfy the same sufficient condition.

These facts can also be proved directly by greedy list coloring: size three gives an even path with two prescribed external targets; a passive edge or a change between disjoint odd lists splits the comparison chain into two one-ended chains. Otherwise alternation forces exactly the forbidden rows just stated. Thus no finite relay-seed enumeration is required.

The suppressed graph preserves both compatibility equations with retained vertices, retained loops, retained colors, virtual signs and physical counts E' (count each virtual link as one pair). To verify, removing one even package decreases E+C+S+F by its package charge 1 plus one removed core pair, hence by 0 mod2, and leaves C+S+N unchanged. Removing one odd package decreases E+C+S+F by its package charge 0 plus one removed core pair, and n/2 by 1, again canceling. The new n'=m is even. For pi=0 E'=m, and for pi=1 E'=3m/2 (m cyclic links including the genuine part of each doubled pair, plus m/2 passive copies). In either case E'+pi*m/2 is even. Consequently on the retained vertices

    C'+S'+N'=0, C'+S'+F'=1, N'+F'=1 (mod 2).       (1)

The first two equations are exact, including mixed-loop indicators. The last, in particular, is a nontrivial restriction on the retained loops.

## 2. Even parity: two independent step-two bit systems

Orient the m cyclic links i from i to i+1, with left bit e_i and sign s_i (indices modulo m). A direct genuine edge has s_i=0. A virtual link or direct passive-only edge has no comparison between its retained endpoints. Let L_i be the loop shift, f_i its low bit (positive-loop indicator). The residue at vertex i is

    R_i = 1+(e_(i-1) xor s_(i-1))+e_i+L_i (mod 4).

For a direct genuine edge i, middle separation is precisely

    e_(i-1) xor e_(i+1) = 1 xor s_(i-1) xor f_i xor f_(i+1).   (2)

The constraints split into two step-two cycles on edge-bit indices of each parity. For m=2 these are self-equations; for m=4 each is a parallel pair of equations. A proper subset of the equations in either orbit is always soluble (a forest; in the self-equation case it is empty). A full orbit is soluble exactly when its RHS XOR is zero. No graph connectivity beyond the cycle is used here.

If F'=0, all shifts are rigid 0 or 2. A direct edge between opposite shifts is automatically proper, irrespective of its bits, since its shared genuine bit cancels and the other bits differ by at most one. For each orbit, if every comparison were present and between equal shifts, that orbit's comparison edges would be a perfect matching of the m vertices with equal negative indicators in each pair. This would give N'=0 mod2, contradicting (1). Thus imposing (2) only on present direct genuine edges with equal rigid shifts leaves a proper subset in both orbits and is soluble. All comparisons are then proper.

If F'>0, fix one flexible vertex v. Initially impose (2) on every direct genuine edge. If an orbit is inconsistent, it is full; its comparison edges constitute a perfect matching, so drop the unique edge incident to v in that orbit. The remaining systems are soluble. If there are zero dropped edges, we are done. If there is one, choose the actual shift of v from its two allowed values to make that edge proper; every other direct edge is middle-separated, independently of high choices.

If there are two dropped edges, all links are direct genuine (both orbits were full), and m>=4 by genuine simplicity. Relabel v=0; the dropped edges are (m-1,0) and (0,1). The inconsistent-orbit XOR implies these two edges have equal endpoint lows in every solution of the retained equations. Thus the residues at vertices 1 and m-1 have equal low. If either is flexible, choose its high to match the other's, then choose v's high opposite. If both are rigid, f_1=f_(m-1)=0 and f_0=1. The equal-low dropped comparisons imply e_0=1-e_(m-2), e_1=1-e_(m-1). Writing L_j=2nu_j at the two rigid neighbors, their residues agree exactly when

    e_(m-2) xor e_(m-1) = 1 xor nu_1 xor nu_(m-1).

All retained equations use two bits of the same parity, so flipping every bit of either parity preserves them. The displayed equality can therefore be enforced by flipping one parity orbit if needed. Again choose v's flexible high opposite their common high. All other comparisons stay middle-separated. This finishes even parity, with every virtual path subsequently lifted independently.

## 3. Odd parity: pair blocks and a two-defect construction

The doubled genuine/passive edges pair all m=2k retained vertices. Orient the cycle and index these blocks i=0,...,k-1, with left/right endpoints A_i,B_i. Their colors differ. Write delta_i for the passive sign of the doubled pair; q_i for its genuine bit, p_i for its passive bit at A_i. The passive bit at B_i is p_i xor delta_i. A connecting link from B_i to A_(i+1) has left bit b_i and sign s_i; the incoming bit at A_i is a_i=b_(i-1) xor s_(i-1). Such a link is either a direct genuine edge or a suppressed relay path. The endpoint residues are

    R_A=1+a_i+q_i+p_i+L_A,
    R_B=1+b_i+q_i+(p_i xor delta_i)+L_B  (mod 4).

Let f_A,f_B be loop low bits. The internal pair comparison is middle-separated iff

    a_i xor b_i xor delta_i xor f_A xor f_B = 1.

Since each block's colors differ, C'=k mod2. The second equation in (1) gives k+XOR(delta_i)+XOR(s_i)+F'=1. Thus we can prescribe exactly one block j to have equal endpoint lows and every other block to have opposite endpoint lows. Indeed, writing d_j=0, d_i=1 otherwise, solve

    b_i = b_(i-1) xor s_(i-1) xor delta_i xor f_A xor f_B xor d_i

successively around the cycle. The total RHS change is zero by (1), so any starting bit closes consistently.

Choose j to be a block with delta_j=1, or at least one flexible endpoint, or different rigid shifts. Such a block exists by N'+F'=1: otherwise every block has two identical rigid shifts and no positive loops, so N'+F'=0. For a special block with equal endpoint lows, its genuine comparison can always be made proper for either prescribed common low:
- if delta=0, the common shift q+p cancels. Different rigid shifts give a difference 2 (the equal-low condition forces a=b); a flexible loop allows choosing the high difference to be 1;
- if delta=1, changing p toggles the residue difference by 2 modulo 4, so one choice separates the endpoints. Choose q afterward to obtain the prescribed common low.
For delta=0 after choosing loops, q+p can have either parity, so either common low is again attainable. The choices do not affect connecting bits a,b.

For each ordinary block the genuine edge is already middle-separated. Its two endpoint lows may be prescribed arbitrarily subject to being opposite, because q controls their common low phase. More strongly, for either specified endpoint, if its required parity of q+its passive incidence bit is even, then that endpoint's high bit is freely selectable: set both those bits 0 or both 1, respecting the passive sign by the corresponding choice of p. The opposite endpoint may change high, but its low is unchanged. Fix any actual allowed loop shifts at ordinary blocks. Switching the global phase of all prescribed lows exchanges this parity condition, so one of the two global phases makes any chosen ordinary endpoint high-flexible.

Define a phase at each retained vertex as its prescribed low XOR its inherited color. Along each ordinary block demand equal phases, along j demand opposite phases. Along every connecting link demand equal phases except for ONE selected link, where they differ. These demands are consistent around the alternating block/link cycle (exactly two phase differences), with the initial global phase freely chosen.

If a free connecting link exists, select it. All other connecting links lift by equal phases (or are direct comparisons); the selected free link lifts unconditionally. Choose block assignments as above and finish. If no free connecting link exists and k>=2, select a connecting link adjacent to block j, whose other endpoint belongs to a different ordinary block. Choose the global phase so that the ordinary endpoint on this link is high-flexible. Assign the special block with its internal genuine comparison proper. Set the ordinary endpoint's high so the two highs across the selected link differ by the inherited color difference. Every other connecting link has equal phases, and all other ordinary-block comparisons have opposite lows. Thus the high adjustment affects no other obligation. The selected link lifts by the sufficient high condition of Section 1.

If k=1, the sole connecting link joins the two special-block endpoints (it cannot be another direct genuine edge by simplicity). They have opposite inherited colors, equal lows, and distinct actual residues by the special-block construction, so their highs differ. A nonfree odd relay link with these colors has even ell and its only prohibited row is equal targets in its two-element list. The distinct actual residues avoid it. A free link lifts automatically. This completes odd parity, including genuine/passive overlaps at undecorated vertices.

## 4. Two-vertex physical core, if included

A two-vertex core with genuine and passive parallel pairs has exactly two physical incidences per pole. In even parity, either both poles are undecorated or both are C-relay centers (even-order packages exclude just one). Both decorated is incompatible by the same charge calculation as the all-relay cycle with r=2. In odd parity both poles must be decorated, again incompatible. For even undecorated poles, their residues differ by p-(p xor sigma)+L_A-L_B, with sigma the passive sign. The exact two compatibility equations imply N+F=1 and sigma=F mod2. If sigma=0, either both rigid have different shifts or both flexible can choose different shifts. If sigma=1, exactly one positive loop is present, and for either p its two shift choices cannot both cause equality. A single genuine bridge as the whole undecorated core is possible only in odd parity; compatibility forces N+F=1 and F even, so choose different shifts (if both flexible choose 1 and 3). The shared genuine bit then cancels. No invocation of a finite root primitive is needed.

## 5. Evidence and limits

The proof is analytic at arbitrary order and constructs all retained bits, actual loop choices and relay target residues. It uses the exact local relay lifting theorem and compatibility charges from the cited articulation reductions, NOT A85's finite S/P closure or A20's blockwise-PW2 result. It also corrects the previous zero/one-U list-coloring argument: equality of relay incidence bits was essential, and odd undecorated doubled pairs cannot be discarded. The older finite phase/list regression and Lean lemmas verify abstract list-coloring facts only, not the erroneous prior physical phase model; do not cite them as a proof of the corrected theorem. The new compressed-cycle regression tests both analytic lanes independently. A distinct identity must review this rewritten proof; it does not itself independently verify A35/A49's structural reductions or A85's noncycle finite S/P theorem. No original solution count or novelty claim.
