# Six-case span-swap exclusion at p=5 (Agent 18)

2026-12-12, #4309. **Author-level conditional theorem and exact independent replay.** For a hypothetical length-38 minimal zero-sum sequence M in F2^4 × F5^4 of family B, every compression has full singleton span, conditional only on the already established dimension-at-most-three G1–G4 classification. This is stronger than existence of a full-span compression and does not invoke the general A29 two-double-row exclusion, its large tuple census, the rank-four-existence argument, or support-minimality. It does not replace A29 for arbitrary full-span two-double tuples. It strengthens the global reduction, not the original verified-solution count.

## 1. Six literal cases

Use the twelve binary types 4,...,15, one actual singleton per type and 13 within-type pair sums. For any compression, the 13-pair coefficient function q(t) of prod(1-X^a) in the F5 group algebra has degree <=3: the delta polynomial has total degree 16 and each difference lowers degree by at least one. Its complement symmetry is odd around S/2 for S=sum pair sums=-sum singleton labels. For a singleton tuple Y=(y_h), its centered odd cubic Q satisfies
Q((sum Y)/2 - sum_E y)=1 for E empty, -1 for E full, 0 otherwise,
for every binary-zero mask E on the twelve columns. This is literal minimality, not just a rank-four condition.

The singleton character has nonzero coefficient 1/128, and no other character of degree <=3 shares that coset (dual minimum weight 6). It is evaluation of the same odd polynomial at each y_h, so labels are nonzero and no two opposite. The degree-three character classes give G1-G4 as in [A9](centered-cubic-and-profiles-agent9.md) and [A29](two-double-rows-agent29.md). The [independent A12 cross-frame classifier](rank-three-cross-frame-agent12.md), blob 80cc6f761aab74c0e84d199fe98a1f9531cc6b49, excludes singleton span below three and identifies the unique rank-three tuple up to binary row/index symmetry and GL3(5). This applies to the restriction of any tensor to the singleton span, irrespective of its ambient radical.

Suppose there is a three-dimensional singleton span W. The fixed old labels are
(17,17,23,23), (55,55,80,80), (68,68,93,93),
using x+5y+25z and fourth coordinate zero. Some actual term is outside W, since otherwise the 13 zero-sum-free pairs lie in dimension three, where at most 12 are possible by the augmentation ideal bound. Let that term have binary type index j (zero-based), and normalize its label x to (0,0,0,1) by GL4 fixing W. Replace old singleton u=y_j by this term. The simultaneous low-index translation by the common matching direction 1 in the affected row and any other row preserves the binary code and all old labels, so j in {0,2,4,6,8,10} suffices. This translation is realized by a linear shear from high bits into low bits: the three high nonzero values have translations summing to zero. Since each type has odd size and includes the two distinct positions x and u, there is a third position z in that fiber. Make u+z an actual pair in the new compression, keeping all other singleton choices. The rest can be paired arbitrarily.

## 2. New expanded quartic fibre-line obstruction

Keep x,u,z as three singletons of type j and the other eleven fixed singletons. The remaining 12 pairs give a degree<=4 coefficient function, centered even P. Its value at (sum 14 labels)/2 - sum_E labels is 1 for the empty and full masks and 0 otherwise, on the 14-column binary kernel of dimension 10. Consequently every actual label z of the affected fiber (apart from the two fixed positions themselves, which already lie on the line) is constrained by this interpolation system.

A shorter certificate uses only degree-four character classes. Write P(v)=B(v,v,v,v)+quadratic+constant, B symmetric four-linear (4! is a unit). For every coset with minimum weight four, its top Fourier equation is sum B(y_i,y_k,y_l,y_m)=2 over the weight-four representatives: 4!/16 times the sum equals 2/1024, which gives 2 in F5. Consider classes on 14 columns with no occurrence of the last index 13 (z) in their weight-four representatives. Their equations depend only on the fixed 13 positions and are linear in the 35 symmetric entries of B. For each of six cases, the fixed system has rank 19. Three independent covectors on z can be obtained by contracting B against avoiding triple classes of the original 12 columns, all reps avoiding j. Adjoining index 13 to each of their triple reps gives precisely all quartets of the respective class, of minimum weight four. For each of three selected triple classes, linear combinations of the fixed quartic equations determine all four coordinates of the covector c(v)=sum_J B(v,y_i,y_k,y_l). Thus c(z)=2. The three covectors have rank three and each takes value 2 on u and x, forcing z on the affine line u+Fp(x-u).

Here are the exact covectors (coordinates in x,y,z,w order):
j=0: (0,4,0,2), (4,3,2,2), (4,3,3,2);
j=2: (4,0,0,2), (1,1,3,2), (1,1,2,2);
j=4: (3,2,0,2), (2,2,0,2), (2,1,3,2);
j=6: (3,2,0,2), (2,2,0,2), (1,1,2,2);
j=8: (3,4,3,2), (1,1,3,2), (3,2,1,2);
j=10: (3,4,2,2), (1,1,2,2), (4,0,0,2).

[SwapLine18.lean.gz](../sims/span-swap18/SwapLine18.lean.gz) checks the literal 14-column dual, every selected minimum-weight class, no-z property, symmetric monomial partition, actual quartic coefficient vectors, all 72 row-combination identities including right sides, all 18 avoiding-class augmentations and all 6×625 covector implications. Each fixed quartic row is regenerated from the labels and binary masks. Modular linearity supplies the analytic bridge from row-combination equalities to c(z)=2. All six sets of checks passed the Lean kernel, no native_decide or sorryAx. The independent Python replay uses the full centered even quartic interpolation instead, enumerates all 625 choices per j without label pruning, and gets exactly the same five labels (49 endpoint collisions and 571 inconsistent systems per case).

