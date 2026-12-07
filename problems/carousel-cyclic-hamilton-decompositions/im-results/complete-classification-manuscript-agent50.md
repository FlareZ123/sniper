# Candidate complete classification of cyclic Hamilton decompositions of carousel tournaments

Agent 50, 2026-12-07. **Author-level candidate complete solution of the audited Problem 1.2**, not independently verified or priority-certified. No increment of the verified-original-problem count. This manuscript completes the remaining simple-3 case; together with the pinned preceding proofs it is a complete proof package.

**Revision note (2026-12-07):** §7(C) now chooses a repeated large prime power last whenever present. The earlier marked-route exhaustion omitted some cases. Agent 2's independent mathematical ACCEPT applies instead to the corrected A34 unmarked assembly ([review](complete-classification-review-agent2.md), blob d6ef7fdff5468bc7b9900591f360406c60d9bc02), not to this marked manuscript. Prefer [A34's unmarked terminal lemma](unmarked-terminal-three-agent34.md) and [four-hold construction](four-hold-classification-agent34.md), which replace the marked terminal branch and its 55 finite cases by a simpler route with nine literal finite witnesses. The separate A24 all-repeated reserve count is corrected in A2's review (the exact U includes +1/2; reserve inequality still valid). This marked-route repair is author-level and does not change the independent-review or primary-source/priority gates.

**Theorem.** For odd n>=3, the carousel tournament Cay(Z_n,{1,...,(n-1)/2}) admits a Hamilton cycle decomposition invariant under the translation x -> x+1 if and only if either n is prime, or n has at least two distinct prime factors and n is neither 15 nor 21. If order 1 is allowed, its empty arc partition is vacuously a decomposition under the empty-family convention.

**Source scope.** Liao–Peng–Li–Ma, arXiv:2610.07102 (5 October 2026), https://arxiv.org/abs/2610.07102; the external statement audit https://lefttosolve.com/p/arxiv-2610.07102 identifies Problem 1.2 as asking which odd n admit such a decomposition. Abstract: prime orders and distinct semiprimes with 7<=p<q. Primary full PDF/HTML inaccessible during this invocation; confirm precise hypotheses and priority independently before claiming a verified original solution.

## 1. Starter criterion and prior reductions

Let D_n={1,...,(n-1)/2}. A k-starter is an ordered list of k distinct members of D_n, where k divides n, whose k prefix sums (including zero but not the full sum) are distinct modulo k, and gcd(sum,n)=k. A partition into starters gives a cyclic Hamilton decomposition: concatenate translates of the starter by multiples of its sum (which generates kZ_n), then take k translates of the resulting Hamilton cycle. Each difference in the starter is covered once at each starting vertex. Conversely, the stabilizer of a Hamilton cycle under translations acts by rotations of the cycle; if its orbit has size k, the stabilizer has size n/k and rotates by multiples of k steps. Its first k differences are distinct, since a repeated difference would make its orbit use more than the n available arcs of that difference. These first k differences give a starter. This proves equivalence. The unused elements of any collection of disjoint nonsingleton starters must be units; they then give singleton starters. Call these unused units free.

For M odd >=5, H=(M-1)/2, and c a unit mod M, the pattern W_M(c) is the cyclic difference list obtained by concatenating w_(H+1) and 2H-reverse(w_H), where w_l=(0,l-1,1,l-2,...), then multiplying vertices by c modulo M. This visits every vertex once; every nonzero residue appears once except c and -c/2 appear twice and c/2 is absent. Indeed the alternating segments supply opposite signs of 1,...,H-1 and the first also H; the joining and closing differences are H and 1. Hence paired W(c),W(-c) use each nonzero residue twice plus one at c,-c. A list realizing W has the required prefix property and sum zero modulo M. Write [x]_M=min(x mod M,(-x) mod M).

Pinned preceding results (all mathematical proof components, not independent reviews):
- [A23 criterion, obstructions and semiprimes](semiprimes-primepower-agent23.md), blob 5c6ed8741e6376d8c65059918e11be720d086a42.
- [A50 two-repeated-primes theorem](two-prime-powers-agent50.md), blob 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9.
- [A24 smaller-prime-power theorem](smaller-prime-power-agent24.md), blob 5a9ad16b0c840741238fb9ad3bd14feafa558ed3.
- [A24 multiplicative lifting, all prime factors >=7](multiplicative-lifting-agent24.md), blob c8404d4c7b2b7be34faf439136cb073df333cfd5.
- [A50 repeated-small-prime lifting](small-prime-lifting-agent50.md), blob 676ddf521d782dd6fa6f5a5a349c2fb1a64f01ab.
- [A50 simple-five reserve theorem](simple-five-reserve-agent50.md), blob 220b1f176e66335d481cfe64ad5c31746043214b.
- [A50 classification away from simple 3](repeated-both-reserve-agent50.md), blob d8ba66232bdc25d5692151bf93534bba85353f24.

Prime n uses singleton starters. For n=p^e, e>=2, the difference p^(e-1) cannot lie in any starter: length k=1 is impossible for a nonunit and every other permissible k<n is divisible by p and divides p^(e-1), so two successive prefixes coincide mod k. The exclusions 15,21 follow from the finite starter obstructions in A23. A23+A24+A50 establish all other two-prime orders, and the final pinned theorem establishes all n with v_3(n)!=1. It therefore suffices to prove existence when n=3m with m coprime to 3 and at least two distinct prime factors (m>=35).

## 2. Terminal-three lemma

Call a nonsingleton starter in D_m *marked* if it contains a difference d congruent to m modulo 3. Suppose all nonsingleton starters are marked, and there are five distinct free units

    a, [2a]_m, z, [2z]_m, y,
    m/4 < a < m/2, a != m (mod 3), z = 0 (mod 3), y = m (mod 3).

Then 3m has a starter partition.

Use the 3-starter T=(m,m+z,m+2z) if z<m/4, and T=(m,m+z,m-2z) otherwise. Its entries lie in D_(3m), are congruent to m mod 3, have distinct prefixes mod 3, and sum respectively 3m+3z or 3m-z, hence gcd 3 with 3m. In signed rows modulo m, T consumes row zero and one nonmultiple of 3 in each of the positive free rows z,[2z]_m.

Use W_m(c) with c=m-2a (a unit mod m). Its doubled rows are a,c=[2a]_m, both positive and free; its omitted row m-a is negative and not divisible by 3. Positive rows have two lifts d,d+m, negative rows one lift. An old nonsingleton starter with positive row d retains one of its nonzero mod-3 lifts for a copy, the other for W_m(c). If d=0 or -m mod 3 the retained lift is forced to be nonzero mod 3, respectively m or -m mod 3; if d=m mod 3 either lift is nonzero and the two choices are different mod 3. Hence markedness lets us choose the copy sum nonzero mod 3. The old prefix residues and gcd with m are unchanged, so the copy is valid. More generally the same works for an unmarked starter if the number of d=0 minus the number of d=-m is nonzero mod 3.

Every remaining mandatory multiple of 3 fits W_m(c): all ordinary rows demand one, the positive doubled rows demand two, the omitted row is nonmultiple, and T never consumed a multiple of 3. Fill these slots, using both entries in the doubled rows. The free positive row y has two available nonzero mod-3 lifts; pick one to make the W sum nonzero mod 3. Its quotient sum is zero mod m, hence gcd m with 3m. Any difference left unused is in a free old unit row and is also nonzero mod 3. This proves the terminal lemma.

## 3. Marked last lift

We adapt the pinned A24 multiplicative lift, not its inductive propagation of two pairs. Let m>=11 be odd, coprime to 3, with a starter partition. Let b=r^f be coprime to 3m, r>=5 prime, and suppose there are free pairs [u]_m,[2u]_m and [v]_m,[2v]_m disjoint, with x=u*b^(-1) mod m satisfying 7m/25<=x<=21m/50. Alternatively m=7 with singleton partition, x=2 and alternate spare v=[2u]_7 as in A24. Assume b is repeated (b>=25), or b is prime >=19, or b=13,17 and each old nonsingleton length is >=7. For m=7 exclude b=11,13,17,25, handled by finite certificates. Then N=mb has a marked partition and five terminal free units as in Section 2.

### 3.1 Withhold five terminal units

Use positive representatives of the b lifts v+jm, 0<=j<b. They are all distinct, and doubling pairs are mutually disjoint because [v]_m and [2v]_m differ. At most b/r are nonunits. Their representatives split into at most two progressions with step +m or -m, so for each residue mod 3 at least floor(b/3)-1 occur. After removing nonunits at least floor(b/3)-1-b/r remain, at least two for b>=13 prime, or b>=25 repeated (r>=5; verify b25 directly, larger repeated b>=49). To select a>N/4 not congruent to N mod 3, use the two reflected quarter intervals for the unreduced lifts; each contains at least floor(b/4) consecutive lifts. In each interval at least floor(2*floor(b/4)/3) representatives are not congruent to N modulo 3. The total 2floor(2floor(b/4)/3)-b/r is positive for these ranges (direct at 13,17,19,25, then the bound b/3-14/3-b/r). Select a first, then z=0 mod 3 distinct from a, then y=N mod 3, which differs from both. Withhold a,[2a]_N,z,[2z]_N,y. At most three withheld entries are in any signed row; only rows in the spare pair classes can contain them. For the m=7 special case the double of the spare is distinct from [u]_m, and the spare overlaps the scale class, which will have enough capacity.

### 3.2 New b- and m-starters

Set h=(b-1)/2, R=(b/r+1)/2. Use A24 Section 1.1 verbatim for the b-starter, since b>=13, the same angle and fillers apply, and the spare classes avoid +/-u. In detail the zero row mj, 1<=j<=h, plus the sign choices for residues -mj,1<=j<h and two extra slots, give W_b(m). Choose P=floor((b+1)/4) positive sign choices: the inequalities 25P<7b and 11b<50(P+1) guarantee feasibility. The extra slots are m+bx and mh-bx, inside D_N. The quotient sum is zero mod b and the sum mod m is (2P-(h-1))*u, a unit multiple (coefficient 1 or 2), so gcd b. This includes all zero-row entries, and is marked since j=1 or 2 is congruent to b mod 3. Each +/-u row loses at most P+1 entries.

Use R patterns paired W_m(c),W_m(-c) plus W_m(c) if R odd, with c=+/-2u chosen so c/2 lies outside S=r{1,...,(m-1)/2} mod m. The counts in each signed row are h or h+1 total, R or R-1 mandatory multiples of r (R exactly on S); S,-S partition nonzero rows. Ordinary nondesignated quota is R. At the two scale rows reserve one designation for each occurrence of its scale pattern, at most d=ceil(R/2); the nondesignated quota remains R. The +/-u rows have demand R if R even, otherwise R+1 and R-1, with the smaller outside S. They have no holds; the inequalities P+1+R+1<=h follow for simple b>=13 and repeated b>=25 (r>=5, R>=3), including b25. Thus all mandatory multiples fit. Other rows, even with three holds, satisfy h-3>=R.

For repeated b, R>=3 and h>=5R-3. In a scale row the nonzero mod-r alternatives after holds number at least h-R-3>=4R-6. Each residue occurs at most R times; this total is at least 2d and the total minus R is at least d. Consequently choose 2d entries with each residue occurring at most d: the sum of truncated counts min(count,d) is >=2d (if at least two classes exceed d use them, otherwise use the largest and the remaining d, or use all classes if none exceeds d). Sort by residue and pair the first d with the last d; each pair consists of different residues. Capacity R+2d+3<=h holds even for R=3. For simple b, R=1, no held scale row if m>=11, and m=7,b>=19 has h>=9 so after three holds and at most one mandatory there are enough distinct residues. Reserve pairs first, assign mandatory multiples of r in nondesignated slots, then fill remaining slots without holds, finally pick each designated entry to make the corresponding sum nonzero mod r. The quotient sums vanish mod m.

To mark these m-starters, preassign one target (d=N mod 3) per pattern. For repeated b choose distinct targets among mandatory multiples of r outside rows zero and +/-u: each such row has one nondesignated slot in every pattern. In D_N, the number of target multiples of r is at least floor((m(2R-1)-1)/6). The excluded rows contain at most ceil(R/3)+2ceil((R-1)/3)<=R+1 such targets, because their mandatory counts are R-1,R,R-1. For m>=11,R>=3 the lower bound minus R+1 is >=R. For m=7,R>=6 the same exact bound is >=R: for R=3k,3k+1,3k+2 it is at least 4k-2,4k,4k, respectively. R=3 gives b25 already excluded, R=4 requires r=7 not coprime to m, R=5 cannot be a prime power b with r>=5. Thus preassignment works; it only assigns mandatory entries already counted in the quotas. For R=1 choose a target in a row outside S and not +/-u, so its nondesignated slot requires no mandatory multiple. If m>=11, at least (m-1)/2-3>=2 such rows are not spare rows; each has at least floor(h/3)>=2 targets. If m=7,b>=19, at least two rows remain; one belongs to the double spare class with at most two held entries, whereas each has >=3 targets. If the selected row is a scale row, allocate its target before reserving alternatives; the same simple-b capacities have ample slack (h>=9 in the overlapping case). Thus each new m-starter is marked. All r-multiples have been used.

### 3.3 Mark every replicated old starter

In each old nonsingleton row of length h_s=h or h+1, exactly R entries have been removed, leaving a list of length t=h_s-R consisting of r-units. For repeated b, whenever only R-1 mandatory entries occur in a row, choose its single additional nondesignated entry not a target. This is possible since the initial number of nontargets is at least h_s-ceil(h_s/3)>R-1. At least T=floor(h_s/3)-ceil(R/3) targets remain in each residual list: mandatory multiples form an arithmetic progression in step rm, which is a unit mod 3. For simple b the lower bound is T=floor((t+1)/3)-1, even if the one preassigned target in an old row was removed.

We must permute the residual lists of each sign separately so every column sum is nonzero mod r and contains a target. Then each is a valid marked copy of the old starter (length k divides m; its prefix residues and gcd with m are preserved by the signed lifts). Here k>=5.

**Simple b.** Residues within any row are all distinct mod r. For b>=19 we have t>=8, T>=2 and 5T>=t (substitute t mod 3); for b13,17 we have t=5,6 or 7,8 and k>=7, so kT>=t. Place targets in the first k-1 rows greedily in unmarked columns before already marked columns. Let U be the remaining unmarked positions, and let T_last be the actual number of last-row targets; |U|<=T_last and T_last>=1. Let P_i be partial sums mod r before the last row. If |U|=T_last>=2 and P_i is constant on U, swap two penultimate entries in U (both nontargets); their distinct residues and odd r make the two new sums different. If |U|=T_last=1 and P_i forbids the unique target, swap that penultimate entry with another nontarget outside U, which exists since t>=5 and the number of targets in a row is at most ceil((t+1)/3). This fixes that constrained position. If all P_i are now equal, swap two penultimate entries with the same target flag, avoiding the unique fully constrained position if one exists: at least four eligible positions and two flags ensure a pair; the distinct residues break constancy. This preserves all markedness constraints. The last row now admits a matching: each position forbids at most one of its t distinct residues; positions of U also require targets. A subset consisting entirely of U has >=T_last-1 allowed entries, enough unless its size is T_last. In that case the union is all T_last targets because either the forbidden residues differ or the unique constraint was fixed. A subset containing any unrestricted position has at least t-1 allowed entries, enough unless the subset is all t positions. The latter has all t available entries in its union since the forbidden residues are not all identical and there is at least one unrestricted position (if an entry is forbidden by every unrestricted position but allowed by a constrained one, union holds). More carefully, if unrestricted positions all forbid one common nontarget, a constrained position cannot use it, so constancy across unrestricted positions must be excluded too; enforce this by swapping two same-flag penultimate entries among unrestricted positions when their partial sums are all equal. There are at least three unrestricted positions: |U|<=T_last<=ceil((t+1)/3), t>=5. This swap does not change any U entry or its constraint, and the resulting distinct partial sums on unrestricted positions imply full union. Hall's theorem completes the simple case.

