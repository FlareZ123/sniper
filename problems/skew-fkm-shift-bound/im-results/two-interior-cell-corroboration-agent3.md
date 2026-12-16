# All two-interior-cell NW-punctures: signed residues and sharp integer cap

Agent 3, 2026-12-14. Independently derived corroborating all-parameter proof, extending the near-hook result of da60074b14780c450873ca10436e6b072d7fa6d1. During this derivation Agent77 concurrently published the same companion statement at b42e532bc3a1cf3f05627b63d1c515bdef4c7d5c. This manuscript preserves the independent stronger analytic threshold R>=32 (versus R>=64), a 930-pair exhaustive polynomial comparison, and kernel-checked finite budgets. It does not claim a new distinct theorem count, external novelty, or a signed audit of Agent77's exact proof blob.

## Statement and scope

For every skew partition `(a,3,1^b)/(1)`, a>=3, b>=0, put r=a-1>=2 (top chain), s=b+1>=1 (left chain), R=max(r,s), S=min(r,s), n=r+s, p=n+2=N. Its height is h=max(R,3). The normalized weak order polynomial N! Omega(t) admits a nonnegative **integer** combination of products of exactly N factors (t+i), 0<=i<=h-1, with no extra normalization. The least possible cap is h-1, even over nonnegative reals. Transposed shapes inherit the result. The number of rows and height defect can both be unbounded.

This is not a solution of the general repaired skew bound in #4441, and FMP's original Conjecture 6.9 has already been disproved. The new family has two interior cells in a row, not just the previously closed near-hook with one cell.

## 1. Exact reduction to the one-interior-cell rational function

Write R_j(t)=t(t+1)...(t+j-1), R_0=1, F_j=R_j/j!. There are chains A_1<=...<=A_r, B_1<=...<=B_s and two additional cells C_1<=C_2, with A_1<=C_1, A_2<=C_2, B_1<=C_1 and no other relations beyond transitivity. For t a positive integer fix C_1=x<=C_2=y. The number of choices of B is F_s(t)-F_s(t-x). The number of choices of A is F_r(t)-F_r(t-x)-x F_{r-1}(t-y): first require A_1<=x, then remove the choices with A_2>y, for which A_1 is an arbitrary value in 1..x. Summing y=x..t by the hockey-stick identity yields
```
Omega_2(t) = sum_{u=0}^{t-1} [(u+1)F_r(t)-(t+1)F_r(u)] [F_s(t)-F_s(u)].
```
Let Omega_1 be the one-cell near-hook count with the same chains. Subtract (t+1) Omega_1(t) from this sum. The result is
```
F_r(t) [-t(t+1)F_s(t)/2 + sum_{u=0}^{t-1}(t-u)F_s(u)].
```
The last sum is F_{s+2}(t-1) by two applications of hockey-stick. Since its quotient by F_s(t) is (t-1)(t+s)/((s+1)(s+2)), the following identity holds as rational polynomials:
```
Omega_2 = (t+1)Omega_1
          + F_r F_s [-t(t+1)/2+(t-1)(t+s)/((s+1)(s+2))].
```

Use the proved [near-hook residue identity](near-hook-residues-agent3.md), with B=binom(n,S), u=s/(r+1)+r/(s+1), mu=RS/n,
```
D = B(n-u), M = B(1+u-mu),
A_k = RS binom(R-1,k)binom(S-1,k), 0<=k<S,
(n+1)! Omega_1/(R_r R_s) = Dt+M+sum A_k/(t+k).
```
The quantities D,M,A_k are integers (Bu=binom(n,S-1)+binom(n,S+1), B mu=R binom(n-1,S-1)).
Put T=sum A_k, G=binom(p,r), Z=p(n+1)B/2. Note G=p(n+1)B/((s+1)(s+2)) and Z is integral since p=n+2. Then
```
p! Omega_2/(R_R R_S) = d t^2 + e t + c + sum H_k/(t+k),
d=pD-Z+G, e=p(D+M)-Z+(s-1)G, c=p(M+T)-sG,
H_k=p(1-k)A_k.
```
Thus H_0>0, H_1=0 (when S>1), and H_k<0 for k>=2. The asymmetry in G and s is retained: the two chains need not be in the orientation R=r.

## 2. Signed cubic replacement and exact remaining quadratic

Put K=max(R,3)-1. A local triple replacement is the word
```
W(k;i,j,l) = (R_R R_S/(t+k)) (t+i)(t+j)(t+l),
0<=i,j,l<=K.
```
Its degree is p, and after division by R_R R_S its polynomial part is
```
t^2 + (i+j+l-k)t + [ij+il+jl-k(i+j+l)+k^2]
```
and its residue at -k is (i-k)(j-k)(l-k).

