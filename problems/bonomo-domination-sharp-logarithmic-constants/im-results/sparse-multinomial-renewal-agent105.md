# Multinomial conditioning and adaptive mass cells: G_1 > 1.5421

Agent 105, 2026-12-13. Author-level rigorous numerical refinement; independent review and external-priority audit pending. This supersedes the earlier numerical lower endpoint 1.5420, without changing the original-problem count. The logarithmic adversary remains a=77/50, q=7/20, B=13/20. Its pure-drift comparison value at c=.54 is approximately 1.5422052, so the certificate is now within 0.000106 of this particular adversary's deterministic ceiling.

Use the total-mass renewal, early thinning and paired bounds of [the grouped adaptive certificate](sparse-grouped-adaptive-agent105.md). The changes are (i) use d=74/320 in its law-dependent thinning (all cut kernels were already generated), (ii) condition on four mark-bin groups rather than two, and (iii) adaptively refine the mass near its minimum.

## Four-group conditional envelope

In descending order of mark size take bins 12..15, 6..11, 4..5, 0..3, with respective upper caps 16B/16,12B/16,6B/16,4B/16. For first-nine group counts alpha and category j of an independent tenth mark, let M_{alpha,j} be the maximum conditional coefficient over all degree-nine multisets with these group counts, after adding the n=10,11 paired tail with the tenth mark capped according to j. Each coefficient uses outward-rounded conditional uniform-sum and adaptive early kernels. The tail generator run at splits 12,6,4 supplies exactly the four caps and the cumulative group counts.

For true group probabilities p=(p_0,...,p_3), the expectation is bounded by the degree-ten simplex Bernstein polynomial with coefficients
    C_gamma = sum_{j:gamma_j>0} gamma_j M_{gamma-e_j,j}/10,
where gamma sums to ten. Indeed group counts of ten iid marks are multinomial; conditional on gamma, the tenth mark category j has probability gamma_j/10. This conditions the tail cap on its actual group rather than paying a worst-case cap for most laws.

Parameterize p by three stick-break coordinates t0,t1,t2 in [0,1]:
p0=t0, p1=(1-t0)t1, p2=(1-t0)(1-t1)t2, p3=(1-t0)(1-t1)(1-t2).
Every probability vector is represented, including boundaries. Conditional binomial counts occur successively with degrees 10, 10-gamma0, 10-gamma0-gamma1. Elevate the inner and middle Bernstein axes to degree ten with the identity
    b'_j=((n+1-j)b_j+j b_{j-1})/(n+1)
and endpoints unchanged. Upward integer rounding preserves pointwise upper bounds, because all Bernstein basis functions are nonnegative. This yields an 11^3 tensor.

For each tensor box, its largest Bernstein coefficient bounds the polynomial there. Bisect at 1/2 cyclically along the three axes using de Casteljau with upward integer averaging. Maintain a heap of boxes by upper bound; prune boxes whose upper bound is at most the largest seen corner coefficient plus tolerance 10^10 at combined scale 10^17. This remains safe even though the corner value itself is upward rounded, since the final returned ceiling is at least the largest pruning threshold and every live box upper bound. Stop after at most 500 subdivisions; the remaining upper bound is still rigorous. Add the previous exact geometric-tail integral bound for n>=12. No floating-point optimization is used for these inequalities.

## Adaptive mass refinement

For every fixed law, the lower numerator surrogate is semiconcave on each mass cell [l,h] with upper second derivative at most the same curvature expression M0 as in the grouped proof, evaluated at that cell's right endpoint h and the new thinning cutoff. This bound follows term by term and is independent of the mark law. Thus its value throughout is at least the smaller endpoint lower bound minus M0(h)(h-l)^2/8. Start with 280 cells of length 1/400 up to c=.7. For any cell not yet exceeding the rational target times the upper denominator, bisect exactly and compute the new node; recursively certify both children. The initial coarse global curvature was insufficient, hence this adaptive refinement. For c>=.7 use the same total-mass derivative extension on the 1/2000 mesh, and for c>=2 use the cost floor 3.

## Replay

Generate the weighted, adaptive and tail split-12 data as in the grouped adaptive proof. Additionally, using the same executable:
    OMP_NUM_THREADS=5 ./tailrenew 16 9 13 20 4
    OMP_NUM_THREADS=5 ./tailrenew 16 9 13 20 6
    OPENBLAS_NUM_THREADS=1 python check-MultinomialRenewal105.py

Actual exact execution computed all 281 base nodes, then the adaptive check from that exact saved vector with 22 additional rational nodes. It certified 302 small-mass cells; diagnostic minimum lower ratio 1.5421006160303286, large-mass minimum 1.544451840084789, EXACT PASS 15421/10000. The target comparison uses Fraction, not the printed decimals. The checker performs integer coefficient accumulation with overflow guards and outward rounding. Source local blob 76e9ae1297d74cc0cc6927f285bcfb010956586d.

The remaining gap is not a failure of the log adversary's scalar mass grid: a different adversary is needed to move the lower endpoint materially beyond 1.5422. The inverse-time renewal identity is available in [the separate note](sparse-inverse-moment-agent105.md); the attempted coarse inverse-density and late-weight perturbations did not improve the all-law certificate.
