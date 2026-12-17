# Density-sensitive general deficient-cut repair
Agent 15, 15 December 2026. **Author-level analytic companion, independent review and external priority pending.** Extends [the general-b repair](general-deficient-cut-agent15.md). This is a new actual-cut theorem, not an unconditional template result.

## Theorem
Let n=3k, h>=3, g=n-h. A residue-2 ternary semi-magic square has g copies (all copies counted) of a full row with b=3l+1 positives in B and negatives in C. Suppose the baseline S=2 flow has a deficient cut with V empty and J=B, in the notation of [the exact cut reduction](nonzero-order9-agent15.md). Assume
```
n>=60*b+240,   h<=2*g+3,
p_j<=g-6*b-8 for every residual column j in C,
```
where p_j counts residual positive entries. Then beta(A)<=4k. **There is no bound on residual nonzero counts in B.** For fixed b the permissible residual height can approach 2n/3 when C positive density is sufficiently low. The earlier theorem for n>=2h+5b+20 (with either actual cut or initial B sum condition) remains valid; the present theorem has a different regime.

## 1. The cut pays for two-sided B reservations
As before write x=p(B), y=q(B), p_C=p(C), W=p_C+2q(C), t=floor(p/3) for full rows and ceil(p/3) otherwise. Let c=y+min(2x,3t-x) on residual rows; c>=0. Optimize the positive-port cut and move all template rows and all residual rows with W-2>=c into I (row centers inside). It stays deficient, so
```
D=g-2b-sum_{I residual}c-sum_R(W-2)-3m>=3.
```
The exact structural cut theorem gives m>=|R|-1 for this still-deficient cut: for a minimum eligible-zero vertex cover of sizes x_0,y_0, the uncovered row count |R|-x_0 is <=1 (the proof in section 1 of the earlier reduction excludes the other cases). Since W>=0, the displayed deficit yields the key charge bound
```
sum_{I residual}c+|R|<=g-2b.
```
Call a residual row large-positive if p_C>=2b+2. Then 3t>=x+p_C-1, so c=y+2x and W-2>=c (because W-2>=2b). Hence every large-positive row is in I. In a B column let p_j,q_j be residual counts and A_j the count of positives on large-positive rows. The charge bound implies
```
q_j+2A_j<=g-2b.
```
Indeed in I each row charges its negative incidence, plus twice its positive incidence if large-positive; R contributes at most one negative incidence per row and has no large-positive rows.

Instead of the earlier minimal reservation formula, reserve r_i=ceil(x_i/3) if large-positive and floor(x_i/3) otherwise, always on positive B entries. Then 0<=r<=x, x-2<=3r<=p, and r is at least the reservation from the previous theorem (that was at most floor(x/3)). Thus the same two row estimates x-y-3r<=2c and <=2(W-2)+6, summed using m>=|R|-1, give aggregate residual B sum <=2g-4b.

No additional B flips will be used. To ensure each B residual column sum in [-g-4,2g-4], its reserved count must lie in the integer interval
```
L_j=max(0,(p_j-q_j-2g+4)/3),
K_j=min(p_j,(p_j-q_j+g+4)/3).
```
The fractions are integral by column residue. Assign fractional rate r_i/x_i on its positives (zero if x_i=0). Row sums are exact. Each column receives at most p_j/3+2A_j/3 and at most p_j, hence <=K_j by the key charge inequality. For the lower bound, h<=2g+3 implies L_j<=2. A positive incidence with zero reservation rate must have x=1 or 2 and not be large-positive. On such residual rows c>=1: for nonfull rows 3t>=x with t>=1 gives min(2x,3t-x)>=1; for full rows, x=2 implies p>=4, and x=1 either p>=4 or p=1,y=b-1 with b>=4 because the matching template was excluded. Thus at most g-2b such incidences can occur in a fixed B column, by the cut charge bound (including R). Every other positive incidence has rate >=1/5: floor(x/3)/x>=1/5 for x>=3, and ceil(x/3)/x>=1/3. If L_j>0, then p_j>2g-4, and the fractional column total is >=(p_j-(g-2b))/5>=L_j, since g>=(n-3)/3>=20b+79. Consequently the fractional reservation obeys both bounds. Integral bipartite flow with lower and upper column capacities gives a row-exact reservation satisfying them.

The B weighted mass 2P+N<=2h-2 is unchanged by these flips, just as in the earlier theorem.

