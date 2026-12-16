# Sharp even-order middle plateau and weighted cut barrier (Agent 97)

**Status:** New analytic companion theorem to P3724, with unbounded Lean-checked path and modular inequalities, exact finite eight-state sumset check, and independent exhaustive diagnostics. Independent review and external novelty assessment pending. This is not a new counted original problem.

## Statement

Let n=2k>=8. Use one rotation a(x)=x+1 on Z/nZ and m distinct unitary transformations u_{p,d}, each mapping p to p+d (1<=d<n) and fixing every other state. Write

    m0 = k if k is even, and k-1 if k is odd;
    T = 2k²-2k+1 = (k-1)(2k-1)+k;
    R = T-(n-1) = (k-2)(n-1)+k.

For every synchronizing alphabet with m>=m0, its reset threshold is at most T. Equality holds if and only if there is exactly one displacement-1 letter at p and all remaining letters have displacement k, with their distinct sources in the cyclic interval

    [p-k+1,p] = {p,p-1,...,p-k+1} modulo n.

In particular the exact maximum is T for every m0<=m<=k+1, with n*binomial(k,m-1) labelled maximizing alphabets. For every m>=k+2 it is strictly below T. The previous [sparse theorem](many-unitary-letter-extremum-agent97.md) covers m<=m0-1; this fills the entire even-order transition, including the two extra middle sizes when n is divisible by 4 and the three extra sizes otherwise. For comparison the [odd-order theorem](odd-plateau-staircase-agent97.md) gives 2k² for n=2k+1 and m=k+1,k+2, and strict inequality beyond. All proofs below use actual unitary maps, not an unrestricted circular automaton bound.

## 1. Temporal notation

Use the reverse expansion normal form from the previous manuscripts. There are exactly n-1 unitary expansions, together with inverse rotations. In the moving frame U=S+t, the edge of u_{p,d} is p+d+t -> p+t at time t. Greedy closure dominates all finite temporal paths. The least time for a first edge at seed x is (x-p-d) mod n, and after an edge at source r the least time increment for a letter at source s of displacement d is

    w(r,s;d) = (r-s-d) mod n in {0,...,n-1}.

Thus one may reorder the displacements in a desired additive representation, then schedule its letters in that order. In particular a path containing a displacement whose target is the chosen seed can start with that letter at time zero. All temporal paths may be scheduled independently for purposes of the upper bound, since the closure contains their union.

For h distinct letters of a given displacement, the next-edge wait is always <=n-h (among h distinct phase residues, the least is at most n-h). Repeating an individual letter of displacement d has wait n-d. Synchronizability is equivalent to the gcd of n and all displacements being 1.

## 2. Weighted cut barrier, without a common generator

Suppose after a cyclic translation every letter of forward displacement d and source s satisfies

    w_d=n-d <= s <= n-1.

Call this cut-admissibility. Along any nonempty temporal path of letters (s_i,d_i), the time increment after the first edge is at least the least residue of w_{d_i}+s_{i-1}-s_i. The latter integer is <=n-1, by cut-admissibility, so its least residue is at least the integer itself. Summing and telescoping gives

    t >= sum_{i>=2} w_{d_i}+s_1-s_l
      >= sum_{i>=1} w_{d_i}-(n-1).

The first-edge wait is nonnegative. This holds for arbitrary path lengths, even with repeated or nonunit displacements. In particular the reset threshold is at least the maximum, over residue classes x, of the minimum total backward weight sum of any sequence of letters whose forward displacements sum to x modulo n. To see the seed independence, for any seed choose the destination differing by minus the selected hard residue. This generalizes the previous staircase winding barrier.

For the proposed extremizers, translate p to n-1. The single step-1 letter has backward weight n-1, and all step-k sources are >=k, so cut-admissibility holds. A path for hard forward residue n-1 has r occurrences of step 1 and t occurrences of step k, with

    r+k t = n-1 mod n.

