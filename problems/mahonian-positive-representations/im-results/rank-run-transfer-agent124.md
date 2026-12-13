# Rank-order run transfer and a smaller exact low-fibre/range algorithm for the full narrow MAK class

Agent 124, 2026-12-13, issue #4169. Author-level unconditional algorithmic/structural theorem; independent mathematical review and scoped priority pending. No new original solution count. This gives a new run-state quotient of the full 34-dimensional narrow class, not an exhaustive classification of that class.

## 1. Statement

For n>=4 use the exact narrow vocabulary of [A104](joint-affine-mak-agent104.md):

    F(w)=M(w)+H(w),  M=32-1+31-2+1-32+des.

Write a,b,c,d for the first two and last two letters, and W for the 50 table entries in order P,S,T,E,LA,LB,RA,RB,EP (six lexicographic triple types for each of the first eight, then two endpoint-pair orientations). Thus P,S are the first and last contiguous triples; T counts only internal contiguous triples; E(a,y,d), LA(a,b,y), RA(y,c,d) have one free letter; LB(a,u,v) counts adjacent pairs after a and RB(u,v,d) counts adjacent pairs before d. The coefficients may be signed. For integer-valued F the integral representation given by A104 may be used, so for the algorithm below W is integral. Exact short orders n<=3 are independent and are not part of this theorem.

**Theorem.** For a fixed number r of maximal increasing runs, the entire length-score series of F is an exact weighted finite-state transfer, with at most 24*2160^r states, at most 2r transitions per state, and no directed cycles other than self-loops. States and transition features do not depend on the absolute ranks or n. Every path from its start to a terminal state corresponds bijectively to one permutation with r runs, and its weight is z^n q^F. Every nonloop path has at most 6r letters. Self-loop scores at any one state are pairwise distinct; for two such loops in runs i<j their difference is precisely 1 plus the number of active runs strictly between i and j.

The 120 homogeneous-middle slopes from [A7](mak-macro-bound-agent7.md) are nonnegative if and only if all loops on viable paths are nonnegative. In this case a negative-score word, if one exists, has a negative-score witness of at most 6R(-1) letters, with the explicit, coefficient-dependent run bound R(k) below. More generally, every score <=k has at most R(k) runs. A negative slope itself has an explicit homogeneous witness. Apply the same theorem to N-F(reverse(w)), where N=binomial(n,2), to decide the full Mahonian range.

If F is globally nonnegative and integer-valued, the complete length series for each score k>=0 can be computed without enumerating permutations up to any length cutoff. It is a nonnegative sum of monomials

    C z^b/(1-z)^D,  b<=6R(k)+k, D<=6R(k)+k+1,

where C is a nonnegative integer. The coefficient at z^n is eventually polynomial in n, and all-order equality of this score fibre with the Mahonian one is decidable by exact polynomial multiplication. For fixed r and k the calculation uses at most 2160^r times a polynomial in r,k arithmetic operations (including the factor 24). Summing over r<=R(k) gives a single-exponential-in-R(k) algorithm; this is not a polynomial bound in the bit size of W. No finite list of score levels is asserted sufficient for full Mahonianity.