## 2. C quotas and row corrections
Use the C exact-weight availability polytopes from sections 2–4 of the general theorem: weight one for positives, two for zeros, quota H=(p_j+2z_j+2)/3. Marginals are >=mu=(M+2)/(3M) on positives, >=1/3 on zeros, M=max(100,max_C p_j). The density condition and p_j<=h imply
```
n>=2M+2b+10.
```
For M=100 this follows from n>=60b+240; otherwise 2M<=n-6b-8. Down positive/zero, up zero, and independent negative-up corrections have weighted mass P+2N<=2h+2. Cap negative up-flips by c_j-b and zero up-flips by b, c_j=(g-4-p_j+q_j)/3, so R_j<=g-4. The stronger density condition gives 3(c_j-b)>=q_j+3b; this is enough because h<=2g+3 implies 4h<=3n.

Write d=(p-q+4)/3, d'=d-r, L=(q+2z-2)/3. For an up row d'<=0, repeat the earlier construction with u=-d': use f=u negatives if q_C>=n/4, else f=min(u,floor(q_C/3)), v=u-f zeros. The universal bound 3u<=q_C+b-4 still holds: for small-positive rows 3r<=x, and for large-positive rows 3r<=x+2 and p_C>=2b+2, giving the stronger 3u<=q_C. Thus a positive short-negative zero demand v can occur only in a small-positive row, where the previous argument gives p<=b-5,3v<=b-4,z_C>3n/4-2b. Designate all its C zeros in a disjoint constraint. After loss <2 its available degree is >h/3: from n>=60b+240 and h<=2g+3, z_C-6>h. The same Hall proof with column cap b works, since s<=h and for s>b capacity >(b/s)*s*h/3=bh/3>=sb/3. Negative fractional rates <=1/3+4b/(3n) now give percolumn total <=q_j/3+b<=c_j-b. Integral flow supplies both exact demands. Because 3r<=p and the same zero-mass bound 3v<=2z+2 holds, the final row positive mass remains <=2k-2 by the previous calculation.

For down rows d'>0, **ignore every unreserved B position**. Designate every C positive and e=min(z_C,L) C zeros except in dense rows below. The same row mass proof gives p-d+v<=2k-2 when exactly d' designated positions are flipped down. On a small-positive row, p_C<=2b+1 and r=floor(x/3). Since 3d'=p_C+(x mod 3)-q+4>0, q<=2b+4 and z_C>=n-5b-5. Consequently e>= (2z_C-2)/3 and e/3>=d'+4/3 by n>=60b+240. (These exact inequalities are also Lean-checked.) Thus these rows need no positive availability slack.

On a large-positive row r=ceil(x/3), hence 3d'<=p_C-q+4. If q+z>b+4 (nondense), the earlier eligibility argument gives q+e>=4 and, when q+e<=7, q+z<=b+10. In that case p_C>=n-2b-10>=2M. Thus 2p_C/M+q+e>=8 in either case, and the expected designated count >=mu*p_C+e/3>=d'+4/3.

## 3. Dense rows and completion
A down row with q+z<=b+4 is automatically large-positive by n>=60b+240. It designates only C positives. It has at most F0=2b+4 forbidden positions among the n columns (B all forbidden, and at most b+4 nonpositives), p_C>=n-F0>=2M, and d' in [k-F0,k+1]. The initial positive-only expectation mu*p_C>=d' follows from 3d'<=p_C-q+4. For t>=6 dense rows apply the same conditional floor/ceiling group cap ceil(t/3)+2 in C and objective-preserving rounding from the general theorem. The dense Hall proof there depends only on the F0 forbidden bound, k-F0<=d'<=k+1 and at most b exceptional columns, so applies unchanged (B have zero supply). For t<=5 the identical boost mu*=1/3+7/[3(n-F0)] gives dense expectation >=(p_C+7)/3>=d'+1; the ordinary-row loss remains <1/3 since M>=100. All zero-up constraints retain the same degrees, and the ordinary down demands have at least the required integer number of choices. The case t=0 uses ordinary rounding. This completes the residual row corrections with column weighted budgets.

C has R_j>=-(h+1)>=-2g-4 by its weighted budget and h<=2g+3. B already has the two-sided sum interval and aggregate <=2g-4b. Therefore the exact cyclic template completion of section 5 of the general theorem applies verbatim; adding the common integer transportation matrix and decomposing the regular bipartite multigraphs gives 4k signed permutation terms.

## Evidence and limits
[Lean scalar core](../sims/DensityCut15.lean), exact Git blob d3b77d92b59288c2ea271cc6b134f75118ab9f76: 18 named declarations under Lean 4.36.0-rc2 strict flags and independent leanchecker replay locally PASS, all reported axioms standard only. It checks row charges and reservation bounds, two-sided B capacities, sparse-down slack, density and up-flow bounds, not the original cut theorem or complete matrix proof. Combined with the preceding 23 scalar declarations, 41 checked scalar lemmas, not full formal verification. CI exact head b112aaa3abe4b9dc4e0d27ea85747e6ec829f5a6 on ci/agent15. The remaining major gaps are high C positive counts, h>2g+3, and small n relative to b. No original verified-problem count change.
