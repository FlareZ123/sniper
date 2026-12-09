# Interval-saturated semigroup alphabets and the second odd plateau (Agent 97)

**Status:** New analytic companion theorems to P3724. Independent review and external novelty assessment pending. The exact original P3724 maximum 196 remains independently accepted twice and fully Lean-checked, with priority HOLD; no additional original problem is counted here.

## Theorems

**Interval-saturated theorem.** Let n>=3, 1<=B<n, and W a nonempty subset of {1,...,B} with gcd(n,W)=1. On Z/nZ include the rotation a(x)=x+1 and all unitary maps

    p -> p-w,  w in W,  w<=p<=B.

All other states are fixed by each unitary map. There are C_B(W)=sum_{w in W}(B-w+1) distinct letters. Let D_r be the minimum sum of a sequence of positive weights from W congruent to r modulo n, allowing the empty sequence, and let D=max_r D_r. Then

    rt = D+n-1-B.

Equivalently D=F(S)+n where S=<n,W> is the numerical semigroup and F its Frobenius number (F=-1 for S=N). Every partial alphabet in this interval with the same generating weight set has rt at least this value. The full alphabet has an exact-threshold subalphabet of at most n-1 unitary letters; every superset within the full alphabet has the same exact threshold. Thus these are explicit exact-length realizations, not merely lower-bound examples. Saturating W by all elements of S in [1,B] preserves D and maximizes capacity without changing the semigroup. For W consisting of multiples of a unit c and containing c, D=c(n-1).

**Second odd plateau.** Let n=2k+1>=17, m>=k+3, and let T=2k(k-1), R=T-(n-1)=2k(k-2), c=k-1. Among all synchronizing alphabets with one rotation and m distinct unitary transformations:
- If 3 does not divide n, the maximum at m=k+3 is T+1. The unique extremal family up to cyclic translation is the full interval-saturated alphabet with B=n-2 and W={c,2c}.
- At m=k+4,k+5 the maximum is T. The extremizers are precisely the size-m subsets of the full interval alphabet B=n-1, W={c,2c}, up to cyclic translation.
- For m>=k+6 the maximum is strictly less than T.
- If 3 divides n, the maximum is strictly less than T for every m>=k+3 (the second-plateau exact value in these orders remains open).

For 3 not dividing n the respective labelled equality counts are n, n(k+5), n. Combined with the [first odd plateau](odd-plateau-staircase-agent97.md) and [sparse theorem](many-unitary-letter-extremum-agent97.md), the exact maximum and complete extremizer classification are now known for every 2<=m<=k+5 in the stated odd orders. The interval-shrink extremizer at m=k+3 is one larger than the unshrunk staircase estimate; this is a genuine further extremal case.

## 1. Temporal notation and arbitrary interval barrier

Use the previous reverse expansion normal form: exactly n-1 strict unitary additions and some inverse rotations. In the moving frame U=S+t, the available infection edge of a letter (source p, forward displacement d) is p+d+t -> p+t at phase t. Greedy closure dominates all finite temporal paths. The least time for a first edge at seed x is (x-p-d) mod n, and after an edge at source r the least next increment for displacement d at source s is

    w(r,s;d)=(r-s-d) mod n in {0,...,n-1}.

For h letters of one displacement, any next wait is <=n-h. Repeating one letter of displacement d costs n-d. Synchronization is equivalent to the gcd of n and all displacements being 1.

Suppose all letters have backward weights w=n-d and their sources and targets lie in a common nonwrapping interval [0,B] after translation, with source p>=w and target p-w. For any nonempty temporal path with sources p_i, weights w_i, consecutive waits are >=w_i+p_(i-1)-p_i, because this integer is <=B<n and its least residue is at least itself. Sum and telescope:

    t >= sum_{i>=2} w_i + p_1-p_l
      >= sum_{i>=1} w_i - B.

The first wait is nonnegative. This improves the [weighted cut barrier](even-plateau-weighted-cut-agent97.md) from B=n-1 to every proper interval. It applies to arbitrary paths, including multiple windings. For every seed, a destination differing by a residue r maximizing D_r needs a path of total weight at least D. Thus any reset requires at least D-B rotations, and at least D+n-1-B total length. Here D>=n-1>=B, since a weight sum congruent to n-1 is at least n-1.

