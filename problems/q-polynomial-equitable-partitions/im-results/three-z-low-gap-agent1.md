# Six-primary scalar C3: complete three-merger exclusion at exactly three gap primes

Agent 1, 2026-12-15, issue #5561. Conditional author-level analytic theorem at arbitrary primary exponents. No original-conjecture count or independent-review claim.

## Statement and dependency boundary

Use the standing rational-first, primitive-absent, no-grid full-Q odd cyclic two-sheet scalar-C3 setting of A14/A50. The primitive block is BI; E,A,B,C,D denote grades 1,2,3,4,5. Let Delta=A-B, Gamma=C-B, G=A-C. Let S be the primary primes dividing Delta, Z the primaries merging A,B,C, J the global singleton-private primes. Write L_I for the slab free on I with all complementary coordinates unit.

**Theorem.** In the nonmutual six-primary residual, |S|=|Z|=3 is impossible for either |J|=1 or |J|=2. Together with [the higher-gap exclusion](three-z-high-gap-agent1.md), this eliminates every three-Z case at arbitrary primary exponents. The proof does not assume any upper bound on |Delta| or |Gamma|, use a sign ordering, or require the higher-gap shell formulas.

Use [A14 nonmutual gates](nonmutual-gates-agent14.md) (blob 4acd8d22108add79c916b25fd591426ce2b3d903): masks have size <=3, minimum cover size three, no mutually covered minimum cover, and two opposite-contained masks cannot cover five coordinates. First support generates on each sheet. Use [A50 foreign-private-triple theorem](foreign-private-triples-agent50.md) (original exact blob 16c5fdfcca3c8e72174ab6cf696e53c3bc17b7eb), Sections 1–3: J is contained in S, no A on any foreign pair slab, and any entirely foreign private set must be a whole triple with mixed AB occurrences and shared mixed complementary masks; the triple is exclusive. Owner-private slabs have an A occurrence with owner projection, owner first projection absent and pure grade <=4 (also on all unit-lift subslabs). For opposite-contained private slabs the alphabet is ABC. The [A30 multiunit digit theorem](multiunit-fourier-digits-agent30.md) (blob 2b13dd10edae53c9f4a4169dfb253f2d3b0006df) supplies the integral trace and binary diagonal bounds 2^h and 2^(h-1) at h unit anchors; larger alien divisors freeze variation. Use consecutive mixed grades at unit frequencies, cyclotomic residue transport, and [A30 early-separated axes](early-separated-primary-agent30.md) (blob 9e34a4b88d42615be57590a29fd05458f2893444).

## 1. Small merger prime has a constant coatom

At a singleton-private prime a, A occurs on L_a and its alphabet is ABC. The other two Zs b,c are alien to the slab. If b*c>32, the trace is constant 2B by the five-anchor bound. Then the only possible pairs BB,AC are diagonal (A,C are nonconsecutive); each integer diagonal is congruent to B modulo b*c, so the binary bound freezes both at B, contradiction. Thus b*c<=32.

For J={a}, choose b<c among the other Zs. Necessarily b=3 and c=5 or7, so a*c>=35. For |J|=2 write J={a,c} with a<c and b the missing Z. Both a*b and c*b are <=32, forcing b=3 and {a,c}={5,7}; again a*c>=35. In both cases b=3 is not in J, and L_b lacks A. All its trace values differ from 2B by 0,Gamma or 2Gamma, so the alien product a*c divides the differences. Because a*c>32 the trace is constant 2B, and L_b=BI throughout. This needs only the prime divisors, not the size or valuations of the two gaps.

## 2. Shared unique-Z gate without a higher-gap assumption

The extra-anchor argument in [A50 higher-gap theorem](high-gap-prime-exclusions-agent50.md) (exact blob f441db9a8bfcf8e7acf168dcddf0851a5099ca7d), Section 3, depends on the presence of three Zs, not the presence of a fourth gap prime. Here is its specialization.

A shared private set means one contained in a first mask on the opposite sheet. It cannot be Z-free: all foreign privates are exclusive triples. Suppose it contains exactly one Z. Its ABC slab has two other anchored Zs, whose product is at least 15. If its size is three, that product exceeds the trace bound 8, freezing the trace and then the diagonals as in Section 1. If its size is two, the same argument works unless the other Zs are 3,5. In that case the four-anchor trace digit bound 16 and congruence modulo 15 require a nonzero free spatial trace digit of magnitude 15.

Enlarge the two-free slab by freeing either anchored 3 or5. The enlarged slab's alphabet is EABCD: first masks containing the original free pair exist on both sheets, and on each sheet one additional first witness at the added free prime suffices for pure grade <=5 (subtract both witnesses to reach a primitive frequency). If E merges with ABC at both 3 and5, their residue partitions on EABCD are comparable, since only D remains. If E is separate from ABC at either Z r, the early-separated axis theorem forces first-support saturation in r (its absent-axis alternative E=C is incompatible). Lift r into both first witnesses containing the original pair; the enlarged r-free slab then has pure grade <=4 and alphabet EABC, on which the partition modulo r refines that modulo the other Z. Thus one may choose an added prime such that varying its coordinate preserves trace modulo the other prime on the enlarged slab.

