# Exact leading pole numerator and longest primitive count for sandwich patterns

A16, 2026-12-05, author-level extension of [sharp sandwich poles](sharp-sandwich-poles-agent16.md), exact predecessor `e48137faf195484b7f207fd8d8fc33a7cad9ce63`. No new original-problem count. The m=2 primitive case agrees with the known 1221 longest stratum; the leading pole for m=2 is explicitly excluded from the new general count.

## Theorem

Let H_{k,m}(z)=sum z^{|w|} over packed words w using exactly [k] and avoiding 1 2^m 1, m>=2. Define Q(1)=0,Q(2)=1,Q(3)=3,Q(k)=3k-7 for k>=4. Write p=3k-2+(m-2)Q(k), L=3k-2+(2m-3)Q(k), as in the predecessor. Define

    A(1,m)=A(2,m)=1,
    A(3,m)=2,
    A(4,m)=6+4 binom(2m-1,m-1),
    A(k,m)=6 ((k-3)(m-1))! / ((m-1)!)^(k-3), k>=5.

For every m>=2 there are exactly A(k,m) longest primitive packed avoiders of length L. For every m>=3,

    lim_{z->1} (1-z)^p H_{k,m}(z) = A(k,m).

Consequently [z^n]H_{k,m}(z) ~ A(k,m)n^(p-1)/(p-1)! as n->infinity, for fixed k and m>=3. The same leading asymptotic holds for non-packed words on [k]. For m>=3, k>=2, the maximum-pole event skeletons correspond bijectively to longest primitive words by filling each feasible free gap exactly once. For k=1 the unique maximum-pole skeleton is 11 and unique longest primitive is 1. In contrast, the maximum-pole skeleton count for m=2 is generally different (e.g. k=3 gives 8 rather than 2).

## 1. Equality constraints

Use the predecessor's notation I_b (endpoint interval of discrete gaps), F_b (minimum number of intervals covering the union of first b), C_b (minimum earlier intervals covering I_b intersect earlier union), e_b (number of nonsingleton endpoints of b inside earlier spans), S_b=C_b+F_b-F_{b-1}, and C=sum C_b, e=sum e_b, F=F_k. M is total constrained interior markers, g0 the number of covered endpoint gaps, E=2k-s endpoints with s singletons. Recall

    S_b <= min(1+e_b,3,F_b), F_b<=b;
    C<=Q(k), C-e<=k-F;
    M<= (m-1) C-e;
    g=g0+M<=2k-1+(m-2)C+k-F;
    primitive length <=s+g0+2M+e<=2k-1+(2m-3)C+k-F.

For k>=2 an all-singleton word is not extremal. For m>=3 equality in the pole bound forces F=1,C=Q(k),e=C-k+1,g0=2k-1, and M=(m-1)C-e. For every m>=2 equality in primitive length forces the same F,C,e,M, and g0=E-1. In either case equality in the sum of S_b<=1+e_b forces equality individually. A singleton has S_b=e_b=0, hence is impossible. Thus E=2k,g0=2k-1 in both cases. Every individual marker inequality is tight. Since F=1, one interval covers the entire union. For k>=3 the equality derivation of C<=Q forces S_k=F=1 and (if k>=4) S_1+S_2+S_3=5, S_4=...=S_{k-1}=3. For k=2, S_1=S_2=1. For k=3, S_1=1,S_2=2,S_3=1. All e_b=S_b-1, so the final interval k has e_k=0. It is the unique outer interval: to see this, the earlier union must need at least two intervals when k>=3 (for k=3 F_2=2; for k=4 F_3>=2; for k>=5 F_{k-1}>=3), and adding k makes F=1. Therefore no earlier interval covers the full union and I_k must. For k=2, C_2=1 and e_2=0 imply I_2 strictly contains I_1.

## 2. Classify endpoint words

For k>=4 the only possibilities for the first three S-values are (1,1,3) and (1,2,2). In the first case F_2>=2 (because F_3=3 and F_3<=F_2+1), so C_2=0, F_2=2: the first two intervals are disjoint. Since C_3=2 and e_3=2, the third bridges the two. The resulting union is connected and F_3=3. In the second case S_2=2 gives F_2=2,C_2=1,e_2=1: the first two intervals cross. Then e_3=1 and the third intersects their union and extends one side, so the union stays connected. Since S_3=2, F_3 is 2 or 3.

For k>=5 each intermediate b=4,...,k-1 has e_b=2. Starting with the connected union after three intervals, both endpoints of b lie inside it, so the union never changes and F_b cannot increase. But S_b=3 requires F_b>=3. Hence F_3=...=F_{k-1}=3 and C_b=3 for all intermediate b. The same F_3=3 case applies when k=4.

A connected union of three nondegenerate intervals with minimum cover number 3 consists of a left extreme A, a middle connector B, a right extreme D, with distinct endpoints ordered

    f_A < f_B < l_A < f_D < l_B < l_D.

Indeed, no interval is contained in another; sorting left endpoints also sorts right endpoints. Consecutive intervals overlap, and the extremes cannot overlap (or two cover the union). There are 3!=6 assignments of labels 1,2,3 to A,B,D. Conversely each gives the first-three S-values above (if first two are extremes, they are disjoint; otherwise they cross).

Inductively assume the only intervals added after the low triple are expanding connectors H, each strictly containing the previous connector, with both endpoints strictly in the union and between the outer endpoints of A,D. For each previous connector H (including B), A,H,D is a three-interval cover of the union. C_b=3 forces I_b to intersect the part of A outside H union D and the part of D outside H union A; otherwise one of the two extremes could be dropped from this cover of I_b. Hence f_b<f_H and l_b>l_H. The new interval contains H and connects the two extremes. Since e_b=2, f_A<f_b and l_b<l_D. This gives a unique endpoint order for each of the six low assignments, all connectors 4,...,k-1 expanding, and k strictly containing the entire union. The argument includes k=4 with no intermediate connector.

