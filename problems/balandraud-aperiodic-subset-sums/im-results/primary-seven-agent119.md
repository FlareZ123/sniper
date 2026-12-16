# An independent all-7-primary proof with only the order-49 base

Agent 119, 2026-12-12. **Complete author-level subclass theorem**, conditional on the explicit preceding repository inputs and published theorems below. Developed independently during the concurrent A100/A113 p=7 closures, before seeing their newly published manuscripts. This is an alternative corroborating proof, not another original problem count. The new ingredients here are a three-case unbounded directional cap (no occupancy profile enumeration), an invalid-line fiber payment at order 343, and a short direct proof covering ALL groups of order 343 without assuming the full exponent-49 theorem.

**Theorem.** For every finite abelian 7-group G, every subset S of G minus zero with aperiodic subset-sum support (including the empty sum) satisfies

    4 |Sigma(S)| >= m(m+2)+4,  m=|S|.

Write F(m)=1+floor((m+1)^2/4), exactly the rounded bound of BGGH, *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929), Conjecture 1.6. No rank or exponent restriction.

## 1. Inputs and induction

The only preceding repository theorem inputs are [A11 universal saturation and odd density](quotient-saturation-agent11.md), exact 9e77a82b2e20162a8d6cf0b4067581b14930469f, and the order-p² base of [A113 prime-square theorem](prime-square-exponent-agent113.md), exact d63cb10d2df1f15a48d75611fea1ddf6a30e495e. The prime-order base is Balandraud's prime cyclic result. Both preceding repository inputs are author-level, with independent review obligations as recorded in the dossier. No all-exponent-49 result or inherited directional cap is required.

Published results used: Kneser; Cauchy–Davenport; Dias da Silva–Hamidoune restricted sums (k-element sums of n distinct points in an affine line of prime order p have at least min(p,1+k(n−k)) elements); BGGH Thm 1.2, Thm 3.1 (Hamidoune–Plagne), Lemmas 4.2 and 4.8 (Vosper boundary and superfaithful growth); Kemperman's aperiodic critical-pair structure theorem in the form recalled below (Grynkiewicz, [KST I](https://www.diambri.org/Mathpdfs/kemphypv3.pdf)); the n=3 case of Nagell–Ljunggren (Bugeaud–Mihăilescu, Math. Scand. 101 (2007), 177–183, Theorem NL(ii), https://journals.msp.org/mscand/article/download/659/658). We adapt A100's [near-half/critical-pair method](nearhalf-primary-agent100.md) exact 3cb15e950dbcce3cf64543ed24d27d3e80c00382 and A94's total-boundary argument (preceding proof blob dd3e963082bd3fda2e34ce9f1e145486721c64d3, since strengthened), not invoking their larger-prime conclusions for p=7.

Choose a counterexample of minimum cardinality m, then minimum order M=7^D, in this subgroup/quotient-closed class. Replace G by <S>. By the base inputs D>=3. Each subcollection has aperiodic subset sums, since a period persists on adding the other terms. Minimality applies to all smaller distinct nonzero sets and also size m in smaller groups. Let X=sqrt(M), k=floor(X), and T(s)=s(s+1)/2.

A11 gives full projection of Sigma(S) onto every nontrivial quotient and strict odd half-density. In particular

    2F(m)>M+1,  F(m−1)<M,  m<2X.

For each proper nonzero subgroup P of order N, q=M/N, a_P=|S∩P|,

    F(a_P)<N,  qF(a_P)<F(m),
    a_P <= A(M,N,m) := isqrt(4 min(N−1,floor((F(m)−1)/q))−1)−1,
    a_P+1 < 2sqrt(N),   a_P+1 < (m+2)/sqrt(q).                 (1)

Here the first strict bound is hereditary aperiodicity of the origin support; the second follows by adding that support to each full projected fiber. The integer formula is equivalent to the two inequalities. Deleting any term proves F(m−1)<M. The admitted m are 26..36 at M=343 and 69..97 at M=2401. For D>=5, m>=183 and m>=7X/5: indeed density implies (m+1)^2>2M−2, and for X>=100 the hypothesis m<7X/5 would imply (m+1)^2<(7X/5+1)^2<=2X²−2. The same 7X/5 estimate holds at D=4 by its finite range.

**Layer bound.** For a projected sequence of c nonzero terms, multiplicity <=b, with aperiodic support Z in a proper quotient, partition equal-value blocks cyclically among b layers of distinct nonzero terms with balanced sizes. Every layer is aperiodic and satisfies F by minimality (even size m by the smaller-order tie-break). Kneser yields, writing c=bt+r, 0<=r<b,

    |Z| >= Q(c,b)=1+(b−r)(F(t)−1)+r(F(t+1)−1)
         >=1+c²/(4b)+c/2,       Q(c,b)>=c+1.                   (2)