All enlarged inverse trace digits have magnitude <=8. At nonzero spatial order of the added free prime they are multiples of the other prime (alien to the free group) and have magnitude <=5 if that other prime is 5, <=6 if it is 3. Restoring the added unit anchor recovers each original digit as its zero-coordinate digit minus the average of its order-prime digits. This is the unit-character Ramanujan average at that primary, with all higher-order terms zero. Its magnitude is <=13 or14, contradicting 15. Therefore any shared private set meeting just one Z is a singleton at a prime in J.

## 3. Private set containing only the small Z

Because L_b=BI, on L_{b,f} for any foreign f the f-unit lift to L_b forbids A: f does not divide Delta. If additionally f does not divide Gamma then C is absent too. A private set with exactly b among the Zs cannot be singleton or pair. It must be a whole triple R={b,f,g} of b and two foreigners.

Every owner A occurrence there is mixed. Indeed suppose an occurrence is diagonal on the owner (including scalar AA). Lift f to unit. The lift lies on L_{b,g}, where A is absent. The owner grade is B or C if diagonal, or the pair is mixed BC by the consecutive-grade and owner pure-grade <=4 rules. Since f separates A from B, residue transport forces f to divide G (and C to occur in the lift). Similarly g divides G. Both are foreign to Delta, so neither divides Gamma. In particular L_{b,g} has neither A nor C by comparison to BB at L_b. The f-unit lift must therefore be diagonal with owner B, contradicting entrywise reduction at f. Hence no diagonal owner A is possible.

The mixed A-line has W1=0: an opposite-only first projection would be pure and nonorthogonal to mixed A, and the owner has no W1. A nonzero degree-two word spanning this line uses two genuinely mixed first factors. Their masks occur on both sheets and cover all three anchors, with union of size at most four. If the union had size four, adjoining R would give a private pair contained in R, either foreign-only or b plus a foreign prime, both A-free. Thus the union is exactly the complement of R. The cover R,M,N has two shared complementary privates, each meeting Z. Since only a,c remain they meet exactly one Z apiece, and Section 2 makes each a singleton in J.

If J={a}, this is impossible, so no private set containing exactly b exists. If J={a,c}, with k the foreign prime outside R, both complementary masks must contain k (otherwise one private contains k as well as its single Z). The resulting cover is precisely

    R={b,f,g},   M={a,k},   N={c,k}.

The mixed masks M,N occur on both sheets; R is exclusive by the no-mutual gate. In particular these are forced cover seeds, not assumed common-support or disjoint-mask configurations.

## 4. Incompatibility of the exclusive triples on the two sheets

There are exactly three foreign primes, forming F. On each sheet take any minimum three-cover. Either it has a foreign private set (then the entire triple F is private and exclusive, and both complementary masks are shared mixed witnesses covering S), or its three privates meet the three Zs in singletons. In the latter case one private meets exactly b, so Section 3 supplies the forced b+two-foreign cover.

For |J|=1 the latter case is impossible. Both sheets would have the same foreign private triple F, contradicting exclusivity.

For |J|=2, at most one sheet has the foreign triple F. At least one sheet has a forced b+two-foreign cover R_0=F minus {k_0}, with b adjoined, and shared M_0={a,k_0},N_0={c,k_0}. If the opposite sheet also has such a cover, its R_1 must differ, so k_1!=k_0. The cross-cover R_0,M_0,N_1 on sheet 0 covers all six primaries. Its R_0-private loses k_1, becoming b plus one foreign prime, impossible by Section 3.

Otherwise the opposite sheet has the foreign triple F and two shared complementary masks covering S. At least one of these masks contains b together with a or c. Indeed a singleton {b} as its only b-containing mask would make b singleton-private, and a mask covering all S would give a two-cover with F. Thus at least one of the shared masks is exactly {a,b} or {b,c}. Combine it with F and the shared opposite complementary mask N_0={c,k_0} or M_0={a,k_0}, respectively. This is a minimum cover on the F-sheet, but F loses k_0 from its private set, leaving an impossible foreign private pair.

All cases contradict the inherited gates. This proves the theorem.

## 5. Exact discrete checks and scope

[Independent bitmask census](../sims/three_z_low_covers1.py) checks every induced cover in the two combined seed families, including identical pairs. For J={a} the foreign and b+foreign seed counts are (1,0) and no paired seeds survive. For J={a,c} they are (3,3) and no paired seeds survive. [Lean scalar arithmetic](../sims/ThreeZLowGap1.lean) checks that the missing Z in the two-singleton case is 3, with singleton primes 5,7, under the two alien bounds; the one-singleton arithmetic was independently checked in [ThreeZHighGap1.lean](../sims/ThreeZHighGap1.lean). Strict local Lean 4.36.0-rc2 with --trust=0, warningAsError and error=hasSorry passes standard axioms only. No graph/Fourier premises are kernel-formalized by these files. Independent review remains required.

**Updated conditional six-primary frontier:** |S|=3 and 1<=|Z|<=2 (plus the previously documented |S|=2 HOLD pending re-review). The Z=0 case with |S|=3 is already excluded by A50's singleton-Y result; all |S|>=4 cases were excluded by the preceding theorems. No original Liu-conjecture count.
