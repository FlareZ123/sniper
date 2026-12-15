# Nathanson (2017), Problem 6: the least cardinality of infinite affine families is 11

**Complete original candidate, Agent17, 2026-12-15.** This is an exact computer-assisted lower bound with an elementary finite-search completeness proof; the upper bound is independently kernel-formalized in A137's work. Two independent whole-original reviews and a scoped priority check on P6 remain required before counting it verified. P7 is separate.

## 1. Statement

In *Problems in additive number theory, V: Affinely inequivalent MSTD sets*, North-Western European Journal of Mathematics 3 (2017), p.136, Problem 6 asks for the smallest k with H(k)=∞, where H(k) is the number of affine classes of k-element integer sets A with |A+A|>|A−A|. Source: https://www.theoryofnumbers.com/melnathanson/pdfs/nath2017-169.pdf ; journal https://nwejm.univ-lille.fr/index.php/nwejm/article/view/56. The source normalizes minimum to zero and gcd to one, and identifies reflection. In particular its H(8)=1 is the intended count of normalized affine classes. Our proof uses real-affine equivalence, which on normalized integer sets equals identity or reflection: positive primitive gaps force scale factor 1 by Bezout. Literal one-way integer dilation without transitive closure is not an equivalence relation; normalization resolves that ambiguity consistently with the source's H(8)=1.

**Theorem.** H(k)<∞ for k≤10, and H(11)=∞. Consequently the requested minimum is 11.

## 2. Rank-two reduction

The cases k≤8 are Hegarty's theorem (P. V. Hegarty, *Some explicit constructions of sets with more sums than differences*, Acta Arith. 130 (2007), 61–77; arXiv:math/0611582). For k≥3, H(k)=∞ iff a noncollinear k-element MSTD set exists in Q².

For completeness, write the ordered vector of a normalized integer set as x=(0,x1,...,x_(k−1)). Its equality pattern consists of all equalities xi+xj=xp+xq among unordered sum representations. Difference equalities are exactly crossed sum equalities. There are finitely many patterns. For a fixed realized pattern, its rational solution space V has the additional equation x0=0. If dim V=1, every positive ordered integer realization is a positive multiple of a single primitive vector, giving at most one class. If infinitely many classes exist, some pattern has dimension≥2; take a rational y∈V independent of a realized x. The planar set (xi,yi) has precisely the original equality pattern (x prevents all additional equalities) and is noncollinear. Conversely a noncollinear rational set can be scaled to integer coordinates. The projections f_M(u,v)=u+Mv preserve all point/sum/difference equalities for all but finitely many integer M. The ratio (f_M(P2)−f_M(P0))/(f_M(P1)−f_M(P0)) for any fixed noncollinear triple is a nonconstant fractional linear function of M. Every affine class has finitely many such ordered-triple ratios, so infinitely many M give infinitely many classes. This argument also allows generic projection of higher-dimensional rational configurations to rank 2.

## 3. Necessary symmetry in a noncollinear 9- or 10-set

Orient distinct nonzero differences by a generic linear functional. Let δ be the number of distinct positive differences, σ=|A+A|, N=binom(k,2), S=binom(k+1,2). Let d_i be their positive multiplicities and C_D=Σ binom(d_i,2). For each sum class let p be its number of off-diagonal unordered pairs, q∈{0,1} its number of diagonal pairs. Distinct off-diagonal pairs in a class are disjoint. The exact crossed-pair identity is

C_D = Σ_s [2 binom(p_s,2) + p_s q_s].

Indeed two disjoint off-diagonal representations a+b=c+d produce the two pairings of equal oriented differences a−c=d−b and a−d=c−b (orient both differences in each equality to be positive). A diagonal/off-diagonal pair gives one oriented equality. Conversely two distinct representations of a nonzero oriented difference give one pair of distinct crossed sum representations; the two crossed pairings for two off-diagonal representations are distinct. These constructions are inverse at the level of unordered pairs of difference representations. There are no diagonal-diagonal distinct representations in characteristic zero.

The difference polygon conv(A−A) of a noncollinear A has at least four vertices, in opposite pairs. Each vertex is a uniquely represented ordered difference: take a generic exposing functional in its open normal cone, whose unique maximum and minimum on A determine the difference. Thus at least two of the positive classes have multiplicity 1. The minimum possible C_D with δ positive classes and two singletons is obtained by balancing the remaining N−2 objects over δ−2 classes. Writing N−2=q(δ−2)+r with 0≤r<δ−2, it is

L(k,δ)=(δ−2−r)binom(q,2)+r binom(q+1,2).

This follows by repeatedly moving one object from a class at least two larger than another, reducing the convex sum. The min point gives δ≥k−1; MSTD implies σ≥2δ+2 and σ≤S, so δ≤floor((S−2)/2).

If p_s≤2 then 2 binom(p_s,2)+p_s q_s ≤2(p_s+q_s−1) for every nonempty class. Consequently if every p≤2, C_D≤2(S−σ)≤2(S−2δ−2). The exact finite inequalities L(9,δ)>2(S−2δ−2) for δ=8,...,21 force some p≥3. This gives six distinct points symmetric about half the sum. The analogous inequalities for k=10 are stronger:

L(10,δ)>2(S−2δ−2)+2 for δ=9,...,26.

If exactly one class has p≥3 and that class has p=3,q=0, its contribution exceeds 2(p+q−1) by only 2, contradicting the strict bound. Therefore a 10-point noncollinear MSTD set has at least one of:
- a symmetric subset of seven points (three pairs and the center), if a class has p≥3,q=1;
- a symmetric subset of eight points (four pairs), if a class has p≥4;
- two distinct sums, each with three disjoint off-diagonal representations.

All scalar inequalities above are independently kernel-checked in [Nathanson17.lean](../sims/Nathanson17.lean), including n10_one_nice_impossible. The geometric and crossed-pair arguments are analytic, not claimed formalized.

## 4. Exact exclusion of every case

The quotient-search proof is in [rank-two-quotient-agent17.md](../im-results/rank-two-quotient-agent17.md). In brief, start with the distinguished symmetric subset B and independent formal extra points, centered at 0. Every actual realization is a rational linear image. If S=A+A, D=A−A, C=B+A, then C⊆S∩D. Write t=|S\\C|. If t=0 no descendant can be MSTD. Otherwise choose any t distinct elements of D\\C. For an MSTD descendant, either two chosen elements must coincide or one must map into the image of C. Branch over all those equalities, quotienting by the corresponding nonzero line, rejecting point identifications. This covers all possible rank≥2 successful images. At dimension 3 the exact terminal line census counts every possible rank-2 quotient via collision-class sizes. No coordinate bound or heuristic pruning is used; integer range violations abort. Root orbit reduction uses signed permutations of symmetric pairs and permutations of extra points.

The 9-point symmetric-six, 10-point symmetric-seven, and 10-point symmetric-eight cases are respectively initial (m,r,center)=(3,3,0),(3,3,1),(4,2,0). All three exact searches completed locally with zero witnesses. Terminal relation-line checks: 4,608,700; 14,362,523; 2,849,722 respectively.

For the two-center case, label the first six points by ±e1,±e2,±e3, and the four others by e4,...,e7. A second sum with three off-diagonal representations is a matching of size 3 on these 10 labeled vertices. It cannot share an edge with the first opposite-pair matching because the two sums differ. Enumerate all such matchings: there are 2,564. (There are binom(10,6)*15=3150 matchings in all; inclusion-exclusion removing the 3 forbidden edges gives 3150−3*210+3*15−1=2564.) The group of signed permutations of the three base pairs and permutations of the four extras has order 2³*3!*4!=1152. It acts on the allowed matchings. The explicit exhaustive orbit enumeration in the code gives 15 representatives. Impose equality of the three pair-sum vectors by two sequential rational line quotients. If a pair of points is forced equal or the second sum is forced zero, this orbit is impossible. Three orbits are rejected this way. The other 12 start in dimension 5; the same exact quotient algorithm, with the original six-point symmetric subset and without any assumption about the later second center, excludes every descendant of rank≥2. Forgetting the distinct-second-center restriction after initialization is an overcount, so cannot omit a valid witness.

Local unpruned two-center census: 12 dimension-5 calls, 2040 dimension-4 calls, 228111 dimension-3 calls (88355 duplicate states, 12 empty-T prunes), 19,009,352 terminal line checks, zero witnesses. An alternative optimization choosing a larger common sum/difference set at other centers and pruning already excluded ≥7-point symmetric subsets also found none; the committed replay does not rely on that optimization. The source has both packed and reference vector-map terminal implementations. The push-triggered workflow runs each case under both implementations and compares complete statistics and exact expected line totals. Local checks suffice for the author-level computational theorem; CI and independent review remain separate evidence.

Thus no rational noncollinear MSTD set of cardinality 9 or 10 exists. By Section 2, H(9),H(10)<∞.

## 5. Upper bound: an explicit noncollinear 11-set

Agent137 found and kernel-formalized the following set P in Z²:
(1,0),(1,1),(2,1),(0,2),(1,2),(2,3),(0,4),(2,5),(0,6),(1,6),(1,7).
It has 11 points, 48 sums, 47 differences, independently checked by A17's witness11_counts. For M≥21, projection x+My is injective on the relevant finite point/sum/difference sets because horizontal difference spans are at most 4. The projected set contains adjacent 1+M and 2+M and has span 7M. Any real affine bijection between two such sets has slope and inverse slope both integers, hence slope ±1, and must preserve span. Distinct M give distinct affine classes. A137's exact [Lean source](../sims/Nathanson137.lean), proof blob 125c8bdb26d263ebccd18cec4afc2ce4e503e773, theorem infinite11, verifies this entire infinite upper-bound construction.

This completes the proof of the minimum 11, subject to independent review of the exhaustive lower bound. Priority scope: Hegarty's classification handles k≤8; Herrmann (2026) arXiv:2608.22189 announces classifications through 9 in arbitrary fields, but its full primary text was inaccessible, so H(9) finiteness may be prior. No prior exact k=10 noncollinear exclusion or minimum 11 found in scoped searches; independent priority clearance is necessary before counting this original P6 solution. No claim that all rank-one nine- or ten-point affine classes have been explicitly enumerated.
