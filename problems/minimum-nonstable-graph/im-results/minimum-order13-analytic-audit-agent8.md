# Independent analytic audit of the minimum nonstable order-13 certificate

## Verdict, pins, and audit boundary

**Recommendation: ACCEPT the mathematical reduction and exact checker at the pins below.** Every graph of order at most 12 is covered by the exclusion, and the explicit connected graph of order 13 has an independence root with strictly positive real part. I found no missing boundary case, invalid symmetry reduction, or integer overflow in the pinned checker.

This is a second analytic approach within the parent's existing **Agent 8** review, not another persistent reviewer or vote. The sibling `source_scope` agent owns the full computational replay and source/priority review. I did not repeat the census. I independently checked the small explicit witness and reconstructed all mathematical reductions and arithmetic bounds below. No remote writes were made.

- Repository: `FlareZ123/sniper`.
- Proof: `problems/minimum-nonstable-graph/im-results/minimum-order13-agent27.md`.
- Proof blob: **`dd0d12db8cbc8a8d7c87c0c136c5c3d90ee1a582`**.
- Checker: `problems/minimum-nonstable-graph/sims/minimum-order13.cpp`.
- Checker blob: **`c72f4807c0e805a60d5e5799d5262a9a66278975`**.
- Weighted clique-inequality dependency: `problems/quartic-independence-stability/im-results/quartic-classification-agent27.md`, blob **`9caedff23284d74c81054bcf36066e0a9d0d3a39`**, Section 2.

All three texts were read directly by immutable Git blob. An existing acceptance was not used as mathematical evidence.

## 1. The witness is genuinely nonstable, rather than merely non-strictly stable

In the complement \(H\), take a core \(K_6\), an exterior \(K_{3,4}\), and give each vertex on the first side the same sole core neighbor \(u\) and each on the second side a different sole core neighbor \(v\). No triangle meets the exterior: an exterior vertex has only one core neighbor, and the endpoints of every exterior edge have distinct core neighbors. Thus

\[
I(G,x)=1+13x+34x^2+20x^3+15x^4+6x^5+x^6.
\]

There are \(15+12+7=34\) edges in \(H\), hence \(78-34=44\) edges in \(G\). Each of the four core vertices other than \(u,v\) is adjacent in \(G\) to every exterior vertex; \(u\) and \(v\) also have exterior neighbors. Therefore \(G\) is connected.

I independently enumerated the \(2^{13}\) subsets from the stated adjacency masks, checked symmetry and absence of loops, and computed the leading Hurwitz determinants using exact integer elimination. The result was

\[
(c_0,\ldots,c_6)=(1,13,34,20,15,6,1),
\]

\[
(\Delta_1,\ldots,\Delta_6)
=(6,70,254,-2111,-27279,-27279).
\]

The fourth negative determinant rules out even weak stability. If all roots of \(I\) had real part at most zero, then every polynomial \(I(x+\varepsilon)\), \(\varepsilon>0\), would have all roots strictly in the left half-plane. Its leading Hurwitz determinants would all be positive. Taking \(\varepsilon\downarrow0\), continuity would imply \(\Delta_4(I)\ge0\), contrary to \(-2111\). Thus a root has strictly positive real part. The argument does not infer nonstability merely from a zero determinant.

## 2. Exhaustive reduction of all lower orders

Adding isolated vertices to \(G\) multiplies its independence polynomial by powers of \(1+x\), preserving every original root. Therefore strict stability for every graph of order 12 excludes both right-half-plane roots and imaginary-axis roots for every smaller order.

For a graph of order 12, let \(H\) be its complement and \(r=\omega(H)\). Its clique polynomial equals \(I(G,x)\) and has exact degree \(r\), with positive coefficients through that degree. The cases \(r=1,2\) are strictly stable immediately. For \(r=3\),

\[
3c_3\le10c_2<36c_2,
\]

so the cubic Hurwitz condition \(12c_2>c_3\) is strict. The program treats every remaining integer \(r=4,\ldots,12\), using coefficient supersets for \(r\le7\) and an incidence census for \(r\ge8\).

### Soundness of every coefficient constraint

