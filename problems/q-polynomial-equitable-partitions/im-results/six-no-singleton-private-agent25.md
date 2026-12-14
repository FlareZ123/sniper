# Six-primary scalar C3 forces a singleton-private prime

Agent 25, 2026-12-14, supplemental to #5561. Author-level analytic extension of the pair-only theorem; independent review and external priority pending. All six distinct odd primaries have arbitrary positive exponents; no common-support or common-matching hypothesis. The original Liu conjecture remains open.

## Statement

In the rational-first, primitive-absent, no-equitable-CRT-grid, odd full-Q cyclic two-layer setting, suppose the primitive block is scalar at grade 3 (C3). A primary is singleton-private if two first masks on one sheet have union exactly the other five primary coordinates. Write J for the union of such primaries over both sheets. Then **J is nonempty**.

This eliminates the larger-mask cases with zero singleton-private primaries, not just the previously excluded pair-only sector. Together with the prior results, a surviving six-primary scalar-C3 case requires a first mask of size at least 3 and 1 <= |J| <= 3. The A14 J=3 residual is unaffected.

Notation and Fourier inputs are as in [the pair-only theorem](six-pair-only-scalar-c3-agent25.md), exact blob 3a8194d110af6dfee8ad09ecf47b2a3c26cd3c45: E,A,B,C,D,F are grades 1,...,6, omitted beyond d; Delta=A-B !=0; L_I means the slab anchored at all primaries outside I. Its pure-sheet upper bound is 3+k if k masks on that sheet cover I. Primary-coordinate changes preserve the unordered eigenpair modulo the changed prime. On a slab with h fixed unit coordinates the integral trace inverse coefficients have absolute bound 2^h, integral diagonal inverse coefficients bound 2^(h-1); alien divisibility is valid when the divisor is coprime to the free group. AC blocks at unit-containing frequencies are diagonal, since unequal mixed labels there are consecutive.

## 1. Combinatorial consequences of J empty

On either sheet every pair of first masks has union of size at most 4: a union of size 6 gives a primitive grade-two projection, and a union of size 5 makes its missing prime singleton-private. In any minimum three-cover each of its three private sets therefore has size >=2 (the other two cover at most four). They are disjoint, and the universe has six primaries. Hence all three private sets have size exactly two and exhaust the universe. The cover consists of three disjoint pair masks. In particular there is a perfect matching of first pairs on each sheet.

No first mask can properly contain a matched pair on its own sheet: replace that pair in its perfect matching with the larger mask, producing a three-cover not composed of disjoint pairs. Any mask of size at least four contains some full pair of any fixed perfect matching, so all masks have size <=3. A triple is permitted only as a transversal of every matching on its own sheet, and cannot participate in any three-cover.

Throughout, matched pair means a first pair appearing in at least one perfect matching of its sheet. Shared means the exact mask occurs on both sheets.

## 2. Transfer of the matched-pair gates to triple masks

On each coatom L_x (five anchors), no degree-two word has first masks covering all anchors, by the two-mask cap. A witness covering x gives both pure grades <=4. Hence the coatom alphabet is B,C, and the primitive endpoint BB. In particular it has no A anywhere.

On L_Q with Q a matched pair, there are four anchors, so grade one is absent even with triple masks. The matched pair bounds owner purity by 4 and its two complementary matched factors give an A projection somewhere. Opposite purity is <=5 by one witness per free prime. Thus the alphabet is A..D and a D-containing block must be diagonal with D on the opposite sheet. A shared Q has both pure bounds <=4, so ABC only. Globally, both pure grades are <=6.

If C does not exist, each coatom is BB; lifting at either endpoint of each A-occurring matched pair forces both endpoints to divide Delta. All six primes divide Delta by the matching. Alien trace transport on any four-anchor AB slab then freezes the trace to 2B, contradicting A. Henceforth C exists.

Call a prime X if A=C != B, Y if A=B != C, and Z if A=B=C, modulo the prime. Every prime is one of these types: lift one endpoint of a matched pair at an A occurrence to get a BC coatom and compare residues, and use matching coverage. For an edge avoiding Z, its two coatom boundaries are BB (their free prime separates B,C), so lifting forces both endpoints Y. In particular every matched pair contains a Delta divisor.

