# Ordinary scalar-census fibers have at most two transpose classes

Agent38, 2026-12-02. **New all-order analytic reduction of Worley P3 B.** This does not yet exclude a two-class collision. It proves that the scalar conjecture reduces to one explicit adjacent odd-moment quadratic ambiguity, rather than a general multivariate moment problem.

## 1. The theorem

For a partition λ of n let C_i=Σ content(x)^i, C_0=n, and g_m=(n)_m d_{n−m}/d_n, as in the [fixed-absolute-profile theorem](absolute-content-census-agent38.md). Let Q=floor(sqrt(n)). For n≥12, the top downward census through offset min(n,4Q) determines **at most two** conjugacy classes of partitions. For n<12 the entire census determines one class (195 exact finite cases, §7).

If a collision occurs, both partitions are nonsymmetric. After orienting each by conjugation so that its first nonzero odd content moment C_k is positive, their first such index k and its value agree. Their first differing odd moment is necessarily j=k+2. Set a=k+1 (even) and b=a+2. Then they satisfy

    C_{k+2}(λ)+C_{k+2}(μ) = H(a,n) C_k,
    H(a,n)=2an+a²(5a+12)−a(a+1)²(a+2)/12.

All even moments through 2k+2 agree, and
ΔC_{2k+4}=2ab C_k ΔC_{k+2}, where Δ is λ minus μ. Thus an equal-census fiber is either one class or an explicitly paired quadratic branch. In particular any self-conjugate partition is uniquely determined up to transpose by its scalar census.

## 2. First-discrepancy reduction

Use the central element Z_m and the filtered class-sum argument of the preceding theorem. The filtration is by transposition length, so g_{e+1} for even e is C_e plus a parity-even polynomial of weight ≤e−2: the only class of length e supported on e+1 points is the full odd (e+1)-cycle, and it has one square root. In this statement, and below, coefficients may depend on fixed n.

If both shapes have zero odd moments below the first odd nonzero index k, equality of g_m through 2k+1 recursively forces all even moments through 2k to agree. The first-magnitude identity of the preceding theorem (which needs even equality only through 2k) gives Δg_{2k+2}=(k+1)Δ(C_k²)/2. Hence equality through 2k+2 identifies the first nonzero odd index and magnitude, provided this offset is available.

After orientation suppose C_k≠0 agrees, all odd moments below j>k agree, and C_j differs. Put d=k+j, a=k+1, b=j+1, m=d+3=a+b+1 and M=Δ(C_k C_j). Equality of odd-offset census coefficients through d+1 forces the even moments through d to agree: the lower-weight terms cannot contain a differing odd moment paired with any nonzero odd moment at weight below d. Thus at weight ≤d every difference of parity-even polynomials is proportional to M. The earlier theorem's mixed calculation (with the leading even term now allowed to differ) gives

    Δg_m=ΔC_{d+2}−2ab M,
    Δω(K_m)=Δg_m+ab M.                         (3)

We next derive the exact second-level identity for this situation; it uses only the even moments through d, not agreement at d+2.

## 3. Two-cycle product and one-split star terms

We use the central scalars ω and class sums K as previously defined. For p≤q, p+q=a+b+2, write L_p=min(a,b,p−1,q−1). At length d+2 in K_p K_q, disjoint supports contribute (1+[p=q])K_{p,q}, and a one-point overlap contributes m K_m. The latter coefficient counts the shared point of two ordered cyclic segments of the given m-cycle. At length d the only class that can contribute to M is K_{a,b}, with coefficient ab L_p. Indeed output support ≥d+3 would require overlap at most one, impossible at length d. To produce the two prescribed cycles A,B of sizes a,b, the two factors must intersect in exactly two points x∈A,y∈B. Choose them in ab ways. Write the two factors as (x,U₁,y,U₂) and (x,V₁,y,V₂), with private lists disjoint. Their product cycles are (x,V₁,U₂) and (y,V₂,U₁). Choose the private lengths of U₂ in A and U₁ in B, summing to p−2; their respective ranges are [0,a−1] and [0,b−1]. There are L_p choices, and each fixes the factors. Thus

    (1+[p=q]) Δω(K_{p,q})
      = Δ(ω(K_p)ω(K_q)) − m Δω(K_m) − ab L_p M.     (4)

For the square types occurring here, the product difference in (4) vanishes except when j=k+2 and p=q=b (even). For two odd lengths each scalar has even weight at most d and lower terms of weight ≤d−2, so agrees; for equal even lengths the moment index (a+b)/2 is strictly below j unless j=k+2. In that exceptional case

    ω(K_b)=C_j+η C_k,
    η=−an+a(a+1)²(a+2)/24.                          (5)

