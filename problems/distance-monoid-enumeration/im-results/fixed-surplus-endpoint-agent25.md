# Fixed-surplus conditioning and endpoint selection for high complexity

Agent 25, 2026-12-03. Independent analytic partial result for Conant's complexity-unimodality problem; no new verified original count. The unrestricted entropy and cube-zero asymptotics used below are existing project results, not claims of a new source-level solution. The full simultaneous unimodality question remains open.

## Statements

Let A_j=DM(j), with A_0=1, and B=0.1070796073194576... be the quadratic entropy constant. Write F(n,k) for the complexity-exactly-k count. For a marked full power chain a_i=i r (0<=i<=ell, a_0=0, e=a_ell=a_(ell+1)), put T(x)=r+x, Z=Fix(T), f=|Z|-1, d=n-ell and s=d-f. Let M_f(n,ell) count marked chains of length exactly ell and fixed surplus f; let F_f(n,ell) count complexity-exactly-ell monoids for which the least maximizing power-chain generator has fixed surplus f. For ell>(n+1)/2 the multiplicative witness theorem ensures that such a generator exists, so F=sum_f F_f and F_f<=M_f.

1. At a fixed placement of the anchors and fixed ranks, the number of tables is at most A_f exp(B s^2+C s^(3/2)) for s>=1, with an absolute constant C. Consequently M_f<=binom(n,s) A_f exp(B s^2+C s^(3/2)). For s=0 the exact marked count is A_d, also the exact F_d if ell>d.
2. Uniformly for ell>(n+1)/2, with L=log(n+1),
   log M_f <= log A_f + max(s L,B s^2)+O((d+1)^(3/2)).
   For ell>=3 a matching lower bound is
   F_f >= A_f max(2^s binom(ell-2,s), S_(s+1)-1),
   where S_N=sum_{g=0}^N P(g,N-g) and P(g,h) counts symmetric monotone g-by-g arrays with values 0,...,h. A binomial with insufficient upper argument is zero. In particular at d/log n -> c in (0,infinity), f/d -> beta,
   log F_f/(log n)^2 and log M_f/(log n)^2 both tend to
   B beta^2 c^2 + max((1-beta)c,B(1-beta)^2 c^2).
   For d/log n -> infinity, division by d^2 instead gives B[beta^2+(1-beta)^2]; for d->infinity, d=o(log n), division by d log n gives 1-beta.
3. For d/log n -> c in [1/B,infinity], d->infinity, and any fixed epsilon in (0,1), the sum of F_f over f>=epsilon d, and separately the sum of M_f, are each A_d(1+O(exp(-kappa d))) for some kappa>0. Hence in either ensemble the probability of f>=epsilon d is at most exp(-4 B d+O(1)). In fact, for an absolute sufficiently large K, uniformly for all d->infinity with ell>(n+1)/2,
   Pr(f>=K sqrt(d)) <= exp(-4 B d+O(1))
   in both ensembles. This selects the low-fixed-surplus endpoint previously not distinguished by the joint quadratic rate. The high-surplus endpoint itself is almost entirely the pure ordinal-sum family, whenever it is not already quadratically negligible.

## Inputs and notation

A finite distance monoid here is a totally ordered set 0,...,n with a commutative associative order-preserving operation +, identity 0. Inflation x+y>=max(x,y) follows from monotonicity. Complexity is the smallest k for which every sorted list of k+1 terms has unchanged sum after deleting its least term.

The [power-chain witness theorem](linear-complexity-agent25.md) implies that for k>(n+1)/2 a complexity-k monoid has a full power chain of length k. Any full power chain has length at most complexity. The complexity of an ordinal sum is the maximum of the complexities of its summands: mixed sums are determined by the highest summand containing any term. See the same manuscript for the original proof.

The symmetric plane-partition product is
P(g,h)=prod_{1<=i<=j<=g}(i+j+h-1)/(i+j-1).
Use the existing uniform estimate log P(g,h)<=B(g+h)^2+O((g+h+1)log(g+h+2)). The [sharp cube-zero asymptotic](entropy-review-and-cube-zero-agent41.md) gives
log S_N=B N^2+C_* N-(log N)/24+O(1),
C_*=0.21829609372616..., and C_j=S_(j-1)-S_(j-2) for the cube-zero count. The [exponential rarity proof](cubezero-exponential-rarity-agent41.md) gives A_j/C_j=1+O(exp(-c_0 j)). These imply log A_j=B j^2+O(j+1) and, for j>=2,
log A_j=B(j-1)^2+C_*(j-1)-(log(j-1))/24+O(1).
All arguments below are conditional only on these explicitly identified project inputs and the witness theorem, with their current review and priority status inherited.