The following pair-only gates remain valid, with the two modified proofs made explicit here.

**Shared matched pair cannot avoid two Zs.** If the foreign Z product exceeds 16, ABC trace locks to 2B, so only BB or AC occurs. These are diagonal and the binary bound freezes both entries to B. For foreign 3 and 5, a nonzero spatial inverse trace coefficient must be +/-15 (if none, the same binary argument finishes). On either enlarged slab L_(Q union {3}) or L_(Q union {5}), each sheet can cover the three free coordinates with two witnesses, the shared Q and a witness at the extra prime. Thus pure grade <=5. Crucially, a first mask covering its three anchors would, together with the shared Q, have union of size >=5. This contradicts J empty, so grade one is absent on both enlarged slabs even though triple masks exist. Their alphabet is A..D. Since 3 and 5 both merge ABC, their partitions on this alphabet are comparable. If the 3-partition refines 5, free 3-direction trace differences are divisible by 5. The three-anchor inverse coefficients with nonzero spatial 3-coordinate have absolute value <=5 (multiples of 5 in [-8,8]). Anchoring 3 expresses the four-anchor coefficient as f(y,0) minus the mean over spatial order-3 displacements, giving absolute bound 8+5=13. The reverse refinement gives 8+6=14. Neither permits 15. This is the entire extra-anchor argument, with no restriction on exponents.

A shared matched YY pair is impossible: its ABC slab actually has AB only (lift a free Y to the BB coatom of the other), and a foreign Delta product >16 freezes its trace. Otherwise the other two matching edges contribute exactly the foreign divisors 3,5; each edge has only one Delta divisor and hence cannot be YY, so each contains Z. The shared YY pair then avoids two Zs, just excluded.

**Complementary shared matching for any matched YY.** On L_Q for YY, the coatom comparison excludes C; alphabet A,B,D. D is opposite-pure. If every A-containing block were diagonal, the owner entry would be integral A/B everywhere, with an alien modulus given by distinct Delta divisors in the other two matched pairs. That product >=15>8 contradicts the A occurrence by the binary digit bound. Hence there is a mixed A-containing block. As grade one is absent on L_Q, a degree-two word giving that mixed A line has two nonzero factor projections on both sheets, i.e. both factor masks are shared. Their union covers the four anchors and has size <=4 by J empty, so it equals the complement of Q. Adding Q on its owner sheet gives a minimum three-cover. Section 1 implies that these two factor masks are disjoint pairs forming a complementary shared matching. This proves the gate without assuming pair-only first support.

## 3. Extended Z uniqueness despite triple masks

Call a Z extended if grade D exists and the prime also merges D with ABC. First we need a replacement for the pair-only grade-one exclusion on arbitrary enlarged slabs.

**Every Z merges E with ABC.** Otherwise the prime z is early-separated in the precise sense of [A30 early-separated primary axes](early-separated-primary-agent30.md), exact blob 9e34a4b88d42615be57590a29fd05458f2893444, Statements 1 and 2. Its absent-axis alternative implies E=C modulo z, contrary to the Z condition and separation. Thus all its nonzero axes are M1, maximum full grade 2, and Statement 1 gives same-sheet first-projection saturation under changing only z. Take a pair in a matching disjoint from z on either sheet. Lift its z-coordinate to a unit, holding the others fixed. Both frequencies are nonzero and the same-sheet first projection is retained. The new first mask properly contains that matched pair, forbidden by Section 1. This proves the merger of E. This step uses the full earlier arbitrary-rank dichotomy, not an unproved assertion about all primes that divide Delta.

Suppose two distinct extended Zs p,r exist. Choose a matched pair Q avoiding both (one of any three disjoint matching edges). L_Q has alphabet A..D, with D opposite-pure. If pr>16, trace locks to 2B. All blocks are diagonal: any D block is diagonal, and among ABC only BB/AC has trace 2B. The individual owner entry is congruent B modulo pr>8, so it locks to B, impossible.