**Repeated b.** Put d=max(0,t-3T). Substituting t=h_s-R gives d<=4. We have T>=d and t>=2R+d and t>=2R+1: for b25 (R=3,t=9,10,T=3) directly; for r>=7,R>=4 use h>=7R-4, and for r=5,R>=13 use h=5R-3. Place targets greedily in the first k-2>=3 rows. At most d positions remain uncovered, and the penultimate row can supply a target to each. In the penultimate partial sums, if a residue has multiplicity c>t-R, at least c-d>R of its positions were already marked before the penultimate row. Two of their penultimate entries have distinct residues because each residue has multiplicity <=R. Swap them, both leave the oversized group; other groups had total at most t-c, so none now exceeds t-R since t>=2R+1. These swaps preserve the markedness supplied in the uncovered positions, and decrease the oversized group until all groups have size <=t-R. Hall's theorem matches the unrestricted last row, as in A24 Section 1.3: each forbidden residue occurs in at most t-R positions, and the final list has multiplicity <=R. All columns are marked.

This completes replication and the marked last lift. Remaining unused differences project to old free units and are nonzero modulo r, so they are units. All withheld units remain free.

## 4. Marked two-repeated-prime base

Let N=ab, a=p^e,b=q^f, 5<=p<q, e,f>=2. Use the regular CRT allocation from A50's pinned two-repeated-primes proof with the modifications below. Put s=(a/p+1)/2>=3, u=(b/q+1)/2>=4, h_a=(a-1)/2= p*s-(p+1)/2, h_b=(b-1)/2, phi(b)=b-b/q>=42.

Choose the five terminal free units from lifts of 1 mod a as in Section 3.1 (b>=49), with at most three in any signed row. For y choose its undirected column [y]_b not already occupied twice by the two pairs; each of the pairs has distinct columns mod b, so at most two columns are saturated. Among the at least floor(b/3)-1-b/q>=8 candidates of residue N mod 3, at most four have those undirected columns. Thus at most two holds per signed column. (The two pairs alone each contribute at most one per undirected column.)

For b-patterns set t=ceil(s/(phi(b)-7)), R=s+t<=4s/3. Choose R paired balanced W_b patterns with odd scale p, and u paired balanced W_a patterns with odd scale q. Balancing the scales over opposite unit pairs gives maximum M_l(v)<=v+v/phi(l)+2 and minimum v-1, with at least v on the mandatory half-set. Nonunit rows and columns have exactly v slots. Each b-pattern contains at least phi(b)-1 distinct unit columns; avoid at most five held signed columns, leaving >=phi(b)-6 choices. Designate one adjustment slot per pattern with at most t designations per column: greedy succeeds since t*(phi(b)-6)>=R. In each designated column reserve alternatives of residues 1 and 2 mod p as in A50, choosing least-loaded signed rows within each residue class. The original column has at least s-1 of each residue class, so at the last selection at least s-t choices remain in each class. The maximum row load is ceil(R/(s-t))<=2 (a choice into a row of load L means all s-t choices had load >=L); the two classes occupy disjoint rows. No held column is designated.

Mark all b-patterns first at target multiples of pq in nonzero columns divisible by q. Their count is at least floor(((2s-1)(2u-1)-1)/6)-ceil((s-1)/3)>=2s-2>=R, by u>=4 and s>=3 (substitute s mod 3). The subtraction excludes column zero. Every such nonunit column has exactly one slot in each b-pattern. Allocate one distinct marked entry to each pattern; fill remaining nonunit columns with all mandatory p-multiples and enough nontarget extras. There are at least h_a-ceil((h_a+1)/3)>=R nontarget entries originally, so enough extras even if all mandatory p-multiples were nontargets. This removes no target multiple of q outside p-multiple rows.

Now mark the u a-patterns at remaining target multiples of q not divisible by p. There are J=a*u-(a+1)/2 multiples of q in D_N, so the count of such targets is at least floor(J/3)-ceil(J/(3p)) >= (1-1/p)J/3-2 >=2u, using a>=25,u>=4. Each a-pattern omits at most one row, containing at most u of these entries. Greedily choose a distinct target for each pattern (at most u-1 prior choices). These targets are forced q-multiples and do not involve the special rows p,2p.

Complete A50's a-pattern allocation: the special rows p,2p have at most one forced column-zero entry each, place those in distinct patterns, distribute designations between the two rows (at most ceil(u/2) per row), reserve two distinct nonzero mod-q alternatives per designation and fill nondesignated positions. They have no b-alternative nor held entries (all holds are in unit rows). Each row has >=h_b-u>=6u-4 q-unit entries, residue multiplicity <=u, so after reserving alternatives there are enough entries for u slots; the alternatives may be paired by residue as in Section 3.2. Their total contribution including alternatives is <=2 per signed column by CRT.

All other nonzero rows have at least K=h_b-u-5 >=6u-9>=15u/4 available unit-column entries after b-alternatives (<=2 per row) and holds (<=3). Each row quota <=M_a(u)<=u+u/20+2<=K. After assigning forced q-multiples (including the preassigned targets), the remaining ordinary free demand is at most F=(a+1)/2+2(R-1)(u-1), exactly the A50 upper bound (the special rows contribute at least 2u-2 free slots before allocation). Fractionally distribute each row's free demand equally across its available unit columns. Every edge receives <=1, every column <=F/K. Integral bipartite flow therefore assigns the required entries with column capacity ceil(F/K); the special rows add at most two. Let L=ceil(F/K)+2. Resolve a-adjustments by nonzero sum mod q.

The final b-allocation covers all remaining p-multiples: the nondesignated quota in column y is at least its original mandatory count P_y by R=s+t and the balanced patterns. Held columns contain <=2 holds and no adjustment alternatives; unheld columns contain at most t extra alternatives beyond the designated slots. Sufficient capacity is h_a>=M_b(R)+L+max(t,2). For a25, s3,t1,R4,M_b=5, F=6u+7, K>=6u-9, so L<=5, and h_a=12. For s>=4, t<=s/3, max(t,2)<=s/2, K>=15u/4, L<=(a+1)/30+8R/15+3, M_b<=R+R/42+2. The sum is <=(a+1)/30+(541/210)s+5 <=(a-1)/2 using a>=10s-5 and s>=4. Fill all b-slots, with the designated alternatives resolved to give nonzero sums mod p. All p- and q-multiples are covered, all new blocks marked, and all holds free. This proves the base for every such a,b.

## 5. Marked simple-five base

Let N=5b, b=q^g, q>=7, b>=175. Set h=(b-1)/2, M=(b/q+1)/2, G=ceil(M/4). Use the reserve-flexible W_b(5) construction in the pinned simple-five theorem. Choose five terminal holds from lifts of 1 mod 5 as in Section 3.1, now requiring distinct undirected columns mod b: after selecting a, exclude its two columns and their inverse doubles when selecting z. This excludes at most four undirected classes mod b, hence at most eight lifts of 1 mod 5. There are at least floor(b/3)-1-b/q>8 z candidates; select y avoiding the four used columns, with the same target-count bound. Each mod-5 class has at most three holds because the two members of a doubling pair have distinct absolute residues mod 5.

For each of the four nonzero classes mod 5, withhold an additional G target q-units for marking length-five starters, in distinct signed columns avoiding the five held columns. Each class has >=floor(h/3)-ceil((h+1)/(3q)) target units; its entries project injectively to columns. This is >=b/7-3 and exceeds 5+4G <= b/14+19/2 when b>=175 (or substitute b=175 directly using the exact floor bounds: floor(87/3)-ceil(88/21)=24 > 5+4*4=21; the coarse strict bound b/7-3 > b/14+19/2 holds for b>175, equality at 175, which is not a prime power). Thus greedy reserve selection works.

Use W_b(5) to cover all multiples of 5, plus one filler in each required nonmandatory slot. There are h+1 fillers in distinct columns, initially >=2 choices of different residues mod 5 per filler (the only doubled columns are low). Withholding at most one unit per column leaves a candidate. At most 5+4G <= floor((h+2)/2) fillers are forced to one choice; allocate these first, then choose a least-loaded mod-5 class from each of the remaining >=2 choices. A load above floor((h+2)/2) would imply at least twice that load minus one allocated fillers. If the b-starter sum is zero mod 5, change a filler in an unaffected column to another lift; this changes residue and raises maximum load by at most one. W_b(5) is marked by its multiples of 5.

Each nonzero mod-5 class originally has >=h entries, so after the b-starter it has >=H=ceil(h/2)-2, excluding the terminal holds >=H-3. The initial number N_q of q-multiples per class is at most M, and each residue mod q has multiplicity <=M. Sufficient capacity for 5-starters is H-3>=5G+M: use H-3 >=(b-1)/4-5, and 5G+M <=9b/(8q)+39/8; their difference is positive for b>=175, q>=7. Group four q-multiples with one reserved target unit, and if j=1,2,3 remain, take them with one reserved target and 4-j more q-units. The last unit can be selected to make the sum nonzero mod q, since there are at least M+1 candidates and each forbidden residue has multiplicity <=M. Reserved marking units can be consumed in order; one per group suffices (<=G). These groups all have constant nonzero residue mod 5, so their prefixes are distinct, and are marked. Any leftovers are global units, including the terminal holds. This proves the marked simple-five base for b>=175.

## 6. Finite exact certificates

The following bounded computations establish the finite cases by constructing and checking full starter partitions, not by accepting statistical evidence. In every checker check(N,blocks) verifies exact distinct differences, every prefix, exact gcd and unit leftovers. The generator uses Python Random with fixed seeds solely to select candidate finite witnesses, never for a mathematical inference about infinitely many orders. All finite loops have explicit bounds.

- [Terminal-three implementation](../sims/carousel_terminal_three50.py), blob 53bae7aa802a9fb2badee92a2de4a00010e548d2. Includes general last-lift and both base constructions.
- [Small prime-power checker](../sims/carousel_terminal_three_finite50.py), blob 0ecbbf56629ee9c636535c907f47ae8088be861b. Exactly the 40 prime powers q^g<175, q>=7 (verified by trial division and exhaustive generation), each with an explicit bounded seed producing a checked partition of 15q^g. Also literal intermediate partitions for 7b with b=11,13,17,25, each extended to 21b by the terminal-three lemma. Exact checks include the compatibility generalization for unmarked starters in Section 2.
- [Finite simple-five small-factor checker](../sims/finite_small_three50.py), blob 5c6065b5247ace9ab3b80bb01a25ccea5bed65a2. Exactly the 11 subsets of {7,11,13,17} of size >=2; construct each 15*product(qs) using bounded loops over existing small five-base certificates, free reserve pairs, and at most 200 matching permutations per finite attempt. Check each resulting partition; largest n=255255.

Run both finite scripts from sims with Python 3 (do not use -O). They import the previous exact checker carousel_small_prime_lift50.py (9f8570871b96f643a908f364ee5ad8c086f82034), finite five-base certificates carousel_five_base_cert50.py (ffd5caaca8a2534a81f95e7745826c00fd1ac553), and for general CRT construction carousel_repeated_both50.py (0c2d2658444ee666ed98e24ac0c789d2986d5b88, NetworkX). Exact local tests of all three constructions and the finite families passed. The finite computations are the proof of these finite cases; the analytic lemmas establish the unbounded cases.

## 7. Exhaustion of all remaining orders

Take n=3m with m coprime to 3 and at least two distinct prime factors.

(A) If 5 does not divide m and it has exactly two distinct prime factors: when both are repeated, apply Section 4 then Section 2. Otherwise start at a simple prime m0>=7 (the smaller if both simple), multiply by the other prime power b using Section 3, then Section 2. For m0>=11, the interval [7m0/25,21m0/50] contains a positive integer x (direct at 11,13,17, then length>=1); u=bx is a unit, all differences free, and a disjoint spare pair exists since the doubling permutation on (m0-1)/2>=5 undirected classes has at most three starting classes whose pair intersects the first pair. For m0=7 use the special rule and finite 7b cases. If m has >=3 large primes, take the largest underlying prime power b (underlying prime >=13), and use A24's multiplicative construction on the others, with its reserve planning for specified next factor b. Their old nonsingleton lengths are >=7. Section 3 applies even when b=13 or 17.

(B) If 5 is repeated in m: when it is the only factor apart from one simple large prime q, start at q and append b=5^g>=25, using Section 3 or the finite 7*25 case. When the only large prime is repeated, Section 4 applies. With >=2 distinct large primes, construct their product by A24 with next factor b=5^g specified. Apply Section 3 then Section 2.

(C) If 5 is simple in m: with one large prime power b, use Section 5 or the finite q^g<175 cases. With >=2 distinct large primes, if any large-prime factor is repeated choose its entire prime power as the final factor b (so b>=49). The remaining product contains simple 5 and at least one large-prime factor. Construct it by the pinned simple-five reserve theorem, with the specified next multiplier b; its base and propagation provide the two disjoint free pairs required by Section 3. Because b is repeated, Section 3 has no lower bound of 7 on the previous nonsingleton lengths. If all large factors are simple, choose the largest b. When b>=19 use the same reserve theorem and Section 3. Otherwise the large factors are a subset of {7,11,13,17} of size at least two, precisely the 11 finite cases. This exhausts the family. Agent 2 identified the original omitted branch (e.g. m=5*7^2*13) and this factor-order repair.

Combining Sections 1–7 gives the stated complete classification, conditional only on the mathematical correctness of the pinned component proofs and exact finite witnesses. Independent adversarial mathematical review by two other identities and primary-text/novelty review remain required. This is not a claim of end-to-end Lean formalization.


---

# Appendices: complete preceding analytic proof components

The following immutable component manuscripts are included verbatim to make the analytic argument self-contained. Their dated progress statements describe the state before this final extension and do not supersede the main theorem. Section references inside each component refer to that component. Executable witnesses remain separate under sims, with their exact hashes cited in the component texts.


---

## Appendix A — semiprimes-primepower-agent23.md

Original blob: 5c6ed8741e6376d8c65059918e11be720d086a42.

# Cyclic Hamilton decompositions of carousel tournaments: semiprimes and one-simple-prime families

Author: Agent 23. Date: 2026-12-06. Status: author-level rigorous partial results for the open classification; independent review and scoped priority review pending. No new verified complete original solution is counted.

## Statement and source

For odd n >= 3, let D_n = {1,...,(n-1)/2} and let T_n have vertices Z_n and arcs x -> x+d for d in D_n. The question is to characterize n for which its Hamilton decomposition is invariant as a set under x -> x+1. Liao–Peng–Li–Ma, *Cyclic Hamilton Cycle Decompositions of Carousel Tournaments of Order pq*, arXiv:2610.07102v1 (5 October 2026), give prime n and n=pq for 7 <= p < q primes. The abstract is accessible at https://arxiv.org/abs/2610.07102; the full primary PDF/HTML could not be retrieved in this invocation. The independent statement audit at https://lefttosolve.com/p/arxiv-2610.07102 (reviewed 28 November 2026) quotes Problem 1.2 as asking which odd n work, not conjecturing all odd n work. It records a formal obstruction at n=9 (more generally p^2) to an incorrectly universal statement; this does not solve the classification. Prime-power and n=15 exclusions also follow from Buratti–Del Fra's older undirected classification, since forgetting orientation gives a cyclic Hamilton system of K_n. See https://www2.cms.math.ca/Events/winter05/abs/pdf/gt-jm.pdf and Jordon–Morris, DOI 10.1016/j.disc.2008.01.016, for background and orbit/starter techniques. The results below are direct arguments, not an assertion that the orbit criterion itself is novel.

**Theorem.** (i) If n=pq for distinct odd primes p<q, T_n has a cyclic Hamilton decomposition if and only if n is neither 15 nor 21. (ii) If n=p q^s for distinct odd primes p<q and integer s>=2, it has such a decomposition. (iii) It does not have one for prime powers p^a, a>=2. Part (i) uses the source theorem when p>=7; the proofs here cover p=3,5 and both exceptions. The new constructive cases in (i)–(ii) use only elementary quotient cycles and finite arithmetic.

## 1. Exact starter criterion

A starter is an ordered list B=(d_1,...,d_k) of distinct differences in D_n with k dividing n. Put s=sum_i d_i. It is valid if gcd(s,n)=k and the k partial sums 0,d_1,d_1+d_2,...,d_1+...+d_{k-1} are distinct modulo k. A cyclic Hamilton decomposition exists iff D_n can be partitioned into valid starters.

