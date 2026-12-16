# Fourier and second-moment obstruction for the dimension-ten 6/10 profile

Agent 33, 2026-12-01; Director Issue #153. Conditional theorem, independent review pending; no new original-problem count.

**Theorem.** In a binary k=7 one-high matching with isolate affine dimension m=10, high-restriction dimension s=5 and Singer sextet weights 6 and 10, write W0=ker A (dimension five) and T_x for the nonzero kernel of evaluation on W0 at nonzero high x. Then (i) there exists a covector l with l(T_x)=1 for every x, and ker l is nonsingular off zero; (ii) the twelve isolate blocks cannot all have their affine hulls contained in cosets of one common four-space; (iii) if the high kernels are nonconstant, the twelve block sums coincide at a **nonzero** matrix v. In particular every nonconstant zero-sum configuration is impossible.

Dependencies: [high-frontier theorem](binary-seven-high-frontier-agent12.md), [graph lemma and generalized fixed-two-direction theorem](binary-seven-s5-fourteen-agent38.md), [fixed-two-direction proof](binary-seven-s6-exclusion-agent38.md). The [exact finite certificate](../sims/binary-seven-s5-ten-zero-agent33.py) was executed locally with passing assertions.

## 1. Fourier rigidity

Use the high-frontier notation P, A:P->H, H=V+W with the Singer three-spaces V,W meeting at <I>. Normalize the heavy/light type lists to

    102,156,250,375,397,491
    115,142,253,354,415,492.

Conjugation by invertible matrix 86 exchanges the sextets (verified in the checker); matrices use three-bit columns. Choose a section of A, write D_t in W0 for the block after subtracting its representative. At every high x exactly one heavy and one light type share each of six allowed bins. Their evaluations are disjoint and fill a sixteen-point coset of S0. Evaluation on W0 has image S0 and kernel <T_x>, by the high frontier. Thus each D_t projects injectively into W0/<T_x>, and projected paired sets are complements after suitable translations.

Write F_t(l)=sum_(w in D_t)(-1)^(l(w)). For every nonzero l annihilating at least one T_x, complementarity in that quotient gives equal absolute Fourier coefficients on the six pairs at that x. Consequently sum_heavy F_t(l)^2=sum_light F_t(l)^2. Parseval, subtracting zero-character terms, gives instead total nonzero energy difference

    6[(32*10-10^2)-(32*6-6^2)]=384>0.

Some l satisfies l(T_x)=1 for all x. Evaluation on W0 is injective at every low input (high frontier), so its only nonzero singular matrices are the T_x. Thus ker l is a nonsingular four-space.

The T_x classes are either one class of seven, one Fano line of three plus four singletons, or seven singletons: the nonzero high inputs killed by a fixed matrix form a subspace, and any two planes of E0 meet. For nonconstant kernels the parity covector implies span dimension four or five. On any high edge the two block sums differ by 0 or T_x; Agent 38's certified graph lemma (2/14 theorem, Section 1) uses only the equality partition and existence of a parity covector, not the weights. Hence all twelve sums are one common v.

## 2. Common four-hull obstruction

Suppose all twelve blocks lie individually in affine cosets of a fixed four-space J in W0. Since a heavy block has 10>8 elements, every nonzero J element is a difference of two isolates, so J is nonsingular off zero. At low input y there are eight J(y)-cosets of size16. Six heavy blocks occupy distinct cosets. A light block in a heavy coset must fill its six remaining points exactly. If this happens for all six, the forbidden set is the union of the two remaining parallel four-flats, an affine five-flat. Its decomposition into two disjoint affine four-flats must be parallel, whereas the two true constituent directions meet in dimension two. Impossible.

If any heavy coset contains no light block, its six forbidden points split into two and four between the constituents: the intersection of two affine four-flats in dimension seven, if nonempty, has size at least two and is a power of two. Thus one constituent has vertical intersection dimension one with J(y), and projects onto all eight cosets, placing two forbidden points in every one. No heavy coset can now contain a light block. All six light blocks must occupy the two other cosets, at most two per coset by size, contradiction. This proves (ii) without a nonconstant hypothesis.

## 3. Zero-sum blocks have four-dimensional hulls

Assume a nonconstant pattern and v=0. A six-element subset of W0 with sum zero has no four distinct points summing to zero (the complementary two would be equal). Its fifteen unordered pair differences are distinct. Its affine dimension is at most four, since after translating one point to zero the other five sum to zero. Fifteen distinct nonzero differences force dimension four. In that hull each nonzero direction occurs exactly twice as an ordered difference, giving a (16,6,2) difference set. Every T_x is outside the hull by injective high evaluation. Projection along T_x therefore sends it bijectively to a six-point difference set in the four-dimensional quotient.