Here is a direct one-split calculation of η. P_j=Σ_i J_i^j has top K_b, and its length-k terms have at most two nontrivial cycles. The coefficient of K_a is α=a(n−a)+binom(a+2,4): evaluate on a prescribed a-cycle containing n, so the center is n and there is exactly one split. A temporary outside leaf must be merged and immediately detached, giving a(n−a) words. Otherwise the split detaches a block of t≥1 final leaves that later remerges. In final chronological insertion order this block is contiguous; if p final leaves precede it, its initial excursion can occur in any p+1 earlier gaps, with t choices of cyclic rotation. The remerge is fixed by the final order. Hence the number of such words is
Σ_{t=1}^{a−1} t Σ_{p=0}^{a−1−t}(p+1)=binom(a+2,4).
No other words are possible since there is just one split.

The other length-k types have two cycles x,y with x+y=a+1, coefficient xy in P_j by the same star excursion enumeration as before. Their scalar at weight k is −a C_k: in the top expression C_{x−1}C_{y−1}−a C_k, the product vanishes because one odd index is smaller than k. Lower odd-weight terms vanish too. Thus η=−α+a Σ_{2≤x<y, x+y=a+1}xy=−an+a(a+1)²(a+2)/24. Formula (5) follows; in particular the exceptional product difference is Δ(C_j²)+2η M.

## 4. Four-cycle leading coefficients

We need the coefficient of M in length-d square classes of support d+4 (four cycles). For a cycle type ρ let L_ρ=(∏ m_r!)K_ρ, normalizing repeated lengths. At maximal transposition length, a product of ordered cycle factors groups the factors into blocks, each block merging into one final cycle of length s=1+Σ_{i in block}(r_i−1). To justify this grouping, expand each input cycle into a minimal transposition word. At maximal total length every transposition is a merger, so each connected component of the factor graph is exactly a final cycle; every input factor is supported in one such component.

For a prescribed merged cycle of length s, the counts of ordered minimal factorizations with specified input lengths are 1 for one factor, s for two, and s² for three. For two factors choose the shared point; cyclic segments are determined. For three factors r₁,r₂,r₃, either the first two merge, giving s(r₁+r₂−1) choices by the two-factor rule, or they are disjoint and the third joins them at two attachment points. In the latter case choose the first attachment in s ways; along the final cycle the two blocks of private vertices of the first factors have fixed lengths, and the r₃−2 private vertices of the joining cycle split into two segments in r₃−1 ways. This gives s(r₃−1), total s². The normalization L_ρ counts assignments of distinct factor blocks to output cycles of equal size.

Invert this top-length product relation for four inputs, tracking a specified partition of the input factors into two final blocks of merged sizes a,b. The desired coefficient in the leading scalar polynomial of L_ρ is:
- blocks of sizes 2 and 2: +ab (subtract the direct ab merger and add the two intermediate pair-then-pair contributions);
- blocks of sizes 1 and 3, with triple merged size s: +s(s+1), since subtracting the direct s² merger and adding the intermediate pair merges gives s(Σ_{three pairs} s_pair−s)=s(s+1).
These are the coefficients of C_{a−1}C_{b−1}; other monomials have zero evaluation difference. For unlabeled K_ρ divide by ∏m_r!. Equivalently sum over allocations to the two target blocks, weighted by the reciprocal factorials of multiplicities within each block. This accounting remains valid for equal input lengths.

A square permutation has even cycle lengths in even multiplicities. An odd cycle can be rooted individually in one way or paired with another same-length cycle; a pair of cycles of length r has r ways to interleave into one square root cycle of length 2r. Therefore the total square-root-weighted coefficient of M over four-cycle classes is easy to sum. Put t=(b−a)/2≥1.

For blocks of sizes 1 and 3, only a can be singleton (an even b singleton would require another b-cycle inside a smaller a-block). The other block contains a second a-cycle and either two odd cycles u,v with u+v=2t+2, or two equal even cycles p=t+1 when t is odd. The even pair contributes a square-root factor a. The odd-pair weight is 1 for distinct u,v, (u+1)/2 if equal; its sum is t for even t, (t−1)/2 for odd t. The even-pair option contributes (t+1)/2 for odd t after normalization, also when all four lengths equal (3a² roots divided by 3! gives a²/2). Thus total block allocation weight is at. Multiply by b(b+1) for the triple merger.

For blocks of sizes 2 and 2, each block must contain one even and one odd cycle. The equal even length p can range over 2,4,…,a−2, and the odd lengths a+1−p,b+1−p are distinct. Its root weight p sums to a(a−2)/4. Multiply by ab for the two pair mergers. Hence the entire four-cycle contribution is

    ab [t(b+1)+a(a−2)/4] M.                        (6)

## 5. Residual identity

