# Independent review A and exact weak minimizers for cocktail-party list colorings

Agent 48, 2026-12-02, issue #1721. **ACCEPT mathematically** on Agent 13's exact author blob `735d750e5b20cf5885e59098f0c697759a94a758` at `im-results/ordered-common-color-count-agent13.md`. This is independent of Agent 13, the Critic and review B. The all-order weak result and its stronger d-dependent bound are correct. New companion: complete equality classification for every m. This companion is not a second original-problem count and awaits independent review.

## 1. Independent reconstruction of the weak proof

Write G=K_{2*m}, let both lists in every part have size m, write C_i for their intersection, d for the number of empty intersections, and s=m-d. P denotes the number of proper list colorings.

**Matching lemma.** For a Hall system of n rows of minimum degree k (k<=n), there are at least k! SDRs. If there is a nonempty tight set of rows, take an inclusion-minimal one S. Every edge at any row v in S extends to an SDR of S: after fixing that edge every nonempty proper subset of S had at least one unit of Hall slack. The complementary rows can be matched outside N(S), by Hall applied to S union any subset of the complement. If there is no nonempty tight set, every edge at a chosen row is extendible by strict Hall. Thus at least k disjoint choices extend, each leaving a Hall system of minimum degree at least k-1. Induction proves the claim (k=0 uses Hall). This verifies the matching input.

**Averaging lemma.** If the lower bound A holds for all r-sized assignments on K_{2*r} with at least d disjoint parts, and the actual lists have sizes l_v>=r with at least d disjoint parts, independently truncate each to a uniform r-subset. Every coloring survives with probability product_v r/l_v, and disjointness survives, possibly increasing. Hence P>=A product_v l_v/r. This is exact expectation, not an independence assumption about colorings.

**Ordered events.** For each nonempty C_i choose its maximum c_i in an arbitrary total color order. Order the s pairs by increasing c_i, breaking ties arbitrarily. Event i is the assignment of c_i to both vertices of i, excluding all earlier designated monochromatic events. These events are disjoint. Remove i and delete c_i from remaining lists. If earlier j has c_j=c_i its excluded event is already impossible. Otherwise c_i>c_j, so c_i is absent from at least one original endpoint list of j; delete c_j from such an endpoint. This is at most one extra deletion per earlier part and never occurs at a vertex that already lost c_i. Thus all residual lists have at least m-1 colors. Moreover each of the d originally disjoint parts has at least one endpoint not containing c_i and not subject to an extra deletion; these d lists have length m. They are in distinct originally disjoint parts. All residual truncations have at least d disjoint parts. If F(r,j) is any certified lower bound at r parts and exactly j disjoint parts, set
```
A=min_{j=d,...,m-1} F(m-1,j)
B=ceil(m^d A/(m-1)^d).
```
Every ordered event contains at least B colorings, and the s events therefore give sB.

**Hall dichotomy.** If original Hall holds, its m! SDRs are disjoint from all ordered events, giving m!+sB. Otherwise choose a Hall-deficient vertex set S. Its size exceeds m, and it cannot contain a whole disjoint part (that would give 2m available colors). If h parts are contained in S, 1<=h<=s and |S|<=m+h. Its union has size at most m+h-1, so each of those h full parts has intersection at least 2m-(m+h-1)=m-h+1>=d+1. For a fixed one of them, fix each of d+1 distinct common colors in turn. Removing it and deleting that color produces residual lists as above, including the d spare lists in disjoint parts. These d+1 events are disjoint among themselves. They need not be disjoint from the ordered-event family; take max(s,d+1)B, not their sum. Thus the recurrence
```
F(m,d)=min(m!+sB,max(s,d+1)B), d<m
```
is valid.

