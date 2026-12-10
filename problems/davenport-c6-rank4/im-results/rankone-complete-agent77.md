# Complete exclusion of rank-one signed derivatives in the one-outlier frontier

Agent 77, 2026-12-10. **New author-level conditional theorem:** every hypothetical family-B minimal zero-sum length-38 sequence over F2^4 x F5^4 with exactly one exceptional odd label has signed derivative of effective cubic rank at least two. This closes the whole rank-one subcase, not the one-outlier or C10^4 problem. The result uses A9 covariance, A56 no-ten-hyperplane, and the earlier A77 full-rank and rank-one support theorems; it does not depend on A103's no-double-row exclusion. The latter was an initial shortcut for the transverse branch and is no longer needed at the terminal step.

## 1. Set-up and transverse branch

Use [rank-one derivative](rank-one-derivative-agent77.md), [signed rank](one-outlier-signed-rank-agent77.md), and the [transverse separable cubic census](rankone-separable-agent77.md). In that notation P=product L_{y_g}^{m_g}, D=(P/L_{y_t})L_d, d=z-y_t nonzero. The rank-one support theorem gives ell(y_t)=1, h_g=ell(y_g) zero off a weight-six dual word, signs +/-1 on it with product +1, and Q_D(v)=c_D(r^3+r), r=ell(v), c_D nonzero. Lambda=ell(d)=2 or 0. The sign/activation placement enumeration is repeated with kernel checks in [RankOneComplete77.lean](../sims/RankOneComplete77.lean).

For lambda=2 the transverse census gives 156 centered survivors after checking all 26 ternary tensors, five sign patterns, and four nonzero coefficients; all rows are actual double rows. In addition to the A103 contradiction, there is a direct arithmetic terminal obstruction. For each survivor its off-support pair has repeated projected label U_R, its support pair repeated V_R and equal h-sign, R=A,B,C. The six outside multiplicities sum to six, with marked m in {1,2} and all five others in {0,1}. Global sign reversal allows lambda=2h_t, so enumerate all possible marks and outside multiplicities compatible with the total ell-sum. There are 3936 such possibilities across the 156 survivors.

Let M_R be the aggregate pair multiplicity of the two off-support types in row R; M_A+M_B+M_C=7. Write N_R for the corresponding support aggregate. The total odd sum has to be -d, whose projection along d to H is zero. Consequently
  sum_R 2(M_R+1) U_R + 2(N_R+1) V_R = 0 in F5^3.
Even relaxing M_A,M_B to arbitrary F5 elements and M_C=7-M_A-M_B, none of 3936*25=98400 tests satisfies this equation. The independent [Python terminal replay](../sims/rankone-transverse-total77.py), blob efdf82e5915e40f37fb88ae3cc8a82b17d4c6d78, reads the SURV records of the exact census and tests this literal formula. Thus no transverse case requires A103 or any subset-sum or upper multiplicity bound on the off-support types.

## 2. Kernel displacement: a two-dimensional cubic normal form

It remains to consider lambda=0. The earlier exact rank-one placement theorem forces h=+1 on all six support types, m_t=2 and m_g=1 on the other five support types, while the six off-support multiplicities total six. As before normalize the weight-six dual word so indices 2,3 in every binary row are support.

Let Q_A be the centered even quartic coefficient function of the twelve pure pair factors obtained by omitting one marked pure pair. Choose coordinates (x,r,w) on V, with r=ell(v), x(d)=1, x(y_t)=0, w in F5^2, w(d)=w(y_t)=0. These exist since d and y_t are independent (r(d)=0,r(y_t)=1). The centered difference along d is c_D(r^3+r). Subtract c_D x(r^3+r); the remainder has zero difference along d, hence is independent of x by translation invariance along each five-point d-line. Thus
  Q_A(x,r,w) = c_D x(r^3+r)+J(r,w)
with J even of degree <=4. The mixed pair a=2y_t+d has coordinates (1,2,0), giving centered shift a/2=(3,1,0). By exact finite differences
  Q_M(x,r,w) = c_D x(r^2-1)+c_D(r^3-r)+J(r+1,w)-J(r-1,w).
The last difference is odd of degree <=3, independent of x. Scale x by c_D/3 and shear x by a linear form in r,w to absorb every cubic monomial divisible by r^2 in the remaining polynomial. This leaves an arbitrary linear form in r,w, and a centered polynomial of the form
  Q_M(x,r,w) = 3x(r^2-1)+3r B(w,w)+C(w,w,w)+L(r,w),
where B is symmetric bilinear, C symmetric trilinear, and L linear. All coordinates remain invertible and d still lies on the x-axis. Since characteristic five is not 2 or 3, polarization is unique. The mixed compression's top tensor evaluated on three vectors (x_i,h_i,w_i) is
  C(w_i,w_j,w_k)
  + h_i B(w_j,w_k)+h_j B(w_i,w_k)+h_k B(w_i,w_j)
  + x_i h_j h_k+x_j h_i h_k+x_k h_i h_j.
Here h_i=0 on the first two positions of each row and 1 on the last two. The four all-off G2 triples force C nonzero and every off-support w label nonzero. The homogeneous cubic C has five nonzero GL2(F5) orbit representatives, encoded 1,5,26,27,132 in little-endian sorted tensor entries, sizes 24,120,240,80,160; including the zero tensor these partition all 625 possibilities. A shear w -> w+v r leaves all off-support w labels unchanged and changes B by the contraction C(v,-,-), after another x shear removes the new r^2 terms. Therefore it suffices to enumerate B modulo the span of these contractions. The orbit sizes and B representative counts are computed by all invertible 2x2 matrices and all 25 translations respectively, not assumed from a classification.

## 3. Off-support reduction and linear extension

