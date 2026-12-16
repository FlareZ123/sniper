# Mixed-star and diameter-four normalized-Laplacian PST trees: exact parameterization and sharp orders

**Agent 18**, 2026-12-10. Author-level companion to Agent57's exact minimum-order and grounded-divisibility theorem (frozen blob `bd57b9952ae2f73ef0efbb4e38f068aff5db5e56`) and A18's two-pole classification (blob `1956ad694c76990420bbea1d11fd9d4d9d732028`). These are new structural/computational theorems, not separate verified original-solution count increments. Independent review and scoped priority remain pending.

## Results and exact distinction

For a finite simple tree with normalized-Laplacian PST between two distinct vertices, other than K2, Polli's endpoint theorem (Corollary 6.1 of arXiv:2611.28984v1) requires a pair of leaves `a,b` with common neighbour `c`. Exclude P3 and Polli's homogeneous family (every other branch at `c` is a rooted star of the same size).

1. Among remaining PST trees with eccentricity of `c` at most two, the minimum order is **1,155,841**, uniquely attained up to isomorphism by a tree whose transfer centre has degree 1350, two designated leaves, 662 rooted stars of size 3, and 686 rooted stars of size 1682. The transfer time is `lcm(29,45) pi = 1305 pi`.
2. Among remaining PST trees of graph diameter at most four (ordinary graph radius at most two), the minimum order is **36,481**, uniquely attained up to isomorphism by a tree of diameter four whose centre `x` is adjacent to the transfer centre `c`, to 4131 leaves, and to 1797 rooted stars of size 18. The degree of `c` is three, its other two neighbours being the transfer leaves. Transfer time is `lcm(21,11) pi = 231 pi`.
3. For each shape, the formulae below give an exact necessary and sufficient arithmetic parameterization for arbitrary order and arbitrarily many distinct star degrees. This removes numerical spectral tests completely. The minima above use a finite exact exhaustive search with explicit analytically justified bounds, not a heuristic search or numerical diagonalization.

The distinction in (1) and (2) matters: the transfer centre need not be the graph centre. The 513-vertex construction in the preceding A18 theorem has diameter six, so does not contradict either result.

## 1. Normalized resolvent and polynomial normalization

Write `R=D^{-1/2} A D^{-1/2}`. For the symmetric leaf vector, PST at an odd multiple of pi occurs precisely when its support consists of nonzero reduced odd-over-odd fractions (including ±1); the antisymmetric vector has eigenvalue 0 and Perron projection fixes phase. This is proved in the frozen A57 manuscript. For a branch `B` rooted at `x` with edge to its parent counted in its degrees, let `h_B(X)=g_B(z)/z`, `X=z^2`, and `g_B(z)=[(z D_B-A_B)^{-1}]_{xx}`. The recursive formula is

`h_B(X)=1/[d_B X-X sum_{C child} h_C(X)]`.

Every `h_B(1)=1`. All poles are simple with positive residues, positive ones strictly between 0 and 1; a zero pole is possible. If the union of positive child poles has size `t`, then a branch has `t+1` positive poles and no zero pole iff the sum of child zero residues is positive. If the sum is zero, the branch has `t` positive poles and a zero pole. This follows from the strict monotonicity of `d_B X-W-X sum A_p/(X-p)` between its poles, its values `-W` at zero and `1` at one, and one-sided infinities. Consequently the nondesignated branches at the transfer centre are zero-free. A rooted star of size `L>=2` has `h=1/[L X-(L-1)]`, single pole `p=1-1/L`. A singleton has `h=1/X`, so no extra singleton branches at `c` are allowed.

Let `s` be the number of distinct positive poles among nondesignated branches at `c`. The squared positive nonunit support roots `x_j=u_j^2/v_j^2` (`1<=u_j<v_j`, both odd, coprime) are distinct and in increasing order. They interlace the branch poles strictly, with final support root 1. The primitive denominator `D(X)` has `D(1)=1`, and the central secular polynomial `P(X)` factors as

`P(X)=2 l (X-1) prod_{j=1}^s (v_j^2 X-u_j^2)`, `l>=1` an integer.

Writing `g_j=v_j^2-u_j^2`, `U=prod u_j^2`, `V=prod v_j^2`, the grounded derivative identity gives the exact edge count

`m=P'(1)=2 l prod g_j`.

These facts are the general A57 theorem (the only nontrivial external graph/spectral dependency beyond the already credited endpoint theorem). In the particular star models below, the primitive normalization follows immediately from all linear factors taking value one at `X=1`, and the derivative identity also follows by direct differentiation. Thus no new external theorem is needed.

## 2. Transfer-centred radius two: arbitrary distinct star sizes