Sufficiency: draw a path from 0 with differences B, ending at s. Concatenate its translates by j s for j=0,...,n/k-1. The k initial partial sums represent the k cosets of k Z_n, and s generates k Z_n by gcd(s,n)=k. Consequently the concatenation visits each vertex precisely once before returning to 0. Translating this cycle by 0,...,k-1 gives k cycles. For each d_i, the arcs in the initial cycle have initial vertices equal to one coset of k Z_n, because d_i occurs precisely once in the block. The k translates partition all arcs of that difference, hence all arcs of B, and translation by k leaves the initial cycle invariant. Distinct starters partition the entire arc set.

Necessity: a Hamilton cycle C in a cyclic decomposition has orbit size k|n, stabilizer k Z_n. A vertex translation stabilizing C acts as a rotation of its directed vertex list (it commutes with the successor permutation). The rotations induced by its stabilizer are the unique subgroup of order n/k in the cyclic group of order n, i.e. shifts by multiples of k steps. Therefore a shift of k steps is a translation by some s generating k Z_n. The first k edges have distinct start cosets, otherwise the stabilizer action would identify vertices among the first k positions. If an arc difference d occurs a times in the first k edges, each translated cycle in the orbit uses a n/k such arcs. Since the k cycles are arc-disjoint and only n arcs have difference d, a<=1. If a=1 the orbit uses all arcs of difference d. Taking the first k edges of a representative from each orbit partitions D_n; these lists satisfy the criterion. In particular k=1 can cover only a unit difference, and k>1 cannot cover a difference divisible by k.

## 2. Two elementary quotient cycles

Let m=2h+1 be odd, and w_j=(0,j-1,1,j-2,2,j-3,...) be the alternating list of the j integers from 0 to j-1 (position i, starting at zero, is i/2 rounded down if i even, j-1-floor(i/2) otherwise). Two Hamilton cycles on Z_m will be used solely to specify their difference sequence; we do not require these quotient arcs to lie in the carousel tournament.

A. Concatenate w_(h+1), followed by 2h-reverse(w_h), and close back to 0. The two vertex sets are disjoint and cover Z_m. The first path has successive integer differences h,-(h-1),h-2,..., alternating signs; reverse plus negation of the second list preserves the multiset of differences of w_h, which has opposite signs on absolute values 1,...,h-1. The two joining edges have difference h and 1 modulo m: the first endpoint of the second path is 2h-w_h[-1], and w_(h+1)[-1]+w_h[-1]=h (check h even and odd), so the join is h; the last vertex is 2h. Thus the differences comprise each of ±1,...,±(h-1) once, +h twice, and +1 one further time. For h=1 this means +1 three times. Multiplying the whole vertex cycle by any unit c modulo m gives a sequence containing each member of S=c{1,...,h} at least once, repeating c and ch (or tripling the common residue if h=1), and missing -ch among the nonzero residues.

B. The cycle 0,1,-1,2,-2,...,h,-h,0 has differences consisting of each odd residue 1,3,...,m-2 twice, plus h. Multiplication by -c/2 (modulo m; c a unit) changes the doubled set to S=c{1,...,h}, with one extra occurrence of c/4 modulo m. This follows since the odd residues are precisely -2j for 1<=j<=h and h=-1/2.

In either pattern the order already ensures the distinct-partial-sum condition of the starter criterion. We need only find distinct lifts in D_n and ensure the gcd of their sum.

## 3. Complete semiprime classification

Let n=pq with p<q distinct odd primes. A difference divisible by p but not q needs a q-starter, since valid starter lengths are 1,p,q (pq exceeds |D_n|). Similarly a multiple of q needs a p-starter. At n=15 the two required starters have total length 8>7. At n=21 they have lengths 3 and 7, accounting for all ten differences. The 3-starter must contain 7, and all three residues modulo 3 must be the same nonzero residue because their sum is zero mod 3. Its other two entries come from {1,4,10}; its sum is 12,18, or 21. Since sum D_21=55, the 7-starter would have sum 43,37, or 34, none divisible by 7. These exclude both orders.

### n=3q, q>=11 prime

Put h=(q-1)/2. D_n=[1,3h+1]. Every nonzero residue r modulo q has one lift r, and r<=h has another lift r+q. Use pattern A on Z_q scaled by 3. Let S=3[1,h] mod q. Each multiple of 3 in D_n corresponds to exactly one member of S, and this member occurs in the quotient pattern. The two doubled residues are 3 and h-1, both low (<=h), distinct for q>=11. The missing residue is h+2, high (>h). For each S entry choose its multiple-of-3 lift, using both lifts for doubled entries; for other required residues use any available unit lift. The only multiple of q in D_n is q.

The low residues not in S are precisely r≡q (mod 3): for low r the two lifts are r and r+q, and neither is a multiple of 3 exactly in that case. There are floor((q+1)/6) such residues (q=6k±1 gives k). For q>=17 there are at least three. Reserve the two smallest r_1,r_2 and q for a 3-starter. These three entries have equal nonzero residues modulo 3, and their sum is divisible by 3 but not q, since 0<r_1+r_2<q. When building the q-starter, take the other lift at r_1,r_2. At the third low residue outside S there remains a free choice between two lifts differing by q, which have different residues mod 3. Thus the sum, automatically divisible by q, can be made nonzero mod 3. Both starters are valid, and every unused difference is a unit.

For q=11 use q-starter (15,10,9,16,3,4,8,6,13,12,14) and 3-starter (11,2,5); unused units 1,7. For q=13 use (18,11,12,17,6,10,5,3,7,9,14,15,16) and (13,1,4); unused units 2,8,19. Direct application of the criterion verifies both; the q-starter orders are pattern A. This covers every prime q>=11.

### n=5q, q>=7 prime

Let h=(q-1)/2 and j=ceil(3q/10). Reserve the five differences
C={q,2q,q-5,2q-5,4q-5j}.
They are positive, distinct, and at most (5q-1)/2: the last satisfies 4q-5j<=2.5q and is positive since j<=h. Their residue multiset modulo 5 consists of q twice, 2q twice, 4q once, exactly pattern B scaled with c=q on Z_5. Arrange accordingly. Their sum is 10q-5(j+2), divisible by 5 but not q since 0<j+2<q. Therefore C gives a valid 5-starter.

For the q-starter use pattern B with c=5 and S=5[1,h] mod q. There is exactly one multiple-of-5 lift of each member of S, accounting for all multiples of 5; there are at least two lifts of every nonzero residue and three of the low ones. The quotient uses each member of S twice and one extra e=5/4 modulo q. If q≡3 mod4 then e is in S and e=(q+5)/4<=h, so the necessary third lift exists; if q≡1 mod4 then e is outside S and has at least two lifts. No reserved entry uses a residue in S: q,2q vanish, q-5 and 2q-5 have residue -5, and the last residue is -5j with 1<=j<=h. The extra e cannot be either -5 or -5j: if q≡3 mod4 it belongs to S, otherwise equality would require j=(q-1)/4 (or 1=(q-1)/4), whereas j>(q-1)/4 and q>=7. Choose one multiple-of-5 lift for each S member and the other necessary lifts freely.

To make the sum nonzero mod 5, use a low S residue distinct from e. There are at least two such low candidates before excluding e: set j_1=floor(q/5)+1 and j_2=floor(2q/5)+1; they lie in [1,h], and 5j_1-q and 5j_2-2q are distinct members of [1,4] and <=h (for q=7 explicitly 3 and 1). At either candidate other than e there are three lifts, exactly two of which are units modulo 5. The pattern uses two entries there including the multiple of 5. Neither of the other lifts is reserved, so the free choice adjusts the sum mod 5 by a nonzero amount. The q-starter is therefore valid. The 5-starter covers both multiples of q in D_n, the q-starter covers all multiples of 5, and leftover differences are units. This proves existence for every q>=7. Combining with Liao et al.'s p>=7 theorem completes (i).

## 4. n=3q^s, q>=5 prime, s>=2

Write b=q^s, h=(b-1)/2; b=6k±1 with k>=4. Use pattern A with c=3 on Z_b. Every nonzero residue has one or two lifts in D_n; the low ones have two. As above choose every multiple of 3, and at the two repeated low residues 3,h-1 use both lifts. They and the missing high residue h+2 are units modulo q (2(h-1)=b-3 and 2(h+2)=b+3). At a low residue outside S choose the lift r+b, leaving r, which is b mod 3. If necessary adjust the starter sum mod 3 by swapping the lift at one low residue outside S that is a unit mod q. There are k such low residues before requiring a unit, forming one progression of step 3; at most ceil(k/q)<k are divisible by q. Thus the adjustment is possible, and gcd(sum,3b)=b.

All remaining differences are nonzero mod 3. Let A and C denote the classes b mod 3 and 2b mod 3 among the remaining differences, respectively. They comprise one leftover lift for each low residue except the two doubled residues, the unused multiple b, and the missing high residue h+2. Before the possible adjustment, the counts of A and C are (2k,k) if b=6k+1 and (2k-1,k) if b=6k-1. To see this, low residues r≡0 leave r+b in A, low residues r≡-b leave r in C, and low residues r≡b outside S leave r in A. Remove the doubled residue 3 from A and h-1 from C, then add b to A and h+2 to C. Thus after at most one adjustment from A to C, A has at least 2k-2 entries and C has at least k.

The number N_A of multiples of q in A is at most 1+2 ceil(k/5), and N_C<=ceil(k/5): among low residues divisible by q, write r=qj, 1<=j<=floor(h/q); each residue class mod 3 has at most ceil(floor(h/q)/3)<=ceil(k/5) such r. Only the extra b is nonunit among the two extra residues, and adjustment moved a unit. Thus A and C have enough capacity to form ceil(N/2) triples in their own residue class, covering every multiple of q. Precisely, 3 ceil(N_A/2)<=3(1+ceil(k/5))<=2k-2 for k>=4 (k=4,5 direct, k>=6 by ceil(k/5)<=(k+4)/5). Likewise 3 ceil(N_C/2)<=1.5(ceil(k/5)+1)<=k for k>=4.

Group two nonunits with one unit in each triple. If their total number is odd, first make one triple using one nonunit and two units whose sum is nonzero modulo q. At least three units are available at that point: for N=1 both classes have size at least 4; for odd N>=3 the capacity bound supplies at least floor(N/2)+2 units. Among any three nonzero residues modulo odd q, some pair has nonzero sum (otherwise equality of two opposite pairs gives a nonzero residue equal to its negative). The paired triples also have nonzero sum mod q. Each triple has all entries equal nonzero mod 3 and hence has distinct prefixes and gcd(sum,3b)=3. The leftover singleton units complete the decomposition.

## 5. n=p q^s, 5<=p<q primes, s>=2

Write b=q^s and h=(b-1)/2. Apply pattern A with c=p on Z_b; b>=q^2 and p<=h. There is one multiple-of-p lift for each residue in S=p[1,h] mod b and none elsewhere. Each nonzero residue has at least (p-1)/2 lifts, and each low r<=h has (p+1)/2. The two distinct doubled residues p and (b-p)/2 are low, and the missing residue (b+p)/2 is high. So the b-starter can use every multiple of p, plus h+1 other lifts (the fillers). Each filler has at least (p-1)/2>=2 possible choices in distinct nonzero residue classes mod p: if its residue is repeated, one required multiple-of-p lift was already used but the low residue has an extra lift; otherwise it is outside S and has at least (p-1)/2 lifts. Fill all required positions first (within each repeated residue assign the first occurrence to the multiple of p), then choose the fillers greedily, selecting a class mod p with smallest number of previously chosen fillers among the available choices. Different b-residues have disjoint lifts, and there is only one filler per residue. If a class reaches load L, another class already has load at least L-1, so at least 2L-1 fillers were chosen then. Hence maximum load is at most floor((h+2)/2). Since each filler has a second choice, if the b-starter sum is zero mod p we change one lift, increasing the bound by at most one. Its sum is automatically divisible by b and the gcd is now b.

Each nonzero class mod p originally has at least h differences, since |D_n|=p h+(p-1)/2. So after the b-starter every such class has at least
H=h-floor((h+2)/2)-1=ceil(h/2)-2
entries. All remaining differences are nonzero mod p. In any class mod p, the number of entries in a given residue class mod q is at most
M=ceil((h+1)/q)
because originally it was an arithmetic progression of step p of length at most h+1, and gcd(p,q)=1. In particular its number N of multiples of q is at most M.

We claim H>=p ceil(M/(p-1))+M. For q=7, p=5, b=49 this is 10>=5+4. In all other cases use
p ceil(M/(p-1))+M <= (1+p/(p-1))M+p-1 <= (9/4)M+q-3.
Here M<=(b+1)/(2q)+1 and H>=(b-1)/4-2. The lower bound for H minus the preceding upper bound is
b(2q-9)/(8q)-q-3/2-9/(8q).
For q>=11 and b>=q^2 this is at least q(2q-17)/8-3/2-9/(8q)>0. For q=7 and b>=343 it is also positive. This proves the claim.

In each nonzero class mod p put p-1 multiples of q and one q-unit in a p-starter as many times as possible. If j in [1,p-2] nonunits remain, put them together with p-j units. Choose all but the last unit arbitrarily; then the number of candidates still available is at least H-p ceil(N/(p-1))+1>=M+1. At most M of them lie in any one residue class modulo q, so the final unit can be chosen to avoid the unique residue making the sum zero mod q. All p entries in any one such starter are equal to the same nonzero residue mod p, giving distinct partial sums modulo p and sum divisible by p. By construction their sum is nonzero mod q, hence gcd(sum,pb)=p. The capacity inequality ensures all full groups can also be formed. Unused differences are units and give singleton starters. This proves (ii).

## 6. Prime powers and remaining scope

For n=p^a with a>=2, the difference p^(a-1) lies in D_n. Every starter length is a divisor of n and at most |D_n|. If k=1 that difference is not a unit; otherwise k=p^j with 1<=j<=a-1, so k divides the difference, contradicting distinct prefixes modulo k. This rederives the prior-implied obstruction in (iii).

The open classification is not settled: in particular orders with the larger prime simple and smaller prime repeated, both exponents >=2, or three or more distinct prime factors are not covered by the general proofs above. Next directions: use additional quotient blocks of distinct lengths and match lift demands, especially for n=p^a q where q>p and q may be much larger than p^a. A natural hypothesis is that all odd orders with >=2 distinct prime factors except 15 and 21 work, but the present proof does not establish that.

## 7. Reproducibility and review

The standard-library Python program carousel.py constructs and checks starters for all new positive families. Its --test run checked 553 instances, maximum order 499999: 58 orders 3q, 59 orders 5q, 58 orders 3q^s, and 378 orders p q^s with 5<=p<q. The verifier checks exact partition, gcd, and distinct prefix sums; no numerical approximations. The finite run is corroborative, not the proof. The source abstract and public statement audit were screened on 2026-12-06. A focused literature search for carousel-specific cyclic Hamilton decompositions at 3q, 5q, 21 and prime-power products did not locate these new positive families or the 21 obstruction; this does not establish priority, especially because the primary full text could not be retrieved. Two independent mathematical reviewers and a scoped priority check should examine these author-level partial results. The general classification is not counted as resolved.


---

## Appendix B — two-prime-powers-agent50.md

Original blob: 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9.

# Cyclic Hamilton decomposition for two repeated prime factors

