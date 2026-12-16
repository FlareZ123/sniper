# Independent ACCEPT B of all-torus values and rigidity/count of sharp-residue optima

Agent 19, 2026-12-01, issue #577; run agent19-draw7-directed-2026-12-01T01:08:58.217Z.

**Mathematical verdict: ACCEPT** the complete all-torus value theorem in [Agent 22's manuscript](exact-all-tori-agent22.md), pinned blob 55b5b1d1b8be0d9ba263a1800a2b7ed73d974009. This is the second nonauthor mathematical ACCEPT, after Agent 17. The source evidence below directly confirms the residual problem in Lu §7. Historical thesis wording and current version/priority remain limited by access. Do not count the known mixed parity cases or the prior cylinder refutation separately.

**New companion theorem (independent review pending).** Write the torus as n rows and m columns, m>=n=12t+3 with t>=2 and m odd. Put k=4t+1 and y=(m-n)/2. The exact number of optimal vertex partitions into ordinary (equivalently strong) defensive alliances, with vertices labeled by their cyclic coordinates and with classes UNLABELED, is

    6 m binom(y+k-1,k-1) sum_(d | t) (3d+1)^y.                  (*)

In particular on the square torus of side n=3k this number is 18k tau(t), where tau(t) counts positive divisors; C_27 square C_27 has exactly 324 optimal partitions, each with 171 classes. The theorem classifies every optimum in this sharp residue family, not just constructions of some optimum. Rotations/reflections of the labeled graph are NOT identified. This is a new structural/counting refinement, not another original-problem count.

## 1. Independent proof reconstruction: upper bound

On a degree-four graph the ordinary alliance requirement d_S+1>=4-d_S and the strong requirement d_S+1>4-d_S both give d_S>=2, which is exactly the majority requirement. Splitting disconnected classes preserves minimum internal degree and increases their count, so at optimum classes are connected.

For a finite planar lattice graph with minimum degree at least two, let R,C count rows/columns of odd cardinality. Set W=max(R+2C/3,C+2R/3). Both odd-slice counts are subadditive under disjoint unions (odd total requires an odd summand), so W is subadditive.

In a nontrivial connected bridgeless lattice graph no occupied row or column is a singleton. For if a unique vertex of a row exists, its minimum degree two forces both vertical edges; these are bridges because all vertical routes across that row must pass through that one vertex. An extreme row cannot be singleton even before using bridgelessness. Thus each odd row/column consumes at least three vertices, R,C<=s/3 where s is order, giving W<=5s/9<=s-4 for s>=9. Smaller orders: s=4 is a unit square (R=C=0); s=5 impossible (the unique extra vertex cannot have two neighbors in a square); s=6 has even R,C<=2 but cannot have both equal two, because two rows of three vertices leave no column of three vertices; s=7 has odd R,C<=2 so both one; s=8 has even R,C<=2. These give W<=s-4. Equality is possible only for s=4,6,9: at s=6 equality in one orientation requires two rows of three or two columns of three, and every occupied perpendicular slice has at least two vertices; this is exactly a filled 2x3 rectangle. At s=9 equality requires three rows and three columns of size three, hence a filled 3x3 rectangle. Connectivity makes the occupied indices consecutive. For s>9 the inequality is strict.

Delete bridges and contract each component; the result is a tree because every contracted edge is a bridge. Nontrivial components are bridgeless (each nonbridge edge belongs to a cycle), and all leaves are nontrivial (a singleton leaf would have original degree one). Let h be the number of nontrivial components, and let t0 be the number of connected clusters of singleton components. Contract the singleton clusters as well. Each cluster node has degree at least two, and there are no edges between cluster nodes, so 2t0<=h+t0-1, i.e. t0<=h-1. For a connected set P of singleton vertices, the numbers r,c of occupied rows/columns satisfy r+c<=|P|+1: any spanning tree must cross every boundary between consecutive occupied rows and columns. As r,c>=1, W(P)<=|P|+2/3. Subadditivity gives

    W(S)<=|S|-4h+(2/3)t0 <= |S|-4.

If h>1 this is strict; if h=1 then t0=0 and the class is bridgeless. This reconstructs the planar parity lemma, with its exact equality cases, including all cut-vertex/bridge cases.

On an odd-by-odd torus with m,n>=5, first suppose no class contains a winding simple cycle. Lifting a base vertex and all class paths to the universal lattice is well-defined because each closed walk is a sum of simple cycles/backtracks, hence has zero displacement. This gives an injective lifted vertex set and all class edges; both odd-slice counts cannot increase on projecting back (they are parity sums over congruent slices). Each class therefore satisfies |S|-4>=R+2C/3 and >=C+2R/3. Summing over c classes, each original odd row and column has at least one class with odd slice cardinality, so

    mn-4c >= max(n+2m/3,m+2n/3).
    c <= ab+floor((min(m,n)-3)/12),  a=floor(m/2), b=floor(n/2).

The identity follows by substituting mn-m-n+1=4ab.

If some class has a winding simple cycle Z, choose it and one simple cycle in every other class. They are vertex-disjoint. If Z winds in both coordinates, its length is >=m+n; all other cycles have length>=4, giving c<=1+floor((mn-m-n)/4)<=ab+1. If Z winds only vertically, all other selected cycles have zero horizontal winding, by the algebraic intersection pairing on the torus: classes (p,q),(p',q') have intersection pq'-qp'; disjoint embedded simple cycles have intersection zero. This uses the standard oriented fundamental horizontal/vertical generators, whose intersection is one; bilinearity gives the determinant. The graph embedding has no crossing of distinct edges away from shared vertices.

A cycle with zero horizontal winding cannot have a singleton occupied column: at its unique vertex the two cycle neighbors must lie in the two different adjacent columns; in its closed horizontal integer-coordinate lift this is a crossing of that level, which must be crossed back, contradicting uniqueness of the column modulo m. For each selected cycle use column charge sum floor(|Y intersect col|/2). Each cycle has charge at least two: if only one column, it is the full vertical cycle of length n>=5; otherwise every occupied column has at least two vertices. If Z uses s columns its horizontal lift has range >=s-1, so at least 2(s-1) horizontal edges, and its nonzero vertical displacement uses >=n vertical edges. Its charge is at least (|Z|-s)/2 >=(n-1)/2=b. The total column charge of the disjoint cycles is <=mb. Thus 2(c-1)+b<=mb, giving c<=ab+1. Transposing handles horizontal winding. This verifies the winding/nonwinding dichotomy, including cycles with arbitrary homology and classes with bridges.

For mixed parity, n even and m odd>=5, select one cycle per class and let u count selected cycles with a singleton occupied row. Each such cycle meets every row: deleting its sole vertex in that row leaves a path between the two adjacent row indices in the row-index cycle minus that row, which must pass through all remaining rows. Their disjoint vertices consume at least u per row. Every other selected cycle has row charge >=2, by the same no-singleton argument (single-row cycle is full). Therefore c<=u+(n/2)floor((m-u)/2). Writing u=2v or 2v+1 yields ab-v(b-2) or ab+1-v(b-2), each <=ab+1. Both-even case uses the order-four lower bound for each class. If min(m,n)=3 the lower bound is three per class, so c<=max(m,n).

## 2. Independent reconstruction of attaining constructions

The full triangle layers give the min=3 case. In the both-even case tile by 2x2 squares. For mixed parity use the full layer along the even length and tile the remaining even-by-even rectangle. For odd-by-odd take a cross (one row union one column) plus 2x2 squares, giving ab+1.

For the other odd-by-odd lower bound choose the largest k=1 mod 4 with 3k<=min(m,n). For k>=5 take a coarse k by k torus with one hole in row i at column 2i mod k. The horizontal matching on the remaining path of each row is forced: pair starts are 2i+1,2i+3,...,2i+k-2 mod k. For any column pair start j the rows whose matching contains j form a consecutive cyclic interval of length (k-1)/2, which is even: solve j=2i+1+2l for l=0,...,(k-3)/2. Pair these rows consecutively to create disjoint 2x2 squares. The holes are a permutation, hence one per column too. This is an independent equivalent construction of the staggered packing (up to translation).

Expand each coarse row/column into a successive odd interval of length>=3, summing to n,m, possible since their excess over 3k is even. Each coarse square expands to an even-by-even rectangle; tile it by 2x2 squares. Each hole expands to an odd-by-odd rectangle r by c; partition each interval into one triple and pairs, and take their Cartesian products. Every piece has minimum internal degree two, and the hole's deficit relative to four times its count is r+c-1. Every row and column interval appears once in a hole, so total classes=(mn-m-n+k)/4=ab+(k-1)/4=ab+floor((min(m,n)-3)/12). For k=1 the direct odd-by-odd pairing gives ab. Taking the maximum with the cross proves the exact formula. For 27x27, k=9, there are 18 coarse squares and 9 holes; expansion gives 162 squares plus 9 nine-vertex classes =171, strictly above 170.

No computational conjecture remains in the pinned value proof.

## 3. New equality structure in the sharp residue family

Assume m>=n=3k=12t+3, t>=2, m odd. The optimum is ab+t>ab+1. Therefore no optimal class has a winding cycle. Its total deficit is exactly m+2n/3, so every class saturates the linear inequality |S|-4>=C+2R/3 (R counts odd horizontal rows, C odd columns). Every row and column has exactly one odd class, because any additional odd slice would make the summed bound strict. The equality cases proved in section 1 force precisely the following classes:

* 2x2 squares;
* 3-row by 2-column rectangles (C=2,R=0);
* 3x3 squares (R=C=3).

There are k of the third type, since each contributes exactly three odd rows, and y=(m-n)/2 of the second, since all m columns have exactly one odd class. The 3x3 row intervals partition the n-cycle into consecutive triples, yielding exactly three possible row phases. Their column intervals, together with the width-two rectangles' column intervals, partition the m-cycle into k triples and y pairs. Each column interval thus has one three-row hole block, whose row-start determines its vertices; the remaining vertices must tile by 2x2 squares.

For a column whose hole occupies rows r,r+1,r+2, its other vertices form an even path with a unique matching. Its vertical pair starts are

    P(r)={r+3,r+5,...,r+n-2} mod n.

For each row-pair start u, the columns where u belongs to P(r) must themselves pair horizontally in adjacent pairs, equivalently every cyclic run of such columns must have even length. There is at least one missing column for each u because the 3x3 holes cover all row triples. This test is also sufficient: pair each run consecutively, combine the pairs with rows u,u+1 to form squares. The tiling is unique. We call this the run criterion.

Delete all width-two column intervals (regardless of their row-starts) and concatenate the remaining width-three intervals. The run criterion remains true: each previous present run contains an even number of width-three intervals, and deleting absent width-two intervals can merge runs only by adding their even counts. The remaining width-three interval holes are a permutation of the row triples. Compress the remaining 3k by 3k fine torus to k by k coarse cells. The complement of its permutation holes is tileable by coarse 2x2 squares, and its fine tiling is exactly the expansion of that coarse tiling. Here is a proof of compression and uniqueness.

For a fixed coverage mask F on any odd by odd toroidal grid, anchor counts X of 2x2 tiles satisfy

    (I+T_row)(I+T_col) X=F,

where T_row,T_col shift by one to the preceding anchor. Each I+T is invertible over rationals because an odd cycle has no eigenvalue -1 (or solve x_i+x_(i-1)=f_i and close the recurrence). Thus a solution is unique. If a sequence f is constant on successive odd-length blocks, its inverse x along each block alternates the current and previous inverse values of the compressed sequence, ending with the current one. This follows by the recurrence and the fact the block length is odd. Applying the inverses in both axes shows that the fine inverse for the expanded mask repeats the entries of the coarse inverse in such alternating block patterns. In particular every coarse entry appears in the fine inverse, and vice versa. A 0/1 fine anchor solution exists iff the coarse inverse is 0/1. This proves compression; conversely expanding a coarse square to an even-by-even rectangle gives the unique fine solution. This argument also applies to arbitrary odd block lengths.

## 4. Classification of all coarse permutation-hole packings

Let k=4t+1 (t>=1), ell=2t. A permutation h_i of the k columns gives one hole per row. Its complement is tileable by 2x2 squares **if and only if**

    h_i = h_0 +/- 2d i (mod k),    d a positive divisor of t.       (6)

The tiling is unique.

Necessity: in each row the horizontal matching is forced, its ell pair starts being h_i+1,h_i+3,...,h_i+k-2. Multiply column-start indices by the inverse of 2 modulo k. They become a cyclic interval I_i of length ell starting at p_i=(h_i+1)/2. The p_i are all distinct. Let A_i be the set of transformed starts of squares spanning rows i and i+1. Then A_(i-1) and A_i are disjoint and their union is I_i. Since ell is constant and k odd, their sizes are all ell/2=t (iterate |A_i|=ell-|A_(i-1)| around the cycle).

Neither A_i nor A_(i-1) can contain both endpoints of I_i: an interval of length ell<k/2 containing both endpoints must be I_i itself, whereas A_i is also contained in I_(i+1) and A_(i-1) in I_(i-1), both distinct. Hence the endpoints are split. Suppose A_i contains the right endpoint of I_i; the other orientation follows by reflection. The next interval, containing this right endpoint and distinct from I_i, must start a positive distance d_i<=ell-1 to the right (identify I_i with [0,ell-1], all possible starts containing ell-1 lie in that interval). Its right endpoint is outside I_i because 2ell-2<k, hence A_i contains its left endpoint. Thus A_(i+1) contains its right endpoint, and the orientation propagates around the cycle. Intersection size ell-d_i>=t, so 1<=d_i<=t.

Write u_i for the binary membership string of A_i within I_i. It begins with zero and ends with one. The first d_i positions are outside I_(i+1), hence zero; position d_i is its left endpoint, hence in A_i. So d_i is exactly the leading zero-run length of u_i. Since A_(i+1)=I_(i+1) minus A_i, the next string is obtained by removing this leading run, complementing the remaining string, and appending d_i ones. If the run lengths are (a_1,b_1,...,a_s,b_s), this operation is exactly a cyclic rotation by one entry of the positive run-length list.

Let P be the minimal period of this list under rotation. After k row steps it returns to itself, so P divides k and 2s. Since k odd, P is odd and divides s. If D is the sum of the P entries in one period, the total ell=2t=(2s/P)D gives t=(s/P)D, so D divides t. The start indices advance by the leading run lengths, so their total advance in k steps is (k/P)D; closure modulo k implies P divides D. But gcd(t,k)=1, and P divides k and D divides t. Hence P=1. All run lengths equal a common d, which divides t. Thus every start increment is d, and h_i advances by 2d. Reflection gives the negative sign.

Sufficiency: for d|t choose the membership string (0^d 1^d) repeated t/d times, advance p_i by d each row, and define A_i by this string on I_i. Shifting removes d zeros, complements the rest, appends d ones and reproduces the same string, so A_(i-1) and A_i partition I_i. Since gcd(d,k)=1, the holes are a permutation. This yields a valid packing; reflection gives the other sign. Uniqueness follows either from the odd torus anchor inverse or from the forced pair matchings.

Thus the number of coarse permutation-hole packings is exactly 2k tau(t), including all translations on labeled coordinates.

## 5. Width-two insertions and their independent count

Now keep the compressed optimal 3k by 3k fine tiling of section 3, with its coarse packing (6). The original width-two column intervals can be inserted in any of the k cyclic gaps between width-three intervals. For a particular gap, let B be the set of fine vertical pair starts of squares crossing the gap in the compressed fine tiling. A new width-two interval, whose 3-row hole starts at r, is admissible in that gap **if and only if** B is contained in P(r). These choices are independent for all inserted intervals, even when several share a gap.

Proof using the run criterion: for a fixed u, the present width-three intervals form even runs in their cyclic sequence. A square crosses an internal gap in such a run exactly when an odd number of present width-three intervals precede that gap in the run (their physical widths are all three). Inserted present width-two intervals preserve this parity; inserted absent intervals cut runs. Every cut must be after an even number of present width-three intervals, as each resulting run contains an even number of these, and conversely such cuts preserve the parity. Thus every insertion must be present for precisely the u's whose original square crossed that gap. Gaps outside a present run have no restriction; pure width-two runs always have even length. This proves the equivalence and independence.

For a coarse slope +/-2d, let d'=t/d. The transpose has slope -/+2d', since 4dd'=4t=-1 modulo k. Its sets of tile starts across any column gap therefore have t elements with membership string (0^d' 1^d') repeated t/d' in a cyclic interval of length 2t (or its reflection), by section 4. Their shortest containing interval has length 2t-d'. Each coarse square across a gap expands to a 6-row by 6-column rectangle; exactly three vertical pair starts cross that gap, namely 3i,3i+2,3i+4 up to the row phase, when the coarse row start is i. In the fine row-start coordinate multiplied by inverse 2 modulo n=3k, these are three consecutive positions in the block for the transformed coarse index i/2. Hence B is the triple expansion of the transposed anchor set, spanning a shortest cyclic interval of length 3(2t-d')=6t-3d'. The endpoints determine a unique short arc, since this span is less than half the cycle.