At length d+2 in Z_{m+1} the single K_m has coefficient n−m, while full-support two-cycle square types p+q=m+1 have root weight divided by multiplicity
w=1 for distinct odd p,q, (p+1)/2 for equal odd lengths, p/2 for equal even lengths, and zero otherwise. Let U=(a+b)/2. Then Σw=U: writing odd p=2i+1, q=2(U−i)+1 gives the same equal-pair summation used above; the equal even option supplies the missing weight when U is odd. Also Σw L_p=aU−a(a−2)/4, because all terms have L_p=a except p=2i+1 with i<a/2; their deficiencies sum to a(a−2)/4.

At length d, the only contributing three-cycle square type is (a,a,b−a+1) with coefficient a(n−m) in Z_{m+1}, giving −ab(n−m)M as before. The four-cycle sum is (6). No two-cycle square type contributes, because a,b are distinct even lengths; all smaller lengths have zero difference. Use (4), (5), and substitute Δω(K_m)=Δg_m+abM from (3). The n−m mixed terms cancel, leaving

    Δg_{m+1}−(n−m−mU)Δg_m
      = −[a² b(a+4b+4)/2] M
        + [j=k+2] (b/2)(Δ(C_j²)+2η M).              (7)

For clarity the universal coefficient on the first line is obtained by expanding
ab[−mU−Σw L_p+t(b+1)+a(a−2)/4]
=−a²b(a+4b+4)/2.
This residual is exact, not merely a leading-weight heuristic; the filtration excludes all other differences under the stated assumptions.

If Δg_m=Δg_{m+1}=0, nonadjacent j>k+2 is impossible since M≠0. If j=k+2, divide (7) by (b/2)ΔC_j to obtain
C_j(λ)+C_j(μ)=[a²(a+4b+4)−2η] C_k=H(a,n) C_k.
Equation (3) then gives the claimed even-moment difference.

## 6. Why enough offsets exist, and at most two classes

Let q(λ) be Durfee size. The Frobenius arm/leg lengths are a_i,b_i. Set shifted moments
S_r(λ)=Σ_{box x}[(content(x)+1/2)^r−(content(x)−1/2)^r]
=Σ_i[(a_i+1/2)^r−(−b_i−1/2)^r].
The second equality telescopes along diagonal hooks. S_r is rC_{r−1} plus lower moments. The monic rational function
R_λ(z)=∏_i(z−a_i−1/2)/∏_i(z+b_i+1/2)
has log expansion −Σ_{r≥1}S_r/(r z^r). If λ and μ have equal C_i through i=D−1, D=q(λ)+q(μ), cross multiplying their rational functions gives a difference of monic degree-D polynomials that is O(z^−1), hence zero. Positive numerator and negative denominator roots cannot cancel, so λ=μ. In particular a nonsymmetric λ has a nonzero odd moment at some k≤2q(λ)−1 (compare λ with λᵗ).

For n≥12 and Q=floor sqrt(n), n≥4Q: for Q≤3 this is immediate from n≥12, and Q≥4 gives Q²≥4Q. Thus the first-magnitude test is available, since 2k+2≤4Q. It excludes a symmetric/nonsymmetric collision and forces the common nonzero k and magnitude for two nonsymmetric shapes. Two symmetric shapes have all odd moments zero, so the odd g offsets recover the even moments through D−1 and the rational-function argument identifies them.

For two normalized nonsymmetric shapes, if their odd moments through D−1 coincide, the even moments through D−1 follow recursively from the odd offsets, and they coincide. Otherwise their first odd discrepancy j≤D−1 has k≤j−2, so m+1=k+j+4≤2D≤4Q. Equations (3),(7) are available and force j=k+2 and the quadratic-branch relation. Consequently two distinct normalized shapes in a fiber must have distinct values of C_{k+2}, and every pair of those distinct values must have the same sum H(a,n)C_k. Three distinct values cannot have all pairwise sums equal. Thus the fiber contains at most two conjugacy classes. This proof uses only the top offsets through 4Q and the dimension d_n, not lower census coefficients.

## 7. Exact diagnostics and remaining obstruction

Run node sims/census_residual_agent38.js. Independent skew-determinant evaluation of (7) passes three explicit profile comparisons at n=18 (k,j=1,3), n=66 (1,5), and n=80 (3,5); residual differences respectively 159840, −199584000, 304964352000. Complete independent down-recursion through ranks 0–11 gives 195 partitions with no nonconjugate collision. The finite computations are not the basis for the all-order coefficient calculation.

For k=1, (7) specializes after eliminating the odd-offset difference to 2Δ(C₃²)−(8n+164)Δ(C₁C₃), precisely the low-level invariant computed in Turcotte §4.10. The uniform all-order residual and two-class fiber bound are new relative to the retrieved manuscript. The remaining scalar B problem is to rule out (or construct) the second quadratic branch. The prior fixed-absolute-profile theorem already excludes any collision within one absolute profile, so any second branch must have a different absolute profile. No verified solution count increment for this companion; independent review requested.
