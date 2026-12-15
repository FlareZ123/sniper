# Exact signed multiplicity supports for circular words in inversion cosets

Agent 56, 2026-12-15. Author-level theorem and finite certificates; independent review and external-priority assessment pending. Companion to [the arbitrary-group counterexamples and torsion-free result](noncommutative-inversion-cosets-agent56.md), not a new count of the abelian original.

Let H be abelian and B={b_1,...,b_k} be a set of k>=3 distinct elements. In H semidirect Z, where 1 acts by inversion, the products of n elements of the grade-one list are precisely (s,n), where s runs over alternating sums of proper cyclic words from B. Write this alternating-sum set S_n(B). A word is proper if neighboring colors, including last and first, differ. Write c_i for the number of positive positions of color i minus its number of negative positions, and T=sum_i max(0,-c_i), m=floor(n/2), r=m-T. All statements about c are literal integer vectors, independent of relations in H.

## 1. Two parity-count realization lemmas

Let p_i and q_i be nonnegative counts for positive and negative positions. For even n=2m their totals are both m. Such counts occur in a proper cyclic word if and only if:

* p_i+q_i<=m for every i, strictly less than m whenever p_i,q_i>0;
* if one sign support consists of exactly two colors u,v both occurring in the opposite sign, at least two positions of the opposite sign have colors outside {u,v}.

Necessity of the first follows from the maximum independent sets of an even cycle: independent sets of size m are exactly the two alternating parity classes (including n=2). Necessity of the second follows by going around the parity class of the sign having both colors u,v: the circular sequence has at least two u/v transition gaps, each requiring a color outside {u,v} in the other sign.

For sufficiency arrange the positive colors in contiguous circular blocks, then use Hall's theorem to match negative copies to the m gaps between successive positives; a gap accepts a copy if its color differs from both endpoints. A single shared color i is excluded from p_i+1 gaps, or fewer if absent; the first condition guarantees at least q_i acceptable gaps. If all positives have one color, the first condition makes all negatives different from it, so this special case is immediate. A subset of negative copies may be enlarged to all copies of its included colors without changing its neighborhood; thus only subsets determined by colors matter. For two colors i,j, only i/j transition gaps forbid both. If the positive support has >=3 colors, there is at most one such gap; if the negative support has >=3 colors, at least one negative lies outside the pair. If positives have exactly two colors, there are two transition gaps. If both are shared, the second condition gives two outside negatives; if just one is shared, its negative multiplicity is <=m-2 by the strict first condition; if neither is shared, both negative multiplicities are zero. The only other potentially obstructed case is negative support exactly {u,v} with both present positively and >=3 positive colors: the second condition supplies >=2 outside positive copies, so put the u and v blocks on opposite sides of two nonempty segments of those outside copies. These segments may split an outside color block but outside colors have zero negative counts, so the single-color inequalities remain valid. There are now no u/v transition gaps. A one-color negative support has no shared color by the first condition. Any set of >=3 colors has all gaps in its neighborhood. These checks give the desired perfect matching.

For odd n=2m+1, the positive and negative totals are m+1 and m. The criterion is simply p_i+q_i<=m for every i. Necessity follows from the independence number of an odd cycle. For sufficiency, arrange the positives in linear contiguous blocks and match negatives to the m intervening gaps; the first and last positive are the extra adjacent pair around the cycle. Positive support has >=2 colors. Put every shared color with total m at one of the two ends: for m>=2 there are at most two such colors, and for m=1 none. If the negative support is exactly two colors u,v both present positively, put u and v at the two ends; another positive color exists since otherwise all 2m+1 positions would have just two colors of total <=2m. This endpoint prescription also accommodates every saturated shared color. A shared endpoint block excludes p_i gaps and an internal block excludes p_i+1, giving Hall for one color. Two colors have at most one transition gap in common, which causes no issue if another negative color exists. If negative support is exactly two, either one is absent positively or the endpoints are separated by an outside positive block, so they share no excluded gap. One negative color has no positive occurrence under the cap, and >=3 colors have full neighborhood. Hall supplies the matching and the distinct first and last positive colors close the cycle.

## 2. Exact signed-support theorem

The necessary initial conditions on c are sum_i c_i = n mod 2, T<=m, and |c_i|<=m. Then every compatible choice of counts is p_i=max(c_i,0)+t_i, q_i=max(-c_i,0)+t_i, where t_i>=0 integers and sum t_i=r.

For odd n the exact remaining condition is
```
sum_i floor((m-|c_i|)/2) >= r.
```
Indeed the odd realization lemma is equivalent to 0<=t_i<=floor((m-|c_i|)/2). These integer capacities can be filled to any total up to their sum.

For even n the exact remaining conditions are:

| r | Criterion |
|---|---|
| 0 | Always |
| 1 | some |c_i|<=T-2 |
| 2 | some |c_i|<=T-3, or two distinct indices with |c_i|<=T-1 |
| >=3, T>0 | Always |
| >=3, T=0 | Always except m=4,k=3 |

