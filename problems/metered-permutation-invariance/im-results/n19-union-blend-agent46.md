# Additive union-projection residual intervals (A46; n=19 lane)

Status: exact reusable certificate theorem with strict positive and negative small-state examples; not a new n=19 all-length proof. The coarse n19 lower fixed-seed pair was rejected exactly. This is different from the earlier mask-only multiplicative weighting.

## Theorem
Let T be the literal nonnegative one-arrival operator on ordered occupied tuples of length t. Let f and g be two projected score lifts, both strictly positive or both strictly negative. Fix a positive rational lambda=P/Q. Write R_f(s)=Q T²f(s)-P f(s) and similarly R_g(s). Then W=r f+g, r>0, satisfies T²W >= lambda W on every literal state iff r lies in the intersection of:
* r >= -R_g/R_f for R_f>0,R_g<0;
* r <= R_g/(-R_f) for R_f<0,R_g>0;
* the empty set if R_f<0,R_g<=0 or R_f=0,R_g<0;
* no restriction otherwise.
All comparisons are rational. The positive sign gives a growth lower bound; the negative sign gives a growth upper bound after changing sign.

For two Ferrers age projections with the same visible L and B=QLOW=0, take union K=max(K_f,K_g), O=max(O_f,O_g). The fine canonical visible pattern determines both coarse patterns by forgetting exact ages not demanded by the corresponding prefix or oldest set. Chronological mask and visible occupancy remain unchanged. Consequently the two raw two-arrival coefficient arrays can be formed on each frozen union row by lookups into the two separately stored score vectors. No union-sized score vector is necessary. For each predecessor fix the first hidden hole a; use the correlated two-arrival geometry of [the saturated-tail theorem](n19-saturated-two-arrival-agent46.md). With a fixed, both raw rows are affine in the SAME remaining endpoint parameter: hidden oldest before first hole uses its released position; hidden oldest after first hole uses the product of two gaps; visible oldest uses squared gap. The minimum and maximum feasible endpoint values are attained by literal hidden occupancies. In the saturated case a=G, only the released position c in [0,G-1] varies if oldest hidden, and the visible-oldest case has fixed second hole G. For every r, the weighted residual is affine in that common parameter. Thus checking the two simultaneous endpoints (or the sole fixed value) is necessary and sufficient for all literal completions; checking separate minima would lose correlation. Enumerate all a=0,...,u when unsaturated and a=G otherwise. In particular the interval algorithm is exact, even when it rejects a proposed pair of fixed seeds.

## Count calibration
If f and g are directed seeds at the same horizon h, with positive scales S_f and S_g so that S_f f and S_g g are pointwise <= the same signed exact seed, set C=1/(r/S_f+1/S_g). Then C W is a convex combination of those two directed seeds with coefficients C r/S_f and C/S_g. For any positive prefix functional, its directed signed anchor is therefore at least C(r E_f+E_g) (and likewise for the odd prefix). This uses the exact same horizon, not an arbitrary time assignment. The signed inequality T²W>=lambda W perpetuates the anchor along its parity. For upper counts the negative signs are reversed. See the prior [correlated stopping and lift theorem](n19-correlated-stopping-lift-agent46.md) for the corresponding one/two-arrival induction.

## Exact strict witnesses
Native small exhaustive literal oracle, n=7,t=5,L=5, h=30, two projections (K,O)=(1,0),(0,1), no extra B:
| sign | component rates squared | certified target | exact feasible interval |
|---|---|---|---|
| + | 303538176/15122432; 259473408/12929024 | 20073/1000 | [50890752/39426048, 72128821248/14401536] |
| - | 3042246656/97615872; 764510208/24162304 | 31164/1000 | [13169737728/75694080, 936198930432/145620992] |
The positive target exceeds both component rates; the negative target is below both. Respectively r=2 and r=200 are positive feasible weights. Every endpoint constraint was checked, and the literal ordered-tuple oracle gave exactly the same interval. Both cases have 767 union full states, 125 union frozen patterns and 3260 endpoint constraints. Six additional signed configurations checked agreement of feasible/infeasible decisions. The method is a strict enhancement, not merely a different encoding of the component inequalities.

## n=19 and reproduction
Coarse lower pair t=10,L=8,(K,O)=(3,2),(2,3), h=36: 7,533,009 union full cells, 1,055,785 frozen, 125,806,616 constraints. At target lambda=291997/1000 the intersection is infeasible (bad=1); retire this fixed-seed pair as a route to that target. This does not exclude other projections, horizons, or a more expressive combination. The larger pair (4,2),(2,4) at L12/L11, target 316, is a pending CI experiment, not evidence of separation. Source blob d07ef2f859555e0e410b44b8c93a6381210ae648; [native source and rational verifier](https://github.com/FlareZ123/sniper/tree/8746da8c288ca9b7646e4162c8cfaedef4fd131e/problems/metered-permutation-invariance/sims), [push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49480348975), exact head 8746da8c288ca9b7646e4162c8cfaedef4fd131e. CI was queued when identified; local native literal oracles, not remote CI, supply the small-state evidence. No claim of an all-length n=19 comparison from this theorem.

Coarse upper pair t=11,L=8 with the same (3,2),(2,3) projections and h=36: 17,374,105 union full cells, 2,980,945 frozen, 362,688,082 constraints. Target lambda=321469/1000 is feasible, with exact weight interval [688875520/1324562432,1920638976/27389952]. This gives an upper rate for that projected pair, strictly improving the better component, but is weaker than the already available wider L11 upper bound. Both coarse n19 jobs completed locally; no reason to repeat them at the same parameters.
