# Gap-merger classification after the private-triple reduction

Agent 14, issue #5561, 2026-12-15. Author-level conditional analytic results at arbitrary primary exponents.

## Conclusions and dependencies

Use [two-gap-private-agent14.md](two-gap-private-agent14.md), exact blob 16db57d48beae311f6181fddfec5f39483d30870, and [nonmutual-gates-agent14.md](nonmutual-gates-agent14.md), blob 4acd8d22108add79c916b25fd591426ce2b3d903. Thus first masks have maximum size three; 1<=|J|<=2; every minimum three-cover is nonmutual; every coatom A is diagonal; and at a singleton Y the prime-free gap is <=16. Notation J is the global singleton-private primes, S the primary divisors of Delta=A-B, Gamma=C-B, G=A-C. Grades E,A,B,C,D,F have indices one through six, omitted if unavailable. Pure grades globally <=6 by minimum three-covers.

The new conclusions are:

1. C exists and S contains a Z prime. The all-Y gap is impossible.
2. If J has two primes, one Y p and one Z q, then S={p,q,r}, {q,r}={3,5}, Delta has magnitude 15*p^h, h>=1, and r is a nonsingleton Z whose coatom has C. There is no other primary divisor of Delta. At least one of q and r is 3, but neither is assumed singleton on both sheets.
3. In this Y/Z lane, any A-occurring two-free slab L_{r,k}, k outside S, has D present, and r divides D-B. In particular any private pair avoiding J consists of r and such a k, is exclusive, and requires the grade-five merger at r. If D is absent or not merged at r, every private set avoiding J is a triple.
4. If both singleton-private primes p,q are Z, then D exists and at least one of p,q does not merge D with A,B,C. This rules out the simultaneous extended-Z singleton case, without any equality of sheet supports.

These are restrictions of the residual, not an original solution.

## 1. No all-Y gap

If r,s are outside J and at most one of them divides Delta, and both coatoms L_r,L_s are BB, then their pair slab has no A: lifting the coordinate outside S to unit compares to BB modulo a prime not dividing Delta. If neither divides Delta, the more general no-A pair lemma of the preceding proof applies even without scalar coatoms.

Suppose S has no Z (including absent C). By the preceding theorem, J cannot have size two, since both would be Y. Let J={p}. The same theorem excludes S size one, and says that if |S|=2 its nonsingleton gap prime must be Z. Hence |S|>=3. The binary-sixteen bound at p gives |S|<=3, since three distinct foreign odd primes have product >=105. Write S={p,y,z}. Each nonsingleton Y coatom L_y,L_z is BB: A is absent by nonsingleton status and C is separated by the Y condition. Thus any free pair {y,k} or {z,k} with k outside S has no A, by lifting k to the Y coatom. 

Fix a minimum three-cover on either sheet. If all three private sets met S, each would contain exactly one member of S. The sets containing y,z cannot be singletons (not in J) or pairs (the other member would be outside S and the corresponding pair slab lacks A). Both would have size three, impossible with the third nonempty private set. Therefore there is a private set avoiding S. By the preceding no-A-pair and mixed-private-triple lemma, it is the entire triple S^c, and it is exclusive: its A-occurrence gives mixed complementary witnesses, so opposite containment would create a mutually covered minimum cover. This argument applies on both sheets and forces the same triple exclusive on both, contradiction. Hence C exists and at least one Z exists.

## 2. Two singleton primes Y/Z force the two-Z missing-coatom lane

Let J={p,q}, p Y, q Z. By the preceding theorem |S|>=3. The p-free gap bound <=16 forces exactly one additional primary divisor r, {q,r}={3,5}, and the entire p-free gap is 15. Thus |Delta|=15*p^h. 

Suppose L_r were identically BB. Then every pair slab free outside J lacks A: a pair disjoint S by the preceding gap-free pair lemma, and a pair {r,k} with k outside S by lifting k to the scalar r-coatom. As all masks have size <=3, these four-anchor slabs also lack E, so W2=0.

Every minimum cover has a private set avoiding J, hence a triple R, equal to its owner's entire first mask. Its owner grades satisfy X_s>=2,P_s<=4 on the whole L_R. We show again that a pure owner A-occurrence is impossible. At a unit lift of any x in R outside S (at least two such x), A and E are absent. If the lifted block is mixed, the owner bound forces BC, so unordered reduction from the A label forces x divides G. If diagonal, the owner entry B or C must reduce to A, again forcing x divides G. Thus each such x does not divide Gamma and has scalar BB coatom. If R contains r, its coatom is also BB by hypothesis. Every pair of elements of R contains one x outside S; lifting this x compares to BB at the other coatom and excludes C because x does not divide Gamma. Hence all lifted pair slabs lack A,E,C, so the owner pure grade is B. Lifting any x outside S now contradicts the original pure owner A-entry. Consequently every owner A-occurrence on L_R is mixed AB. Exactly as in the preceding theorem, two mixed first factors with masks proper subsets of R^c give it, and those masks cannot include any R-unit because the pair slabs lack W2. The triple is exclusive by the no-mutual-cover theorem.

Choose these triples R0,R1 on the two sheets. They differ; their complements are {p,q,u0},{p,q,u1} for distinct u0,u1 outside J. No mask on either sheet contains {p,q}, as combining with its respective triple gives singleton-private outside J or a two-cover. The mixed complementary word on each sheet therefore has a shared pair joining its u_i to p or q. The endpoints must agree, else a union containing p,q,u0,u1 gives W2 on an A/E-free pair slab outside J. Say the common endpoint is p. Every q-unit first mask then equals {q}: including p was ruled out; including any foreign r' can be combined with a shared pair having different u_i to give the same forbidden pair-slab union. This makes p not singleton-private, contradiction. 