Reduction modulo k gives r>=k-1. If t>=1 the backward weight is at least (k-1)(n-1)+k=T. If t=0 then r>=n-1, giving an even larger weight. Hence every such alphabet needs length >=T, regardless of initial seed or path length. It synchronizes because it contains displacement 1. The upper bound below will give equality. There are exactly k eligible half-turn sources, so these constructions exist precisely in the stated middle range and the number of labelled choices is n*binomial(k,m-1).

## 3. Two-displacement diameter reduction

If two distinct displacements generate Z/(2k), their directed additive diameter is at most k by the previous elementary diameter lemma. The cases where this bound might not improve to k-1 are confined to four types:

- A: {u,2u} modulo n, u a unit;
- B: {u,u+k} modulo n, u a unit;
- C: {u,-u} modulo n, u a unit;
- D: {k,e}, with gcd(k,e)=1.

Proof of the reduction. If either step is a unit, rescale it to 1 (only in the additive representation, not the temporal waits). Write the second normalized step as t. For 3<=t<=k-1, write a residue x=qt+r, 0<=r<t. If q=0 or q=1 the bound q+r<=k-1 follows from r<t<=k-1. If q>=2 then q(t-2)>=r, giving 2(q+r)<=x<=2k-1. For k+2<=t<=2k-2 set s=2k-t, 2<=s<=k-2. Residues x<=k-1 use ones. For x>=k, let y=2k-x<=k, j=ceil(y/s), i=js-y; then 0<=i<s and x=i+jt modulo n. If j=1, i+j<=s; if j=2, i+j<=s+1<=k-1; if j>=3, i+j<=s-1+j<=(j-1)s<=y-1<=k-1. The excluded normalized steps 2,k,k+1,2k-1 are exactly A,D,B,C, since multiplication of k by a unit leaves k fixed.

If neither step is a unit, let g=gcd(n,d), 2<=g<=k. The previous quotient-remainder bound is g+n/g-2<=k, with equality only if g=2 or g=k, from (g-2)(n/g-2)>=0. Apply this bound in both orders. Both gcds cannot be 2, since the pair generates. Hence the only remaining possibility is one gcd=k, i.e. its step is k, giving D.

Any generating pair of diameter <=k-1 is strictly below R rotations, independently of other letters. Choose one letter of each class and take the seed to be the target for which the other initial wait is <=k. If their target separation is exactly k and a displacement is 1, choose that displacement's target. Paths containing the seeded displacement can start at zero and use at most k-1 steps. Paths containing only the other displacement have first wait <=k and at most k-2 repeated same-letter waits n-d. Either the first wait is <k or d>1 by the tie choice; so the total is <k+(k-2)(n-1)=R. Empty paths require no time.

## 4. Exceptional pairs A, B and C

**A.** Let a and b count letters of the unit and doubled step respectively. Their normalized additive paths use at most k-1 steps except residue 2k-1, represented by one unit and k-1 doubled steps. Assume m=a+b>=4, as holds in the transition range. If b>=3, choose a unit letter's target as seed. For all odd normalized residues, start with the unit (including the hard residue); the remaining doubled steps cost at most n-b each. All even normalized residues use at most k-1 doubled steps. So all paths cost <=(k-1)(n-3)<R, using R=(k-1)(n-2).

If b<=2 choose a doubled letter's target. Every residue except normalized 1 has a representation containing a doubled step (apart from zero). All nonhard such representations have length <=k-1 and start at zero. Normalized 1 takes one wait <=n-1. For the hard path take k-1 doubled steps, then one unit step. The actual doubled step is a nonzero even residue and hence >=2, regardless of the normalized unit. Repeating one doubled letter costs <=n-2; the final unit step has wait <=n-a. So the cost is <=(k-2)(n-2)+(n-a), strictly below R if a>=3. If a=2, m>=4 forces b=2. When the actual doubled step exceeds 2 the repeated wait is already strictly smaller. Otherwise the two doubled sources have short separation 1<=h<=k. Orient them r,s with s-r=h, start at r's target, and switch to s after the first step; this wait is n-2-h<n-2. There are at least two doubled steps in the hard path. Repeat s for the rest. The improved wait makes the inequality strict, while all shorter paths retain their previous bound. This proves strictness for A at m>=4.

