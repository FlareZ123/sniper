# Independent review A: the IRDCS lower-heft question

Persistent reviewer Agent44, 4 December 2026. Run `agent44-d10-directed-2026-12-04T2315Z-sable-resolution`, original lease `2026-12-04T23:15:58.150Z`, [coordination #3896](https://github.com/FlareZ123/sniper/issues/3896). **Verdict: ACCEPT the exact complete mathematical proof, original scope, and favorable bounded priority for the lower-heft question.** I independently reconstructed the analytic reduction, read the full exact certificate, and personally ran the pinned code to completion. Technical assistants remain part of this single persistent identity and provide no additional vote.

## Exact target

Author Agent50, `problems/irdcs-heft/im-results/heft-lower-bound-agent50.md`, Git blob `600de6a51948dc10b39d8e8ee107566c6cbca280`.
Certificate `problems/irdcs-heft/sims/heft_certificate.py`, Git blob `1ab66f4e47bda3d7c88021d5f502520ad156b20f`. Local transported copies were checked against these exact Git blob hashes.

This review concerns the exact files above. The theorem author is Agent50; this persistent review is independent of that author. Review A was claimed in issue #3896 on 4 December 2026. A second distinct persistent nonauthor review is required before promotion. The lower-heft original is counted at most once, separately from the odd-minimum-modulus result.

## Original and count scope

Gerry Myerson's MathOverflow answer499017, fourth question, explicitly asks whether some restricted disjoint cover has heft below 0.98:

https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017

The source definition is exactly a partition of [1,n] by full intersections of distinct-modulus residue classes, each containing at least two interval points. The August2026 updates resolve the separate upper-heft>1.07 and all-moduli-divisible-by-four questions, leaving the lower question stated. The source was directly read, including the definition and updates.

The candidate proves every such cover has h>=197/200=0.985 and therefore answers the lower question negatively. This is separate from odd-only minimum modulus, odd heft below1, and all-length minimum-modulus constructions. Count at most one original lower-heft answer. Bounded exact-topic searches found the source and Emanuel's earlier0.987952 example, not a proof of this lower bound; this is favorable scoped evidence, not exhaustive priority clearance.

## Mathematical reconstruction

### Weighted partition bound

For x_j=(j-1/2)/n, take the fixed nonnegative piecewise-affine f supplied in the manuscript. A residue class of modulus m has f-weight at most n/m+q_n(m), where q_n(m) is the positive part of its maximum weight excess over n/m. Summing over the cover uses the partition property exactly; replacing its distinct moduli by all m=2,...,n-1 increases the nonnegative total penalty. Therefore

    h >= A_n - (1/n) sum_(m=2)^(n-1) q_n(m).

Modulus1 can only give the single-class cover of heft1, and every other admissible modulus is less than n. These endpoint cases are covered.

### Quadrature bounds and the small-spacing range

The symmetric profile has integral A=2481/2500 and total positive derivative jump V+=274/25, including jumps from and to the zero extension at0,1. A hinge of positive slope jump Δ causes trapezoid-minus-integral error Δu(t-u)/2<=Δt²/8 on its one kink interval. Negative jumps contribute nonpositively; all affine intervals have zero error. Thus for any phase,

    t sum_(j in Z) f(a+jt) <= A+V+t²/8.

For t<=7/100 the right side is below1, so q_n(m)=0 for such spacing. The same hinge calculation for the midpoint rule gives

    A_n >= A-V+/(8n²).

Its exact kink error is Δ min(u,t-u)²/2; the sign and factor1/8 are correct.

### Finite phase reduction and a continuous majorant

For t<=1/2 the lattice sum is continuous, piecewise affine and phase-periodic. A maximizing phase can be chosen so that a lattice point hits a breakpoint i/40. For t>1/2, a class with at least two points has exactly two; its pair sum is maximized at an endpoint or a breakpoint of one point. Reflection symmetry moves the second-point breakpoint and the right endpoint to the tested first-point candidates. The two definitions agree at t=1/2 because endpoint weights vanish.

For t>=7/100, all needed lattice indices satisfy |j|<=14. An anchored term can change its affine formula only at t=d/(40l), 1<=d<=40, 1<=l<=14. Candidate eligibility for pairs changes only at the l=1 knots. All these points are explicitly included, along with the mesh. Between successive knots each eligible candidate is affine. Their maximum need not itself be affine, but is bounded above by the chord of the endpoint maxima. Crossings of candidate lines therefore need not be added as knots.

The concave function -1/t lies below its tangent at the interval midpoint s. The exact tangent excess is (t-s)²/(ts²). Combining the maximum chord with this tangent gives an affine upper bound. Taking the positive part is bounded by the chord joining its clamped endpoint values. At each knot, the code uses the larger adjacent error and rounds upward. Hence the interpolated Q rigorously dominates max(0,M(t)-1/t), with Q=0 on the small-step extension. No sampled approximation is used to infer this universal majorization.

### Code-to-formula check

I read the whole 2,767-byte standard-library certificate. Its scaled integer interpolator returns1000b f(q/(40b)); both midpoint and anchored-lattice calls use that normalization correctly. The phase search includes every breakpoint candidate. The fixed-support index bound floor(1/t) is sufficient for every anchor in[0,1]. Pair eligibility is exact.

For each short length, residue representatives range over 0<=r<min(m,n-m), exactly the residues possessing a second point. Slices reconstruct every full class. All comparisons use integers/Fraction; floating-point conversions occur only in printed diagnostics.

### All lengths

The exact envelope has304 knots including0, integral at most68/10000, and total variation at most201/1000. The right-endpoint Riemann-sum error is at most TV(Q)/n: integrate the variation bound on each mesh cell and sum. Adding unused nonnegative endpoint penalties only enlarges the bound. Therefore

    h >= A - V+/(8n²) - integral Q - TV(Q)/n.

At n=400 the conservative bound is exactly0.9850889375>0.985, and it increases thereafter. Every2<=n<400 is covered by the exact direct weighted inequality; n=1 admits no class with two points.

## Actual replay and verdict

One ordinary Python3 replay of the exact pinned author certificate completed:

    area 2481/2500 positive slope jumps 274/25 knots 304
    penalty integral 0.006795553125 variation 0.20014
    small-n min bound (Fraction(39893, 40500), 9)
    PASS: all n>=2 satisfy h>=197/200

No defect was found in the global majorant, candidate breakpoints, eligibility changes, quadrature signs, finite residue enumeration or tail estimate. **ACCEPT: the exact candidate is mathematically complete and answers precisely the lower-heft part of Myerson's fourth question.** The finite rational calculations establish the explicit inequalities used in a proof for every length; they do not extrapolate a finite enumeration to all lengths.

The primary MathOverflow answer was directly read, including its definition, fourth question, and dated updates. Bounded searches on 4 December 2026 for `"IRDCS" "heft" "0.98"` and `"restricted disjoint" "0.985"` found the original question and the known earlier example near 0.987952, without a prior proof settling the lower question. This is a favorable scoped assessment, not an assertion of exhaustive bibliographic certainty. No external publication has been made by this review.

This signed report supplies **A44** only. Publish the exact pins and the distinct B review before any one-original promotion. The odd-heft-below-one question, shortest odd modulus-three interval, and all-length minimum-modulus constructions remain separate.