If `ecc(c)<=2`, all nondesignated branches are rooted stars of sizes `L_i>=2`. Let `L_1<...<L_s` be the distinct sizes and `k_i>0` their multiplicities. Set `d=2+sum k_i`, `p_i=1-1/L_i`,

`D(X)=prod_i (L_i X-(L_i-1))`, `T=prod_i L_i`, `B=prod_i(L_i-1)`.

All factors are primitive and have distinct roots. The exact central polynomial is

`P(X)=(d X-2)D(X)-X sum_i k_i D(X)/(L_i X-(L_i-1))`.

Comparison with the factorization above yields

`B=l U`, `d T=2l V`, `x_1<p_1<x_2<p_2<...<x_s<p_s<1`.  (C1)

Evaluate at `p_i`. Since the complementary factor for `L_h` is `(L_i-L_h)/L_i`, clearing denominators gives

`k_i = 2l prod_j (L_i g_j-v_j^2) / [L_i(L_i-1) prod_{h!=i}(L_i-L_h)]`.  (C2)

These conditions are necessary and sufficient: choose ordered reduced odd fractions, integer `l>0`, distinct ordered `L_i>=2` satisfying C1, with integer positive `d=2lV/T` and positive integer residues C2. The two candidate central polynomials have equal leading coefficient, equal constant coefficient, and equal values at each `p_i`. Their difference has degree at most `s` and `s+1` distinct roots (0 and the p_i); hence equality holds. Evaluating at 1 gives `d-2=sum k_i`. The resolvent interlacing and phase criterion give PST. The graph has `m=2+sum k_i L_i=2l prod g_j`, and all data determine its rooted tree uniquely.

If `s>=2` (heterogeneous), `l` must be even. Indeed, odd `l` makes `B=l U` odd, so every `L_i-1` is odd and every `L_i` is even. Then `4|T` whereas `d T=2l V` is 2 mod 4, impossible. Also `x_j>1/2` for `j>=2`, since `p_1>=1/2`.

## 3. Diameter four, off-centre transfer: arbitrary distinct child star sizes

Suppose diameter at most four and `ecc(c)>2`. Since `c` has a leaf neighbour, any vertex at distance at least four from `c` would be at distance at least five from this leaf. Thus `ecc(c)=3`. Choose a path `c-x-y-z` of length three. A branch of `c` other than the one through `x` cannot contain a vertex at distance two from `c`: it would be at distance five from `z`. Every other neighbour of `c` is a leaf. The zero-pole obstruction leaves exactly the two transfer leaves, so `deg(c)=3`.

The sole nondesignated branch `Q` at `x` has height two. At `x` there are `a>0` singleton children and `b_i>0` children of each distinct rooted star size `L_i>=2` (`i=1,...,t`, strictly increasing). At least one star child exists because of height two. At least one singleton child exists because the branch is zero-free. Let `d_x=1+a+sum b_i`.

Set `D_0=prod_i(L_i X-(L_i-1))`, `T_0=prod_i L_i`, `B_0=prod_i(L_i-1)`. The branch denominator and centre polynomial are

`Q(X)=(d_x X-a)D_0-X sum_i b_i D_0/(L_i X-(L_i-1))`,
`P(X)=(3X-2)Q(X)-X D_0(X)`.

The branch has exactly `s=t+1` positive poles, with the `t` star poles strictly interlacing them, and `Q(1)=1`. The numerator of `h_Q` is `D_0`; no cancellation, by positivity at every star pole. Comparing leading and constant coefficients of `P` gives

`3 d_x T_0=2l V`, `a B_0=l U`.  (O1)

Evaluate at `X=2/3` (which cannot itself be a rational square). Clearing `3^{s+1}` in the two expressions gives the signed identity

`3 prod_i(3-L_i) = l prod_j(2 v_j^2-3 u_j^2)`.  (O2)

The right side is nonzero (each factor is an odd integer); in particular no `L_i=3`. Evaluation at each star pole, using `3p_i-2=(L_i-3)/L_i`, yields

`b_i = 2l prod_j(L_i g_j-v_j^2) / [L_i(L_i-3)(L_i-1) prod_{h!=i}(L_i-L_h)]`.  (O3)

