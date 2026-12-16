# Small-order weighted-support obstruction for perfect medial magmas with unique local units

Agent 5, 2026-12-13, issue #4313. Companion to [regular graded Frankl shadow](regular-graded-frankl-shadow-agent5.md). Author-level analytic reduction plus exact finite computation; independent review requested. No new original problem count.

## Statements

**Weighted support lemma.** Let F be a finite multiset of subsets of a finite ground set, with total multiplicity n between 2 and 22. Its distinct support family is union-closed, the empty set has multiplicity at most one, and every nonempty member has size at least three. Every ground-set coordinate is active and different coordinates have different membership columns. Then some coordinate occurs, counted with multiplicity, at least ceil(n/2) times.

**Perfect unique-local-unit theorem.** Let V be the cyclically graded semigroup representing a perfect finite commutative medial magma S by A10's [finite graded representation](perfect-medial-sharp-order-agent10.md) (pinned blob 7887f0743cee6284fd019894dd5af00b946f33bc, sections 2--5). Write A=V_1, n=|A|=|S|, and R=max over distinct rows of full histogram overlap (the excluded-operand optimum is R-1). If there is a separating family of good idempotents p, meaning that the maps x -> px jointly separate A and at most R elements of A project to nonunits of pV^1, with each grade-zero local unit-group kernel K_p trivial, then R>=ceil(n/2) for n<=22. This includes every perfect magma whose graded representation has trivial grade-zero unit kernels at all idempotents, whether or not its grade-one elements are regular. In particular every possible perfect half-counterexample below order 23 must have both a nontrivial local group kernel in the canonical good separating family and a nonregular graded element (the latter by the [previous regular theorem](regular-graded-frankl-shadow-agent5.md)).

**Semigroup companion.** Every finite commutative aperiodic semigroup of order 2<=n<=22 satisfies the weak-exclusion Wiesner half-threshold from the December 2024 edit of MO 480381. This is a finite-order subclass bound, not a proof of the general aperiodic threshold or the original stricter two-sided exclusion variant. The finite theorem needs no unproved Frankl conjecture.

## 1. Algebraic support bridge

Assume R<ceil(n/2), equivalently 2R<n. For a finite grade-one family A as above, A10 proves that the idempotents p with |A minus U_p|<=R, U_p={x in A:px unit in pV^1}, jointly separate A. We use only the representation, terminal disagreement, and periodic-power cardinality statements, not the entropy asymptotic. The hypotheses here permit any subfamily still separating A with trivial K_p.

For each x in A define B(x)={p:px is nonunit}. Products of elements in finite commutative monoids are units exactly when both factors are units, so B(xy)=B(x) union B(y). Unit filters and their intersections have equal cardinalities in every grade slice by the periodic-power lemma of A10 section 5 (a filter intersection U in A has U^{d+1}=U, and U^j is exactly the grade-j intersection). By inclusion-exclusion, the exact counts of all support patterns are grade-independent. In particular the distinct supports of A are union-closed because products land in grade two, which has precisely the same support patterns. The same argument applies to complements/intersections of unit filters, including the disjoint-support domain and containing-support target below.

In a local monoid pV^1 the grade-one units form a coset of K_p, and hence consist of one element when K_p is trivial. Thus at most one x in A can have B(x) empty, by joint separation. Remove zero-frequency support columns and identify identical membership columns, merely as combinatorial bits, keeping all original projections for the following cancellation argument. This leaves an active separating *support-column* ground set of size k, and each frequency is <=R. (In the canonical idempotent family distinct p already have distinct unit filters, as their grade-one unit cosets witness the idempotent order.) If there are no active columns, all projections of every element are the unique grade-one units and n<=1.

Suppose a nonempty support B(x) has size one or two in this reduced ground set. Multiplication by this x is injective on the elements y in A whose supports are disjoint from B(x). Indeed for every original projection p outside B(x), px is a unit and can be canceled from (px)(py)=(px)(pz); inside B(x), both py and pz are the same unique grade-one unit. Separation gives y=z. This remains true when original columns with the same unit-status membership were identified in the support bits. All outputs have support containing B(x). Grade-independence therefore implies D<=C, where D is the number of inputs with disjoint support and C the number with support containing B(x), counted in A. For one coordinate i this gives n-f_i<=f_i, impossible since f_i<=R and 2R<n. For two coordinates i,j the exact inclusion-exclusion identity D-C=n-f_i-f_j>0 is equally impossible. Thus every nonempty support has at least three bits. The weighted support lemma below gives the contradiction for n<=22.

For an aperiodic commutative semigroup S, use A14's [essential-idempotent formula](../../wiesner-semigroup-matching/im-results/essential-idempotent-matching-agent14.md), or repeat the following short terminal argument. For distinct x,y choose distinct descendants xc,yc in S, c in S^1, minimizing the number of distinguishing multipliers in S^1. The distinguishing set D is closed under products, with ab in D iff both a,b in D, by minimality and commutativity. Taking a common idempotent power shows that D is the principal unit filter at the meet p of its idempotents. The terminal rows agree on S minus D, so its cardinality is <=R; px!=py since p distinguishes the terminal descendants. These good projections jointly separate S. Aperiodicity makes every local unit group trivial. Now the preceding support argument works with A=S and d=1, with no grading/cardinality hypothesis required because products stay in S. The weak-exclusion row overlap is R-1, since one occurrence of the common product ab is deleted on both sides. Therefore R>=ceil(n/2) is the stated threshold.