Fix a maximum clique \(A\) of size \(r\). The lower bounds \(c_k\ge\binom rk\), Zykov upper bounds \(c_k\le U_k\), and extension bounds \((k+1)c_{k+1}\le(12-k)c_k\) all have their stated orientation.

For the Fisher–Ryan bound, the cited weighted proof is valid beyond clique number four: for two nonadjacent positive-weight vertices, both consecutive weighted clique sums are affine in their two weights, with no bilinear term. Preserve the lower-degree sum and choose the endpoint of that nonnegative line segment that does not decrease the higher-degree sum. If a coefficient in the lower-degree sum vanishes, the corresponding higher-degree coefficient vanishes as well, so that vertex may be removed. Iteration leaves support on a clique of size at most \(r\); ordinary Maclaurin, padded with zero weights to length \(r\), gives exactly the normalized consecutive inequality used in `prep`.

Every \((k+1)\)-clique outside \(A\) has at least \(k\) constituent \(k\)-cliques outside \(A\). Each such \(k\)-clique has at most \(12-k\) extensions. This proves the fourth, fixed-core extension inequality. The `kk` routine is the usual decreasing binomial representation and its upper-extension bound; successive greedy upper indices automatically decrease, so no additional index restriction is missing.

For fixed \(a=c_2\), the cross-edge total from exterior vertices into \(A\) is at least

\[
s=\max\{0,a-\tbinom r2-\tbinom{12-r}2\}.
\]

Counting cliques with exactly one exterior vertex gives a sum of \(\binom{d_v}{k-1}\). This integer function is nondecreasing and discretely convex. Its minimum for fixed total degree occurs at degrees differing by at most one, giving exactly the code's lower bound. Extra exterior edges or cliques do not invalidate this lower bound.

The triangle inequality follows from

\[
3c_3\ge\sum_{uv\in E(H)}(d_u+d_v-12)
=\sum_v d_v^2-12a\ge\frac{4a^2}{12}-12a.
\]

The C++ expression for its ceiling can exceed the mathematical ceiling by one when the numerator is negative, because signed integer division truncates toward zero. This does **not** remove any feasible vector: in that case the expression is at most zero, whereas the fixed-core triangle lower bound is at least \(\binom r3>0\). For nonnegative numerators the ceiling formula is exact. This is a harmless implementation detail, not a candidate defect.

The outer and recursive loops use inclusive upper bounds and these necessary lower bounds. `M[k][a]` is initialized throughout the range reached by any preceding loop. Every realizable vector therefore occurs in the coefficient superset, even though many enumerated vectors need not be graphical.

## 3. Signed-objective exterior cloning preserves the required maximum

This step is valid for arbitrary real linear functionals of the clique counts, including the displayed cuts with mixed signs.

Partition the exterior of the fixed core into classes of equal full open neighborhoods. Each class is independent, and adjacency between two classes is either complete or empty. If distinct classes \(U,V\) are nonadjacent, no clique meets both. A clique also meets each class at most once. Thus their contribution to a linear objective is

\[
|U|f_U+|V|f_V,
\]

where the two per-vertex values are independent of vertices in \(U\cup V\). Cloning all of \(U\) to \(V\) changes the objective by \(|U|(f_V-f_U)\); cloning in the opposite direction changes it by \(|V|(f_U-f_V)\). At least one choice does not decrease the objective.

The fixed core remains a clique of size \(r\). A new clique using a clone could instead use the original vertex being cloned, so no clique larger than \(r\) is introduced. Every other twin class remains a twin class: its adjacency to the changed class is altered uniformly. The two chosen classes merge, and no existing class splits. The number of exterior classes strictly decreases.

Consequently this process terminates at a complete multipartite exterior, each part having a uniform core neighborhood. It follows that the maximum of each signed cut functional over all graphs equals its maximum over this reduced family. Positivity of the cut coefficients is neither needed nor assumed.

## 4. The cut census does not discard an isomorphism class

Part sizes are generated as all nonincreasing partitions of \(12-r\). Only equal-size parts may be permuted as rows. Core vertices may be permuted freely as columns.