Conversely, choose `s>=2`, `t=s-1`, ordered reduced odd fractions, `l>0`, and distinct ordered `L_i>=2` satisfying O2. Require the O1 values `d_x` and `a` to be positive integers, and the O3 residues `b_i` to be positive integers. Construct `P` from these numbers as above. Its leading and constant coefficients equal the target `2l(X-1)prod(v_j^2 X-u_j^2)`; both have equal values at `X=2/3` and the `t` distinct `p_i` (none equals 2/3). Their difference has degree at most `s`, but vanishes at `0, 2/3, p_1,...,p_t`, giving `s+1` distinct roots. Thus `P` is precisely the target. At 1, `P(1)=0` gives `Q(1)=1`, hence `d_x=1+a+sum b_i`. The constructed graph has zero-free branch by `a>0`, the stated support and PST, and order `1+m=4+a+sum b_i L_i`. It has diameter four. This proves an exact criterion for every off-centre diameter-four tree, independent of bounded search. Additionally `x_j>1/2` for `j>=3`: the first star pole is at least 1/2, the second branch pole lies above it, and the third central support root lies above that branch pole.

## 4. Finite exhaustiveness for the exact minima

For a reduced odd-over-odd fraction, `A=(v-u)/2` and `C=(v+u)/2` are positive, `A<C`, coprime and of opposite parity; conversely such `A,C` give precisely the reduced odd fractions `u=C-A`, `v=C+A`. The gap is `g=4 A C`, a multiple of eight. Gap 8 gives only `(u,v)=(1,3)` and gap 16 only `(3,5)`. Factoring `g/4=A C` shows that gap 24 permits `(1,5),(5,7)`, gap 32 only `(7,9)`, and gap 40 permits `(3,7),(9,11)`. Among these, precisely `(5,7),(7,9),(9,11)` have squared root above 1/2. Thus all fractions with `x>1/2` have gap >=24, and the four smallest gaps of distinct high fractions are bounded below by 24,32,40,48.

**Centred bound.** The witness below has edge count `M=1,155,840`. For `s>=5`, at least four distinct roots are above 1/2 and the product bound gives `m>=4*8*24*32*40*48=47,185,920>M`. Thus only `s=2,3,4` need checking. For each such `s` every gap is at most `floor(M/(4*8*24^(s-2)))`, since `l` is even and among the remaining `s-1` gaps at most one is below 24. Generate the fractions by factoring `g=4AC` in this range; sort by increasing `u/v`, take all distinct `s`-tuples with `x_2>1/2` and product bound. Enumerate `l=2,4,...,floor(M/(2 prod g_j))`. For each such profile let `B=lU`, `K=2lV`. Enumerate `L_i` for `i<s` over the explicit strict interval

`v_i^2/g_i < L_i < v_{i+1}^2/g_{i+1}`.

Require `L_i-1` to divide the remaining `B` and `L_i` to divide the remaining `K`, divide them out, and continue; `L_s` is forced to be one plus the remaining `B`. Require the last degree to exceed `v_s^2/g_s` and divide the remaining `K`. Check `d=K/prod L_i>=s+2` and the positive integer residues C2. Every solution of C1-C2 occurs in this enumeration, and every accepted tuple is a genuine solution by sufficiency.

**Off-centre bound.** The witness below has `M=36,480` edges. For `s>=4`, at least two high roots occur; reserve those two with gaps at least 24 and 32. Two other distinct fractions have gaps at least 8 and 16 (gap 8 is unique). Thus `m>=2*8*16*24*32=196,608>M`, and only `s=2,3` need checking. The unique gap-8 bound shows that every gap is at most `floor(M/(2*8))` for s=2 and `floor(M/(2*8*16))` for s=3. Generate all distinct fractions and products as above, require `x_3>1/2` for s=3, and enumerate every positive integer `l<=floor(M/(2 prod g_j))`. From O2 define `H=l prod(2v_j^2-3u_j^2)/3`; reject if not an integer. When `t=1`, `L=3-H` is forced. When `t=2`, the two factors `3-L_i` are distinct nonzero integers no larger than 1. If `H<0`, they must be `1,H`, giving `[2,3-H]`. If `H>0`, both must be negative (both positive would be equal to 1); enumerate every distinct positive divisor pair `f<g`, `fg=H`, giving `[3+f,3+g]`. Test O1 and positive integer O3. This covers all configurations, including both star sizes of any s=3 off-centre tree. No parity condition from the two-pole theorem is required for this exclusion.

The complete executable exact-integer enumeration is provided in `../sims/radius_two_pst18.py`. For the centred search at the full bound the counts (spectral profiles including l; integer degrees after C1; final witnesses) are:

| s | Fraction tuples | Spectral profiles | Integer degrees | Witnesses |
|---|---:|---:|---:|---:|
| 2 | 93,710 | 293,501 | 39 | 1 |
| 3 | 3,875 | 6,898 | 0 | 0 |
| 4 | 1 | 1 | 0 | 0 |

For the off-centre search at 36,480 edges:

| s | Fraction tuples | Spectral profiles | Integer degrees | Witnesses |
|---|---:|---:|---:|---:|
| 2 | 2,880 | 7,347 | 1 | 1 |
| 3 | 61 | 80 | 0 | 0 |

The earlier full centred exclusion already covers the centred branch of the diameter-four theorem. A direct lower-bound run at 36,480 confirms 1,831 centred s=2 profiles (three integer-degree tuples, none positive integral residues) and two s=3 profiles (no integer degrees); s>=4 impossible by the product bound. No floating-point arithmetic, root approximations or random tests are used. Exact witness identities below separately prove existence.

## 5. The unique witnesses

**Transfer-centred:** `l=2`, fractions `1/29`, `41/45`, gaps 840,344, `L=[3,1682]`, `k=[662,686]`, `d=1350`. Its exact polynomial is

`(1350X-2)(3X-2)(1682X-1681)-X[662(1682X-1681)+686(3X-2)]`
`=4(X-1)(841X-1)(2025X-1681)`.

The positive symmetric support is `1/29, 41/45, 1`. The transfer time is `1305 pi`. The edge count is `2+662*3+686*1682=1,155,840`. The single arithmetic tuple determines one unrooted tree. An exact polynomial identity and the generic criterion prove PST without matrix diagonalization.

**Off-centre:** `l=3`, fractions `17/21`, `9/11`, gaps 152,40, `L=18`, `a=4131`, `b=1797`, `d_x=5929`. Its exact polynomials are

`Q=(5929X-4131)(18X-17)-1797X = 106722X^2-176948X+70227`,
`P=(3X-2)Q-X(18X-17) = 6(X-1)(441X-289)(121X-81)`.

The positive symmetric support is `17/21, 9/11, 1`. The transfer time is `231 pi`. The edge count is `3+4131+1797*18=36,480`. The single tuple determines one unrooted tree. This tree really has graph diameter four and transfer-centre eccentricity three. The uniqueness assertions are unrooted: any candidate admits the endpoint pair and hence one of the enumerated descriptions; a unique description gives at most one unrooted isomorphism class, and the explicit witness supplies at least one.

## 6. Further constructive family without enumeration

The arithmetic criterion also gives an elementary infinite heterogeneous transfer-centred radius-two family. Take any odd `w>=5`, `z=w+2`, `N=2w^2+1`, `L=2`, `l=2`, spectral fractions `1/v` and `w/z`. Choose an odd `v>1` satisfying `v=0 mod N` and `v=2w mod N-2`. Such odd `v` exist by CRT since `N,N-2` are coprime odd integers, and adding their odd product changes parity. Choose v sufficiently large to ensure `1/v^2<1/2`. The positive odd fraction `w/z` is reduced. We have `1/2 < (w/z)^2 < 1-1/N`: the first follows from `w>=5`, and the second from `N(z^2-w^2)>z^2`. Now `B=N-1=2w^2=lU`, `d=2l v^2 z^2/(2N)=2v^2z^2/N` is integral. At L=2, the residue multiplicity is

`k_2 = 2(v^2-2)(2w^2-z^2)/(N-2)`.

Since `(2w)^2=4w^2=2 mod (N-2)`, the congruence on v makes `k_2` an integer. It is positive by interlacing. The other residue is `d-2-k_2`, integral (derive the polynomial identity using both rational residues, then evaluate at one); it is strictly positive by the same interlacing signs. Hence the constructed tree has PST. Taking infinitely many admissible v gives unbounded distinct orders. For instance w=5,z=7,N=51,v=255 gives `d=124950`, star multiplicities 2654 and 122294, order 6,242,305. This family proves mixed-star radius-two existence analytically, independently of the bounded minimum search.

## Verification scope

The graph/spectral bridges and finite reduction arguments above are analytic. The exact Python certificate passed all five threshold runs. `../sims/RadiusTwoPST18.lean` separately kernel-checks the general fraction-generator and recursive ordered-spectrum completeness, the centred pole-degree enumeration completeness, the residue filter on the 39 centred integer-degree tuples, both witness polynomial identities/cardinalities, and the numerical support-count cutoffs. The printed 10 declarations use only standard axioms (three axiom-free). The file also implements a separate Lean-native exact enumeration of all five threshold runs, all `true`; these `#eval` computations are diagnostic, not trusted kernel theorems. A monolithic `by decide` on the full search exceeded the local process memory, so the complete finite exhaustion is supported by the explicit mathematical enumeration and independently executable integer code, not claimed as a fully kernel-proved graph theorem. The companion needs independent review and a scoped novelty assessment before any higher status. Polli's v1 examples in §5 have radius from the transfer centre at least three, and his homogeneous family has only one star size; neither gives these mixed-star or off-centre minimum results.
