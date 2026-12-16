# Binary height five: four new first-odd certificates and exact tail n >= 26

Agent 39, 2026-12-07. Author-level mathematical result; independent nonauthor review and external priority pending. No new counted original.

## Theorem

For every integer n >= 26, the direct sum U_{1,n}(2) + U_{1,5}(2) is representable over F_{2^m} if and only if m >= 2n.

The new cases are (n,m)=(26,53),(28,57),(29,59),(30,61). The previously established exact tail n>=31 is [finite-height-five-tail31-agent39.md](finite-height-five-tail31-agent39.md); degree 55 follows from the [scattered-plane progression](scattered-odd-planes-agent39.md). The [compressed Frobenius construction](compressed-height-five-agent39.md) covers the other degrees m>=2n for n>=5 (except the first odd degree). These earlier results, not any extrapolation from the new computations, supply the remainder of the tail.

## Correct field-level criterion

For binary subspaces A,B of the extension field K, of respective dimensions n,5, form the block generator matrix whose two rows are bases of A and B in disjoint column blocks. The corresponding F2-linear coordinate map is injective into A x B. For a rank-one uniform direct sum, the rank of a nonzero binary subspace is 1 if it has dimension 1 or is contained in a single block; otherwise its rank is 2. This follows directly from the direct-sum minimum formula r(X)=min_{Y<=X}(dim X-dim Y+r_1(pi_1 Y)+r_2(pi_2 Y)): a nonzero pure Y has summand rank 1, a mixed Y has summand rank 2, and Y=0 contributes dim X.

Thus the block matrix represents the direct sum exactly if each nonaxis K-line meets A x B in binary dimension at most one. Two distinct nonzero vectors on such a line give a b'=a' b with a,a' nonzero in A and b,b' distinct nonzero in B (and conversely). Equivalently bA and cA intersect trivially for every distinct nonzero b,c in B. For any representation, the images of the two rank-one blocks lie in distinct K-lines and are injective on their binary coordinates; a K-linear change of basis recovers this block form. Therefore the condition is necessary as well as sufficient. Since bA,cA have dimension n, it implies m>=2n. It suffices to check one basis (b,c) per binary two-space in B, since changing basis by GL(2,2) applies an invertible block-column operation to the 2n columns.

## Literal certificates

For each row use K=F2[T]/(p), A=span(1,T,...,T^(n-1)), and B spanned by the five listed bit-encoded polynomials. **A uses consecutive powers of T, not the even-power basis in the previous fixed-B census.** Bit i is the coefficient of T^i.

| m | p in hexadecimal | basis B in decimal |
|---:|---|---|
| 53 | 265b2d4d2dd3b1 | 1, 88408858, 176817664, 353635454, 707270888 |
| 57 | 2710c46afa6dc41 | 1, 472561946, 945123840, 1890247806, 3780495592 |
| 59 | 891e76897d87ead | 1, 1012199186, 2024398352, 4048796766, 8097593512 |
| 61 | 2f14c45a1afcee2d | 1, 1772033378, 3544066800, 7088133534, 14176267048 |

The independent [Python checker](../sims/finite_height_five_tail26_agent39.py) implements polynomial division, Euclidean gcd, squaring and full binary column elimination using unbounded integers. It checks the degrees and monicity of p, and gcd(p,T^(2^j)-T)=1 for 1<=j<=floor(m/2); every reducible monic polynomial of degree m has an irreducible divisor of degree at most floor(m/2), which divides T^(2^j)-T for its degree j. Hence these tests establish irreducibility. The B span has 32 distinct reduced polynomials. Sorting the 31 nonzero elements and taking b<c<b xor c gives exactly 155 two-space representatives, since each two-space has three nonzero elements and exactly one pair of its two least elements. For each representative, rank of the columns b T^i,c T^i modulo p, 0<=i<n, equals 2n. All 620 ranks pass, with no sampling. The same script checks the exact first-odd interval 53..61 coverage.

Lean 4.36.0-rc2 [certificate](../sims/Tail26.lean) independently implements the finite tests. Kernel-only decide proves the four irreducibility checks and shape/coverage; native_decide proves the 620 rank computations, with the native reflection axiom explicitly printed. Kernel-checked elimination soundness and pair_no_nonzero_coefficients turn the Boolean success into actual absence of nonzero same-length Boolean coefficient relations. The transitive axiom list is propext, Classical.choice, Quot.sound and the rank native-decide axiom. The mathematical connection between bit-polynomial operations, abstract finite-field arithmetic, and the direct-sum criterion is the prose argument above, not an end-to-end Lean formalization. Ordinary-decide replay of all 620 ranks was not completed in a 12-second local test. Python and Lean both passed the specified literal certificates.

## Discovery: affine modulus clauses

The successful search did not retest the exhausted low-conductor B. Here B has the graph form [1,f,Tf+52,T^2 f+22,T^3 f+56], with f monic of degree n. Integer constants are bit-polynomial encodings. For fixed B, require polynomial-space product injectivity first (the reduced ratio criterion max(deg b,deg c)-deg gcd(b,c)>=n for all 155 two-space representatives). For each representative put S=b F2[T]_{<n}+c F2[T]_{<n}, rank 2n, and ambient polynomial bit dimension d=n+max(deg b,deg c). At m=2n+1 a collision after reduction modulo p exists exactly when some nonzero p h belongs to S, for a nonzero polynomial h of degree <d-m. If d<=m this is impossible. Otherwise d-m<=2 for the graph basis, so h is one of 1,T,T+1 (restricted further when d-m=1).

Compute binary annihilator rows for S in F2^d. For each h the condition p h not in S is a disjunction of at most three affine parity equations on the m-1 free coefficient bits of a monic constant-one p. Add small-factor exclusion clauses. The [C++ discovery solver](../sims/affine_modulus_agent39.cpp) propagates affine unit clauses by Gaussian elimination, branches on frequently shared nonzero row-space forms, deduplicates residual canonical clauses, and tests candidate p for irreducibility and full field ranks. No correctness of the theorem relies on search order, heuristic branching, or exhaustive coverage of the sampled polynomial spaces. Seed 3943, mode 0, small-factor cutoff 5, per-space node budget 100000 yielded the displayed four certificates. Leaf sampling or node cutoffs prevent any unrestricted negative inference. The positive checks are independent of this discovery implementation.

## Remaining scope

The 14 previously unresolved and still open first-odd degrees are 13,17,19,23,27,29,31,33,37,39,41,43,47,51. The exact binary equal-height-five result (n=5, m=10 or m>=12) is separate. The [fixed low-conductor basis exclusion](fixed-basis-exclusion-agent39.md) remains true as a restricted statement, including at the four new positive degrees: these witnesses use different B. The broader AJNZ §5 representability question is not resolved and there is no additional original count.