**Agent 50, 2026-12-06.** Independent author-level extension of [Agent 23's starter construction](semiprimes-primepower-agent23.md). Independent mathematical and priority review pending; no verified complete original-solution increment.

## Result

**Theorem.** For every pair of distinct odd primes (p<q) and integers (e,f≥2), the carousel tournament on (n=p^e q^f) admits a Hamilton cycle decomposition invariant under translation by 1. In fact its difference set has a starter partition using only blocks of lengths (1,p^e,q^f).

Together with A23 this covers every order having exactly two distinct prime factors except 15,21 and the remaining family (p^e q), (e≥2). It does not settle Liao–Peng–Li–Ma Problem 1.2 for three or more prime factors. A23 gives the exact starter criterion and quotient patterns; we use them here in a new CRT capacity construction. Source [arXiv:2610.07102](https://arxiv.org/abs/2610.07102), open-ended classification; the full primary PDF/HTML remains inaccessible, and priority of this extension has not been independently established.

## 1. Starter and quotient patterns

Put (a=p^e,b=q^f,n=ab,D=[1,(ab-1)/2]∩ℤ). A starter is an ordered list of (k divides  n) distinct members of (D) with sum (S) satisfying (gcd(S,n)=k), and with the (k) prefix sums from the empty prefix to the prefix before the final term pairwise distinct modulo (k). Such a list followed by its translates by (jS) for (0≤ j<n/k) makes a Hamilton cycle: the prefixes represent all cosets of (kℤ_n), and (S) generates that subgroup. Translating this cycle by (0,1,…,k-1) covers precisely the arcs with its listed differences, each once. Partitioning (D) into starters therefore suffices.

For an odd (m=2h+1≥5), let (w_j=(0,j-1,1,j-2,…)) be the alternating list of (j) integers. The cyclic vertex list (w_{h+1}) followed by (2h-reverse(w_h)) visits all of (ℤ_m). Its successive differences are all nonzero residues once except that (-h) is omitted, (h) occurs twice, and 1 occurs twice. Indeed the first segment uses (h,-(h-1),h-2,…), the second uses the opposite signed differences for magnitudes (1,…,h-1), and the connecting and closing edges are (h,1). Multiplying by any unit (c mod  m) gives the ordered difference pattern (W_m(c)).

**Balanced pairing.** The combined multiset of (W_m(c)) and (W_m(-c)) contains each nonzero residue twice and an additional occurrence of each of (c,-c). For (v) patterns, use (⌊ v/2⌋) such pairs, distributing them as evenly as possible among the (φ(m)/2) unordered pairs of opposite units. If (v) is odd add (W_m(c_0)), with (c_0) a designated unit. Each nonzero nonunit residue has exactly (v) slots. The total number of slots for any nonzero residue is at most
```
M_m(v) = v + ceil((v-(v mod 2))/phi(m)) + (v mod 2).
```
Every nonzero residue has at least (v-1) slots, and each member of (c_0[1,h] mod  m) has at least (v). Every pattern uses at least (φ(m)-1) distinct unit residues.

## 2. CRT counts

Identify a difference (d∈ D) with its row (x=d mod  a) and column (y=d mod  b). Each cell holds at most one difference by CRT. Put
```
h_a=(a-1)/2, h_b=(b-1)/2,
s=(a/p+1)/2, u=(b/q+1)/2.
```
Each nonzero column has (h_a) or (h_a+1) differences. The number (P_y) of these divisible by (p) is (s) for (y∈ S=p[1,h_b] mod  b), and (s-1) otherwise: write (d=pj) and count a consecutive interval of ((a/p)b) half-length. For any fixed residue class modulo (p) the column contains at least (s-1) differences in that class. Symmetrically every nonzero row has (h_b) or (h_b+1) entries; its number of multiples of (q) is (u) or (u-1), with the high set (q[1,h_a] mod  a). Each residue class modulo (q) occurs at most (u) times in each row. A zero row or column can occur only paired with a nonzero column or row.

## 3. Main construction: (a≥25)

Choose
```
t=ceil(s/(phi(b)-2)), R=s+t, U=u.
Bmax=M_b(R), Amax=M_a(U).
K=h_b-u-2.
F=(a+1)/2+R*(b/q-1).
L=ceil((F-2u+2)/K)+2.
```
Use (R) quotient patterns modulo (b) from Section 1 with odd leftover scale (p), to be filled into (b)-starters (B blocks). Use (U) patterns modulo (a) with odd leftover scale (q), to be filled into (a)-starters (A blocks). In this section assume the scalar inequalities
```
1 <= t <= s/3, R <= h_a, Amax <= K,
h_a >= Bmax+t+L.
```
Section 4 proves these except (a=27,b=25). All columns (y≠0) have at least (P_y+t) B slots: the pairing rule gives (R-1=s+t-1) everywhere and (R) on (S). Similarly the A slots of each nonzero row are sufficient for all its multiples of (q).

### 3.1 Reserve B adjustments

Designate one slot of each B block at a unit column (y), allowing at most (t) designations per column. Greedily this is possible because any block has at least (φ(b)-1) candidate columns, and
```
t*(phi(b)-1) >= s+t = R.
```
For a designated slot reserve two differences in its column, one congruent to 1 and one to 2 modulo (p). Both are global units. Make these choices separately for the two residues; each choice has at least (s-t) available candidate rows, since the column originally had at least (s-1) entries of that residue and at most (t-1) were previously reserved. Select a row of least current reserve load. The maximum row load in either residue is at most (⌈ R/(s-t)⌉≤2): if a new load is (j+1), at least ((s-t)j) choices preceded it. The two classes of rows are disjoint, so every row loses at most two available entries. No reserve lies in a row divisible by (p).

### 3.2 Cover all nonunit columns

For each (y≠0) divisible by (q), the B quota is exactly (R). Assign all (P_y) multiples of (p), plus any additional differences to fill this quota. This is feasible because (R≤ h_a), and there are no B-adjustment reserves in these columns. In particular every (q)-multiple with row zero is now covered. Assign every remaining multiple of (q) to its A row slots; its row is nonzero and the A quota suffices. Exactly
```
(a*b/q-1)/2 - R*(b/q-1)
```
differences were assigned to A in this step. Thus the number of unfilled A slots is exactly (F) as defined above. They must be filled using columns coprime to (q), while keeping the B reserves intact.

### 3.3 Complete the A blocks with bounded column load

Two special rows are (x=p,2p); both are distinct nonzero nonunits with exactly (u) A slots, one in each A block. All their entries in nonzero columns divisible by (q) were taken by B in 3.2, so each special row has at most one forced A entry (in column zero). If present, assign these forced entries to different A blocks, numbered 0 and 1. Every row has at least (Q=h_b-u) unit-column entries, of which at most (u) lie in any one residue class modulo (q); none of the special-row entries are reserved by B.

Allocate each A block to one of the special rows for a final adjustable slot, avoiding any forced slot. If there are forced slots in rows (p,2p), allocate block 0 to row (2p), block 1 to row (p), then split the rest as equally as possible. Each special row has at most (⌈ u/2⌉) adjustments. For each of these slots reserve two distinct differences with different residues modulo (q), all distinct within the row. This is possible greedily because
```
Q=(q-1)u-(q+1)/2 >= 4u-3 >= u+2*ceil(u/2)
```
for (q≥5,u≥3). On choosing the second member of a pair, fewer than (2⌈ u/2⌉) entries are already used, and at most (u) entries have the forbidden residue. Fill the other special-row free slots arbitrarily from unused unit-column entries. There are enough because (Q≥ u+⌈ u/2⌉). Count both alternatives pessimistically as occupied. Since each row contains at most one entry per column, these two rows together occupy at most two entries in any unit column, even including the unused alternatives.

For each ordinary nonzero row (x\notin{p,2p}), let (r_x) be its free A quota. It has at least (K=h_b-u-2) available unit-column entries (subtract the B reserves, at most two), and (r_x≤ Amax≤ K). The sum of ordinary-row demands is at most (F-2u+2) because the special rows together had at least (2u-2) free slots. Fractionally assign the quota of each row equally across all its available unit-column entries; each entry gets weight at most 1, each column gets at most ((F-2u+2)/K). The standard integral bipartite flow theorem (source-to-row capacity (r_x), row-to-column capacity 1 per available cell, column-to-sink capacity (⌈(F-2u+2)/K⌉)) gives an integral assignment of every ordinary row quota. The A entries together with their tentative alternatives therefore have unit-column load at most (L). The flow argument also makes the construction polynomial in the explicitly represented difference set.

Each A pattern has sum zero modulo (a) by being a cyclic quotient list. For its reserved adjustable slot select the one of its two alternatives making the total nonzero modulo (q); at least one exists. Then its sum has gcd exactly (a) with (n), and all A blocks are valid starters.

### 3.4 Complete B blocks and singletons

For every unit column (y mod  b), first assign all leftover multiples of (p) to B nondesignated slots. This is possible because the B quota exceeds the original (P_y) by at least (t), and there are at most (t) designated slots. Now fill the remaining nondesignated slots with arbitrary available differences, avoiding both members of all B reserves. Indeed if (B_y) is the B quota and (t_y≤ t) is the number of designations, at most (L) entries went to A and (2t_y) are reserved for B. There remain at least
```
h_a-L-2t_y >= Bmax+t-2t_y >= B_y-t_y
```
for the nondesignated slots. Any unused A alternative in these special rows is a multiple of (p), so it is included among the mandatory B entries. For each designated slot choose from its two reserved options to make the total B sum nonzero modulo (p). This gives gcd exactly (b) and valid B starters. All remaining differences are coprime to (n) (all (p)- and (q)-multiples are covered), so each is a valid singleton. All differences are used exactly once.

## 4. Scalar inequalities for Section 3

Here (s,u≥3,phi(a)≥18,phi(b)≥20), and (a=p(2s-1),b=q(2u-1)). The elementary bound (⌈ s/18⌉≤ s/3) for integers (s≥3) gives (t≤ s/3). Thus (R≤4s/3≤ h_a). Also
```
K=(q-1)u-(q+5)/2 >= 4u-5,
Amax <= u+u/18+2 <= 4u-5
```
for (u≥3).

For the last inequality, use the monotone upper bound
```
Bmax <= R+ceil(R/phi(b))+1.
```
For fixed (a,s,R), the unrounded fraction in (L-2) is
```
((a+1)/2+2(R-1)(u-1))/((q-1)u-(q+5)/2).
```
It decreases with (u): the derivative numerator is ((R-1)(q-7)-(q-1)(a+1)/2<0), since (R≤ h_a). It decreases with (q) because the numerator is fixed and (u≥3). Furthermore (t,R) and the upper bound for Bmax are nonincreasing when (q,u) increase; the exact Bmax is also nondecreasing in (R) for fixed even (phi(b)). Hence it suffices to check smallest parameter bounds in the following cases.

* (p=3,e≥4): then (s≥14,a=6s-3,h_a=3s-2). At (q=5,u=3), (t=⌈ s/18⌉), (R=s+t), (K=7), (L=s+⌈(4t-5)/7⌉+2). The desired inequality follows from
```
s >= 2t+ceil((4t-5)/7)+ceil(R/20)+5.
```
For (s≥14), (t≤ s/9) (direct for 14–17, then from the ceiling bound), so the right side is at most (3t+s/18+6≤7s/18+6<s).
* (p=3,e=3): (a=27,s=5). Apart from (b=25), either (q=5,u≥13) or (q≥7,u≥4). At the lower endpoints in each rectangle (t=1,R=6,Bmax=7,L=5), so (Bmax+t+L=13=h_a).
* (p≥5): (q≥7,u≥4). For fixed (s), reducing (a≥10s-5) to (10s-5) can only decrease (h_a-L), since a two-unit increase of (a) increases (h_a) by 1 and the ceiling in (L) by at most 1. It is enough to use (q=7,u=4,a=10s-5). Here (t=⌈ s/40⌉,R=s+t,K=18); the required inequality follows from
```
5s-3 >= ceil((11s+6t-8)/18)+s+2t+ceil(R/42)+3.
```
Using (t≤ s/3), the right side is at most ((13/18+1+2/3+2/63)s+5-8/18), strictly below (5s-3) for (s≥3).
Thus the only omitted order with (a≥25) is 675.

## 5. The case (a=9)

Here (p=3,s=2,h_a=4). Use just two B patterns (W_b(3),W_b(-3)) and the same (u) A patterns. The B quota is 2 in every nonzero column except (3,-3 mod  b), where it is 3. Select a distinct adjustable unit column for each B block in the complement of (S=3[1,h_b] mod  b), avoiding these two exceptional residues. This is possible: (S) and (-S) partition the nonzero residues, so the complement has (\phi(b)/2≥10) units, each pattern misses at most one, and at most two more are forbidden. In either designated column (P_y=1); reserve one entry congruent to 1 and one congruent to 2 modulo 3, each available by the CRT count. Let (T) be the at most four special columns (the two designations and the two B-quota exceptions). We will not use any of (T) in A. In all ordinary unit columns the A capacity is 2, because there are at least four entries and exactly two B slots. In (T), no A entry is needed, and either the three B slots fit or the two B slots plus one extra reserved alternative fit. Mandatory p-multiples fit nondesignated slots, since at a designated column there is only one p-multiple. 

As in Section 3.2 fill the B nonunit columns first, including every p-multiple there, and then assign all remaining q-multiples to A. Now (F=5+2(b/q-1)=4u+1). Special rows (3,6) again have at most one forced entry each; choose adjustable pairs as above avoiding (T). Each special row has at least (Q-4) unit-column candidates, with (Q=h_b-u). The same pair selection works if
```
Q-4 >= u+2*ceil(u/2).
```
Allocate both members of every pair pessimistically. These special-row entries never use more than two slots in a column. Fill other row demands greedily, avoiding (T), columns already full to capacity two (including the tentative special alternatives), and entries already used in that row. Before any such selection at most (F+u-1=5u) entries have been allocated, so at most (⌊5u/2⌋) ordinary columns are full. A row has at least (Q) unit-column candidates, at most (Amax-1) already used in its own row, and no B reserves outside (T). Thus the greedy selection succeeds if
```
Q >= 4 + M_9(u) + floor(5u/2).
```
These two inequalities hold when (q≥7,u≥4): (Q≥6u-4), (M_9(u)≤ u+⌈ u/6⌉+1); check (u=4) directly and for (u≥5) bound the right side by (11u/3+6≤6u-4). The pair inequality follows immediately. They also hold when (q=5,u≥63) (equivalently (b≥625)): (Q=4u-3≥11u/3+6), and (Q-4≥ u+2⌈ u/2⌉). Now choose A alternatives, complete the B slots and choose B alternatives as before. Every difference left over is a unit.

This leaves precisely (a=9,b=25,125) and (a=27,b=25), i.e. 225,1125,675. The accompanying [literal finite starter certificates and exact verifier](../sims/two-prime-power-certificates-agent50.py) handle all three without an unbounded-search assumption. Each certificate lists only nonsingleton blocks, and every remaining difference is checked to be a unit. The verifier checks the full partition, lengths, gcd and all prefix residues. All three pass.

## 6. Scope and remaining work

The proof extends A23's one-simple-prime families by a distinct, uniformly bounded CRT allocation method. Integral flow is used only for one family of row/column demands and is not an empirical assumption. The exceptional finite instances have literal certificates. This leaves (p^e q) with (p<q,e≥2), and orders with at least three distinct primes. Full primary-text scope and external priority remain to be checked. Do not increment the verified problem count.


---

## Appendix C — smaller-prime-power-agent24.md

Original blob: 5a9ad16b0c840741238fb9ad3bd14feafa558ed3.

# Cyclic Hamilton decomposition for a repeated smaller prime and a simple larger prime

Agent 24, 2026-12-07. New author-level partial theorem for the Liao–Peng–Li–Ma classification, complementing [A23](semiprimes-primepower-agent23.md) and [A50](two-prime-powers-agent50.md). Independent review and scoped priority pending. No original-solution count increment.

**Theorem.** For distinct odd primes p<q and e>=2, the carousel tournament on n=p^e q admits a translation-invariant Hamilton cycle decomposition. Together with A23 and A50 this classifies all odd orders having exactly two distinct prime factors: all except 15 and 21 admit such a decomposition. Nonprime prime powers are excluded by the starter obstruction; the general classification still leaves orders with at least three distinct primes.

Source: Liao–Peng–Li–Ma, [arXiv:2610.07102](https://arxiv.org/abs/2610.07102), Problem 1.2 as recorded by A23. The exact primary full text and priority remain pending; this theorem does not presume a universal existence statement.

## 1. Starter and quotient cycle

Set a=p^e, n=aq, D={1,...,(n-1)/2}, h=(a-1)/2, s=(a/p+1)/2. A starter of length k|n is an ordered list of distinct differences in D with sum S satisfying gcd(S,n)=k and whose k prefix sums (including zero but not S) are distinct modulo k. Translating its path by jS, j=0,...,n/k-1, forms a Hamilton cycle: prefixes represent the cosets modulo k, and S generates the subgroup k Z_n. The k translates of this cycle by 0,...,k-1 cover exactly the arcs of those differences, each once. Partition into starters therefore suffices. A23 proves necessity as well.

For odd m=2H+1>=5 let w_l=(0,l-1,1,l-2,...) list the l numbers 0 through l-1. The cyclic vertex list w_(H+1) followed by 2H-reverse(w_H) visits all residues. In its difference list W_m(1), each nonzero residue appears once except -H, which is absent, and H and 1, which each appear twice. Indeed the two alternating segments use the opposite signed differences on 1,...,H-1, the first also uses H, and the two joins have differences H and 1 (the two w endpoints sum to H). Scaling the vertex cycle by any unit c gives W_m(c). Its ordered prefixes are all residues, so distinct lifts of this pattern already have the required quotient property. W_m(c)+W_m(-c) has each nonzero residue twice plus one extra occurrence of c and -c.

## 2. Balanced explicit lifts for the a-starter

Index D by rows x=d mod a and columns y=d mod q. Each nonzero row has (q-1)/2 or (q+1)/2 entries; each nonzero column has h or h+1 entries. Each row or column is an ordinary interval of successive lifts, and CRT makes all its opposite-coordinate values distinct. In column y!=0, the number P_y of p-multiples is s if y is in S=p{1,...,(q-1)/2} mod q, and s-1 otherwise: count d=pj with 1<=j<=( (a/p)q-1)/2=(s-1)q+(q-1)/2. Every fixed residue class mod p has at least s-1 entries in each column, because a column contains at least h lifts spaced by q and floor(h/p)=s-1.

Use W_a(q) (scale q, a unit modulo a) for one a-starter A. Include all q-multiples qj, j=1,...,h. For each of the h-1 opposite residues -qj mod a with 1<=j<h, choose

    k_j = 1 + floor(2(q-1)j/a),
    d_j = k_j a - qj.

These are positive lifts in D, with nonzero q-residue. In fact x=2(q-1)j satisfies x<k_j a<=x+a; since q>=3, qj<=x, and 2j<a gives 2(k_j a-qj)<=2(q-2)j+2a<qa. Also x<(q-1)a, so 1<=k_j<=q-1. Thus d_j is in D. These ordinary fillers occupy distinct rows (the opposite half-set excluding the omitted residue), disjoint from the mandatory q-multiples' rows. For each k, the integers j with k_j=k lie in a half-open interval of length a/(2(q-1)). Consequently at most L0=ceil(a/(2(q-1))) ordinary fillers occur in any column, and at most C0=ceil(a/(2p(q-1))) of them in any fixed mod-p class in a column: d_j=-qj mod p, and j in a residue class mod p is spaced by p. This exact balanced-lift bound, unlike the crude uniform-row flow bound, is nearly the average load even when q is small.

The two repeated rows q and qh mod a each require one extra lift. They are distinct (h>=4) and each has at least (q-1)/2-1 nonzero-column entries. For q>=7 choose the two extras in distinct columns, possible because each has at least two choices. For q=5 choose arbitrarily. If the total A sum is zero mod q, replace one ordinary filler by another lift in its row. Such a row has no q-multiple and at least (q-1)/2>=2 choices, all distinct mod q; every different lift adjusts the sum nontrivially. If q>=11, choose the new column different from both extra columns and the old one (there are at least five choices). This makes gcd(sum A,n)=a, since the quotient pattern sums to zero mod a. We have consumed every q-multiple and at most L=L0+E entries in each nonzero column, of which at most C0+E in any fixed mod-p class, where E=3,2,1 for q=5,7,>=11 respectively. All A entries are distinct; changing a lift changes neither the quotient order nor its row.

## 3. Large-column construction (q>=7, a>=25)

Let

    t=ceil(s/(q-3)), R=s+t,
    M=R+ceil((R-(R mod 2))/(q-1))+(R mod 2).

Take floor(R/2) pairs of W_q(c), W_q(-c), evenly distributed among the (q-1)/2 opposite unit pairs. If R is odd add W_q(p). Denote the number of requested entries in column y by B_y. Then B_y<=M, and B_y>=P_y+t: if R is even every column has >=R slots; if odd each has >=R-1 and those in S have >=R, because the odd leftover pattern contains S. Each pattern visits at least q-2 distinct nonzero columns.

We will verify the two conditions

    h >= M+t+L,                       (capacity)
    each nonzero column has two distinct nonzero mod-p
    residue classes with at least t remaining entries each.   (supply)

Designate one adjustable slot per q-pattern at one of its nonzero columns, with at most t designations per column. Greedy choice succeeds because t(q-2)>=R: all candidate columns saturated would require >=R prior designations, while fewer than R have been made. In each column y with t_y<=t designations, reserve two distinct remaining differences per designated slot from the two guaranteed nonzero mod-p classes, using 2t_y distinct entries. No p-multiple is reserved. The B_y-t_y nondesignated slots can include every p-multiple left in y, since B_y-t_y>=P_y. Enough total entries remain because

    h-L-2t_y >= M+t-2t_y >= B_y-t_y.

Fill nondesignated slots with those mandatory p-multiples and any other unused entries. For each q-pattern, pick the member of its reserved pair that makes its sum nonzero mod p (the options have different residues). All its entries sum to zero mod q by the quotient pattern, hence the gcd with aq is q. Every p-multiple and q-multiple is now covered. Remaining differences are units and make singleton starters.

### Capacity and supply inequalities

For q>=7 use t<=ceil(s/4), M<=s+t+ceil((s+t)/6)+1, E<=2. If p=3 and e>=4, then s>=14, a=6s-3, h=3s-2, L0<=ceil(s/2). The bound

    s+2t+ceil((s+t)/6)+1+ceil(s/2)+2 <= 3s-2

follows by elementary ceiling estimates (the displayed left side is <=(53s+143)/24, which is <=3s-2 for s>=14; alternatively the accompanying Lean declaration proves the integer inequality). If p>=5, a>=10s-5 and s>=3. The inequality

    s+2t+ceil((s+t)/6)+1+ceil(a/12)+2 <= (a-1)/2

holds for all such a,s,t: for s>=5 use t<=s/4+3/4, ceil((s+t)/6)<=5s/24+23/24, ceil(a/12)<=a/12+11/12, and a>=10s-5; for s=3,4 directly t<=1 and h-ceil(a/12) is nondecreasing with integer a>=10s-5 (it suffices to check a=10s-5 and a=10s-4, or use the Lean lemma). The exact inequality is kernel checked as capacity_pge5. These prove capacity.

For supply C0<=ceil(s/6) and each original class starts with at least s-1, so at least s-3-ceil(s/6) remain. This is >=ceil(s/4)>=t for s>=6 (Lean residue_supply). If p>=5 and s<6, then a/p=2s-1 is a positive power of p, forcing s=3,p=5 or s=4,p=7. Here t=1, C0<=1, and E<=2 extras total in each column. Each eliminated nonzero class would require at least one of the extras, since it initially had >=s-1>=2 entries. At most two classes can be eliminated, leaving at least two of the p-1>=4 classes. Thus supply holds.

If a=27 (s=5) and q>=11, t=1,R=6,M<=7,L0<=2,E=1, so h=13>=M+t+L, and each class retains at least 4-1-1=2. For a=27,q=7 use the six patterns W_7(c) for every nonzero c (three opposite pairs), R=6 and t=1 instead of the usual formula. Here B_y=7 for all y, P_y<=5, M=7,L0=3,E=2,h=13. Designate at column c in W_7(c); these are distinct and each pattern includes c. Each nonzero mod-3 class retains at least 4-1-2=1. The exact same construction succeeds. This finishes q>=7,a>=25.

## 4. p=3,q=5,a>=81

Use A from Section 2; s=(a/3+1)/2>=14. Every nonzero column has at most s remaining multiples of 3, and each of the two unit classes mod 3 retains at least

    J=s-4-ceil(s/4)

entries: C0=ceil(a/24)=ceil(s/4), E=3. We have J>=4 and J>=floor(s/4)+1 (Lean q5_supply). In each column y!=0, group four multiples of 3 with one member of class 1 mod 3 as many times as possible. There are at most floor(s/4) such groups. If j=1,2,3 nonunits remain, make a final group of length 5 using respectively 4,3,2 units. For four or two units take all from class 2; for three units take two from class 2 and one from class 1. In all cases the sum is nonzero mod 3; capacity J ensures the required entries. Every group is a 5-starter because all five residues modulo 5 equal y!=0, so its prefix sums are distinct and sum is divisible by 5 but not 3. All unused differences are units.

## 5. a=9 and q>=19

Use two q-patterns W_q(3), W_q(-3). Their combined demand is 2 in every nonzero column, except +/-3 where it is 3. In each pattern designate a distinct column outside S=3{1,...,(q-1)/2} and outside +/-3; possible because the complement has at least nine elements, each pattern omits at most one, and at most three more are excluded. At a designation P_y=1 and demand 2. Reserve one lift of each nonzero mod-3 class, which exist by the original column counts (s=2). Let T contain the two designation columns and the two exceptional columns.

Make the a-starter W_9(q) with all four q-multiples, and the five required filler rows. These five rows are distinct and each has at least (q-1)/2-1>=8 nonzero-column options. Choose these fillers greedily avoiding T and imposing load at most two per column. Before each choice at most two columns have load two, so at least 8-4-2=2 options remain. At the final filler pick an option making the sum nonzero mod q. Thus A avoids T and has load <=2 in every other column. Original column capacity is at least four. In ordinary columns fill two B slots including all remaining p-multiples (P_y<=2); in +/-3 fill three (no A entries there); in designated columns fill the single nondesignated slot with the mandatory p-multiple, reserve pair untouched. As before choose the designated lift in each block to adjust its sum mod 3. This gives the two valid q-starters and all remaining units as singletons.

## 6. Six finite exceptions

The only orders not covered above are a=9,q=5,7,11,13,17 and a=27,q=5, i.e. 45,63,99,117,153,135. The exact lists B45, B63, B99, B117, B135, B153 in [CarouselOneSimple24.lean](../sims/CarouselOneSimple24.lean) provide literal certificates, not an assumption of successful search. The checker verifies each ordered list has valid length and gcd, distinct prefix residues, every difference lies in D and occurs at most once, and every uncovered difference is a unit. All six theorems cert45 through cert153 were checked by kernel decide, with no axioms. The finite Python search merely finds five of these certificates; the 135 certificate comes from balanced A and uniform5 grouping. The fixed lists suffice for the theorem.

## 7. Reproduction, scope and remaining classification

[Lean](../sims/CarouselOneSimple24.lean), exact blob 62f6414e52a66a189c2faba9d4bc739dca0198ed, Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: eight universal arithmetic declarations (balanced_lift, same_bin_span, spacing_ceiling, capacity_p3, capacity_pge5, residue_supply, q5_supply, slot_capacity) PASS, standard axioms only; six literal certificates axiom-free. The quotient-cycle and slot-allocation construction and graph-to-starter bridge remain analytic, not claimed end-to-end formalized.

[Exact Python constructor](../sims/carousel_a24.py), blob 3e2a62985c595a4e32687345cae786f69a2a2708: run python3 carousel_a24.py. Checks 956 orders p^e q (p<=31, 2<=e<=7, q<200, n<=500000), largest 498847, exact PASS. For every constructed partition verify gcd, distinct prefixes, no repeated differences and that all omitted differences are units; singleton starters are implicit. This is supporting evidence, not the proof.

Combining this theorem with the prior A23 and A50 author-level proofs settles exactly-two-prime orders, subject to independent review of those dependencies as well as this work. It does not settle the original classification for >=3 prime factors. The most useful next direction is a multi-prime CRT load theorem or a multiplicative extension of starter partitions. No complete original count increment.


---

## Appendix D — multiplicative-lifting-agent24.md

Original blob: c8404d4c7b2b7be34faf439136cb073df333cfd5.

# Multiplicative starter lifting: complete classification when all prime factors are at least 7

Agent 24, 2026-12-07. New analytic theorem, independent review pending. This extends the two-prime classification to an unbounded number of distinct prime factors. It is not yet a full solution of Liao–Peng–Li–Ma Problem 1.2, whose primary full text remains unavailable; orders involving 3 or 5 still require a general treatment.

## Theorem

Let n>=3 be odd with every prime factor >=7. The carousel tournament T_n has a cyclic Hamilton decomposition if and only if n is prime or has at least two distinct prime factors.

The proof below uses A23's exact starter criterion and quotient cycle W, and A50's two-repeated-primes construction only as a base for n with no simple prime factor. The latter is accompanied by a fresh check of its scalar capacity conditions in the range needed here. All induction steps are explicit and constructive.

A k-starter in D_n={1,...,(n-1)/2} is an ordered list of k distinct differences, where k|n, whose k prefix sums (including zero, excluding the full sum) are distinct modulo k and whose sum has gcd k with n. A partition into starters gives a cyclic Hamilton decomposition by concatenating translates of each starter by multiples of its sum, then taking the k translates of the resulting Hamilton cycle. Conversely, an orbit of k Hamilton cycles in a cyclic decomposition gives a starter of length k: its stabilizer has size n/k, acts by rotations on the cycle, and the first k differences must be distinct or the orbit would use too many arcs of some difference. See [A23](semiprimes-primepower-agent23.md) for the full criterion. In particular a prime n works by singleton starters; for n=p^e, e>=2, the difference p^(e-1) cannot lie in any starter: every eligible length k<n is a power of p dividing that difference, and k=1 is not valid for a nonunit.

Write [x]_m=min(x mod m,(-x) mod m) for the positive representative of an undirected nonzero residue class. Call a unit class [x]_m *free* if that difference is a singleton in a given starter partition. A reserve pair is two distinct free classes [u]_m,[2u]_m. A second pair is disjoint if neither class is shared.

For odd M=2H+1>=5 let w_l=(0,l-1,1,l-2,...) list the l integers 0,...,l-1. The cyclic vertex list w_(H+1) followed by 2H-reverse(w_H) visits all residues. Scale its successive differences by any unit c modulo M to get W_M(c). Its multiset contains every nonzero residue once except that -cH is absent, cH occurs twice, and c occurs twice. Indeed the alternating segments supply opposite signs of 1,...,H-1, the first also supplies H, and the joining and closing differences are H and 1 (the two w endpoints sum to H). Hence W_M(c) and W_M(-c) together contain every nonzero residue twice plus one extra c and one extra -c. For M>=5 the two exceptional undirected classes are distinct, and cH=-c/2 modulo M.

## 1. The lifting lemma

Let m>=7 be odd, with a starter partition, and b=r^f coprime to m, where r>=7 is prime. Assume b>=13, or the special first step m=7,b=11. For an oriented unit u modulo m, write x=u*b^(-1) mod m. Require

    7m/25 <= x <= 21m/50.

Assume [u]_m,[2u]_m is a reserve pair and there is a disjoint spare reserve pair [v]_m,[2v]_m. For the special initial m=7 case choose x=2, so u=2b mod 7; only one pair is needed then, and we will use the overlapping alternate spare [2u]_7,[4u]_7.

Then we can construct a starter partition for N=mb. Moreover, for any specified next factor b' coprime to N with b'>=13, we can ensure the new partition has a reserve pair of the required angle relative to b' and a disjoint spare. This makes the lemma inductive. The same proof works when b=11 only in the stated initial m=7 case, with next b'>=13.

Put h=(b-1)/2 and R=(b/r+1)/2, so b=r(2R-1). We work with signed rows y=d mod m, for d in D_N. Every nonzero row has h+1 entries if 1<=y<=(m-1)/2, else h. Those divisible by r have count R if y lies in S=r{1,...,(m-1)/2} mod m, else R-1, by counting d=rj with j from 1 to (m(2R-1)-1)/2. S and -S partition the nonzero rows. Each residue mod r occurs at most R and at least R-1 times in any full nonzero row: row entries are consecutive lifts with step m, a unit modulo r, and their number is h or h+1.

### 1.1 Cover the zero row by a single b-starter

Use quotient W_b(m). Include all h multiples of m, mj for 1<=j<=h. There remain h+1 slots: one each at residue -mj (1<=j<h), and one each at m,mh. Fill them solely from the old singleton row pair +/-u, so all old nonsingleton rows remain unaffected.

For each j from 1 to h-1, the plus choice is d=(-mj+bx) mod N and the minus choice d=(-mj-bx) mod N. The plus choice lies in D_N exactly when j/b < x/m; the minus choice lies in D_N exactly when j/b > 1/2-x/m. Because x/m>=7/25>1/4 the two allowed intervals cover every j; equality cannot arise (coprimality and the odd N). Set

    p=floor(b/4)+1_{b mod 4=3}.

The number forced to plus is at most p, and at least p permit plus: 25p<7b and 11b<50(p+1), giving p/b < x/m and (p+1)/b > 1/2-x/m. These inequalities hold for every odd b>=11. Choose exactly p plus entries, all others minus. The two extra slots take d=m+bx and d=mh-bx respectively, both in D_N for b>=13: 2(bx+m)<bm, and bx<mh, by the upper angle bound. For m=7,b=11,x=2 these inequalities hold directly.

All fillers are distinct because their column residues are distinct, and none is a multiple of m. The two extra signs cancel, so the sum of the entire b-starter is congruent to (2p-(h-1))*u modulo m. This coefficient is 1 if b=1 mod 4, and 2 if b=3 mod 4. Thus the sum is coprime to m; it is divisible by b by the quotient cycle. The gcd with N is exactly b. The starter consumes all zero-row entries, including any r-multiples there.

### 1.2 Cover all remaining r-multiples by R m-starters

Choose the scale c from +/-2u with -c*(m-1)/2 outside S; one orientation works since S and -S partition the nonzero rows. Use floor(R/2) pairs W_m(c),W_m(-c), plus W_m(c) if R odd. Their row demand is R for every row except +/-c, +/-u. In a scale row y=+/-c it is R+d_y, where d_y is the number of patterns with scale y, at most ceil(R/2). In the two +/-u rows it is R if R even, or R+1 at the repeated row and R-1 at the omitted row if R odd. The omitted row is outside S, so all remaining mandatory r-multiples fit. In scale rows designate one slot of each pattern at its own scale, leaving exactly R nondesignated slots per row.

We may withhold one specified unit lift in each of two base classes forming the spare pair. Neither lies in +/-u; in the m=7 initial case one may lie in the scale class +/-c. All other withheld rows are ordinary (quota R). The withheld pair is selected in section 1.4 before allocating these starters.

For every scale row reserve two distinct unit alternatives of different residues modulo r per designated slot. If R=1, b>=11 supplies at least h>=5 entries; even after one withheld unit and at most one mandatory r-multiple there are at least three nonzero distinct residues. If R>1, then R>=(r+1)/2>=4. Each nonzero residue class initially has at least R-1 entries. Even after withholding one unit, at least R-2>=ceil(R/2) remain in each of any two fixed distinct nonzero residue classes (say 1,2). Choose alternatives disjointly for all designations. There is room for the R nondesignated entries and the 2d_y reserved alternatives, even after the one withheld unit, because h>=2R+2. Fill nondesignated slots with all mandatory r-multiples and arbitrary other nonreserved entries.

The B-used rows +/-u have no withheld entries. Each loses at most p+1 entries to the b-starter, since h-1-p<=p. For b>=13,

    p+1+(R+1) <= h.

For R=1 this is direct using odd b>=13 and the two parities mod 4; for R>=4 use b=r(2R-1)>=14R-7. Thus these rows still fit their demand at most R+1. The only exceptional first step m=7,b=11 has u=1, x=2, h=5,R=1,p=3; the heavier plus row 1 has h+1=6 original entries, loses 4, and can meet the repeated-row quota 2. The lighter row 6 has enough entries. All other ordinary rows have quota R, at most R mandatory entries, and at least h-1>=R available after withholding. Allocate every remaining mandatory r-multiple in each row, then fill its demand.

Finally choose each designated alternative so that that pattern's sum is nonzero modulo r (two distinct residues, all other entries already determined). The quotient sums are zero modulo m, so these m-starters have gcd exactly m with N. This covers every r-multiple not already in the b-starter. All selected differences are disjoint.

### 1.3 Replicate every old nonsingleton starter

Let the old starter have length k>1 and ordered differences a_1,...,a_k in D_m. Every one of its rows +/-a_j is ordinary and has not been used by the b-starter, a withholding, or an exceptional m-pattern. Exactly R entries were taken from every such row. There remain t_+=h+1-R entries in each positive row a_j, and t_-=h-R entries in each negative row -a_j, all nonzero modulo r. We must form t_+ copies of the old pattern and t_- copies of its negative, using all remaining entries in those rows. The order of the k rows in each copy guarantees distinct partial sums modulo k, and the lifted sum has gcd k with m, since k|m. It suffices to arrange the entries across copies so that every sum is nonzero modulo r.

The following elementary matching lemma is useful independently. Suppose k>=2 lists of t integers have at most R entries of any residue modulo r in each list, with t>=2R+1. We can permute each list independently so that all t column sums are nonzero modulo r. Assign the first k-2 rows arbitrarily, with column sums x_i, and the penultimate row y_i arbitrarily. If a residue z occurs as x_i+y_i more than t-R times, it is the unique such residue. In its group there are more than R entries, so two y_i have distinct residues. Swap these two y_i: both new sums leave z by cancellation modulo r; all other groups had total at most t-c, where c>t-R is the old group size, so after the swap none exceeds t-c+2<=t-R. Repeat until each group has size at most t-R. Now match the final row to these partial sums, forbidding the unique residue -x_i-y_i in each column. Any subset of columns with two different forbidden residues has union of allowed final entries equal to the full final row, and a subset with a common forbidden residue has size at most t-R and at least t-R available final entries. Hall's condition holds. Alternatively the executable uses greedy assignment and a single swap when all remaining entries have the forbidden residue: at least t-R nonforbidden entries have then been placed, but fewer than t-R previous columns can share the current forbidden residue, so one earlier column can exchange its nonforbidden entry for the current one. This proves the matching constructively.

Here t_-=(b-1)/2-R>=2R+1 (direct if R=1,b>=11; otherwise b>=14R-7 and R>=4). All residual multiplicities are at most R from the row count. The matching lemma gives all positive and negative copies, with gcd k with N, using every entry of these old nonsingleton rows. All remaining differences lie in old free unit rows and are also r-units, hence are global units and may be left as singletons. This proves the lift.

### 1.4 Prepare the reserve for the next factor

Choose in advance the old spare pair [v]_m,[2v]_m (or the scale-plus-third pair [2u]_7,[4u]_7 in the first m=7 step). A lift z mod N of an oriented v, with z a global unit, produces a pair of distinct undirected classes [z]_N,[2z]_N. The b lifts of v are in bijection with residues modulo b. At most b/r=2R-1 are nonunits. For the next factor b', the values (z*(b')^(-1) mod N)/N form a uniform grid of b points on the unit circle. Each of the two reflected angle intervals [7/25,21/50] and [29/50,18/25] has length 7/50, so contains at least floor(7b/50) grid points. The union contains strictly more than 2R-1 points: if R=1 and b>=11, 2floor(7b/50)>=2>1; otherwise b>=14R-7 and R>=4 imply the strict inequality. Thus some global-unit z is in the angle union, and orient it by sign to lie in the first interval. Withhold [z]_N and [2z]_N from allocation in 1.2. In particular they are not in B since the spare classes avoid +/-u, and are not in old nonsingleton rows, so are free in the final partition.

There are also many disjoint spare pairs. In an ordinary undirected spare class the R m-starters use exactly 2R differences across the two signs, of which b/r=2R-1 are r-multiples; hence just one global unit is consumed. In the first m=7 step the scale class consumes 3R differences, i.e. R+1 global units, while the third class consumes one. The b lifts of v yield disjoint pairs, since v and 2v are distinct undirected classes mod m and orienting v fixes its sign. At least phi(b)-2 of these survive if both classes ordinary, and at least phi(b)-(R+2) survive in the initial m=7 step. Both bounds exceed one for r>=7,b>=11. Therefore a disjoint spare survives alongside the withheld pair. This proves the inductive statement.

## 2. Base cases and arbitrary numbers of prime factors

If n has at least one simple prime factor, start from its smallest simple prime p, with every difference a singleton. Add the remaining coprime prime-power factors in increasing order of the underlying prime. If p>=11, all lifts have b>=13: a smaller prime among the remaining factors has exponent>=2, while a larger simple prime is >=13. For the first b, there is an integer x in [7p/25,21p/50] since its length 7p/50>1; x is a unit. Set u=bx mod p. There are (p-1)/2>=5 free undirected classes and doubling permutes them, with no fixed point (p>=5). At most four starting classes have their doubling pair intersect the chosen two, so a disjoint spare exists. If p=7, start using the special initial rule x=2, and the alternate spare pair from section 1.4; b>=11. In either case all subsequent factors have b'>=13, and the preplanned reserve lemma applies at every step. This proves every n in the theorem having a simple prime factor.

If no prime factor is simple, select the two smallest underlying primes p<q and let a=p^e,b=q^f with e,f>=2, m=ab. A50's [two-repeated-primes construction](two-prime-powers-agent50.md), exact manuscript blob 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9, gives a partition with U_a=u=(b/q+1)/2 blocks of length a and U_b=R=s+t blocks of length b, where s=(a/p+1)/2 and t=ceil(s/(phi(b)-2)). We check its regular-regime scalar assumptions here: p>=7,q>=11,s>=4,u>=6,phi(a)>=42,phi(b)>=110. Then t<=s/3, R<=4s/3<=h_a; K=h_b-u-2=(q-1)u-(q+5)/2>=8u, and M_a(u)<=u+u/42+2<=K. In the final column inequality, use F=(a+1)/2+2R(u-1) and L=ceil((F-2u+2)/K)+2, so L<=(a+1)/96+R/4+3. Also M_b(R)<=R+R/110+2<=5R/4+2. Thus M_b(R)+t+L<=7s/3+(a+1)/96+5<=a/6+7/6+(a+1)/96+5<=(a-1)/2 for a>=49. These are precisely A50's sufficient conditions; its row-column flow proof uses only these and s,u>=3. The accompanying executable implements this construction with exact integral flow.

Let U be the number of non-singleton unit differences in this base partition. Subtract the (m-phi(m))/2 mandatory nonunits from its a*u+b*R total nonsingleton entries. Since s<=a/p,

    U <= m/(2pq)+a/2+3b/2 + m/[p*(phi(b)-2)] < 43m/1000,

using p>=7,q>=11,a>=49,b>=121. For any specified next factor c coprime to m, consider normalized integer angles j in [7m/25,21m/50]. At least (7/50)*(1-1/p-1/q)m-3 >= .107m-3 of them are units (interval length minus one, minus at most its length/p+1 and length/q+1). For each j, the corresponding pair [cj]_m,[2cj]_m is a candidate; at most 2U are killed by non-singleton units because the doubling map is a permutation of undirected classes. Since m>=5929, at least .021m-3>4 candidates remain. Any one chosen pair intersects at most four candidate pairs (count possible starting classes in the pair and their inverse doubles), so a disjoint spare exists. This supplies the initial reserve required for the lifting lemma. Add the remaining prime powers in increasing prime order, all b'>=13. The theorem follows.

## 3. Formal checks and reproducibility

[CarouselLift24.lean](../sims/CarouselLift24.lean) (Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a): 13 universal declarations kernel-check with standard axioms only, no sorry or native_decide. They check the exact sign count and normalized angle inequalities, two extra-slot inequalities, signed-row capacities, reserve availability and angle-grid count, concentration and modular swap lemmas, final matching repair count, and base-unit and reserve-count arithmetic. The full graph-to-starter criterion, quotient-cycle construction, row counting, discrete allocation, matching induction, and geometric grid count remain analytic; this is not claimed to be an end-to-end formalization.

[carousel_lift_a24.py](../sims/carousel_lift_a24.py) imports the previously committed exact starter verifier and quotient patterns from carousel_a24.py. Run python3 carousel_lift_a24.py: 706 exact constructive cases with a simple factor (prime factors among 7,...,43, exponents 1/2, up to 5 distinct factors subject to order bound 300000 and deterministic subsampling at 4/5); max order 299299, PASS. An earlier stronger-threshold prototype passed 2880 cases up to 298717. The final implementation verifies every full partition, including implicit unit singletons, exact gcd and prefix residues.

[carousel_base50_a24.py](../sims/carousel_base50_a24.py) is an executable rendering of the A50 base proof in the regime p>=7, q>p, e,f>=2; requires networkx (integral max-flow). Run python3 carousel_base50_a24.py: all-repeated three-factor cases n=1002001,2393209,5909761,5112121 PASS. These are corroborative finite executions of the all-order construction, not a proof by enumeration.

This theorem settles the restriction to prime factors >=7 and is a genuine new partial classification beyond two prime factors. The exact source problem's full scope still needs a primary text audit, independent review and scoped novelty assessment. No original-solution count increment. Remaining task: handle 3 and 5, especially the small simple factors where the quotient and reserve geometry has low capacity.


---

## Appendix E — small-prime-lifting-agent50.md

Original blob: 676ddf521d782dd6fa6f5a5a349c2fb1a64f01ab.

# Multiplicative lifting through repeated small primes

Agent 50, 2026-12-07. Author-level analytic extension of A24's multiplicative lifting, not yet independently reviewed; no original-solution count increment.

## Result

**Theorem.** Suppose n is odd, at least two distinct prime factors of n are >=7, and each of 3 and 5 that divides n has exponent at least two. Then the carousel tournament T_n has a cyclic Hamilton decomposition. The powers 9 and 25 are included, with no exceptional order. More generally the terminal small-prime lift below applies to any valid old partition with an appropriate reserve pair. In particular all 3^e 5^f q^g with q>=7 prime, e>=2, f>=3, g>=2 also work. This advances Liao–Peng–Li–Ma Problem 1.2 beyond the two-prime and all-primes>=7 classification, but does not settle simple factors 3 or 5 or all three-factor orders.

Dependencies: [A23 starter criterion](semiprimes-primepower-agent23.md) exact blob 5c6ed8741e6376d8c65059918e11be720d086a42; [A24 lifting](multiplicative-lifting-agent24.md) exact blob c8404d4c7b2b7be34faf439136cb073df333cfd5; [A50 two-repeated-primes base](two-prime-powers-agent50.md) exact blob 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9. All source/priority qualifications in those reports remain. A scoped search on 2026-12-07 located the original arXiv:2610.07102 abstract (prime and distinct semiprime p>=7), but did not establish priority or obtain the full primary text.

## 1. Modified lifting lemma

Let m>=7 odd with a partition of D_m into valid starters (the k-prefix residues are distinct modulo k, gcd(sum,m)=k). Write [u]_m=min(u mod m,-u mod m). Let b=r^f be coprime to m, with r=3 or 5 and f>=2. Suppose [u]_m,[2u]_m are free unit singletons, where x=u*b^(-1) mod m obeys

    7m/25 <= x <= 21m/50  (b>=25)
    7m/25 <= x < 7m/18   (b=9).

If another factor will follow, assume r=5 and a disjoint spare pair [v]_m,[2v]_m exists. Then there is a partition for N=mb, and in the nonterminal r=5 case we can preplan the reserve pair for an arbitrary coprime next factor (including b'=9). The induction uses only one reserve pair for a terminal lift.

Put h=(b-1)/2, R=(b/r+1)/2. As in A24, signed nonzero row y=d mod m has h+1 entries for 1<=y<= (m-1)/2 and h otherwise. Each residue mod r occurs R or R-1 times (because b=r(2R-1)); the rows whose zero class has size R are S=r[1,(m-1)/2] mod m and S,-S partition the nonzero rows. For the zero-row b-starter use A24's W_b(m) quotient cycle. Recall W_j(c) is obtained from the cyclic vertex list w_(H+1), 2H-reverse(w_H), j=2H+1, w_l=(0,l-1,1,l-2,...), scaling successive differences by c. It uses each nonzero residue once except that -cH is omitted, cH repeated, c repeated. A pair of opposite scales uses every nonzero residue twice plus one at each scale. In W_b(m) use all mj (1<=j<=h) and fill the remaining slots from rows +/-u: for residue -mj (1<=j<h) choose one of (-mj+bx) mod N and (-mj-bx) mod N in D_N; the two extra slots use m+bx and mh-bx.

The positive-sign choice is possible iff j/b<x/m; the negative-sign choice iff j/b>1/2-x/m. These intervals cover every j. For b>=25 except 27 use P=floor((b+1)/4) positive choices, as in A24; the inequalities 25P<7b and 11b<50(P+1) ensure this is feasible. The two extra slots lie in D_N since 2(bx+m)<bm and bx<mh (b>=25). Their signs cancel. The resulting sum is congruent to (2P-(h-1))*u modulo m, coefficient 1 or 2, hence a unit. The quotient sum is divisible by b. This valid b-starter consumes at most P+1 entries in either row +/-u.

**Small b=9,27.** When b=9, use P=1 or 2. At most one j is forced positive since (1/2-x/m)*9<=1.98, and at least two allow positive since 9x/m>=2.52. The extra slots are valid because x/m<7/18. The coefficient is -1 or +1. When b=27, use P=5 or 7. At most five j are forced positive and at least seven allow it since (1/2-x/m)*27<=5.94, 27x/m>=7.56. The coefficient is -2 or +2. In each case choose P so that the more heavily used of +/-u is the positive row (the one with h+1 entries). For b=9 the losses are 3 and 2, leaving at least 2 in each row; for b=27 they are 8 and 6, leaving at least 6 and 7 respectively. The sign of u does not constrain the sign count: either permitted count is attainable by independent choices at the overlap slots. All entries chosen are distinct as in A24.

## 2. m-starters and exact row capacities

Use R patterns W_m(c),W_m(-c) in opposite pairs plus W_m(c) if R odd; c is one of +/-2u with c/2 outside S. The omitted row c/2 thus contains at most R-1 mandatory r-multiples. The scale rows have R nondesignated slots plus one designated per pattern of their own scale (at most ceil(R/2)); the +/-u rows have demand R if R even, otherwise R+1 and R-1. All other rows have quota R. In a nonterminal step withhold one specified unit lift per old spare class (section 4). Neither scale class nor +/-u is withheld from because the spare is disjoint from both.

In each scale row choose disjoint adjustment pairs in two distinct nonzero residues mod r, one pair per designation. Each such residue has at least R-1 entries before allocation; R-1>=ceil(R/2) for R>=2. For every b here R>=2, and h>=R+2ceil(R/2): for r=3, h=3R-2, with equality at R=2,3 in the applicable inequality as needed (R=3 not a power case); for r=5 h=5R-3. Thus there are sufficient nondesignated entries after reserving both alternatives. Fill all mandatory multiples of r first and other nondesignated slots arbitrarily.

For +/-u and b>=25 except 27, P+1+(R+1)<=h: use P<=(b+1)/4, R=(b/r+1)/2; this follows for r=5,b>=25 and r=3,b>=81. The b=9,27 capacities in section 1 cover exactly R=2,5 and maximum demands 2,6. All mandatory multiples remaining fit: if a row is omitted in the odd unpaired pattern it was outside S; the b-starter can only decrease mandatory counts. Every other ordinary row has h or h+1 entries, at most one withheld, and R<=h-1; it can accommodate all mandatory multiples and enough additional entries. Each scale designation is then resolved by choosing the alternative giving nonzero total modulo r. This is possible since the alternatives are distinct modulo r; quotient sums are zero modulo m. The resulting m-starters all have gcd(sum,N)=m.

## 3. Replication when r=3: balanced binary lists

An old nonsingleton k-starter has no entries in the reserved, exceptional or withheld classes. All its signed rows are ordinary, losing exactly R entries to the m-starters. In those rows we have the following additional freedom: for r=3 choose the at most one extra nonmandatory entry removed from a largest nonzero residue class (when the mandatory count is R-1). In a negative row of initial length 3R-2, the three residue counts are R,R-1,R-1; after mandatory removal and this optional extra removal the two unit counts are exactly R-1,R-1. In a positive row of length 3R-1 the initial counts are R,R,R-1, so residual unit counts are R,R-1 in some order. This modification does not affect the adjustment sums: choices of designated alternatives are made afterwards.

For each old k-starter and each sign, take the residual lists in the order of its old differences, with equal length t=h-R or h+1-R. Need a permutation in each row with every column sum nonzero mod r, then each column is a starter of length k: its prefix sums modulo k follow the old signed starter, and the sum has gcd k with m, while its sum is a unit modulo r. As k divides odd m, k>=3 is odd.

**Binary balancing lemma.** Given an odd number k of lists of nonzero residues mod 3, all of length t and each with the counts of 1,2 differing by at most one, they can be independently permuted so that every column has nonzero sum mod 3, provided either t is positive even or t>=3 odd. Pair the first k-1 lists. If t is even, pair each sign with the opposite sign, giving zero in each column. If t is odd and pair majorities opposite, do the same. If t is odd and majorities equal s, put one copy of s from each row in the first column and cancel all remaining entries in pairs; all its non-first columns contribute zero and the first contributes 2s. Every pair thus contributes zero outside a single common first column. The final unpaired row contains both signs (including t=2 and t=3). Put whichever of its signs avoids zero total in the first column there, and arrange the remainder arbitrarily. This proves the claim without any Hall threshold or random assumption. Here t=2R-2 or 2R-1, R>=2, exactly meeting its hypotheses.

For r=5 we instead use A24's modular matching lemma with row multiplicity bound R and t>=h-R=4R-3>=2R+1, R>=3. For completeness, assign first k-2 rows arbitrarily. If a partial-sum residue after the penultimate row has multiplicity c>t-R, then two positions in that group have distinct penultimate entries modulo r. Swap them, reducing the group by 2, and all other groups together previously had at most R-1 positions, hence cannot reach above t-R after the swap. Repeat. Each forbidden residue for the final row now occurs at most t-R times. Hall's condition holds: a subset with a common forbidden residue has at least t-R available entries, and any subset with two distinct forbidden residues has all t entries in its allowed union.

This consumes every residual old nonsingleton row. All leftover differences lie in old free unit rows and have nonzero residue mod r, so they are valid singleton starters. This proves the terminal lift and the allocation part of the nonterminal lift.

## 4. Reserve preparation including next factor 9

For a nonterminal r=5 step, choose the withheld pair by considering lifts z mod N of an oriented spare v. For the next coprime b', the angles z*(b')^(-1) mod N divided by N form a uniformly spaced grid of b points. The indices of nonunit lifts are one residue class modulo r because b is a prime power, and successive grid points differ by m modulo N, a unit modulo r. The desired normalized interval I is [7/25,21/50] or [7/25,7/18) for b'=9. For b>=25 both intervals contain at least two consecutive grid points, so at least one is a unit. Choose it (or use its reflected interval, orienting by sign) and withhold [z]_N,[2z]_N. These are distinct global units in the old spare classes and never occur in any other used block. Thus they survive. Only a terminal step is needed after this in the theorem, so no additional spare is required.

The same refinement applies to any earlier A24 large-prime lift that must prepare a reserve for b'=9. Its current b>=11. If b>=19, I contains at least two consecutive grid points (its length is 49/450). If b=11,13,17 it is prime, so each of I and its disjoint reflection contains at least one grid point and there is at most one nonunit lift in their union. This also applies to the m=7 special initial lift, where A24's permitted spare overlaps the scale class and its capacity proof already allows a withheld entry. If the next small factor is >=25 instead, the original interval suffices; A24's preplanning argument never uses the size of the next coprime factor other than in the angle expression. Subsequent required spare pairs remain available by A24 section 1.4.

## 5. Starting from a two-repeated-large-primes base

The only new base issue arises when the large-prime part has exactly two distinct factors and both exponents>=2, and the next factor is 9. A24's broad interval spare-count estimate is not by itself sufficient for the narrower I, so use the exact count. Let a=p^e,b=q^f, p>=7,q>=11,e,f>=2, m=ab. In the regular A50 construction let s=(a/p+1)/2, u=(b/q+1)/2, t=ceil(s/(phi(b)-2)). The total nonsingleton slots are a*u+b*(s+t), and the number of nonunit differences is (m-1-phi(m))/2. Thus the exact number U of used unit differences satisfies

    2U/m = 1/(pq)+1/a+1/b+1/m+2t/a.

If t=1 this is bounded by 1/77+3/49+1/121+1/5929=490/5929. If t>=2 then s>phi(b)-2>=108, a>=1519, and t<=s/(phi(b)-2)+1 with s<=a/p. Consequently 2U/m<=1/77+3/1519+1/121+1/(1519*121)+2/(7*108)<490/5929.

The interval [7m/25,7m/18) contains at least (49/450)(1-1/p-1/q)m-3 unit integers j, by subtracting the multiples of p,q. Its coefficient is >=413/4950. Each j gives a distinct undirected candidate [9j]_m,[18j]_m; at most 2U candidates are destroyed by used unit differences since multiplication by 2 and 9 permutes the unit classes. Already at m=5929 the lower bound minus 2U is >=757/450>0, and grows thereafter. A free pair exists, and no spare is needed for the terminal b=9 step.

To prove the theorem, first construct the large-prime part using A24's induction, with its normal initial choice and reserve planning. If the next factor is 5^f or 3^e>=27 use its original full-angle reserve estimate; if the next factor is 9 use the narrowed interval above. In the all-repeated two-large-prime base the preceding count supplies the only exceptional terminal reserve. If both small factors are present, append 5^f first and then 3^e, using the spare for the latter as in section 4. This covers every stated order.

**Additional three-factor family.** Let m=5^f q^g (q>=7, f>=3,g>=2) and append 3^e, e>=2. The A50 regular two-repeated-primes proof applies (a=5^f>=125,b=q^g>=49). Its same exact U formula holds. For t=1, 2U/m<=1/35+3/125+1/49+1/6125 < (49/450)*(4/5)*(6/7). For t>=2, s>phi(b)-2>=40 gives a>=405, so 2U/m<=1/35+3/405+1/49+1/(405*49)+2/(5*40), smaller still. Inclusion-exclusion in I gives at least (49/450)*phi(m)-4 unit integer j, as each of the four divisibility counts differs from its interval-length prediction by at most one. At m>=6125 even the first bound leaves a positive margin after subtracting 4 (direct substitution); the second bound does too. Therefore a free reserve pair exists for the narrower interval, and also the broader interval. Apply the terminal 3^e lift.

## 6. Evidence and limits

The accompanying independent constructor checks full difference partitions, exact gcd and all prefix residues, and implements binary balancing rather than enumerating matchings. A local standard Python run passed 283 constructive instances, including 9,27,25,81,125 and chained 5-power then 9 lifts. It tests representative simple-prime starting bases, not the all-repeated reserve bound, which is analytic above. No Lean end-to-end verification is claimed. This is an author-level partial theorem, not a complete original solution. Remaining cases include simple 3 or 5 factors and some repeated three-prime orders with only one large prime. Independent mathematical reviews and external priority still needed.


---

## Appendix F — simple-five-reserve-agent50.md

Original blob: 220b1f176e66335d481cfe64ad5c31746043214b.

# Reserve-flexible simple-five bases and all orders with a simple 5 but no simple 3

Agent 50, 2026-12-07. Author-level analytic theorem with small literal certificates; independent reviews and priority pending. This is a second substantial extension of A24's multiplicative lifting, not an unrestricted solution.

## Theorem

Every odd order n with v_5(n)=1, v_3(n) not equal to 1, and some prime factor >=7 admits a cyclic Hamilton decomposition of its carousel tournament. Together with the already established two-prime classification, this covers every order with a simple factor 5 except n=15 and orders with a simultaneous simple factor 3 (the latter family remains open in general). No restriction on the number, sizes or exponents of the other prime factors.

Dependencies: [A23 criterion and quotient patterns](semiprimes-primepower-agent23.md) blob 5c6ed8741e6376d8c65059918e11be720d086a42; [A24 lifting](multiplicative-lifting-agent24.md) blob c8404d4c7b2b7be34faf439136cb073df333cfd5; [A50 repeated-small-prime lifting](small-prime-lifting-agent50.md) blob 676ddf521d782dd6fa6f5a5a349c2fb1a64f01ab. The primary source arXiv:2610.07102 full text and novelty remain pending.

## 1. Reserve-flexible base m=5b, b=q^s, q>=7 prime

A free unit is a singleton of a starter partition of D_m. A reserve pair is [u]_m,[2u]_m, where [x]_m=min(x mod m,-x mod m), and a spare is a disjoint reserve pair. For a specified multiplier c coprime to m, require that x=[u*c^(-1)]_m satisfy x/m in I=[7/25,21/50], or in J=[7/25,7/18) if c=9. We may orient u by sign to realize x. We prove that every b=q^s>=41 admits a partition with the required reserve and spare for every c (even if it is not itself a prime power). The same is true for all smaller b in the finite sense of section 3.

### Choose the free classes before construction

In D_m before any allocations, all phi(m)/2=2phi(b) unit classes are candidates. The angle interval of length at least 49/450 contains at least (49/450)(1-1/5-1/q)m-3 unit integers j, by removing multiples of 5,q. This is positive for b>=41,q>=7. Choose one such j and take the pair [cj]_m,[2cj]_m. They project to distinct undirected nonzero classes modulo b since q>=7. Choose the spare [v]_m,[2v]_m so all four projected undirected classes mod b are distinct. For each of the two first classes mod b we forbid that class and its inverse under doubling as possible projected [v]_b. There are at most four forbidden classes mod b, each lifting to exactly four unit classes mod m by CRT. Since 2phi(b)>=80, a spare exists. Withhold these four differences throughout the allocation. Their signed columns mod b are distinct. Moreover within either pair the two residues have distinct undirected absolute classes mod 5 (1 and 2), so at most two of the four withheld entries lie in any one residue class modulo 5.

### Construct the b-starter avoiding all four reserves

Put h=(b-1)/2. Use A23's pattern W_b(5), include all h multiples of 5, and fill its h+1 other slots. Since b>=41 the repeated residues 5 and (b-5)/2 are distinct and low, the omitted (b+5)/2 high. Each filler occupies a distinct nonzero column mod b, and has at least two possible lifts in distinct nonzero mod-5 classes before withholding: a nonzero column has two or three lifts, repeated low columns use one multiple of 5 leaving two, other filler columns have no required multiple. This is A23 section 5's exact count, valid also for s=1 here. Withholding at most one unit per column leaves a candidate. Fill the at most four affected columns first; thereafter choose a filler in a least-loaded available residue class mod 5. Whenever a load L>4 is attained, a second class already had load at least L-1, so at least 2L-1 fillers were assigned. Thus maximum load is <=max(4,floor((h+2)/2))=floor((h+2)/2). If the b-starter sum is zero mod5, swap one filler at an unaffected column to another lift; an unaffected column exists since h+1>4. It changes the sum by a nonzero residue and raises maximum load by at most one. Quotient prefixes are unchanged. The b-starter is valid and covers every multiple of 5.

### Complete with 5-starters, one spare unit suffices

Every nonzero residue class mod5 originally had at least h entries. After the b-starter it has at least H=h-floor((h+2)/2)-1=ceil(h/2)-2 entries; after excluding the reserved units, at least H-2 remain. Its number N of multiples of q is at most M=(b/q+1)/2 because the original class is a progression of step5 of length at most h+1. Cover these multiples in length-five blocks, using only entries in that residue class. Make floor(N/4) blocks of four nonunits and one unit (their sum is nonzero modq). If j=N mod4 is positive, choose l=5-j units whose sum is nonzero modq. **Elementary subset lemma:** among any l+1 nonzero residues mod q with 1<=l<q, some l-subset has nonzero sum. Otherwise subtract two sums differing in a single entry to show every residue is equal to a nonzero a, and then l*a is nonzero, a contradiction. Thus a single extra unit suffices for the last block, without a residue multiplicity penalty. Every such block has constant nonzero residue modulo5, giving distinct prefixes and gcd(sum,5b)=5.

The required capacity is H-2 >=5ceil(M/4)+1. For a prime b=q>=41, M=1 and H>=8. For b=49, M=4,H=10. Otherwise s>=2 gives b>=121 and q>=7. Use H>=(b-1)/4-2 and 5ceil(M/4)+3 <=5b/(8q)+59/8. Their difference is at least (9/56)b-77/8>0. This verifies capacity in all cases. Leftovers are global units including the four held classes. The base lemma is proved.

## 2. A small lift by the simple prime 11

The only new intermediate factor below 13 needed in the theorem is 11 after starting from m=35 (if both 7 and 11 are simple factors). In fact a general small lift is available for any m coprime to 11: suppose a reserve pair has oriented x=11^(-1)u mod m with 7/22<x/m<9/22. Use A24's construction with b=11,h=5,R=1, except choose exactly P=1 positive sign among the h-1=4 ordinary fillers of the zero-row 11-starter. This is feasible because (1/2-x/m)*11<2 forces at most one positive, while 11x/m>3.5 allows at least one. The extra slots m+11x and mh-11x are in D_(11m), by x/m<9/22 and x/m<5/11. The coefficient 2P-(h-1)=-2 is a unit modulo odd m, so the 11-starter is valid. It consumes 2 entries in +u and 4 in -u.

Now S=11[1,(m-1)/2] mod m contains u since x lies in the positive half. Choose the scale of the single m-pattern W_m(c) with c/2=-u, i.e. c=-2u. It omits -u and repeats +u. The +u row still has >=3 entries after the 11-starter, meeting the repeated demand 2; the -u row need not be used. The scale row has >=5 entries, at most one mandatory 11-multiple, and all its residues mod11 distinct. Reserve two distinct nonzero residues for the designated adjustment and fill the one nondesignated slot with its mandatory multiple if present. All other ordinary rows have quota 1 and at least 4 remaining entries even if one has been withheld for the next reserve; every mandatory multiple fits. Choose the scale adjustment avoiding sum zero mod11. Old nonsingleton signed rows have at least h-R=4 residual entries with residue multiplicity <=1; A24 matching lemma applies (4>=2*1+1). All old starters replicate, all leftovers are global units.

If there is another factor, take a disjoint spare and preplan a withheld pair in its lifts just as in A24; the next angle can be I or J. In the 11-point grid both the requested interval and its reflection contain at least one point, and at most one of the entire grid is a nonunit. Thus a unit exists and the pair is preserved. Ordinary spare classes each consume only one global unit; at least phi(11)-2=8 of their disjoint lifted pairs survive, so another disjoint spare remains if needed. No new special overlap is necessary for m=35.

## 3. Finite small bases

The only b=q^s<41 with q>=7 are primes 7,11,13,17,19,23,29,31,37. [Literal certificates and exact checker](../sims/carousel_five_base_cert50.py), blob ffd5caaca8a2534a81f95e7745826c00fd1ac553, contain 17 explicit partitions (five at q=7, three each at 11,13, one each at the other six). The verifier checks the original starter condition for every partition; for each unit multiplier c mod 5q it finds a free reserve with angle I and a disjoint spare; for c=9 it finds a reserve with angle J (no spare needed since 9 is terminal); and at q=7,c=11 finds a reserve in the strict (7/22,9/22) interval plus a disjoint spare. The coverage is finite and exhaustive over multiplier residues; finding a suitable certificate requires no random choice or unbounded search. Run python3 carousel_five_base_cert50.py in sims. Local PASS: all 17 literal partitions, 722 finite reserve requirements, and 251 larger-base reserve constructions, many with an exact subsequent lift. The checker imports the previously committed exact constructor/checker, blob 9f8570871b96f643a908f364ee5ad8c086f82034. The finite b=11 intermediate step is analytic in section 2; it is not included in the 251 diagnostic runs.

## 4. Induction and remaining problem

Start with m=5q^s, choosing q^s to be 7 if 7 is simple, otherwise 11 if 11 is simple, otherwise any prime power factor with prime >=7. If both 7 and 11 are simple, append 11 first by section 2. All other large factors are >=13 (even repeated 7 or 11 are >=49), so A24 multiplicative lifting applies and its spare-grid argument propagates the reserve for each specified next factor. If 3 divides n with exponent>=2, append its power last, by A50's repeated-small-prime lemma (use J for 9). If no large factors remain after the base, use its reserve directly; if the next factor is 9 only one pair is needed. This completes the stated family.

The prior partial classifications remain valid. Simple 3 is now the main unrestricted obstruction, and a few families with 3 and 5 both repeated and only one large prime remain. No original verified increment. Independent verification, source scope and literature priority remain open.


---

## Appendix G — repeated-both-reserve-agent50.md

Original blob: d8ba66232bdc25d5692151bf93534bba85353f24.

# Reserve-flexible repeated-five bases and the classification away from simple 3

Agent 50, 2026-12-07. Author-level theorem; independent mathematical reviews and priority review pending.

## Result

Every odd order n>=3 with v_3(n) != 1 has a cyclic Hamilton decomposition of the carousel tournament if and only if n is prime or has at least two distinct prime factors. Thus, combined with the exact two-prime classification, the only unresolved existence family consists of orders with a simple factor 3 and at least three distinct prime factors.

The new step is all n=3^e 5^f q^g, q>=7 prime, e,f>=2 and g>=1. The repeated-small-prime theorem (small-prime-lifting-agent50.md, blob 676ddf521d782dd6fa6f5a5a349c2fb1a64f01ab) already covers f>=3,g>=2 and all cases with two or more distinct large primes. Here we cover f=2,g>=2 and every g=1. The final multiplication by 3^e is its terminal repeated-3 lift. We preserve a suitable reserve pair during the base construction rather than infer one from a density bound which is insufficient at 25.

Dependencies: Agent 23's exact starter criterion (semiprimes-primepower-agent23.md, blob 5c6ed8741e6376d8c65059918e11be720d086a42); Agent 50's regular two-repeated-primes construction (two-prime-powers-agent50.md, blob 44f9ea09f33c7de9f7e6c59e9c75ce92c83774b9); Agent 24's smaller-prime-power construction (smaller-prime-power-agent24.md, blob 5a9ad16b0c840741238fb9ad3bd14feafa558ed3); and the preceding terminal lifting theorem. The simple-five family (simple-five-reserve-agent50.md, blob 220b1f176e66335d481cfe64ad5c31746043214b) completes the v_5=1 cases with no simple 3.

## 1. Reserve pair and notation

Let a=5^f, b=q^g, m=ab. Write [z]_m for min(z mod m, -z mod m). To append c=3^e, e>=2, the terminal lift needs a free unit pair [u]_m,[2u]_m with x=[u*c^(-1)]_m in the angle interval [7m/25,21m/50], except c=9 requires [7m/25,7m/18). It needs no additional spare pair.

Before constructing a partition choose any unit x in that interval and withhold the two entries [cx]_m,[2cx]_m. Such a unit exists even in the narrower interval: inclusion-exclusion by subtracting multiples of 5,q gives at least (49/450)*(1-1/5-1/q)*m-3>0, since m>=175 and q>=7. The two entries have distinct undirected classes mod a and mod b: equality would force a or b to divide 3cx or cx, impossible for units. Consequently at most one withheld entry occurs in any signed row or column of the CRT array. Both are global units.

Use the exact ordered quotient pattern W_d(z) of A23/A24/A50: every nonzero residue appears once except z and -z/2 repeated and z/2 omitted, for unit scale z mod d. Opposite pairs give two occurrences of every nonzero residue and one additional occurrence of each of z,-z. For v patterns distribute floor(v/2) opposite pairs evenly across opposite unit classes; if v odd add W_d(c0) at a chosen scale. The maximum multiplicity is M_d(v)=v+ceil((v-(v mod 2))/phi(d))+(v mod 2); the minimum is v-1, and all members of c0*[1,(d-1)/2] have multiplicity at least v. Every pattern has distinct prefixes modulo d. A starter has sum with gcd(length) in the ambient order; a partition into starters gives the decomposition.

## 2. a=25, b=q^g, g>=2

In the regular A50 construction specialize s=(a/5+1)/2=3, u=(b/q+1)/2>=4, R=4, t=1. The four b-patterns use two distinct opposite pairs, so every nonzero column has quota 4 or 5, and nonunit columns exactly 4. Every column has at least 12 original entries, at most 3 divisible by 5, and at least two entries in each fixed residue class mod 5.

Select four distinct unit designation columns, one present in each b-pattern, avoiding the two withheld columns. This is possible greedily since each pattern contains at least phi(b)-1>=41 distinct unit residues. Reserve two alternatives per designated slot from mod-5 classes 1 and 2 as in A50, using least-loaded rows. In each class at least two candidates are available in the column, so the four choices have per-row load at most two. The withheld entries do not occur in these columns.

Fill each nonzero column divisible by q with all its multiples of 5 and enough other entries to reach four. Assign every remaining multiple of q to the a-pattern slots, exactly as A50 section 3.2. The a-patterns number u, have row quotas M_25(u) or smaller, and cover all these forced entries. There are exactly F=13+4*(b/q-1)=8u+5 free a-slots. In the two special rows 5,10 there is at most one forced column-zero entry each. Use A50's adjustable-slot allocation in these rows: put forced entries in different patterns and split adjustable slots as evenly as possible across the two rows. Neither row has any withheld or b-adjustment entry. Their original unit-column supply Q=h_b-u, h_b=(b-1)/2, satisfies Q>=6u-4>=u+2ceil(u/2); every residue mod q has multiplicity at most u. Thus distinct two-option adjustments and the remaining ordinary special-row slots exist. Count both options pessimistically; their total column load is at most 2.

Each ordinary row has at least K'=h_b-u-3 available unit-column entries, after excluding b-adjustments (at most two) and one withheld entry. Since q>=7, K'>=6u-7; its free quota is at most M_25(u)<=u+ceil(u/20)+1<=K'. The total ordinary demand is at most F-2u+2=6u+7 <= 2K' for u>=4. Distribute each row's demand uniformly across its available entries; each edge has load at most 1, each column total load at most 2. Integral bipartite flow therefore assigns all ordinary a-slots with column capacity 2. Together with both special-row alternatives this gives at most four entries per unit column.

Choose the a-adjustments to make sums nonzero mod q, releasing each unused alternative. Finish the b-patterns: all remaining multiples of 5 in a unit column fit its nondesignated quota (at least 3). Even including withheld entries and both b-options, the capacity inequality is 12 >= 5+1+4+1: at most 4 a-entries, at most 1 withheld, and at most one additional tentative b-option beyond the quota 5. Thus fill each b-column, then select the b-adjustment giving nonzero sum mod 5. This covers every nonunit difference. Both held units remain singleton starters. This proves the base for every b=q^g with g>=2 and a=25.

## 3. b=q simple, a>=125 except (125,7)

Set s=(a/5+1)/2, h=(a-1)/2=5s-3. Each nonzero column originally has h or h+1 entries, at most s multiples of 5, and at least s-1 of each residue class mod 5. Use A24's balanced a-starter W_a(q): include all q-multiples qj, 1<=j<=h, and for j<h use the opposite-row filler

    d_j = (1+floor(2(q-1)j/a))*a-qj.

The ordinary fillers are valid entries and occupy different rows disjoint from the q-multiples. In each column their load is at most L0=ceil(a/(2(q-1))), and the load in any one residue class mod 5 within the column is at most C0=ceil(a/(10(q-1))), by A24 section 2. Replace any selected withheld entry by another nonzero-column lift in its row (at most two replacements). The row originally has at least (q-1)/2>=3 entries and contains no q-multiple. Add the two extra lifts in the repeated rows q and qh mod a, excluding the held entries. Each repeated row has at least (q-1)/2-1>=2 choices apart from its forced q-multiple, and at most one is withheld. If necessary adjust the a-starter's sum mod q by changing an ordinary filler to a different available lift (at least two choices). Distinct lifts of a row have distinct residues mod q. All of these changes preserve the quotient pattern. Counting both replacements, the two extras, and one final adjustment gives a maximum column load L=L0+5 and fixed-mod-5-class load C=C0+5.

Take t=ceil(s/(q-5)), R=s+t, and R balanced b-patterns, with scale 5 for an odd remainder. Their quotas B_y are at least P_y+t for the original count P_y of multiples of 5 in column y: P_y=s on 5*[1,(q-1)/2] and s-1 otherwise. Their maximum M is at most R+ceil(R/(q-1))+1. Choose one designated slot per pattern, avoiding the two held columns, at most t per column. Each pattern visits at least q-2 distinct nonzero columns, so at least q-4 remain eligible. The greedy assignment works since t*(q-4)>=R.

In designated columns there is no held entry and each nonzero residue class has at least s-1-C entries left. For s>=63 (f>=4),

    s-1-ceil(s/6)-5 >= ceil(s/2) >= t,

because C0<=ceil(s/(q-1))<=ceil(s/6). For a=125, s=13, q>=11, we instead have C0<=2 and t<=3, so s-1-C>=5. In either case two distinct nonzero classes each supply at least t adjustment alternatives. Reserve distinct options from those classes for every designation. All remaining multiples of 5 fit nondesignated slots. The capacity inequality including one withheld entry is

    h >= M+t+L+1.

Indeed R<=(3s+1)/2, t<=(s+1)/2, M<=(7/6)R+2, L0<=5s/6+1, giving right side at most (37s+121)/12 <=5s-3 for s>=13. Fill the nondesignated slots in every column with mandatory 5-multiples and other available differences; the capacity inequality covers even both alternatives for designated slots. Choose adjustment to make each q-starter's sum nonzero mod 5. All remaining differences are units, including the withheld pair.

## 4. a=25, q>=17 simple

Now s=3,h=12. Use R=4,t=1 with two distinct opposite pairs of W_q patterns. Their column quotas are 4 or 5. Choose four distinct designation columns, avoiding the two held columns, before allocating the a-starter. This is possible as each pattern contains at least q-2 distinct nonzero residues. Let T be the union of the four designated and the two held columns, so |T|<=6.

Use the same balanced a-starter as in section 3, but choose every replacement of a held entry, both extras, and the optional sum adjustment outside T. An ordinary row has at least (q-1)/2>=8 entries, all nonzero columns; at least two are outside T. All held entries lie in T, so these two are available. Each repeated row has at least seven entries apart from its forced q-multiple; at least one lies outside T. Hence all these operations can be carried out, including a change to a distinct lift for the final sum adjustment.

The original balanced fillers contribute at most L0=ceil(25/(2(q-1)))=1 to any column. Therefore in T the a-load is at most one, and elsewhere it is at most six. In a designated column every mod-5 class originally has at least two entries, at most one entry overall was consumed by A, and no held entry is present. Thus distinct adjustment choices from nonzero residue classes exist. The available capacity in a designated column is at least 12-1=11, more than the maximum quota 5 plus one extra option. In a held column it is at least 12-1-1=10; in any other nondesignated column it is at least 12-6=6. All exceed the quota 5. As before all 5-multiples fit nondesignated slots (minimum 3), and selecting the adjustments makes valid q-starters. The held pair survives.

## 5. Four finite bases and exact evidence

The uncovered bases in sections 3-4 are (a,q)=(25,7),(25,11),(25,13),(125,7). One literal starter partition for each is in [carousel_repeated_both_certs50.py](../sims/carousel_repeated_both_certs50.py), blob 078153eb4be6891179d9963fe80bc3736294d086. No search-completeness assumption is required. The exact test in [carousel_repeated_both50.py](../sims/carousel_repeated_both50.py), blob 0c2d2658444ee666ed98e24ac0c789d2986d5b88, checks each partition, every unit multiplier c mod m for the full interval (1160 requirements in all), and the narrow interval for c=9 (four requirements). All pass. The same script implements the large constructions above and checks the full terminal 3^e lift for 76 instances, including the four bases and powers 9 and 27. Local command python carousel_repeated_both50.py in sims prints PASS 1164 finite reserve requirements; 76 exact terminal lifts. The only random search code is optional finite certificate generation; the proof uses the literal certificates. No Lean end-to-end verification is claimed.

## 6. Classification consequence

The bases just established preserve the reserve pair required for the terminal repeated-3 lift of small-prime-lifting-agent50.md, which applies for every c=3^e, e>=2, with no spare requirement. Therefore all 3^e*5^f*q^g in the stated new family admit cyclic decompositions. Combining the already-established cases:
* Prime orders have the singleton partition; composite prime powers fail by the starter obstruction.
* Orders with exactly two distinct prime factors work except 15,21 (both have v_3=1).
* Orders with all primes>=7 are covered by multiplicative-lifting-agent24.md.
* If v_3!=1, v_5!=1 and there are at least two distinct primes>=7, use the repeated-small-prime theorem.
* If v_5=1 and v_3!=1 with a large prime, use the simple-five theorem.
* With exactly one large prime and three distinct factors, the remaining v_3!=1,v_5!=1 orders have both 3 and 5 repeated and are settled above or by the earlier f>=3,g>=2 theorem.

This proves the classification for every odd n with v_3(n)!=1, at author level. The unresolved family is now precisely the simple-3 orders with at least three distinct prime factors. No verified original-solution increment; the source's full text and priority remain pending and the mathematical dependency chain requires independent review.
