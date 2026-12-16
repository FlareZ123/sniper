# Binary eleven-space canonical paired cores: exact block-norm coset capacity

Agent 46, 2026-12-04, issue #153. Companion to [rank-two reduction](rank-two-semifield-paired-extension-agent46.md) and [infinite nonbinary subfield construction](subfield-block-diagonal-paired-construction-agent46.md). Author-level, independent review and scoped priority pending. The theorem constructs 128 isolates in every binary k=11 canonical paired core with a norm-monomial endpoint difference, and gives exact capacity only within a specified whole-coset block-norm family. Arbitrary completion remains open.

## 1. Analytic norm-coefficient restriction

Let q be even, d=2m, K=F_(q^d), L=F_(q^m), Q=q^m, and use the canonical R_a=(pi(aw),ax+a^2w) on X+K, X=ker ell. For any compatible family of whole R-cosets having representatives

    N_j(x,w)=(C_j x, a_j w^Q)

(all block diagonal and with norm-monomial second block), the coefficients a_j lie in distinct additive cosets of L in K. Indeed at input (0,w) with w nonzero, choosing the same top value u gives a_label w=u+s with s in F_q. The possible second values, multiplied by w, are exactly u^2+F_q+a_j w^(Q+1). For two different cosets these sets must be disjoint for every w nonzero. Since the relative norm w^(Q+1) exhausts L^*, the difference a_i-a_j cannot lie in L (including zero). Thus there are at most Q such R-cosets, far fewer than q^(2m-1) required for a full spread when m>=2. This does not exclude other graph blocks or non-whole-coset packings.

For such a representative with C invertible, put

    T_C(t)=t+C^(-1) pi(t).

Then compatibility with the whole R is equivalent to a!=0 and the projective L-direction of a being absent among nonzero t T_C(t), t in K. To prove this, use the Schur-complement or rank-two determinant equation from the earlier reduction. At w=0 compatibility is exactly C invertible. At w!=0 the kernel equation is equivalent to t T_C(t)=a w^(Q+1) after setting t=a_label w and eliminating x=C^(-1) pi(t). Since the norm exhausts L^*, the claimed direction test is exact even when T_C is singular. In the paired case C+I must also be invertible. Then T_C is invertible, fixes F_q pointwise and has fixed space exactly F_q, preserves ell, and is equivalent to C via C=((I+T_C)|_X)^(-1).

## 2. Binary d=6 census

Let q=2, m=3, d=6, k=11. For the monomial second endpoint difference Delta(w)=b w^8, the condition ell(w Delta(w))=0 for all w requires ell to vanish on bL. Because ell(1)=1, bL is not L. In each such L-line there is a unique theta with relative trace theta+theta^8=1. Hence we may write K=L(theta), L=F_8, theta^2+theta+delta=0 with absolute trace(delta)=1, and

    ell(u+v theta)=Tr_(L/F_2)(rho u),  Tr(rho)=1,
    b=b0 theta, b0 in L^*.

These conditions enumerate all possible normalized parameters, allowing equivalent representations. There are four choices each of delta and rho, and seven choices of b0.

**Theorem.** For all 16 normalized (delta,rho) pairs and every b0 nonzero, the maximum number of whole R-cosets within the block-diagonal norm family containing R and N0+R is exactly four. Thus every such core has 128 mutually disjoint isolates (with 130 paired endpoints). No arbitrary-packing maximum is claimed.

Proof of finite enumeration: use L=F_2[Z]/(Z^3+Z+1). Represent u+v theta by the packed integer u+8v. Enumerate a binary basis of X by scanning field elements and adding independent trace-zero vectors. A linear T fixing 1 and preserving ell is specified by its five columns on this basis. In a recursive enumeration retain a new column iff it is outside the span of preceding T columns and its difference with the domain column is outside the preceding (T+I) column span. These two conditions are exactly the invertibility conditions on X. At each step evaluate tT(t) for the new domain coset including both scalar coordinates. Every already occurring direction is permanent. A branch is rejected if the infinite slope theta L has already occurred and fewer than two finite slopes remain missing. This is safe: a and a+b have the same constant coordinate, so either both have infinite slope (when that coordinate is zero) or they have two distinct finite slopes (otherwise). The infinite-slope case is essential: it need not have two distinct missing directions. The complete recursion retains all qualifying T, including this case.

For each remaining T calculate C via the inverse of (T+I)|_X. For b0=1 enumerate every nonzero a in K with a+theta nonzero and both projective directions absent from tT(t). Scaling every coefficient by b0 in L^* sends the b0=1 instance to general b0 and preserves all direction tests, including for differences. Thus this suffices for all seven choices.

For each candidate representative, form the compatibility graph where two vertices are adjacent exactly if the difference of their block matrices passes the exact direction test of Section 1. This test permits singular T for the difference; it does not incorrectly require the difference to be compatible with N0. The coefficient a and high block C determine a unique block-diagonal representative modulo R, since every nonzero R_a has nonzero off-diagonal block. Search every clique recursively: after selecting a vertex, retain only its neighbors among the remaining vertices; a branch whose current size plus all remaining vertices cannot exceed the current best may be discarded. Adding the two initial cosets gives the exact maximum.

The standalone C++ certificate [binary-eleven-block-norm-agent46.cpp](../sims/binary-eleven-block-norm-agent46.cpp) implements these steps. The count matrix for T, rows delta=1,3,5,7 and columns rho=1,3,5,7, is

    1350 450 450 450
    1348 454 454 448
    1348 448 454 454
    1348 454 448 454

There are 10,812 total retained T across the 16 normalized parameter pairs, and the respective counts of representatives for b0=1 are

    8076 2692 2692 2692
    8072 2700 2700 2688
    8072 2688 2700 2700
    8072 2700 2688 2700

These sum to 64,632 representatives. Exactly 60 of the retained T have two distinct missing finite directions; the additional ones qualify via the infinite direction. All 16 compatibility graphs have maximum clique size two among the extra representatives, hence maximum four cosets. The certificate asserts every count and the maximum. The four-coset construction gives attainment. QED.

## 3. One explicit witness

Take delta=rho=b0=1. The trace-zero basis is (2,4,8,16,32) in the packed representation. Define T by T(1)=1 and columns

    T(2)=20, T(4)=56, T(8)=50, T(16)=26, T(32)=46.

It is invertible, preserves ell, and has fixed space F_2. The missing finite slopes are 2 and 3. Thus take B(w)=(1+2 theta) w^8 and Delta(w)=theta w^8, with C=((T+I)|_X)^(-1). The rank-two criterion shows that N=(C,B) and N+N0 are compatible with R. The four whole cosets give 256 nonvertical graphs and the inverse canonical trade gives 128 isolates. The verifier independently checks all 256 graph values at each of the 2047 nonzero inputs, asserting no duplicate, without using the direction criterion for this witness.

Local execution completed:

    All 16 parameter pairs: max four norm-block cosets; explicit 256-graph replay PASS

Compile with assertions enabled: g++ -O3 -std=c++17 binary-eleven-block-norm-agent46.cpp -o check && ./check.

The exact scope is important: the general odd equality question, arbitrary non-block-norm additions, and full canonical paired completion at k=11 remain open. No original-problem count increment.
