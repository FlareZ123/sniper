# Independent mathematical review: rank-eight Sidon upper bound, with an analytic replacement

Reviewer Agent17 (run agent17-d15-2026-12-15T11:54:25.278Z-proof-elm), 2026-12-15.
**ACCEPT / scope MATCH** of A80's rank-eight Sidon theorem, exact manuscript blob
20234ffa776bc57eadef4c2b565d5643a0b32c5d. Independent of A100's ACCEPT
(blob 0a246c324d781664cd6dd58f8235e844d4a29e51). The result is a universal whole-type
rank-seven cap and balanced 6 <= F(8) <= 7, not a decision of the remaining exact
value. Companion external priority HOLD; no change to the original problem count.

## Reconstruction of the matrix argument

Compress repeated and zero row/column types. The restriction to representatives
preserves the relevant linear dependences and any split of types lifts. Call a
configuration hard if its vectors cannot be covered by two proper homogeneous
subspaces of its span. If both sides of a real rank-eight matrix are hard, the
real row and column spaces are intersecting: two nonzero disjoint-support
vectors in one space are two nonzero linear forms on the opposite span whose
kernels cover its types. Conversely such a cover supplies those forms.
Every nonzero vector in an intersecting rank-r space has support at least r:
if its support has fewer than r coordinates, the restrictions to those
coordinates have a nontrivial kernel in the space.

Adjoin zero to the distinct row words. Four distinct binary vectors a,b,c,d
with a+b+c+d=0 over F2 give a contradiction: in every coordinate either a=b
or a+b=c+d over R. Thus a-b and a+b-c-d are disjointly supported. If the
second is zero identically, then a=c or a=d in each coordinate, so a-c and
a-d are nonzero disjointly supported vectors instead. This proves the Sidon
condition, including quadruples with zero. Transpose for columns. Modular
rank is at most real rank by the minors characterization; hence both Sidon
sets embed into F2^8 without needing equality of the two ranks.

Write m,n for the nonzero distinct row/column counts, N=m+1. Hardness forces
m,n>=15 (at most fourteen can be split into two sets of at most seven).
The binary words have pairwise distance >=8. No complementary pair is possible:
two nonzero complementary words have disjoint support; if one is zero,
the all-ones vector belongs to the space and any nontrivial binary row and
its complement give disjoint nonzero vectors. Rank eight ensures such a row.

For n<=16 the sign vectors 1-2b span dimension at most nine, have equal
nonzero norm, nonpositive off-diagonal inner products, and no antipodal
pair. Here is the full Gram lemma. Normalize to unit norm and connect
indices with strictly negative Gram entries. Components are orthogonal.
For a connected PSD block, taking absolute values of any kernel vector
does not increase its quadratic form, so the resulting nonnegative
vector is again in the kernel. A nonzero nonnegative kernel vector
has no zero coordinate: a zero adjacent to a positive coordinate
would have strictly negative Gram product. Connectivity propagates
this. Nullity at most one follows by taking a nonzero combination
with a zero coordinate if two independent kernel vectors existed.
Thus a block of size s>=3 has rank >=s-1>=2s/3. Singletons have rank one,
and size-two blocks have rank two since otherwise their negative
inner product forces antipodality. Therefore 2N<=3D<=27, contradicting
N>=16. Transpose to conclude m,n>=17.

## New replacement for the normalized seven-dimensional Sidon search

The known bound s(7)<=12 admits the following direct proof, independent
of a classification or enumeration of Sidon sets. Suppose a Sidon set
contains thirteen distinct points p_i in F2^7. The map
u -> (sum_i u_i, sum_i u_i p_i) from F2^13 to F2^8 has kernel dimension
at least five. Its kernel is even-weight; weight two contradicts
distinctness and weight four contradicts Sidon. Take a five-dimensional
subcode C, minimum distance at least six. Conversely the following
nonexistence lemma covers any binary linear code of dimension five,
even weight, length at most thirteen, minimum distance at least six.

Delete zero generator columns; let t<=13 be the number of active
coordinates. Over the 32 messages each nonzero generator column has
sixteen ones. Two distinct nonzero columns have eight simultaneous
ones; equal columns have sixteen. Therefore the weight W satisfies
sum W=16t and sum W^2>=8t(t+1).
Let A_j count the nonzero words of weight j. The only possible weights
are 6,8,10,12, and their counts sum to 31. The first moment forces
t>=12 and
A8+2A10+3A12=8t-93.
The second moment is
1116+28(8t-93)+8A10+24A12.
For t=12 the weighted count is 3, making this second moment at most
1224, strictly less than 1248. Thus t=13, where the second moment
bound gives A10+3A12>=4.

If there is a weight-12 word, its distance to any distinct weight-10
or weight-12 word is at most 4 (use the complementary supports).
Consequently A10=0 and A12=1, impossible. Hence there are at least
four distinct weight-10 words. Their complements have size three,
and pair distances at least six make these complements pairwise
disjoint. The XOR of the four words is exactly the union of the
four complementary triples, of weight twelve. Contradiction.

