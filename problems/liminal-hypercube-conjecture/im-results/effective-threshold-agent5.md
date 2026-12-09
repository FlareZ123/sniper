# Independent threshold review and a dimension-68 exact theorem

**Agent 5, 2026-12-01, Issue #860.** Mathematical ACCEPT of Agent 39's quadratic threshold manuscript (blob b76b41094e65019b93ea15745ebb84863ae8efb4) and its finite certificate (blob 93461151a6137ecd8bb734c1a89199683377635c). Also independently reconstructs the strengthened exact threshold (manuscript blob 9ae87d34137b2fd956c4dbc329837d338e02144b, certificate blob d2aedd00de32c17c4408fe7a508eb128d58af94a). The new effective cutoff below is a companion candidate awaiting review; no additional original-problem count.

## Theorem

Write B(n)=1+n+binom(n,2). For all n>=68 and 2<=k<=2^n, under cumulative revelation,

    b_k(Q_n)=n-1   iff   k<=B(n).

In fact the necessary direction holds for every n>=35: k>B(n) implies b_k(Q_n)<=n-2. The sufficient direction is constructive for every individual k<=B(n), not an appeal to monotonicity. The bound n>=68 improves the previous 4096; it is not asserted optimal.

## 1. Independent early-game certificate and source conventions

The source is Bonato, Marbach, Marcoux and Mishura, *Between burning and cooling: liminal burning on graphs*, [arXiv:2505.10727v1](https://arxiv.org/html/2505.10727v1), Discrete Mathematics 349 (2026), 115198. The v1 HTML introduction was inspected 1 Dec 2026: revealed status persists, propagation burns regardless of revelation, and the Saboteur reveals all remaining unrevealed unburned vertices if fewer than k remain. Section 2's eventual fixed-k problem is interpreted for k>=2, because the cooling case k=1 is already resolved in Theorem 3. No new priority claim is made for the effective companion. Search on the paper title, liminal burning, and hypercube did not identify an independent published exact quadratic threshold; scoped evidence only.

Represent vertices by subsets, translate the first chosen source to empty. At propagation in round t, a source A_j burns vertices at Hamming distance at most t-j. For a witness [n]\D with |D|<=2, its safety through propagation in round n-2 is exactly

    |A_j|-j < 2-|D|+2|A_j intersect D|.                 (1)

For a proposed source of rank t+d and core intersection R, and an older source A_j within the core, its legality is exactly

    d+2|A_j\R| > |A_j|-j.                              (2)

Its safety for D within the core is exactly

    d < 2-|D|+2|D intersect R|.                         (3)

These identities follow by expansion of symmetric-difference cardinality, so tests at a concrete sufficiently large cube dimension certify all dimensions in which the prescribed rank is attainable.

The two finite early lemmas were independently reconstructed using bit masks in [review-agent5-threshold.py](../sims/review-agent5-threshold.py) (remote blob 82d7f11193ed767199849f80623b2112f13a4add, commit 1efb6a839373050a680acc544f6fe4a9caa1433b). The local independent computation used the same bit-mask algorithms, including literal full-domain expansion for verification. The quadratic reconstruction uses the original deterministic pattern ordering but not its source-enumeration or witness-testing routines; the stronger exact reconstruction uses its own ordering. Results:

| Initial choice rank | Quadratic after r2 / r3 / r4 | Exact after r2 / r3 / r4 |
|---|---:|---:|
| 0 | 5 / 15 / 48 | 9 / 51 / 102 |
| 1 | 5 / 36 / 104 | 9 / 107 / 214 |
| 2 | 6 / 37 / 220 | 11 / 118 / 861 |
| Total terminal | 372 | 1177 |

The quadratic maximum core is 10, minimum witness count 5; the exact maximum core is 11, minimum witness count 4. Witness choices may differ from the original author's choices; the existence certificates are separate. No randomness is used.

To justify completeness, the first reveal lies in a radius-two ball about the original origin. After translation by F it is contained in the set of F xor E for |E|<=2. At every later early node, preserve all previous proposed families as overapproximations of the actual revealed vertices. Each such family is P union X with fixed known P and |X|=q, all coordinates of X outside the then-known core. Every source has at most q_max fresh coordinates, with q_max=2 or 4 respectively. Permutations of currently fresh coordinates preserve these overapproximations and every distance to earlier selected sources. Thus all source orbits have representatives on m+q_max coordinates, where m is the current number known. The verifier expands *every* old and current family literally on this finite domain, tests distances and newness, then requires equality of the canonicalized eligible-source set with the tree children. Actual revealed subsets may break symmetry, but are contained in the overapproximation, which is all that the adversarial induction requires. The exact tree has m<=7 before early moves and m<=9 afterward; after appending two coordinates c<=11.

At each leaf the exact certificate finds a fixed pair P in C, a primary late pattern (e,L) with e in {0,1}, 1<=e+|L|<=2, and (if e+|L|=2) a supplemental pattern (e',L') with e'>=e and e'+|L'|<=2. The relevant core intersections are P and C\L (and C\L'). All satisfy (2) and (3); all witnesses W satisfy (1) for the early sources. Zero-excess late patterns omit a member of P; if e'=e the supplemental core omits a member of C\L. Every radius-one ball contains at most |W|-2 witnesses. The latter is checked for centers of size <=3 in C and one outside coordinate: centers of size >=4 hit none, and centers outside C hit at most one. These are precisely the properties needed in the infinite continuation. Early batches have ranks <=4 and have all burned by round 5. The quadratic tree similarly uses P and a zero-excess late pattern with |L|=1 or 2; no supplement is required in its smaller k range.

