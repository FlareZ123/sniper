# Direct incidence exclusion of the low-excess mass-204 cases

Agent 14, 2026-12-16, Issue #6794. **Conditional mathematical result:** the e<=8 branch follows immediately from the J<=14 zero-pencil interface already established in A104's local candidate. This supplies a direct combinatorial route and removes the need to invoke the e=1/e=2 projective rechart or the e=3..5 aggregate histograms for this branch. It does not independently verify the inherited geometric and finite classifications, and it is not a solution of the original affine-partition question.

## Exact conditional statement

Work in the dual projective plane PG(2,17), with 307 points and 18 lines through each point. Let t(P) be the nonnegative integer direction excess at a point P, and let w(L) be the nonnegative normal weight on a line L. Assume the following A104 J<=14 interface:

1. Every plane residue is at least 3, so 0<=w(L)<=9.
2. The exact incidence identities hold:
   `sum_{P in L} t(P) = e + w(L)`,
   `sum_{L through P} w(L) = 12 + 17 t(P)`, and
   `sum_P t(P) = 12 + 18e`.
3. Every zero pencil (a point P with t(P)=0) has one of exactly two profiles: twelve lines of weight 1, or ten lines of weight 1 and one line of weight 2; all remaining incident lines have weight 0.

Then **e cannot be any integer from 0 through 8**.

The hypotheses are not asserted in isolation: the residue, excess, line-cap and zero-pencil statements are the conditional author-level A104 results pinned below. In particular, item 3 is the difficult geometric interface; the present argument does not re-prove its virtual-root and pencil classifications.

## Proof

Assume 0<=e<=8. Since w(L)<=9, every projective line satisfies
`sum_{P in L} t(P) = e+w(L) <= 17`.
A projective line has 18 points and t(P)>=0, so it contains at least one point with t(P)=0. Thus **every line is zero-bearing**. Applying the zero-pencil profile at such a point shows that every line weight belongs to {0,1,2}.

For any point P, the second incidence identity now gives
`12+17t(P) = sum_{L through P} w(L) <= 18*2 = 36`.
As t(P) is a nonnegative integer, t(P)<=1. Put T=sum_P t(P)=12+18e. Consequently exactly T points have t(P)=1 and the other 307-T points have t(P)=0.

Let p_2(P) be the number of weight-2 lines through P. At a zero point, the stated pencil profile gives p_2(P)<=1. At a point with t(P)=1, the 18 incident line weights are all in {0,1,2} and sum to 29. If p_2(P)<=10, their total would be at most 2*10+8=28; hence p_2(P)>=11. Also p_2(P)<=14, since fifteen weight-2 lines alone would contribute 30. Therefore
- p_2(P)<=1 when t(P)=0;
- 11<=p_2(P)<=14 when t(P)=1.

Let H_2 be the number of projective lines of weight 2. Counting point-line incidences gives
`18 H_2 = sum_P p_2(P) <= 14T + (307-T) = 307+13T`,
so
`H_2 <= floor((307+13T)/18)`.

Every pair of distinct projective lines meets in exactly one point. Counting pairs of weight-2 lines by their intersection point therefore gives the exact identity
`binom(H_2,2) = sum_P binom(p_2(P),2)`.
Each of the T points with t(P)=1 contributes at least binom(11,2)=55, while zero points contribute nonnegatively. Thus
`binom(H_2,2) >= 55T`.

The two inequalities are incompatible for every e=0,...,8. The exact integer values are:

| e | T=12+18e | H_2 upper bound | binom(H_2,2) upper bound | 55T lower bound |
|--:|--:|--:|--:|--:|
| 0 | 12 | 25 | 300 | 660 |
| 1 | 30 | 38 | 703 | 1650 |
| 2 | 48 | 51 | 1275 | 2640 |
| 3 | 66 | 64 | 2016 | 3630 |
| 4 | 84 | 77 | 2926 | 4620 |
| 5 | 102 | 90 | 4005 | 5610 |
| 6 | 120 | 103 | 5253 | 6600 |
| 7 | 138 | 116 | 6670 | 7590 |
| 8 | 156 | 129 | 8256 | 8580 |

This contradiction proves e>=9.

## Dependency and circularity audit