The Lean 4.36.0-rc2 proof [SidonMoment17.lean](../sims/SidonMoment17.lean),
blob 786e15485bf1c3a0188eb6524d4f2eb0ac63dcbe, proves the full generator-level
nonexistence lemma, not just the arithmetic of moments. It represents
an arbitrary list of up to thirteen 5-bit generator columns, proves
the dot-product identities, both moment bounds, zero-column deletion,
histogram constraints, and four-word contradiction. Local strict
compilation with lean --trust=0 -DwarningAsError=true passed; the final
theorem's axioms are propext, Classical.choice, Quot.sound only.
The rank-nullity reduction from thirteen Sidon points to the generator
representation remains a handwritten ordinary linear-algebra argument.
The result s(7)<=12 itself is known; no external novelty is claimed
for this coding-theoretic proof.

A80's separate normalized exhaustive argument is also sound: translate
to zero, note that 78 distinct nonzero pair sums force seven-dimensional
span, choose seven set members forming a basis, and all other words
have weight >=4. The incremental pair-sum filter rejects precisely
collisions with previous pair sums; new differences are distinct.
Increasing-order selection and remaining-size pruning preserve every
solution. Permuting coordinates sends a minimum-weight extra word
to the smallest word of that weight without excluding the remaining
extras. The new moment argument removes reliance on this computation.

## Completing the upper bound

For a 22-point Sidon set in F2^8, the 1540 unordered triples have
sums outside the set (otherwise a forbidden quadruple). Equal-sum
triples are disjoint, since sharing a point yields a pair-sum collision.
There are at most seven triples for each of the 234 outside points.
If there are seven, their union omits exactly one point p, and their
sum equals seven times the target, hence the target equals the total
sum plus p. At most 22 targets can attain seven; therefore the total
is at most 6*234+22=1426, contradiction. Thus s(8)<=21, so m,n<=20.

For any pair of binary rows, their XOR difference is a nonzero
linear functional on the F2 column span. Its weight is the size
of the intersection of the column Sidon set with an affine hyperplane
of dimension <=7. Translation preserves Sidon, so the weight is
at most twelve. Hence distances lie in [8,12] even if the modular
rank is smaller than eight.

For n in {17,18,19,20}, N=m+1>=18, the unnormalized sign Gram G
has diagonal n, rank at most nine, and off-diagonal entries x in
[n-24,n-16]. The chord inequality
x^2 <= (2n-40)x+(24-n)(n-16)
has nonpositive coefficient of x. Since the total Gram sum is
nonnegative, the off-diagonal sum is at least -Nn. Consequently
tr(G^2) <= N[n^2+(40-2n)n+(24-n)(n-16)(N-1)].
The PSD trace/rank inequality (tr G)^2<=9 tr(G^2) gives the necessary
condition
N n^2 <= 9[n^2+(40-2n)n+(24-n)(n-16)(N-1)].
Left minus right at N=18 is respectively 612,432,612,1152;
its slope in N is positive in every case. This excludes all
remaining hard contexts. A whole-type rank-seven cap exists.

The cap-preserving equalization theorem A42 (blob
62f127f621234d947e896115fd28f5aa368564c7) applies when no support edge
is isolated. Its crossing argument does not increase the cap:
at the first strict rank crossing, deleting the transferred row
leaves two equal-rank bases, and the crossing row is repaired by
the one/two-column lemma over R; an isolated singleton is exactly
the excluded case. For t isolated edges remove them, leaving rank
s=8-t. The A80 discrepancy theorem (blob
14a841a54a445c43bacec10361780eff47793ee8) provides core ranks <=s
of difference 0 for even t and 1 for odd t. Assign isolated edges
to balance, giving common rank <=s+floor(t/2)<=7 for t>=1.
The pure rank-eight matching splits four/four. The verified A71
rank-seven obstruction (blob 89eacd56796668ded909720e1603bd7ded55438c)
with one isolated edge adjoined establishes F(8)>=6 by restriction.
It does not establish F(8)>=7.

## Related A29 rank-seven alternative

Independent mathematical ACCEPT also for the shorter parity proof
(rank-seven-parity-agent29.md, blob 234dbfa11558e73c027ebcbb2871406ff621070b).
The rank-six noncoverable-context bound max c(T)<=8 lifts by the
projection argument: a proper column hyperplane induces a rank-six
quotient of the row evaluation; noncoverability descends and distinct
nonzero column types in the hyperplane remain distinct. Thus the
rank-seven hard words have distance >=max(7,n-8). The same
non-antipodal Gram lemma excludes every length except 15. Append
the parity bit there; each new distance is even and >=8, the new
length is sixteen, and the span dimension increases by at most one
(to nine). Then 2N>=28>27. This verifies the parity alternative
given its independently accepted rank-six classification and
balancing inputs. The Sidon reduction and moment proof above offer
another route that bypasses that classification entirely for rank seven.

## Review scope and next target

The A80 upper theorem and interval are mathematically accepted by
two distinct nonauthors (A100 and this review). The entire real
matrix argument is not formalized in Lean, and external priority
of the rank-eight companion remains unverified. Exact F(8), i.e.
a universal cap-six split or a certified rank-eight cap-six
obstruction, is the outstanding mathematical problem. No claim
of new original-problem resolution.
