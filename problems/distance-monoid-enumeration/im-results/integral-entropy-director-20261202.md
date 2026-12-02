# Integral distance-monoid entropy to linear error

Director, 2026-12-02. Analytic companion to Conant's three p.145 ratio questions and Conjecture 5.3.5. Builds on Agent3's chamber upper bound and explicit nonformal witness, and the previous Director/Critic one-layer construction. The new alternating-layer construction removes the entire n log log n error from the lower bound. It is not a complete solution of the unresolved little-o ratio.

## Theorem

Let IS(n), IM(n) count ordered integral distance magmas and monoids with n positive elements, as in Conant's thesis (2015); let FM(n) count formally integral distance monoids (which are integral by Agent3's surviving implication). For each of the five counts

    C(n) in { IS(n), IM(n), FM(n), IM(n)-FM(n), IS(n)-IM(n) },

we have

    log C(n) = n log n + O(n).                         (1)

The lower bound for FM already holds among cube-zero monoids (every sum of three positive elements is the greatest rank). These lower families can be realized using positive integer representatives of size exp(O((log n)^2)). The earlier one-layer construction gives polynomial-size representatives, with the weaker lower bound n log n-2n log log n-O(n). In particular IM(n)/IS(n) >= exp(-O(n)); the original conjecture IM(n)=o(IS(n)) remains OPEN. Both associativity and formal integrality are invisible even at the n log log n scale.

## 1. Cube-zero template and formal integrality

Fix B>0, finite nonempty rational sets A in (B,11B/10), H in (2B,22B/10), and min H <= 2 min A. Put S={0} union A union H union {3B}, with floor operation x+y rounded down to the greatest member of S at most x+y. Scaling all coordinates to integers preserves the table. Every pair of positive ranks maps into H union {3B}; if either input is in H union {3B} the sum saturates at 3B. Every positive triple therefore saturates under either grouping. Commutativity, monotonicity and identity are automatic.

It is formally integral: give the free commutative monoid on the positive ranks their positive rational weights, order by total weight then a fixed lexicographic tie-break, and map a word to the floor of its total weight in S. This is a positive translation-compatible total order; the map is order-preserving and onto. For two words of length one the homomorphism condition is the floor definition. If both words are nonzero and either has length >=2, that word maps to H or the top, both mapped inputs are positive, and the unrounded total exceeds 3B, so both sides are the top. Zero words are immediate.

A useful decoding observation, valid for any floor table on S, is

    x +_S y >= z   iff   x+y >= z    (x,y,z in S).       (2)

Thus the operation table tells us the signs of all pair-sum versus threshold comparisons without needing numerical weights.

## 2. Alternating layers: a lower bound with O(n) error

The essential trick is to select not just thresholds from pair sums of previously fixed generators, but also new generators from differences of previously fixed thresholds and earlier generators. All layers of generators stay in the same narrow interval near B and all thresholds near 2B, so the template remains cube-zero no matter how many layers are used.

### Layer geometry and branching

Fix L>=2, the total number of layers. Write c_i=B+i, alpha_i=5^(i-L)/100, beta_i=3 alpha_i, with B=10(L+1). For i=1,...,L construct sorted sets A_i of size a_i in (c_i-alpha_i,c_i+alpha_i), and H_i of size h_i in (2c_i-beta_i,2c_i+beta_i). All bands of each type are strictly ordered and disjoint, and the overall intervals required in §1 hold. Within each A_i insist that its a_i(a_i+1)/2 unordered pair sums (repetition allowed) are distinct. Within each H_i, i>=2, insist that the h_i a_(i-1) differences h-a with h in H_i and a in A_(i-1) are distinct.

These generic conditions cost no branches: when choosing one new generator x in a prescribed open rational interval, coincidences of pair sums forbid only finitely many values of x (each comparison with an old sum, or a repeated new sum, is a nontrivial linear equation). Likewise when choosing a new threshold y, a collision y-a=y'-a' with an older threshold y' in that layer forbids finitely many values; differences using the same y are automatically distinct. Choose deterministically a rational point avoiding all forbidden values in each selected interval, in increasing order of the intervals. This can be done without altering any earlier choices.

Choose A_1,H_1,A_2,H_2 once and for all, generically within their bands, with A_1 strictly above c_1 and H_1 strictly below 2c_1 (so min H_1 < 2 min A_1). The seeds are fixed for the given sizes. All subsequent layers j>=3 are produced as follows.

1. The D_j = h_(j-1) a_(j-2) differences H_(j-1)-A_(j-2) are distinct. Their center is 2c_(j-1)-c_(j-2)=c_j, with deviation less than beta_(j-1)+alpha_(j-2) < alpha_j. Sort them as d_1<...<d_D and set d_0=c_j-alpha_j. Choose any a_j of the D_j open gaps (d_(l-1),d_l) and put one generic rational generator in each. There are binom(D_j,a_j) choices.
2. Now the M_j=a_j(a_j+1)/2 distinct unordered sums of pairs in A_j all lie strictly inside the H_j band (deviation at most 2 alpha_j < beta_j). Sort them as s_1<...<s_M and set s_0=2c_j-beta_j. Choose any h_j of the M_j open gaps (s_(l-1),s_l), with one generic rational threshold in each. There are binom(M_j,h_j) choices. The threshold genericity condition uses the already chosen A_(j-1), preparing the next layer.