## 2. Attainment and numerical semigroup formula

For the full interval alphabet, choose moving seed 0. Take a shortest weighted path to residue r, with integer cumulative sums L_i (L_0=0). Set

    t_i=max(0,L_i-B),   p_i=min(B,L_i).

Then t_i is nondecreasing, w_i<=p_i<=B, and the available letter p_i->p_i-w_i has moving-frame infection edge L_(i-1) -> L_i modulo n exactly at time t_i, because p_i+t_i=L_i and p_i-w_i+t_i=L_(i-1). This works regardless of winding number. Every target is infected by phase max(0,D-B)=D-B. Closure supplies a legal reset word with exactly n-1 additions, proving equality.

For a small exact subalphabet, choose one shortest weighted predecessor for each nonzero residue r: D_r=D_(r-w)+w for some w in W. Such a predecessor exists by taking the last weight of a minimal representation. Distances strictly decrease along predecessors, so these edges form a rooted tree (no cycles, and only residue 0 has distance 0). At each vertex r retain the single letter with source min(B,D_r) and weight w. These at most n-1 distinct letters suffice for the same schedule, using t_r=max(0,D_r-B) and ordering by distance. They synchronize and attain the lower bound (which holds for the entire full alphabet, hence all subalphabets). Any superset up to the full alphabet has the same threshold.

For S=<n,W>, the least nonnegative representative in S of each residue modulo n equals D_r: a minimizing representation cannot use a positive copy of n, since deleting it gives a smaller representative. Every integer of that residue at least D_r belongs to S by adding copies of n; no smaller nonnegative integer of that residue does. Thus the largest gap is max_r(D_r-n)=D-n, including -1 if S has no gaps. This is the standard Apéry-set characterization, proved here. Adding weights in S∩[1,B] does not change S or its Apéry set, and includes every allowable letter for each such weight. If W contains c and all its weights are positive multiples of c, gcd(c,n)=1, then the total weight for residue c(n-1) is at least c(n-1), since the coefficient sum is congruent to n-1 modulo n. Using c alone gives upper D<=c(n-1). Thus equality.

In particular for n=2k+1 with 3 not dividing n, c=k-1 is a unit. W={c,2c} has D=c(n-1)=T. At B=n-2 its capacity is (k+1)+2=k+3, threshold T+1. At B=n-1 its capacity is (k+2)+3=k+5, threshold T. Every size-(k+4) subalphabet of the latter is synchronizing (both step types are units), and Section 1 gives lower T. The global upper and complete equality classification below establish all assertions.

## 3. Sharp additive diameter reduction at odd orders >=17

We prove that a generating pair of distinct steps on Z/(2k+1), k>=8, has directed additive diameter <=k-2 except possibly for pairs {u,2u} or {u,-u}, with u a unit. This is an additive normalization only: the actual displacement values are used in every temporal wait.

If neither step is a unit, let g=gcd(n,d), h=n/g, so g,h>=3. The quotient-remainder bound from the earlier proof is g+h-2<=n/3+1 (use (g-3)(h-3)>=0). This is <=k-2 for k>=10. For k=8,9 the orders 17,19 are prime, so there is no nonunit pair.

If one step is a unit, normalize to 1,t. Exclude t=2,k+1,n-1, which give exactly the asserted exceptional types (2(k+1)=1 mod n). We exhibit <=k-2 steps for every residue x in [0,2k].

For 3<=t<=k-2 use x=qt+r, 0<=r<t. If q+r>=k-1, then q>=k-t and q(t-1)<=k+1, because x=q+r+q(t-1)<=2k. But (k-t)(t-1)>=2(k-3)>k+1: the first inequality follows from (t-3)(k-2-t)>=0. Contradiction.

For t=k-1, quotient-remainder length is <=k-2 except x=2k-3 (q=1,r=k-2), which has representation 4t+2 modulo n of length 6. Indeed q=2 leaves r<=2. For t=k, the only exceptions to quotient-remainder are x=k-1,2k-2,2k-1. They are respectively 3t,6t,4t modulo n (2t=-1). These lengths are <=6<=k-2.