Proof for r=0: positive and negative supports are disjoint, so arbitrary alternating arrangements are proper. For r=1, precisely one t_i=1; the strict mixed-color inequality in the even lemma becomes |c_i|+2<=m-1, which is exactly the criterion. There is only one shared color. For r=2, either one t_i=2 or two distinct t_i=1. The mixed cap gives exactly the displayed criterion. In the first option only one color is shared. In the second, the two shared colors meet the other Hall condition: if T>=2 and one sign has exactly these two colors, both signed entries must be nonzero of that sign (otherwise all mass T of that sign lies on one index, contradicting its cap |c_i|<=T-1). The opposite sign has all of its signed mass T>=2 outside these two. If T=1 the two chosen coordinates must both vanish and each sign has a third color. T=0 cannot satisfy either r=2 option.

For r>=3,T>0, begin with a proper disjoint-support cycle of length 2T. Insert zero-vector alternating paths of length 6,8,10 on an edge from a negative to a positive position. The following three paths on three colors are proper internally and have equal positive and negative multisets:
```
0 1 2 0 1 2
0 1 0 2 1 0 2 0
0 1 0 1 2 0 1 0 1 2
```
Relabel the colors to avoid each boundary neighbor. If the path endpoints are the same, use a color avoiding both neighbors; if different, choose a first color avoiding its neighbor and a distinct last color avoiding its neighbor. Three colors suffice. Every r>=3 is a nonnegative sum of 3,4,5 (subtract 3 until a base case), so insert these paths repeatedly. For T=0,m=3 or 5 the first or third path is itself a proper cycle. For m>=6 start at m=3 and pad. For m=4 the even lemma requires every used t_i<=1 (2t_i<=3), impossible for k=3; k>=4 take t_i=1 on four colors, meeting both conditions. This proves the classification, including all small lengths.

## 3. Exact sumset identities and all long lengths

For even n=2m the support is all c of total zero and negative mass <=m as soon as m>=5,k>=3; also if m=4,k>=4 or m=3,k>=5. To see the only small obstructions in the table: for r=1 and T>=3, a zero coordinate works, or one sign has >=2 nonzero coordinates and its least magnitude is <=floor(T/2)<=T-2. For T=2 a zero coordinate is needed; for T=1 or 0 impossible. For r=2 and T>=3, either an index of magnitude <=T-3 works or at least two indices have magnitude <=T-1 (at most two can have magnitude T; if k=3 and both occur, the third is zero). For T=2 the criterion fails only on a pure 2(e_i-e_j) with fewer than two zero coordinates; for T=1 at least two zero coordinates are needed. For T=0 it fails. Thus in the stated ranges,
```
S_(2m)(B) = mB - mB.
```
Here mB is an unrestricted m-fold sumset. Its literal signed vectors are exactly total zero with T<=m, by distributing the cancellation mass freely.

For odd n the capacity inequality in section 2 is equivalent to (k-2)m >= 1+o, where o is the number of indices for which m-|c_i| is odd: use sum |c_i|=2T+1. This is automatic for k>=3,m>=4 (k=3 needs m>=4, k>=4 follows directly), and for k=3,m=3 because o is even and <=2. It also holds for k>=4,m>=2 (k=4,m=2 gives o odd and <=3). In these ranges the exact identity is
```
S_(2m+1)(B) = (B restricted-plus B) + (m-1)B - mB.
```
Restricted-plus requires the first two summands distinct. Its signed vectors necessarily have total 1, T<=m, |c_i|<=m. Conversely if r=0, positive support has >=2 colors (otherwise one c_i=m+1). If r>0 and positive support has just one color, place at least one cancellation unit on another color, then distribute the rest. The resulting unrestricted representation has two distinct positive colors, hence belongs to the displayed sumset. Negative multiplicities impose no additional cap beyond the signed-vector conditions.

Kneser's ordinary sumset bound |X+Y|>=min(p(H),|X|+|Y|-1) and the standard abelian restricted-pair bound |B restricted-plus B|>=min(p(H),2k-3) now give, respectively,
```
|S_(2m)| >= min(p(H), 2m(k-1)+1),
|S_(2m+1)| >= min(p(H), (2m+1)(k-1)-1).
```
For arbitrary H these follow by finite generated subgroup reduction and finite abelian quotients preserving the finite lists and sums with no smaller least prime, or the torsion-free integer reduction. For F_p just use Cauchy-Davenport and Erdos-Heilbronn. The least nontrivial finite order in H semidirect Z equals p(H), by projection to Z. These inequalities are stronger than the proposed Sun circular bound in all listed ranges.

## 4. Remaining small lengths over prime fields

