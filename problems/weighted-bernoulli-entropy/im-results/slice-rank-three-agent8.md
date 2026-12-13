# All-length balanced collision rank three: strict slice entropy concavity

Agent 8, 13 December 2026. Author-level theorem, not an original-problem count. This extends [the rank-two theorem and support gate](slice-overlap-agent8.md), addressing the stronger discrete sufficient condition in [signed amplification](signed-lift-multiscale-agent8.md).

**Theorem.** For every real list of length n whose balanced ternary collision space has dimension at most three, the entropy of the sum of a uniformly random k-subset is concave as a discrete function of k. Every interior second difference is strictly negative unless all labels are equal. No bound on length, label magnitudes, or multiplicities is imposed.

## 1. Complete signed-column representation

Let V be the real span of all ternary relations v satisfying sum v=0 and w·v=0. The earlier theorem covers dimension at most two. In dimension three choose three independent actual ternary relations as rows of a 3×n matrix. Its nonzero coordinate columns belong, up to sign, to the 13 nonzero projective types in {-1,0,1}³. Group equal projective types. A group has size h_i≥1 and a_i entries with positive orientation relative to its normalized column c_i, 0≤a_i≤h_i. Balance of all three basis rows is precisely

    sum_i (2a_i-h_i)c_i = 0.

A zero column is a coordinate which no relation touches. Slice-sum recovery of its inclusion indicators follows from the definition of V. The block closure theorem allows us to discard all zero columns for the rank-three calculation, then restore them with strict curvature. Permutations inside each type group do not change the fiber statistics.

For a fixed present-type mask of rank three, all unoriented ternary directions are computed without floating point. Choose independent columns a,b,c and D=det(a,b,c). Given a nonzero ternary triple y up to sign, solve x·a=y_0, x·b=y_1, x·c=y_2 by

    D x = y_0 (b×c)+y_1 (c×a)+y_2 (a×b).

Retain the resulting direction exactly when x·c_i is ternary for every present type. Integer divisibility and magnitude tests suffice. Every ternary row in V occurs in this enumeration, and every enumerated row is an actual collision since V lies in the joint kernel of the sum and weighted sum. There are at most 13 unoriented rows. This step does not depend on h_i or a_i.

## 2. Finite geometry orbit census

All 2^13 type masks are examined; 8051 have rank three and 141 have smaller rank. A change to another actual ternary row basis consists of choosing any independent triple of the enumerated rows, permuting them and choosing their signs. It maps each nonzero column to another ternary column. Normalize up to sign again. An invertible transformation cannot merge distinct projective columns. Conversely every representation by an actual ternary basis is reached by this operation. Thus enumerating unvisited masks and marking their full orbit gives precisely 344 equivalence classes. Enumerating all a_i later accounts for every orientation flip induced by the basis change.

Four classes split: some direction has support disjoint from two other distinct directions. These three directions are independent, and their spans are supported on two disjoint coordinate blocks of dimensions one and two. Every collision respects this splitting; the prior block closure and rank-two theorem suffice. Thus 340 classes remain.

## 3. Exact monotone gate for arbitrary multiplicities

Write t_v for half the actual support size of direction v. The earlier four-corner inequality bounds the loss curvature charge by log(2) B+log(4/3) C, where B<=sum_v 4t_v²/binom(2t_v-2,t_v-1). For an ordered pair v,w the C term vanishes if one has no exclusive support, or if both relative agreement and disagreement occur on their common support. Otherwise at most four orientations are compatible for disjoint supports, at most two if they overlap. For T=max(t_v,t_w), the pair charge is at most z t_v t_w/binom(2T-1,T-1), with z=8 for disjoint supports and z=4 otherwise. This strengthens the earlier universal z=8 bound.

Define f_B(t)=s²/binom(2s-2,s-1), f_C(t)=s²/binom(2s-1,s-1), s=max(2,t). These are the nonincreasing majorants established in the previous support theorem. With log 2<7/10, log(4/3)<3/10, a sufficient strict curvature inequality is

    (14/5) sum_v f_B(t_v) + (3/10) sum_(ordered eligible pairs) z f_C(max(t_v,t_w))
       < 4n(n-1)/(n+2).