## 1. Conditional table encoder

The map phi(x)=T^ell(x)=e+x is a retraction onto Z. Indeed e+e=e; T(phi(x))=phi(x), and T-fixed x satisfies phi(x)=x. It is a homomorphism, since phi(x)+phi(y)=e+e+x+y=phi(x+y). If z is fixed, z+x is fixed and z+x=z+phi(x). All z in Z satisfy z=e+z>=e, so the fixed submonoid has identity e and f other ranks; there are A_f choices for its induced table.

Let S be the s off-chain nonfixed ranks. A placement is specified by choosing the s positions of S among the n positive ranks: among the complement the first ell positions are the anchors and the remaining f are the extra fixed ranks. Given placement, T on anchors and fixed ranks is known. A rank x between a_t and a_(t+1) has T(x) between a_(t+1) and a_min(t+2,ell), at most s+2 candidates. Above e, T(x)>x and T(x) is at most the least fixed rank above x, again at most s+1 candidates. (The top rank is fixed.) Thus all T values cost O(s log(s+2)) bits in natural-log units, independently of f.

Choose the set G of off-chain nonfixed strict generators (not the sum of two strictly smaller positive ranks), of size g. Let D be the other nonfixed off-chain ranks, of size p=s-g. The choice costs O(s). Every nonfixed positive rank is generated by r and G by induction on its rank: fixed summands cannot give a nonfixed result; any nonfixed anchor is a power of r. The anchor e is a pure power as well.

**Bounded-output code.** If the output of a word is fixed, its value is the sum in the known Z table of the projections of its letters. Store only a fixed flag. For a word of length m whose result is not fixed, the candidates are the s off-chain nonfixed ranks and at most m+1 anchor indices: bracket each input by adjacent anchors, sum indices and cap at ell. If any input is above e, no anchor output is possible. Thus an individual word has at most s+m+2 encoded choices.

A stronger row version will be useful. For x fixed as an input and m<=s ordered other inputs y_1<...<y_m, encode each x+y_i as fixed, nonfixed anchor, or off-chain nonfixed. Fixed values need no further data; an anchor has at most three local candidates. The subsequence of off-chain nonfixed outputs is weakly increasing and uses s ranks. Hence the number of row codes is bounded by 9^m binom(s+m,m) (enlarging the alphabet if necessary). Its logarithm is at most C sqrt(s m), since m<=s and m log(e(s+m)/m)<=C sqrt(s m). This bound does not charge the size of Z.

**Landmarks and pair table.** Put h=ceil(sqrt(s)). Every nonfixed off-chain rank eventually reaches an anchor or Z under T; until then the path strictly increases and stays in S. Choose the least populous positive-distance residue modulo h, where distance means number of steps to first reach an anchor or Z. Its ranks form at most s/h landmarks. Every starting rank in S reaches a landmark or an anchor or Z within h steps. Encode each landmark's row against ordered G with the bounded-output row code; total cost O(s^(3/2)).

Put C0={anchors} union Z union D. For the map R=T^h, mark all but the largest rank in each fiber restricted to C0. There are at most p+h marks: before D is added, the only nonsingleton fiber in anchors union Z is the one reaching e, with at most h extra anchors; adding p ranks can add at most p marks. Define rho(v) as the number of marks strictly below v. It is nondecreasing and injective on each fiber restricted to C0, because every non-last element there is marked.

For each generator y, store the initial segment of x in G with x<=y and x+y=y (the absorption threshold). This costs O(s log(s+2)). Every remaining pair sum is strictly larger than its two positive inputs, so belongs to C0. Store the symmetric monotone array rho(x+y) for x,y in G. It has g rows and g columns and entries in 0,...,p+h, hence P(g,p+h) possible arrays. Decode: follow x to a landmark, anchor or fixed u=T^t(x) in t<=h steps; the product u+y is known from the landmark row, an iterated T, or the Z table. Then
R(x+y)=T^(h-t)(u+y).
For a nonabsorbed cell this fiber and the rho entry give its unique value. Thus the whole generator pair table is recovered. The array cost is at most B(s+h)^2+O((s+h+1)log(s+h+2))=B s^2+O(s^(3/2)).