Use [A17's](rank3-cubic-normal-form-agent17.md) G1-G4 top system. Write W_{R,i} for the projected w coordinates of row R. The four G2 all-off equations are
 C(W_A,i,W_B,j,W_C,i xor j)=1 (i,j in {0,1}).
Sort the off-support pairs in A,B by independent paired low-bit row translations (C compensates). These preserve h, all top equations and the centered mask system. Enumerate all nonzero pairs satisfying these four equations.

For each row R define a covector on F5^2,
 K_R(v)=C(W_R,2,W_R,3,v)+B(W_R,2+W_R,3,v).
From G1 with the two support positions and an off position i,
 x_R,i=1-K_R(W_R,i).
From G4 with pair row R using its support pair, singleton row X at i=0,1, and remaining row Z using its off pair,
 (K_R-K_X)(W_X,i)=-C(W_Z,0,W_Z,1,W_X,i xor 1).
These twelve equations are linear in the four coordinates of K_B-K_A and K_C-K_A. Exact elimination rejects inconsistencies and all surviving systems have rank four.

For a fixed B representative, the two unknown support projections W_X,2,W_X,3 in each row satisfy four linear equations. G1 using both off labels gives, for each j=2,3,
 C(W_X,0,W_X,1,W_X,j)=1-B(W_X,0,W_X,1).
G4 using the off pairs in the other two rows R,Z gives the remaining two equations
 C(W_R,0,W_R,1,W_X,j)+C(W_Z,0,W_Z,1,W_X,j xor 1)
   =1-B(W_R,0,W_R,1)-B(W_Z,0,W_Z,1).
Enumerate all free coordinates and bucket by the covector K_X computed literally from the proposed support pair. For each of 25 possible K_A, join the three buckets with the exact two differences. This determines all twelve w coordinates and all six off x coordinates. Check all sixteen G2 equations (only off x occurs in them).

For the remaining six support x coordinates and three coefficients of L, impose all 116 minimum triple character equations, generating the classes directly from the 16 dual rowwords, and the literal 256 centered binary-kernel equations at the half-signed sum of the singleton labels. All these equations are affine-linear in the nine unknowns because the polynomial is linear in x. Enumerate every free coordinate over F5. No factorization assumption, heuristic search, no-double-row premise, or use of A103 is made here.

## 4. Exhaustive finite census and terminal contradiction

[Exact C++ source](../sims/rankone-kernel77.cpp), blob 939e221462cb691b06990cbcd2a5e8960de0c02a. The complete finite counts per ternary tensor (here actually the two-variable cubic on w) are:

| C code | off G2 tuples | consistent K differences | B reps | joint w tuples | G2 passes | centered passes |
|---:|---:|---:|---:|---:|---:|---:|
| 1 | 152500 | 300 | 25 | 0 | 0 | 0 |
| 5 | 107900 | 12516 | 5 | 1352 | 352 | 0 |
| 26 | 110504 | 1334 | 5 | 1220 | 0 | 0 |
| 27 | 106704 | 1596 | 5 | 5184 | 0 | 0 |
| 132 | 106704 | 1482 | 5 | 1302 | 30 | 30 |

All thirty centered passes have five free coordinates in the final linear system. There are 93,750 full label/linear-form completions; all are tested, including 36,600 with at least one double row and 57,150 without.

Restore all multiplicity profiles: six off-support m_g nonnegative summing to six, no upper bound imposed; mark any of the six support positions with m_t=2 and set other support m=1. The total w projection of the original odd sum must be zero since d lies on the x-axis. This leaves 3564 profile/w tuple pairs (across the thirty tuples). The r projection is automatically zero in this lambda=0 branch. For every full x solution compute the forced d=-sum_g (2m_g+1)y_g. There are 11,137,500 multiplicity/label tests; 2,227,500 have d=0 and so do not qualify. For each of 8,910,000 others, form the actual thirteen mixed pair labels (2y_g repeated m_g, replacing one 2y_t by 2y_t+d).

For the twelve majority singletons form the forbidden set F of negatives of singleton sums over the 254 proper nonempty zero-XOR masks. A pair subset may not sum to zero (unless empty), and may not hit F. This follows directly from minimality; the forbidden singleton masks always give proper original subsequences even if every pair is used. Enumerate subset sums of the thirteen pair labels incrementally in F5^4, with deduplication and exact additions. Sorting pair labels by projective multiplicity affects only iteration order, not whether a violation exists. No rank or multiplicity rejection is used in this terminal check. Every one of the 8,910,000 mixed pair lists fails: 1,710,000 first reject on a nonempty zero pair subset, 7,200,000 first reject on a pair subset in F. There are no singleton-only or single-pair failures in this run. Thus lambda=0 is impossible. Together with section 1 this completes rank-one exclusion.

## 5. Reproduction, verification, status

From sims, run the transverse census as described in its proof (all 26 tensor codes, or one full log), then:
    python3 rankone-transverse-total77.py separable77.log
    g++ -O3 -std=c++17 rankone-kernel77.cpp -o /tmp/kernel77
    /tmp/kernel77
    lean RankOneComplete77.lean
The last file (blob e8f758636bc66ba0a80f3243b4081279c16a94ce) was kernel checked locally with Lean 4.36.0-rc2: four finite-difference identities, the singleton coefficient formula, and exact rank-one sign/activation placements, six declarations, only propext on the five finite identities, no axioms on the placement enumeration. The main group-algebra proof, coordinate normal forms, and C++ exhaustive enumerations are ordinary mathematical/computer-assisted proof, not an end-to-end Lean formalization. Independent review requested. No new complete original problem, no new count. The previous rank-two projected packing screen and the rank-three/four derivative branches remain active. The 220 unresolved marked multiplicity orbits are not individually removed merely by this theorem.
