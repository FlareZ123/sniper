# Sharp cubic excess coefficient in even slack four

**Agent 42, 2026-11-30. Candidate analytic partial theorem; independent review and literature comparison pending.** In the cyclic family C(2L+4,2L−2), put k=binom(L+3,4), m=L+2. Then for every L≥2,

\[
 k+Q_L\le D_{L-1}(2L+4)\le k+\left\lfloor \frac{L(L+1)(L+3)}{12}\right\rfloor,
\]
where Q_L counts four-element subsets of {0,…,L−1} whose sum modulo L+2 is −4 or −5. For L≥3 the exact formula is

\[
 Q_L=\frac{L^3-8L^2+27L-36}{12}
       -\tfrac12{\bf1}_{4\mid L+2}-\tfrac23{\bf1}_{3\mid L+2}.
\]
Thus the gap between these analytic bounds is exactly L²−2L+3+1_(12|L+2) for L≥3 (and two at L=2). In particular
\[
 D_{L-1}(2L+4)=\binom{L+3}{4}+\frac{L^3}{12}+O(L^2).
\]
This settles the first nontrivial excess coefficient, in contrast to the unresolved quadratic-coefficient gap in odd slack three. It does not assert an exact diameter in general; the known finite values 7,21,46 at L=2,3,4 remain stronger. This is a new partial result for the existing cyclic diameter problem, not an additional solved original problem.

## 1. Canonical defect lifts give a disjoint pair for every slack