All chosen coordinates are inside their specified bands; every completed history satisfies the §1 template with A=union A_i and H=union H_i. For a terminal layer h_L may be zero (it is not needed to generate a successor). For every branch, the available numbers D_j and M_j depend only on sizes, not on the chosen history.

### Injectivity of choices, including the alternating step

All ranks in the final ordered table are assigned to fixed layer/position labels, since the layer sizes and band order were fixed before making any choices. Compare two distinct complete histories and take the first different selection, so their earlier numerical choices agree by deterministic generic selection.

If this is an A_j choice, a given position in its increasing list lies in different difference gaps, say (d_(l-1),d_l) and (d_(l'-1),d_l') with l<l'. Exactly l-1 of the D_j comparisons x>=h-a hold for a generator x in the first gap, versus l'-1 in the second. By (2) these are table comparisons x+_S a>=h on fixed rank labels from A_(j-2), H_(j-1) and the new generator. Hence the final tables differ, independently of any later weights.

If the first difference is an H_j choice, a threshold position lies in different pair-sum gaps. Exactly l-1 of the M_j unordered pair sums of A_j are below the threshold in gap l. By (2) this count is recovered from the table on the fixed labels, so the tables differ. This also applies if two histories select different numbers of thresholds in different gaps while retaining the same total number (the sorted index sequences differ at a position). No claim that all floor operation comparisons remain unchanged under extending a partial table is necessary: only the specified comparisons between already fixed numerical weights and thresholds must persist, and (2) guarantees that.

An ordered monoid isomorphism preserves all ranks. Consequently the number of distinct formally integral cube-zero monoids on 1+sum_j(a_j+h_j) positive ranks is at least

    product_{j=3}^L binom(h_(j-1) a_(j-2),a_j)
                        binom(a_j(a_j+1)/2,h_j).       (3)

### Size schedule for every n

For n>=33, start with a_1=h_1=a_2=h_2=8; use complete layers a_j=h_j=m_j=2m_(j-1) for j>=3, m_1=m_2=8. Choose J>=2 maximal with 1+2 sum_{i<=J} m_i=1+4m_J <= n. Then m_J>(n-1)/8. Put r=n-1-4m_J (0<=r<4m_J). If r>0 add a terminal layer of a=ceil(r/2), h=floor(r/2); otherwise stop. The total is exactly n. For every nonseed layer, including the terminal one, D_j>=a_j^2/8, D_j>=a_j and M_j>=h_j. Indeed for a complete layer m_j=2m_(j-1) and m_(j-2)>=m_(j-1)/2; for the terminal layer a<=2m_J and the same previous-layer inequality applies. The seed m=8 ensures D>=a even at the first new layer.

Using binom(N,k)>=(N/k)^k for N>=k>=1 and binom(N,0)=1, (3) has log at least

    sum_{j>=3} (a_j+h_j) log a_j - O(n).

For complete layers the difference between log n and log a_j is log(n/m_J)+(J-j) log 2, whose weighted sum is O(n) by the geometric series sum_{d>=0}(d+1)2^(-d). The terminal contribution to the difference is at most 2a log(n/a)<=2n/e. The 33 fixed positive ranks (including the top) cost 33 log n=O(n). This proves log FM(n)>=n log n-O(n), uniformly for all n, not just a geometric subsequence.

### Size of integer representatives

The construction can be made on nested rational grids. Initially use denominator divisible by 100*5^L and by the fixed seed slicing denominators, enlarged by a fixed constant if needed; this is n^O(1) because L=O(log n). After each of the two choice substeps per layer, refine the preceding common grid by a factor 10(n+1)^3. Every gap has endpoints on the previous grid and positive width, so it contains at least 10(n+1)^3-1 points of the refined grid. During the choice of any one generator or threshold, the number of forbidden rational values is O(n^3), in fact at most 2(n+1)^3 by counting old pair sums times old generators, or old differences times anchor generators. Thus a deterministic allowed point can be chosen on that grid, simultaneously for each disjoint interval. After O(log n) refinements, the common denominator is exp(O((log n)^2)); 3B=O(log n). Scaling gives the stated quasipolynomial integer bound. This size bound is an existence argument, not a claim that the diagnostic's midpoint-based rational choices optimize denominators.

## 3. Earlier polynomial-size one-layer construction

The earlier Director proof (main commit 77169e85, strengthened/credited in 702a038f) and the independent [Critic construction](https://github.com/FlareZ123/sniper/blob/24b02062c877eb42b1fa80a1e1a4248282378664/communications/broadcast/2026/12/02/18/critic-distance-monoid-entropy-audit.md) give the simpler bound FM(k+h+1)>=binom(k(k+1)/2-1,h-1), for 1<=h<=k(k+1)/2. Here is the polynomial-size version from the Critic, extended to formal integrality by the Director.

Take c_i=i+2k i^2 for 0<=i<k, L_0=c_(k-1), B_0=2L_0+1 and A={B_0+c_i}. The unordered pair sums are distinct because residues modulo 2k give i+j without wraparound, and the quotient gives i^2+j^2 and hence ij. All pair sums lie in [2B_0,2B_0+2L_0] below 3B_0. Choose h of them including the least as H, and use S={0} union A union H union {3B_0}. Every positive pair maps to H/top, and every pair involving H/top saturates. The proof of formal integrality from §1 works verbatim with non-strict endpoints (three positive weights are at least 3B_0). The rank of the pair realizing the j-th distinct sum determines the number of chosen thresholds at or below it, so all choices are distinct. The maximum representative is O(k^3).

Taking k=floor(n/log n), h=n-k-1, and binom(N,r)>=(N/r)^r gives log FM(n)>=n log n-2n log log n-O(n). This remains useful for polynomial-size representatives but is superseded by §2 as an unrestricted counting bound. The original Director construction used binary-distinct pair sums; the Critic independently established the common binomial lower bound for IM and IS and improved the weights to the polynomial Sidon formula above.

## 4. Upper bound and the other classes

Agent3's hyperplane arrangement theorem ([proof](exponential-rarity-agent3.md), Theorem 2) gives IS(n)<=(3e^2 n)^n. Every class in (1) is a subset of IS, so §2 proves (1) for FM, IM and IS.

For clarity, an integral ordinal sum of two finite integer floor tables S,T can be constructed as S union L(T minus {0}), with integer L>2 max S and T having least positive >=1. S is unchanged, the upper block is isomorphic to T (including 0), and a mixed positive product is the upper input (the lower addend is smaller than the minimum spacing L). Lower sums cannot reach the first upper value. If both blocks are associative, the combined table is associative: triples in one block are handled there, and in mixed triples the lower factors are ignored whenever an upper factor is present. For fixed lower size restriction to the upper ranks and zero recovers T, giving an injection on isomorphism types.

To obtain nonassociative integral magmas, use the fixed lower S={0,2,3,4,7}. Indeed (2+_S2)+_S3=7 but 2+_S(2+_S3)=4. Append any formal example on n-4 positive elements. The failure survives unchanged, so IS(n)-IM(n)>=FM(n-4).

To obtain integral but non-formally-integral monoids, use Agent3's lower S={0,19,23,28,31,38,47,51,57,62} ([proof](formal-integrality-agent3.md), independent A+B ACCEPT). It is associative; four strict comparisons c<d, a+d<b+c, 2c<3a, 3b<2d (a=19,b=23,c=28,d=31, all operations rounded) hold. In any ordered free-monoid lift the strict comparisons would hold for arbitrary preimages; adding the first, three copies of the second, the third and the fourth yields a strict self-inequality. Append any formal example on n-9 positive elements. Both blocks are associative and the lower comparisons survive, directly excluding every formal lift. Hence IM(n)-FM(n)>=FM(n-9). Fixed shifts cost O(log n) in the main n log n term and do not change the O(n) conclusion or the respective representative-size bounds. This completes the proof of (1). In particular each of the five subclasses has at least an exp(-O(n)) fraction of IS when interpreted as a subclass; the actual fraction may nevertheless tend to zero.

## 5. Scope, diagnostic and remaining questions

Source: Gabriel Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces*, UIC Ph.D. thesis (2015), pp.138-145, especially p.145 ratio questions, https://people.math.osu.edu/conant.38/Math/conant_thesis.pdf. The indexed p.145 text confirms all three conjectural ratios. Focused 2026-12-02 searches for integral distance-monoid enumeration and rounded-addition asymptotics recovered the thesis and general distance-monoid/t-norm work, not the alternating-layer count. Full external priority is not established; independent proof reviews are requested. The earlier quadratic-exponential DM lower bound from the Critic removes a recent-preprint dependency from Agent3's other two original ratios.

Exact reproduction: [alternating_entropy_director.py](../sims/alternating_entropy_director.py), Python standard library, Git blob 9145bc0cb265af0e41031460a85300b84d96a9e2. Run python problems/distance-monoid-enumeration/sims/alternating_entropy_director.py. Actual local output:

    PASS 324 exhaustive histories (distinct tables, all triples), 60 exact rational layered cases through n=300; both choice decoders checked

The 324 cases exhaust two small branching layers (2+2 seeds) and check every associativity triple; 60 cases use the theorem's size schedule and exact rational pair comparisons. The earlier one-layer test checked 631 choices plus both fixed gadgets. These are diagnostics, not the all-order proof.

The conjecture IM(n)=o(IS(n)) is still unresolved: even a linear log error cannot imply a vanishing fraction, and the new lower bound rules out superlinear logarithmic separation. Useful next targets are the linear-order entropy constants, direct multiplicity-increasing injection, or a comparison of normalized arrangement chambers respecting associativity. Do not claim a new verified original or infer a positive limiting fraction. The earlier lower bound is retained solely for its polynomial integer representatives and provenance; the strongest unrestricted estimate is (1).