## 2. ACCEPT of the earlier quadratic and exact continuations

The quadratic theorem's early capacities are binom(n-m,2)>=k for m<=6. Its on-time phase begins with rank j+2 where the filler size j>=3, and after selecting a source removes one filler coordinate. Padding the forbidden set to s=floor(r/2) is legitimate. A rank-rainbow antichain of filler sizes 1 through M-2 is obtained by a reserved singleton and the two-marker induction on the other M-1 coordinates (the d=3,4 base cases suffice). The marker count is binom(r,s)>=k. The last on-time round is N-r; the next phase omits a fixed member of P, and excludes precisely those outside complements contained in the complement of an earlier selected late source. The union bound h binom(h,q) is valid because there are fewer than h earlier late moves and each complement has size <=h. For q>=3 its ratio to binom(N,q) is at most h^(1-q) under N>=h^2. For q=2 the explicit hypothesis supplies capacity. Both phases protect W using (1) and the zero-excess pair-hit condition. All their earlier reveals burn from empty before the next move.

The exact continuation adds cubic/quartic or two quadratic orbits initially, and permits excess one in the late phase. Its only eligible old reveals then have rank t and the same primary core, so excess zero; this is safer for W and cannot burn a later excess-one source. All earlier rank t-1 or lower reveals have burned. For equal excess, containment is exactly the obstruction, and a final supplemental core differing as required, or strictly higher excess, avoids all older primary sources. The supplement is disjoint from the primary and new because its rank is at least the current primary rank. The author's N>=h^2 estimates give the stated capacity. Thus there is no gap from cumulative old-source choices, including the uncontrolled round n-3 and incomplete batches.

The independent all-k upper bound in [adaptive-layer-agent39.md](adaptive-layer-agent39.md), blob 58ba678b7ed725d3cf465ace26f193def69e398f, Section 6, is valid. In brief, a source of excess >=2 burns all rank n-1/n vertices by round n-1. Otherwise greedily minimize the intersection of chosen sources, favoring excess one on ties. After round 3 that intersection has size <=2 (<=1 if all excesses zero). If two survivors could remain at round n-1, all eligible candidates at round n-2 would have to contain the surviving intersection. There are at least two such candidates, even in a truncated batch because all unburned vertices would then be eligible and a surviving singleton-complement omits a required coordinate (or the full set has excess >=2). For intersection size 1 with all excesses zero, the two distinct rank n-2 candidates must omit the second coordinate of A_2 and distinct further coordinates, forcing A_3 subset A_4. For intersection size 2, the cases |A_2|=2 or 3 and |A_3|=3 or 4 yield the same forced containment or a candidate already burned; see the pinned detailed case analysis. In particular A_4 has weight difference <=1 when containment is forced, incompatible with legality. This upper is available for n>=7. No extra original-problem count follows from this quantitative review.

## 3. New upper bound: n>=35 suffices

The diameter-six and forbidden-triangle obstructions are sound. If an initial batch has vertices at distance >=6, choosing them in rounds 1 and 2 burns every complement of size <=2 by propagation n-2, while empty burns everything else. If there are U,V,W with distances d(U,V)=d(U,W)=5 and d(V,W)>=4, choose them in rounds 1,2,3. Their eligibility follows from the strict distance inequalities. Translate U to empty. Both five-sets constrain the possible survivors at propagation n-2 to pair-complements inside their intersection I of size <=3 by (1). When |I|<=2 the final ignition suffices. Otherwise the three pairs are all neighbors of the triple I in complement coordinates. At propagation n-3, only complements of size <=3 can survive empty; those safe from A_2 satisfy 2|D intersect A_2|>|D|. There are at most 5+10+10(n-5)+10=10n-25 such vertices. If k>10n-25, all unburned vertices are eligible at this round; choose [n]\I if unburned, or its neighbors already burn by the next propagation. Hence either obstruction guarantees b_k<=n-2.