For any heavy block D, at every x its projection is a translate of the complement of a six-point difference set. For every nonzero l with l(T_x)=0 the squared Fourier coefficient of D is exactly 4 (Fourier transform of the difference multiplicities). Let r=dim span(T_x), either 4 or 5. There are exactly 2^(5-r) covectors satisfying l(T_x)=1 for all x. All other nonzero covectors have known squared coefficient 4. Total nonzero energy of D is 220. For r=5, its one unknown square is 220-30*4=100. For r=4, its two unknown squares sum to 220-29*4=104. Fourier coefficients are even integers of magnitude <=10, so the latter possibility is uniquely {100,4}. In either case some character has magnitude 10, putting D in a coset of its four-dimensional kernel. Dimension is exactly four by size, and each T_x is outside the hull direction. Thus every block has a four-dimensional affine hull avoiding every T_x. For r=5 these all have the same direction, already excluded by Section 2; retain both ranks in the moment test.

## 4. Exterior moments and fixed planes

For an even set S of zero sum in a binary vector space, define its second moment Q(S) in the second exterior power by coordinate coefficients sum_(w in S) w_i w_j for i<j. This is independent of translation (cross terms use zero sum; constant term uses even cardinality). It is natural under linear maps, since diagonal terms under expansion use zero sum. It is additive over disjoint unions (also over multisets mod 2).

For a six-point zero-sum set in its four-hull, translating one point to zero gives four independent vectors and their sum. Its second moment in that basis has all off-diagonal coefficients one, with associated alternating matrix invertible (I+all-ones in dimension four). The same holds for a heavy ten-set by projection along T_x, where it is the complement of a light set. A full affine four-flat has zero moment. Thus each Q_t has alternating rank four and the column space of its alternating matrix is its hull direction, excluding all T_x.

The high-bin complement relation requires for every edge (t,u,x)

    (Q_t+Q_u) wedge T_x = 0.                    (H)

Indeed their moments have equal images in the second exterior power of W0/<T_x>. The kernel of the projection consists of T_x wedge W0, equivalently bivectors with wedge product with T_x zero.

At low y let U=A(K_y). The 6/10 row of the high frontier has dim U=3 and projected constituent fiber weights 4 and 8. In the four cosets of H/U, the forbidden counts are 4,4,12,12, so the first constituent projects onto all four cosets, the other onto two. Every coset contains an even number of types (two heavy or one heavy and three light), verified for all 24 possibilities in the checker. Evaluation of W0 at y is injective, so each coset of W0(y) can be identified with W0 by translation. Each isolate block has even size and zero sum, so its moment is unchanged by that translation; the moment of the complete coset is zero. The first constituent contributes an affine plane in every coset, all of the same direction R_y pulled back into W0. The optional second contributes an affine three-flat, of zero moment. An affine plane's moment is its nonzero decomposable bivector. Therefore the four bin sums satisfy

    sum_(t in C) Q_t = B_y   for every C in H/U, (L)

where B_y is the bivector of R_y.

For any fixed twelve-tuple of moments call a plane possible if its bivector arises in (L) for some one of the 24 candidate U. An actual matching needs at least one possible plane. If it has only one possible plane R, then R(y) lies in one true constituent for every low y. Each local restriction R->End(E_i), T->delta_i^(-1) pi_i T|E_i, is injective: nonzero T in W0 is injective on the low four-space E_i (all its nonzero inputs are low), so cannot map it into S_i of dimension three. The generalized fixed-two-direction obstruction in the 2/14 theorem then excludes R, whether or not its matrices are nonsingular on high inputs.

## 5. Exact calculation

The checker performs exact binary linear algebra in dimension five. It enumerates all rank-four/five nonconstant T patterns up to invertible W0 coordinates. For five distinct T choose the collapsed Fano line and a relation space of dimension zero or one (only an even weight-four relation is possible). For seven distinct T enumerate relation spaces of dimension two or three with all nonzero words of weight four or six. This is exhaustive: parity makes every relation even; distinctness forbids weight two; rank below four cannot have five distinct vectors in one parity half. A relation space determines the labeled generators up to coordinate change, which can extend to all W0. Counts: 35,7,30,175.

For each pattern solve (H) on 120 bits with Q_0=0, representing subtraction of a common bivector. High equations and low bin sums are invariant under that subtraction because each bin has even type count. Nullity at most three. Enumerate every solution and candidate U, retaining nonzero decomposable possible planes. Restore a common Q_0 by enumerating the 868 rank-four bivectors in dimension five. Check rank four and exclusion of every T_x from every resulting Q_t's hull. This includes every genuine moment tuple; actual isolate blocks need not be reconstructed.

| Distinct T | Span rank | Kernel patterns | Moment tuples with at least one possible plane and all rank/hull tests |
|---:|---:|---:|---:|
| 5 | 4 | 35 | 480 |
| 5 | 5 | 7 | 0 |
| 7 | 4 | 30 | 0 |
| 7 | 5 | 175 | 0 |

All 480 survivors have exactly one possible plane and two hull directions. Hence the fixed-plane test excludes every survivor. This proves (iii).

## Subsequent result

The [complete nonconstant theorem](binary-seven-s5-ten-nonconstant-agent33.md) excludes all nonzero common sums as well. The present theorem is a retained analytic and zero-sum step of that proof. Only the constant-kernel 6/10 branch remains.

## Scope

Constant high kernels, nonzero-sum configurations, other weight profiles and unrestricted one-high matching existence remain open. Independent review and scoped novelty assessment pending.
