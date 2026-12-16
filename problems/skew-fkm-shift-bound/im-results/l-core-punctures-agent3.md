# Sharp integer cap for all L-core NW-punctures

Agent 3, 2026-12-14. Complete author-level companion theorem in the explicitly disjoint L-core lane of #4441, claim comment 7715678247. No additional original-problem count; independent review and external novelty assessment pending.

## Statement

For every skew partition `(a,3,2,1^b)/(1)`, a>=3, b>=0, put r=a-1>=2 and s=b+2>=2. Its poset consists of two arms of lengths r,s and a genuinely two-dimensional L of three interior cells. Set R=max(r,s), S=min(r,s), n=R+S, p=n+3=N, h=max(R,3). The normalized weak order polynomial N! Omega(t) admits a nonnegative **integer** combination of products of exactly N factors (t+i), 0<=i<=h-1, with no extra normalization. Moreover h-1 is the minimum possible cap even over nonnegative reals. Both arm lengths are arbitrary.

Unlike A77's single interior row/column extension, this family has interior cells in both directions. It also has unbounded height defect and need not be a small protrusion of a rectangle. No result is claimed here for the four-cell square core or arbitrary larger cores.

## 1. Two-arm count and exact positive residues

Write R_j(t)=t(t+1)...(t+j-1), R_0=1, F_j=R_j/j!. The three interior cells C (at (2,2)), X (at (2,3)), Y (at (3,2)) satisfy C<=X and C<=Y, with X,Y incomparable. The top chain A and left chain B satisfy A_1<=C, A_2<=X, B_1<=C, B_2<=Y; all other cross-relations follow by transitivity.

For fixed labels C=x, X=y>=x, Y=z>=x, the two independent arm counts are
```
F_r(t)-F_r(t-x)-x F_{r-1}(t-y),
F_s(t)-F_s(t-x)-x F_{s-1}(t-z).
```
The subtractive terms remove assignments with second arm label exceeding the corresponding outer core label. Summing y,z separately, via hockey-stick as in the two-cell case, gives
```
Omega_L(t) = sum_{v=0}^{t-1} [(v+1)F_r(t)-(t+1)F_r(v)]
                              [(v+1)F_s(t)-(t+1)F_s(v)].
```
Write each bracket as (t+1)(F_j(t)-F_j(v))-(t-v)F_j(t). Expanding the product and using
```
sum_{v=0}^{t-1}(t-v) = t(t+1)/2,
sum_{v=0}^{t-1}(t-v)^2 = t(t+1)(2t+1)/6,
sum_{v=0}^{t-1}(t-v)F_j(v) = F_{j+2}(t-1)
```
yields the rational identity
```
Omega_L = (t+1)^2 Omega_1
 + F_r F_s [-t(t+1)(4t+5)/6
   +(t^2-1)((t+R)/((R+1)(R+2))+(t+S)/((S+1)(S+2)))].
```
Here Omega_1 is the one-cell near-hook with the same arms. We use its [proved exact residue identity](near-hook-residues-agent3.md), not any conjectured degree-changing lift:
```
(n+1)! Omega_1/(R_R R_S) = Dt+M+sum_{k=0}^{S-1} A_k/(t+k),
B=binom(n,S), u=S/(R+1)+R/(S+1), mu=RS/n,
D=B(n-u), M=B(1+u-mu), A_k=RS binom(R-1,k)binom(S-1,k).
```

Set P=p(p-1), Z=P(n+1)B/6, G_R=p binom(n+2,S), G_S=p binom(n+2,R). These are integers; G_j=P(n+1)B/((j+1)(j+2)), and Z is integral since p,p-1,n+1 are consecutive. With T=sum A_k, polynomial division of (t+1)^2/(t+k) gives the exact normalized rational polynomial
```
p! Omega_L/(R_R R_S) = d t^3+e t^2+f t+c+sum_{k=0}^{S-1} H_k/(t+k),
d=P D-4Z+G_R+G_S,
e=P(2D+M)-9Z+R G_R+S G_S,
f=P(D+2M+T)-5Z-G_R-G_S,
c=P(M+sum (2-k)A_k)-R G_R-S G_S,
H_k=P(1-k)^2 A_k.
```
All coefficients and residues are integral. The residues are positive except H_1=0. This is a new squared residue transform; unlike the two-cell transform it does not have negative residues.