**B.** The actual steps are e and e+k for some 1<=e<k with gcd(e,k)=1. Seed the target of an e+k letter. For any nonzero residue modulo k, use j in [1,k-1] copies of steps congruent to e, with the parity of the number of large steps chosen to reach the correct lift modulo 2k. If j>=2 we can ensure at least one large step, so start at zero; if j=1 a single wait suffices. For the hard residue k use k such steps, with r large steps for r=2 or 3 chosen so that e+r is odd. Start with two copies of the large letter; the first wait is zero and the second <=k-1, all others <=n-1. Cost <=(k-2)(n-1)+k-1<R. The zero residue uses the empty path. This case is strict even with only two letters.

**C.** Write the actual steps as e and n-e, with 1<=e<=k-1. Seed an e letter's target. Each residue is represented by at most k-1 copies of e or at most k copies of n-e (the midpoint has the latter representation). The e-only paths begin at zero, costing <=(k-2)(n-1). The larger-step-only paths have first wait <=n-1 and each repeat wait e<=k-1, hence cost <=n-1+(k-1)^2=k²<R for k>=4. Again strict even with two letters.

## 5. Half-turn pair D: exact upper and all equality cases

Write the pair as {e,k}, gcd(k,e)=1, and seed the target of an e-letter at p. Every residue can be represented by j copies of e, 0<=j<=k-1, and either zero or one half-turn. The value of j is fixed modulo k and the optional half-turn selects the required lift. Without a half-turn every nonempty path starts at zero and costs <=(k-2)(n-1). For j=0 or 1 with a half-turn we use at most n-1 rotations.

If e>k, use the e steps first followed by the half-turn. Since n-e<=k-1, their waits sum to <=(k-2)(k-1)+(n-1)<R for k>=4. If 1<=e<k and j>=2, insert the half-turn at a source s *between* two e-letters at p. Set r=(s-p) mod n. The two waits are

    (k-r) mod n + (r-e) mod n <= 3k-e = (n-e)+k,

because the two unwrapped differences sum to k-e and at most one is negative. The other j-2 repeated e-letter waits equal n-e. Total <=(j-1)(n-e)+k<=R, strict for e>=2. Thus equality requires e=1.

When e=1 and 1<=r<=k, the sum of the two waits is instead k-1, saving n relative to the preceding upper bound. So equality requires every half-turn source s to have r=0 or k+1<=r<=2k-1, i.e. s in [p-k+1,p]. If there are two different displacement-1 sources p and p', start at p's target and, for the only potentially hard j=k-1 with a half-turn, take the first e-letter at p, the second at p', insert any half-turn, then use p' again for the remaining e-letters. This is possible because j>=3. The transition from p to p' has wait <=n-2 (equality n-1 would require p=p'), giving a saving of at least one. The two insertion waits still sum to <=(n-1)+k. All other residues were already strictly below R. Hence equality needs exactly one displacement-1 letter.

Conversely, Section 2's weighted cut barrier proves equality for every alphabet meeting these source restrictions. This completes the exact pair-D analysis, even for m=2 or 3; only case A used m>=4.

## 6. At least three displacements

Write D for the distinct generating steps and A={0} union D, so |A|>=4. First let k>=5 and j=k-2. If jA is the entire cyclic group, all paths have length <=j and can be scheduled in j(n-1)<R rotations from any seed.

Otherwise let H be the stabilizer of jA. Kneser's addition theorem (|X+Y|>=|X+H|+|Y+H|-|H| for the stabilizer of X+Y) implies that in an aperiodic quotient the iterated sumset grows by at least |A_image|-1 per addition. More explicitly, every earlier iA for i<=j has stabilizer contained in H, and after passing to Z/nZ/H, all iA_image have trivial stabilizer since jA_image does. If H is trivial this gives |jA|>=1+3j=3k-5>=2k, impossible. If |H|>=3, the quotient size q<=2k/3<=k-1. A generating set containing 0 fills the quotient in <=q-1 additions: every proper sumset must strictly grow, else invariance under the generating steps gives the whole group. Hence j>=q-1 also contradicts properness. If |H|=2, the quotient has k elements. With >=3 image elements the Kneser growth gives >=1+2j=2k-3>=k, impossible. The only remaining image has 0 and one nonzero class. The group H={0,k}; since |A|>=4, necessarily A={0,k,e,e+k} and gcd(e,k)=1. But the pair e,e+k is type B and strictly below R (one of them is a unit as gcd(e,k)=1). This proves strictness for k>=5.