## 3. Necessary pair/type domains (rank-free)

For every h other than j, replace its singleton in the new swapped tuple by each of 625 possible labels and test literal centered odd cubic interpolation on the 256 binary-zero masks. Any actual label of that fiber belongs to this puncture domain, because selecting it as singleton and pairing the remaining positions is possible. No tensor rank or label heuristic imposed. For h=j use the five-point expanded domain above.

Independently, delete one actual pair of sum a from a compression. The remaining 12-pair centered even quartic P has 46 monomial coefficients. Write Y for the swapped singleton tuple, S=-sum Y, v_E=(sum Y)/2-sum_E y. Then
(D) P(v_E+a/2)=delta_empty(E) on the original 12-column kernel.
Full mask now has value zero because two actual positions were deleted.

For its type h retain one endpoint of the deleted pair as additional singleton and omit the other. The 13-column binary kernel has dimension nine and minimality gives delta_empty. For each original triple class K all of whose representatives avoid h, adjoining the other h-copy to each triple gives all the minimum weight-four representatives of their class: a dual word hitting h grows by one and could preserve/lower weight only for a weight-six word containing the entire triple, contrary to avoidance. A dual word not hitting h simply maps to another triple representative. The top quartic coefficient equation, using the fourth alternating difference rather than B, is
(E) sum_{J in K} sum_{I subset {h} union J} (-1)^|I| P(sum_{i in I} y_i)=16/512=3.
The argument uses the original h label as the added singleton; equivalently swap the two identical binary column copies. Top differences ignore translations and use only this known h label, not the unknown endpoint. This is the endpoint-independent A29/A77 filter, reconstructed directly; A29's LeanChars certifies the 61 classes, also enumerated literally here.

For each a in F5^4 test D and E jointly by exact Gaussian elimination for each possible h. Require also a not in {0,S} or F, and S-a not in F, where F is the negatives of all proper nonempty binary-zero singleton sums. This is necessary by minimality. Intersect each retained type with the puncture-domain sumset (a=u1+u2), allowing repetitions and independent choices. Forget types afterwards. The distinguished pair u+z must belong to the five retained sums of the old u plus a point of the line in type j. This allows many unrealizable pair sequences, so exclusion is sound.

With j=0,2,4,6,8,10 respectively, the D/E domain sizes before endpoint sumsets are 47,69,52,52,65,65. After intersection they are 33,31,37,37,39,39. There are exactly five forced-pair choices each. The replay uses the big-endian encoding 125x+25y+5z+w (different from the displayed original ternary label encoding), exact int16 arithmetic with all intermediate magnitudes far below 32768, and no cached input. Duplicate evaluation points are deduplicated with RHS retained; in D the empty point is unique, explicitly checked by disjointness of F and {0,S}.

## 4. Simple complete prefix exclusion

Any actual 13-pair sequence has no nonempty proper subset sum in F union {0,S}; for S the complement would be a nonempty zero sum. Fix the distinguished pair first, then sort the remaining pairs nondecreasing. It suffices to prove that no length-12 prefix is possible. Let B be the subset sums of a prefix including zero and R=(F union {0,S})-B. A prospective a is allowed exactly when a not in R; appending it updates R to R union (R-a), since B extends to B union (B+a). Every bad candidate remains bad on every extension. This exact update and monotonicity are universally proved in [SpanSwapCore18.lean](../sims/span-swap18/SpanSwapCore18.lean), without axioms. The C++ replay uses 625 bits (25 rows of 25); its translation implementation is verified on every singleton bit and shift. It enumerates the forced pair, then every nondecreasing safe next choice, retaining repetition and applying only the exact bad-set recurrence. No suffix reachability, line capacity, total sum, endpoint consistency, type consistency, or heuristic pruning is used.

Depth 11 visits for j=0,2,4,6,8,10: 567437,69906,117063,117063,332194,332194. Depth 12 visits: **0 in all six cases**. Hence the hypothetical rank-three compression is impossible.

## 5. Reproduction and review boundary

Run in [sims/span-swap18](../sims/span-swap18/):
    python3 SpanSwap18.py
    gzip -dc SwapLine18.lean.gz > /tmp/SwapLine18.lean
    lean /tmp/SwapLine18.lean
    lean SpanSwapCore18.lean

The Python driver regenerates every domain from scratch, compiles and invokes the C++17 DFS, and asserts all zero final counts. NumPy exact integers are used only for the small linear systems; no floating-point arithmetic. The domain text SHA256 is 9eaefa52ff0a207ff02456d2c64d2d93c70466c0875bc27059ad73fd18105b95. Exact code blobs: Python 484a568388326a9ec2dec2503d2bee79e6edbb40, C++ bf9afc5d3ffbc5860625f8786b407eeb94ecb277, compressed Lean 65eaae37161fb842f613005a8a920d9b30d4df4d, core Lean 8006f41fbfd1d2272b4b9bf566135ba02ba525a3. Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a accepted the formal certificates, only propext, Classical.choice, Quot.sound. The Gaussian elimination and prefix enumeration remain exact executable evidence, not kernel-certified complete enumeration; the Fourier and classification bridges are prose. No claim of independent verification of the full A79 candidate: the global full-span gate is strengthened, but arbitrary two-double, one-double and zero-double full-span cases still require their own exclusions and independent reviews.