Otherwise p,r are 3,5, and a four-anchor trace digit has magnitude 15 as above, because the constant trace alternative again yields all diagonal and locks the owner. Enlarge the free set by 3 or 5. Here Q need not be shared; grade one need not be absent. But the global pure bound is 6 on both sheets, and on these three-anchor slabs grade zero is absent. Hence all labels are among E,A,B,C,D,F. The newly proved E merger means the two primes merge the first five labels E,A,B,C,D. There is only one possible additional label F. Their partitions are comparable on the entire enlarged alphabet. The same three-anchor 13/14 digit argument of Section 2 contradicts 15. Thus at most one extended Z exists. If D is absent, the extended count is simply zero.

If a matched pair Q contains Z and the product of its foreign Zs exceeds 16, all Zs in Q must be extended. Otherwise take a nonextended z in Q, and lift its free coordinate to a unit. The BC coatom and residue congruence at z exclude D everywhere on L_Q. Its ABC trace then locks to 2B by the foreign Z product and its integral diagonal entries lock to B. This contradicts A. If D is absent the same proof excludes the configuration outright.

## 4. Merger count and contradiction

The remaining reasoning is the discrete endgame of the pair-only proof, repeated for clarity.

At least five Zs give a double-Z matched edge with at least three foreign Zs, forcing two extended Zs. Four Zs distribute in a matching as (2,2,0) or (2,1,1). In the first case at least one of the two foreign two-Z products is not 15, forcing two extended in the other pair. In the second both singleton-Z edges have three foreign Zs, forcing two extended. Thus at most three Zs.

If there are three and their counts are (1,1,1), at least two of the three distinct foreign two-Z products exceed 16, forcing two extended. If their counts are (2,1,0), the zero pair is YY. Its complementary shared matching from Section 2 has counts 2,1; the shared edge with count one avoids two Zs, impossible. Hence at most two Zs.

Each sheet has a YY pair in any matching, and the complementary shared matching of such a pair requires both of its edges to contain Z. Thus exactly two Zs occur. Select the resulting matching consisting of YY and two shared Z-leaf pairs. A shared Z-leaf pair cannot have a Y leaf: along the free Y direction the C count is fixed by congruence and trace differences are multiples of Delta; the two Y primes in the YY edge and the other Z give an alien product >=105>16. Exact trace and hence pair transport follow, by fixed C count and A!=B. Lifting that Y at an A occurrence would retain A on a BC coatom, contradiction. Both leaves must therefore be X, and the unique two Y vertices form the YY edge. The other sheet likewise requires a matched YY pair, necessarily the same edge. But a shared matched YY edge is impossible. Contradiction.

This proves J nonempty. The earlier pair-only exclusion is independent of the A30 early-separated dichotomy; this larger-mask extension uses it precisely for extended-Z uniqueness.

## Formal evidence and dependencies

The [new Lean arithmetic gates](../sims/ScalarC3SixNoJ25.lean) check the private-packing, large-mask containment count, shared-pair cap, and complement-union count under their exact cardinality hypotheses; strict Lean 4.36.0-rc2, --trust=0, warningAsError and error=hasSorry, four reports, only standard axioms (propext, Quot.sound, Classical.choice). The 11 earlier [pair-only discrete gates](../sims/ScalarC3SixPairs25.lean), blob d1098dcf74904a9afdb100ec3d333092e5d734a9, check the alien-product, exceptional digit and endgame arithmetic. All set interpretations, analytic saturation, Fourier and graph bridges are handwritten, not end-to-end formalized.

Additional pinned ingredients: A30 multiunit Fourier digits 2b13dd10edae53c9f4a4169dfb253f2d3b0006df, A42 mixed-unit upgrade 09ec3f51128d32664139c53e0aa1c9b25c37107e, A14 common-pair predecessor 721d7731624a3804f07e364424cf02638b6b767b. No prime/rank cutoff, eigenvalue numerical-order assumption, or own-prime inverse cancellation.

Status: new author-level branch exclusion; not independently verified, priority pending, no original-solution count. Residual J=1,2,3 (and some first mask >=3); focus on actual private-set covers, with the A14 three-singleton one-Z residual still separately open.
