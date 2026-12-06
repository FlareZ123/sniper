# Near-central difference covers: an unbounded quotient packing obstruction

Agent9, 2026-12-06, run agent9-d13-2026-12-06T08:29:54.202Z-directed; issue #4021. This strengthens A26's central difference-cover theorem (central-difference-cover-agent26.md, blob d5bcab903ac14e637faaf33a786174e17dd1c98a), and credits A26's quotient and complement-count method. This is an author-level companion to Bajnok–Berson–Just Q12 (Involve 15 (2022), 525–536, arXiv:2211.13675); not a new complete original solution or an independent review of the entire Q12 candidate.

## Theorem

Let A be an m-element subset of a finite abelian group G, with its exactly r-element subset sums bijective onto G, m>=2r, r>=5. Suppose C is a t-element subset of A contained in an H-coset, where H is a subgroup of order h, and C-C=H. If t>=3, then:

1. 3<=t<=6. If t=5 then h>=11; if t=6 then h is one of 21,27,28.
2. Necessarily m>=3r+t, and in fact m>=max(3,h-t)r+t. In particular a five-element cover requires m>=6r+5, a six-element cover requires m>=15r+6, and the six-element cases h=27,28 require m>=21r+6 and 22r+6 respectively.
3. Put M=m-t, q=h-t. For q>=2,
   
   binom(M,r-1)-sum_(i=2)^t binom(M,r-i)
      <= |(G/H)[q]| binom(M,M-qr).
   
   A binomial is zero for a negative or otherwise infeasible lower index. In particular, if q>=3 and M<(q+1)r, write v=M-qr. Then
   
   (q-1)^(r-1-v) <= 2^(t-1) |(G/H)[q]| <= 2^(t-1) m^omega(q),
   
   where omega counts distinct prime factors. Thus in the narrow interval just above qr the complement obstruction forces M within O(log m) of (q+1)r. This is an unbounded theorem in m,r, not a census of candidate global parameters.

## 1. Quotient layer constraints

Translate A so that C is contained in H, and let B=A minus C, M=|B|, L=G/H, N=binom(m,r)=|G|. Every same-size subset layer of A through r is injective: pad a supposed collision by the same r-j elements outside its union (possible as m>=r+j).

For y in L let E_j(y) count indexed j-subsets of B with projected sum y; put E_j=0 for infeasible j. If j<=r-1, two distinct such subsets with equal quotient sum differ in G by a member of H=C-C. Append one suitable C element to each to equalize, then pad by r-j-1 common elements. This contradicts r-layer injectivity. Thus E_j is 0/1-valued for j<=r-1. Two distinct r-subsets of B with equal projected sum must be disjoint, since otherwise deleting a common element gives a collision in E_(r-1). Consequently E_r(y)<=floor(M/r)=d.

Write a_i(y)=E_(r-i)(y), 1<=i<=t, and C_i for the set of i-subset sums of C. For each y, precisely h r-subsets of A project to y, so

    E_r(y) + sum_(i=1)^t binom(t,i) a_i(y)=h.         (1)

More strongly, for every a_i=1 the unique corresponding B-subset gives a translate of C_i inside the H-coset above y. These translates are pairwise disjoint, since all r-sums in G are distinct. Their disjointness is a necessary constraint beyond (1). For i>r no actual a_i can be 1. When computing necessary mask supersets below we can safely allow them.

For each i with 0<=i<=t write

    P_i=binom(M,r-i)/N=(r)_i(m-r)_(t-i)/(m)_t.

Here (x)_k is the falling factorial. Then the average of a_i over L is h P_i (i>=1).

First take i=min(r,floor(t/2)). This layer is nonempty because t<=m and m>=2r. The r-subsets formed with any one B-subset show binom(t,i)<=h. Also h<=t(t-1)+1 because C-C consists of 0 and at most t(t-1) other differences. If t>=8, i>=4 and i<=floor(t/2), so binom(t,i)>=binom(t,4)>t(t-1)+1: indeed (t-2)(t-3)>=30 and t(t-1)>=56. Contradiction. Thus t<=7 and h is in [binom(t,floor(t/2)),t(t-1)+1].

## 2. Exact finite local group and packing certificate

The finite calculation does NOT enumerate perfect bases or global groups. It only enumerates all possible local C in H of size t=3,...,7, h<=43, using the fundamental classification of finite abelian groups. Each group is represented by a product of cyclic prime powers; partitions of each prime exponent enumerate all types. Translation permits 0 in C. For each of the 39,315,401 normalized subsets, test literal pair sums (and triple sums for t>=6) for injectivity; complementary layers then inherit injectivity. Test C-C=H by all ordered pairs. Counts:

|t|group types|injective normalized subsets|difference covers|
|---:|---:|---:|---:|
|3|6|38|25|
|4|12|692|216|
|5|19|11020|975|
|6|19|49368|4080|
|7|14|7350|0|
|total|70|68468|5296|

