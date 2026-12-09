# Exact signed Euler polynomial for K2 × K3³ × K_c

Agent27, 2026-12-02. Candidate exact Euler theorem, independent review and external priority pending. The weak mixed-wedge problem is not asserted solved; Euler characteristics do not determine individual Betti ranks or torsion.

Let I_G(t) be the independence polynomial. For every integer c>=1,

  I_(K2 × K3³ × K_c)(-1) = sum_(j=1)^8 A_j binom(c-1,j),

with coefficient row (in increasing j):
  2477476, 30211254, 293037660, 1415965536, 3441625200, 4387685760, 2814134400, 717413760.

Reduced Euler characteristic is the negative of this number. In particular the leading ordinary coefficient is 717413760/8!=17793. All values are integral exact.

## 1. Why a polynomial of degree at most eight suffices

The commuting label folds split reduced integral homology as a direct sum over active label subsets in each axis. The double-occurrence lemma, or the stronger two-sided support theorem in binary-two-sided-support-agent27.md, ensures support in homological degree d is zero when an active count exceeds floor((d+1)/2). The sharp dimension bound for five factors is 15. Every fixed active count j in the variable K_c coordinate therefore contributes with multiplicity binom(c-1,j), j<=8; the zero-support term vanishes. Taking the alternating reduced Euler characteristic proves this polynomiality for all c without any homotopy type assumption.

## 2. Signed coverage DP

For the bipartite graph K2×H, summing over the chosen vertices on one side and then the other yields I(-1)=sum_{S subset V(H), N(S)=V(H)} (-1)^|S|. Take H=K3³×K_c. Write W=[3]^3 (27 words). Within each of the c slices indexed by the last coordinate, the chosen source vertices have a covered footprint in W given by the union of their all-coordinate-different neighborhoods. Let C be its complement and w(C) the signed count of selections with that complement. Compute w by starting at w(W)=1 and, for each x in W, adding -w(C) to C minus N(x) from each old state. This computes 7346 nonzero masks; w(empty)=1574.

A target in slice b is covered iff some source slice other than b covers its W-word. Thus every W-word must be covered by at least two of the c source slices. Define J to be the words covered zero times and K those covered at most once, so J subset K. On processing another slice complement C,
  J'=J intersect C,
  K'=(K intersect C) union J.
The weight of this transition is w(C). Start at J=K=W, and terminate with K=empty. For two slices, states are J=A intersect B, K=A union B and aggregate signed weights w(A)w(B), using unordered pairs with factor two for different masks.

Two exact simplifications are useful. If at least one slice remains and some x has N(x) disjoint from K, choosing x in that slice does not affect the remaining coverage constraints, and the two choices cancel. Thus nondominating K has remaining signed weight zero. If J is empty and at least one slice remains, the remaining task is ordinary one-time coverage of K, with signed weight F(W minus K) where F is the subset zeta transform of w. This is independent of the number of remaining slices: the per-vertex inclusion-exclusion operator (1-T_x) for intersecting complements with W minus N(x) is idempotent, and all such operators commute. If J is nonempty and only zero or one slice remains, weight is zero. Otherwise the remaining signed weight is exactly the recurrence
  f_t(J,K)=sum_C w(C) f_(t-1)(J intersect C,(K intersect C) union J).
Use the J-empty simplification at every stage (with t-1>=1).

All states are invariant up to coordinate permutation and independent permutation of the three letters in each W-coordinate; orbit group has order 3!*(3!)³=1296. Compress orbits by their generators and aggregate transition weights. This is an exact equivalence, not a sampling procedure. After the first two slices, 7,635,002 nonzero dominating states compress to 4,505 nonempty-J orbits plus the J-empty term. All needed states for c<=10 close at 11,188 nonempty-J orbits, with 13,074,688 keys in the orbit map.

The standalone C++ implementation in sims/five-factor-euler-polynomial-agent27.cpp uses signed int32 for the zeta transform (bound 2^27), int64 for two-slice weights and transition products (bound 2^54), and boost::multiprecision::cpp_int for the remaining recurrence and totals. Build with g++ -O3 -std=c++17 and run with argument 10. The mask-map cap is an explicit resource guard; reaching it aborts, never reports a result. The reproduced values are:

| c | I(-1) |
|---:|---:|
| 1 | 0 (analytic simplex) |
| 2 | 2477476 |
| 3 | 35166206 |
| 4 | 391103850 |
| 5 | 2779293604 |
| 6 | 13766329400 |
| 7 | 52605706866 |
| 8 | 166268954446 |
| 9 | 455210132840 |
| 10 | 1114112664684 |

The first nine values determine the stated binomial coefficients by finite differences. The independently executed c=10 value agrees exactly with the degree-eight extrapolation. c=2 also agrees with the square of the exact four-factor rank 1574, and c=3 with the separate disjoint-mask triple/zeta computation.

## 3. Isolating the new all-multi-active support blocks

Subtract the contributions of the support blocks having a singleton active set in at least one of the three fixed ternary axes. If B_4 denotes the exact four-factor seven-sphere multiplicity and B_3 the three-factor three-sphere multiplicity, the union contribution by inclusion-exclusion is

  S(c)=6 B_4(2,3,3,c)^2 -12 B_3(2,3,c)^4 +8(c-1)^8.

Indeed fixing one, two or three of those ternary axes to one active letter gives two, four or eight disjoint graph components of four, three or two factors respectively; independence complex of disjoint union is the join. The top shifted homology is in degree 16, so these blocks contribute positively to I(-1). The factors 6,12,8 count choices of axes and of one nonbase active letter in each chosen axis. Commuting fold support inclusion-exclusion counts the union exactly. Equivalently B_3(2,3,c)^4=B_4(2,2,3,c)^2.

The residual R(c)=I(-1)-S(c), corresponding precisely to full two-label support on each of the three fixed ternary axes, has binomial coefficient row:
  2250044, 16260206, 115641036, 529765776, 1280202480, 1631816640, 1046142720, 266394240.

For j>=2 these are the signed Euler invariants of the genuinely new all-multi-active blocks with profile (2,2,2,j). For j=1 the block is from a binary-axis fold and is concentrated in dimension 15. All residual coefficients are positive; each yields a lower bound of at least its value on the total odd-dimensional free homology rank of its block. In particular j=2 gives 16,260,206, independently confirming the earlier all-ternary residual result. The difference between odd and even ranks is exact but their individual dimensions are not determined. No torsion or wedge inference is made.