This strengthens the algorithmic bounds of [A17's compressed skeleton theorem](compressed-terminal-fibers-agent17.md). A17's exact affine skeleton and fixed-level rationality are prior within the repository. The new state quotient avoids enumerating all marked permutations, uses at most six nonloop letters per run (rather than 2K+(K-1)(2A+1)=16 marked letters per run at K=3,A=2), has an explicit chamberwise score bound using combined table minima, and admits exact shortest-distance reweighting and polynomial numerator arithmetic. It is a practical new necessary-test route for the outstanding simultaneous class, not a proof of Q32 positivity.

## 2. Rank-reading identity for MAK

Split w into its maximal increasing runs R_1,...,R_r. Put m_i=min R_i, M_i=max R_i. The run boundary is a descent exactly when M_i>m_(i+1). Read values x from smallest to largest, recording their run label i. This is a word on r labels, each occurring at least once; it is valid exactly when the last occurrence of label i comes after the first occurrence of i+1, for each i<r. Conversely the sorted values assigned to each label, concatenated in label order, recover the original permutation uniquely.

Immediately before reading x in run i, call a run unstarted if none of its letters has appeared, active if at least one but not all have appeared, and ended if all have appeared. Let U count unstarted runs and A_i count active runs strictly to the left of i. Let f_i be 1 if x is the first letter of run i, else 0.

An earlier descent edge at boundary j<i contributes a 32-1 or 31-2 occurrence with singleton x precisely when M_j>x, except that x=m_i itself is the bottom of the preceding descent and not its singleton. A later boundary j>=i contributes a 1-32 occurrence precisely when m_(j+1)>x; if x is the descent top its bottom is smaller and does not contribute. The exclusion at the preceding edge is exactly cancelled by assigning the `des` term to the first letter of every run other than run 1. Thus the literal MAK charge at x is

    number of unfinished runs j<i + number of unstarted runs j>i
      = U - f_i + A_i.                                             (1)

In particular all charges are nonnegative. Summing U-1 over the r first-letter events gives r(r-1)/2 independently of their chronological order. Therefore

    M(w)=binomial(r,2) + sum_(non-first x) U(x) + sum_x A_i(x)
         >= binomial(r,2).                                         (2)

The last inequality alone is known for MAK; the exact per-rank decomposition is what enables the quotient.

## 3. Exact run state and transitions

Choose a shape l_i in {1,2,3,4} for every run, where 4 means length >=4. For length 1,2,3 every letter is mandatory. For shape 4 the mandatory letters are its first, second, penultimate and last; an arbitrary string of bulk letters may occur between its second and penultimate. Require sum l_i>=4. This describes all n>=4 words, including short shapes with no bulk. In any shape the roles a,b,c,d are four distinct mandatory events. For example b is the second event of run 1 if it has length >=2, otherwise the first event of run 2. The analogous rule holds for c. Choose the chronological order of these four roles (24 possibilities); it fixes their entire relative value order.

At any rank-reading step, keep for each run:

* its phase (0 through l_i, counting completed mandatory events);
* the first and most recent letter's comparison tags to a,d (each tag is one of five possible ordered positions relative to two distinct markers, plus an unset tag);
* a bit, initially unset, recording whether the next run had started before its penultimate event.

The number of marker events already read is determined by the phases. At an event, choose a run and either its next mandatory letter or, in phase 2 of shape 4, a bulk letter. Mandatory anchor events must follow the chosen chronological order. Reject an ending event of run i<r if run i+1 has not started: this is exactly the required descent. The chosen marker order and seen marker count determine the current rank's comparison to all four markers. No numeric rank is stored. Update the phase, first/previous tags, and the penultimate bit when relevant. There are at most 5*6^2*3=540 per-run states for each shape, giving 24*(4*540)^r states across shapes and orders. Each state has at most 2r outgoing events. Every path completes with all phases at their specified end; there are no events after that. The rank-label bijection of Section 2 proves completeness and uniqueness, including exact identification of the four marks and shape. In particular guessing a shape/order introduces no multiplicity.

Here are the exact weights. At each letter add (1). Its unary contributions E,LA,RA are determined by its rank relative to a,b,c,d and omitted exactly when the letter is one of that table's two anchors. This also handles a marker appearing as the free letter of a different table. The endpoint comparison EP is constant. For a consecutive pair in one run, the current letter is the larger, and the previous tag determines both anchored pair types LB(a,u,v) and RB(u,v,d). Omit LB if the pair contains a and RB if it contains d. At the ending event of run i<r, count the boundary pair (last i, first i+1) using its known descending orientation and the first-tag of the already started next run. Thus each eligible adjacent pair is counted once.

For contiguous triples first count T on *all* triples, then replace the first and last T weights by P and S. A third-or-later letter of a run contributes T123. At the ending event of run i, when the run has at least two letters, its last two letters followed by the first of run i+1 have type 231 if the penultimate event occurred after the next run started, and type 132 otherwise. When run i+1 has at least two letters, last i followed by its first two letters has type 312 if that second letter has already appeared, and 213 otherwise. Any triple crossing two run boundaries has a singleton internal run and necessarily type 321; count it once as a shape-dependent constant. These exhaust all triples. If the prefix triple lies in one run its type is 123, if it straddles two singleton runs its type is 321, otherwise it is the corresponding cross-boundary triple just computed. The suffix is analogous. Consequently both replacements P-T and S-T are exact, including n=4,5. This establishes the literal total F for every completed path, not just for the tested finite orders.

Every mandatory event increases the total phase sum. A bulk event leaves phases and all penultimate bits fixed, but its previous comparison tag can increase, componentwise, as values are read in increasing order. In the bulk phase both the previous and current letters are distinct from a,d (a is a first letter and d a last letter). Each of the two comparison bits can therefore change at most once in that run. An event with no change is a self-loop; a change strictly increases the sum of tags. Lexicographic order of total phases and tag sum gives a topological order after removing self-loops. There are at most four mandatory events and two nonloop bulk events per run. This proves the claimed 6r nonloop length bound.

For a self-loop letter its full H increment is the common homogeneous bulk correction

    h = T123 + E(a,y,d) + LA(a,b,y) + RA(y,c,d)
                 + LB(a,u,v) + RB(u,v,d),                         (3)

where u<v are in the same gap among a,b,c,d as y. Previous and current letters need only be in the same gap relative to a,d for the pair terms, which is exactly the self-loop condition; the unary terms use the actual current gap. Neither P nor S changes on pumping. By (1), the loop score is h+U+A_i. For two loop labels i<j, both active, A_j-A_i=1+# active labels strictly between i,j. Thus loop scores are distinct integers when W is integral. This is stronger than strictness alone and gives the exact gap formula without a scan of all marked descent endpoints.

The transfer at a state v is the sum of outgoing nonloop terms divided by

    1 - z sum_(self-loop e at v) q^weight(e).

A terminal contributes 1; the shape-dependent constants from EP, triple replacements, and singleton triple counts are multiplied at the initial state. For arbitrary integer W this is a formal length series with Laurent-polynomial score coefficients, even when some scores are negative. It is rational for each fixed r. For real W the same path identity holds with formal exponentials, and the range statements do not need integrality.

## 4. Homogeneous slopes, finite negative witnesses, and a sharper run bound

For a chosen order o of the four markers and one of its five gaps, let y be in that gap. The slope of F on the word consisting of a,b, an increasing middle in this single gap, then c,d is

    t_o(y) = h_o(y) + [a>b][a>y] + [c>d][d>y] + [b>y],          (4)

with h from (3). All comparisons are gap-invariant. This is the A7 homogeneous slope, derivable directly by inserting one middle letter after the homogeneous block has length >=3. A negative slope produces a negative word by arbitrary lengthening. Conversely at any viable self-loop the inserted letter x is not first or last in its run. The two fixed boundary descents a>b and c>d, when present, contribute the first two charges in (4) exactly when their indicated comparisons hold. If b>x, the word path from b to x must have a downward crossing of x before x. Since x is not a descent bottom, this is a descent strictly preceding x, distinct from the first boundary descent. It contributes the third charge. All these are distinct MAK charges, so M's loop increment >= the three charges in (4). Consequently each loop score >= its homogeneous slope. All viable loops are nonnegative iff the 120 slopes are nonnegative: necessity also follows by pumping a homogeneous middle, whose arbitrarily long rank path has a self-loop of exactly the slope (4).

Delete all self-loop events from any path. It remains a valid complete path, since every deleted event had identical initial/final state. The new standardized permutation has the same r runs, shape, four-marker order, and length N0 between 4 and 6r. If the slopes are nonnegative its score is at most that of the original path. This is a constructive reduction, rather than a probabilistic low-fibre argument.

Here is a chamberwise quantitative bound which uses the combined table minima, not the sum of their absolute coefficients. For a fixed order o, define:

* u_o = minimum over the five gaps of E(a,y,d)+LA(a,b,y)+RA(y,c,d).
* v_o = minimum combined LB(a,u,v)+RB(u,v,d) over distinct u,v neither a nor d, with arbitrary rank order relative to a,d. This includes all possible interior adjacent pairs, even if u or v is another marker.
* t = minimum of the six T entries.
* c_o = exact unary contributions of the four marker letters (omitting each table when its own anchor), plus the exact pair contributions of (a,b) and (c,d), plus EP(o), plus min P plus min S plus v_o.

The first/last adjacent pairs are fixed by the marker order. The middle N0-4 nonmarker letters each contribute at least u_o; the N0-3 interior adjacent pairs each contribute at least v_o; the N0-4 internal triples each contribute at least t. Therefore the exact base score satisfies

    F(base) >= binomial(r,2) + (N0-4)(t+u_o+v_o) + c_o.

Set B_o=max(0,-(t+u_o+v_o)). Since N0<=6r, every path with F<=k and nonnegative slopes satisfies

    binomial(r,2) - (6r-4)B_o + c_o <= k.                        (5)

Define R(k) as the maximum positive integer r satisfying (5) for any of the 24 orders, or zero if none. This is explicitly computable by an integer square root of the discriminant of r^2-(12B_o+1)r+8B_o+2c_o-2k<=0; check the resulting largest integer root in the original inequality. It is O_W(sqrt(k)+1) for fixed W and is much smaller than the general coefficient-absolute-value bound in the compressed skeleton theorem. No numerical optimization is used.

For nonnegative homogeneous slopes, any negative word yields a negative loop-free witness of length <=6R(-1). Indeed F is integer-valued, so negative means <=-1. For arbitrary real coefficients use k=0 with a strict negative witness. The finite DAG can minimize the base weight directly (negative nonloop edges are harmless in a DAG), recover a witnessing rank word, and avoid the factorial literal permutation search. If there is a negative slope, evaluate a homogeneous word with middle length 3, then increase that length by an explicit integer until the affine score is negative. The upper-range companion follows from M(w)+M(reverse w)=binomial(n,2) (each nonadjacent outer pair contributes in exactly one of the two directions and each adjacent pair is a descent in exactly one). Thus the reversed negative correction has tables obtained by interchanging P/S, LA/RA, LB/RB, reversing triple types, negating, and flipping EP. All short orders can be tested independently. These range statements do not rely on Mahonianity.

## 5. Exact low-fibre computation and all-order identities

Assume F>=0 and integer-valued on n>=4. All viable loops and every loop-free base path have nonnegative total score. Fix a base path of length L<=6r and score b>=0. Along its L+1 states, freeze the positive-score loop sequence at each state. There are at most k positive loop letters if the final score is k, since every positive loop costs at least 1. At a state with j frozen positive letters and a zero loop, which is unique by Section 3, interleave any number of zero letters, giving z^j/(1-z)^(j+1). At a state with no zero loop the factor is just z^j. Summing over all positive loop words of the required cost multiplies these factors by nonnegative integers. Hence every resulting class has the form C z^b0/(1-z)^D with b0<=6r+k, D<=6r+k+1. There are finitely many classes over r<=R(k). This also gives strict Newton positivity through the eventual degree whenever nonzero, by Vandermonde's identity, and a sufficient length cutoff for testing level k: all orders through 6R(k)+k+1 plus k+1 further orders, or directly compare rational numerators as below. The numerator approach does not require enumeration of all permutations at those orders.

Signed partial edge weights need care: discarding a partial path whose current score exceeds k is not justified without reweighting. In the acyclic nonloop graph let d(v) be the minimum cost to reach any terminal (terminal cost zero), or infinity if none. Remove states with infinity. For an edge v->u of weight w, its reduced weight w+d(u)-d(v) is nonnegative; loops retain their original weights. Along a path the reduced costs telescope. The initial total minimum is the shape constant plus d(start), nonnegative under the assumed range. Thus one may truncate reduced costs at k exactly. At each state store the sparse coefficients of q^j z^b0/(1-z)^D for j<=k; the recurrence of Section 3 is expanded only in the positive loop costs. The geometric zero-loop factor is kept rational. The frozen-loop formula above gives bounds O(r+k) on both length and denominator indices. Therefore a polynomial number of integer arithmetic operations per state suffices, with at most 2r outgoing edges. This proves the claimed single exponential bound in r for fixed k and its polynomial dependence on k. It is an exact counting algorithm, not a Monte Carlo approximation or a finite-order histogram extrapolation.

To compare with the inversion fibre, for n>=max(4,k) the coefficient of q^k in [n]_q! is a degree-k polynomial in n: use (1-q)^(-n) product_(i>=1)(1-q^i), truncated at k. Compute its Newton coefficients from k+1 values by exact finite differences. If n0=max(4,k), the resulting length series is a sum of Delta^j P_k(n0) z^(n0+j)/(1-z)^(j+1) and the finite initial orders 4<=n<n0. Clear a common power of 1-z and compare the ordinary integer polynomial numerators. This is an all-order identity test for each fixed k. It avoids any need to guess an eventual stabilization index, though it does not resolve full distribution testing at all scores simultaneously.

## 6. Reproduction and limits

The standalone [Python implementation](../sims/rank_run_transfer_agent124.py) has no third-party dependencies. Run:

    python rank_run_transfer_agent124.py --selftest --maxn 8

It passes all 46,224 literal signed-table score comparisons on S4..S8, with a deterministic arbitrary signed 50-vector (seed 1244169), including exact reversed complement and chamber bound checks. Independent direct and automaton histograms agree on every score at S4..S6 for that vector and MAK. All 120 homogeneous slopes agree with literal length increments. For MAK, (5) gives R(3)=3; the rational transfer (34+1382+45723=47139 visited states over one, two, three runs and all shapes/orders) reproduces q^0 through q^3 at **every n>=4** by exact integer numerator identity with the target. Literal n=4..16 comparisons are additional diagnostics. The program supplies `negative_witness`, `all_low_series`, `equal_score_series` and `reversed_negative` for the whole coefficient domain. Exponential worst-case run bounds remain a computational limitation; do not infer practical feasibility for every 34D vector.

The [Lean core](../sims/RankRunTransfer124.lean) checks the rank-charge split, exact active-run gap, bulk-tag monotone arithmetic, six-event bound, loop erasure, reduced-cost telescoping, score truncation, and chamber-bound arithmetic. Lean 4.36.0-rc2 with --error=hasSorry passed all eleven printed declarations, depending only on propext and Quot.sound. The literal permutation-to-rank-word bijection, detailed local feature accounting and rational expansion are proved in prose; this is not an end-to-end Lean formalization.

Next research: exploit the coefficient-independent state transitions to extract explicit low-score obstruction cuts on the residual 34D shells and derive stronger run-count inequalities using the forced extreme slopes. The present theorem is unconditional and exact, but is a structural/algorithmic partial result; the complete unconditional narrow classification, Q32/Q33 positivity and any new original-solution count are not claimed.
