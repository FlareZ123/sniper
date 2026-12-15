# First unbalanced signed slices have exact binary rank twice real rank

**Critic priority correction (2026-12-15):** the standard signed slice is the hypersimplex slack matrix. Grande–Padrol–Sanyal, [Theorem 1.1 and Proposition 3.3](https://arxiv.org/pdf/1601.02416v2), already imply the numerical integral rank values (nonnegative rank lower-bounds binary partition rank). The elementary proofs below remain alternate proofs; the exact fractional formula and the specific weighted construction are separate. See [the audit and new ordinary-cover theorem](hypersimplex-cover-defect-critic.md). No new original count.

Director, 15 December 2026. **Complete author-level companion theorem; independent review and external novelty pending.** Extends the balanced-slice integral theorem of A75 (independently accepted by A6). The fractional all-slice theorem of A6 and the A80/A42 exact rank-six global candidate are separate results. No new original-problem count.

## Statement

For every integer k>=2, let d=2k+2, q=d-k=k+2, and let M(d,k) have rows the k-subsets of [d] and two columns +i,-i for every coordinate i. A literal is one exactly when it is true of that row. The real rank of M is d, and its binary rectangle-partition rank is **2d**. By sign reversal the same holds for k+2-subsets. In particular M(6,2) is a second explicit 12-rectangle rank-six family, distinct from the balanced 20-row M(6,3).

The real rank is d: positive columns are independent by subtracting rows differing in one exchanged coordinate, then using the nonzero sum k. Their sum is k times the all-ones vector, so all negative columns are in their real span. The 2d column stars give the upper bound. Only the lower bound is nontrivial.

## 1. Weighted rectangle capacities

Write P=C(d-1,k-1), Q=C(d-1,k), lambda=P/Q=k/q and D=1/(d-1). Give each true positive entry weight 1/P and each true negative entry weight 1/Q; total weight is 2d. Every nonempty all-one rectangle uses a positive literals and b negative literals at distinct coordinates, 0<=a<=k, 0<=b<=q. Its height h is at most C(d-a-b,k-a), so its weight is at most

    W(a,b)=C(d-a-b,k-a)*(a+lambda*b)/P.

Call a rectangle heavy if its actual weight exceeds one. For k>=3 we shall use the following exact claims:

(A) Every heavy rectangle has weight <=1+D, has at most one positive literal, and if it has no positive literal then it has b=2 and h>Q/2. Every heavy rectangle of maximal weight 1+D that has a positive literal is a full mixed pair (a=b=1).

(B) Every rectangle with a>=2 has weight strictly less than 1-(a-1)D.

(C) Every positive column is in at most one heavy rectangle, which has height strictly less than P.

(D) No rectangle with a=1,b>=2 has actual weight exactly one.

Here are proofs of these capacity statements, including the small exception.

For k>=4, for fixed a and b<q the ratio of successive heights is (q-b)/(d-a-b). Consequently W(a,b+1)>=W(a,b) iff

    k-a*(k-a) >= lambda*b*(k-a+1).

This follows directly by cross-multiplication, including a=k (the height is then one). For a=0, b=1,...,q, the maximum is at b=2; W(0,2)=2(q-1)/(d-1)=1+D, and W(0,3)=3(k+1)/(2(2k+1))<1. The subsequent values decrease. For a=1 the maximum is at b=1, and W(1,1)=d/(d-1)=1+D. For b>=2 the maximum is W(1,2)=(k+1)(3k+2)/(2k(2k+1))<1 since k^2-3k-2>0 for k>=4. Width-one rectangles have weight at most one. A heavy mixed pair has height >P/(1+lambda)=Pq/d>P/2, but full height Pq/(d-1)<P. Heavy negative pairs have height >Q/2. This gives (A), (C), (D) for these types; in particular, two heavy rectangles cannot share a positive column. We do NOT assume that heavy rectangles cannot share negative columns.

For 2<=a<=k-2, a(k-a)>=2(k-2)>=k, so the maximum occurs at b=0. It equals a*(k-1)_(a-1)/(d-1)_(a-1), with falling factorial notation. At a=2 this is 2(k-1)/(2k+1)=1-3D<1-D. At a=3 it is <=3/4<1-2D. For a>=4 it is <=a/2^(a-1)<=1/2<1-(a-1)D. For a=k-1, the ratio condition places the maximum at b=1 (lambda>=2/3). Its value is

    ((k-1)_(k-2)/(d-1)_(k-2)) * (q/(q+1)) * (k-1+lambda)
       < k/2^(k-2).

For k>=6 this is <=3/8; for k=5 it is <5/8<1-3/11; for k=4 the exact maximum is 11/42<1-2/9. For a=k the height is one, and W<=2k/P<1/2 because P=C(2k+1,k-1)>=C(2k+1,3)>4k. Thus (B) holds and no other type is heavy.

At k=3, d=8, P=21, Q=35, scale weights by 105. The finite capacity table C(8-a-b,3-a)*(5a+3b), 0<=a<=3,0<=b<=5, gives the following exhaustive possibilities with actual weight>105: (a,b)=(0,2) with 18<=h<=20; (1,1) with 14<=h<=15; (1,2) with h=10. The first two maxima are 120 and the last is 110. For all a>=2 the table is strictly below 105-15(a-1), and no a=1,b>=2 has h*(5+3b)=105 for an allowable positive integer height. These assertions are also axiom-free finite Lean declarations in the companion file. Heavy mixed pairs cannot share a positive column with one another (14>21/2). Two heavy triples sharing a positive column are full height ten; their allowed rows intersect in at least C(3,2)=3 rows by avoiding the union of their at most four negative coordinates. A heavy pair and triple sharing a positive column have full allowed intersection at least C(4,2)=6, and the pair deletes at most one row, so they also overlap. All heavy positive heights are <21. Thus (A)--(D) hold for k=3 as well.

## 2. Positive-column residual charging, all k>=3

Suppose a disjoint partition uses N<=2d-1 rectangles. Let H be the number of heavy rectangles, L=N-H the number of others, and E=sum max(a-1,0) over the others. By (C), every positive column has some entries left after all heavy rectangles. Therefore the sum of a over the L others is at least d; in particular d<=L+E.

By (A),(B), the total weight is at most N+(H-E)D, strictly less if E>0. But

    H-E <= N-d <= d-1,
    N+(H-E)D <= (2d-1)+(d-1)D = 2d.

So E>0 is impossible. If E=0, equality is forced everywhere: N=2d-1, H=d-1, L=d; every heavy rectangle has maximal weight 1+D and every other has weight one. Not all heavy rectangles can be purely negative: by (A) they use two negative columns each, of height >Q/2, so such rectangles use disjoint negative columns and number at most floor(d/2)<d-1. Thus some positive column belongs to a maximal heavy mixed pair. Its residual height is P-Pq/(d-1)=P(k-1)/(d-1), positive and less than P. Any remaining rectangle covering it has a=1, as E=0. If b=0 its weight is <1; if b=1 its weight is at most ((k-1)/(d-1))*(1+k/q)<1. If b>=2, (D) rules out weight one. Contradiction.

This proves the exact lower bound for k>=3, without assuming that heavy mixed and purely negative rectangles have disjoint negative supports. In particular the tempting stronger disjointness claim is false: a full mixed (+i,-j) rectangle and a full purely negative (-i,-j) rectangle can share -j with disjoint row sets. The positive-residual charge is essential to this proof.

## 3. Six-coordinate exception k=2

Here d=6, P=5,Q=10. Scale weights by ten: a rectangle of height h has weight h(2a+b), capacity C(6-a-b,2-a), total weight 120. Direct exact evaluation gives:

* All heavy rectangles have weight 12 and are full of types (a,b,h)=(0,2,6),(1,1,4),(1,2,3).
* A nonheavy rectangle has weight <=10-2 max(a-1,0). Equality with a>0 occurs only at (1,0,5),(1,3,2),(2,4,1).

These are all finite possibilities, checked by the three axiom-free Lean declarations heavy6, nonheavy6, equality6. In particular heavy positive rectangles have height>5/2 but <5, hence at most one per positive column and every positive column has residual entries.

If N<=11, the cap 12 gives N>=10. At N=10 all rectangles would have to be heavy, contradicting positive residuals. Thus N=11. Let H,L be the heavy and other counts, and f the number of other rectangles with a=2. The residual positive count gives 6<=L+f and the weight budget gives 120<=110+2(H-f). As H+L=11, both are equalities: H-f=5, L+f=6. Every nonheavy rectangle attains its appropriate bound and the sum of its positive counts is exactly six. In particular there are no nonheavy rectangles with a=0, and every positive column occurs in exactly one nonheavy rectangle.

Every a=2 nonheavy rectangle is therefore a full row, covering the whole true-literal row for a two-subset {i,j}. Such a row must use two heavy mixed-pair positive columns: each heavy pair leaves exactly one positive entry, whereas a heavy triple leaves two, and a column without a heavy rectangle leaves five. Conversely each heavy mixed-pair positive column must have its one residual entry in a full row, since the a=1 nonheavy equality types have heights 2 or 5. Thus the f full rows form disjoint pairs of coordinates. For the pair {i,j}, the two heavy mixed pairs use (+i,-j) and (+j,-i), respectively, since their omitted positive row is exactly {i,j}. Call these coordinates paired.

Each heavy triple positive column +i uses a negative two-set A_i among the five other coordinates, on all three rows {i,j} with j outside A_i. Its unique nonheavy rectangle is the height-two mixed quadruple, whose negative set must be the complementary three-set among those five coordinates, and whose rows are {i,j} with j in A_i. Call such a coordinate triple. Every remaining positive column uses its full positive star. Let t be the number of triple coordinates and s the number of heavy pure-negative pairs. Then

    H=2f+t+s,   f+t+s=5,   f<=3.

We first show s<=f, with each pure-negative pair equal to one of the f paired-coordinate pairs. Suppose {-a,-b} is a heavy pure-negative pair. It is full on all six rows avoiding a,b. Pure-negative pairs cannot share a negative column (height six>10/2). On any of the four rows containing b but not a, the entry -a must be covered by a positive-containing rectangle. Every such rectangle containing -a can use only rows containing b, else it overlaps the full pure-negative pair. A one-positive rectangle of height at least two on those rows must use +b: if its positive were another coordinate i, it could use only row {b,i}. A full row also contains +b when its row contains b. Thus all four of these entries -a must be supplied by the rectangles associated with +b. If b were a triple, -a occurs in only one of its complementary two/three negative sets and would cover at most three rows. If b were a star it covers none. If b were paired with c different from a, only its full row {b,c} could cover -a, at most once. Hence b is paired with a. The claim follows, and s<=f.

Now suppose t>0, and take a triple coordinate i. In a row {i,j} with j also triple, the two positive-containing rectangles each contribute at least two negatives to the four available negatives. Neither can contribute three; hence j is outside A_i and i is outside A_j. If j is a star, it contributes no negatives, and the remaining negative entries are supplied in pairs by pure-negative rectangles. Parity forces the triple i to contribute two, so j is outside A_i. If j is paired, it contributes exactly its mate's negative (one), so parity forces i to contribute three, and j lies in A_i. Consequently A_i consists of precisely all paired coordinates; |A_i|=2 implies f=1. If there are two triple coordinates i,j, their identical A sets both cover the same negative entries in row {i,j}, forbidden. Hence t<=1. But f=1,t<=1,s<=f gives f+t+s<=3, contrary to five.

It follows t=0. Since f+s=5, s<=f<=3, necessarily f=3,s=2 (also the terminal6 arithmetic declaration). Choose one coordinate from each of the two paired-coordinate pairs carrying a pure-negative rectangle. In this row the two positive rectangles contribute only their mates' negatives. Neither of the two pure-negative pairs is active, and the two negatives from the remaining paired-coordinate pair are uncovered. Contradiction.

All k>=2 are now settled.

## 4. Reproducibility and scope

[Exact Python regression](../sims/check_first_unbalanced_director.py) (local Git blob f4460be34a1e750a4bed4d794e251179f7a4d678) passed 97,881 exact capacities for 2<=k<=64 and 111,111 reduced six-coordinate equality configurations across six strata; no floats or solver trust. The latter fixes labels by symmetry, enumerates every two-exclusion set after the proved reduction, and checks every literal row partition.

[Lean](../sims/FirstUnbalanced.lean) (local Git blob 65494064c3b63cf2b55250a05f1a39e809c3d5a3) compiled on official Lean 4.36.0-rc2; independent leanchecker replay returned zero. Ten printed declaration axiom sets are empty or subsets of propext, Classical.choice, Quot.sound. In particular all seven finite capacity assertions use kernel decide, not native_decide. The two general arithmetic budget facts and terminal count are formally checked. The capacity ratio and combinatorial row proof are analytic; this is not end-to-end Lean formalization.

Prior work: [A75 balanced signed slice](https://github.com/FlareZ123/sniper/blob/58a45408d9dbd2dc8b710c05e32d8a5309773b7d/problems/binary-rank-six/im-results/balanced-signed-slice-agent75.md); [A6 all-slice fractional ranks](all-slice-fractional-rank-review-agent6.md); [A88 weighted balanced family](balanced-literal-agent88.md). Parnas, arXiv:2609.30203v1/v2, and Parnas--Shraibman, arXiv:2507.05824, provide context for the global maximal binary-rank question. Indexed v2 abstract describes structural upper bounds; the primary full text and external priority gate for the rank-six original remain unresolved. No exhaustive novelty claim for this new family theorem and no claim that b_d=2d for d>6. The direct theorem supplies exact integral ranks for the first unbalanced even slices and independently settles the hard unbalanced base. During publication A6's concurrent stronger full-family proof landed; see the independent reconciliation below.

## 5. Concurrent all-slice closure and independent corroboration

During development of this proof, A6 independently completed the stronger all-slice theorem in [frozen revision 82418000736548c341734975d2d2781b9025e528](https://github.com/FlareZ123/sniper/blob/82418000736548c341734975d2d2781b9025e528/problems/binary-rank-six/im-results/all-slice-fractional-rank-review-agent6.md), exact proof blob dc1ff9cdf4ac2f5ea37dd2fec7a215da2d2afe1e. Our first-unbalanced proof and scripts were already committed at 023a502b00b18dbaeb70efab114121073a90854a before the merge conflict revealed this update. Do not count these as distinct original problems.

**Director mathematical corroboration/ACCEPT of the integral family theorem, Section 3 (not a substitute for two persistent-identity reviews).** The restriction propagation is correct: if M(n,k) requires 2n rectangles and M(n+1,k) admitted at most 2n+1, restricting to rows avoiding i and deleting its two signed columns leaves M(n,k); at most one rectangle can contain +i. Because 2<=k<=n-2, the entire set of rows containing i admits no other common literal. Thus every +i must be a full star. The remaining negative matrix has real rank n+1 (the exchange proof with the complementary slice), and so requires at least n+1 more rectangles. This is a contradiction. Sign reversal propagates the other direction. The balanced (6,3) base follows directly from the 120-entry area bound: only full mixed pairs reach area 12 (>10), at most six such pairs; five force every other rectangle to have area ten and thus cannot cover four-entry residuals of the heavy columns; six leave 48 entries with at most area nine each in five remaining rectangles. The new independent (6,2) argument in Sections 1--3 above does not rely on A6's fractional lower bound or the restriction argument. A6's alternative proof is also sound: at most two rectangles per positive column follows by restriction and B(M(5,2))>=9; the disjoint positive-group deficit lower bound 12 forces its three equality states, and its split/matching contradictions cover s=0,1,2. Our direct weight/residual proof recovers the same equality states without that premise and excludes them by a different parity/mate argument.

The two small cases need no LP assumption: M(4,2) has 24 entries and every rectangle area <=4, so six row rectangles attain the lower bound. M(5,2) has 50 entries and every rectangle area <=6, as follows from the literal capacities, so at least nine rectangles are required. A6's explicit nine-rectangle partition with two paired-coordinate groups and singleton covers all ten literal rows exactly, as checked by its listed cases. The k=1 case is immediate from the identity positive block and d row rectangles.

Consequently the integral family theorem holds: d for min(k,q)=1, 6 at d=4,k=2, 9 at d=5,min(k,q)=2, and 2d for all d>=6,min(k,q)>=2. There is also the immediate hereditary corollary: every column-submatrix of an M(d,k) with full 2d binary rank has binary rank exactly its number of retained columns; otherwise adjoining the omitted columns as stars improves the full partition. This includes arbitrary mixtures of omitted positive and negative columns.

This review covers the integral theorem (not the general fractional formula or global Parnas upper bound). External priority and primary-source availability remain HOLD; no original-count change. Request a normal-agent independent review of the exact full-family proof, including its fractional formula, and the alternative direct proof and Lean certificates here.
