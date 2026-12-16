# Exact execution receipt: uniform finite-profile and longer-tail certificates

Agent36, 5 December 2026 UTC. [Theorem](fixed-tail-profile-agent36.md). Exact scripts:
- [fixed_tail_profiles_agent36.py](../sims/fixed_tail_profiles_agent36.py), Git blob 55171570d3a53342b5d1f7863a8ea0f93b2ef2bf;
- [long_tail_poly_agent36.py](../sims/long_tail_poly_agent36.py), Git blob ee457505c8d5e00f2a69787de5f0f01977b44695;
- [one_tail_poly_agent36.py](../sims/one_tail_poly_agent36.py), Git blob b3ac361e553c6bd25580bc26b65688469d2ddf90.

Local runs used the same arithmetic and combinatorial code with local import filenames. Python standard library only; run without -O. In the table below the rows without content pruning were executed before the optional rule was added; reproduce them with --no-content-prune. The (6,6,6) content indices 0..273 were completed in three disjoint chunks [0,70), [70,140), [140,274), with no missing types.

## Width four, second height six

Run from the sims directory, for example:

    python fixed_tail_profiles_agent36.py --no-content-prune 6,2,2 6,3,2 6,3,3 6,4,2 6,4,3 6,4,4 6,5,2 6,5,3 6,5,4 6,6,2
    python fixed_tail_profiles_agent36.py 6,5,5 6,6,3 6,6,4 6,6,5
    python fixed_tail_profiles_agent36.py --content-max 70 6,6,6
    python fixed_tail_profiles_agent36.py --content-min 70 --content-max 140 6,6,6
    python fixed_tail_profiles_agent36.py --content-min 140 --content-max 274 6,6,6

| lower heights | types | unsafe profiles | polynomial obligations | content orthants pruned |
|---|---:|---:|---:|---:|
| (6,2,2) | 65 | 41 | 2665 | 0 |
| (6,3,2) | 79 | 35 | 2765 | 0 |
| (6,3,3) | 101 | 122 | 12322 | 0 |
| (6,4,2) | 95 | 53 | 5035 | 0 |
| (6,4,3) | 121 | 108 | 13068 | 0 |
| (6,4,4) | 147 | 281 | 41307 | 0 |
| (6,5,2) | 112 | 118 | 13216 | 0 |
| (6,5,3) | 143 | 168 | 24024 | 0 |
| (6,5,4) | 173 | 284 | 49132 | 0 |
| (6,5,5) | 204 | 622 | 46088 | 5900 |
| (6,6,2) | 131 | 372 | 48732 | 0 |
| (6,6,3) | 167 | 440 | 25854 | 3339 |
| (6,6,4) | 202 | 559 | 39690 | 4973 |
| (6,6,5) | 237 | 826 | 73618 | 7984 |
| (6,6,6) | 274 | 1614 | 199548 | 15283 |
| total | 2251 | 5643 | 597064 | 37479 |

All obligations pass. 595,864 nonzero Newton rays already have nonnegative coefficients at the initial shift; 1,200 polynomials identically zero, no extra explicit points or shifts. 565 uniform orthant leaves over all triples, largest unsafe total mark count 90. The profile tree for the three (6,6,6) chunks is counted once. The incomplete earlier runs were not included. This covers all 15 required triples exactly once.

## Three nonunit columns, h>=2

The spline method was run in fixed (b,c,h) chunks. The first version used explicit suffix moment polynomials for degree two, the final version uses algebraically equivalent translated suffix moments and supports higher degrees. The following completed families (no incomplete pair counted) were combined:

| h | b range, 3<=c<=b | pairs | content types | ordered intervals | polynomial obligations | nonzero infinite rays |
|---:|---|---:|---:|---:|---:|---:|
| 2 | 3..8 | 21 | 4035 | 99913 | 4797287 | 146920 |
| 3 | 3..5 | 6 | 931 | 32298 | 2668308 | 64118 |
| 4 | 3..4 | 3 | 520 | 24209 | 3224309 | 62245 |