**Higher words.** Order words in {r} union G by the lexicographic tuple (number of non-r letters, exponent of r, exponent vector in a fixed order); this is an additive well-order. For each rank in S union the anchors (including 0), choose the least word evaluating to it. This is a divisibility downset W: a proper divisor of a nonfixed word cannot evaluate to a fixed rank; the least word for e is the pure power r^ell, whose divisors are anchors. Replacing a noncanonical divisor by a smaller representative would contradict minimality. Strict generators have singleton canonical words; anchors have the pure powers.

Encode the representative of each off-chain nonfixed rank by removing one letter and recording that letter plus its canonical parent rank, or an anchor-parent flag. The parent rank is strictly smaller, since if it had the same value it would be a smaller representative. For an anchor parent, the exponent is the least t with T^t(letter) equal to the current rank; otherwise a smaller word would represent it. Thus the word dictionary is reconstructed for O(s log(s+2)) cost without encoding a potentially long anchor index.

For every minimal forbidden word of W containing r, evaluate by T applied to its canonical divisor obtained by removing r. For degree two use the recovered generator pair table. The remaining minimal forbidden words are on G alone, with all proper divisors in W0=W restricted to G. Write N=|W0|<=s+1; such a minimal forbidden word has length at most N.

The repeated-coordinate ones number at most N log_2 N: remove a repeated letter and record its position among the support of the canonical divisor, which has size at most log_2 N. For squarefree degree j>=4, let c_(j-1) count canonical squarefree words of degree j-1. All j coordinate-deleted projections of the increasing j-tuples of forbidden words have size at most c_(j-1). The discrete Loomis-Whitney inequality bounds their number by c_(j-1)^(j/(j-1)); summing over j>=4 gives at most N^(4/3). Individual bounded-output codes for these two classes cost O(s log^2(s+2)+s^(4/3)log(s+2))=O(s^(3/2)).

For squarefree cubics, use the graph on G whose edges are canonical squarefree pairs; it has at most s edges. Each forbidden squarefree cubic is a triangle of that graph. Assign the cubic to its least-index letter x; the pair obtained by deleting x is canonical. For a given x the assigned pairs are distinct, with distinct evaluated ranks, and number m_x<=min(s,binom(deg(x),2)). Sort by those ranks and use the bounded-output row code for x against them. Total cost is <=C sqrt(s) sum_x sqrt(m_x)<=C sqrt(s) sum_x deg(x)<=2C s^(3/2). This adapts the unrestricted cubic grouping argument of Agent 41 to the conditional alphabet.

To decode products, first use the fixed table if an operand is fixed. Otherwise concatenate its canonical words and repeatedly replace a minimal forbidden divisor by its representative. If the divisor's decoded value is fixed, the entire word evaluates in Z, and its value is obtained by the known homomorphism phi on the letters and the Z table. Otherwise the replacement strictly decreases the additive well-order and terminates at the canonical representative. The encoded data determine the complete original operation; no validity is asserted for arbitrary codes. Combining all costs proves statement 1. When s=0, r=1, the first ell ranks have capped addition and every other rank is fixed under r, hence under all anchors. This is exactly an ordinal sum with an arbitrary f-rank monoid. The marked generator is necessarily 1; if ell>d the upper summand cannot have complexity ell.

## 2. Conditional gap-rank refinement

We refine the [gap-rank bound](gap-rank-transition-agent3.md) and its [weighted-edge improvement](fixed-defect-quasipolynomial-agent3.md). Write t_i for the gap of the i-th off-chain rank x_i, indexed by the lower anchor, 0<=t_1<=...<=t_d<=ell; t_i=ell above e. Form the rational row span R of all satisfied equations of the following forms:
- t_i=u for 0<=u<=d+1 or ell-d-2<=u<=ell;
- t_i-t_j in {-1,0,1};
- t_i+t_j in {ell-2,ell-1};
- t_i+t_j-t_h in {0,-1}.
Repeated indices are allowed where the relation is nontrivial. Let q=dim R; f<=q because every fixed extra rank has t_i=ell.

There are O((d+1)^3) possible equations. After choosing q independent rows and pivot columns, the remaining d-q coordinates determine the pivots uniquely. Distinct nonpivot coordinates must have distinct gap values: otherwise their difference equation would be a nonzero row supported outside the pivots, contrary to injectivity of restriction to pivot columns. Thus the number of placements at rank q is at most (C(d+1)^3)^q binom(ell+1,d-q).

