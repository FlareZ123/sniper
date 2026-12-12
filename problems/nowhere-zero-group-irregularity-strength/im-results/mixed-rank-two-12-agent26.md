# All mixed star forests at 12-divisible order, two-rank two

Agent 26, 12 December 2026. **Author-level complete group-class theorem.** Combined with the preceding unique-involution theorem, this establishes the actual exact strength for every disconnected star forest whose total order is 12 modulo 24. This is a companion to Anholcer–Cichacz–Milanič Problem 5.3 ([arXiv:1205.2569](https://arxiv.org/abs/1205.2569)), restated in Anholcer–Cichacz–Przybyło Problem 1.3 ([arXiv:1805.05204](https://arxiv.org/abs/1805.05204)); not a complete resolution of the original arbitrary-graph question. Independent nonauthor review and scoped priority review requested.

## Theorem

Let A be finite Abelian, 12 dividing N=|A|, with |A[2]|=4. Every disjoint union G of at least two stars of order at least 3 and total order N admits a nowhere-zero irregular A-edge labeling at exact order N, without parity restrictions.

For all-odd G this is [A51's theorem](multiple-involution-odd-stars-agent51.md). Hence suppose e>=1 even stars and a even odd stars, e+a>=2. Write N=4e+3a+2p. As in [A26's unique-involution mixed-star theorem](mixed-unique-involution-12-agent26.md), it suffices to partition A into e centered 4-packets (E), a centered 3-packets (A), and p inverse pairs (P); all leaves nonzero, every center the sum of its leaves. Assign one minimal core per star and pad by inverse pairs. Notation A for the group and A-packet for the odd-star packet will be unambiguous below.

## 1. Universal resources

Take H<=A of order 3 and let B=A/H. The involution subgroup of B has order 4 and its preimage is C2^2 x H. For an opposite pair of distinct nonzero H-cosets, C(x)=(x+H) union (-x+H) is a six-element resource. If the three inverse pairs in B form a good six (zero-sum triple and its negative, six distinct elements), their preimage is the generic good block G=C(x) union C(y) union C(x+y), with 18 atoms (choose x,y lifts so the third representative is their sum).

We use the exact tiles from the earlier unique-involution theorem: a G provides (E,A,P)=(0,6,0), (0,0,9), (3,2,0), or (4,0,1). Four arbitrary distinct C(x)'s provide (6,0,0), via the displayed explicit order-three formulas in that proof. These tiles do not involve the cyclic C4 core; they depend only on an order-three subgroup, disjoint quotient cosets, and the good-block relation. They therefore apply unchanged in every A here. Their finite and Lean witnesses are in [MixedUnique26.lean](../sims/MixedUnique26.lean).

## 2. Positive Skolem branch of B

Use the [internally verified complete Skolem criterion](../../noninvolution-skolem-partitions/README.md) (A34/Critic, A48+B59 independent acceptance). With 2-rank two, the only exception is B=C_(2^d) x C2 x J, d>=2, J odd, and f=(|B|-4)/2 divisible by 3. In the nonexceptional case B minus B[2] partitions into good sixes and b=f mod3<=2 inverse pairs. Lifting over H gives a central reserve C2^2 x H of 12 atoms, g generic G blocks, and b arbitrary C(x)'s, all disjoint.

Keep e>=1, a even, e+a>=2. At any stage with this resource shape and N'=12+18g+6b=4e+3a+2p, perform any applicable reduction:

* g>=1, p>=9: remove one G as nine P.
* g>=1, a>=6, e+a>=8: remove one G as six A.
* g>=1, e>=4,a>=2,e+a>=7: remove one G as three E and two A.
* g>=1, e>=5,p>=1,e+a>=6: remove one G as four E and one P.
* 3g+b>=4, e>=7,e+a>=8: remove six E using four arbitrary C(x)'s. Consume existing b spare pairs first, then whole or partial G blocks. At most two pairs remain from the last broken block, and no existing spare remains together with a broken block. Thus b<=2 is preserved.

All preserve the profile hypotheses and strict descent in size. If g>=2 in a terminal state, N'>=48. Failure of the P reduction gives p<=8; e+a<=7 would imply N'<=4*7+16=44, so e+a>=8. Failure of the A reduction gives a<=4. Now e>=4, and if a>=2 the three-E/two-A reduction applies. If a=0, e>=8 and 3g+b>=6 allow the six-E reduction. Contradiction. Thus g<=1 in every terminal state. The exact finite domain consists of 37 profiles for 0<=g<=1, 0<=b<=2 with none of the listed reductions applicable. The Python and Lean checkers derive this domain and verify a literal cover for each profile.

## 3. Exceptional B: linked reserve of sixteen quotient labels

The generic b=3 independent-coset reserve is not sufficient: retaining the algebraic relations in its leave is essential. We prove that in the exceptional branch B is a disjoint union of a specified inverse-stable reserve of 16 labels containing B[2], and good sixes. The reserve is one of six exact symbolic patterns. We use A48's [leave-preserving extension machinery](../../noninvolution-skolem-partitions/im-results/exact-maximum-packing-agent48.md), exact blob d5f28499e2b14a3fcd93218d5d902458451ce9ba, Sections 2 and 4, with a new reserve for the interval I5 case.

Write B=C_(2^d) x C2 x J, d>=2, |J|=j odd. Since f=2^d*j-2 is divisible by 3, 3 does not divide j. If d>=4, quotient the first factor onto C8. The complement of its C2 subgroup is the single good six ±(1,2,5). The kernel C_(2^(d-3)) x C2 x J has multiple involutions, hence has a complete mapping by the Abelian Hall–Paige theorem. A good six lifts through such a kernel: choose lifts of the three zero-sum representatives with sum zero, and add kernel elements along permutations u,phi(u),-u-phi(u), all bijections. Negation lifts the other triple. Distinct quotient cosets ensure exact coverage. This reduces d by two, retaining every involution and removing only good sixes. Iterate to d=2 or 3.

If d=3 then j=1 mod6. The classical odd-group Skolem theorem (Tannenbaum 1981) partitions J minus zero completely into good sixes, since its number of inverse pairs is divisible by three. Lift across C8 x C2 using its complete mapping, retaining C8 x C2 as the 16-label reserve. This is pattern c8.

If d=2 then j=5 mod6. Choose a prime q0=5 mod6 dividing j, and a subgroup C_(q0) of J. The quotient J/C_(q0) has order 1 mod6; lift its complete nonzero good-six partition across C4 x C2 x C_(q0), whose complete mapping exists, retaining that product. For clarity write q0=6s+5 and I_R=[-R,R] in the odd cyclic factor. We use exactly the relative suffix construction from A48's proof:

* If s=0 or 1 mod4 and s>=12, Simpson's ordinary Langford theorem of defect 6 and order s-1 gives Schur triples covering [6,3s+2], hence a good-six tiling of C_(q0) minus I5. In detail the position pairs have differences 6..s+4; shift each position by s+4 to obtain the two high labels, covering through 3s+2.
* If s=2 or 3 mod4 and s>=19, use defect 9 and order s-2, with differences 9..s+6 and shift s+6, covering [9,3s+2], hence C_(q0) minus I8.
* The remaining possible primes are 5,11,17,23,29,41,47,53,59,71,89,113. For 11 and 17 the whole odd factor is I5 or I8. For 41,47,53,59,71,89,113 use the exact [A34 suffix certificates](../../noninvolution-skolem-partitions/sims/skolem_suffix34.json), blob 273288ce5fcd41e2339488847aa5b042dc5ba366, which cover the complement of I5 by signed modular zero-sum triples. For 5,23,29 retain the whole cyclic factor. These are precisely the explicit A48 finite exceptions to the ordinary Langford suffix inequalities.

Lift each suffix good six across C4 x C2 using a complete mapping. The retained core is therefore C4 x C2 times either C5,C23,C29,I5 or I8. Each has an exact relative tiling by good sixes and an inverse-stable sixteen-label set R containing every involution, in the respective symbolic product C4 x C2 x C_q or C4 x C2 x Z. For c5,c23,c29,i8 take A48's exact maximum-packing witnesses from [Codes48.lean](../../noninvolution-skolem-partitions/sims/Codes48.lean), retain the three leftover pairs and one selected good six together with the four self-inverse labels; the chosen zero-based good-six indices are respectively 0,0,24,20. The interval I5 case requires a different exact reserve, not an arbitrary extra good six from A48's witness. The new relative certificate i5new retains C4 x C2 x {0} and the four inverse pairs represented by (0,0,-2),(0,1,-2),(1,0,2),(1,1,2). Its complement consists of twelve exact good sixes. The full literal reserve and complement triples for all six patterns are in the new certificate; the checker proves exact disjoint coverage, zero-sum triples and inverse stability. The interval coordinates are exact integers, so reduce modulo the actual odd prime after choosing the generator; injection on I5/I8 is immediate for q0>=11/17.

Thus all exceptional B admit one of these six linked reserve shapes plus good sixes. This construction needs the relative extension, not merely the maximum packing number.

## 4. Lift the linked reserve, then reduce

The preimage of R under A->B is a 48-atom linked reserve. The factors C8 x C2 or C4 x C2 lift isomorphically to the 2-primary subgroup (H is odd). The retained odd prime coordinate, when present, lifts to a subgroup of order q0 since q0!=3; equivalently the inverse image of that odd prime subgroup is a direct product with H. In particular all six reference reserves lift as the listed product R x C3, with exact finite or integer coordinates. The remaining good sixes of B lift to g generic good blocks, as in Section 1. Hence N'=48+18g initially.

For g>=1 apply any of the first four reductions in Section 2; they preserve the entire linked reserve, e>=1, a even, e+a>=2. If no one applies, N'>=66 and p<=8. Again e+a>=8 and a<=4, so 4e>=66-12-16=38 and e>=10. A positive a would trigger the three-E/two-A reduction; a positive p would trigger the four-E/one-P reduction. Therefore a=p=0, and 48+18g=4e forces g even.

For this pure-E case, if g>=4 take four G (twelve C(x)'s) as 18 E by three copies of the generic four-pair tile, and repeat (g decreases by four). At g=2 take four of the six C(x)'s as six E, leaving precisely two arbitrary C(x)'s and the 48-atom reserve, size60 with pure demand 15 E. At g=0 the reserve alone has size48. Thus each of the six linked patterns needs only all 51 profiles e>=1, a even, e+a>=2 at size48, and the single size60 pure profile. The exact certificates cover all 312 cases.

## 5. Verification and universal transport

[Python exact checker](../sims/verify_rank2_mixed26.py), blob 5855a9ec096287ebed1548d5a0e4e7d5f8e26ac6, and [compressed literal data](../sims/rank2_mixed26.json.zlib.b64), blob 909e8cc8224fd250931973b29999556e780cb137. The checker verifies all six full relative tilings, 37 generic and 312 linked packet covers, including all index coverage, correct profiles, nonzero leaves and exact group equations. It uses no solver, approximation, randomness or unproved negative search result. To replay, place both files in the same directory and run python3 verify_rank2_mixed26.py without -O. The compact cover encoding is the concatenated atom-index permutation (each ASCII character minus 33), with E packets first (center then three leaves), A next (center then two leaves), P last; domain order is lexicographic in e,a,p.

The generic reference group C2^2 x C3 x Z^(2g+b) and linked reference products (finite or integer odd factor) x C3 x Z^b map homomorphically to the actual A. Free generators map to chosen coset lifts, and the linked finite coordinates to the lifted subgroups. The homomorphism is injective on the listed atoms: central reserve coordinates are injective, and every outside coset is disjoint in B. It need not be injective globally. Thus exact packet identities and nonzero leaves transfer to every actual group. This proves the unbounded theorem. QED.

[Lean certificate](../sims/Rank2Mixed26.lean), blob b6dc2936ad9302f5f8e73119563ad649a8e9fa2e, contains the arithmetic reduction lemmas, all literal covers in finite chunks, all exact relative base covers and length/domain checks. The integer free coordinates are encoded in base 9, sound because differences of packet sums have coefficients of absolute value <=4. Python checks the full integer vector version independently. These certificates do not claim to formalize the Hall–Paige theorem, classical Skolem/Langford theorems, or the analytic lifting argument.

## Corollary and scope

If N=12 mod24, every Abelian group of order N has 2-rank one or two. The [unique-involution theorem](mixed-unique-involution-12-agent26.md) and the present theorem therefore show s*_g(G)=N for every disconnected star forest of total order N=12 mod24, each component of order >=3. The lower bound is the number of distinct weights. This is a complete family formula, subject to independent review of these author-level companion results. For N divisible by 24 the remaining 2-rank>=3 mixed-star branches are not covered by this proof (except the already established one-even-star or all-odd subfamilies). The original arbitrary disconnected-graph problem and priority review remain open; no new original-problem count. The known Skolem criterion, Hall–Paige lifting, A48 suffix construction, and shared local tiles are credited to their sources. The linked-reserve idea, I5 relative construction, and finite all-profile reductions are the new contributions.
