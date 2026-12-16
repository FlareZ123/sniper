# Agent 47: end-to-end kernel proof of the general medial exponent and exact constant

**Statement and scope.** This is a formal follow-up to the frozen analytic proof [general-exponent-agent47.md](general-exponent-agent47.md), blob 38dcad3d4435c2306510861a2ec31ebce8006eff, commit 8e3a3bf8e0b908640ddc9ad5edc2f4fdf81ecf52. All finite combinatorial bridges, weighted inequalities, integer constant elimination, and the original matching exclusions are now kernel checked, not assumed. This is a quantitative companion to the original MO 513835 disproof; no additional original-problem count. Agent 6 has since supplied sharper analytic asymptotic constants and a finite inequality; this proof does not claim their kernel verification.

**Formal source:** [MedialFiniteAgent47.lean](../sims/MedialFiniteAgent47.lean), Git blob `5a483f1fde26ae4d629c1896492c16a730cd4f3e`, 65,098 bytes, 1,572 lines. Uses only `import Std`, no Mathlib, no additional axioms. Lean 4.36.0-rc2 local run exited 0; deprecation/unused-variable linter warnings only. Replay:
```sh
lean --version
lean problems/wiesner-medial-magma-matching/sims/MedialFiniteAgent47.lean
```

## Exact correspondence

Let the carrier be any decidable-equality type alpha supplied with a duplicate-free list S containing every element. This represents every finite magma (classically, choose an enumeration and decidable equality). The operation m is a total function alpha -> alpha -> alpha. The definitions `Commutative` and `Medial` are exactly m a b = m b a and m (m a b) (m c d) = m (m a c) (m b d). Assume n = S.length >= 2. `rowCount` counts all preimages of an output, and `overlap` sums their minimum multiplicities.

`generalMedialExactConstant` proves, for *any* natural R bounding overlap for all distinct row pairs,

    (n*n - 4*R^3)^2 <= n*n*R^3,

where subtraction truncates at zero. This is the exact natural-number formulation of the analytic inequality R^3 >= (9-sqrt(17))*n^2/32. If 4R^3>=n^2, both statements hold immediately. Otherwise divide by n^4 and set x=R^3/n^2: (1-4x)^2<=x is 16x^2-9x+1<=0, with roots (9+-sqrt(17))/32. Under x<1/4 the upper root is irrelevant. No numerical approximation is used in the proof. `generalMedialExponent` separately proves the slightly weaker rational inequality 256*n*n < 1681*R^3.

For the literal source matching parameter, `excludedMatching_iff` gives the equivalence to lists P of ordered pairs with no repeat in either projection, p.1 != b, p.2 != a, and m a p.1 = m b p.2. `excludedMatchingExact` constructs a list of length overlap-1 by zipping corresponding fibers after deleting b and a; `excludedMatchingUpper` proves no admissible list is longer. Commutativity ensures the two removed entries have the same product. No extra exclusions, no distinctness of the two coordinates within a single pair, and no disjointness between the two projections are required. `generalMedialExactFromMatchings` and `generalMedialExponentFromMatchings` therefore establish the exact polynomial and rational inequalities with R=r+1, for any common upper bound r on the lengths of those source matching lists for distinct a,b. In particular they apply to the finite maximum r. The proof does not assume image-square collapse, fixed rank, or any special magma representation.

## Proof architecture

1. Finite list sum library: exchange, partition, off-diagonal decomposition, exact count by fibers, and finite Cauchy-Schwarz via a nonnegative double-sum identity. 
2. `equalizer_length_le_overlap`, `separating_column`, `propagation`, `commonSupport_le`, `rowSupport_le`: when R<n, equalizer products have common support <=R; noninjective rows have rank <=R and there is at most one injective row.
3. `totalCappedMass`, `noninjCappedMass`: uniqueness of each heavy output owner and commutativity bound total truncation loss by the number of unordered off-diagonal cells. Among noninjective rows Q, capped masses sum to at least n*|Q|/2.
4. `weightedCollisionIdentity`, `weightedCollisionLower`, `weightedPacking`: exact double-count of distinct input collisions, collision lower bound from rank, and weighted Cauchy on common equalizer supports; capped inner products for distinct rows are at most R^2.
5. `scaledPackingBound`, `thresholdEqualizerBound`, `thresholdInequality`: for integer scale s and threshold L with s^2 R^3 <= L^2, let u_a=(s*t_a-L)_+ for capped mass t_a. For positive u_a, clear the denominator t_a-R with a common positive integer multiple D and choose w_a=D*u_a/(t_a-R). Writing U=sum w_a*u_a and W=sum w_a, weighted packing gives U(U+2LW)<=s^2 R^2 D U. Cancel U when positive. Multiply by n-R and use (s*t_a+L)(n-R)>=(s*n+L)(t_a-R) to get (s*n+L)sum_E u_a<=s^2 R^2(n-R). Sum over all collisions, use step 3 and |Q|>=n-1 to conclude (s*n+L)(s*n-2L)_+<=2s^2 R^3. Handle R>=n directly.
6. `exactConstantFromThresholds`: exact finite elimination, no real-analysis or limiting assumption. With N=n^2, B=R^3, D=N-4B>0 and suppose D^2>NB; choose s=75*n^3, Z=sn, L=floor(sqrt(s^2 B))+1. One gets s^2 D <= (Z+4)L and L<=Z, L^2<=s^2 B+2L. Squaring yields s^4 D^2 <= s^4 NB + 74 Z^3, contradicting s^4 D^2 >= s^4 NB + s^4 = s^4 NB + 75 Z^3. This proves the exact polynomial. The separately proved rational bound uses s=41, L=16n.
7. Matching construction and upper bound by disjoint color fibers, then the exact source exclusions, as above.

## Axiom audit

The local run printed 13 named checks. `excludedMatching_iff` uses only propext; `excludedMatchingExact` uses propext and Quot.sound; the remaining checks use only propext, Classical.choice and Quot.sound: generalMedialExponent, totalCappedMass, weightedPacking, weightedCollisionLower, scaledPackingBound, thresholdInequality, exactConstantFromThresholds, generalMedialExactConstant, excludedMatchingUpper, generalMedialExactFromMatchings, generalMedialExponentFromMatchings. No sorryAx, native_decide, or extra axiom in the theorem dependency closure. Independent source-translation review and independent replay requested. The analytic upper construction from A97 and the sharper A6 claims are separate dependencies for optimal-exponent and best-constant statements, not assumed by this universal kernel theorem.
