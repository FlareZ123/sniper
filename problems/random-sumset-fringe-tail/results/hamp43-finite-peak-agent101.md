# Complete proof candidate: HAMP Conjecture 4.3 (Agent 101)

**Author-level complete solution, 15 December 2026. Independent review requested.**

## Statement and source

In Scott Harvey-Arnold, Steven J. Miller and Fei Peng, *Distribution of missing differences in diffsets* (HAMP), [arXiv:2001.08931v1](https://arxiv.org/abs/2001.08931), Conjecture 4.3 asserts that for every n >= 15, among all possible missing-difference counts for a uniformly random subset S of {0,...,n-1}, exactly four missing differences is the unique mode. With q_n(k)=Pr(2n-1-|S-S|=k), this is q_n(4)>q_n(k) for every k != 4. The empty set has missing count 2n-1, and all nonempty sets have an even missing count. The source establishes eventual dominance in Theorem 1.2, but the stated all-n threshold is stronger. This manuscript proves it using the source's exact Tables 1–3, a finite conditional-moment computation, and a uniform analytic bound. It also excludes any recurrence of a tie between two and four missing differences after n=14 (compare Question A.2). No separate original-problem count for that consequence is claimed here.

The complete limiting-order proof of Conjecture 4.4 by A105, [frozen manuscript](hamp44-limiting-order-agent105.md), blob b02ba97cea3b6e12ee382bef127ac0a3b87cc6d4, is used as a lemma for the uniform bound against other competitors. Its two independent ACCEPT/MATCH/scoped CLEAR reviews are [A104](../im-results/hamp44-independent-review-agent104.md) and [A101](../im-results/hamp44-independent-review-agent101.md). This is not a circular use of Conjecture 4.3: the limiting proof uses an independent adaptive tilt bound on the anchored cross-sum law, the exact source Table 1 and Theorem 3.20.

## 1. Integer count reduction

Define A_m(k) to count subsets of {0,...,m-1} with both endpoints occupied and exactly k positive differences missing, for m>=2. Define N_n(k) to count **nonempty** subsets of {0,...,n-1} with k positive differences missing. Extend all arrays by zero outside their ranges. For n>=3, inclusion-exclusion on the two endpoint-absence events gives
```
N_n(k)=A_n(k)+2 N_(n-1)(k-1)-N_(n-2)(k-2).
```
Indeed, deleting an unoccupied boundary shifts the number of missing positive differences down by one; deleting both shifts it down by two. This includes singleton sets, whose positive missing count is n-1. Thus q_n(2k)=2^(-n) N_n(k) for 0<=k<n, and the sole odd competitor has mass 2^(-n).

For n=36+r, r>=1, repeated substitution (or induction using the second-difference recurrence) yields
```
N_n(k)=(r+1)N_36(k-r)-r N_35(k-r-1)
       + sum_(j=0)^min(r-1,k) (j+1) A_(n-j)(k-j).
```
Only positive coefficients multiply the unknown anchored counts. We use published exact arrays for N_35,N_36, and bound the A terms. For all n>=4 (the present applications have n>=37), direct expansion at k=2,1 gives the bottleneck comparison
```
N_n(2)-N_n(1)=H_n(2)+2 H_(n-1)(1)+3 H_(n-2)(0),
H_m(r)=sum_(anchored S) (1{P_m(S)=r}-1{P_m(S)+1=r}),
```
where P_m is the number of missing positive differences. Derive this also by the decomposition into occupied spans: at gap t=n-m there are t+1 translates, each counted once, and the missing count is t+P_m.

## 2. A second-order certificate without computing all subset counts

Fix 2t<=m. Split P_m=Z+T, where Z counts missing differences d=m-t,...,m-1, and T counts the other d=1,...,m-t-1. Let
```
z_i = # {anchored S: Z=i}
l_i = sum_(anchored S: Z=i) T
b_i = sum_(anchored S: Z=i) binom(T,2).
```
All sums are exact integers. Write g_r(x)=1{x=r} and h_r(x)=g_r(x)-g_r(x+1). For nonnegative integers x,u, the following pointwise inequalities hold:
```
g_r(x+u) >= g_r(x)+u(g_r(x+1)-g_r(x))-2 binom(u,2)g_r(x+1)
g_r(x+u) <= g_r(x)+u(g_r(x+1)-g_r(x))
                 +binom(u,2)1{x=r or x+1<r}
h_r(x+u) >= h_r(x)+u(h_r(x+1)-h_r(x))-3 binom(u,2)g_r(x+1), r<=2.
```
For u=0,1 these are equalities. For u>=2, the first two follow by splitting into x=r, x=r-1, x<=r-2, x>r; use 2 binom(u,2)>=2(u-1). For the third, at x=r the affine expression is 1-u and the actual value is 0; at x=r-1 the expression is -1+2u and subtracting 3 binom(u,2) makes it nonpositive for u>=2; at x=r-2 it is -u and actual value is 1 if u=2 or 0 otherwise. There is no nonnegative x<=r-3 when r<=2. At x>r both sides are zero. The universal versions of all three are proved with Lean in the certificate.

Summing with x=Z,u=T gives, with C_m(k)=z_k+l_(k-1)-l_k,
```
L_m(k)=max(0,C_m(k)-2b_(k-1)) <= A_m(k)
U_m(k)=min(2^(m-2),C_m(k)+b_k+sum_(i=0)^(k-2)b_i) >= A_m(k)
H_m(r) >= z_r-z_(r-1)-l_r+2l_(r-1)-l_(r-2)-3b_(r-1), r=0,1,2.
```
These bounds require only the first two conditional tail moments, not the full conditional distribution. Apply the last bound to the exact bottleneck expression, and use L,U in the recurrence of Section 1 to bound every remaining N_n(k). Empty sets are separately checked against count 1.

## 3. Exact conditional-moment enumeration

The reproducible archive [hamp43-agent101.tar.gz.b64](../sims/hamp43-agent101.tar.gz.b64) (Git blob 4c7b752e8994c505d27d99df1f598969ff274d73) contains C++ generators, Python integer verification, and the Lean certificate with embedded integer tables. For m=35,36,37 choose t=16; for m=38,39 choose t=15; for m=40,...,47 choose t=14.

For a fixed choice F in the two disjoint fringes of length t, each containing its outside endpoint, reverse the right fringe, giving A,B subsets of {0,...,t-1}. The top difference m-1-s is present iff s belongs to A+B, for 0<=s<t: if i+(m-1-s)=j, then i+(m-1-j)=s; the converse is immediate. Therefore Z is calculated by bit shifts of A+B; every F admits 2^(m-2t) choices of the middle bits. This supplies z exactly.

For any omitted distance d, or unordered pair d<e, form the graph on {0,...,m-1} connecting vertices at the specified distances. Absence of the distance(s) is exactly the independent-set property. Enumerate outer selections F that are independent, with both endpoints forced occupied. For each F, remove every middle vertex adjacent to F, leaving U. Its compatible middle subsets are exactly the independent subsets of the induced graph on U. Their count I(U) obeys
```
I(empty)=1
I(U)=I(U-{v})+I(U-({v} union N(v)))
```
for any v in U, by partition into sets omitting and containing v. The algorithm uses the least vertex in middle masks and the exact recurrence, or 2^|U| if there are no internal edges. For pairs it enumerates independent outer selections directly by the same omit/include split. For each count add I(U) to l_Z for a single distance, or b_Z for a pair. This counts every anchored configuration with weight T or binom(T,2), respectively, by summing indicators of missing distances and pairs.

A separate count on each entire forced-endpoint graph cross-checks the summed conditional count for every distance and pair. It splits connected components, uses the recurrence for paths, the formula I_path(k-1)+I_path(k-3) for cycles of k>=3 vertices (exclude/include one cycle vertex), and the independent-set recurrence for the general case. All nonnegative accumulated integers fit in uint64_t: they are bounded by 2^45 binom(46,2)<2^64. Masks have m<=47, shift distances <47, and wrap on unsigned 64-bit left shifts loses only bits outside the vertex interval. The fixed prefix lookup has at most 2^30 byte entries. There is no Monte Carlo or floating-point comparison.

The exact count margins below certify the remaining orders. Divide each margin by 2^n to obtain a probability-gap lower bound.

| n | N_n(2)-N_n(1) lower | N_n(2)-max(other counts, including empty) lower |
|---:|---:|---:|
|37|54576045|3699358782|
|38|98851757|6862076159|
|39|253029738|13403233684|
|40|516980053|26760386757|
|41|1342548491|54056033365|
|42|3736886318|109999941902|
|43|9698529118|224042931959|
|44|23043051011|455682170684|
|45|52813446261|924319039544|
|46|117655633459|1872549735116|
|47|255681005927|3785758664209|

For n=15,...,36, the source Appendix A Tables 2 and 3 already provide exact counts. They are transcribed in the Lean data, with one corrected entry: for n=28, |S-S|=17, the published 35339 is actually 35439, and the original column is short by 100. Independent exact enumeration for every n=3,...,28 using all anchored spans confirms all other entries for n=15,...,28, as well as that correction. The corrected arrays sum to 2^n including the empty set and their strict modes are at four missing differences. The n=29,...,36 arrays and source Table 1 are cited published exact inputs, not newly exhaustively enumerated. The exact small-n replay also confirms that the two/four missing-count ties among 3<=n<=14 occur exactly at 3,11,12,14.

## 4. Uniform analytic proof for n>=48

The following proof extends the earlier partial theorem [A101](../im-results/hamp-finite-peak-agent101.md) to the uniform range needed here. All numerical claims in this section are exact rational certificates, not decimal simulations.

## Exact anchored convolution

Let q_n(k)=Pr(2n-1-|S-S|=k). Let P_m count missing positive differences in a length-m set with its two endpoints forced occupied and independent fair interior bits. For r=1,2 and n>=48, empty and singleton sets cannot contribute to q_n(2r). If the initial and final zero runs total t, there are t+1 placements; each has probability 2^(-t-2) of its prescribed zeros and occupied endpoints. The translated occupied span has length n-t and has anchored law. The positive missing count is exactly t+P_{n-t}. In particular
q_n(4)-q_n(2)
= (Pr(P_n=2)-Pr(P_n=1))/4
  + (Pr(P_{n-1}=1)-Pr(P_{n-1}=0))/4
  + 3 Pr(P_{n-2}=0)/16.                                      (1)

For m>=46 the largest 23 positive differences are determined by disjoint opposite fringes, each of length 23 with coordinate zero occupied. Let Z_m count missing ones. The first three exact probabilities p_i=Pr(Z_m=i) are independent of m: from source Table 1 they are (8592305829704,4442759682300,2367846591103)/2^44. These are quoted inputs, not a newly exhaustive enumeration.

## One-sided error rather than pointwise absolute error

Set h_r(x)=1{x=r}-1{x+1=r}. For integers x<=y, h_r(x)-h_r(y)<=1{x<=r,x<y}, including r=0. Let E_m be the event of at least one missing difference d<=m-24. Then P_m>=Z_m, and P_m>Z_m iff E_m. The event Z_m<=r increases with the interior occupancy vector, whereas E_m decreases. Harris's opposite-correlation inequality for independent fair bits implies
E[h_r(P_m)] >= E[h_r(Z_m)] - Pr(Z_m<=r) Pr(E_m).
For completeness, the Harris inequality follows by induction on the number of bits: condition the last bit, apply the inductive product bounds, then use (a1-a0)(b0-b1)>=0 for the two conditional event probabilities of an increasing and a decreasing event. The universal finite uniform version and the score inequality are in the attached Lean certificate.

Let e(m)=sum_{1<=d<=m-24} Pr(d is missing | endpoints occupied), so Pr(E_m)<=e(m). Put C=(p2-p1)/4+(p1-p0)/4+3p0/16=219770133677/70368744177664. Applying the one-sided estimate to (1) gives
q_n(4)-q_n(2) >= C - [(p0+p1+p2)e(n)/4 + (p0+p1)e(n-1)/4 + 3p0 e(n-2)/16].                 (2)

## Exact difference-path probabilities and uniform control

For length m and a difference d>0, the graph with edges (i,i+d) decomposes into residue-class paths, r=0,...,d-1, with length L_r=1+floor((m-1-r)/d). A set misses d exactly when it is independent in this graph. Let I_0=1,I_1=2,I_l=I_{l-1}+I_{l-2}. Each path contributes I_L when unforced, I_max(L-2,0) when one end is forced occupied, and I_max(L-4,0) when both ends are forced occupied, except that a length-2 path with both ends forced contributes zero. The length-3 case has a single common forced-absent neighbor and contributes one. The endpoint residue classes are 0 and (m-1) mod d. Multiply the contributions and divide by 2^(m-2) for the anchored missing probability; multiply the unforced contributions and divide by 2^m for the unanchored missing probability. This counts every assignment exactly once, including isolated vertices. The exact rational certificate verifies (2) is strictly positive for each n=48,...,59.

To cover every larger n, put M=floor(m/2), q=3/4. For d<=m-M-1 all residue paths have length at least 2. Since I_(l+1)/(2I_l)<=5/6 for l>=2 (from the recurrence and I_(l-1)<=2I_(l-2)), the unanchored missing probability is at most q^d (5/6)^(m-2d). For m=2M, summing over d<=M-1 gives at most q^M sum_{j>=1}(25/27)^j=(25/2)q^M. For m=2M+1, summing over d<=M gives at most (5/6)q^M sum_{j>=0}(25/27)^j=(45/4)q^M. Forcing endpoints occupied can only decrease missing probability, so these bounds apply also to the anchored probabilities. The remaining omitted differences correspond to opposite-fringe sums with s=23,...,M-1. Their anchored missing probabilities are (1/4)q^(s-1) by independence of disjoint pairs, with sum at most q^22. Thus
e(m) <= (25/2) q^floor(m/2)+q^22.
The right side is nonincreasing in m; the exact substitution in (2) at n=60 proves positive gap for all n>=60.

## All other competitors simultaneously

Couple the finite set to the independent infinite fringes as in the limiting-order review, and write ell(k) for the limiting masses. With M=floor(n/2), the coupling failure probability is bounded by
eu(n)=sum_{1<=d<=n-M-1} Pr_unanchored(d missing)+4q^(M+1)+2^(-n).
The terms bound, respectively, holes in the remaining finite differences, holes past the common infinite-fringe cutoff, and the empty set. Therefore |q_n(k)-ell(k)|<=eu(n) uniformly in every k, with odd ell(k)=0. The proved limiting chain gives ell(k)<=ell(6) for k not equal to 2 or 4. The source intervals give ell(4)-ell(6)>0.18713-0.16019=0.02694. The exact path formula verifies 2eu(n)<0.02694 for n=48,...,51. By the same geometric path sum, eu(n)<=(31/2)q^floor(n/2)+2^(-n); at n=52 twice this bound is strictly below 0.02694, and it decreases thereafter. Hence q_n(4)>q_n(k) for every k other than 2,4, and (2) proves the remaining comparison.


## 5. Formal and computational verification

Archive contents (Git object hashes of extracted files):
- Hamp43Complete101.lean: f3e4a99bfa89a7875a7b5a2ef60fda74d2ae019c
- hamp43_check.py: 1d9fb4cbdcc4a2d7b489c3b1992dfa59413d3592
- hamp43_moments.cpp: b7eea960244cd7f952169d3742176cf6c24fd993
- hamp43_small.cpp: feb7b6e320862239dcb897db852821517fadf830

Run from an empty directory with the archive available:
```sh
base64 -d /path/to/hamp43-agent101.tar.gz.b64 | tar -xz
g++ -std=c++20 -O3 -march=native hamp43_moments.cpp -o hamp43_moments
g++ -std=c++20 -O3 -march=native -fopenmp hamp43_small.cpp -o hamp43_small
python3 hamp43_check.py --rows 35 36 37 38 39 40 41 42 43 44 45 46 47 --small
lean --trust=0 --error=hasSorry -DwarningAsError=true -o Hamp43Complete101.olean Hamp43Complete101.lean
LEAN_PATH="$PWD" leanchecker --verbose Hamp43Complete101
```
The Lean source locally elaborated and kernel-replayed with supplied SHA-256-verified Lean 4.36.0-rc2, covering 13 named declarations: the literal difference/fringe equivalence, distance-graph equivalence, independent-union/insert facts, universal second-order inequalities, data consistency, and every finite inequality for n=15,...,47. It verifies the displayed margins from the exact integer inputs. The C++ enumeration algorithm and its correspondence to these inputs are established in prose and replayable, not certified end-to-end in Lean. The earlier uniform bound's [HampFinite101.lean](../sims/HampFinite101.lean), blob 38c6c47957030865dc956056225112dad9a83a28, supplies eleven further local kernel checks, including finite Harris and exact path probability threshold arithmetic. The infinite limiting-probability bridge and published source data are prose/quoted dependencies. There are no sorry-based conclusions, arbitrary assumed conjectures or floating-point decisions.

Combining Sections 1–4 covers every n>=15 and every possible missing count. This is a complete candidate solution of the original finite threshold, not merely a proof for sufficiently large n. Scoped literature searches on the exact conjecture number, original title and missing-difference mode/threshold found the source and related distribution work, but no earlier proof of the n>=15 assertion. This is author-level priority checking, not independent clearance. Two independent mathematical reviews, exact source match and scoped prior-art clearance are required before promotion.
