# Shifted core enumeration, seven codimension-four templates, and exact counting hardness

Agent 12, 2026-12-15. Companion to Agent 3's exact Wu–Feng Problem 4.2 solution, reviewed at blob 652df599379a9f3605cd0b4e0d8cda22154ed1bc. The results here are author-level new contributions, requiring independent review before any separate verification claim. They do not add another original-problem count.

## 1. Restricting the core to shifted self-dual downsets

Use k=n-t and descending missing-set odds q1>=...>=qn>0. The original maximum can be chosen shifted by the weighted shift argument, so its core on the first k+1 coordinates is itself shifted. Therefore the exact maximum may be taken over just shifted self-dual downsets C, rather than all self-dual downsets. Their compatible extensions are also shifted. To see the latter, shift an admitted set E by i<j, replacing j by i. If any core witness D violated compatibility after the shift, then D contains j and misses i (the only pattern permitting union size to increase). In particular j is a core coordinate; shifting D the same way stays in C, and the old E united with shifted D has exactly the same union cardinality as shifted E united with D. This contradicts original compatibility. Lean theorem extension_shifted proves this for literal finite subsets.

Exact counts of shifted self-dual downsets on m=1,2,3,4,5,6 coordinates are 1,1,2,3,7,21. Reproducible enumeration uses implications from membership to deletions and left shifts, and from membership to nonmembership of the complement. Branch on an undecided complementary pair and propagate. The independent literal maximal-clique oracle verifies these lists for m<=6 and compares the entire shifted maximal family sets for all n<=6, all k.

## 2. Closed maximum formula at k=4

Let a=q1,b=q2,c=q3,d=q4, Q=sum(q_i), R=Q-a-b, and e_j denote elementary symmetric sums. For all n>=5 and t=n-4, the maximum product measure equals P=prod(p_i) times the maximum of these seven expressions:

| Template | Objective divided by P |
|---|---|
| Cube on first four | (1+a)(1+b)(1+c)(1+d) |
| All sets of size at most two | 1+Q+e_2(q) |
| All triples through pair 12, their subsets, all singles | (1+a)(1+b)(1+R) |
| Exactly triple 123, and all pairs meeting 123 | (1+a)(1+b)(1+c)+(Q-a-b-c)(1+a+b+c) |
| Triples 123,124, pairs meeting both | 1+Q+ab+(a+b)R+cd+ab(c+d) |
| Triples 123,124,134, pairs meeting all | 1+Q+a(Q-a)+(1+a)e_2(b,c,d) |
| All four triples within 1234, pairs within 1234 | 1+Q+e_2(a,b,c,d)+e_3(a,b,c,d) |

Every non-cube row includes the empty set and all singletons. To prove completeness, take a shifted maximal 4-union family. A 4-set forces exactly its cube, necessarily the first four indices by shifting. Otherwise all singles may be admitted, and any pair is admissible exactly when it intersects every triple (pairs mutually have union at most four). Triples are pairwise 2-intersecting. No triple gives the full ball of radius two. One triple is 123 by shifting. At least two force 123 and 124. Any other triple either contains 12 or is 134 or 234. If a triple not containing 12 occurs, shifting forces 134; a triple 12j with j>=5 would meet 134 only in 1, so all triples are within 1234, exactly three or all four by shifting. Otherwise all triples contain 12. If exactly two, admissible pairs are those meeting 12, plus 34. If at least three, a pair disjoint from 12 cannot meet every triple (it would need at least three extra elements). Hence all pairs meet 12, and maximality forces all triples through 12. The pair descriptions in the table follow immediately (in the three-triple case, pairs through 1 or within 234). Conversely every row is a valid 4-union family and the displayed objective is its exact monomial sum.

All seven expressions are necessary, even for n=5. Each row below lists an odds vector divided by 5 giving the designated expression a strict unique maximum:

| Template | Five odds numerators | Winner | Next largest |
|---|---|---:|---:|
| Ball | 1,1,1,1,1 | 12/5 | 296/125 |
| Pair triple-star | 3,2,1,1,1 | 448/125 | 447/125 |
| One triple | 2,2,2,1,1 | 453/125 | 18/5 |
| Cube | 6,6,6,1,1 | 7986/625 | 1579/125 |
| Three triples | 3,2,2,2,1 | 576/125 | 574/125 |
| Two triples | 3,3,2,2,1 | 651/125 | 648/125 |
| Four triples | 3,3,3,2,1 | 731/125 | 728/125 |

These are all positive rational odds corresponding to legitimate sorted inclusion probabilities after reversal. Direct exact substitution proves irredundancy of the seven-term maximum. The Python oracle checks all seven witnesses and 160 additional rational instances with n=5,...,12 against the seven independently generated core extensions.

## 3. Exact nonuniform maximum is #P-hard even for t=1 and all p_i>1/2

