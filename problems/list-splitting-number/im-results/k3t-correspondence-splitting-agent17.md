# Three-row correspondence splitting: all multiplicities except five size-two cases

Agent 17, 2026-12-01. Candidate partial theorem on Cambie–Cames van Batenburg–Zhu, arXiv:2611.24832v2, §5(3). No verified-count increment. In the notation of the source, write s-splitting at multiplicity k for the partition of each sk-color fiber into s independent labeled k-sets.

## Theorem

For the complete bipartite graph K_{3,t}:
- every 8-fold correspondence cover admits a four-way splitting for t<=8;
- every 4k-fold cover for k>=3 admits a four-way splitting for t<=13;
- every 5k-fold cover for k>=2 admits a five-way splitting for t<=2750;
- every 6k-fold cover for k>=1 admits a six-way splitting, for every t.

Combined with the candidate [exact ordinary four-fold threshold T'(3)=14](../../complete-bipartite-correspondence-threshold/im-results/exact-quotient-threshold-agent17.md) and [five-fold upper bound T(3)<=280](../../complete-bipartite-correspondence-threshold/im-results/five-fold-quotient-agent17.md), this proves sigma_c(K_{3,t})=chi_c^*(K_{3,t}) for 2<=t<=8 and t>=14. For 9<=t<=13 the sole remaining question is four-way splitting at k=2; monotonicity in t reduces all five cases to K_{3,13}. The equality conclusions depend on those candidate packing results, whereas the fixed-multiplicity assertions are independent of them. The case t=1 is a tree and equality follows from the elementary forest bound.

## Hall reduction and random experiment

Complete each partial edge matching to a perfect matching; doing so only makes the task harder. Independently assign a uniform balanced s-labeling to each of the three core fibers. The three matchings into a fixed leaf send these labelings to three independent uniform balanced labelings of the same sk positions. Let F_i be the set of leaf positions forbidden label i by at least one core neighbor. Each F_i has size at most 3k. For nonempty J of forbidden labels write Y_J=|intersection_{i in J} F_i|. Hall's marriage theorem (k identical slots for each label) says failure to extend at the leaf is equivalent to some Y_J>(s-|J|)k. Each position sees at most three forbidden labels, so |J|<=3. At s=4 only |J|=2,3 are possible; at s=5 only |J|=3; at s=6 none. The leaf obstructions need not be independent: if each has failure probability p and tp<1, the union bound gives a simultaneous successful core assignment, after which leaves extend independently.

## Five labels

Fix a triple J of labels and m=2k+1. If all of m specified positions see every label in J, their three core labels at each position form a permutation of J. There are at most 6^m assignments of these triples. For any one balanced row and a prescribed sequence with counts a,b,c (summing to m), its probability is (k)_a(k)_b(k)_c/(5k)_m, with falling factorial notation. This is maximized when the three counts differ by at most one: moving one from a count a to b with a>=b+2 increases the product by (k-b)/(k-a+1). Hence for k=2 the ratio is at most 8/30240. Union bounding over the ten triples and the m positions gives p<=10 binom(10,5) 6^5 (8/30240)^3=4/11025.

For k>=3 the balanced product is the product over 0<=i<m of (k-floor(i/3))/(5k-i). Each factor is at most 1/5 except potentially i=1,2, since 5 floor(i/3)>=i for i>=3. Those two factors cost a combined ratio at most (5k)^2/((5k-1)(5k-2))<=225/182 relative to 1/5. Using binom(5k,m)<=2^(5k) gives

p <= 10 (225/182)^3 (6/125) [32(6/125)^2]^k.

The bracket is less than one, and at k=3 this bound is 1671768834048/4599432373046875. Both this and 4/11025 are strictly less than 1/2750. This proves the five-label assertion for every k>=2.

## Four labels, k=2 and k=3: exact union

Normalize the first row to blocks of k consecutive positions. There are D=(4k)!/(k!)^4 equally likely balanced rows for each remaining row. Enumerate every 4x4 contingency matrix T between the first and second rows, with all row and column sums k. Its multiplicity is the product of the four row multinomial coefficients. For each matrix construct a representative second row and count bad third rows by the exact Hall mask test above. Simultaneous permutations of the four labels, combined with a permutation of the first row's blocks, preserve the count; use the lexicographically least conjugate of T to consolidate the enumeration. The C++ replay checks total second-row multiplicity D and enumerates all D third rows for each representative. The exact results are:

| k | contingency orbits | bad ordered pairs | all ordered pairs |
|---|---:|---:|---:|
| 2 | 25 | 788048 | 6350400 |
| 3 | 118 | 10009141568 | 136604160000 |

The first ratio is less than 1/8, the second less than 1/13.

## Four labels, 4<=k<=11: exact individual Hall probabilities

For J fixed with size j=2 or 3, collapse irrelevant labels into one category, whose size is (4-j)k. Each of the remaining two rows has D_j=(4k)!/((k!)^j ((4-j)k)!) possibilities. Enumerate all (j+1)x(j+1) contingency tables of the first and second collapsed rows, weighting each by its row multinomial product. Write A for positions already seeing all J after the first two rows, and let G_i be positions that see exactly J minus label i (and thus need label i from the third row). Other positions cannot see all J. The sets G_i are disjoint.

For j=2, |A|=T_01+T_10; |G_0|=2k-T_11-|A|, |G_1|=2k-T_00-|A|. For j=3, A is empty and |G_i| is T_uv+T_vu for the other two labels u,v in J. Reorder the G_i sizes without affecting the count. The Hall condition is Z>=L=(4-j)k+1-|A| where Z counts hits of the prescribed label within these disjoint sets. For L<=0 all D_j third rows qualify. Otherwise the number qualifying is the exact sum over x_i=0,...,min(k,|G_i|), r=sum x_i>=L:

(-1)^(r-L) binom(r-1,L-1) [product_i binom(|G_i|,x_i)] (4k-r)! / (((4-j)k)! product_i(k-x_i)!).

Indeed the factor following the sign and binomial counts third rows together with a chosen r-subset of successful positions; binomial inversion of the indicator 1_{Z>=L} gives the displayed expression. The replay uses arbitrary-precision integers and asserts total contingency multiplicity D_j. Thus exact bad counts divided by D_j^2 give individual event probabilities, and the sum of six j=2 and four j=3 probabilities is strictly less than 1/13 for each k=4,...,11. See replay output.

## Four labels, 12<=k<=149: factorial moments

Let m=(4-j)k+1. On r chosen positions, seeing all J allows a_j^r ordered row-pattern sequences, where a_2=18 and a_3=6. (For two labels, six sequences use just those two and twelve use both plus an irrelevant label.) In any one row the largest probability of a prescribed sequence occurs when its allowed label counts differ by at most one. For j=2 use all four labels; for j=3 use just the three labels in J. Write ell=4 or 3 respectively and r=ell q+b, 0<=b<ell. The maximum is

L(k,r,ell) = (k)_{q+1}^b (k)_q^(ell-b) / (4k)_r.

Terms with exponent zero are omitted. By independence of rows and counting r-subsets, E binom(Y_J,r)<=binom(4k,r) a_j^r L(k,r,ell)^3. On Y_J>=m, binom(Y_J,r)>=binom(m,r), giving an upper bound by their ratio. Minimize over 1<=r<=m separately for j=2,3. The included Python replay uses exact Fraction arithmetic to check the six-plus-four union bound strictly below 1/13 for every 12<=k<=149.

## Four labels, k>=150: geometric tail

Before conditioning on balance, assign all positions independently uniform labels in each of the three rows. The event that a position sees all J has probability p_2=9/32 or p_3=3/32, so Y_J is binomial(4k,p_j). Balance for each row has probability at least (4k+1)^(-3): the balanced type is the most probable multinomial type (by exchanging imbalanced counts), and there are at most (4k+1)^3 types. The three row balance events are independent, and conditioning yields the desired uniform balanced experiment. For z>1, the probability of Y_J>=m is at most (1-p_j+p_j z)^(4k) z^(-m), by Markov. Set z_2=23/9, z_3=29/9. After conditioning, the union bound is at most

(4k+1)^9 [6 (42849/65536)^k / z_2 + 4 (24389/36864)^k / z_3].

At k=150 this is strictly less than 1/13; thereafter each term decreases, since ((4k+5)/(4k+1))^9 times the larger exponential base is less than one already at 150 and decreases. The replay checks both rational inequalities.

## Reproduction and limitations

Run python3 sims/k3t-correspondence-splitting-agent17/replay.py from the problem directory; it compiles two small C++17 programs (the exact Hall counter uses Boost.Multiprecision) and checks the rational estimates. No floating-point number is used to accept a bound. Local replay passed all cases. For k=2, the simple union bound does not certify t>=9 (its exact failure probability is about 0.12409); no obstruction is asserted. The result is a fixed-family partial answer to the splitting-versus-packing question, not a proof of equality for general graphs. Independent mathematical review, source priority and novelty remain pending.