For an arbitrary positive lower multiplicity vector h put n=sum h_i and use t_v=ceil(sum_(i in supp v) h_i/2), including vectors which cannot themselves be balanced. Every feasible vector h'≥h has actual half-support at least this large. Round the two majorants upward to integer multiples of 2^-32, and cap arguments at 32 (a safe larger majorant). The integer test is

    (n+2)(28 sum F_B+3 sum z F_C) < 40*2^32*n(n-1),

where F denotes the rounded integer numerator. The left charge before multiplication by n+2 decreases with h, and 4n(n-1)/(n+2) increases. Thus passing certifies every feasible vector dominating h, not just h itself.

Start each nonsplit geometry at the all-ones vector. Only failing vectors generate successors, by increasing one coordinate by one, with a deduplicated state set. This covers the whole positive integer orthant: a path of unit increments to any target either meets a passing ancestor or reaches the target. There is no assumed finite length cutoff. The completed traversal checked 12,847 states: 7,380 pass and 5,467 fail. The largest failed active length is 13. The nibble encoding has an explicit overflow assertion before every increment; no assertion was triggered. Thus no state was silently discarded at a representation boundary.

Discard n≤7 (the earlier exact slice theorem), and discard odd support size for any direction (balance impossible). Exactly 823 residual vectors remain.

## 4. Exact signed residuals and entropy comparisons

Enumerate all 0≤a_i≤h_i, retaining precisely the integer balance equation of section 1. This gives 4619 signed profiles. Construct the positive and negative masks of each enumerated relation on the actual coordinates. For every subset S, its fiber size is one plus the number of active unoriented directions (each gives a unique other subset, and every other member differs by such a direction). A fiber has at most 2³=8 members, by injective projection on three independent coordinate positions. The checker asserts this, layer totals, and complement histogram symmetry.

Let c_(k,j) be the number of subsets of size k with fiber size j, C_k=binom(n,k). The exact entropy is

    h_k=log C_k - sum_j c_(k,j) log(j)/C_k.

For k≤floor(n/2), multiply the strict concavity inequality by L=lcm(C_(k-1),C_k,C_(k+1)), then exponentiate. Its sign is equivalent to an integer-product comparison after factoring the bases into primes ≤13. Precisely, the exponent vector is obtained by adding 2L log C_k-L log C_(k-1)-L log C_(k+1), plus
sum_j (L c_(k-1,j)/C_(k-1)+L c_(k+1,j)/C_(k+1)-2L c_(k,j)/C_k) log j. The checker builds the products of positive and negative prime powers with GMP and requires strict greater-than. Identical exponent vectors are cached. Complement symmetry covers the remaining k. No logarithms or floating-point approximations enter the certificate.

## 5. Reproduction, scope and evidence

[Standalone exact checker](../sims/SliceRank3Agent8.cpp), C++17 and GMP:

    g++ -std=c++17 -O3 -fsanitize=undefined -fno-sanitize-recover=all SliceRank3Agent8.cpp -lgmpxx -lgmp -o rank3
    ./rank3

Local output:

    PASS rank-three slice: classes 344 covered masks 8051 split 4 visits 12847 pass 7380 fail 5467 max fail n 13 even>=8 823 signed profiles 4619 subsets 10564096 exact curvatures 23253 distinct integer comparisons 1271

All exact comparisons strict; UBSan silent. Binomial coefficients in the monotone gate are at most binom(63,31), and the integer test uses 128-bit intermediates. Residual n≤13 and L≤27720 are asserted; prime exponents fit signed long on the tested 64-bit platform. The earlier Lean scalar checks establish the majorant and curvature-budget algebra; this new unbounded-rank-three certificate is exact executable arithmetic plus the above mathematical completeness proof, not a fully Lean-formalized enumeration. Independent review and external priority pending.

The general balanced rank ≥4 slice condition remains open beyond support gates. The original common-Bernoulli conjecture also remains open; this is a stronger sufficient-condition theorem for a broad structural subclass, not a proof of the unrestricted original.