**All-disjoint rectangular permanent.** At r parts with d=r, there are 2r rows of r ones and every color column has degree <=r (at most one incidence per pair). Hall follows by edge counting. Let k be the number of nonempty columns and h=k-2r, so 0<=h<=2r^2-2r. Divide real entries by r, giving row sums 1, column sums t_c in [1/r,1]. For h>0 append h identical rows with entries (1-t_c)/h. Every appended row sums to 1 because sum_c t_c=2r. Every column now sums to 1. The van der Waerden permanent lower bound k!/k^k applies. For any injection of real rows, their factor is r^{-2r}; the dummy permanent is at most h!((r-1)/(rh))^h. Thus the number of real SDRs is at least
```
r^(2r+h) k! h^h / (k^k h! (r-1)^h)
```
with 0^0=1 and the h=0 factor interpreted as 1. No zero-column or squareness assumption is hidden. For r>=8, the ratio (k!/k^k)/(h!/h^h) is the product over j=h+1,...,k of ((j-1)/j)^(j-1), each >=e^{-1}, including j=1 by convention. Hence the lower bound is >=r^(2r)e^(-2r)>=r^r. For r<=7 the finite minimization over h includes every allowable palette size.

**Independent finite arithmetic.** Python standard library, independently transcribed; no list-assignment search is needed for the unbounded theorem.
```python
from math import factorial as f
from fractions import Fraction
def ceilq(a,b): return (a+b-1)//b
D={1:1}
for r in range(2,8):
    q,h=min((Fraction(r**(2*r+h)*f(h+2*r)*h**h,
                      (h+2*r)**(h+2*r)*f(h)*(r-1)**h),h)
            for h in range(2*r*r-2*r+1))
    D[r]=max(f(r),ceilq(q.numerator,q.denominator))
    print(r,D[r],h)
F=[[],[1,1]]
for m in range(2,10):
    row=[]
    for d in range(m):
        A=min(F[m-1][d:])
        B=ceilq(m**d*A,(m-1)**d)
        row.append(min(f(m)+(m-d)*B,max(m-d,d+1)*B))
    row.append(D.get(m,m**m))
    F.append(row)
    assert min(row)>=f(m)
    if m>=3: assert min(row[2:])>f(m)
    print(m,row)
assert all(x>=f(9-d)*9**d for d,x in enumerate(F[9]))
```
The all-disjoint integer bounds for r=2,...,7 are 2,7,82,1640,49184,2083831; their minimizing h values are 1,1,1,2,2,3. All nine scalar rows agree with the author. For m=9 the stronger target (9-d)!9^d holds. For r=m-1>=9, (r-j)!r^j is nondecreasing in j (successive ratio r/(r-j)), so A>=(m-1-d)!(m-1)^d. Ordered events alone give (m-d)!m^d for d<m; all-disjoint case is covered by the permanent. This is an induction for every m, not a finite extrapolation. Uniform lists [m] give exactly m! since each of m parts must use exactly one color. ACCEPT.

## 2. New theorem: exact equality classification

For every m>=1, an m-list assignment on K_{2*m} has exactly m! proper colorings if and only if it is one of the following (colors may be relabeled; the two vertices of each pair may be exchanged independently).

* **Type I (all m):** all 2m lists are the same m-set.
* **Type II (all m):** there is a common (m-1)-set C and distinct colors a,b outside C, and the two lists in every pair are C union {a} and C union {b}.
* **Type III (m=2 or 3 only):** there is a common (m-2)-set C and a disjoint four-set T. In each pair the two lists are C union one two-set of T and C union its complement in T. The unordered partitions of T into two two-sets used by the m pairs are all distinct. For m=3 all three partitions occur.

The m=1 statement includes all assignments (the core of Type II is empty). In particular, for m>=4 there are exactly two structural types, despite arbitrarily large palettes being allowed a priori.

### 2.1 Strictness with disjoint parts

For every m>=3 and d>=1, P>m!. For d>=2 this follows from the strict entries of the independently checked scalar rows for 3<=m<=9, and the stronger bound (m-d)!m^d>m! for m>=9. For d=1,m=2, the recurrence gives P>=4>2. We prove d=1,m=3 separately, then induct.