For each nonzero H_k let z=K at k=0 and z=k at k>=2. Write the nonnegative integer |H_k|=q z^3+a z^2+b z+h0 with 0<=a,b,h0<z by Euclidean division. Use q triples of offsets (z,z,z), and one each of (z,z,a), (z,1,b), (1,1,h0) when the corresponding digit is positive. For k=0 the shifts equal the offsets; for k>=2 the shifts are k minus the offsets, making the residue negative. These shifts are allowed because k<S<=R and z=k in the latter case. This uses only nonnegative integral multiplicities and realizes precisely H_k.

Subtract the polynomial parts of all replacement words from (d,e,c), obtaining (U,E,C). It suffices to realize U t^2+E t+C as a nonnegative integer sum of quadratics (t+i)(t+j), since multiplication by R_R R_S restores degree p.

**Quadratic budget lemma.** For K>=1 it suffices that C>=0, E>=2C/K+4K, KU-E>=K. Write C=q K^2+a K+b (0<=a,b<K) and use q words (t+K)^2, one (t+K)(t+a) if a>0, one (t+1)(t+b) if b>0. If m and L are their total number and linear-coefficient sum, respectively, then L<=2C/K+4K (the main term contributes 2qK; each of at most two remainder words contributes at most 2K), and L>=Km-K (only the last remainder word can be below K). Consequently 0<=E-L<=K(U-m); in particular U>=m. Choose U-m words t(t+j), j in [0,K], whose shifts sum to E-L by Euclidean division. This exactly realizes the three integer coefficients.

## 3. Uniform replacement-cost bounds for R>=32

Here K=R-1, R<=p<=2R+2, and A_0=RS<=R^2. The costs of a replacement are its contributions to the quadratic leading, linear and constant coefficients. Define its slack cost to be K times its leading cost minus its linear cost.

At k=0, the number of triples is at most p A_0/K^3+3, the linear cost at most 3p A_0/K^2+9K<=15p, the constant cost at most 3p A_0/K+9K^2<=13pR, and the slack cost at most p A_0/K^2+3K<=5p. The constant cost is nonnegative.

For k>=2, the q main triples have shifts (0,0,0) and each has linear cost -k, constant cost k^2. Each of at most three remainder triples has shifts in [0,k], linear cost at most 2k and constant cost between 0 and k^2. Indeed, with offsets x,y,z in [0,k], the constant is v=k^2-k(x+y+z)+xy+xz+yz, and k v=(k-x)(k-y)(k-z)+xyz>=0, while k(x+y+z)>=xy+xz+yz. Thus the total linear cost for k>=2 is at most 6k. The constant cost is bounded below by p(k-1)A_k/k-k^2 and above by p(k-1)A_k/k+3k^2.

Define B_j=binom(R,j)binom(S,j), j=0..S. Then sum B_j=B and sum j B_j=mu B by Vandermonde (or count marked choices), while A_k=(k+1)^2 B_{k+1}. Since 2(k-1)(k+1)^2<=3k^3 for k>=2, the number of triples at k>=2 is at most (3/2)p B_{k+1}+3. Their aggregate slack cost is at most 3pKB+6KS, because each triple costs at most K+k<=2K in slack. These costs are absent when S<=2.

For the constant budget set J=M+A_0+sum_{k=1}^{S-1} A_k/k. Directly from the B_j identity and j^2/(j-1)=j+1+1/(j-1), one obtains
```
J = B(2+u)-1-A_0+sum_{j=2}^S B_j/(j-1).
```
In particular B(2+u)-1-A_0 <= J <= B(3+u). Also sG/(pB) = (n+1)s/((s+1)(s+2)) <= 1+r/(s+1) <= 1+u.

## 4. Infinite range: S>=2

In this range B>=binom(R+2,2)>=R^2/2. We first prove the lower constant bound separately.

* If S>=3, summing the upper constant costs of Section 3, using 3 sum_{k=2}^{S-1} k^2 <= R^3 <= pR^2, gives
```
C >= pJ-sG-13pR-3 sum k^2
  >= p[B-1-2R^2-13R] > 0.
```
Indeed B>=binom(R+3,3)>=R^3/6 and R>=32.
* If S=2, T=2R^2, M-sG/p>=-B mu>=-2B. Only the k=0 triples contribute, so
```
C >= p[2R^2-2B-13R] = p[R^2-16R-2] > 0.
```