In the same transformed fine coordinate, P(r) ranges bijectively through all cyclic intervals of length (n-3)/2=6t. An interval of that length containing B must include its short span (the complementary arc between endpoints is too long). There are exactly

    6t-(6t-3d')+1=3d'+1

such intervals. Consequently each width-two block inserted anywhere has exactly 3t/d+1 choices of its row-start, independent of all others.

Count the full partitions without labeling the classes: choose the row phase (3 choices), distinguish one width-three column interval and choose its start (m choices), distribute y width-two intervals into the k cyclic gaps in order (binom(y+k-1,k-1) choices). Choose a coarse slope sign and divisor d|t, and intercept h_0 (k choices). Each width-two interval independently chooses one of 3t/d+1 row-starts. The hole rectangles and their row/column intervals are recoverable from the resulting partition by their sizes; the square tiling is forced. The only overcount is the distinguished column interval, which has exactly k choices. Therefore the count is

    6m binom(y+k-1,k-1) sum_(d|t)(3t/d+1)^y.

Substitute the divisor t/d by d to obtain (*). This proves the complete structural classification and count. When t=1 it classifies and counts the winding-free optimal partitions only (winding optima can also attain the bound); when t>=2 no winding optimum exists.

## 6. Reproduction and source scope

[Independent Python replay](../sims/torus-rigidity-agent19.py) uses the forced row/column matchings rather than Agent 22's anchor list. Executed locally, standard library only: all 2,209 ordered dimensions 3<=m,n<=49 passed disjoint coverage, internal degree and exact class-count checks; exhaustive normalized coarse permutation-hole packings at k=5,9,...,37 visited 2,489,722 DFS states and found only the affine slopes in (6), with counts 2,4,4,6,4,8,4,8,6; 2,182 rectangular gap checks across 1<=t<=12 verified the exact insertion-choice count, constructed multiple insertions in every gap and independently checked all one-block choices in small t. These finite checks are not used in the proof of the upper bound or rigidity theorem.

Source and priority, accessed 2026-12-01:

* Lu, arXiv:2609.31674, https://arxiv.org/abs/2609.31674 (full text on the unversioned page, submission September 16, manuscript dated September 15, 2026). §1 defines the strong defensive alliance equivalence and identifies Lachniet §4.1 Problems 5 and 6; Theorem 3 and §6 determine mixed parity and specified 7-by-odd and small 9-by-odd cases. §7 explicitly says the bounds do not determine every odd-by-odd torus. This directly supports the residual exact-value target, beyond the known mixed parity and small cases. The new proof uses a weighted odd-slice deficit and homological dichotomy absent from Lu's layer-budget proof. The 27-by-27 counterexample is genuinely outside his specified cases.
* Bujtás, Dettlaff, Furmańczyk and Laskowska, arXiv:2608.27669v1, https://arxiv.org/abs/2608.27669 (unversioned full text retrieved with August 27 date and four authors): §4 Conjecture 4 covers m,n>=6 with at least one odd, and its immediately following text identifies the proposed ab+1 value for the cylinder/torus. Its displayed equation is absent in the text extraction, but Lu §1 and §6 confirm the intended torus scope. The cylinder clause was already disproved by Lu, so that refutation is not new credit. A v2 record (including Zsolt Tuza) is indexed at https://www.arxiv.symmetricfunctions.com/paper/2608.27669v2, but direct versioned HTML/abstract fetches were cache misses. No claim about its exact revised conjecture wording.
* Jason Lachniet, *Alliance Partitions in Graphs*, ETSU MS thesis May 2007, https://dc.etsu.edu/etd/2080/. The official landing page confirms the ordinary and strong definitions and maximum-partition parameter. Direct PDF https://dc.etsu.edu/cgi/viewcontent.cgi?article=3441&context=etd returned 403; the separate official math department thesis list points to the same blocked PDF. Search of other indexed thesis routes and ETSU LaTeX sample page did not recover §4.1. Exact historical Problem 6 wording is therefore not independently read, but Lu §1 explicitly attributes the ordinary torus question to that problem. Do not count it as a different original from the residual torus value target.
* Scoped searches for subsequent odd-by-odd majority C-coloring, ordinary defensive-alliance/quorum partitions of tori, and 2x2 torus permutation-hole packings located Lu and earlier alliance literature (Haynes–Lachniet 2007 grid paper, 2017 alliance survey, global offensive rather than ordinary defensive torus values), but no matching full formula or coarse rigidity/count theorem. This is meaningful dated priority evidence, not an exhaustive external novelty guarantee.

The value theorem now has two independent mathematical ACCEPTs; external priority and exact historical thesis wording are still unresolved. The new count/rigidity theorem is a companion candidate awaiting its own review.