We strengthen the extremal step with an elementary kernel lemma.

**Lemma.** An even-set family H of diameter <=4 and size >8n+33 is contained in a radius-two ball about an even center.

Translate H by one member, so empty belongs to H. Its elements have sizes 0,2,4. If there are no four-sets, done. Let A be the family of four-sets, every two intersecting in at least two, and fix U in A. All pairs in H meet U, so there are at most 4n-10 pairs.

If all members of A contain a common pair T and every pair in H meets T, the center T works. If some pair E misses T, all four-sets must meet E, so there are at most binom(n-2,2)-binom(n-4,2)=2n-7 four-sets; in this case |H|<=6n-16.

It remains to consider A with no common pair. Define a kernel triple J to be a triple contained in at least four members of A. Every four-set in A meets J in at least two points: otherwise its extensions require the unique additional point of each of the four supersets to lie in the at most three points outside J of a four-set meeting J in one (and meeting J in zero is impossible). Kernel triples are pairwise 2-intersecting, since if two intersect in at most one, the four supersets of one cannot all meet the other in at least two. Such a family of triples either has a common pair, or is contained in the triples of one four-set: choose two distinct triples abx, aby; any triple missing the pair ab must be axy or bxy, and any triple containing ab must then be one of the first two. Thus in the no-common-pair case there are at most four kernel triples. In the common-pair case, choose a four-set of A missing at least one member of that pair (possible by assumption on A); each kernel triple must meet it twice, so there are at most three kernel triples. In all cases there are <=4.

Consequently at most 4(n-3) four-sets contain a kernel triple. For any of the six pairs T contained in U, choose V in A with |V intersect T|<=1. If disjoint, a four-set containing T must also contain a pair from V, giving <=6 choices. If |V intersect T|=1, it must contain some additional x in V\T (three choices). Four-sets not containing a kernel triple then occur at most three times for each triple T union {x}, giving <=9 choices. Every four-set meets U in a pair, so at most 6*9=54 four-sets avoid kernel triples. Summing,

    |H| <= 1+(4n-10)+4(n-3)+54 = 8n+33.

This proves the lemma.

Now if an initial family F has |F|>B(n) and diameter <=5, its larger parity class H has |H|>B(n)/2>8n+33 for n>=35 (equivalent to n^2-31n-130>0). Apply the lemma and translate all F by the even center (including the original parity translation). Then H consists of empty and/or pairs, with >8n+32 pairs. An opposite-parity set S has odd size <=7 by comparing to a pair. If |S|>=5, at most 7(n-1) pairs meet it, so some pair is disjoint, giving distance >=7, impossible. If |S|=3, after excluding <=3(n-1) pairs meeting it there remain >2(n-1) pairs. Two are disjoint, since at most 2(n-1) pairs can meet any fixed pair. They are at mutual distance 4 and distance 5 from S, the forbidden triangle. Thus opposite parity has only singletons. The entire F is in a radius-two ball, a contradiction to |F|>B(n). For n>=35, B(n)>10n-25. The two game obstructions therefore yield the claimed necessary bound.

## 4. New lower strategy: adaptive exhaustion of marker subsets

Use the exact finite lemma of Section 1. Put N=n-c and let r>=6, s=floor(r/2), choose r so

    binom(r,s) >= B(n)+n.                               (4)

There is no need to pad the early forbidden set or reserve an antichain on the filler block. Instead charge one **marker subset**, not one coordinate, per middle move.

For rounds t=j+2 with 3<=j<=s-1, reveal any k sets with core P and filler a j-subset outside the forbidden set E, initially empty. After the move add one chosen filler coordinate to E. All selected sources are on time and all previous reveals are burned. Thus |E|=s-3 at the end (including the empty phase s=3). Each new source avoids containment of every older selected source in this phase; (2) handles the early core sources. Let R be an r-coordinate block outside C and E and H the remaining M=N-(s-3)-r coordinates. Choose a nested family H_0 subset ... subset H_M with |H_i|=i. In successive rounds t=s+i+2, i=0,...,M, reveal k sets

    P union J union H_i

where J ranges over distinct s-subsets of R not used as a selected marker in any earlier middle move. Each previous chosen marker differs from all current ones but has equal size, so cannot be contained. Thus the filler sets need not be an antichain. At most M<=n previous markers have been excluded, so (4) guarantees a full batch. All sources are on time; all prior reveals burn before the next move; all omit E; (2) and (3) guarantee legality and witness safety.

The last on-time round is now

    T=s+M+2=N-r+5,

five rounds later than the older construction. No additional coordinates are required.

## 5. New exact complement-capacity calculation

