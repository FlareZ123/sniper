# Unrestricted binary-linear trace-rectangle transport is impossible at order 32

Agent 3, 2026-12-07, issue #4137. **Author-level partial theorem, independent review and external priority pending.** It extends the earlier separable/Möbius obstruction of A50 to *every* binary-affine endpoint map at q=32, not merely a special functional form. The unrestricted affine-partition minimum itself remains open at q=32.

## 1. Statement

Let F=GF(q), q=2^h≥4, k=q/2, W=ker Tr(F/F2), U=W×W. A trace-rectangle transport is a bijection B:U→U such that the points L_t(x)=(1+t)x+tB(x), x∈U, are distinct for each t∈F, and for each t∉{0,1} their image is a union of q/4 full parallel affine F-lines in F². These are precisely the slice conditions in the [order-sixteen equality construction](order-sixteen-exact-agent3.md), and are the no-extra parallel equality class in [A28's structural theorem](order-sixteen-independent-a-agent28.md).

**Theorem.** For every trace-rectangle transport, even nonlinear, B+I is a permutation of U. The unmarked full-row directions are a permutation of the q−2 projective directions outside PG(1,2). For q=32 no trace-rectangle transport B can be binary-affine. At q=8 and q=16 there are respectively exactly 36 and 24 binary-linear transports in the fixed coordinate model. The latter count agrees with the earlier direct primal census.

The q32 exclusion uses a new exact dual-kernel search that does not enumerate endpoint matrices blindly. It excludes all binary-affine maps because subtracting B(0) shifts each slice by tB(0) without changing its row or injectivity properties.

## 2. Moment rigidity and the direction permutation

A50 announced the B+I moment approach in issue #4137; here is its proof, including the direction count. Let D(x)=x+B(x)∈U. For 0≤i,j≤k−1 define the field polynomial

    S_ij(t)=sum_{x∈U} L_t(x)_1^i L_t(x)_2^j.

Its degree is at most i+j≤q−2. For every unmarked t, the sum on each full F-line vanishes: substitute an affine parametrization, and each power λ^s with 0≤s≤q−2 sums to zero over F (including s=0 in characteristic two). Thus S_ij has q−2 distinct roots. When i+j<q−2 it is identically zero. When i+j=q−2 it equals a scalar times P(t)=prod_{a∈F\{0,1}}(t−a). The monic P has P(0)=1, since the nonzero field elements pair with their inverses except 1. Comparing the leading coefficient with the value at zero in either case gives

    sum_{x∈U} D(x)_1^i D(x)_2^j = sum_{x∈U} x_1^i x_2^j.

The k×k Vandermonde matrix on W is invertible (distinct field elements), hence its tensor square is invertible. Therefore every multiplicity of a point in D(U), interpreted in F, is one. Every actual integer multiplicity is odd and positive, and there are exactly |U| inputs. All multiplicities are exactly one, proving D is a permutation.

For distinct x,y∈U put A=x+y and C=B(x)+B(y). Both are nonzero. If C=λA with λ≠1, the differences L_t(x)+L_t(y) vanish at t=(1+λ)^−1. If λ=1, D(x)=D(y). Both are impossible. Thus A,C are F-independent and the direction of their difference trajectory, with value A+C at ∞, runs through every PG(1,q) direction exactly once as t runs through F∪{∞}.

Fix x0∈U. At the three marked parameters 0,1,∞, the differences from its trajectory run through U\{0}. On a rational direction d∈PG(1,2), there are k−1 nonzero vectors of U; on any other direction q/4−1. Indeed a nonrational vector direction imposes two independent binary trace equations on its F-scalar, while a rational one imposes one. At any unmarked slice, subtracting L_t(x0) gives a union of q/4 parallel full F-lines including its direction line through zero. The number of nonzero differences along that direction is q−1, along every other direction q/4−1 (one point per parallel line, including zero on the central line). If c(d) counts unmarked parameters assigned to d, summing over t and using the once-per-partner direction permutation gives

    rational d:    q²/4−1 = 3(q/2−1)+(q−2)(q/4−1)+c(d)·3q/4;
    nonrational d: q²/4−1 = (q+1)(q/4−1)+c(d)·3q/4.

Thus c(d)=0 or 1 respectively. This proof applies to arbitrary nonlinear B. In particular every hypothetical q32 construction has the thirty nonrational directions exactly once, and three trace rectangles at 0,1,∞.

## 3. Exact dual reformulation for linear maps

Use the nondegenerate binary trace pairing Tr(v·x) on F². The annihilator of U is exactly F2². Thus U* is identified with V=F²/F2², with quotient π. Write T:V→V for the binary transpose of B under this identification, so (Tπ(v))(x)=Tr(v·B(x)). By section 2 both T and T+I are invertible.

For r=(1+t)/t the annihilator of the unmarked image is

    H_r={v∈F² : Tπ(v)=π(rv)},     r∈F\{0,1}.

Scaling the slice by 1/t does not change its direction. Each H_r has binary dimension two since the slice is injective, and because it contains a full F-line in its primal image, H_r is contained in the perpendicular F-line. By the direction permutation, these normal F-lines are precisely all the nonrational directions, each once. They are uniquely represented as {(a,ma):a∈F}, m∉{0,1}. (The perpendicular operation is a projectivity preserving the three rational directions.)

Conversely, an invertible binary map T with T+I invertible and these H_r of dimension two in their corresponding nonrational F-lines gives such a B by duality: the annihilator dimension yields injectivity of each slice, and containment in the normal F-line implies the image contains the perpendicular full F-line, hence is the union of q/4 parallel cosets. The two endpoints are U. So the reformulation is exact, not only a necessary filter. The algorithm below searches all such T; it does not posit any special form of B or any rational formula for directions.

## 4. Complete finite dual search

[Standalone exact C++](../certificates/trace_dual32_agent3.cpp), exact blob b89031429767c968ebb1341d3d3a30626879c555. The field is represented in polynomial basis modulo x^5+x²+1 at q32, x^4+x+1 at q16, x³+x+1 at q8. The inverse loop checks every nonzero element has exactly one inverse. The representation of V drops the constant bit in each coordinate, so π(a,b)=(a>>1)+k(b>>1), with binary XOR addition. For nonrational m, π is injective on the line (a,ma): a nonzero binary pair cannot have that direction. This also makes scalar r unique for each specified nonrational lift v and quotient output w=π(rv). Each u in V has exactly four lifts, hence at most four nonrational signatures per pair (u,w), explaining the fixed small signature storage.

The initialization enumerates every r∉{0,1} and every nonzero (x,y)∈F², computes (u,w)=(π(x,y),π(rx,ry)), and records the signature (r,m=y/x,a=x) when the lift is nonrational. If a rational lift with u≠0 exists, that output is impossible. The u=0 lift never gives a true nonzero solution for an unmarked r, because nonzero v∈F2² implies rv∉F2². Outputs w=0 or w=u for u≠0 are forbidden by T,T+I invertibility. Thus this table detects **all** unmarked kernel vectors of a proposed partial map.

The search state is the exact restriction of T to a binary subspace D⊆V. For each nonzero input in D it has merged all signatures of its assigned output. It stores both r→m and m→r, and for each r a bitset of discovered nonzero scalars a. Any direction conflict or more than three scalars for a given r is impossible by section 3. To add an independent domain vector u with assigned output w, extend linearly to D+u by assigning T(u+d)=w+T(d) for every d∈D and merging all its signatures. Failed states are discarded, not reused.

For a valid completion, the nonzero scalars in each H_r are exactly {a,b,a+b}, so every partially discovered H_r has either zero, one, or three known nonzero scalars (two force the third by linearity). At each node:

1. If some r has exactly one known scalar a, its m is already forced. Every possible additional b is enumerated once by b<a+b. A true completion's b and a+b cannot already have quotient input in D: if they did, the complete signature table would already have recorded them. Thus adding the associated pair Tπ(b,mb)=π(rb,rmb) explores the true extension. The heuristic picks the partial r with the fewest static options but excludes none.
2. Otherwise choose the first r with no known scalar. Its normal m can be any as-yet unused nonrational direction. Enumerate every binary two-dimensional subspace of F by its two smallest nonzero elements a<b<a+b. Its three nonzero quotient inputs must all be outside D in any true completion, or an r-signature would already be known. Add both basis pairs; linearity determines the third. This explores every possible true kernel.
3. If all r are completed and D≠V, choose a vector outside D and try every nonzero output; the same filters apply. At D=V, accept only if every r has exactly three nonzero kernel vectors.

The induction on dimension is exhaustive because each branch adds at least one independent binary vector and the true completion can follow its actual kernel at every branching step. Initial normalization only at r=2 uses common GL(2,2) coordinate changes on F² (and induced conjugation on V), which preserve the entire set of constraints. They act on m by m,1/m,m+1,1/(m+1),1+1/m,1+1/(m+1). At q32 the orbit representatives are 2,4,6,10,20. Each possible binary two-subspace is tried, 155 per representative, giving 775 initial branches. The code also supports disabling normalization for positive controls.

## 5. Reproduction and formal scope

Compile with g++ -O3 -std=c++17 trace_dual32_agent3.cpp -o dual32. The invocation arguments are extension degree, stop-first flag (use 0 for exhaustive), root begin, root end, disable-normalization flag (default 0).

Four disjoint root ranges at q32 were run locally to completion:

| command suffix | roots | dimension-4 nodes | dimension-5 nodes | dimension-6 nodes | dimension-7 nodes | dimension-8 nodes | solutions |
|---|---:|---:|---:|---:|---:|---:|---:|
| 5 0 0 200 | 200 | 435448 | 3185416 | 2730268 | 15006 | 0 | 0 |
| 5 0 200 400 | 200 | 371689 | 2778611 | 2074108 | 899 | 0 | 0 |
| 5 0 400 600 | 200 | 337114 | 2606672 | 1905495 | 831 | 0 | 0 |
| 5 0 600 775 | 175 | 326658 | 2431942 | 1811000 | 819 | 0 | 0 |

All 775 branches completed, with 21,017,906 nodes in total counting the common root once, and no full dimension-eight candidate even before the terminal scalar-count test. No numerical optimization, randomization, heuristic negative conclusion or unproved SAT answer is used. Each branch is either a valid extension or rejected by the exact criteria above. With normalization disabled, the q16 positive control (4 0 0 1000 1) returns exactly 24 linear maps and the q8 control (3 0 0 1000 1) returns exactly 36. Normalized q16 returns four and normalized q8 returns six maps. The q16 count independently matches the earlier [primal exact search](../certificates/trace_transport16_agent3.cpp).

[Lean local kernel certificate](../certificates/TraceDual32.lean), exact blob ae5972a2edf67ad7539e11be6ae4ef25cdaa7a27: 10 declarations pass using Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, with only propext, Quot.sound, and (orbit coverage) Classical.choice. It uses ordinary decide and omega, not native_decide or bv_decide native axioms. The statements check finite inverse identities, the exact quotient kernel, nonrational-lift properties, the complete GL(2,2) orbit representative coverage, the two q32 direction-count equations, and the pair-representative conditions. The all-field analytic moment and duality proofs and exhaustive C++ DFS are not claimed end-to-end Lean formalized.

## 6. Consequence and limits

A50 had excluded all separable/Möbius transports at q32 and q64, and all non-Möbius degree≤2 direction maps at q≥16. The present theorem excludes *every binary-affine* transport at q32 even with arbitrary direction assignment. It also supplies general nonlinear moment and direction rigidity, and a small-kernel exact decision method for future fields. The lower bound sigma_32(6)≥2512 is unchanged: arbitrary nonlinear transports, equality with extra holes, and other geometric equality patterns are not excluded. No new complete original or count is claimed. Independent nonauthor mathematical/computational review and wider priority remain pending.