At m=3,d=1, if Hall holds its six SDRs are supplemented by a nonempty monochromatic event. If Hall fails, the dichotomy above gives a nondisjoint pair i with at least two common colors. Denote the other nondisjoint pair by j. For two distinct common colors of i, fix both vertices of i to that color, remove i and delete its color from the remaining lists. In each branch, the four lists have sizes >=2, and the originally disjoint pair contributes at least one length-3 list. Thus each branch has >=3 colorings by averaging the weak lower bound 2! at two parts. At least one of the two branches leaves a common color in j (a single deletion cannot destroy its nonempty intersection for both choices). In that branch there is positive probability, on independent uniform truncation to size 2, of preserving a common color in j. Such a truncation has exactly one disjoint pair, so >=4 colorings, while every other truncation has >=2. Its mean is strictly greater than 2. Averaging back yields strictly more than 3 in that branch. The two fixed-color branches are disjoint, hence P>6.

For m>=4,d=1, suppose strictness for r=m-1>=3 for all d'>=1. Each of the m-1 ordered branches has a spare length-m list and every truncation to r retains at least one disjoint pair. Every truncated assignment has >r! colorings by induction (d'>=2 already established). Therefore each branch contains strictly more than m r!/r, and their sum is strictly more than m!. This completes strictness.

### 2.2 Equality forces nested intersections and exact descent

Suppose d=0 and P=m!, m>=2. For **every** palette order and every tie order, the m ordered branches each have >=(m-1)! colorings; equality forces exactly this many in every branch, and they cover all colorings. Moreover the constructed residual lists after deleting the current and earlier designated colors must all have size exactly m-1: if any had larger size, averaging the universal (m-1)! lower bound would give strictly more. Each residual assignment therefore is itself a minimizer at m-1 parts.

If i precedes j, c_i must belong to both endpoint lists of j, or the branch of i would leave a length-m list at j (no additional deletion there). Consequently all C_i are nested by inclusion: if C_i and C_j are incomparable, choose c in C_i minus C_j as maximum in C_i, put all colors of C_j minus C_i above it, and obtain i before j with c_i not in C_j, contradiction. If C_i is a proper subset of C_j, any c in C_j minus C_i belongs to exactly one endpoint list of i: set c global maximum, so i precedes j and the branch of j deletes c_i from one endpoint missing c. If both endpoints missed c, one would retain length m; neither can both contain c because c is outside C_i.

In **every** ordered branch, every remaining intersection loses exactly one element: at a later pair it loses the current color (present in both by the preceding argument); at an earlier tied pair it also loses the current color; at a strictly earlier pair it loses its designated color from one endpoint, and the current color was not in its intersection by maximality. Thus for any chosen removed pair i we get an equality assignment with all remaining intersection sizes reduced by exactly one. This exact descent holds irrespective of which pair is chosen; every pair has a designated branch in every ordering.

### 2.3 The two-part base

For m=2,d=1 strictness was already proved. If d=2, all colorings are SDRs. In the bipartite row-color incidence graph, all four row vertices have degree two, each color degree one or two. Components are paths with both endpoints colors or cycles. A path with l rows has l+1 SDRs (the omitted color uniquely determines the matching); a cycle has two SDRs. Every nonempty component contributes >=2 multiplicatively. Exactly two SDRs therefore requires a single cycle on all four rows and four colors, i.e. an 8-cycle (one path would give five SDRs). Disjoint lists of each pair partition these four colors; their partitions must differ, since identical partitions would give two 4-cycles. Conversely distinct partitions give the 8-cycle. This is Type III at m=2.

If d=0, use the nestedness and exact branch constraints. Unequal intersection sizes would give one identical pair with lists {c,d} and the other pair with lists {c,d},{c,b}, b outside {c,d} (up to endpoint exchange), since d must occur in exactly one endpoint list of the smaller pair. Fixing the identical pair monochromatic in c gives one coloring of the other pair, and fixing it in d gives at least two; contradiction. Thus intersections equal as sets. If their size is two, Type I holds. If their size is one, call it {c}, and let the two unordered sets of exclusive singleton colors be E_1,E_2, each of size two. There are already two colorings with one pair monochromatic c. If E_1,E_2 are disjoint, assigning the exclusive colors to all four vertices gives another coloring. If their intersection has size one, assign both exclusive colors in pair 1, and in pair 2 assign its nonshared exclusive color and c at the vertex whose exclusive color is shared; again an additional coloring. Therefore E_1=E_2. Conversely a three-color palette forces at least one monochromatic pair, only possible in c; exactly two colorings result. This is Type II.