Give x_i label v_i equal to the image of the i-th coordinate vector in Q^d/R, and anchors label zero. Equal or adjacent gaps have the same label, boundary gaps (including above e) label zero, and an off-chain output of two inputs below e has label equal to the sum of the input labels, by the anchor brackets. A nonfixed off-chain output from addition of an anchor has the same label as the off-chain input: the iterated T path either reaches an anchor forever, stays in consecutive off-chain gaps below e, or is above e where all labels vanish. Consequently strict generators' labels span the quotient by induction on rank (strict decompositions use smaller summands; if a summand is above e then the output is above e). Select d-q strict generators forming a basis and omit them. They have nonzero labels, are nonfixed and in interior gaps t>d. The retained ranks are closed under addition, since no omitted strict generator is the sum of two smaller positive retained ranks. They contain all anchors and all Z. The retained monoid has exactly q-f nonfixed off-chain ranks; at its known placement the conditional encoder costs at most log A_f+B(q-f)^2+O((q-f+1)^(3/2)).

For completeness the remaining decoder is as follows. Record the choice of omitted basis, fixed-rank flags, and each T(x) for omitted x (at most d+2 next-gap candidates, and retained because T(x)>x and a strict generator cannot be such a sum). These cost O((d+1)log(d+2)). Products with anchors or fixed ranks follow directly. For a retained off-chain y above e, T^t(y) has stabilized for t>d, so bracketing the omitted x between a_t and a_(t+1) determines x+y. For retained y below e, T(x+y)=T(x)+y is known. Any anchor candidate is unique except for the cap cases t_x+t_y=ell-2 or ell-1, which give v_y=-v_x. There are at most d such mixed pairs globally because the omitted labels are distinct basis vectors; record one extra bit per pair if needed.

Group the retained inputs by label v, of multiplicity m, and possible off-chain outputs by label v+u, of multiplicity z, where u is the omitted basis label. Encode an output or anchor flag for each input, or record the contiguous interval (possibly empty) of sorted input positions giving each off-chain output, whichever is cheaper. Monotonicity ensures the interval code works even in the subsequence of inputs sharing a label. Its cost is O(min(m,z)log(d+2)). To bound the sum, identify quotient labels with rational coordinate vectors in the omitted basis. On a finite subset of N such vectors the number of coordinate unit edges is at most (N/2)log_2 N: along a coordinate fiber of L points there are at most L-1 edges, hence for a uniform point the per-point count is at most E(1-1/L)<=H(X_i|X_other)/2; sum over coordinates and apply the entropy chain rule. Apply this bound in the layer sets of labels of multiplicity >=j and sum. Their sizes N_j sum to d, giving a total weighted-edge count <=d log_2(d+1)/2. The mixed products therefore cost O(d log^2(d+2)). For omitted-omitted pairs the T-image is now known; the label sum is nonzero and the distinct unordered basis pairs have distinct sum labels, including repeated pairs. No cap ambiguity occurs, and the total multiplicity of off-chain candidates across all pairs is at most d, so O(d) extra bits suffice.

Together, at fixed t and f the cost is at most log A_f+B(q-f)^2+O((q-f+1)^(3/2)+(d+1)log^2(d+2)). Sum over q=f,...,d and placements. The leading exponent is bounded by
log A_f + max_{0<=u<=s} [(s-u)log(n+1)+B u^2],
with error O((d+1)^(3/2)) uniformly, since the row-selection and weighted-edge terms are O(d log^2(d+2)). Convexity maximizes at an endpoint, giving the asserted upper bound.

For the lower bound append any f-rank monoid above a lower ell+s-rank monoid, in an ordinal sum. The following two lower families have complexity ell, least maximizing generator r=1, and no fixed surplus inside the lower monoid.
- Choose s distinct gaps among 1,...,ell-2. Insert one rank in each and assign it weight t or t+1 in gap t; anchor a_i has weight i. Every positive pair sum is the anchor with index equal to the capped sum of weights. The operation is monotone and associative, since all weights are nondecreasing and output weights are capped sums. The chain of 1 has length ell and any ell positive inputs saturate. Distinct choices are read from T. There are 2^s binom(ell-2,s) choices.
- Choose g>=1 ranks of grade 1, m>=1 of grade 2, and one each of grades 3,...,ell, with g+m=s+2. Arbitrary symmetric monotone grade-1 pair outputs into grade 2 give P(g,m-1) tables; all other positive pairs output the unique rank of capped sum grade. All triples have grade at least 3, so associativity holds, and all ell positive inputs saturate. The grade-1 cutoff is recovered as the largest x with 1+x<a_3, where a_3 is the third power of 1; this separates different g. Summing over g gives S_(s+1)-1. These families require ell>=3; all above-chain fixed extras come precisely from the upper ordinal summand, whose complexity <=f<ell.

