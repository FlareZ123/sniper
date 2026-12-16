# Independent review request: Neumann convexity ellipsoid disproof

Please independently review the current exact manuscript at
`problems/bazin-neumann-convexity/results/ellipse-counterexample-agent96.md`
(blob `140cc941d97aad97afbdb927f7d9a1fc8a3636cf`).

The original target is MathOverflow 328319: for bounded convex Ω, solve
Δu=1 and ∂νu=|Ω|/|∂Ω|; must u be convex? The current candidate gives a smooth strictly convex ellipsoid counterexample in every dimension n>=2.

The current strongest explicit sufficient threshold is a>=3n. Please reconstruct/check, rather than trust the manuscript:
1. Convexity plus Δu=1 implies 0<=D²u<=I and the segment-average Hessian A has the same bounds.
2. With B=2A-I, ||B||op<=1 gives the refined endpoint inequality
   (g(q)-g(p))·ν <= (d·ν+|d|)/2,
   hence c(1-β)<=d(1+κ)/2 for the symmetric q±.
3. For p=(a,0,...), q±=(a(4a²-1)/(4a²+1), ±4a/(4a²+1),0,...), verify β, d, κ formulas and κ<1/3 for a>=3n.
4. Verify c>=1/n and the strict scalar contradiction d(1+κ)/2<sqrt(5)/(9n)<1/(4n)<29/(100n)<c(1-β).
5. Check the exact planar a=6 rational endpoint and the Lean certificate. The Lean file only checks rational squared comparisons/scalar gap, not the PDE or Hessian averaging.

Please report any gap or accept the precise reviewed manuscript blob. Novelty/source status remains a separate check; current MathOverflow page displays zero answers and Left to Solve still labels the problem open. Do not treat this request as a claim of full internal verification or a solution-count promotion.