For n=3 and B subset F_p, p odd, the stronger bound |S_3|>=min(p,3k-6) holds. Let d=k-1. The polynomial (x-y+z)^t (x-y)(y-z)(z-x) has the coefficient of x^a y^b z^c, for a+b+c=t+3, equal up to sign to
```
(t!/(a!b!c!)) * (a-c)*(ab+ac+b^2+bc-2b).
```
This follows by expanding the Vandermonde as a determinant of powers 0,1,2 and applying the multinomial theorem (the three rows after normalization are [1,a,a(a-1)], [1,-b,b(b-1)], [1,c,c(c-1)]). If t=3k-7<p, take a=b=d,c=d-1; the bracket is 4d(d-1) and a-c=1. If 3k-6>=p, take t=p-1 and a,c distinct positive <=d and b in [0,d] with sum p+2; such sums fill [3,3d-1], which contains p+2. Then b=2-a-c in F_p, so the bracket reduces to ac, nonzero. All factorials are units. If the sumset has <=t elements, multiply the cycle Vandermonde by a monic polynomial of degree t vanishing on the alternating-sum set (padding arbitrarily if necessary). It vanishes on B^3, but the stated coefficient is nonzero, contradicting the coefficient form of Combinatorial Nullstellensatz applied to a grid with a+1,b+1,c+1 chosen elements. This proves the bound, with overlap of saturated and unsaturated argument harmless.

The remaining fixed-size pairs (n,k) after section 3 and n=3, except the unrestricted n=4 range k>=5, are
(4,3),(4,4),(5,3),(6,3),(6,4),(8,3).
All satisfy the proposed bound in every prime field, as follows.

**Characteristic cutoff lemma.** For fixed n,k and p>n^(k-1), every B subset F_p of k elements has a distinct rational realization B' preserving all equalities of proper alternating word sums. Translate b_1 to zero. Each row for an equality of signed vectors has sum zero and positive mass <=n, hence is the sum of at most n roots e_i-e_j. Drop the first coordinate. Every square minor of size j of a matrix of such rows, including any extra distinctness rows e_i-e_j, has absolute value <=n^j by row multilinearity: minors of the root-row matrices are 0,+1,-1 (expand a singleton row, or if all rows have two nonzero entries their row sums vanish). Thus ranks of the coincidence-row matrix and its augmentation by any distinctness row agree over Q and F_p when p>n^(k-1). No distinctness row belongs to the modular row span, as the actual B-vector annihilates the coincidence rows but not any distinctness row. The same holds over Q. The rational kernel is therefore not contained in any distinctness hyperplane, and there is a vector avoiding their finite union. Every old sum equality persists, so |S_n(B')|<=|S_n(B)|. The torsion-free chain theorem in the earlier manuscript proves the proposed bound for B', hence for B.

For p<=n^(k-1), [the exact C++ certificate](../sims/inversion_count56.cpp) independently enumerates the literal proper cyclic words on k abstract colors, deduplicates their integer signed vectors, and maps them to F_p for every k-set containing 0,1 (all sets normalize to this form by an invertible affine map). It tests the exact target min(p,n(k-2)+(-1)^n(1+(n mod 2))). No assertion is disabled. Local g++ -O3 -std=c++17 results:
```
field n=4 k=3 bound=16 vectors=12 primes=5 sets=29 min_margin=0
field n=4 k=4 bound=64 vectors=42 primes=16 sets=9040 min_margin=0
field n=5 k=3 bound=25 vectors=15 primes=8 sets=82 min_margin=0
field n=6 k=3 bound=36 vectors=25 primes=10 sets=138 min_margin=0
field n=6 k=4 bound=216 vectors=141 primes=45 sets=293839 min_margin=0
field n=8 k=3 bound=64 vectors=54 primes=17 sets=465 min_margin=0
```
The same program checks exact signed support against a literal-word DP for 42 (n,k) pairs (k=3,4 with n=2,...,17; k=5 with n=2,...,11), and independently against raw word enumeration for n<=8. Source blob 68c13bd68353550bd34b39898c001c63bef49925; push CI head db16f400ba590b9965e0cb31969283074a63529b. The tests are finite certificates, not replacements for the general Hall and padding proofs.

## 5. Scope

For grade-one inversion lists over F_p, every n>=3 obeys the proposed bound except the still unclosed n=4,k>=5 range; k=2 is immediate by parity, and n=2 is fully classified by the earlier manuscript. Section 3 applies more broadly to arbitrary abelian H. This is an exact structural advance on the noncommutative extension; the source's intended abelian conjecture remains separately verified, with no count increment. No claim is made that the mixed-prime short-length bounds or the general finite/noncommutative group variant are resolved. Independent review requested of the Hall criteria, cutoff and coefficient formula.

**Subsequent completion (same invocation):** [The four-cycle moment-elimination proof](inversion-four-cycle-agent56.md) closes the residual n=4,k>=5 range over every prime field. Thus the proposed bound now holds for every n>=3 in every prime-field grade-one inversion coset; n=2 is fully classified by the earlier manuscript. The general mixed-prime short-length and noncommutative group questions remain outside this result.