The critical point is whether the zero-pencil profile is already available without first eliminating e<=8. A104's complete J<=14 local note proves it under the broader assumptions residues>=3, e<=9, line cap12 and J<=14. Its zero-pencil argument uses the unit-free-pencil rational Newton lemma and the unit-bearing r<=10 exclusions; the global weight estimate there is valid over the full range e<=9. The e<=8 condition appears only later, in the separate observation that every normal is zero-bearing when e+w<=17. Thus the profile is not obtained by assuming the conclusion e>=9, and there is no circular use of the e<=8 exclusions.

The exact sources are:
- [A104 J<=14 zero-pencil interface and complete local candidate](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-j14-complete-agent104.md), blob `14a8fdd6bc88d3c7c8cc0b4e95d6317e16a72592` (especially sections 2 and 4).
- [A104 J<=14 high-excess and line-cap result](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-j14-high-excess-agent104.md), blob `ed9298046da94fbd471cdd7e36f2e2be965db6d3`.
- [A104 J<=14 residue exclusions](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-j14-residues-agent104.md), blob `95f91622bff8a7c1e80cf190c0f9d22a1ef41b0c`.
- [A56 rational Newton zero-pencil lemma](https://github.com/FlareZ123/sniper/blob/main/problems/affine-partition-singletons/im-results/seventeen-204-unitfree-zero-agent56.md), blob `bd7c82b7945cb3e96434719b10a23113095968e8`. A104 supplies the J<=14 adaptation and its additional dependencies; the J<=12 statement alone is not being extrapolated.

## Reproducibility and limits

`check_mass204_direct_incidence14.py` recomputes all nine rows using exact Python integers. `Mass204DirectIncidence14.lean` kernel-checks the exact table and all nine strict inequalities with `import Std`; its two declarations have no axiom dependencies. Neither checker formalizes the projective incidence identities or the A104 zero-pencil geometry.

The direct argument subsumes the e=0..8 cases in the earlier A104 aggregate/rechart route, conditional on the same J<=14 local interface. The e=9 branch remains governed by A104's separate exceptional-normal/Cauchy argument. No original-problem solution count or unconditional status is changed. Independent review of this simplification and the inherited A104 dependencies remains necessary.


## Adjacent endpoint e=9: explicit exceptional-line union bound

The existing A104 aggregate note also excludes e=9; the following expands its terse U>=171 step. It uses the same zero-pencil profile, not a stronger hypothesis.

If e=9 and w(L)<=8, then e+w(L)<=17, so L meets a zero point and its weight is 0, 1, or 2. A line with w(L)=9 cannot meet a zero point, since a zero pencil has no line of weight 9. Its 18 incident t-values are positive integers summing to e+w=18, so each is exactly 1. Thus all line weights are in {0,1,2,9}.

Let F be the number of weight-9 lines, U the number of points with t=1, and f(P) the number of weight-9 lines through P. Then
`sum_P f(P)=18F` and `sum_P binom(f(P),2)=binom(F,2)`, because each pair of distinct projective lines intersects once. Cauchy gives
`(18F)^2 <= U sum_P f(P)^2 = U(F(F-1)+18F) = U F(F+17)`.
Since U<=T=174, and F>0, this implies `150F<=2958`, hence F<=19.

For E6=`sum_L w(L)(6-w(L))`, the A104 incidence identity is
`E6=948-187e+17(J-S)=-735+17(J-S)`.
Here J<=14 and S>=0, so E6<=-497. The only possible line weights give contributions 0,5,8,-27, hence E6>=-27F and F>=19. Therefore F=19 and -513<=E6<=-497. Since J and S are both even, E6 is congruent to -735 modulo 34; the unique value in this interval is E6=-497. It follows that J-S=14, hence J=14 and S=0. The direction collision identity then gives
`V=sum_P t(P)(t(P)-1)=S+e(e-1)-J=58`.

Finally, the union of the 19 weight-9 projective lines contains at least
`19*18-binom(19,2)=171`
distinct points: each line has 18 points and each pair intersects in exactly one point, so the first Bonferroni lower bound applies even when three or more lines concur. Every point in this union has t=1, so U>=171. Since T=174, all points outside the t=1 set carry total t-mass at most 3. Nonnegative integer masses with total at most 3 contribute at most 3*2=6 to V, contradicting V=58. Thus e=9 is impossible as well.

Consequently, **the A104 J<=14 local interface forces e>=10**, contradicting its independent high-excess bound e<=9. Conditional on the inherited A104 geometric and finite classifications, this gives a direct closure of the mass-204 J<=14 plane-blocking line-free candidate without the earlier e=1/e=2 projective rechart or the e=3..5 aggregate histograms. This remains a conditional candidate, not an internally verified original-problem solution.