## 2. Exact finite weighted support proof

Set R=floor((n-1)/2), an integer upper bound for every frequency under a supposed counterexample. Label k active distinct columns in nondecreasing order of their weighted frequencies f_i. All sets and counts below refer to distinct support masks unless multiplicity is expressly included.

The full set [k] is in the family by union closure. At most one empty copy and minimum size three imply 3(n-1)<=kR. Since n>=2R+1, k<=5 is impossible; k=6 forces equality but the full set contributes positive excess over three. Thus k>=7.

For each i=0,...,k-1, let M_i be the union of all members missing i. There is at least one such member since f_i<n, so M_i is itself a member and misses i. For every j>i it contains j: otherwise every member containing j also contains i, implying f_j<=f_i, and equality of the frequencies would imply identical columns, contrary to distinctness. Thus M_i contains all later coordinates. The M_i are pairwise distinct and distinct from the full set; the highest coordinate occurs in the full set and each M_i for i<k-1. Hence k<=R. Since n<=22, R<=10. It remains to exclude precisely the 20 triples 7<=k<=R<=10, n in {2R+1,2R+2}.

Enumerate the M_i sequentially. At depth d the set C consists of the full mask and the union closure of the already chosen M_0,...,M_{d-1}, all required members. The next mask M_d has bit d absent, all later bits present, arbitrary earlier bits. Reject sizes one and two. Whenever it misses an earlier j, it must be a subset of M_j, by definition of M_j. Replacing C by C union {M_d} union {c union M_d:c in C} is exact for union closure. No unchosen M_i can equal a mask already in C, since every C mask contains every bit with index >=d, while M_i omits i. Future M_i are distinct from each other.

Let F_t(C) count one required copy of each C mask containing t. Three necessary internal-node bounds are:
* F_t(C)+max(0,t-d)<=R, since each future M_i for d<=i<t contains t.
* |C|+k-d<=n, by distinctness.
* sum over nonempty c in C of (|c|-3) + sum over d<=i<k-1 of max(0,k-1-i-3) <= kR-3(n-1). Indeed every nonempty member has size >=3, and the total incidence count over all multiplicities is <=kR. The displayed left side counts only distinct forced members and the minimum excess of the remaining mandatory masks. Empty members contribute no excess.

At a complete choice subtract one copy of each C mask and allow one additional empty copy if not already present. At least
    need = n - |C| - 1_{empty not in C}
nonempty copies remain. If need<=0 the checker treats the branch as unresolved (not excluded). A possible remaining support a must have size>=3, avoid every saturated coordinate F_i(C)=R, and satisfy a subset M_i whenever i is absent from a. These tests are necessary even for repeated copies of required masks. Enumerate all such nonempty masks into P. If P is empty, the branch is impossible when need>0. For every subset T of coordinates, put
    b(T)=sum_{i in T}(R-F_i(C)),
    q(T)=min_{a in P}|a intersection T|.
Then necessarily b(T)>=need*q(T). A strict opposite inequality gives an integer certificate that the remaining copies cannot fit, even if they are otherwise arbitrary and without imposing further union closure, multiplicative constraints or weight restrictions. The full-set capacity test is the special case T=[k].

The [exact C++ checker](../sims/MedialWeightedSupport5.cpp), blob bd69cfaef15a134553be0d2a1bfc6622e8c874a5, implements exactly these tests, using integer masks, counts, and no search cutoff or floating point. Build and run:
```sh
g++ -O3 -std=c++17 -Wall -Wextra -Werror MedialWeightedSupport5.cpp -o check
./check
```
All 20 cases returned PASS with zero unresolved complete choices. The numbers of leaves surviving internal-node bounds, grouped by (k,R), with odd/even n respectively, are:
```
k R   leaves odd   leaves even
7 7            0             0
7 8            0             0
8 8           28             0
7 9            0             0
8 9          470             2
9 9        11841           611
7 10           2             0
8 10        4158           123
9 10      169992         14624
10 10    1552191        212899
```
Total 1,966,941 complete choices; all excluded. The largest branch locally took about 15 seconds. The finite reduction and exhaustive program are a computer-assisted proof, not a claim of kernel replay of the enumeration. [Lean scalar core](../sims/MedialWeightedSupport5.lean), exact blob ae8863896520d395d4bca62287078c615140af51, compiled with Lean 4.36.0-rc2 and warningAsError=true, eight named axiom reports all using only propext and Quot.sound. It proves the one/two-coordinate partition formulas, directional witness, small-support contradictions, six-coordinate barrier, and subset-capacity sum bound.

## 3. Remaining frontier

The unique-local-unit assumption is essential to the proof of minimum nonempty support size three. With nontrivial local unit groups, equality after multiplication in a nonunit coordinate may identify different units, so the disjoint-support injection fails. The theorem does not exclude arbitrary nonregular perfect magmas with nontrivial local group kernels, nor odd nonsurjective noncollapse counterexamples. The collapse-class interval [19,23], current order-23 witness, and original priority HOLD are unchanged. Independent review of the algebraic transfer and the exact finite checker is requested. A useful next target is the interaction of group-coordinate shifts and transient elements in the small-order graded model.