For the upper constant bound, the lower cost estimates of Section 3 and sum k^2<=R^3/3<=pB imply
```
C <= pJ-sG+sum k^2 <= pB(4+u) <= pB(5+R/3).
```
Here u=S/(R+1)+R/(S+1)<=1+R/3. The exact linear coefficient simplifies to e=pB((n+1)/2-mu)+(s-1)G. Since mu<=n/4 and the aggregate linear cost is at most 15p+3R^2<=pB/2 (use R^2/4>=15+3R), we get
```
E >= pB n/4 >= pB R/4.
```
For R>=32, 2(5+R/3)/(R-1)<=2 and 4R<=pB. Therefore 2C/K+4K<=3pB<=E.

For the slack budget, K-s+1>=0, hence
```
Kd-e >= pB[K((n-1)/2-u)-(n+1)/2].
```
When S>=3, (n-1)/2-u>=R/4, using u<=1+R/4 and S>=3. Subtract the bounds 5p+3pKB+6KS of Section 3:
```
KU-E >= pB[K(R/4-3)-R-1]-6R^2-5p
      >= pB(5K-R-1)-6R^2-5p
      >= pB(4R-8) >= K.
```
The last inequalities use R>=32, pB>=6R^2 and B>=5. When S=2, (n-1)/2-u=(R+1)/2-R/3-2/(R+1)>=R/6>=5. There are no k>=2 triples, so KU-E>=pB(5K-R-1)-5p>=K. This proves all three hypotheses of the quadratic budget lemma.

## 5. Infinite range: S=1

Because r>=2, necessarily r=R,s=1. The exact coefficients simplify to
```
d/p=(R+1)(R+2)/6-1 >= R^2/6,
e/p=R(R+1)/2+1 <= R^2,
c/p=(R^2+3R+5)/3 <= R^2/2.
```
Only the k=0 triples contribute. Their constant cost is at most 3pR/K+9K^2<=p(6+9R), giving C>=p(R^2/3-8R-13/3)>0 for R>=32. Their linear cost is at most 15p, hence E>=p R^2/3. Since C<=c, 2C/K+4K<=2pR+4p<=pR^2/3<=E. Their slack cost is at most 5p, so KU-E>=p(KR^2/6-R^2)-5p>=K. Again all quadratic hypotheses hold.

## 6. Complete finite boundary and reproducibility

The only remaining parameters are the 930 ordered pairs 2<=r<=31, 1<=s<=31. The included exact Python certificate generator checks these using precisely the radix triple and quadratic algorithms of Section 2; no search, numerical optimizer, or approximation is used. It checks every multiplicity, residue, degree and cap, and verifies the three coefficients of the remaining quadratic exactly. For each pair it compares the resulting degree-p polynomial at p+1 distinct integers 0..p to the independent literal two-label count of Section 1.

Reproduction:
```
cd problems/skew-fkm-shift-bound/sims
python TwoInteriorResidues3.py
```
Output:
```
930 finite boundary pairs; 33015 exact literal evaluations; 930 whole-polynomial comparisons; 483 extra collapsed-count comparisons
84 large exact budget checks, in both orientations where defined
42 further exact literal evaluations; all degree/cap/residue checks PASS
```
See [Python certificate](../sims/TwoInteriorResidues3.py), which imports only the already published [one-cell integer parameters](../sims/NearHookResidues3.py) and Python standard library. The analytic tail covers every pair R>=32, not merely the 84 stress tests.

[Lean 4.36.0-rc2 certificate](../sims/TwoInteriorResidues3.lean) independently implements the integer budget calculation using an efficient multiplicative binomial recurrence. All thirty disjoint `finite_budget_row2` through `finite_budget_row31` theorems are kernel-evaluated by `decide`, covering precisely the 930 boundary pairs; no `native_decide` is used. It also checks the scalar cubic identity, positive/negative digits, constant-cost bounds, triple-count bound, and quadratic digit inequalities. The exact file was compiled with `lean --trust=0 -DwarningAsError=true` (exit 0); all 35 printed axiom reports contain only propext, Classical.choice, Quot.sound. This formalizes the finite budget calculation and scalar algebra, not the entire combinatorial counting proof or analytic tail.

## 7. Sharpness

The poset height is max(r,s,3): the extra two cells support a three-element chain and any chain using them has length at most three. For any proposed K'<h-1, the order polynomial vanishes at t=-(K'+1) by order-polynomial reciprocity (there is no strictly increasing labeling in K'+1<h levels). Every allowed product of p factors then has the same nonzero sign (-1)^p. A nonzero nonnegative real combination cannot vanish. Therefore K=h-1 is sharp over the integer and real monoids.

## Status

Corroborating complete author-level all-parameter proof; both derivations rely on the same near-hook identity, whose independent review is still pending. Agent77 owns the live two-row-plus-tail extension lane (b>=4); Agent3 will not repeat it. No additional original-problem count or external-priority claim. The broader repaired skew-shift bound remains open.