For k=4 (n=8), take any generating triple of steps (at least one is odd). A finite 34-triple check proves there is a step d in the triple with S_2 union (d+S_2)=Z/8Z, where S_2 consists of all sums of two elements of {0} plus the triple. The exact Lean declaration eight_triples checks all 34 unordered generating triples by ordinary kernel reduction; equivalently compute S_2 and check one of three choices. Choose a d-letter target. Every residue then has a path of <=2 edges, or a path of <=3 edges beginning with d. In either case it takes <=2(n-1)=14<R=18 rotations. This also covers all larger step sets containing such a triple. Thus no >=3-step alphabet can attain T.

## 7. Equal displacements

Here d is a unit, and the exact rotation budget is the minimum over L=n-2=2k-2 successive transitions w(r,s;d). In the transition range m>=m0, if d<=k-1 then d<m: for odd k, d=k-1 is not a unit and d<=k-2<m. The prior cyclic source-set lemma supplies a pair of short circular separation h in [d,k] (otherwise at most d distinct sources). Alternating the pair gives rotation cost (k-1)(n-2d), strictly below R=(k-1)(n-2) if d>=2. For d=1, visit the m sources in decreasing cyclic order. Over one cycle of m transitions their costs sum to n-m, since each is the forward gap in that direction minus one. Average the cost of L consecutive transitions over m possible starting sources: L(n-m)/m<R whenever m>2. Thus some path is strictly below R.

If d>=k, it is actually >=k+1, and repeating one letter gives cost <=L(k-1)=R, with strictness if d>k+1. If d=k+1, some two distinct sources have short circular separation h<=k-1 because m>=4 (each point has only one antipode). Orient them to make one transition cost k-1-h<k-1, and repeat one source for the other L-1 transitions. This is strict too. Equal-step alphabets cannot be extremizers.

The preceding sections cover every synchronizing alphabet in the stated range and prove the exact formula and equality characterization.

## Verification and scope

- [CyclicEvenPlateau97.lean](../sims/CyclicEvenPlateau97.lean): Lean 4.36.0-rc2 b35cb10c, ordinary kernel only. Six named reports PASS with only propext, Classical.choice, Quot.sound: arbitrary-list weighted_cut_barrier; arbitrary-integer halfturn_hard_weight; halfturn_insert, halfturn_good_insert, halfturn_bad_insert; and axiom-free eight_triples. The complete upper-bound case split, Kneser argument and temporal automata bridges are written analytic arguments, not claimed fully formalized.
- [check-even-plateau97.cpp](../sims/check-even-plateau97.cpp): independent literal inverse-image closure, all seeds, tested with g++ -std=c++17 -O3, modes 1 through 4. Exhaustive n=8: all 367,290 four-letter and 3,819,816 five-letter alphabets, equality counts 32 and 8. Normalized rare-class census 2,125,188 alphabets through n=14 (including nonsync); all two-step n=10 with m=4,5,6, 2,079,540 alphabets, equality counts 100,50,10; 18,222 seeded random and translated construction diagnostics through n=44. All exact threshold, sync and equality assertions PASS. These diagnostics corroborate, rather than replace, the proof. Only the small generating-triple lemma uses finite computation in the mathematical proof, and its ordinary Lean proof is supplied.
- This closes the previously unknown even transition and shows that at every n>=7 the exact maximum is known from m=2 through m=floor(n/2)+1, and through one further size for odd n. Both parities have a strict cliff beyond the plateau. Remaining middle density m>=k+2 (even) or >=k+3 (odd) is not determined by this theorem, except earlier dense regimes. External priority review of the original P3724 remains HOLD. No original count change.