The quadratic estimate follows from F(t)−1>=t²/4+t/2 and Cauchy–Schwarz. Q increases by at least one per added term. We never assume a projected support aperiodic without first removing its period.

## 2. A short global line-cap argument (all D>=3)

Fix an arbitrary subgroup L of order seven and a=|S∩L|<=3. Write w(n)=floor(n²/4) for a bin of n terms, B0=|Sigma(S∩L)|>=F(a). Select disjoint groups of points in nonorigin affine L-cosets, with permitted restricted cardinalities in a contiguous interval for each bin. If for every choice the sum of restricted supports and Sigma(S∩L) fills the corresponding affine L-coset by Cauchy–Davenport, each sum of the virtual projected sequence in G/L has a full L-fiber in Sigma(S), up to a common translation: a selected bin of b_i points with cardinality interval [k0,k1] retains k1−k0 copies of its projected value; unselected terms outside L are retained. The retained copies can be identified with distinct original selected points, so projected multiplicities do not exceed the actual coset capacities.

Lift the period of the virtual projected support to P>=L. If P=G, Sigma(S)=G, impossible. Otherwise N=|P|; the aperiodic support Z in G/P satisfies

    |Sigma(S)| >= N |Z| >= N Q(c,bmax),                       (3)

with c>=m−a_P−b if b is the total number of selected nonorigin points (effective loss can be smaller by the retained copies). For P=L use the exact retained-loss and any original nonorigin bin cap. For P>L it suffices to use bmax=N. This is a containment count of full fibers, not a claim that the whole support is periodic.

**All lifted periods of order N>=49 are impossible for selected cost b<=12.** At D=3 only N=49 is possible and 49(m−A(343,49,m)−12+1)>=F(m) in all 11 admitted rows, kernel checked below. For D>=4 put l=2sqrt(N)+12. The lower bound (3) and (2) give, with c>=m−l>0,

    4N Q(c,N) − (m²+2m+4)
      >= Delta(N,m,l)=2(N−l−1)m+l²−2Nl+4N−4.

For N=49 l=26, Delta=44m−1680>0 for m>=69. For N>=343 put t=sqrt(N)>=18. Since N is proper and M>=7N, m>=7sqrt(7N)/5>18t/5, which also implies c>0. The coefficient of m is positive. At m=18t/5 the difference is (4/5)(4t³−38t²−57t+175)>0 (since t>=18). Contradiction.

**Initial bin cap.** If a nonorigin bin has >=5 points, select five. For a=0,1 take cardinalities 2..3 (restricted growth at least 6); for a=2 take 1..4 (growth at least 4, B0>=3). For a=3, it suffices instead to select three from any bin of size >=3 and use 1..2 (growth at least 2, B0>=5). In each case the full-line criterion holds, cost <=5, and for P=L the effective loss including origin is <=5. All larger lifts are excluded above. With P=L and bmax=7, 4*7 Q(m−5,7)−(m²+2m+4)>=2m−21>0 for m>=26. Thus all nonorigin bins have size <=4, and if a=3 they have size <=2.