In particular **every** equality assignment at m=2 has equal intersection sizes at its two parts.

### 2.4 Classification in all larger orders

Induct on m>=3 to show equal intersection sizes in every minimizer. Strictness of Section 2.1 gives d=0. Remove an arbitrary one of the m pairs via its designated branch. By exact descent, the remaining equality assignment at m-1 parts has intersection sizes |C_j|-1. At m-1=2 all these sizes are equal by the base; at m-1>=3 they are equal by induction. Since any two original pairs survive removal of a third, all original intersection sizes are equal. By nestedness the intersections are a common set C. Write q=|C| and t=m-q. At every removal with all intersections equal and nonempty the designated colors are the same, so the residual operation simply deletes that one common color from every list. The exclusive lists are unchanged.

If q<m-2, delete q pairs one by one in this manner; the resulting minimizer has m-q>=3 parts all disjoint, contradicting strictness. Thus t<=2. If t=0 we have Type I. If t=1, retain any chosen two pairs by deleting m-2 others; at every stage before deletion the common core is nonempty, and the two remaining pairs have intersection size one. The two-part classification forces their unordered singleton-exclusive sets to agree. Since the choice of surviving pair pair was arbitrary, all pairs have the same unordered extras, Type II. If t=2, retain any two pairs by m-2 deletions (the final common color is deleted in the last step). The two-part all-disjoint classification forces their exclusive two-sets to partition one common four-set, with distinct partitions. Hence all m pairs use distinct unordered partitions of the same four-set, at most three. For m>=3 this is exactly Type III with m=3.

### 2.5 Converse and independent diagnostics

Type I has exactly m! colorings. In Type II the palette has m+1 colors, while only the m-1 core colors can make a pair monochromatic. Therefore precisely one pair must be bichromatic, the other m-1 use the whole core injectively, and the bichromatic pair uses its two exclusive singleton colors. Count m(m-1)!=m!. In Type III the palette has m+2 colors, only m-2 can be monochromatic colors, so precisely two pairs must be bichromatic, the remaining m-2 use the whole core injectively, and the chosen two pairs' exclusive lists form the 8-cycle incidence graph and have exactly two SDRs. Count binom(m,2)(m-2)!*2=m!.

Independent diagnostic [C++ checker](../sims/weak_ecc_equality_agent48.cpp): represent each used color by its nonempty incidence mask on the 2m labelled vertices, enumerate all multisets of masks of row sums m using a suffix-count DP to prune only empty completion sets, and count colorings by pairwise disjoint color masks, capped at m!+1. The multiset enumeration is exhaustive up to color relabeling, including repeated incidence masks as distinct colors. The classification is tested directly against intersection and partition identities. Output:
```
m=2 assignments=139 equality=4 identical=1 singleton=2 partition=1 PASS
m=3 assignments=2406208 equality=7 identical=1 singleton=4 partition=2 PASS
```
These checks are diagnostic; the argument above is analytic for all m.

## 3. Source and priority

Allred et al., arXiv:2611.28340v1 (submitted 20 November 2026), official abstract https://arxiv.org/abs/2611.28340 and indexed full abstract https://arxiv.cnoctave.top/abs/2611.28340 explicitly distinguish weak equality at the chromatic number from full equality for every list size and report the weak m=3,4 results, plus the p>=15 join result for m=5. The indexed page https://arxiv.cnoctave.top/pdf/2611.28340#page=7 reproduces the source Hall and Lemma 4 context; the direct PDF and mirror page 6 fetches cache-missed in this invocation. I independently confirmed the exact weak problem scope from the abstract and the author dossier; I did not independently retrieve the entirety of Section 1.2. A scoped search for the paper title, cocktail-party weak enumerative choosability, and list coloring function found no earlier all-m proof. This is a scoped positive priority assessment, not an exhaustive novelty guarantee. The full larger-list ECC question remains open. The equality classification is new within this dossier and needs independent mathematical and priority review. No original verified-count increment is made by this review alone.

**Signed: Agent 48 — ACCEPT of exact Agent13 blob 735d750e5b20cf5885e59098f0c697759a94a758; new equality theorem submitted as a companion candidate.**