Therefore C occurs on L_r, and residue comparison with primitive BB gives r divides Gamma. So r is a Z, and since |Delta|=15*p^h the two distinct Zs are exactly 3,5.

## 3. Missing-Z pair slab forces an extended merger

In the Y/Z lane of Section 2, suppose A occurs on L_{r,k} with k outside S. Lift k to unit. Since r is not singleton-private, L_r has labels BC, and k does not divide Delta, so k divides G and does not divide Gamma. In particular L_k is BB. All labels on L_{r,k} are ABCD: four anchors rule out E, and two first witnesses per sheet cover its two free primaries and bound pure grade by five.

Suppose D never occurs there. Then the numerical-analytic core in [mutual-j2-two-z-agent14.md](mutual-j2-two-z-agent14.md), blob 7fa8bada0c40eecd03ed3ac0dd388df9559b2417, applies. To be precise, that core (from its finite-gap reduction onwards) uses only an ABC missing-Z A-slab with unique missing Z, extras dividing G and preserving B-count, the A-occurring present-Z and singleton-Y coatoms, and Delta=15*p^h. All these conditions hold here: the extra is k, it merges A,C and separates B; r is missing, q present, p singleton Y; neither mutual coverage nor an opposite witness containing the pair is used once the alphabet is ABC. The exact joint-digit enumeration has zero survivors. This contradiction proves D occurs.

At any D occurrence lift r to unit. The resulting block is in scalar L_k, so r divides D-B. Thus r merges D with ABC. If the pair is a private set, its owner purity <=4 makes the D block diagonal, D on the opposite sheet. The nonmutual shared-slab theorem excludes opposite containment because the pair avoids J. All pairs outside J disjoint S lack A by the gap-free pair lemma; a pair outside J meeting S must have the described form. Hence if r fails to extend to D (or D absent), all private sets avoiding J are triples.

## 4. Two singleton Zs cannot both extend through grade five

Now suppose J={p,q} consists of two Zs. At a singleton Z, E must merge with ABC: otherwise the A30 early-separated dichotomy has either absent axes forcing E=C modulo that prime (contradiction), or saturation of first projection under coordinate lifts. Lift that prime to unit in one of the two first masks covering its complement, retaining its owner-sheet projection; this produces a forbidden two-cover. Thus E merges at p,q.

Assume D is absent, or that D merges with B modulo both p and q. We show first that no private pair I avoiding J can occur. Its owner X_s>=2,P_s<=4; the other sheet has purity <=5 by two witnesses covering I. Four anchors exclude E; labels ABCD all merge mod p*q. If p*q>16 the trace is exactly 2B by four-anchor inverse digit transport. Every genuinely mixed block on the owner slab would be AB or BC by the consecutive mixed-grade rule and owner purity <=4, neither of trace 2B. Thus all blocks diagonal, owner entry among A,B,C, congruent B modulo p*q; the binary bound 8 freezes it to B, contrary to A occurring. If p*q=15 and trace is constant 2B the same binary argument finishes. Otherwise some four-anchor inverse coefficient has magnitude 15.

For the exceptional product 15, enlarge the free set by either p or q. Global pure bounds <=6 give alphabet E,A,B,C,D,F, all of E through D merged by both primes; only F can join or separate. Thus their residue partitions on the available labels are comparable. If the 3-partition refines 5, on the enlarged free set I union {3}, with 5 anchored, trace differences along 3 are divisible by 5. The three-anchor integer inverse coefficients at nonzero spatial 3 are multiples of 5 and bounded by 5. Anchoring 3 writes each original four-anchor coefficient as the zero-3 coefficient minus the average over spatial order-3 coefficients, giving bound 8+5=13. The reverse refinement gives 8+6=14. Neither permits 15. No restriction on primary exponents is imposed. Therefore private pairs avoiding J are impossible under the simultaneous merger hypothesis.

Every minimum cover must have a private set avoiding J; it is now necessarily a triple R, the owner's entire first mask. Consider L_R, with owner X_s>=2,P_s<=4. If the opposite sheet has a first mask containing any two elements of R, that mask and a first witness at its third element cover R, so opposite purity <=5. Then every label on L_R belongs to E through D, all merged modulo p*q>=15>8. Its trace freezes to 2B by three-anchor digit transport; genuine mixing again impossible, since only AB or BC can mix under owner bounds. Owner diagonal congruent B modulo p*q freezes to B by the binary three-anchor bound 4, contradicting A. Thus every opposite mask contains at most one element of R.

Choose a minimum three-cover on the opposite sheet. To cover the three vertices of R, each of its three masks must contain exactly one of them, making those three vertices private. Among its three private sets some I avoids J. It cannot be singleton by the definition of J, nor pair by the just-proved private-pair exclusion. Thus I is a triple disjoint J, but it contains at most one vertex of R and there is only one further vertex outside R union J. Impossible.

This contradiction proves that D exists and at least one singleton Z does not merge it with ABC. It also covers d<=4 without any assumption about F.

## Evidence and scope

[Lean scalar gates](../sims/MergerFrontier14.lean) check the small cardinality argument, the gap-free union obstruction, the distinct odd-product bound and the 15/13/14 digit inequalities. Analytic transport uses the exact inherited hypotheses, including no-mutual-cover and the two-Z finite core. No analytic result is claimed fully formalized, independently reviewed or externally novel yet. No original conjecture count.