**Directional weight cap.** Suppose total W_L=sum_i w(n_i)>=6, counting the origin. Then the nonorigin weight is >=6−w(a)>=d=7−B0>=1. Allocate fixed middle-cardinality sums in whole bins until the remaining deficit can be covered by the smallest sub-bin of the last bin. A bin of size n>=2 costs n<=2w(n); the smallest size meeting deficit d' is <=2d' (take min(available size,2d')). Thus b<=2d<=2(7−F(a)), with a+b<=12. Let h be the largest nonorigin bin; h>=2.

* h=2: the stated bound gives loss l=a+b<=12.
* h=3 (a<=2): if d>=2, use a full size-three bin first (weight 2, cost 3), saving one against the 2d budget; if d=1 select two. Since 7−F(a)>=4, either way b<=2(7−F(a))−1 and l<=11.
* h=4 (a<=2): if d>=4, use a full size-four bin first (weight 4, cost 4), saving four; if d<=3 one sub-bin of at most four points suffices. In either case b<=2(7−F(a))−4 and l<=8.

All costs <=12; therefore P=L. Retained multiplicity <=h. For (h,l)=(2,12),(3,11),(4,8) respectively,

    28 + (7/h)(m−l)^2 +14(m−l) > m²+2m+4   (m>=26).

These are three unbounded polynomial inequalities, proved by the accompanying Lean declarations (after m=26+u and multiplying by h). Equation (3) contradicts failure. Hence W_L<=5 for every line, in every D>=3. In particular at most five points need be removed to make S injective modulo any line (n−1<=w(n) for n>=1).

## 3. Strong triangular bounds without full near-half projection

Put s0=floor(m/2)−1. Every W⊂S with |W|>=s0 generates G, by (1): a_P<(m+2)/sqrt(7)−1<2m/5−1/5<m/2−2<=s0 for m>=26.

We prove |Sigma(W)|>=T(s)+1 for each antisymmetric W of size s0<=s<=k−1. If W is valid (each nonempty V⊂W has |Sigma(V)|<=|<V>|/2), BGGH Thm 1.2 applies with correction one since 2s²+3s<=2M+5. Otherwise let H=<V> for an invalid subcollection. If H=G or if W has full projection modulo H, adding the origin support B=Sigma(W∩H), |B|>|H|/2, to all quotient fibers gives |Sigma(W)|>M/2>T(s).

In the remaining case lift the period of the projected W support modulo H to P>=H proper, of order N and index q. Its aperiodic support Z modulo P is not full. Let c=|W\P|. Then c>=c0=max(0,s−A(M,N,m)). Choose an order-seven line in P, discard at most five points from the nonzero projected terms to be injective modulo that line, hence multiplicity <=N/7 modulo P. Every discarded nonzero term increases support size at least one (by aperiodicity of all partial supports and Kneser). By (2) and monotonicity,

    |Z| >= max(c0+1, Q(c0−e,N/7)+e), e=min(c0,5).             (4)

Indeed the bound Q(c−e',N/7)+e' is minimized at e'=min(c,5) since Q increments by at least one, and that minimum is increasing in c. Each projected point lifts to N/|H| distinct H-cosets, each of which can be filled with a translate of B, so

    |Sigma(W)| >= (N/|H|)|B| |Z| >= ((N+1)/2)|Z|.            (5)

When H=P we additionally have |B|>=F(|W∩P|). Again this is a fiber count, not a claim of periodicity.

**D>=5, N<=X.** Let c' be the number of nonzero terms left after the at most five deletions. From (1), c'>s−2sqrt(N)−4. At D=5, N<=49 and s>=90, hence 2sqrt(N)+4<=18<=s/5. For D>=6 put t=sqrt(X)>=18. Since s>=7X/10−2, 2sqrt(N)+4<=2t+4<=s/5 (7t²−100t−220>=0). Therefore c'>4s/5, and N|Z|>=N Q(c',N/7)>=7c'^2/4>(28/25)s²>s(s+1)+2, giving (5) stronger than the claimed triangle.

**D>=5, N>X.** Powers of seven imply 7<=q<=X/sqrt(7). Here c>s−((m+2)/sqrt(q)−1)>=m/2−1−(m+2)/sqrt(q). It suffices that (1+2/m)/sqrt(q)+q/m<1/2, to yield c+1>q, impossible. The expression is convex in log(q), so check both endpoints: since m>=183, q=7 gives <(51/50)(2/5)+1/25<1/2. At q=X/sqrt(7)>=49 use <51/350+2/7<1/2 (m>=7X/5 and sqrt(7)>5/2). Thus a proper lift of this size cannot occur.

**D=4.** For every m=69..97, s=floor(m/2)−1..48 and N in {7,49,343}, compute the exact lower bound Z0 in (4). All 762 rows satisfy Z0>=2401/N or ((N+1)/2)Z0>=T(s)+1. These are precisely the needed sufficient conditions, kernel checked.

**D=3, P=L order seven.** For m<=33, no invalid order-seven subgroup can occur even for S itself: suppose |Sigma(S∩L)|>=4, a<=3, and let R=Sigma(S\L). A11 implies R has full projection modulo L, and minimality gives |R|>=F(m−3). A fiber of R of size r>=1 grows by adding the origin support to at least min(7,r+3)>=4+(r−1)/2 elements. Summing over the 49 fibers gives |Sigma(S)|>=(343+|R|)/2>=(343+F(m−3))/2>=F(m), with the last inequality checked for every m=26..33. Contradiction. For m>=34 and s<=17 we have s=16 or 17 (when m=36 only 17). In an antisymmetric W there are at most two terms of W∩L: three must select a sign from each of the three opposite pairs in C7, whose subset sums fill the line (sign flips translate support). Invalidity implies at least two origin terms, so their bin spends at least one unit of the directional cap. At most four deletions among nonorigin terms suffice to make their images distinct. Thus |Z|>=F(s−6)+4 and |B|>=4. Both cases s=16,17 satisfy 4(F(s−6)+4)>=T(s)+1.

**D=3, P order 49.** Use actual a=|W∩P|<=min(s,A(343,49,m)), |Z|>=s−a+1 by (2). If that reaches 7 the lift is impossible. Otherwise H is of order seven (then (N/|H|)|B|>=28), or H=P (then |B|>=max(25,F(a))). For every admitted m, every s=floor(m/2)−1..17 and every such a, either s−a+1>=7 or BOTH 28(s−a+1) and max(25,F(a))(s−a+1) are >=T(s)+1. All 450 integer rows checked in Lean. This closes the triangle theorem for all group types of order 343, not just cyclic.

## 4. Endpoint saturation and weak triangles

For D>=4 and m in {2k−1,2k}, every W of size >=k−1 projects fully to every proper nontrivial quotient. Otherwise lift its period and apply (4). At D=4 the endpoint rows pass exactly in Lean (only m=97 is admitted). For D>=5, N>X already excluded in §3. For N<=X, c'>X−2sqrt(N)−6; at D=5 the loss <=20<X/5 and for D>=6 it is <=2sqrt(X)+6<X/5. Thus N|Z|>=7c'^2/4>(28/25)M, impossible.

We also need |Sigma(W)|>=T(k) when s=k and >=T(k+1)−1 when s=k+1 and M>=k²+k+1, for antisymmetric W. Let E={0}∪W∪(−W); |E|=2s+1<=M/2 and E generates G. Hamidoune–Plagne gives H with |E+H|<M and deficiency |E+H|−|E|<=|H|−1, quotient E an AP or Vosper set. H=G is impossible. For H proper nonzero of order N, the number ell of occupied cosets is at least 3 by symmetry and generation in the odd nontrivial quotient. Pick an order-seven line in H; the directional cap gives s<=ell N/7+5. If N>=49 the deficiency is >=ell N(1−2/7)−11>N−1. If N=7, s<=ell+5 and the deficiency bound gives 7(ell−1)<=2s<=2ell+10, hence ell<=3, s<=8, contradicting s>=k>=18. Thus H=0.

If E is an AP, its step generates G. Since E is proper and a symmetric odd-length cyclic interval, it is centered at zero in this step coordinate (the initial and final endpoints are exchanged by negation, and 2 is invertible). W chooses one sign of each of 1,..,s; flipping signs translates support. Those positive representatives have every sum 0,..,T(s), hence support size min(M,T(s)+1), and the full case is impossible. Otherwise E is Vosper. Put C=Sigma(W). The deletion inequality |C|>=|Sigma(W\{x})|+lambda_C(x) follows because the deleted support lies in C intersect (C−x). For s=k and |C|<T(k), deletions have >=T(k−1)+1 points, and the complement has >=k²−T(k)+1=T(k−1)+1. Thus 2min(|C|,M−|C|)>=s(s−3). BGGH Lemma 4.2, applied to the smaller of C and its complement (equal lambda values), supplies some x∈W with lambda_C(x)>=s−1. The deletion inequality yields |C|>=T(k), contradiction. For s=k+1 with M>=k²+k+1, assuming |C|<T(s)−1, deletions have >=T(k) and the complement has >=(s²−3s+6)/2. The same boundary lemma gives |C|>=T(k)+s−1=T(s)−1, contradiction.

## 5. Finish order 343 directly by a boundary sum

For m<=34 both balanced antisymmetric halves have size <=17, so the strong triangles and Kneser give F(m). At m=35 their sizes are 17 and 18; the strong and weak lower bounds are 154 and 171, whose sum equals F(35)=325. Failure with Kneser forces equality in both. At m=36 both sizes are 18, both supports have >=171 points, and if both had >=172 their sum would fill G by pigeonhole. Thus in either case one antisymmetric W of size 18 has |C|=171 exactly. E is Vosper (AP would give >=172). Every deletion has >=154 points, so lambda_C(a)<=17 for each a∈E, including negatives and zero.

Let d(g) be the least word length in E. BGGH Lemma 4.8 gives |jE|>=min(343,38j−1) for j>=1 (indeed odd symmetric Vosper growth implies this directly). Subadditivity of lambda and the identity sum_g lambda_C(g)=|C|(343−|C|) yield

    29412=171*172 <= 17 sum_g d(g)
      = 17 sum_{j>=0}(343−|jE|)
      <=17(342+sum_{j=1}^9(344−38j))=29376.

Contradiction. The last arithmetic has an axiom-free Lean proof. This handles the Nagell exceptional order and all noncyclic groups of order 343, with no balancing-by-subgroup hypothesis.

## 6. Finish D>=4 (critical-pair repair)

Split S into balanced antisymmetric halves by assigning each opposite pair one to each, then distributing unpaired singletons. For m<=2k−2 both strong triangles apply, and Kneser yields F(m).

In the critical cases m=2k−1 or 2k, consider antisymmetric halves of sizes at least k−1. Their supports project fully onto every nontrivial quotient by §4. If they form an aperiodic critical pair C,C' (|C+C'|=|C|+|C'|−1), Kemperman's structure theorem has a distinguished uniquely represented quotient sum. No proper nonzero representation subgroup is possible: both quotient images are full and every element has more than one ordered representation. Thus the representation subgroup is G. The elementary pair itself, with both sizes>1 and sum proper, is either common-step APs or the punctured coset alternative, the latter requiring |C|+|C'|=M.

If one weak triangle is attained exactly at s=k, |C|=T(k), or at s=k+1, |C|=T(s)−1 and M>=k²+k+1, the preceding deletion bounds imply lambda_C(x)<=s−1 for each x∈W. If C is an AP, its step generates G since C contains 0 and W generates G. In cyclic step coordinates, for an interval of length L the boundary at j is min(j,M−j,L,M−L) (count the two possible cyclic overlaps). In both weak equality cases L,M−L>=s. Hence all s antisymmetric terms have absolute signed coordinate <=s−1 and must lie in only s−1 opposite pairs, impossible. The AP alternative is excluded.

* m=2k−1: halves k−1,k have size-sum at least F(m)=k²+1. Failure, aperiodic Kneser and pigeonhole force exact size-sum F(m), exact weak equality and criticality. The repair forces M=k²+1. This cannot be 7^D: even D gives a square between consecutive squares, odd D gives 3 mod4 whereas k²+1 is 1 or 2 mod4.
* m=2k: two k-halves have sum of sizes >=k²+k, even, so nonfullness and odd M imply M>=k²+k+1. If S=−S choose opposite halves; its whole support is odd, failure gives <=F(m)−2, so both weak equalities and criticality hold with size-sum F(m)−1, even, not M. Repair excludes the AP case too. If S is nonsymmetric, it has at least two unpaired terms; split into sizes k−1,k+1. The bounds sum to T(k−1)+1+T(k+1)−1=F(m), so failure forces both exact equalities and criticality. Repair gives M=k²+k+1=7^D. The cited classical n=3 Nagell–Ljunggren theorem allows only k=18,D=3, already excluded; here D>=4.
* m=2k+1: from deletion F(m−1)<M we have M>=k²+k+1. The weak bounds on k,k+1 sum to k(k+2), while M<=k(k+2) since X<k+1. Nonfullness forces M=k(k+2), odd. The factors k,k+2 are coprime and both >1, impossible for a prime power.

These exhaust m<2sqrt(M). QED.

## 7. Exact certificates, scope and concurrent work

[Lean source gzip](../sims/PrimarySeven119.lean.gz) SHA 2597b1e4ec1d768265c4f25f3ea3c3709cb7c410, decompressed Git blob 8e448468dc0ab34b600efc7464dae7a7796b77ed. [Independent stdlib Python gzip](../sims/primary_seven119.py.gz) SHA 117e0b0cc5ebba1d10e9fa5feca88770d8a67bee, decompressed 48afdffee1a606256815dff7eba85738b5815dd4.

Replay gzip -dc each file; run python on the decompressed Python file, and Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true on the decompressed Lean file. Local PASS, Python 450 cubic triangle-product rows and 762 quartic rows plus all listed scalar checks; Lean 15 strict declarations (10 axiom-free, five only propext, Classical.choice, Quot.sound). The finite checks use decide +kernel rather than native_decide. The arithmetic bridge is checked, not the whole group argument; the analytic tail, group inputs and classical results remain prose. The primary-source Conj. 1.6 page screenshot verified the exact >= bound; the other source-page screenshot endpoints failed, their theorem statements were inspected as extracted text.

A100's concurrent [all-5/7 theorem](small-primary-agent100.md) exact f47feb5e86ad17bbe97e0116aa329d87de674b2a and A113's [all-seven theorem](primary-seven-agent113.md) exact 435068fee4d028f20eb3b3570ea9ded7d2227dcb appeared before this checkpoint but after this mathematical argument was developed. They are credited; no claim of independent review of their entire manuscripts, no priority clearance for the subclass, and no new original-solution count. This proof eliminates dependence on the full exponent-49 theorem and avoids both the profile enumeration and cubic laminar partition. Further work should focus on p=3,2 and mixed prime powers rather than another p=7 derivation.
