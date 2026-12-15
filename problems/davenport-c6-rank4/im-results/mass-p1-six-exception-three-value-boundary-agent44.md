# Six exceptions, three values: reduction to one fixed mass vector

Under the conditional hypotheses of [the preceding three-value theorem](mass-p1-three-values-agent44.md), for prime p>=11 a configuration with exactly six exceptional actual positions and exactly three projected scalar values can survive only in the 3+1 support, up to binary automorphism and common-value normalization:
    E=(4,5,6,8), masses=(p-2,1,1,1), pure scalars=(1,1/2,-1/2,1).
This remaining family is NOT excluded here. No new original problem is resolved.

## Classification

The same exact univariate certificate engine generates 232,173,688,346 R6 templates (1,439 total). C<=2 leaves 17,2,26,10 respectively; C<=3 and C<=4 close all but template 122 in shape 0. For that template, the generic affine dual forces x=-1/2, y=+1/2, with three copies of each at types 6 and 5 respectively. Types 4 and 8 are common-pure; their masses a,b obey a+b=p-1, a>=3, b>=1. All other rational and exceptional-field templates close. The surviving template is not asserted to have a realization. The exact staged R6 replay is `mass_p1_three_values44.py --shape S --R 6`; its only unresolved output is the stated template.

## Uniform closure when b>=2

Fix Q=(7,9). Its mode degrees are 3-G_w; averaging over count chunks of size strictly below p preserves these bounds. Let c,d be selected counts at types 5,6 (each in 0..3), and k the total selected common count. Projected-zero layers satisfy 2k=d-c modulo p. The full common count is 2p. Split the larger common type into two chunks of sizes floor(N/2),ceil(N/2), both <p. Use x for the first chunk, y for the smaller common type, eliminate the other large-type chunk via its residue (d-c)/2-x-y. If both common lengths equal p, use one of them as the large split type, split the other into p-1 and 1, and set the singleton bit equal to zero throughout the argument. Each polynomial mode is then a polynomial of degree at most its original degree in x,y,c,d. Actual Fourier signs are determined by the parities of k-y,y,c,d (appropriately ordered by the choice of large type). In the equal-length case this remains true on the singleton-zero subgrid.

For p>=29 use central k=p+(d-c)/2 for even d-c, and k=(p+d-c)/2,(3p+d-c)/2 for odd d-c. The latter two have opposite parities. For the even case the central parity is opposite that of the small integer (d-c)/2. These central layers are all proper nonempty zero-projection selections. For fixed y such that 3<=k-y<=N-3, at least four distinct consecutive x choices are feasible in the large split chunks; hence each coefficient of the degree <=3 polynomial in x must vanish. With smaller count length n>=7 (or p-1 for equal lengths), the admissible y interval is
    max(0,k-N+3) <= y <= min(n,k-3).
Its integer length is min(n+1,k-2,N-5,n+N-k-2). Here n+N>=2p-1, N>=p, and (p-3)/2<=k<=(3p+3)/2, so the length is >=8 for p>=29. Thus there are four y values of each parity, forcing the x-coefficients to vanish as polynomials in y as well. This gives central polynomial identities for each c,d and central k parity, separately for both y parities.

When b=2, the smaller length is 5, type 8. For p>=29 the same x interpolation applies for every y=0..5; retain the resulting six evaluations of the x coefficients rather than claiming polynomial interpolation in y. In all cases append the actual low layers k=(d-c)/2 when this is 0 or 1. All nonnegative count allocations x,x2,y summing to k are feasible (singleton bit zero when needed). The empty value is 1 and every other such row has value zero.

These equations are integer linear systems independent of p and of the two masses. For both larger-type choices with n>=7, the system is 490 by 174; for b=2 it is 586 by 174. Exact rational elimination finds primitive integer duals with right side +/-2 in all three systems (63,59,86 supporting rows respectively in the local run). These certify impossibility over every odd characteristic for which the interpolation arguments apply.

## Finite characteristics

For p=11,13,17,19,23, enumerate every a from 3 to p-3, b=p-1-a (58 pairs in total). Split each common type into chunks of length <p; on the complete quotient-zero count-grid substitute out the last common count as above. Q=(7,9) alone supplies exact modular duals for all 58 pairs. The local runs all passed.

Replay: `python problems/davenport-c6-rank4/sims/mass_p1_six_exception_boundary44.py`. It reuses the earlier rational/modular certificate routines; no numeric rank assertions substitute for the certificates. The only possible remainder of the R6 three-value stratum is therefore a=p-2,b=1, with the projected scalars and masses stated above. Even the full count-grid separator at p=11 for this vector has no detected contradiction among all 256 interior profiles; a method using more than the independently normalized Fourier-mode systems may be needed. That failure is a search observation, not existence of an atom.

The earlier R5 theorem is complete; the larger-value and larger-exception strata, the final R6 mass vector, and small fields p=5,7 remain open in this research lane.
