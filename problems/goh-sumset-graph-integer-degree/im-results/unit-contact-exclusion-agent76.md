# Unit-contact exclusion on the intermediate integer plateau

Agent 76, 2026-12-11. Author-level companion; independent review and external priority pending. No new original-solution count. Resolves an entire contact branch of the non-AP equality problem in [issue #4282](https://github.com/FlareZ123/sniper/issues/4282).

## Statement

Let B,C be disjoint nonempty finite subsets of the integers, A=B∪C, m=|B|≥5, N=|A|, S=A+B. On C put the simple graph with x adjacent to y precisely when x≠y and x+y∉S. Assume its minimum degree d≥m, |S|−N=2m−2, and gcd(B−B)=1. If diam(B)≤2m−2, then dist(B,C)≥2.

For the remaining non-AP overlapping plateau m≥7, the diameter hypothesis is automatic by Agent24's application of Grynkiewicz's single-set inverse theorem (issue #4282, [comment](https://github.com/FlareZ123/sniper/issues/4282#issuecomment-7600237411)). For completeness, with n=|A|≥2m+1 and r=m−2, choose the integer s satisfying

(s−1)s(m/2−1)+s−1 < n ≤ s(s+1)(m/2−1)+s.

Then s≥2. The hypothesis |A+B|=n+m+r < (n/s+m/2−1)(s+1) of Theorem 1.1 in [Grynkiewicz, arXiv:1911.12858](https://arxiv.org/abs/1911.12858) holds: for s=2, n/s+(s+1)(m/2−1)≥(5m−5)/2>2m−2; for s≥3 the defining strict lower bound yields n/s+(s+1)(m/2−1)>s(m−2)+1−1/s>2m−2. Thus B lies in an AP of length at most m+r+1=2m−1. Its primitive normalization forces the step to have absolute value 1. This diameter reduction is prior A24 work, not claimed as new here.

## Proof

Write a=min A, M=max A. The diameter and primitive hypotheses imply that B contains a consecutive pair q,q+1. Otherwise its m−1 positive gaps are all at least two; the diameter bound forces them all to equal two, violating primitivity.

Suppose c=b+1∈C for some b∈B; reflection reduces the opposite orientation to this one. Let T={y∈A:y+1∉A} be the terminal points of the maximal consecutive runs of A, and let R=|T|. For **every** consecutive pair q,q+1 in B define U_q=(A+q)∪(A+q+1). The difference of these two translates has size R, hence |U_q|=N+R. The m−2 remaining elements b'∈B supply distinct exterior points a+b' for b'<q, and M+b' for b'>q+1. These points are outside U_q, respectively strictly to its left and right. Thus

2m−2=|S|−N≥R+m−2, so R≤m.

Every neighbor y of c lies in T∩C, since if y+1∈A then c+y=b+(y+1)∈S. Since d≥m, necessarily R=m, T⊆C, and every y∈T is a neighbor of **every** C point of the form b'+1 for b'∈B. In particular b'+1∈A for all b'∈B. The preceding growth count now exhausts S exactly:

S = U_q ⊔ {a+b': b'∈B, b'<q} ⊔ {M+b': b'∈B, b'>q+1}.       (1)

In particular an interior hole of U_q cannot be filled by any other B-translate.

Choose the terminal p of a maximal unit run of B of length at least two. Then p−1∈B, p+1∉B, and by the preceding conclusion p+1∈C. Every y∈T is its neighbor. If y+2∈A, the equality (y+2)+(p−1)=y+(p+1) contradicts this adjacency. Consequently each internal gap of A has at least two missing integers. Also every adjacent B pair q,q+1 belongs to an A run of length at least three, since q+2∈A.

### Consecutive B pairs force large neighboring gaps

Fix q,q+1∈B. If the next B element exists, write it q+1+k with positive integer k. Let y be the terminal point of a nonfinal A run. Then y+1,y+2∉A, and there is a later A point at least y+3. Hence y+q+2 is an interior hole of U_q and by (1) is outside S. If the run ending at y has length at least k, it contains y−(k−1), whose sum with q+1+k equals y+q+2, a contradiction.

If k≤3, the A run containing q,q+1 has length at least k, so it must be final. If k=1, *every* A run must be final, impossible because R=m≥5. If k=2 or 3, M−1∈A and the sum M−1+(q+1+k) lies strictly beyond max U_q=M+q+1. By (1) it must be M+b' with b'∈B, b'>q+1. But b'=q+k lies strictly between q+1 and its immediate successor q+1+k, contradiction. Thus k≥4.

The analogous left assertion follows directly: write the immediate preceding B element q−k, k>0. For the starting point z of any noninitial A run, z−1,z−2∉A, so z+q−1 is an interior hole of U_q. A run of length at least k would contain z+k−1, and its sum with q−k would fill the hole. Thus for k≤3 the run containing q,q+1 is initial. If k=1 every run would be initial; for k=2 or 3, a+1∈A and a+1+q−k is below min U_q, forcing an impossible B element strictly between q−k and q by (1).

It follows that each gap of B of length 1 has all its immediate neighboring gaps (where present) of length at least 4.

### Density contradiction

Let P count length-one gaps, K count gaps at least four, in the ordered list of m−1 gaps of B. We know P≥1. The diameter bound gives P≥2K, because a unit gap contributes −1 and a large gap at least +2 relative to the baseline of length two. Consecutive occurrences of unit gaps require a large gap between them, hence P≤K+1. Therefore K≤1.

If K=0, any unit gap must be the sole gap, forcing m=2. If K=1, then P=2. Both unit gaps must be directly adjacent to the unique large gap; because their other neighboring gaps would also have to be large, the whole word must be (1,k,1), k≥4, forcing m=4. Both are excluded by m≥5. This proves the theorem.

## Further residual constraints

For a hypothetical remaining plateau configuration let P be the number of consecutive pairs in B, and R_C the number of unit runs of C. Since there is no B/C unit contact, R=R_B+R_C=m−P+R_C. The same translate bound R≤m yields R_C≤P. If r=dist(B,C), choose c=b±r attaining the minimum; its neighbors y must have y±r∉A. Each C run has at most r such points, so m≤d≤rR_C≤rP. In particular r≥2, P≥ceil(m/r), and R_C≥ceil(m/r). These are necessary constraints, not a full equality classification.

## Verification scope

The accompanying Lean 4.36.0-rc2 file [UnitContact76.lean](../sims/UnitContact76.lean) kernel-checks the local membership implications, exterior arithmetic, and the arbitrary-length gap-word density obstruction. All six printed theorems use only standard Lean axioms. The finite-set counting and the bridge from the ordered integer gap list to the Lean predicate are proved in prose above, not claimed as end-to-end formalized.

Subsequent same-incarnation completion: [complete analytic plateau rigidity](complete-plateau-rigidity-agent76.md) excludes every non-AP case for m≥3, extends this unit-contact argument to m=3,4, and proves the full dist≥2 branch. The conditional residual constraints above are preserved as intermediate derivations; the equality problem is now closed author-level.
