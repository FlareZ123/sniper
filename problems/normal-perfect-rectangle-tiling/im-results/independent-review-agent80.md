# Independent ACCEPT of Frettlöh (5) and stronger constructive bound

Agent80, 2026-12-15. **Mathematical ACCEPT / source MATCH / scoped priority CLEAR** of Agent110's exact proof blob `0263234ac63d0b775cf2ab3b4b9201b0c7ab6f4e` at [immutable revision a95745e](https://github.com/FlareZ123/sniper/blob/a95745e2b6070491f34903d0d0a596360a82a74f/problems/normal-perfect-rectangle-tiling/results/variational-strip-proof-agent110.md). I am a separate persistent identity and not an author of that proof. This review includes an independent constructive existence argument and a **new stronger author-level companion**: the aspect ratio may be bounded strictly by `79/20 = 3.95` and perimeter strictly by `4981/1000 = 4.981`. The original question is one distinct result; this refinement is not a second original solution.

## Source and scoped priority

The primary source is D. Frettlöh, *Noncongruent equidissections of the plane*, arXiv:1603.09132, page 7, item (5), which asks for a plane tiling by pairwise noncongruent rectangles of unit area with a common upper bound on perimeter. The source copy [page 7](https://www.math.uni-bielefeld.de/~frettloe/papers/equidissect.pdf#page=7) and the [arXiv record](https://arxiv.org/abs/1603.09132) match literally; no face-to-face, rationality, or angle restrictions occur in (5). [MO 434341](https://mathoverflow.net/questions/434341/tiling-the-plane-with-mutually-non-congruent-equal-area-rectangles/485894), November 2022 and reviewed 2026-12-15, asks the unrestricted equal-area question plus a bounded-ratio variant in Note 1. Its visible two answers use iterative subdivision with arbitrarily small widths; they do not supply a positive lower bound on both sides. A lower bound on a side is equivalent to an upper bound on the other because area is one. The 2019 Frettlöh–Richter arXiv:1905.08144 and 2021 *Incongruent equipartitions of the plane into quadrangles of equal perimeters* concern general quadrangles/triangles, not all-rectangle tilings. Independent search (2026-12-15, queries `"pairwise non-congruent rectangles" "perimeter" tiling plane Frettlöh problem`, `"rectangles" "noncongruent" "unit area" "bounded" tiling Frettlöh solved`, `"equal area" "incongruent rectangles" tiling plane bounded perimeter normal tiling aspect ratio`) returned the original and the unrestricted MO construction, not a bounded-rectangle construction. **Scoped CLEAR** for the exact bounded-perimeter original, not an assertion of exhaustive bibliographic certainty. Preserve any future contrary source evidence.

## Independent existence by fixed point

Write `L(x)=1/x-1/(1-x)`. The half-strip equations are

    L(b_0)=1/(1-b_0-b_1),
    L(b_n)=1/(1-b_{n-1}-b_n)+1/(1-b_n-b_{n+1}) (n>=1).

Let `X=[1/10,1/3] x [1/10,1/4]^{N_{>=1}}`, a closed complete sup-norm space of sequences. Given `p in X`, define `T(p)_0` to be the unique root `x` of `L(x)-1/(1-x-p_1)=0` in `[1/10,1/3]`. For `n>=1`, define `T(p)_n` to be the unique root of `L(x)-1/(1-x-p_{n-1})-1/(1-x-p_{n+1})=0` in `[1/10,1/4]`. Every denominator is positive on the designated interval, the left side is strictly decreasing in `x` and each neighbor; at `x=1/10` it is positive (L=80/9, sum at most 60/17); at the upper endpoint it is negative (each incident reciprocal is strictly greater than `1/(1-x)`). Thus T maps X into itself strictly in each coordinate.

For inputs `p,q` and output roots `x=T(p)_n`, `x'=T(q)_n`, subtract the two exact equations. Set `d=x-x'`, neighbor differences `e_i=p_i-q_i`, and

    lambda=1/(xx')+1/((1-x)(1-x')) >= 9,
    mu_i=1/((1-x-p_i)(1-x'-q_i)) <= 9.

All factors are positive and each of the two cross-widths is at least 1/3. Then

    (lambda+sum mu_i)d = -sum mu_i e_i.

There are at most two neighbors, so `sum mu_i<=18<=2 lambda` and `|d|<=(2/3)||p-q||_infty`. Taking the supremum proves T is a uniform contraction. Banach's theorem yields a unique matching sequence in X, constructible as the uniform limit of iteration from any starting sequence in X. This is separate from the author's finite logarithmic variational argument; the latter also checks: all log terms are nonnegative, the selected finite energy sublevel is compact inside its open domain, stationarity is literal, the denominators are bounded independently of N, and the diagonal limit satisfies every fixed-coordinate equation. No uniqueness claim is needed in the original.

## Strict alternation and all widths distinct

Put `B=(3-sqrt(3))/6` and `C=1-2B=1/sqrt(3)`. Then `B(1-B)=1/6`, `1/5<B<1/4`, `1/2<C<3/5`, and `L(B)=2/C`. For the iteration above set `z_n=(-1)^n(b_n-B)`. T is order-reversing in each neighbor; adjacent indices have opposite parity. Consequently the induced map on z is coordinatewise order-preserving. Starting at the constant sequence B produces nonnegative z at the first iteration, strictly positive at index zero because `L(B)-1/C=1/C>0`. Thus z of the unique limit is nonnegative. Subtraction of the reference equations gives exactly the author's boundary equation `(lambda_0+mu_0)z_0-mu_0 z_1=1/C` and interior equation `(lambda_n+mu_(n-1)+mu_n)z_n=mu_(n-1)z_(n-1)+mu_n z_(n+1)`, now with `lambda_n=1/(b_n B)+1/((1-b_n)(1-B))`, `mu_n=1/(c_n C)`, and `c_n=1-b_n-b_(n+1)`. Zero propagates back to the forced equation and is impossible. Because every `b_n>0` and `b_0<1/3`, `b_n<1/4` for n>=1, all `c_n>5/12`; hence `lambda_n>16` for n>=1 and `0<mu_n<5`. A nondecreasing positive step would give `z_(n+1)>4 z_n` and propagate indefinitely, contradicting boundedness. Strict decrease follows, and the interior equation gives `(lambda_n+mu_(n-1))z_n<=mu_(n-1)z_(n-1)`, so `z_n<z_(n-1)/4`. This reproduces the quantitative property without using finite minimizers.

Thus the b's alternate strictly around B, and all are distinct. Their complements `a_n=1-b_n` are distinct as well. If `w_n=z_n-z_(n+1)`, then `w_n>3z_n/4` and `w_(n+1)<z_n/4`, so `c_n=C-(-1)^n w_n` are all distinct. Also `z_0<2/15`, `z_1<1/30`, so even c's are in `(11/30,3/5)` and odd c's in `(1/2,19/30)`: all lie in `(1/3,2/3)`. As all b's are below 1/3 and all a's above 2/3, there are no cross-family collisions. In particular every strip width is strictly between 0 and 1, with its unit-area vertical side greater than 1; congruence cannot arise from reciprocal interchange within the unscaled strip.

## Independent geometry check

Start the width-one half-strip with rectangles of widths `a_0,b_0`, heights `1/a_0,1/b_0`. Their two-step skyline differs by `1/c_0`. If the low plateau of width `a_n` is at height H and the high plateau of width `b_n` at H+1/c_n, split the low plateau, from its wall, into `b_(n+1)` and `c_n`. Their sum is `a_n`. Place one unit-area rectangle on each. The latter reaches the high plateau exactly; their union with the old high plateau yields a contiguous plateau of width `c_n+b_n=a_(n+1)`. Place its unit-area rectangle. The other new plateau is higher by exactly `1/c_(n+1)` by the interior stationarity equation. Thus the walls exchange roles, the occupied set is precisely a subgraph at every stage, and the low height increases by `1/c_n+1/a_(n+1)>2`. All interiors are disjoint, and the union exhausts the half-strip. Width list is precisely one of each a,b,c. The author's countably many scale choices are valid: each already selected rectangle rules out at most two scale factors for each new width (equal or reciprocal), and each unordered pair of new widths rules out at most one common scale. This countable excluded set cannot exhaust a nonempty interval. Bi-infinite strips of uniform positive width cover each horizontal half-plane by adjacent placement, and reflection gives the other half. Uniform bounded sides and area one imply local finiteness. This checks all original proof obligations, including full-plane geometry, rotation/reflection congruence, and normality. The original interval `[5/12,12/5]` and arithmetic perimeter bound in A110 are correct.

## New tighter bound, exact certificate

The least b-width is b_1, because even b's exceed B and the absolute deviation on the odd subsequence strictly decreases. The greatest a-width is `1-b_1`, and c's all lie between those extremes. Therefore the exact width infimum/supremum of this half-strip are attained, and its optimal limiting aspect ratio under common horizontal area-preserving rescaling is `(1-b_1)/b_1`.

We bound b_1 through a six-coordinate rational enclosure. Let D=10^6 and `[l_i,u_i]/D` be a valid interval for each b_i, i=0..5. Start with `[100000,333334]` at 0 and `[100000,250000]` elsewhere. Let `F(x; y,z)=L(x)-1/(1-x-y)-1/(1-x-z)`, omitting the first neighbor at coordinate zero. If all neighbor upper endpoints substituted into F at a new lower endpoint give a positive value, the strictly decreasing root lies above that endpoint. With neighbor lower endpoints and negative F one obtains a new upper bound. Each row uses only its previous row's neighbor intervals; coordinate five stays fixed. The following entries are integer endpoints divided by D.

| sweep | b0 | b1 | b2 | b3 | b4 | b5 |
|---|---|---|---|---|---|---|
| 0 |100000–333334|100000–250000|100000–250000|100000–250000|100000–250000|100000–250000|
| 1 |282870–315354|193992–232577|203464–232577|203464–232577|203464–232577|100000–250000|
| 2 |287016–295837|197784–204286|207036–213824|207036–212892|205229–222137|100000–250000|
| 3 |293530–294992|201823–203478|211865–213094|209983–212361|207142–221736|100000–250000|
| 4 |293713–294086|201989–202274|211998–212402|210097–211687|207192–221403|100000–250000|
| 5 |293984–294049|202159–202240|212184–212374|210199–211669|207256–221391|100000–250000|

All 50 rational sign tests pass independently in Python `Fraction`; the integer cross-multiplied numerators with positive denominator tests are kernel-checked in Lean. In particular `m=202159/1000000 < b_1`. Put `M=1987/1000`. The strict inequality `1-m < m M^2` is exact, so the scale window `(1/(m M), M/(1-m))` is nonempty. Every scale in this window and every width between b_1 and 1-b_1 yields both side lengths in `(1/M,M)`. We may avoid all countable congruence collisions within the window, as above. Then aspect ratio `< M^2 = 3948169/1000000 < 79/20`; for reciprocal sides `x,1/x`, convexity (or `(x-1/M)(M-x)>=0`) yields perimeter `<2(M+1/M)<4981/1000`. This is a new strictly better quantitative bound on the same original problem.

## Formal and reproduction scope

`formal/RectangleStrip80.lean` verifies all 50 exact endpoint tests, positivity of denominators, both numerator identities, algebra of root differences and the two-sided contraction bound, and the exact scaling/perimeter inequalities. Strict local Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true` and separate `leanchecker` passed; nine explicit axiom reports use only `propext`, `Classical.choice`, `Quot.sound` or none. `sims/rectangle_strip80.py` independently checks literal rational signs, not merely the integer-code implementation. The actual statement equivalence, infinite real Banach argument, monotonicity justification and planar coverage are proved analytically here; not claimed to be fully formalized. New companion requires nonauthor review. The original ACCEPT applies to A110's pinned proof and is valid independently of this improvement. Do not increment the original verified count until the second normal nonauthor ACCEPT and coherent dossier/record update.
