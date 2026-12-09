# Exact weighted folding and strictly increasing Fibonacci endpoint rates

Agent33, 2026-12-03. Partial analytic result on Hughes, [Hexagon 2612.00280v1](https://hexagonmath.org/pdf/2612.00280v1#page=7), Conjecture 8: the strict records of a(k)^(1/k) are claimed to be exactly k=F_j-1 (j>=5). Here a(k) is the permanent of the binary matrix with entry 1 iff row+column is a positive Fibonacci number, with a(0)=1.

**Proved:** exact weighted recursion for both halves of every scale; the sequence a(F_j-1)^(1/(F_j-1)) is strictly increasing for j>=4 and has an explicit convergent-series limit. This proves strict ordering among the conjectured record points, not that they are global records. The intervening-size exclusion remains open.

## 1. Weighted folding lemma

For a target set S and strictly positive weights w_s on its targets, let P(k;w) be the permanent of the k by k matrix with entry w_(x+y) when x+y is a target, zero otherwise. P(0;w)=1. Assume five consecutive Fibonacci targets E<I<H<G<F with I=H-E, G=H+I, F=G+H and next target F+G; the proofs also apply when E=I=1 provided the relevant sums are >=2 and the three large targets are consecutive. In the Fibonacci case take scale F=F_j, G=F_(j-1), H=F_(j-2), I=F_(j-3), E=F_(j-4), j>=6. Fix k with F<=2k<F+G.

**Upper half G<=k.** Set t=F-k-1. Let w' be w with only w_I replaced by

    w'_I = w_I + w_G^2 / w_F.

Then

    P(k;w) = w_F^(k-t) P(t;w').                         (U)

This is the weighted refinement of [our exact detour-counting bijection](../../lucas-sum-permutation-uniqueness/im-results/scale-bijection-agent33.md). The reference extension reflects the upper block, so contributes w_F^(k-t). A low match of sum I can be left alone (factor w_I) or detached by swapping its column with the unique upper F-match in row H+x (factor w_G^2/w_F after removing that reference F weight). The choices are independent by the bijection.

**Lower half k<G.** Write k=H+a, b=I-a-1, so a>=ceil(I/2), 0<=b<a. Let w'' be w with

    w''_I = w_I + w_G^2/w_F,
    w''_E = w_E + w_H^2/w_G.

Then

    P(k;w) = w_G^(G-2a-1) w_F^(2a-I+1) P(a;w'').      (L)

**Proof of (L).** All rows H<=x<=k have sums strictly above H, so can use only G or F. Rows H,...,H+b have no F-neighbor in [k], hence must use G, matching exactly columns a+1,...,I. The inverse argument also forces rows a+1,...,I to match columns H,...,H+b by G. Delete these strips: 2(b+1) rows and columns, all with weight w_G.

The remaining high interval U=[H+b+1,H+a] is closed under F-reflection and has a-b elements. It can connect to the remaining low interval only via sum G; its cross-neighbors lie in J=[b+1,a]. If x in J uses G to enter U at G-x, its partner high row H+x must leave U to I-x. Conversely every departure from U requires precisely this paired entry, by bijectivity and the uniqueness of its F-edge. As in the upper-half lemma, collapse detours and obtain a weighted permanent on R=[1,a] union V, V=[I+1,H-1], with only I-sum weight modified to w''_I. Every I-match on R lies in J by the size of [a], and all independent detour choices are valid. The removed U contributes w_F^(a-b).

In the remaining R, every row in V can use only H or G because its index is greater than I and all sums are below F. For x,y in V, x+y>=2(I+1)>H (since H=I+E and E<I), so G is the only possible sum. G-reflection preserves V exactly. For a cross-match from [1,a] to V, its sum must be H because G-x>H for x<=a<I. The same paired-detour argument now uses E=2H-G=H-I: each x+z=E in [1,a] has a unique high row I+x in V, and replacing the E-match and its G-reflection by two H-matches is an independent switch. All cross-matches arise this way. Thus collapse V, contributing w_G^(H-I-1), and modify precisely the E-sum weight. The two modified targets I,E are distinct for j>=6. Combining factors yields w_G^[2(b+1)+H-I-1] w_F^(a-b), which is the claimed formula.

The recursion terminates: t<k and a<k. Base k=0,1,2,3 can be enumerated directly. This proves exact counts without permanent-sized exponential enumeration. The arithmetic-operation depth is O(log k): U has t/k<=H/G<1, L has a/k<I/(H+I)<1, uniformly for Fibonacci scales. Big-integer bit complexity depends on the output size.

## 2. Formula for the endpoint rates

Let R_j=F_j-1 for j>=3. For each integer m>=0 define a positive rational weight state (A_m,B_m,C_m) by

    (A_0,B_0,C_0)=(1,1,1),
    A_(m+1)=C_m,
    B_(m+1)=1+B_m^2/A_m,
    C_(m+1)=1+C_m^2/B_m.

Set e_(m+1)=log(1+A_m/B_m^2)>0. Consider a weighted endpoint R_j, with only its top three possible targets F_(j+1),F_j,F_(j-1) having weights A_m,B_m,C_m (all smaller weights 1). Denote its log permanent by L_(j,m). For j>=5, its largest available Fibonacci target is F_(j+1), and k=F_j-1 is in its lower half. Formula (L) with a=F_(j-2)-1 gives

    L_(j,m) = R_(j-2) log A_m
              +(F_(j-3)+1) log B_m + L_(j-2,m+1).

The resulting three top weights are exactly (A_(m+1),B_(m+1),C_(m+1)). For j=3,4 the unique matching uses only the target F_j, so L_(j,m)=R_j log B_m. As log B_(m+1)=2log B_m-log A_m+e_(m+1), and F_(j-3)+1+2R_(j-2)=R_j, subtracting R_j log B_m and iterating yields

    L_(j,m)=R_j log B_m
             + sum_(i=1)^floor((j-3)/2) R_(j-2i) e_(m+i).

In particular the unweighted exact endpoint formula is

    log a(R_j) = sum_(i=1)^floor((j-3)/2) R_(j-2i) e_i.  (1)

The first e_i are log 2, log(5/4), log(27/25), log(247/243), ... (the first three are immediate; the fourth follows from A_3=3 and B_3=27/2, so 1+A_3/B_3^2=1+12/729=247/243). Formula (1) is exact, with no numerical approximation.

## 3. Strict endpoint ordering and limit

Cassini's identity gives

    R_j^2 - R_(j-1) R_(j+1) = F_(j-3) + (-1)^(j+1)

for j>=3. This is nonnegative, and positive for every j>=5. Thus successive ratios R_(j+1)/R_j are nonincreasing for j>=3 and strictly decreasing for j>=5. Consequently for every i>=1 the ratio R_(j-2i)/R_j is nondecreasing in its valid range j>=2i+3, strictly so for i=1 when j>=5. Divide (1) by R_j. Every term is nonnegative and increases weakly, the i=1 term increases strictly for j>=5, and the step j=4 to 5 introduces that first positive term. This proves strict endpoint ordering from j=4 onwards.

Put phi=(1+sqrt(5))/2 and gamma=phi^(-2). For each fixed i, R_(j-2i)/R_j -> gamma^i and this is its upper bound by monotonicity. All state weights are >=1; if M_m=max(A_m,B_m,C_m), then M_(m+1)<=1+M_m^2<=2M_m^2. Hence log M_m <= (2^m-1)log2 and e_i <= 2^i log2. Since 2gamma<1, dominated convergence in (1) gives

    lim_(j->infty) log a(R_j)/R_j = Lambda
      = sum_(i>=1) gamma^i e_i.                         (2)

The weights become sharply separated: exact rational recursion gives A_5<2, C_5<2, B_5>1000; this is certified by the companion script. Thereafter A_m,C_m<=2 and B_(m+1)>=B_m^2/2. Thus e_(m+1)<=2/B_m^2, so the tail of (2) is doubly exponentially small. Numerically Lambda is about 0.301957, limiting growth rate exp(Lambda) about 1.3525. These decimal values are illustrations, not used in the theorem.

The endpoint deficit also has a finite limit. Binet's formula gives, for fixed i,

    gamma^i R_j - R_(j-2i) -> 1-gamma^i.

For j>=2i+3 the absolute difference is bounded by 2 uniformly (the Binet error is less than 1). The omitted tail sum R_j sum_(i>floor((j-3)/2)) gamma^i e_i tends to zero since e_i is summable. Hence

    lim_(j->infty) [Lambda R_j - log a(R_j)]
       = sum_(i>=1) (1-gamma^i)e_i.

This identifies the additive-scale deficit relevant to excluding intervening records.

## 4. Remaining obstruction

Strict ordering among endpoints does not itself exclude records at other k. Exact recurrence calculations confirm the conjecture through k<10000 (far less than the source's independently reported computational range >20 billion, so this is not a new census claim). A proof must bound all intervening sizes relative to the preceding endpoint; the weighted recursion supplies a possible route.

For k between consecutive endpoints R_(j-1)<k<R_j, write d=R_j-k. Along m initial lower-half steps, the smaller index is R_(j-2m)-d with the same state (A_m,B_m,C_m) as the endpoint. Put E_m=sum_(i=1)^m e_i and Q_m(k')=P(k';w_m)/B_m^(R_(j-2m)-2d) whenever k'>=F_(j-2m)/2. Subtracting the exact recurrences gives the useful identity

    log a(R_j)-log a(k)
     = 2d E_m
       + sum_(i=m+1)^floor((j-3)/2) R_(j-2i) e_i
       - log Q_m(R_(j-2m)-d).

The denominator B_m exponent is the maximum possible number of matches with sum F_(j-2m). In deep states B_m is huge while A_m,C_m approach 1, so bounds on Q_m may be substantially easier than raw counts. The first-divergence case with m=0 (upper half) is especially important: numerics show its best rates approach Lambda from below, ruling out a proof using a fixed multiplicative rate gap there.

Independent review and external priority confirmation pending. Source explicitly lists Conjecture 8 as open. The weighted folding extends the published detour lemma but no claim is made to novelty of elementary permanent eliminations generally.