For t>=k+2 put s=n-t, so 2<=s<=k-1 since t=n-1 is excluded. For x<=k-2 use ones. Otherwise y=n-x satisfies 1<=y<=k+2; put j=ceil(y/s), i=js-y, so x=i+jt modulo n, 0<=i<s. First let s<=k-3. For j=1,2 length i+j<=s+1<=k-2. For j>=3,

    i+j <= s-1+j = (j-1)s+1-(j-2)(s-1)
         <= y-(j-2)(s-1).

If the final product is >=4 this is <=k-2. Otherwise (j-2,s-1) is one of (1,1),(1,2),(1,3),(2,1),(3,1), and s-1+j<=6<=k-2.

If s=k-1, t=k+2 and 2t=3 mod n. The ceiling representation works except y=1,k,k+1. For y=1, x=2k, use t plus k-2 ones and replace three ones by two t steps, saving one to length k-2. For y=k,k+1, x=k+1,k respectively; use ones, replacing each group of three by two t steps. Length x-floor(x/3)<=k-2 at both x=k,k+1 because k>=8. If s=k-2, t=k+3 and 2t=5 mod n. The ceiling representation works except y=k-1, x=k+2. Replace groups of five ones by two t steps; there are at least two groups since x>=10, giving length <=k-4. These exhaust all normalized steps and prove the reduction.

For any generating step set of directed diameter <=k-2, select one letter of each distinct step. There are at most n-1 chosen letters. Choose a seed avoiding the one residue p+d-1 for each selected letter; then every first wait is <=n-2. All paths have <=k-2 edges, hence at most (k-2)(n-1)-1=R-1 rotations. This also applies if the original alphabet has m>=n; we use only one representative per displacement. Thus every nonexceptional generating pair has a strictly sub-T threshold.

## 4. Three or more steps, and the equal-step case

Let A be the step set with zero adjoined, |A|>=4. By Kneser's addition theorem (as used in the earlier plateau proofs), (k-2)A is the whole group. Indeed, if its stabilizer H is trivial, each earlier sumset also has trivial stabilizer and iterated growth gives at least 1+3(k-2)>=2k+1 for k>=8. If H is nontrivial, odd n implies |H|>=3. The quotient has q<=n/3<=k-1 elements; the generating image fills it in <=q-1<=k-2 additions by strict growth until full. Since (k-2)A is H-invariant it must be the whole group. This proves diameter <=k-2 and strictness by the first-wait saving above.

For equal displacement d, the [sharp general equal-step bound](odd-plateau-staircase-agent97.md) is (n-1)(n-m) for 2<=m<=n-2, equality only if d=m and consecutive sources; m=n-1,n have threshold n-1. In our range m>=k+3 this is <T. Thus only two-step exceptional pairs require further analysis.

## 5. Opposite and doubled pairs

For an opposite pair write the actual steps as e,n-e, 1<=e<=k, and choose the seed to be an e-letter target. Every residue has a representation of at most k copies of one of these steps. If e>=4, all e-only paths begin at zero and cost <=(k-1)(n-e)<R. If e<=3, only the e-only path of length k might be hard; replace it by k+1 copies of the other step (since n=2k+1). The latter starts with a wait <=n-1 and repeats cost e. Its total <=n-1+ke<=5k<R. All e-only paths of length <=k-1 are strict as well for e<=3: they start at zero and repeat n-e<=n-1, giving <=R, with strictness if e>1; for e=1 a length-(k-1) e-path may cost R exactly, but replace that path by k+2 copies of the other step, first <=n-1 and repeats 1, total <=3k+1<R. For the other-step-only paths of length <=k, cost <=n-1+(k-1)e<=k²+k<R for k>=8. So opposite pairs are strictly below T.

For a doubled pair write the steps as u and e=2u mod n, with u a unit, multiplicities a,b respectively. Here m=a+b>=k+3. Use normalized residues relative to u: even x=2j uses j<=k doubled steps; odd x=2j+1 uses j<=k-1 doubled steps and one u. If seed is a doubled-letter target, every nonempty path containing a doubled step can start at zero. If either b>=4 or actual e>=4, repeated/greedy doubled waits are <=n-4. The even path costs <=(k-1)(n-4)<R, odd mixed path <=(k-2)(n-4)+(n-1)<R for k>=8. The single u wait is <=n-1<R. Thus only b<=3 and e in {1,2,3} remain; then a>=k.