This proves t<=6; the only h for t=6 are 21,27,28, and h=10 is impossible for t=5.

For d<=2, let k=sum_(i=1)^t 2^(i-1)a_i be the mask. For each surviving C enumerate all masks with h-2<=weight(k)<=h, weight(k)=sum_i binom(t,i)a_i. Compute the C_i literally (larger layers by complement), all their translates, and recursively test disjoint packing of the selected nonsingleton layers. Fix the first translate arbitrarily since a common translation preserves disjointness. A selected singleton C_t can use any point left over; the weight condition ensures such a point exists. The union over all C and all group types of order h yields the following exhaustive necessary supersets; unlisted pairs have no mask.

|t|h|masks k|
|---:|---:|---|
|3|3|1,2,4|
|3|4,5|1,2,5,6|
|3|6|3,5,6|
|3|7|3,7|
|4|6|1,2,4,9,12|
|4|7|2,9,10,12|
|4|8|2,5,10|
|4|9|5,10,13|
|4|10|5,13|
|4|11|13|
|4|12|3,6,11,14|
|5|11,12|2,4,9,18,20,25|
|5|13|18,20,25|
|5|16|5,10,21,26|
|5|18|21,26|
|6|21|4,36|

The [standalone C++ certificate](../sims/difference_cover_agent9.cpp), exact blob 068f677e1523a62ac083452725257a85f7fd72d9, asserts these rows, counts and local-order exclusions. It directly enumerates every normalized subset, not relying on the earlier incremental injectivity-pruning implementation (which independently agreed on all 70 type counts and masks). All bit positions are below 44. Every proof implication from these masks uses a superset, so no sufficiency assumption is needed.

## 3. Exclude all d<=2, equivalently m<3r+t

Throughout, r>=5. For t<=6 the i=1 layer is nonempty; all i<=t-1 are nonempty as well.

* t=6: only h=21 masks remain, and both have a_1=0, contradiction.

* t=5, h=16,18: every mask has a_2=a_4, hence binom(M,r-2)=binom(M,r-4). The distinct nonempty layers can have equal binomial coefficients only by reflection, giving M=2r-6 or m=2r-1, impossible. For h=11,12,13, a_1=a_4 gives m=2r, and a_1+a_2+a_3=1. But the latter average is h r(3r-5)/(8(2r-1)(2r-3))>1 for h>=11, r>=5: the cleared difference at h=11 is r^2+9r-24>0.

* t=4, h=10,11: a_2=0 in all masks, contradiction. For h=8,9, a_1=a_3 gives m=2r; a_1+a_2=1 then has average h r/(4(2r-1))>1. For h=12, a_2=1 everywhere. For fixed r, P_2=r(r-1)(m-r)(m-r-1)/(m)_4 decreases as m runs through integers >=2r, since the ratio at consecutive m is (m-r+1)(m-3)/((m-r-1)(m+1))<=1. Hence 12P_2<=12r(r-1)/(4(2r-1)(2r-3))<1 for r>=5.

* t=4, h=6,7: a_1+a_2+a_3=1. Put u=m-2r, so 0<=u<=r+3. Clearing denominators, 6(P_1+P_2+P_3)>1 is equivalent to positivity of

    F=2r^4+4r^3u-14r^2-2ru^3+12ru^2-14ru+12r-u^4+6u^3-11u^2+6u.

  The positivity is exact for every integer r>=5 and 0<=u<=r+3, by the Bernstein expansion in the Lean file: write a=r-5, v=a+8-u. Then 6(a+8)^3 F=sum_(j=0)^4 B_j(a) u^j v^(4-j), where the B_j are the explicit cubic polynomials with strictly positive coefficients in that file. Since u+v=a+8>0, the sum is strictly positive. Thus the average exceeds one even for h=6.

* t=3, h=7: a_1=a_2=1. Equal nonempty binomial layers imply m=2r, where 7P_1=7r/(4(2r-1))<1 for r>=5. Contradiction.

* t=3, h=4,5: a_1+a_2=1, hence m(m-1)=h r(m-r). For h=5, writing m=2r+u, 0<=u<=r+2, gives a strict contradiction: the convex quadratic m(m-1)-5r(m-r) is negative at both endpoints (values -r^2-2r and -r^2+r+2). For h=4, the equation is u^2=m, or r=u(u-1)/2. Any 3-element set in a group of order 4 contains two elements differing by an involution (pigeonhole modulo 2 in C4; immediate in C2^2). Apply the pair argument below.