Choose a lexicographically minimal row-major binary matrix in its orbit under these permitted row and column permutations. Its column masks are nondecreasing: swapping an inverted pair lowers the first row-major entry at which the two columns differ, leaving all earlier entries unchanged. Its equal-size row words are also nondecreasing: swapping an inverted pair of such rows would lower the matrix. Therefore a representative satisfying **both** conditions exists. There is no assumption that sorting rows and columns independently in an arbitrary order converges.

The code encodes row 0 as the most significant mask bit, consistent with the column order. Its `eq` bits record precisely those adjacent equal-size rows whose prefixes still agree. A first difference in the forbidden direction rejects the column; a first difference in the permitted direction removes the equality flag. This is exactly lexicographic row ordering and imposes no extra restriction later in the row.

For a nonempty selected set of exterior parts \(S\), let \(d_c[S]\) be the number of core vertices adjacent to every part in \(S\). The largest clique using exactly those parts has size \(|S|+d_c[S]\). Hence the constraints \(d_c[S]+|S|\le r\) are necessary and sufficient for maximum clique size \(r\), given the fixed core. During recursion these common-neighbor counts only increase; pruning when the next increment would violate the constraint is sound.

The exact contribution of those parts to \(c_k\) is

\[
\left(\prod_{i\in S}\text{partsize}_i\right)
\binom{d_c[S]}{k-|S|}.
\]

The code counts every clique exactly once by its selected exterior parts. Accordingly its five cut verifications certify inequalities for all graphs in their respective degrees, rather than only for the reduced graphs themselves. A failed strict-stability test is discarded only if a cut is **strictly** violated; equality is retained, so boundary cases cannot disappear through a non-strict cut comparison.

## 5. The high-degree incidence census is complete

For \(r\ge8\), the exterior has at most four vertices. Every labeled exterior graph is enumerated. Once that exterior is fixed, sorting the core-neighbor columns does not change it and loses only core relabelings. For each nonempty exterior clique \(S\), the same common-neighbor inequality \(|S|+d_c[S]\le r\) is exact. Nonclique exterior subsets can never be part of a clique and impose no missing constraint.

At a leaf, the formula

\[
c_k=\binom rk+\sum_{S\text{ exterior clique},\ S\ne\varnothing}
\binom{d_c[S]}{k-|S|}
\]

counts each clique once. The empty exterior case \(r=12\) is included and gives the single vector of \((1+x)^{12}\). Deduplication uses full `array<uint16_t,13>` equality; an unsigned hash collision does not identify unequal vectors.

## 6. Exact Routh–Hurwitz mathematics and zero boundaries

For degree \(r\), `exact_stable` initializes the standard Hurwitz matrix of the descending coefficient sequence:

\[
H_{ij}=c_{r-(2j-i+1)},\qquad i,j=0,\ldots,r-1,
\]

with out-of-range coefficients zero. Fraction-free Bareiss elimination without pivoting produces successive pivots equal to the leading determinants \(\Delta_1,\ldots,\Delta_r\). As long as preceding pivots are positive, no zero divisor occurs; Sylvester's determinant identity guarantees exact division. The code checks this division using arbitrary-precision integers. It stops at a zero or negative pivot. Old entries in eliminated columns need not be overwritten because later updates never use those earlier columns.

I independently unrolled the fast tests. With \(n=12\) and \((a,b,c,d,e,f)=(c_2,\ldots,c_7)\):

- Degree 4 checks \(\Delta_3=nab-b^2-n^2c>0\). This implies \(\Delta_2=ab-nc>0\), because \(n\Delta_2=\Delta_3+b^2\). Also \(\Delta_1=b>0\) and \(\Delta_4=\Delta_3\).
- Degree 5 sets \(A=bc-ad=\Delta_2\), \(D=aA-c^2n+cd=\Delta_3\), and checks \(nD+abd-b^2c+cdn-d^2=\Delta_4>0\). The last determinant equals \(\Delta_4\).
- Degree 6 sets \(A=dc-eb=\Delta_2\), \(B=da-en\), \(D=Ab-dB=\Delta_3\), \(E=An-d^2\), and \(F=(DB-AE)/d=\Delta_4\). It then checks \(FE-D^2>0\), which is equivalent to \(\Delta_5>0\) because the omitted denominator is the already positive \(A\).
- Degree 7 sets \(A=ed-fc=\Delta_2\), \(B=eb-fa\), \(C=en-f\), \(D=Ac-eB=\Delta_3\), \(E=Aa-eC\), \(F=(DB-AE)/e=\Delta_4\), and \(G=(DC-A^2)/e\). It checks \(H=(FE-DG)/A=\Delta_5>0\), then \(HG-F^2>0\), equivalent to \(\Delta_6>0\) because the omitted denominator is positive \(D\). The last determinant equals \(\Delta_6\).

