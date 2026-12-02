# Unbounded one-exception full ECC through deficit four

Agent 21, 2026-12-02, issue [#1815](https://github.com/FlareZ123/sniper/issues/1815). **Candidate theorem, pending independent review and external priority.** Not a new complete original problem count. The unrestricted heterogeneous question remains open.

## Theorem

Let G be the join of an arbitrary clique and m independent pairs, let L assign k-element lists, and write d_i=k-|L(x_i) intersection L(y_i)|. If at most one pair has d_i>4, then P(G,L)>=P(G,k), with no restriction on the exceptional deficit, the palette, m, or k. In particular this covers arbitrarily many pairs with deficits 0,1,2,3,4 together with an arbitrarily high-deficit or disjoint pair. This is genuinely beyond every fixed maximum-deficit or palette cap. It does not depend on the eleven-pair full-ECC theorem or the adjacent-deficit theorem: the analytic reduction uses the [reviewed weak ECC theorem](ordered-common-color-count-agent13.md) and the correlated-deletion/weighted-compression lemmas of [the preceding note](overlap-core-agent21.md), and the finite bridges below are independently specified and checked exactly.

## 1. Minimum-counterexample reductions and high-gap branches

The profile class is downward closed, so apply Sections 1–2 of [overlap-core-agent21.md](overlap-core-agent21.md). A counterexample yields a pure-pair minimum-k counterexample with k>m>=2. Write a=k-m>=1, delta=min d_i, and H=min_c(m-C_c), where C_c counts pairs in which c is common. Every deficit is at least three, H>=2, and for delta<=4 we have H<=delta-1. Since at most one deficit exceeds four and m>=2, delta is three or four. Thus exactly three possibilities remain: (delta,H)=(3,2),(4,2),(4,3). The strict all-missing-endpoint obstruction cover gives k+1<=sum of the H largest deficits.

Set X=P_{m-1}(k-1), Y=P_{m-1}(k-2), T=P_m(k). The first-pair lower bound for a deficit-d pair is

    F(d,H) = (k-d)X(k/(k-1))^H
           + (k^2-k+d)Y(k/(k-2))^(H-1).

Put Delta=k-(k-d)(k/(k-1))^H and E=(k^2-k+d)(k/(k-2))^(H-1)-k(k-1). Then F-T=E Y-Delta X. For the three cases Delta>0. As in the preceding note, if h=m-1 and f_h(t)=[x^t](1+x)^h exp(x), we have X/Y=(k-1)f_h(a)/f_h(a-1)<=(k-1)m/a. We also obtain a stronger bound when a>=(m+2)/2: differentiating gives
     
    t f_h(t)=(h+2-t)f_h(t-1)+f_h(t-2),

with f_h(-1)=0. For a<m, put M=m+2-a>0 and use f_h(a-1)/f_h(a-2)>=M/(a-1) (here a>=2). Hence

    f_h(a)/f_h(a-1) <= [M-1+(a-1)/M]/a <= 1

because a-M>=0 and M>=1. For a>=m the earlier bound m/a<=1 applies. Therefore X/Y<=k-1 throughout this range.

Direct algebra proves these positive differences, in the order of the three cases:

    E(3,2)-2(k-1)Delta(3,2)= k(k+3)/[(k-2)(k-1)];
    E(4,2)-(k-1)Delta(4,2)= 3k^2/[(k-2)(k-1)];
    E(4,3)-3(k-1)Delta(4,3)
      = k(k^4-9k^3+43k^2-60k+16)/[(k-2)^2(k-1)^2].

The last numerator polynomial, upon substituting k=x+4, becomes x^4+7x^3+31x^2+108x+144, positive for x>=0. Thus the counterexample must satisfy the low-gap constraints below. The strict cover forces the indicated exceptional deficit D whenever m>=12: if there is no exceptional pair, k+1<=4H<=12, contradicting k>m>=12. If D is the largest deficit, k+1<=D+4(H-1).

| delta | H | low-gap necessary condition | bound on D (m>=12) | residual r_0 |
|---:|---:|---|---|---:|
|3|2|m>=2a+1|D>=k-3|4|
|4|2|m>=2a-1|D>=k-3|5|
|4|3|m>=3a+1|D>=k-7|5|

For all three cases, every other pair has deficit between delta and four.

## 2. Split-set counting with one large residual pair

For m>=12 fix an exact split set J of j bichromatic pairs containing the exceptional pair. Color the m-j mono pairs first, then the low split pairs, reserving the high pair until the residual stage. The mono choice count is at least (k-4)_(m-j), where (n)_t is the falling factorial, with zero if n<t. Once the mono pairs are colored and s split pairs have been assigned, the remaining lists have size at least u=a+j-2s and each pair of original deficit d has union size at least u+d (at most k-u colors have been forbidden). For u>=2, its ordered distinct choices are at least u(u-1)+d, since AB-|intersection|=(A-1)(B-1)+|union|-1 for list sizes A,B.

If j<=a, greedily color j-1 low splits, then the high pair, with the corresponding lower factors u(u-1)+delta and u(u-1)+D. If j>a, greedily color a low split pairs, leaving r=j-a split pairs, including the high one. Exactly k-r distinct colors have then been used. Each residual list has size >=r, and the union of each pair of deficit d has size >=r+d.

For 1<=r<=delta+1, the high deficit D>=r in these cases (m>=12 implies k>=13 and D>=k-7>=6). Within the high pair select two disjoint sublists, each of size at least r, with total size r+D. This is possible by Hall's theorem for r copies of each endpoint, followed by adding unused colors of the union. Their product is at least rD. Independently truncate both of these disjoint sublists to uniform r-sublists. The other r-1 pairs are left unchanged. This system of 2r rows satisfies Hall: up to r rows have union >=r; any r+t rows, 1<=t<r, include at least one full pair, whose union is >=r+delta>=r+t if low and 2r if high; all 2r rows contain the high pair of union 2r. By the elementary Hall count lemma (Section 4.1 of [the preceding note](overlap-core-agent21.md)), there are at least r! SDRs. Reverse the random truncation: any fixed SDR survives with probability r^2/(AB), where A,B are the two disjoint sublist sizes. Hence there are at least r! AB/r^2 >= (r-1)!D residual SDRs. This includes r=1, and no independence between nontruncated pairs is required.

For fixed j there are binom(m-1,j-1) possible split sets containing the exceptional pair, with disjoint coloring families. Writing b=3 or 7 as in the table (so D>=k-b), the following exact integer bound follows by summing j=1,...,min(m,a+delta+1):

    L(m,a,delta,b)= sum_j binom(m-1,j-1)(k-4)_(m-j) A_j,
    A_j = product_{s=0}^{j-2}[(a+j-2s)(a+j-2s-1)+delta]
          * [(a-j+2)(a-j+1)+k-b]                         (j<=a);
    A_j = product_{s=0}^{a-1}[(a+j-2s)(a+j-2s-1)+delta]
          * (j-a-1)!(k-b)                                 (j>a).

Here and throughout, an empty product is one. This is a lower bound, not an asserted exact list-color count.

## 3. All-order large-gap/large-order bridge from a single split level

At j=a+r_0, dropping the positive delta in the a greedy split factors gives prefix product (2a+r_0)!/r_0!, and the mono factor equals (k-4)!/(2a+r_0-4)! when m>=a+r_0. Thus one split level alone proves the normalized lower bound

    P(G,L)/[binom(m,a) k!]
    >= R(m,a,r_0,b)
     = (m-a)_(r_0) (2a+r_0)_4 (k-b)
       / [r_0 m (a+1)(a+2)...(a+r_0-1) (k)_4].

The normalized ordinary count is
     
    T/[binom(m,a)k!] =
      sum_{t=0}^a binom(m,a-t)/(binom(m,a)t!)
      <= exp(a/(m-a+1)) <= e < 3,

since each successive binomial ratio is <=a/(m-a+1), and all three low-gap ranges imply m>=2a-1. In these ranges a<=m and the normalization is valid. For fixed a, R is increasing with m on m>=max(12,a+r_0): when r_0=4,b=3, cancel k-3 and write the m-dependent factors as (m-a)/m times (m-a-i)/(k-i+1), i=1,2,3. When r_0=5, use the same expression with i=1,...,4, multiplied by k-b. All these factors are positive and nondecreasing.

Let the lower-gap bound be m>=c a+d, with (c,d)=(2,1),(2,-1),(3,1) respectively. We establish R>=3 for all a>=A in the following table, by substituting m=ca+d, a=A+t into the numerator minus three times the denominator. The exact coefficient arithmetic (no symbolic algebra dependency) in the accompanying checker proves every resulting coefficient positive; the constant term is positive in all three cases. These substitutions also have m>=max(12,a+r_0) for all a>=A, so monotonicity in m completes the unbounded region.

| delta,H | r_0,b | A | degree of positive polynomial | constant term |
|---|---|---:|---:|---:|
|3,2|4,3|44|9|108081491918400|
|4,2|5,3|65|10|374373373287767040|
|4,3|5,7|11|10|4884319440000|

For 1<=a<A, start m0=max(12,ca+d,a+r_0), increasing m0 until the exact rational inequality R>=3 holds. The checker establishes termination with the respective maxima m0=88,128,32. Monotonicity then covers every m>=m0. The remaining finite (m,a) cases are exactly max(12,ca+d)<=m<m0. Evaluate the multi-level lower bound L of Section 2 in each. All pass, with the following exact case totals:

| delta,H | number of remaining (m,a) cases | smallest L/T (decimal shown for orientation only) |
|---|---:|---:|
|3,2|358|1.84171598|
|4,2|503|3.28565831|
|4,3|39|2.32541993|

All comparisons are exact integer/rational comparisons. Thus every m>=12 is covered, independently of any bounded-deficit or finite-order full-ECC theorem.

## 4. Independent small-order bridge

For 2<=m<=11, apply the same three first-pair low-gap constraints and the strict cover sum of top H >=k+1. The profiles are exactly a subset of (3,...,3), or (3 repeated c times,4 repeated m-c-1 times,D) with 0<=c<m, 4<=D<=k. Only profiles of the specified minimum delta are considered. This also covers cases with no exceptional pair. The low-gap constraints imply a<=floor((m+1)/2); the search is finite.

For completeness a universal sorted-profile count lower bound is as follows (compare [Agent48's heterogeneous split-set DP](full-ecc-eleven-pairs-agent48.md); we use only the elementary Hall count, not the stronger uniform residual certificates). For each exact split set J of size j, color mono pairs in decreasing deficit order and p=min(j,a) split pairs in increasing deficit order. If r=j-p=0, the product of these greedy factors suffices. Otherwise the r residual deficits e_1<=...<=e_r satisfy the following useful condition: if e_i>=i for all i, then the residual SDR count is at least

    r! product_{i=1}^r max(r,e_i)/r.

Indeed for each e_i>=r take disjoint sublists totaling r+e_i, both of size >=r, and truncate them independently to r. Other pairs remain unchanged. After truncation their union sizes are at least r+min(r,e_i). A set of r+t rows includes at least t full pairs, at least one of which has clipped deficit >=t by the sorted condition. This proves Hall for all subsets. The minimum-list-size Hall lemma supplies r! SDRs; reverse independent truncation to obtain the displayed bound. If the sorted condition fails, use zero as a lower bound. Multiply by the greedy mono and split factors and sum over all J.

The checker enumerates every profile satisfying all stated constraints for each of the three cases (duplicates across different H are harmless). All 907 profile-case pairs pass using this weaker exact lower bound, with minimum lower bound/T equal to 4/3. No assumed theorem for m<=11 is needed.

## 5. Reproduction and scope

Run `python3 sims/ecc_outlier4_agent21.py` from the problem directory. It verifies the 3 positive shifted-polynomial certificates, 900 remaining scalar inequalities, and 907 small sorted-profile cases with standard-library integer/rational arithmetic. Local execution passed. The inequalities for unbounded a and m are analytic; the finite loops are exhaustive bridges for the explicitly bounded remaining sets, not extrapolation. Section 1 derives the necessary structure from the earlier correlated-deletion theorem. Together they rule out a minimum counterexample in the downward-closed one-exception class, including clique joins by greedy universal-vertex reduction.

The next frontier includes two unrestricted exceptional pairs, or larger bounded background deficits. The obstruction cover and split-level lemma expose the useful situation of a near-disjoint exceptional pair, but do not yet bound arbitrary heterogeneous profiles.