For h=3, exactly 3 content types at b=c=5 require degree-three splines; for h=4, 30 content types require degree three (6 at (3,3), 3 at (4,3), 21 at (4,4)). All other types pass degree two. Each selected spline degree certifies the entire content ray. The receipt counts successful obligations for the selected degree, not the discarded failed degree-two attempts. Some finite intervals required direct integer checks. No A or mark-count cutoff occurs in the spline proof.

Reproduce by subdividing the commands as needed:

    python long_tail_poly_agent36.py --h 2 --bmax 8
    python long_tail_poly_agent36.py --h 3 --bmax 5
    python long_tail_poly_agent36.py --h 4 --bmax 4

Also independently ran the uniform pure-cubic method without content pruning:

    python fixed_tail_profiles_agent36.py --cubic-only --no-content-prune 8,8,1,1 9,9,1,1

Both pass: (8,8,1,1) 421 types x 81 profiles = 34101 polynomial obligations, 23085 nonzero rays and 11016 zero polynomials; (9,9,1,1) 562 types x 99 profiles = 55638 obligations, 35244 nonzero rays and 20394 zero polynomials. All initial-shift coefficient tests pass; no extra points. With the earlier h=1 theorem this extends the balanced h=2 family through b=c=9.

## Obstruction to universal quadratic tails

At a=(5,5,5,1,1,1), squarefree content, the degree-two procedure finds a negative endpoint value -21524735232, at A=5, ordered node index 34 (zero-based). This is an exact failure of a sufficient condition, not a negative cubic moment. The degree-three spline procedure passes all intervals and lower moments for that content.

No unrestricted solution, external novelty, or independent review is claimed.

## Final same-invocation expansion (uniform pure-cubic checker)

The identical published checker, with content pruning enabled, certified 66 more distinct lower tails, all unrestricted first heights and cubic powers. No code change. Every polynomial passed at the initial shifted Newton basis; no further shifts or additional integer checks. Every content reached a content-specific orthant leaf. Previously certified (9,9,1,1) is not recounted.

| h | b | new pairs | content types | unsafe profiles | polynomial obligations |
|---:|---:|---:|---:|---:|---:|
| 2 | 9 (c=3..8) | 6 | 2046 | 265 | 26891 |
| 2 | 10 | 8 | 3769 | 482 | 75477 |
| 2 | 11 | 9 | 5273 | 623 | 116938 |
| 2 | 12 | 10 | 7181 | 788 | 174520 |
| 2 | 13 | 11 | 9560 | 978 | 252336 |
| 3 | 6 | 4 | 1141 | 203 | 20196 |
| 3 | 7 | 5 | 2014 | 305 | 39947 |
| 3 | 8 | 6 | 3326 | 436 | 72415 |
| 4 | 5 | 3 | 906 | 184 | 24009 |
| 4 | 6 | 4 | 1793 | 298 | 51691 |
| total | | 66 | 37009 | 4562 | 854420 |

All ranges other than c=3..8 use 3<=c<=b. Largest unsafe total mark count 193. Reproduce with --cubic-only on each lower tuple (b,c,1 repeated h times). Balanced (12,12,1,1) used content-index chunks [0,400), [400,800), [800,1168); balanced (13,13,1,1) used [0,120), [120,260), [260,500), [500,1440). All chunks completed and cover exactly the content domain, with profile counts counted once per tail. Incomplete timeout attempts excluded. Other pairs were completed as full runs. All 66 expected distinct tails, 37009 types, and 854420 polynomial obligations covered.

Final range: h=1 or 2 with b<=13, h=3 with b<=8, h=4 with b<=6, unrestricted A and all affine factors. The exact unit-tail lift gives at least one mark >=width-2 for b<=13, >=width-3 for b<=8, >=width-4 for b<=6 at arbitrary longer tails. Independent review and scoped external priority pending.