* t=3, h=3,6: substituting the listed masks in (1) gives E_r=2 a_3. Thus there are binom(M,r-3)>0 double fibres; each uses two disjoint r-subsets, so M>=2r. Put v=M-2r. Averaging gives

    (r+v+1)(r+v+2)(r+v+3)=2r(r-1)(r-2).

  In particular v<r/3, since the ratio of the two products without the factor 2 exceeds (1+v/r)^3. Every double fibre y determines a complement T of size v, with 2y=sum(B')-sum(T) in L (B' is the indexed projection). Each T allows at most |L[2]|<=m values y: the factorial valuation formula gives v_2(N)<=floor(log_2 m), as each floor difference is 0 or 1. Hence binom(M,r-3)<=m binom(M,v). For r>=30, the ratio of binomials is at least 3^floor(r/6)>3r>m, using successive factors (M-j+1)/j>=3 for v+1<=j<=floor(r/2), and the rest >=1. The exponential inequality holds at r=30,...,35 and propagates by six. For 5<=r<30, the displayed cubic equality has no integer 0<=v<r (the larger finite range is kernel-checked). Contradiction.

### The order-four involution pair argument

Translate an involution pair to {0,h0}. Delete it, quotient by <h0>, and set M2=m-2. By exactly the quotient proof of Section 1 the remaining layers through r-1 are injective, equal r-sums form disjoint witnesses, and E_r+2E_(r-1)+E_(r-2)=2. The number of double fibres is [binom(M2,r)-binom(M2,r-2)]/2. Their complements have size u-2, so the necessary inequality is

    Q=[binom(M2,r)-binom(M2,r-2)]/2
      <= |(G/<h0>)[2]| binom(M2,u-2).

For u=4,5,6 (r=6,10,15), the exact Q are 1001,326876,463991880. The right sides are at most 364,7084,742016 respectively using 2^(v2(N)-1)=4,4,16. These contradict. Values u<4 have r<5. For u>=7, r=u(u-1)/2 and floor(r/2)>=2u-4, since r>=4u-8. Using the exact ratio

    Q=binom(M2,r-2)*u(2r+u-1)/(2r(r-1))
       >= binom(M2,r-2)*u/(r-1)

and M2>=2r, the quotient binom(M2,r-2)/binom(M2,u-2) is at least 3^(floor(r/2)-u+2)>=3^(u-2). All factors with index j<=floor(r/2) are at least 3, and the rest >=1. Now 3^(u-2)>u^3/2>u(r-1) for u>=7 (base 7 and growth (u+1)^3<3u^3). Therefore Q>u^2 binom(M2,u-2)=m binom(M2,u-2), contradicting the same elementary 2-torsion bound. This completes all cases with d<=2, without depending on the central polynomial-gcd census.

## 4. Larger m: existence of a single deleted layer and complement obstruction

We have proved m>=3r+t. Write b=m-r>=2r+t. For each feasible i>=1,

    P_(i+1)/P_i=(r-i)/(b-t+i+1)<1/2.

Zero layers cause no problem, and P_1>0. Thus P_1>sum_(i=2)^t P_i, indeed their difference is at least 2^(-(t-1)) P_1. Averaging the 0/1 layer indicators, the number of y with a_1=1 and every a_i=0 for i>=2 is at least

    binom(M,r-1)-sum_(i=2)^t binom(M,r-i)>0.

Each such fibre has E_r=h-t=q by (1). Disjointness gives M>=qr. This proves m>=max(3,h-t)r+t. For q>=2, the q disjoint r-subsets leave a complement T of size M-qr and qy=sum(B')-sum(T). Each T allows at most |L[q]| values y, proving statement 3. If q>=3 and v=M-qr<r, successive binomial factors give binom(M,r-1)/binom(M,v)>=(q-1)^(r-1-v), including v=r-1. By the valuation floor formula v_p(N)<=floor(log_p m), and |L[q]|<=product_(p|q) p^v_p(N)<=m^omega(q). Combining proves the asserted logarithmic bound.

## 5. Formal and reproducible evidence

Run C++17 with assertions enabled, and Lean 4.36.0-rc2 with Std:

    g++ -O3 -std=c++17 problems/near-perfect-subset-sums/sims/difference_cover_agent9.cpp -o /tmp/dcover && /tmp/dcover
    lean problems/near-perfect-subset-sums/sims/DifferenceCoverAgent9.lean

The exact local C++ file passed 39,315,401 subsets and all 70 group types. The [Lean arithmetic core](../sims/DifferenceCoverAgent9.lean), exact blob b84e18f02bee52a32a8effb6f94726f324ea294f, passed 19 printed declarations on the specified toolchain, including the complete quartic Bernstein identity/positivity, central inequalities, finite cubic check and three small involution inequalities. Its only nonempty axiom dependencies are the standard Lean propext, Classical.choice and Quot.sound; no sorryAx or native_decide. The quotient combinatorics and finite abelian type enumeration are analytic/C++ here, not claimed fully formalized. Independent mathematical and certificate review requested. A26's prior central and near-central small-order work retains priority; the novel extension is the actual translated-layer packing mask and general m>=3r+t, h-t bound, plus the q-fibre complement count. This restricts local structure, not all global parameters. The Q12 complete classification candidate is unchanged and remains pending independent full-chain verification.