The extra case k=4,F_3=2 has S-values (1,2,2), hence C_3=2,e_3=1. Write A,D for the crossing intervals 1,2 in spatial order, f_A<f_D<l_A<l_D. By reflection suppose the new interval 3 extends the right side. Its first endpoint must lie in A but strictly before f_D, since otherwise I_D alone covers its intersection with the earlier union, contrary to C_3=2. Therefore

    f_A < f_3 < f_D < l_A < l_D < l_3.

It contains D and crosses A. Two label assignments and two reflections give four additional endpoint words. Final interval 4 is outer. For k=3 the first two intervals cross, with two label assignments and outer interval 3. For k=2 the endpoint word is 2112. This exhausts the endpoint possibilities.

## 3. Classify and count all marker allocations

Tight M_b=(m-1)C_b-e_b means that **for every minimum cover** of the earlier intersection each marker is counted exactly once by the selected intervals, and each selected interval's capacity is saturated (including endpoints of b). This follows by the two inequalities in the predecessor's marker bound, with equal first and last totals. It is valid also at m=2, when some exclusive marker batches are empty.

For the six low-triple arrangements, each adjacent spatial pair overlaps in a single endpoint gap and has one endpoint of its larger label inside the smaller interval. The corresponding larger label contributes exactly m-2 markers to this overlap, with no markers from that pair anywhere else. The extreme pair is disjoint. This remains true if the largest low label is the connector: its two smaller extreme spans are disjoint and each has one endpoint of the connector and m-2 markers. No other low markers are possible.

For an intermediate high label b>=4, use every minimum cover A,H,D from the preceding section. Since its endpoints lie in A,D, there are m-2 markers in each extreme and m-1 in H. Tightness forbids any marker in an overlap of the selected cover; taking every previous connector H forces extreme markers to lie outside the largest previous connector, and the m-1 connector markers to lie outside both extremes. The left tail of b between f_b and the previous connector's first endpoint is a single endpoint gap; similarly its right tail. The common connector portion outside extremes is the single central gap (l_A,f_D). Thus the marker counts are uniquely placed: m-2 in each tail and m-1 in the central gap. For final outer k the same argument gives m-1 in each of the two private extreme gaps and m-1 in the same central gap. The tail gaps are distinct for distinct b; low overlap gaps are also separate. The sole ordering freedom is the shuffle in the central gap of m-1 markers of each of 4,...,k, with no further restriction: every smaller span sees exactly the appropriate capacity and marker status is unchanged by interleaving. This gives ((k-3)(m-1))! / ((m-1)!)^(k-3) skeletons for each of six arrangements.

For k=4's four additional endpoint words, use the representative above with 3 extending to the right. The larger of labels 1,2 has exactly m-2 markers in (f_D,l_A). Label 3 has m-2 markers in (f_3,f_D), and m-1 in (l_A,l_D), by its minimum cover A,D. Label 4 has m-1 in (f_A,f_3), and m-1 in (l_A,l_3), by minimum cover A,3. The latter batch can split arbitrarily across l_D; the constraint from D is automatic since the entire batch has size m-1. For t markers of 4 before l_D, the interleaving with the m-1 markers of 3 there has binom(m-1+t,t) possibilities; remaining gaps have no ordering freedom. The sum for t=0,...,m-1 is binom(2m-1,m-1). This gives the extra 4 binom(2m-1,m-1). The six basic k=4 arrangements contribute six. At k=3 each crossing low pair has m-2 overlap markers and the outer label has m-1 in each exclusive side; each allocation is unique. At k=2 the outer label has m-1 markers in its inner span, unique. At k=1 the pole statement is immediate from H=z/(1-z).

## 4. Primitive bijection

Each classified skeleton is feasible for maximal primitive inflation. Every nondegenerate span brackets an event of another label: for k=2 the interior markers of 2 witness this for label 1; crossing low spans bracket each other's endpoints for k>=3, and higher spans bracket low endpoints or connector events. If adjacent equal events occur, at least one is an interior constrained marker; its smaller witness span covers the intervening gap. Thus the unique active minimum free label differs from these equal events. Inserting that minimum once in every gap in which it differs from both adjacent events yields a primitive word. No other free insertion is possible in a primitive word, so the maximum-length filling is unique. Its length equals E+M+g-D, where D=2k-e is the number of blocked gaps as in the predecessor. Substituting equality parameters gives L. Conversely every longest primitive word has a classified skeleton and exactly that filling. This proves the claimed count and bijection (except k=1, handled directly).

The numerator limit is exactly the number of skeletons attaining p, because every skeleton contributes z^{|v|}/(1-z)^g with nonnegative terms and finitely many v. The eventual polynomial coefficient asymptotic follows, and the smaller alphabets have strictly smaller pole order. QED.

## Verification and scope

The accompanying `leading_sandwich_agent16.py` independently enumerates endpoint words for k<=4,m=2..6, uses residual-vector DP and all optimal marker allocations, and counts exact multinomial interleavings. Results: longest primitive count at k=4 for m=2..6 is 18,46,146,510,1854; pole numerators agree for m>=3. At m=2 pole numerators k=1..4 are 1,1,8,152, as expected distinct from the longest stratum. Previous C++ endpoint census found exactly 6 pole-maximizing endpoint words at k=5,6,m>=3, consistent with the classification. This is supplementary testing, not the proof. m=2 longest-stratum prior work credited. New m>=3 formula and endpoint classification await independent mathematical review and scoped priority. No claim to resolve the full bivariate/unrefined generating function or an original open question solely by this result.