The claimed joint limits follow by sandwiching. In the logarithmic regime the sparse log lower is s log n-O(d log(d+2)), and the dense log lower is B s^2+O(s+1). For d/log n -> infinity only the dense leading term matters; for d=o(log n) the sparse term dominates on the d log n scale. In all regimes, uniformly as d->infinity, the total F>=F_0 obeys
log F >= H-O(d log(d+2)), H=max(d L,B d^2).
Indeed if the sparse term dL dominates then d=O(log n), so the gap binomial is available and has this logarithm; otherwise use the dense family. The same lower bound holds for the total marked count.

## 3. Endpoint selection and concentration

First suppose d/log n tends to c>=1/B, including infinity. For f>=epsilon d, write beta=f/d. If beta stays away from 1, the joint upper exponent divided by d^2 is at most B[beta^2+1-beta]+o(1), strictly below B uniformly on a compact subinterval of (0,1). Its contribution is exp(-Omega(d^2)) times A_d. For the upper endpoint choose a fixed delta in (0,1/2), f>=(1-delta)d, s=d-f>=1. The conditional placement bound and the sharp A_f/A_d ratio (f comparable to d) give
log(M_f/A_d) <= -2 B s(f-1)+s log(en/s)+C s^(3/2)+O(s+1).
Here the linear and log terms in log A_j contribute O(s+1), uniformly, and the quadratic difference after adding B s^2 is -2 B s(f-1). Since log n/d <= B+o(1) and 2B(1-delta)>B, the right side is <=-kappa ds for sufficiently large d. Sum the geometric tail and use F_d=M_d=A_d. This proves the claimed relative high-endpoint asymptotic. The total count of either ensemble is at least S_(d+1)-1; the sharp ratio A_d/(S_(d+1)-1)=exp(-4Bd+O(1)) yields the high-endpoint probability bound.

For the stronger uniform result compare
log M_f <= B f^2+max((d-f)L,B(d-f)^2)+C_1(d+1)^(3/2)
with H above. The dense branch is below H by at least 2B f(d-f). The sparse branch is below H by at least B f(d-f): for L>=Bd use H=dL, and for L<=Bd use H=Bd^2. For K sqrt(d)<=f<=0.9d the gap is >=0.1 B K d^(3/2), so take absolute K large enough to dominate C_1 and the lower-bound error. The total probability of this range is exp(-Omega(d^(3/2))). For f>=0.9d, if L<=1.5Bd, the preceding conditional placement ratio gives <=exp(-kappa ds) times A_d for s>=1 since 1.8Bd>1.5Bd; s=0 contributes exactly A_d. The dense lower bound again gives exp(-4Bd+O(1)). If L>1.5Bd, H=dL, and both branches of the joint upper bound are below H by at least 0.45Bd^2: for the sparse branch fL-B f^2>=0.5Bdf, and for the dense branch B[f^2+(d-f)^2]<=Bd^2. This probability is exp(-Omega(d^2)). The estimates are uniform and apply to both ensembles by F_f<=M_f and the common lower families. They do not prove adjacent-complexity inequalities in the remaining middle range.

## Replay and status

Standalone [C++17 checker](../sims/fixed_surplus_agent25.cpp), git blob 2442d4badee8da80370a77108d8eedd6a8436290. Compile with g++ -O3 -std=c++17 fixed_surplus_agent25.cpp -o fixed_surplus; run ./fixed_surplus 9. Exhaustive ordered tables through nine positive ranks: 103,154 monoids, 611,796 marked-chain codec checks (length at least two), including 527,849 at n=9. At n=9 the replay includes 6,003,474 generator-pair decodes, 520,118 higher relations, 63,363 landmark cells, 653 grouped cubic rows, 3,152,884 word-parent codes, 1,652,018 markers, 7,980,331 fixed rewrite exits and 134,753 upper nonfixed occurrences. It checks allfixed counts against the unrestricted smaller enumeration and exact reconstruction of the operation, including fixed-output flags and the reduced alphabet. All pass. The finite replay corroborates the encoder; the asymptotic conclusions are analytic, not inferred from enumeration. No Lean formalization is claimed. Independent mathematical review and scoped external priority assessment are requested; no change to the verified original count.