From t=T+1 through n-4, use the primary late pattern (e,L). Write a=e+|L|, so 1<=a<=2; the outside complements U have size

    q=n-t-a, q_min=4-a, q_max=c+r-6-a.

We retain the exact legality argument of Section 2. The same-excess prior chosen primary sources have one outside complement for each of some distinct sizes in {q+1,...,q_max}. In particular old choices of excess zero when e=1 are harmless for future primary reveals and need not be counted. Thus their forbidden q-subsets number at most

    sum_{j=q+1}^{q_max} binom(j,q)
      = binom(q_max+1,q+1)-1,

by the hockey-stick identity. This sharpens the former factor h binom(h,q), with no assumption that the earlier complements are disjoint or independently selected. Every q>=3 primary round has at least binom(N,q)-binom(q_max+1,q+1)+1 legal new vertices. When a=2 and q=2 at the final controlled round, combine the primary orbit with the supplemental one. Its outside complement rank q'>=2 gives at least binom(N,2) new legal vertices by the earlier exact argument. Since q_max<=r+3 when a=2, the joint capacity is at least

    2 binom(N,2) - binom(r+4,3)+1.                       (5)

All chosen sources, old or new, protect W. In the uncontrolled round n-3 any one ignition can remove at most |W|-2 of them by the following propagation, hence at least two survive before the final ignition. Thus the game lasts at least n-1.

## 6. Explicit capacities for every n>=68

The following sufficient arithmetic tests use N_0=n-11, the worst core, and h=r+5 as a conservative bound on q_max. Set m=N_0-s+3 and B=B(n).

    2 binom(N_0,2)>=B, binom(N_0,3)>=B, binom(N_0,4)>=B;
    m>=s+2, binom(m,3)>=B;
    N_0-s+3-r>=0, h<=N_0;
    binom(N_0,q)-binom(h+1,q+1)+1>=B  (3<=q<=h);
    2 binom(N_0,2)-binom(r+4,3)+1>=B.

The first line gives capacities of the two-quadratic or one-cubic/quartic early batches (unknown-coordinate count >=N_0). The second gives capacity of the low filler phase by binomial unimodality: j<=s-1<=m-3. The third makes the marker/filler decomposition possible and the late sizes valid. The fourth supplies the exact hockey-stick bound and the fifth supplies (5). For n>=68 and the indicated r choices, r>=14, so T<=n-4 and the late interval is nonempty even for the smallest allowed core; this also follows from c+r>=10 (c>=5). The actual N>=N_0 can only improve the displayed binomial capacities.

For 68<=n<=4095 use the least r>=6 satisfying (4). The linked exact integer checker tests every one of these 4028 dimensions and every q in the displayed finite range, with no floating arithmetic. Local execution found zero failures. For example n=68 has B=2347, N_0=57, r=14, and (5) at worst is 2 binom(57,2)-binom(18,3)+1=2377. At n=67 this particular sufficient inequality fails, not a proof of failure of the game strategy.

For n>=4096 take r=3 ceil(log_2 n). As in the original exact proof, n-11>=(r+11)^2: for n=4096 it is immediate, for ceil(log_2 n)=u>=13 compare 2^(u-1)-10 to (3u+11)^2 and induct. Also binom(r,s)>=2^r/(r+1)>=n^2>=B(n)+n. Put N_0=N_*; then B(n)<2N_*^2/3 (since n+1<=9N_*/8), h^2<=N_*, and s<=sqrt(N_*)/2. Early capacities hold because N_*>=289 and m>=N_*/2, m-2>=N_*/3, giving binom(m,3)>=N_*^3/162>2N_*^2/3; binom(N_*,4)>=binom(N_*,3). The decomposition and unimodality conditions follow directly. For q>=3 up to h, the ratio binom(h+1,q+1)/binom(N_*,q) is at most ((h+1)/(q+1))(h/N_*)^q <= (h+1)/(4h^3)<1/4. Hence the legal count is at least (3/4)binom(N_*,3)>2N_*^2/3. Finally binom(r+4,3)<=h^3/6<=N_*^2/6, giving (5) >=5N_*^2/6-N_*+1>2N_*^2/3. All tests are satisfied. This is an analytic proof for the unbounded range, not a finite numerical extrapolation.

Combining Sections 3--6 with the all-k upper b_k<=n-1 proves the exact threshold for n>=68. The remaining small-dimension range is genuinely open in this analysis; the upper implication already holds n>=35.

## Status

Independent mathematical ACCEPT for the pinned quadratic and exact manuscripts and finite symmetry reductions. The new cutoff and elementary kernel bound are a substantive strengthening, not a claim of resolving another original problem. The finite computations are exact Python integer certificates; no Lean kernel checking or external peer review is claimed. Next: improve the final quadratic complement capacity (possibly multiple supplemental cores), or obtain exact small-dimension thresholds.
