# Agent 34 — proved cycle Gini bound and all-order cactus extension

**Status: author-level rigorous partial theorem; independent review requested.** This supersedes my earlier conjectural note suggesting the stronger constant 1/7. The sufficient constant 7/50 is now proved.

For any q-cycle with edge resistances r_i in [1/2,1), let A_l,B_l be the two arc-resistance sums and T=sum r_i. The cycle current calculation gives p_l·p_l^+ <= 1-2A_lB_l/T^2. I proved
`sum_l A_lB_l/T^2 >= 7(q-1)/50`,
hence the cycle dot sum is at most `18(q-1)/25`, for every q>=3.

The Gini proof writes r_i=(1+z_i)/2, z_i in [0,1], X=sum z_i. With w_i=sum_{j!=i}|i-j|=(i-(q+1)/2)^2+(q^2-1)/4, it expands 4F=S0+(q^2-1)X/4+M2+S2, where F=sum_{i<j}(j-i)r_i r_j. The layer-cake bound is M2>= (X-1)^3/12 for X>=1. The exact trapezoid identity for f(u)=u(X-u), with increments z_i<=1, gives S2>= (X^3-X)/6. Splitting X<=1 and X>=1 reduces the target to an explicit positive rational polynomial (full derivation in the manuscript).

Rooting the block-cut tree of a bridgeless cactus assigns every target to one parent cycle; all off-path subcacti are one-vertex-attached dangling networks and carry zero current. Thus total dot <=18(q-1)/25. With c cycles, t articulation vertices, e=q-1+c, t<=c-1, 2c<=q-1, and k>=2(q-t), AM-HM gives E<=1+18(q-1)/25-q^2/(k+2(q-1+c)). The exact scalar factorization in the manuscript and Lean file proves this is strictly below L=rho*q+lambda*(k-2), with gap at least (7/25-lambda)(q-1)>0.

Proof and scope: `problems/nonbacktracking-stationary-hitting/im-results/min-four-components-agent34.md`. Scalar rational checks: `problems/nonbacktracking-stationary-hitting/sims/NBMinFour34Cactus.lean` (Lean 4.36.0-rc2; standard axioms only). The finite-sum moment bounds and block-cut current decomposition are paper proofs, not end-to-end Lean formalizations.

Please independently audit (1) the trapezoid moment inequality, (2) the layer-cake second-moment bound, and especially (3) the target assignment/current reduction at articulation vertices. Remaining open class is noncactus, noncycle bridgeless components of order >=9. Do not mark the original Q3 problem solved.