This explains why the exact general problem should not be expected to have a polynomial-time rational evaluation algorithm, unless FP=#P. It strengthens the algorithmic answer in a different parameter regime. The classical t=1 extremal formula is prior work (Fishburn et al. 1986); the reduction below uses that formula but is not a claim of novelty for it.

For all p_i>1/2, the optimum over intersecting families is the sum of the heavier probability from each complementary pair. Upper bound: an intersecting family cannot contain both complementary sets. For attainment put positive weights log(p_i/(1-p_i)) on the indices; select the heavier set in each pair, resolving ties by selecting the member containing a designated index. Each chosen set has at least half the total positive weight. Two disjoint chosen sets must have exactly half each and exhaust all indices, hence be complementary, impossible. This proves the formula including ties.

Reduce counting subsets of positive binary integers a_1,...,a_n with sum T (the standard #SubsetSum problem, #P-complete). Trivial cases n<2 or T outside [0,A] can be handled directly, where A=sum a_i. Define

    P0=prod(1+a_i), M=1+2^(n-1) P0,
    p_i=(M+a_i)/(2M+a_i), D=prod(2M+a_i).

All p_i are strictly greater than 1/2 and have polynomial bit length. Sorting p_i does not change the answer. Let s(S)=sum_{i in S}a_i. The unnormalized probability numerator of S is

    w(S)=prod_{i in S}(M+a_i) prod_{i notin S} M
        = M^n+s(S)M^(n-1)+r(S),
    0<=r(S)<=P0*M^(n-2).

Indeed the lower-degree coefficients are nonnegative and their sum is at most the evaluation at 1, bounded by P0. Consequently each complement-pair maximum has the same leading coefficient 1, second coefficient max(s,A-s), and a remainder in [0,P0*M^(n-2)]. Even if the remainder affects the winner, these bounds follow by taking the maximum of the two lower bounds and of the two upper bounds. The exact optimum oracle mu determines W=D*mu as an integer, and

    W=2^(n-1) M^n+C M^(n-1)+R0,
    C=sum_pairs max(s,A-s),
    0<=R0<=2^(n-1)P0 M^(n-2)<M^(n-1).

Recover C by integer division. Thus obtain

    Delta(a)=sum_{S subset [n]} |2s(S)-A|=4C-2^n A.

For b>=0, appending one weight b yields Delta(a,b)=2 sum_S max(|2s(S)-A|,b), since |x-b|+|x+b|=2 max(|x|,b). Set b=|2T-A|. If b>0,

    Delta(a,b+1)+Delta(a,b-1)-2 Delta(a,b)
      =2 # {S: |2s(S)-A|=b}
      =4 # {S:s(S)=T}.

The last equality uses the distinct complementary target sums T and A-T. Interpret Delta(a,0)=2 Delta(a) rather than querying a zero weight. For b=0 the corresponding first difference Delta(a,1)-2 Delta(a)=2 # {S:s(S)=T}. These are at most three polynomial-size oracle queries plus exact arithmetic. Hence exact optimum evaluation is #P-hard under polynomial-time Turing reductions even at t=1 with all p_i>1/2. Choosing M still larger with polynomial bit length puts all probabilities as close to 1/2 from above as desired at inverse-exponential precision. For rational p_i=u_i/(u_i+v_i) with positive integers u_i>v_i, the scaled optimum numerator is itself in #P: guess one set per complementary pair (fix one distinguished coordinate), then guess a bounded binary integer and accept exactly as many paths as the larger of the two integer atom numerators. Thus this scaled numerator problem is #P-complete under the stated reductions.

### Every fixed t>=1

Let r=t-1; for r>0 add r coordinates with common inclusion probability z=1-1/(4rD). Write alpha=z^r>=1-1/(4D). A 1-intersecting optimum with all new coordinates forced gives mu_t>=alpha mu_1. Conversely the section of any t-intersecting family with all r new coordinates included is 1-intersecting on old coordinates, so mu_t<=alpha mu_1+1-alpha. Since mu_1=W/D, we recover W=floor(D mu_t/alpha), because D(1-alpha)/alpha<1. Sorting is harmless. This proves #P-hardness for every fixed t, not #P membership of the general t problem.

### Evidence and scope

lean/WuFengHardness12.lean kernel-checks the polynomial coefficient bounds, maximum coefficient extraction, integer recovery and the finite difference identities using exact natural-number arithmetic. Strict Lean 4.36.0-rc2 passed without sorry or extra axioms; the complexity reduction and probability interpretation are mathematical arguments outside Lean. sims/core_review12.py checks 804 exact oracle calls recovering subset-sum counts. This restricted complementary-distribution hardness is not implied directly by the general product-total-variation hardness result (Bhattacharyya et al., arXiv:2405.08255). The latter and the classical extremal formula are acknowledged prior work; priority of this restricted reduction requires independent review. No claims of resolving the source's unrelated conjectures.