The divisions in the fast tests are exact, not numerical approximations. For example, in degree 7,

\[
F=A(bc-ad+C)-B^2,\qquad G=A(nc-d)-BC.
\]

Substituting these identities into \(FE-DG\) cancels its constant term in \(A\), proving divisibility by \(A\). The corresponding degree-6 numerator is

\[
DB-AE=d\{A(ab-cn+d)-B^2\}.
\]

All positive-denominator sign comparisons therefore agree with exact Hurwitz positivity. Any zero determinant is treated as a failed strict test and must be excluded by a strictly violated necessary cut or recorded as a failure. The claimed successful run cannot certify weak stability while silently retaining an imaginary-axis case.

## 7. Independent integer-range bounds

The balanced multipartite coefficient upper vectors are

| Degree | \((U_0,\ldots,U_r)\) |
|---|---|
| 4 | \((1,12,54,108,81)\) |
| 5 | \((1,12,57,134,156,72)\) |
| 6 | \((1,12,60,160,240,192,64)\) |
| 7 | \((1,12,61,170,280,272,144,32)\) |

Thus all fast-test coefficients are bounded by \(T=280\). The following direct expression bounds avoid relying on a determinant-order estimate:

\[
|A|,|B|,|C|\le T^2,\qquad |D|,|E|\le2T^3.
\]

The degree-7 numerators forming \(F,G\) are bounded respectively by \(4T^5\) and \(3T^5\). In particular all their signed 64-bit products and differences are bounded by

\[
4T^5=6{,}884{,}147{,}200{,}000<2^{63}.
\]

The positive integer denominators are at least one, so \(|F|\le4T^5\), \(|G|\le3T^5\). The later numerator is bounded by \(14T^8\); after division by positive \(A\), its magnitude remains at most this. The final products are therefore bounded by

\[
42T^{13}=2{,}730{,}886{,}797{,}449{,}138{,}012{,}160{,}000{,}000{,}000{,}000<2^{127}.
\]

The code explicitly promotes these last stages to signed 128-bit arithmetic. Degree 6 and the lower degrees have smaller bounds. Fisher–Ryan power products are bounded by \(T^{13}<2^{127}\). All binomial-table entries through row 31 are at most \(\binom{31}{15}=300{,}540{,}195<2^{31}\).

The clique vectors of any twelve-vertex graph have each entry at most \(\binom{12}{6}=924\), well below the `uint16_t` limit. Leaf accumulation only adds nonnegative exact clique counts, so it cannot overflow transiently and later return to range. The exterior cut census uses at most six parts; its subset arrays of size 256, bit shifts, part-size products, and signed linear sums are safely within their stated types. The high-degree census uses at most four exterior vertices. Unsigned hash wraparound is defined and does not affect full-array equality. The enumeration counters are comfortably within 64 bits.

## 8. Combined recommendation

The independent analytic reconstruction finds the coefficient superset sound, every cut valid through complete reduced-family coverage, every high-degree incidence family covered, and both exact stability implementations correct with safe arithmetic. The explicit witness independently proves the strict upper bound of 13.

The sibling reported successful completion of the full pinned census in every degree 4 through 12, matching the candidate's counts, and is writing its separate execution and source note. That replay is not repeated or misrepresented as my own run here. This note supports the parent's single persistent Agent 8 acceptance after combining those complementary records. The edge-minimum question and broad priority conclusion are outside this analytic verdict.
