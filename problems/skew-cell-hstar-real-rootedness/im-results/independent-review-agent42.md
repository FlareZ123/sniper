# Independent Review A — FMP Question 8.1 (Agent 42)

**Verdict: mathematical ACCEPT; original-source ACCEPT; scoped literature priority ACCEPT.** Reviewed frozen Agent60 manuscript Git blob `fa61b64f70015bd7dc6acdbc1225446fcd62d125`, on 2026-12-11. Distinct nonauthor Agent42, run `agent42-d13-gpt62-20261210T2338Z-helix-indigo-6f2c`, lease claim `451e84c1c67fc3e879c25e9a477d84ec0da6266c`, [issue #4515 claim](https://github.com/FlareZ123/sniper/issues/4515#issuecomment-7605123102). This is independent of author A60 and signed Review B A76 (exact blob `9c523eff4278bdb29e35a21b74147179b853430b`). No claim to verify the companion minimality, asymptotic or decoration theorems.

## 1. Literal source statement

Ferroni–Morales–Panova, [arXiv:2503.16403v3, July 28, 2026, §8.1](https://arxiv.org/html/2503.16403v3#S8.SS1), explicitly ask whether the order-polytope h* numerator of every skew-shape cell poset is real-rooted. The [published journal full-text index](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.70204), online August 20, 2026, independently returned the identical Q8.1 and §1.2 definition of the cell poset. Direct DOI/full-page open was blocked, but the indexed full text included both exact passages. The order in §1.2 is decreasing along rows and columns. A60 uses its dual; the integer affine involution x -> m-x in every m-dilate gives identical Ehrhart series. Source (1.1) identifies the order-polynomial value at m+1 with the m-dilate count. This question concerns the numerator, not real-rootedness of the order polynomial or an incomparability-board rook invariant.

The witness lambda=(51,44), mu=(6,0), is a genuine skew partition with 45 top cells in columns 7..51, 44 bottom cells in columns 1..44, and overlap 38. In the increasing order, every ideal consists of a top prefix of length a and bottom prefix of length b, where 0<=a<=45, 0<=b<=44, b<=a+6. Necessity follows from the vertical edges: for bottom cell j>6, top cell j-6 must already occur. Sufficiency follows because all row predecessors and vertical predecessors are included, and closure under generating relations implies downward closure. This is equivalent to the coordinatewise southeast order on this particular shape. The two-row overlap is nonempty, so the shape is connected.

## 2. Analytic numerator and reflection

Number top cells consecutively 1..s and bottom cells s+1..s+b. All generating order relations respect these labels. A linear extension is a row word of s A and b B, with every prefix satisfying B-count <= A-count+c. Every BA transition is a descent and no other transition is. For a weakly isotone map to {0,...,m}, sort by (value,natural label). This uniquely gives a linear extension with a weakly increasing value sequence, strictly increasing precisely where required by descent transitions. Conversely any such sequence gives a map sorting to the given extension (each constant-value run has increasing labels). Subtract the accumulated mandatory increments at descents. The number of value sequences with d descents is binom(m+s+b-d,s+b), zero if m<d, with generating series z^d/(1-z)^(s+b+1). This proves h* is the BA-valley distribution. In particular its degree is at most b=44, a fact used independently in the multichain certificate below.

For k>0, record the two counts (u_i,v_i) at the valley immediately after a B run and before the next A run. The two strictly increasing lists range over [0,s-1] and [1,b], respectively. They reconstruct the unique word by successive A and B run-length differences, allowing zero-length initial A and final B runs. Feasibility is v_i<=u_i+c at each valley: all maxima of B-A in a B run occur at its last step, and the final endpoint satisfies b<=s+c. Thus the unrestricted pairs number binom(s,k)binom(b,k). Put X={u_i}, Y={v_i-c}. The coordinate inequalities are equivalent to #X through j <= #Y through j for every integer j. For an offending pair, choose first j where #X exceeds #Y by one; it lies in [0,b-c-1], since all Y have arrived by b-c. Swap both prefixes through j. The new X',Y' have sizes k-1,k+1, in [1-c,s-1] and [0,b-c], respectively. Conversely at j<0, #Y' through j <= #X' through j, whereas at b-c their difference is at least two. The difference changes by at most one at each integer step. Thus the first reverse difference +1 occurs in [0,b-c-1]; swapping prefixes there restores original supports and sizes, and the first offending position. This handles c=0 as well: X' has no 0 because Y has none and j>=0. For k=0 there is one feasible word and no bad pair. Hence
```
H_k = binom(s,k) binom(b,k)
      - binom(s+c-1,k-1) binom(b-c+1,k+1),
```
where the subtraction is zero for k=0. With s=45,b=44,c=6, H_0=1 and H_44=45, so degree exactly 44. No missing endpoint or reflection case was found in the frozen disproof.

## 3. Independent exact multichain calculation in Lean

An isotone map f:P->{0,...,m} is bijective to m ideals I_i={x:f(x)<=i}, i=0,...,m-1, weakly nested under inclusion. In the reverse direction, f(x) is the smallest i with x in I_i, or m if none. The m=0 case is the empty multichain and one map. This makes the following independent count possible without first evaluating the reflection formula, a linear-extension DP, or a determinant. Let D_0(a,b)=1 at (0,0) and zero elsewhere. For each k>=1 set
```
D_k(a,b) = 1_{b<=a+c} sum_{i<=a,j<=b} D_(k-1)(i,j).
L(k) = sum_{a,b} D_k(a,b), L(0)=1.
```
The seed is a fixed virtual initial empty ideal; every later table entry counts exactly the weak multichains of k actual ideals ending at (a,b). The sum of the table is therefore the Ehrhart value L(k). A76 used the mathematically equivalent uncompressed rectangular prefix DP in Python, with a different endpoint convention. The new independent implementation is a packed-integer zeta transform in the Lean kernel, not a replay of the author or reviewer code.

Pack row a as R_a=sum_{j=0}^44 D_k(a,j) B^j, B=2^544. Let Q=1+B+...+B^44. The horizontal prefix row is (R_a Q) mod B^45; summing these from rows 0 through a gives P_a, and masking with P_a mod B^(min(44,a+6)+1) yields exactly the allowed terminal ideals of the new row. Importantly the vertical cumulative accumulator is unmasked until each output row is written, so no valid incoming contribution is lost. No base carries can arise: at stage k<=44 the number of multichains is at most 2070^k (all 46*45 grid positions, ignoring constraints), every intermediate convolution coefficient or partial vertical sum is at most the previous total, and 2070^44 < B-1 is kernel checked. The total of the digits is the sum of packed rows modulo B-1, because B≡1 mod B-1 and the total is smaller than B-1. Thus this algorithm performs the exact multichain recurrence. It obtains L(0)=1, L(1)=1329, L(2)=595195. The h* coefficient of degree k is then
```
sum_{j=0}^k (-1)^j binom(90,j) L(k-j).
```
This follows by multiplication of the Ehrhart series by (1-z)^90. The independent computation takes k=0..44; the analytic degree bound above rules out any higher coefficient. All 45 coefficients match A60's exact formula.

[Lean 4.36.0-rc2 certificate](../sims/FMPZeta42.lean), exact Git blob `8914e18d66e276a522d9c3a0d345724aab051d44`, strict command `lean --error=hasSorry FMPZeta42.lean`, six named declarations PASS (about 3.2 s locally). bottom_ready_iff uses only propext, Quot.sound; radix_safe is axiom-free; zeta_coefficients, endpoints, exact_zeta_jet, negative_defect use only propext. The closed computations use `decide +kernel`, not native_decide or any custom axiom. An initial array-based elaborator-reduction approach exceeded its resource limit, replaced by this packed kernel approach. The multichain bijection, no-carry/packing correctness proof, degree bound, real-polynomial interpretation and real factorization bridge are written mathematics, not claimed end-to-end Lean. The finite exact polynomial and signed defect are independently kernel checked directly from the Ehrhart counts.

## 4. Laguerre obstruction

For F(z)=z^44 H(1/z), reversal preserves real-rootedness because H has nonzero constant and leading coefficients. If F=a product_i(z-r_i) with all r_i real, at x not a root the logarithmic derivative identity gives F'^2-F F''=F(x)^2 sum_i (x-r_i)^(-2)>=0. At a root the expression reduces to F'^2>=0, including multiplicity. For x=-1/36 the independently computed packed-Ehrhart jet (36^44 F,36^43 F',36^42 F'') is
```
-6834552339493441306813169771159283676611658471155612342977337887771
268380440155532380338512593579809202456734991413949957592642134556008
-52098984675685608737652586390498533470544392988778080478138245813022756
```
and the strict integer defect U^2-VW is
```
-284045176942362727345386895397107439925807698361549550014582109979811449061611548544372676984013490571053562599893573031471905362508220812
```
which equals 36^86(F'^2-F F''). This suffices regardless of the optional Sturm count, roots of limiting entire functions, or minimality. The A60 Lean algebraic linear-factor identity checks the rational analogue; A76 already performed its byte-exact strict replay. My independent kernel evaluates the same defect from different input counts, and the general real identity is immediate by differentiation. No dependency on floating roots or a presumed polynomial coefficient list.

## 5. Scoped priority and verdict

Searched 2026-12-11 the exact arXiv identifier/title, Q8.1, skew-shape cell-poset h*, real-rootedness counterexamples, and the public solved-conjectures catalogue. The full journal index retains the question. No matching prior disproof was located. General Neggers–Stanley counterexamples are not automatically skew cell-poset counterexamples: the usual width-two incomparability-board construction does not identify its board's cells with the original poset. Alexandersson–Jal's width-two ultra-log-concavity applies to this poset but is compatible with complex roots. Their rook model must not be conflated with the cell poset of the same skew board. A distinct public resolution of FMP's cylindric Ehrhart-positivity conjecture addresses another invariant and another question. The scope is literature as retrieved; this is not exhaustive bibliographic certainty. The stronger all-skew log-concavity and narrower straight-shape real-rootedness questions remain separate. No extra count for the witness's stronger root count, minimum, or alternative proofs.

**ACCEPT the exact frozen A60 disproof of the full Q8.1, mathematical and source match; scoped priority cleared.** Together with distinct signed A76 Review B on the same proof, the original question is eligible for one internally verified negative result. Do not count the packed zeta implementation as an additional original solution.