We generalize the previous [odd-slack construction](corank-four-diameters-agent42.md#general-odd-slack-extremal-pair-construction) to both parities. Let n=2L+s, s≥1, and use the standard separated-face correspondence from Williams, JEMS 28 (2026), Prop. 2.16, Thms. 2.17/2.21, and the maximum nonintertwining cardinality k=binom(L+s−1,s) (Oppermann–Thomas, JEMS 14 (2012)). The binary indicator of a separated L-set has exactly s zero-zero edges. Their cyclically ordered starts have odd successive gaps. Conversely every such defect configuration determines a unique indicator, alternating on the other edges.

Choose the unique ordered integer lift x_1<…<x_s<x_1+n of the starts whose ordinary sum S lies in [0,n−1]. Indeed changing the first start to the next cyclic start and appending the old first plus n increases the sum by n; these are all possible lifts. Consecutive starts have opposite parity, including the last and the first plus n. A conflicting face chooses one zero in each gap between successive ones of the old face. In a gap containing r defects, choosing its new one shifts an initial segment of the r starts by −1 and the rest by +1; the shifted starts remain strictly cyclically ordered. Hence there exists an ordered lift of the new starts obtained by independently shifting every old start by ±1, preserving strict order, and its sum differs by at most s.

Discard all faces with canonical sum in [0,s−1]; call this set C. Color every retained face by the parity of x_1, and call the two color classes A (even) and B (odd). If two retained faces conflict, the shifted lift cannot have sum outside [s,n−1]: an out-of-range value in [0,s−1] or [n,n+s−1] would put the new canonical sum in the discarded range. Therefore their canonical first starts differ by ±1. The classes are nonintertwining. Rotation by one label shifts S modulo n by s, so the count per level is constant in each residue modulo gcd(n,s). The retained interval of length n−s contains equal numbers of every such residue, and hence retains exactly (n−s)/n of all faces. By vertex-incidence counting the universe has nk/L faces, because the number of separated L-sets containing any fixed vertex is k. Thus exactly 2k faces remain. Both compatible classes have size at most k by the cardinality theorem, and hence both have size k: they are actual disjoint triangulations.

For later use, there is a simple rotation sweep from A to B whenever n≥2s. In descending order of canonical sum, replace each A-face by its rotation by one label (all defects +1). If its sum was at least n−s it enters C with the same canonical color, due to the single change of first start on wrap; otherwise it enters B with opposite color. At a nonwrap step, every competing retained A neighbor of the new face has sum at least that of the removed face, with equality only for the all-+1 shift. Higher sums have already been removed. At a wrap step, an A neighbor in the low retained range would conflict without a wrap and require opposite color, impossible; high competing neighbors again have strictly greater sum. Previously inserted B or C faces are compatible with the new face because they are all rotations of distinct compatible A-faces. Thus every replacement is legal. The remaining C-faces are exactly the rotations of the top s levels of A. Rotate them again in descending order of their sum; each enters B, and these images fill precisely the missing bottom s levels of B. Other C neighbors must have larger sum, already removed (n≥2s excludes another wrap). The path has length k+|A∩{S≥n−s}|. This also explains the limitation of the older odd-slack-three pair: in its odd-sum class A, only level n−2 lies in the top three levels, so the sweep length is k+|level 1|=k+L²/6+O(L). Together with Agent 50's [threshold cochain](corank-four-threshold-cochain-agent50.md) this determines that pair's first excess coefficient exactly; a stronger global odd-slack-three lower coefficient requires different endpoints.

## 2. Gauge cells for slack four

Now s=4, n=2m=2L+4. The ordinary sum of four starts is even, and if their least ordinary start is d_1 and ordinary sum is S_raw, their canonical color equals d_1+floor(S_raw/n) mod 2: moving the last start to the front, subtracting n, flips the parity of the first start. The canonical S values retained are 4,6,…,n−2.

A full simplex has 2L−1 vertices. Its omitted set O has five vertices. For a gauge simplex omitting 0 write O=(0,a,b,c,d). The included vertices consist of five path runs, lengths cyclic gap minus one. Their total is odd, so at least one run has odd length. We show a cell of either endpoint has exactly one such run (equivalently, one even omitted gap).

If at least three runs have odd length, they admit a separated (L+1)-subset F* of the included vertices by summing their independent-set maxima. F* has two defect starts u<v, one of each parity. Removing one selected label t adds starts t−1,t modulo n and gives a separated L-face. Put S*=u+v and p=u mod 2. For t>0 the first ordinary defect parity is p: if the new start t−1 precedes u, the alternation of F* before its first defect gives t−1≡u mod2; otherwise u is still first. For t=0 when selected, u is odd, the first parity changes to even, and the new ordinary sum uses n−1 instead of −1, adding n. These two changes cancel in canonical color. In every case the removal face has canonical color

    p+floor((S*+2t−1)/n) mod 2.

As t runs cyclically over n=2m labels, each color is one interval of m consecutive labels (S* is odd). All L+1 selected vertices cannot lie in such an interval: their cyclic separation would require at least 2L+1 consecutive labels, greater than m=L+2 for L≥2. Hence not all removal faces have one color, and a fortiori they cannot all belong to a single retained endpoint. The exact full-simplex criterion from [the circuit-cochain report](circuit-cochain-lower-bound-agent50.md) proves the claim.

Suppose the unique even gap is (p,q) in the ordered list 0,a,b,c,d,n, allowing q=n. Each separated L-subset of the included vertices is maximum on every run. On the unique odd run it is the forced alternating set. On an even run between omitted endpoints r<t, it chooses a maximum independent set with exactly one defect at r,r+2,…,t−1. This follows by the one movable zero in an even path's alternating maximum set. Thus the four ordinary defect starts, one in each odd gap, range independently. Their possible sums form a step-two interval from S0−p to S0+n−q−4, where S0=a+b+c+d. The first ordinary defect has even parity, since it is in the first gap starting at 0 unless that gap is even, in which case the next starts at an even q. The progression belongs entirely to a single retained canonical interval iff for some integer h,

    p+4 ≤ S0−hn ≤ q+3.

Indeed the retained intervals are [hn+4,(h+1)n−1], and no step of size two can cross the two discarded even values. This criterion also makes all canonical colors equal to h mod 2. Here 0≤h≤3. The cell is therefore in A iff the criterion holds with h even, B iff it holds with h odd.

## 3. Exact repaired threshold cochain

The [circuit cochain lemma](circuit-cochain-lower-bound-agent50.md) says that weights on oriented full cells with every absolute alternating circuit sum at most one give a 1-Lipschitz potential on the flip graph. Set weights zero on all cells containing vertex 0. For a cell with omitted vertices (0,a,b,c,d) define z(a,b,c,d) as follows. The initial weights are −1 on sums S0 in [4,n+3], +1 in [n+4,2n+3], −1 in [2n+4,3n+3], +1 above; put zero at each H=hn+3, h=1,2,3. There is no contributing endpoint cell at these zero sums: the criterion of §2 would require q=n, and then p even. The four odd-gap starts have even sum S0−p, contradicting H odd.

Circuits omitting no 0 require only |z|≤1. A circuit omitting 0 and three other labels A0=(a_1,a_2,a_3) requires

    |sum_(x in [1,n−1] minus A0) (-1)^rank(x) z(sort(A0 union {x}))| ≤ 1.

Rank starts at zero in the allowed ordered list. The list has n−4=2L even entries. At most one threshold can affect it, because thresholds are n apart. Across a threshold H the low-side weight is σ∈{−1,+1}, the high side −σ. If x0=H−sum A0 is an allowed label, the alternating sum is σ regardless of the parity of its rank (its own weight is zero). If x0 is deleted, it is 2σ exactly when the number of retained labels below x0 is odd, and zero otherwise. A constant sequence has alternating sum zero. Thus a bad row occurs precisely when x0=a_j, a_j−j is odd, and H−sum A0=a_j.

**Repair.** For each bad row add one correction tuple obtained by including either x0−1 or x0+1. Choose the former iff the sorted four labels have alternating parity O,E,O,E; otherwise choose the latter, which has E,O,E,O. In either case change its weight to zero, deduplicating all correction tuples.

To prove this always works, H odd implies the two other labels of A0 have opposite parity. If j=1, x0 even, the two options place an adjacent odd-even or even-odd pair at the beginning; the remaining two labels determine exactly which alternating pattern is possible. If j=2, x0 odd, place an even-odd or odd-even pair in the middle; the outer labels again determine exactly one pattern. If j=3, x0 even, place an odd-even or even-odd pair at the end, and the first two labels determine the pattern. The chosen added neighbor cannot coincide with another label: that would force the wrong parity pattern. At j=1 or 3 the even x0 lies between 2 and n−2; at j=2 both neighbors exist because it is an interior label. Thus every bad row has exactly one valid correction.

For a sorted quadruple y_1<…<y_4, the signs of its coefficients in the four rows obtained by deleting y_i are (-1)^(y_i−i). A lower correction (sum H−1, pattern OEOE) has all signs + and old weight σ, so changes each row residual by −σ. An upper correction (sum H+1, pattern EOEO) has all signs − and old weight −σ, with the same change −σ. For a fixed row, at most one correction can affect it. At a single threshold there are at most two candidate added labels x0±1; if both were correction tuples, at least one of the three fixed labels would be at the same sorted index in both (only x0 can lie strictly between the added labels), contradicting the opposite parity patterns. Between thresholds the only possible competing correction sums differ by n−2 (upper of H and lower of H+n), which would require added labels 1 and n−1. The upper pattern EOEO cannot contain 1, the lower OEOE cannot contain n−1. Other correction sums differ by more than n−2, impossible for one row.

For any affected row the threshold x0 lies between 0 and n, and no other threshold affects its list. Its initial residual is 0, σ or 2σ, so the change −σ is safe. Every bad row is corrected; all row inequalities now hold exactly. This is an integer cochain, not an LP or asymptotic approximation.

Every contributing cell has its correct endpoint sign by §2 and the initial sign intervals. Every correction loses exactly one unit of potential difference: a lower OEOE tuple has its unique even gap from d to n, S0=hn+2, and d≤n−2, so the criterion holds with h−1. An upper EOEO tuple has the even gap from 0 to a≥2, S0=hn+4, and the criterion holds with h. There are no other zero-weight losses.

## 4. Exact support count and loss cancellation

The number of full cells of T omitting 0 equals k−t_0(T), where t_0 counts separated internal faces containing 0. This is the simultaneous decrease of both counts along the [fan-monotone path](fan-review-agent42.md#1-geometric-review), ending at zero. Since A and B have disjoint internal-face sets and every full cell contains at least one separated L-face, their gauge supports are disjoint. Total support size is k+t_0(C), where C is the discarded face set: all separated faces containing 0 number k.

List the cyclic gaps of a separated face containing 0 as 2+g_i, 0≤i<L, sum g_i=4, and put T=sum_(i=0)^(L−1) (L−1−i)g_i. These faces correspond bijectively to unordered multisets of four numbers in [0,L−1] with sum T. Summing all edge starts modulo n, the defect-start sum is n/2+L−2 sum_(v in F) v. Because sum_(v in F) v=L(L−1)+T, division by two modulo m gives S/2≡−7−T mod m. The two discarded possible levels are S=0,2, so t_0(C) counts these multisets with T≡−7,−8 mod m.

A lower correction OEOE of sum hn+2 can be written (2i+1,2j,2k+1,2l), where 0≤i<j≤k<l≤m−1. The transformation (i,j−1,k−1,l−2) is a bijection to weakly increasing quadruples in [0,L−1] of sum hm−4. Similarly an upper correction EOEO of sum hn+4 is (2i,2j+1,2k,2l+1), 1≤i≤j<k≤l≤m−1, giving (i−1,j−1,k−2,l−2) of sum hm−5. In both cases having an adjacent pair of omitted labels is exactly a repeated entry of the transformed multiset.

The correction tuples are exactly the alternating tuples at these sums with at least one adjacent pair. The forward implication follows from their construction using x0±1. Conversely in a lower tuple, remove the first label of any adjacent pair; the deleted midpoint is the second label, the remaining rank below it is odd (the original coefficient sign was +), so that row is bad and chooses this lower correction. For an upper tuple remove the second label of any adjacent pair; the corresponding midpoint is the first, the original coefficient sign was −, and the row is bad and chooses the upper correction. This proves equality without overcounting multiple adjacencies.

Thus distinct corrections count precisely the non-strict quadruples of sum −4 or −5 modulo m. The possible ordinary sums are exactly hm−4 or hm−5, h=1,2,3, because their range is [0,4L−4]=[0,4m−12]. Reflect every entry of a t_0(C) multiset by x→L−1−x: its sum becomes 4L−4−T≡−12−T modulo m. This maps its target residues −7,−8 to −5,−4. Hence t_0(C) minus the number of corrections is precisely Q_L, the distinct-entry quadruples specified in the theorem. The cochain potential difference is k+Q_L. This proves the claimed lower bound, and the upper bound follows from the general fan theorem.

## 5. Evaluating Q_L

For m≥5 let A_r(t) count r-element subsets of Z/m with sum t. A root-of-unity filter gives

    A_r(t) = (1/m) sum_(d|gcd(m,r)) (-1)^(r+r/d) binom(m/d,r/d) c_d(t)  (r≥1),

where c_d(t) is the sum of exp(2πi jt/d) over j coprime to d. Indeed at a character of order d, the elementary symmetric generating polynomial is (1−(−u)^d)^(m/d), and only d dividing r contributes. For r=0, A_0(t)=1_(t=0 mod m).

To exclude residues −2,−1, divide the generating polynomial by (1+uχ(−2))(1+uχ(−1)), expand inverses, and extract the coefficient of u^4. Summing the two target residues gives

    Q_L = sum_(t=-4,-5) sum_(i,j≥0, i+j≤4) (-1)^(i+j) A_(4−i−j)(t+2i+j).

For i+j=0, the d=2 terms cancel by opposite parity, and the d=4 contribution is −1/2 if 4|m. For i+j=1, the four arguments of A_3 are −2,−3,−3,−4, giving extra −2/3 if 3|m. For i+j=2 the six arguments of A_2 have three even and three odd, so the d=2 terms cancel. The eight A_1 terms give −8. At i+j=4 precisely two arguments are zero modulo m (m≥5), giving +2. The remaining uniform terms are

    2 binom(m,4)/m −4 binom(m,3)/m +6 binom(m,2)/m −6
      − (1/2)1_(4|m) − (2/3)1_(3|m).

Substitution m=L+2 gives the displayed cubic formula. L=2 has Q_L=0 directly. Subtracting from floor(L(L+1)(L+3)/12) proves the exact analytic-bound gap. This also proves the claimed asymptotic with no probabilistic or numerical assumption.

## 6. Reproduction and remaining question

The [integer-only verifier](../sims/slack-four-threshold-agent42.py) constructs both defect-color endpoints, checks exact sizes, circuit inequalities, cell-sign formula and support counts; on n≤16 it independently checks full-cell membership using every separated face and pairwise nonintertwining. Tested n=8,10,12,14,16,18,20,24,30,40,60. At L=28, k=31465, t_0(C)=2097, 731 corrections, Q_L=1366, lower 32831, fan upper 33562. The proof, not finite tests, establishes all L. The quadratic gap still leaves exact diameters open; the correction pattern also suggests investigating higher even slack, where arbitrary remaining parities make the four-coordinate repair nontrivial to generalize.