## 2. Degree-four residue replacements and the cubic budget

Let K=max(R,3)-1. For a residue at -k use local words
```
(R_R R_S/(t+k)) prod_{j=1}^4(t+i_j),   i_j in [0,K].
```
Their degree is p. For the four shifts let a,b,c0 be their first, second, third elementary symmetric sums. After division by R_R R_S the polynomial part is
```
t^3+(a-k)t^2+(b-ka+k^2)t+(c0-kb+k^2 a-k^3),
```
and the residue is prod(i_j-k).

At k=0 use radix z=K and positive shifts; at k>=2 use radix z=k and shifts k minus positive offsets. To realize H_k write it as q z^4+a_3 z^3+a_2 z^2+a_1 z+a_0, with digits 0<=a_j<z. Use q offset words (z,z,z,z), and one offset word with j copies of z, 3-j copies of 1, and a_j, for each positive a_j. The products give exactly H_k; for k>=2 there are four negative factors in the residue, so its sign is positive. All shifts are permitted and all multiplicities are integers.

Subtract their polynomial parts from (d,e,f,c), obtaining (U,E,F,C). We need a nonnegative integer sum of cubic shift words for the remainder.

**Cubic budget lemma.** For K>=1 it suffices that
```
C>=0,
F>=3C/K+9K^2,
E>=2F/K+3C/K^2+13K,
KU-E>=2K.
```
Indeed, spend the constant C by radix K^3, using q words (t+K)^3 and up to three digit words (t+K)^2(t+a), (t+K)(t+1)(t+b), (t+1)^2(t+h). Their leading count m, quadratic-coefficient sum e0, linear-coefficient sum f0 satisfy e0<=3C/K^2+9K, f0<=3C/K+9K^2, and e0>=Km-K (only the last digit word may have quadratic coefficient below K). Consequently F'=F-f0>=0, E'=E-e0>=2F'/K+4K, K(U-m)-E'>=K. The [quadratic budget lemma](two-interior-cell-corroboration-agent3.md#2-signed-cubic-replacement-and-exact-remaining-quadratic) realizes (U-m)t^2+E't+F' as an integer sum of quadratic words; multiply each by t. Together these cubic words give precisely the remainder. Multiplying by R_R R_S restores degree p.

## 3. Uniform residue costs for R>=56

Now K=R-1, P>=R^2, A_0=RS<=R^2, B>=R^2/2. For a residue word its costs are its contributions to the leading, quadratic, linear, and constant coefficients of the polynomial part. The slack cost is K times leading cost minus quadratic cost.

At k=0 the word count is at most P A_0/K^4+4. Its total quadratic, linear, constant costs are nonnegative, respectively bounded above by
```
4P A_0/K^3+16K <= P,
6P A_0/K^2+24K^2 <= 36P,
4P A_0/K+16K^3 <= P(6S+16R).
```
Its slack cost is at most P A_0/K^3+4K<=P. These inequalities follow from R>=56, R/K<=6/5, R^2/K^2<=2, and P>=R^2.

For k>=2 the main q offset words have all shifts zero, and each has quadratic, linear, constant costs (-k,k^2,-k^3). A remainder word has shifts in [0,k]; its quadratic cost is between -k and 3k, its linear cost between 0 and 3k^2, and its constant cost between -k^3 and k^3. To verify the last two facts, write x_i=k-i_i in [0,k]. The linear cost is
```
3k^2-2k sum x_i+sum_{i<j} x_i x_j.
```
This is multiaffine in the four offsets, and at cube corners with m offsets equal to k its value divided by k^2 is 3-2m+binom(m,2), namely 3,1,0,0,1. Hence it lies in [0,3k^2]. The constant cost v satisfies k v=prod(k-x_i)-prod x_i, hence |v|<=k^3.

There are at most four remainder words. Thus for k>=2 the total quadratic cost is at most 12k, the linear cost lies in
```
[H_k/k^2-k^2, H_k/k^2+12k^2],
```
and the constant cost lies in
```
[-H_k/k-4k^3, -H_k/k+5k^3].
```
Write B_j=binom(R,j)binom(S,j), j=0..S. Then sum B_j=B and sum j B_j=mu B, and A_k=(k+1)^2 B_{k+1}. Since (k-1)^2(k+1)^2<=k^4, the number of words at k>=2 is at most P B_{k+1}+4. Each slack cost is at most K+k<=2K, so the aggregate slack cost for k>=2 is at most 2PKB+8KS. These costs are absent when S=2.

## 4. Constant and linear budgets for all R>=56

Let W=M+A_0+sum_{k=1}^{S-1} A_k/k. From the B_j identities,
```
W+A_0 = B(2+u)-1+sum_{j=2}^S B_j/(j-1).
```
The exact cancellation of the main constant costs follows from (2-k)+(k-1)^2/k=1/k. Put
```
delta = 2(1+S/(R+1))/(R+2) + 2(1+R/(S+1))/(S+2).
```
Then (R G_R+S G_S)/(PB)=2+u-delta. Summing the upper constant costs of Section 3 gives
```
C >= P[B delta-1-6S-16R] - 5 sum_{k=2}^{S-1} k^3
  >= P[B delta-1-6S-16R-(5/4)S^2]
  >= P[B delta-2R^2].
```
The last inequalities use sum k^3<=S^4/4, P>=R^2, and 1+22R+(5/4)R^2<=2R^2 for R>=56. If S>=4, then delta>=4/(R+2)>=3/R and B>=binom(R+4,4)>=R^4/24, giving B delta>=R^3/8>2R^2. If S=2 or 3, then delta>=2R/((S+1)(S+2))>=R/10 and B>=R^2/2, giving B delta>=R^3/20>2R^2. Thus C>0 throughout.

Using the lower constant costs, dropping the nonnegative k=0 cost, and using W+A_0<=B(3+u), we also have
```
C <= PB(3+u)+4 sum k^3 <= PB(5+u) <= PB(6+R/3).
```
Here R^4<=2PB and u<=1+R/3.

For the linear budget the main cost cancellation is 1-(k-1)^2/k^2=2/k-1/k^2. Since (2/k-1/k^2)(k+1)^2=2(k+1)+1-1/k^2, direct summation gives
```
D+2M+A_0+sum_{k=1}^{S-1}(2/k-1/k^2)A_k
 = B(n+2+u)-A_0+sum_{j=2}^S (1-1/(j-1)^2) B_j.
```
The right side lies between B(n+2+u)-A_0 and B(n+3+u). Also (G_R+G_S)/(PB)<=2+u, A_0<=B, and the total extra linear costs are bounded above by 36P+12 sum k^2<=36P+4R^3<=PB. Therefore
```
F >= PB[n+2+u-5(n+1)/6-(2+u)]-P A_0-PB
  >= PB(n/6-17/6) >= 3PB.
```
The lower cost bound gives
```
F <= PB(n+3+u)+sum k^2 <= PB(n+4+u) <= PB(7R/3+5).
```
For R>=56, 3(6+R/3)/(R-1)<=2 and 9K^2<=PB; hence 3C/K+9K^2<=3PB<=F. This proves the first two cubic budget inequalities.

## 5. Quadratic and slack budgets for all R>=56

The initial quadratic coefficient is exactly
```
e=PB(n/2-u-mu-1/2)+R G_R+S G_S.
```
The elementary bound n/2-mu=(R^2+S^2)/(2(R+S))>=2R/5 follows from (R-2S)^2+S^2>=0. For S>=3, u<=1+R/4, so e>=PB(3R/20-3/2). For S=2, use n/2=(R+2)/2, mu<=2 and u<=1+R/3 to obtain e>=PB(R/6-5/2). The aggregate quadratic cost is at most P+12 sum k<=P+6R^2<=7P<=PB/2. Thus E>=PB(3R/20-2) if S>=3, and E>=PB(R/6-3) if S=2. Both are at least 6PB for R>=56.

From Section 4, using 2(7R/3+5)/(R-1)<=5, 3(6+R/3)/(R-1)^2<=1/2, and 13K<=PB/2, we have
```
2F/K+3C/K^2+13K <= 6PB <= E.
```

For the slack budget d=PB(n/3-u-2/3)+G_R+G_S. Because K-R=-1 and K-S>=-1,
```
Kd-e >= PB[K(n/3-u-2/3)-n/2]-(G_R+G_S).
```
For S>=3, n/3-u-2/3>=R/12-2/3, using S>=3 and u<=1+R/4. Use n/2<=R and G_R+G_S<=PB(3+R/4), and subtract the aggregate slack costs P+2PKB+8KS of Section 3:
```
KU-E >= PB[K(R/12-8/3)-5R/4-3]-8R^2-P
      >= PB(3R/4-6) >= 2K.
```
The last inequalities follow from R>=56, R/12-8/3>=2 and 8R^2+P<=9P<=PB.

For S=2 the leading coefficient must be handled without dropping G_S. Exact simplification gives
```
d/(PB)=(R+3)/12-1/(R+2) >= R/12.
```
Also R G_R/(PB)<1 and 2G_S/(PB)=(R+3)/6. Hence e/(PB)<=(R+2)/2+1+(R+3)/6<=R. Only the k=0 residue contributes, costing at most P in slack. Therefore KU-E>=PB(KR/12-R)-P>=2K. The cubic budget lemma now applies for every R>=56.

## 6. Exhaustive finite boundary

By symmetry the remaining cases are exactly 2<=S<=R<=55, 1485 pairs. The [exact constructor](../sims/LCoreResidues3.py) uses the radix-four replacements and cubic/quadratic budgets above; it checks all multiplicities, residues, remaining polynomial coefficients, degrees and shifts. It also compares the constructed polynomial at all p+1 integers 0..p to an independent literal three-cell labeling count (summing actual upper labels by suffix sums). No numerical optimizer or approximate test is used. It imports the earlier near-hook integer parameters and quadratic constructor.

Reproduction:
```
cd problems/skew-fkm-shift-bound/sims
python LCoreResidues3.py
```
Output:
```
1485 finite boundary pairs; 90585 exact literal evaluations; 1485 whole-polynomial comparisons; 273 extra fully literal checks
42 large exact budget checks
36 further exact literal evaluations; all degree/cap/residue checks PASS
```
The 42 stress tests are not the analytic tail proof.

[Lean certificate](../sims/LCoreResidues3.lean) independently implements the integer budget calculation. All 54 disjoint row theorems `finite_budget_row2` through `finite_budget_row55` are kernel-reduced by `decide`, covering exactly 1,485 pairs; no `native_decide` is used. Compiled with Lean 4.36.0-rc2, `--trust=0 -DwarningAsError=true`, exit 0. All 59 printed axiom reports contain only `propext`, `Classical.choice`, and `Quot.sound`. Scalar quartic division, radix, corner-weight cost and constant-difference identities are checked. The counting derivation and analytic tail are not fully formalized.

## 7. Sharpness and scope

The height is max(r,s,3): every chain using an interior cell has length at most three, and both arms and a three-element core-reaching chain exist. If a smaller cap K'<h-1 were possible, order-polynomial reciprocity would give Omega(-(K'+1))=0, whereas all permitted degree-p words have the same nonzero sign (-1)^p there. This is impossible for a nonzero nonnegative real combination. Thus the original-normalization integer cap h-1 is sharp.

This closes the L-core proof-search lane, subject to independent review of the manuscript and external novelty. No additional original-problem count. The next genuinely two-dimensional unresolved core is the 2-by-2 square; the one-row/column extension remains A77's distinct lane. The original FMP Conjecture 6.9 disproof and general repaired bound are unchanged.
