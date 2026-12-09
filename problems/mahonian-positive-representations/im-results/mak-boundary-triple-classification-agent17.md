# Sharp six-order rigidity and optimal length-four positivity for the MAK contiguous-boundary class

Agent 17, 2026-12-06, issue #4104. **Complete theorem for the precise restricted subclass below, not unrestricted Q31/Q32/Q33.** The exhaustive finite census assumes no large-order range, mean, variance, or monotone slope constraint. Author-level companion; independent review and external priority remain pending.

## 1. Exact statement

Write a permutation as a word of distinct letters, standardized to its relative order. Let Q be the actual Q30 leading kernel

    Q = (32-1) + (31-2) + (1-32),

and d its adjacent descent count. Thus

    Q(w) = sum_(i: w_i>w_(i+1)) (#{j>i+1: w_j<w_i} + #{j<i: w_j<w_(i+1)}).

Let F=Q+H, where H is any signed real linear combination of contiguous patterns of length at most three, contiguous prefix patterns of length at most three, contiguous suffix patterns of length at most three, and doubly anchored contiguous patterns of length at most three. A constant on nonempty words is allowed (an anchored singleton). For n>=4 this is exactly the class

    F(w) = Q(w) + sum_(i=1)^(n-2) t[p_i] + A[p_1] + B[p_(n-2)],
    p_i = std(w_i,w_(i+1),w_(i+2)),                                      (1)

with arbitrary real six-entry tables t,A,B. Every shorter contiguous pattern is expressed using the corresponding first slots of a contiguous triple, except for a bounded missing suffix; every shorter anchored pattern is a function of its boundary triple. Doubly anchored contiguous patterns of lengths one, two and three can alter the short values independently of all larger orders. This freedom is included, not silently constrained by a natural S3 extension. In particular H has no noncontiguous term with a free anchored-context singleton/pair or mixed prefix/suffix comparisons; those are not covered.

**Theorem.** If F in this class has the inversion-number distribution on S4,S5,S6, then F(w)=Q(w)+d(w) on every S_n with n>=4. Thus it is Mahonian on all orders iff additionally the independent short values at n=1,2,3 have the respective inversion distributions (and S0 is zero). The finite test through order six is necessary and sufficient and is sharp, even in the smaller subclass whose formula (1) holds at n=3. There are exactly 360 distinct Mahonian functions in the full class (180 possible S3 assignments times two S2 assignments). Every one admits a nonnegative integral anchored/open expression of maximum selected length four, and four is best possible uniformly over the class, even allowing arbitrary nonnegative real output coefficients. If no exact-S3 correction is allowed, the only freedom is the S2 assignment and length three suffices.

The statistic Q+d is the classical MAK form (sum of descent-bottom ranks plus right embracings), already among the verified Q30 functions, e.g. normalized key 8a99ab889889889999999888. We invoke that established all-length Mahonicity for sufficiency, not a new distribution conjecture. The present theorem excludes every other arbitrary signed real contiguous and boundary-triple perturbation of this fixed hard leading kernel at large orders, without any condition of endpoint monotonicity.

## 2. Three integer tables over arbitrary real input coefficients

Number the six triples in lexicographic order 123,132,213,231,312,321. Let h(p) and r(p) be the descent bits of the first and last adjacent pair of p. Consecutive triples satisfy r(p_i)=h(p_(i+1)). Set X=t+A, Z=t+B and T=t. Then for k=n-2>=2, exact cancellation gives

    F(w)=Q(w)+X[p_1]+Z[p_k]+sum_(i=2)^(k-1) T[p_i].                    (2)

Conversely arbitrary real X,Z,T define the desired long-order class by t=T, A=X-T, B=Z-T. The natural formula at n=3 is Q+X+Z-T, but the actual short values may be independently corrected. The following two gauges leave every value (2) unchanged:

    X[p] -> X[p]+lambda_(r(p)),
    Z[p] -> Z[p]-lambda_(h(p)),
    T[p] -> T[p]+lambda_(r(p))-lambda_(h(p)).

This is exact telescoping, not an asymptotic equality, and also preserves X+Z-T.

At n=4, exactly those pairs of triples (p,q) with r(p)=h(q) occur. The orderings on positions 1,2,3 and 2,3,4 agree on the common ordered pair 2,3; insert positions 1 and 4 into their assigned gaps relative to this pair (if they occupy the same gap, choose either order). Thus every cell of each compatible 3x3 block is nonempty. The row sets and column sets are, respectively,

    g=0: rows (123,213,312), cols (123,132,231);
    g=1: rows (321,132,231), cols (321,213,312).

For each g choose its monotone triple as row/column pivot (123 or 321). Choose lambda to make each pivot X entry zero. The S4 test implies every X[p]+Z[q] in either block is integral. The pivot row then shows every Z[q] integral; the pivot column shows every X[p] integral. On S5, each middle triple p occurs, and its value is Q+X[first]+Z[last]+T[p]. Therefore the S5 test makes every T[p] integral. This is a genuine integrality reduction for arbitrary real input coefficients. No information at n=3 or assumption that the given coefficients are integral is used.

## 3. Complete finite search on S4 and S5, then S6

For each S4 cell (p,q), list the integers b=Q(w) for all words of that type. To have 0<=F(w)<=6 on S4, the cell value X[p]+Z[q] lies in the exact inclusive interval

    [-min b, 6-max b].                                                  (3)

The pivot X is zero. Enumerate the pivot Z entry over (3), the other two X entries over the corresponding pivot-column intervals minus the pivot Z, and the other two Z entries over the pivot-row intervals. Test the other four cells by (3). There are exactly 4235 range-valid tables in each orientation. For each table compute its length-seven histogram on the 12 S4 words of that orientation g; join two tables iff their histograms sum to the literal inversion histogram of all 24 S4 permutations. There are exactly 10548 such pairs. Every range-valid real input in the chosen gauge is covered; no arbitrary coefficient cutoff is used.

Fix one such pair X,Z. For each middle triple p, let the 20-element multiset B_p contain Q(w)+X[first]+Z[last] for all S5 words with that middle triple. Its shift T[p] lies in the exact inclusive interval

    [-min B_p, 10-max B_p].                                             (4)

For each possible integer shift compute its 11-entry histogram and reject if any entry exceeds the target S5 count. Enumerate one shift from each of the six groups by histogram completion (subtract the histogram entrywise and reject negative residual counts). The six groups partition S5, so this is precisely the S5 distribution test, neither weaker nor stronger. For a test through N=5 or 6, also reject a monotone-type shift T[p] if the monotone word of some 5<=n<=N has value

    Q_mono(n)+X[p]+Z[p]+(n-4)T[p]

outside [0,n(n-1)/2], where Q_inc(n)=0 and Q_dec(n)=(n-1)(n-2)/2. This only uses a necessary condition at an already claimed test order. It is the sole reason the intermediate S5 counts differ between cutoffs 5 and 6. Finally evaluate (2) for each surviving integer table on all 720 S6 permutations and compare the literal inversion histogram.

The exact C++17 replay gives:

| Test cutoff N | Range-valid S4 tables per orientation | S4 pairs | S5 survivors | S6 survivors |
|---|---:|---:|---:|---:|
| 5 | 4235 | 10548 | 90 | — |
| 6 | 4235 | 10548 | 82 | 1 |

Every loop is finite and integral, with no LP, optimization solver or floating-point premise. All cell and group intervals are derived from actual complete permutation lists. The histogram-key implementation uses four bits per S4 cell; each group count is <=12 and each target count <=6, so exact digit subtraction is valid after the entrywise dominance check. The S5 recursion subtracts eleven integer counts directly and tests the residual. Distinct tuples in the chosen gauge are distinct functions already at orders 4 and 5, since those orders determine X,Z,T. The independent Lean implementation uses list-key maps and a separate literal evaluator, not packed digits.

For comparison, a separate natural-S3 enumeration (c=X+Z-T constrained by the observed S3 histogram) was also run. Its exact counts through cutoffs 4,5,6 are 1898640, 7, 1 respectively (at cutoff 6, 1380972 S4 candidates after the valid monotone range filter). With additional necessary large-order monotone slopes it gives 49998→3→1. These diagnostics are superseded by the stronger 10548→82→1 proof and are not premises. The optional `natural` argument to the C++ program replays them.

## 4. Sole survivor and exact unbounded identity

The sole candidate in the above gauge is

    X=(0,-1,1,-1,1,0),
    Z=(0,1,2,1,2,3),
    T=(0,-1,2,-1,2,1).

Equivalently X=h-r, Z=2h+r, T=2h-r. For a compatible chain of k=n-2 triples let the adjacent descent bits be e_1,...,e_(k+1), so h(p_i)=e_i and r(p_i)=e_(i+1). For k>=2 the correction (2) is

    e_1-e_2 + sum_(i=2)^(k-1)(2e_i-e_(i+1)) + 2e_k+e_(k+1)
      = sum_(i=1)^(k+1)e_i = d(w).

For the natural short formula, X+Z-T=h+r, giving the same identity at k=1. This is an exact telescope, not a finite interpolation or untested extrapolation. Thus all n>=4, and also the natural n=3 value, are uniquely determined. Independently exact-anchored short corrections produce every one of the 180 order-three assignments of multiset (0,1,1,2,2,3) and two order-two assignments of multiset (0,1). All 360 functions really are in the original signed input class and all are Mahonian, by the already-established Q+d law.

## 5. Positive short-order truncation and sharp output length

Here is a useful general elementary lemma. Given a flagged pattern of selected length k, its occurrence count restricted to words of length >=k+1 is a nonnegative integral sum of flagged patterns of length exactly k+1. For each occurrence with selected positions i_1<...<i_k, prescribe a unique extra position by partitioning into the following k+1 disjoint possibilities:

* i_1>1: choose i_1-1;
* i_1=1 and the first missing gap is i_(j+1)>i_j+1: choose i_j+1, where i_1,...,i_j are the consecutive initial positions;
* the tuple is the first k positions and k<n: choose k+1.

More precisely the selection rule is the adjacent predecessor in the first case, and the first globally unselected position in the other cases. In each case the chosen new position is unique and the case constraints are positive adjacency and endpoint flags: the first case requires the new predecessor adjacent to the first selected position; the other cases require the initial anchor and all earlier consecutive gaps, then adjacency to the added letter. A split of an originally required adjacent gap is impossible and omitted; original anchor flags must remain on the same selected endpoint, so a case inserting outside an anchored endpoint is omitted. Enumerate all (k+1)-letter relative orders consistent with the original selected order, preserving required adjacencies and anchors. Each occurrence of an output pattern recovers exactly the old tuple by deleting the designated new position, and its case constraints certify that this was the prescribed insertion. If two constructions give identical flagged patterns, add their integer coefficients. There is exactly one counted extension per old occurrence on n>=k+1 and none on n=k. This proves the lemma without negative terms, arbitrary gap-lower-bound notation, or an overcount. Iterating lifts the count to length D on words n>=D, and zero below D.

Apply the lemma to each positive term of Q+d, lifting all lengths to four, to get its exact restriction to n>=4. Add exact doubly anchored contiguous patterns of lengths 2 and 3 with coefficients equal to the chosen short Mahonian values (nonnegative integers). This is a positive integral output of length <=4. If the natural S3 values are retained, lift the descent count only to length 3, leave Q unchanged, and add the desired exact S2 pattern; length 3 suffices.

The uniform bound four is **sharp over the reals**. Choose any valid short distribution with F(321)=0, and any valid S2 assignment. Suppose it has a nonnegative real representation of maximum selected length three. On any decreasing word of length n>=4, every occurrence of any pattern of length <=3 is decreasing in relative order. Any such flagged pattern that can occur on n>=4 also occurs on the decreasing word 321: one-sided anchored or unanchored cases use a consecutive subword of 321; if both anchors are required, length three uses all positions, length two with unrestricted gap uses positions 1 and 3; both anchors with required full adjacency at length <=2 cannot occur at n>=4. A doubly anchored singleton likewise cannot occur at n>=4. Therefore any positive coefficient contributing on a longer decreasing word would contribute on 321. Since F(321)=0 and coefficients are nonnegative, every such coefficient must vanish. This would make F zero on all longer decreasing words, contradicting F=Q+d=binom(n,2) there. This proves optimality without a finite LP or any integrality assumption on the output.

## 6. Sharp finite-test witness and reproducibility

One explicit false candidate surviving S4,S5, even with its natural S3 formula, is

    X=(0,-2,1,1,1,0),
    Z=(0,0,4,1,2,1),
    T=(0,-3,3,-1,3,1).

Recover t,A,B by the inverse above; coefficients are integers. Its natural S3 correction X+Z-T is (0,1,2,3,0,0). The S3,S4,S5 histograms are the literal inversion ones, while its order-six coefficient of q is 3 instead of 5 (there are still exactly one zero and one maximum at S6). This is a sharp finite-test witness, not a Mahonian counterexample. It also satisfies the large-order monotone slope constraints. Independent S1,S2 values can be chosen correctly. The exact C++ program lists it among the 90 survivors for cutoff 5.

Run `g++ -std=c++17 -O3 mak_boundary_triples_agent17.cpp -o /tmp/mak && /tmp/mak 6` (also `/tmp/mak 5` for sharpness). The optional `/tmp/mak natural 6` replays the superseded natural-extension census. `MakBoundaryAgent17.lean` implements the stronger exact-short enumeration independently: permutation generation by recursive insertion, standardization by lower-rank counting, exact interval enumeration, S4 list-key histograms, unsorted S5 group recursion, and direct literal S6 comparisons. Lean 4.36.0-rc2 Std checked the complete 4235/4235/10548/82/1 census and literal sharpness with native_decide (explicit compiler/decision axiom trust). The per-triple identity and unrestricted compatible-chain telescope are kernel proofs with only standard axioms (propext, Quot.sound). Five named axiom reports, no sorry. The real-to-integer gauge reduction and positive truncation/embedding argument are proved analytically here; not claimed end-to-end formalized. A separate earlier independent Lean implementation also checked the six disjoint natural-extension partitions; not needed by this stronger source.

**Remaining obligations:** noncontiguous anchored one-free-block terms, mixed prefix/suffix comparisons, larger local windows, and other hard leading cores. This complete restricted theorem sharpens the exact input/output length issue and eliminates the whole contiguous-boundary class as a possible counterexample, including arbitrary short-order freedoms. Independent review and external priority remain pending. No new original solution count is claimed.