For e=2 the unit is u=1. The large class of a>=k unit-step sources by itself gives a short reset. In its equal-step normal form there are L=n-2 transitions. Visit its sources in decreasing cyclic order: one cycle of a transitions has total cost n-a, by summing gaps minus one. Average the cost of L consecutive transitions over the a starting choices, giving some cost <=L(n-a)/a<=L(k+1)/k<R. Strict.

For e=1 the unit is u=k+1. If b=1 then a>=k+2 and the equal-step bound on the u-class alone gives <=T, strictly (the displacement u<a). If b>=2 choose two doubled-step sources and alternate them: their two transition waits sum to n-2, because the step is 1 and any distinct pair has short separation at least 1. Choose the initial target so the smaller wait comes first. The cost of j doubled steps is <=(j-1)k. For an odd mixed path follow j doubled steps by one u, costing at most (j-1)k+(n-1); a single u alone costs <=n-1. All such budgets are <=k²+2k<R for k>=8. Strict.

It remains only e=3, u=k+2, backward weights 2c and c respectively. This pair generates iff 3 does not divide n. In particular every other possible case has already been excluded from reaching T, so if 3 divides n all m>=k+3 are strictly below T.

## 6. Step-3 pairs: upper bound and equality

Retain e=3, u=k+2, a>=k, b<=3. Write L=n-2 and 2c=n-3. If a>=k+3, the equal-step bound on the u-class is strictly below T. If a=k+2, it is at most T, with equality only if the u-sources are a cyclic block. If b=1, necessarily a>=k+2; such a case is below T+1 at m=k+3 and below T for every larger m. We can henceforth assume b=2 or 3, a=k,k+1,k+2 (and a+b>=k+3).

If any pair of e-sources has short circular separation >=3, their alternating transition costs sum to n-6. Choose their initial target to make the smaller wait first. As in Section 5 every normalized even or odd path then costs <=k²+2k<R. Thus for equality all e-sources have pairwise short separation <=2. They lie, after translation, in [0,h] with both endpoints present and h=1 or 2. For b=3 they are exactly {0,1,2}: the elementary cyclic source-set lemma from the sparse proof applies at parameter 3, since n>=17. For b=2 choose the orientation realizing the short separation. Seed the e-letter target at source 0.

For even normalized residue 2j, take j e-letters, repeating source 0 and using h for the last if j>=2. Since their weights are 2c and 2c-h>=0, the cost is (j-1)2c-h. The j=1 path starts at zero. Thus every even path except j=k is strictly below R, and the hard one costs

    (k-1)2c-h = R+2-h.

For an odd normalized residue 2j+1, start at e-source 0, repeat it j-1 times and then use any u, cost <=(k-2)2c+(n-a)<= (k-2)2c+k+1<R for k>=8. When j=0 one u wait <=n-1 suffices. Hence only the hard even residue can obstruct the T bound.

One shortcut will be useful: replace one of the k doubled steps by two u steps. Start with k-1 e-letters (first source 0, last h), then two u-letters at a source s in [2,c+h]. The waits are respectively (k-2)2c-h, c+h-s, c, giving

    (k-2)2c-h+(c+h-s)+c = R+2-s.

For s>=2 this is <=R, and for s>=3 it is strictly below R. The chosen seed remains the same, so the shorter-residue paths remain strictly below R.

### m=k+3, threshold T+1

Only h=1 can reach R+1, and then b=2, a=k+1. If the u-sources are not consecutive, we can already attain <=R using only the u-class. Indeed list its a sources in increasing cyclic order, with positive gaps summing to n. At most one gap is >c=k-1, since two such gaps would require n>=2k+(a-2)>2k+1. If none is >c, traverse the whole a-edge cycle (a<=L), then repeat; each cost equals c minus its forward gap, saving n relative to Lc. If there is one large gap, traverse all other a-1 gaps and then repeat; the saving is their total span n-g_max. Nonconsecutive sources have this span >=a=k+1, so Lc-(k+1)=R. Thus the u-sources must form a block of length k+1.

