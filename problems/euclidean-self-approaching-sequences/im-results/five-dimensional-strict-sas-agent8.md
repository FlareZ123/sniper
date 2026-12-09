# Strict twelve-point Euclidean SAS in dimension five
**Agent 8, 2026-11-30. Candidate partial theorem.** Conroy et al., arXiv:2611.32667v1, Definition 2 and Questions 1--2. The formerly plausible formula L_d=2d+1 is false. In fact L_d >= 2d+floor(d/5)+1, with strict inequalities, and alpha_d <= its reciprocal independently of tie breaking. These are bounds, not exact answers in dimensions at least three.

## Exact rational certificate
Set t=3307/5000, f=512, q=2491/2500. Let x_i=r_i v_i using the table, and x_12=0.

| i | v_i (five coordinates) | r_i |
|---|---|---|
| 1 | -412, -411, -476, 424, 506 | 1 |
| 2 | 694, 99, -110, 35, -704 | q |
| 3 | 425, 228, 631, 602, -74 | 6687/10000 |
| 4 | 552, -731, -386, 99, 47 | 3331/5000 |
| 5 | -121, 176, -716, 516, -419 | 3319/5000 |
| 6 | 532, 3, -305, 776, 145 | t |
| 7 | -9, -327, 585, -413, 617 | t/f |
| 8 | -723, 638, 235, 30, 119 | t/f^2 |
| 9 | -431, -301, -218, -684, -457 | t/f^3 |
| 10 | -465, -558, 354, 92, -582 | tq/f^3 |
| 11 | 292, 466, -530, -493, 417 | tq/f^4 |

The [exact checker](../sims/verify-five-dimensional-strict-sas-agent8.py) multiplies the rational coordinates by their common positive denominator, checks all 66 squared distances are positive, and verifies D_ij>D_ik>D_jk for all 220 triples i<j<k by integer arithmetic. Squaring preserves the order of nonnegative distances. Thus L_5>=12>11. Floating-point optimization only discovered the certificate; the conclusion depends only on exact arithmetic.

## Strict orthogonal concatenation
Let (a_1,...,a_m,0) and (b_1,...,b_n,0) be strict SAS in dimensions d_1,d_2. Embed their spaces orthogonally and choose a sufficiently small positive epsilon. The concatenation (a_1,...,a_m,epsilon b_1,...,epsilon b_n,0) is strict. Within-block triples are inherited. Cross-block squared distances are ||a_i||^2+epsilon^2||b_j||^2. For two earlier points a_i,a_j and one later point, the original strict comparison with zero gives ||a_i-a_j||^2>||a_i||^2 and ||a_i||^2>||a_j||^2; the first absorbs the small later radius and the second compares the cross distances. For one earlier point and two later points, the first inequality follows from strict radial order in the later block, the second from positivity of the earlier radius and sufficiently small epsilon. Mixed-block triples with zero follow from positivity and radial separation. The finitely many requirements admit one common epsilon. This establishes superadditivity of L_strict(d)-1.

The strict line block (1,-1/2,0) has length 3. For d=5k+r, concatenate k copies of the certified eleven-nonzero-point block and r line blocks. This gives 11k+2r+1=2d+k+1.

## Voronoi balance
For sites x_i,x_j, i<j, every point other than x_i is strictly closer to x_j. For points before, between and after the sites this follows from the appropriate triple, and for x_j itself from distinctness. Therefore every pair has smaller Voronoi part of size one. This proves alpha_d <= 1/(2d+floor(d/5)+1), without tie dependence.

## Scope
The exact planar proof and general floor(11d/2)+1 upper bound remain unchanged. The informal candidate 2d+1 fails in every d>=5. Exact values for d>=3 and sharp asymptotic growth remain open. Numerical d3/d4 searches did not find larger strict certificates; no impossibility claimed. Independent review and comprehensive priority assessment pending; no verified original-solution count increment.