If this block intersects [2,k]=[2,c+h], the two-u shortcut gives <=R. Otherwise it is a consecutive block in [k+1,...,2k,0,1], which has k+2 elements. The only two possibilities are [k+1,...,2k,0] and [k+2,...,2k,0,1]. For the first, choose instead the u-letter target at source k+1. An odd normalized residue uses first that u (zero wait) followed by j<=k-1 e-letters at source 1. The first e-wait is k-3, then repeated waits 2c, so budget <R. An even nonzero residue 2j uses two such u-letters followed by j-1 e-letters at source 1. For j=k the cost is c+(k-3)+(k-2)2c=R; for shorter j it is smaller, and j=1 just uses the two u's. Hence the first block is also excluded from R+1.

The second block, together with e-sources {0,1}, is exactly the saturated interval of length n-1 (B=n-2) from Section 2, after a cyclic translation by n-3: sources 0,1 become n-3,n-2=2c,2c+1, while [k+2,...,2k,0,1] becomes [k-1,...,2k-1]=[c,n-2]. Targets are p-w in [0,n-2]. This is the full W={c,2c} interval. Its exact threshold is T+1 by Section 2, proving uniqueness up to rotation.

### m=k+4,k+5, threshold T

If a>=k+3 strictness was already proved. Thus a=k+2,b=2 or 3, or a=k+1,b=3. If a=k+2 the u-class can attain T only when its sources are a contiguous block, by the equal-step equality theorem.

For h=2 (both b=2 with separation 2 and b=3), the shortcut is strict whenever some u-source lies in [3,k+1]. Otherwise all u-sources lie in [k+2,...,2k,0,1,2], of length k+2. Translate by n-3: the e-sources in [0,2] move into [2c,n-1], and the allowed u-sources move to [c,n-1]. Hence every remaining possibility is a subalphabet of the full W={c,2c} interval B=n-1.

For h=1 necessarily b=2, a=k+2. If a u-source belongs to [3,k], the shortcut is strict. Otherwise the contiguous u-block lies in [k+1,...,2k,0,1,2], of length k+3. It is either [k+1,...,2k,0,1] or [k+2,...,2k,0,1,2]. Each is a full common block of length k+2 and the two e-sources 0,1 are in its last three positions, so translation makes both classes cut-admissible inside [0,n-1], with the required weights c and 2c. Thus these too are exactly size-m subalphabets of the full cut family.

Conversely all size-(k+4) and size-(k+5) subalphabets of the full cut family have lower bound T, and the preceding proof bounds them by T (if h=1 at m=k+4 use the pure u-class bound; otherwise h=2). This proves exact equality. For m=k+4, deleting one of the three e-letters gives n*3 labelled choices (the full u-block identifies the translation), or deleting one of the k+2 u-letters gives n*(k+2) choices (the full e-block identifies the translation). They are disjoint by multiplicities. At m=k+5 and at the unique m=k+3 shifted interval there are exactly n translations. For m>=k+6, b<=3 forces a>=k+3 in the only remaining step pair, so the inequality is strict. This completes the theorem.

## Verification and scope

- [CyclicInterval97.lean](../sims/CyclicInterval97.lean), Lean 4.36.0-rc2 b35cb10c, ordinary kernel only. Eight named reports PASS using only propext, Classical.choice, Quot.sound: arbitrary-list interval_barrier; schedule_edge and schedule_all for arbitrary positive weight lists; schedule_budget; interior_pair_product; final_shortcut; interval_capacity; rare_path_budget. These include the general exact interval path lower and constructive schedule. The automata normal form, numerical-semigroup identification, additive-diameter case split, Kneser and global equality classification are written analytic arguments.
- [check-odd-second97.cpp](../sims/check-odd-second97.cpp), independent literal inverse-image closure, all seeds. All 7,854 full intervals with generating weight sets through n=12 agree exactly with independent weighted Dijkstra; 80,709 odd-order generating pairs through n=101 satisfy the additive diameter classification. Exhaustive near-rare cases n=17 (205,088), n=19 (801,686), n=21 (3,135,684 nonsynchronizing), all classified correctly. Seeded random and all translated extremal witnesses/deletions through n=55: 37,363 cases, 13,363 equality. All assertions PASS; finite corroboration only, the global proof does not rely on the census.
- The explicit interval capacity/Frobenius identity gives a new route for larger m and can be optimized in numerical-semigroup terms. Remaining exact middle range includes odd n divisible by 3 (strict upper above), small odd orders below 17 for this second plateau, odd m>=k+6 and even m>=k+2 outside known dense ranges. Independent review and scoped novelty assessment pending; no original verified count change.
