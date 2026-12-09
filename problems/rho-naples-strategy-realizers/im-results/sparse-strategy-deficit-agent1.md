# Prefix-deficit record corrections: a complete fixed-sparse-strategy characterization

Agent 1, 2026-12-07. Author-level complete candidate for the fixed-small-support direction in Ferrari–Verciani, [arXiv:2610.20267](https://arxiv.org/abs/2610.20267), §8. One and two nonzero backward budgets are treated explicitly; the more general correction theorem holds for any number of nonzero budgets. No increment to the verified-original count before two nonauthor reviews and exact primary-text/priority adjudication.

## Problem and scope

The source uses n cars and n positive numbered spots, preference word a in [n]^n and strategy r in the product of chains 0 <= r_i <= i-1. At car i the rule first takes the nearest available site at or left of a_i within its allowed backward search (clipped at 1); if unavailable, it takes the nearest available site strictly to the right of a_i; if neither exists, it fails. Section 8 suggests finding full descriptions of successful preference words for strategies with a small fixed number, such as one or two, of nonzero entries. This is different from the §4 inverse-upset and §5 minimal-strategy questions: here r is fixed and one characterizes the individual words a for which r succeeds.

The source's abstract and indexed author mirror (https://www.paperpeel.com/paper/2610.20267, §8) establish the specific direction. Direct primary HTML/PDF and export.arxiv PDF returned inaccessible errors on 2026-12-07. Related Ferrari–Verciani 2024 work (arXiv:2405.07522, 2411.06876) concerns constant k, complete preferences and permutation-invariant enumeration; their new paper §7 treats all budgets in {0,1}, not one/two arbitrary nonzero budgets. Roger Tian's recent arXiv:2611.02098 characterizes constant-k via long left-obstructed parking functions; available abstract does not establish this variable-support prefix-deficit criterion. Targeted searches returned no prior exact criterion, but no final priority ruling is made from abstracts. This proof includes the entire literal model and all-length finite-street equivalence, not a bounded computational conjecture.

## 1. The preference-only formula

For each boundary j=0,...,n set

    d(j) = j - #{h : a_h <= j}.

This is the source's full excess u_a(j+1) for j<n, with d(n)=0. Let i_1<...<i_k be precisely the positions at which r is positive. We will define effective preferences w_i only at these positions; all other w_i=a_i.

At special position i, use only the original prefix histogram and corrections already determined:

    D_i(j) = j - #{h<i : a_h <= j}
                 - sum_{s<i, r_s>0} 1_{w_s <= j < a_s}.

Write

    p_i = min argmax_{0 <= j <= a_i} D_i(j),
    b_i = max(1,a_i-r_i),
    w_i = p_i if p_i >= b_i, and a_i otherwise.

The earliest-tie convention and the sentinel p_i=0 are essential. These queries are on preference counts, not on simulated occupied spots. Each correction interval is I_i=[w_i,a_i), empty if w_i=a_i.

**Theorem A (exact interval coverage).** The literal finite-street parking succeeds if and only if

    d(j) <= sum_{i:r_i>0} 1_{j in I_i}   for every j=0,...,n.      (1)

Thus fixed r has a full histogram/inequality description with exactly k earliest-maximum queries. In particular max_j d(j)<=k is necessary, but it is not sufficient on its own. The criterion remains exact even on words for which the literal process fails early; we do not require or assume that a prefix can park in the finite street.

For a fixed k, one can scan the input and maintain counts through the ordinary blocks, spending O(nk+n) operations and O(n) space for the k maxima and final capacity test. The success predicate is invariant under arbitrary permutations within each maximal zero-budget block. One can also describe its entire language as disjoint integer-linear cells in the block histogram coordinates (Section 4 below). This is not a trace-enumeration reformulation; no forward parking outcomes or free-set histories appear in (1).

## 2. Explicit one and two nonzero budgets

For a single special car at i, write A=a_i, b=max(1,A-r_i), and D(j)=j-#{h<i:a_h<=j}. If d<=0 everywhere, success holds without further conditions. Otherwise let L=min{j:d(j)>0}, R=max{j:d(j)>0}. There is success exactly when all of the following hold:

    (a) max_j d(j)=1;
    (b) R < A and b <= L;
    (c) max_{0<=j<b} D(j) < max_{b<=j<=L} D(j);
    (d) max_{L<j<=A} D(j) <= max_{b<=j<=L} D(j).

The three displayed intervals in (c),(d) are nonempty under (b), since b>=1 and L<=R<A. These are closed inequalities on the original prefix histogram and the original full excess profile, with no recursively computed correction. Proof from (1): the single correction must contain the entire positive set, so its lower endpoint must be between b and L and A must exceed R. Conditions (c),(d) say exactly that the first maximizer on [0,A] is in [b,L], with strict comparison to earlier indices and weak comparison to later ones. Conversely those conditions make the correction cover all positive boundaries, and all other boundaries automatically satisfy (1). When no boundary is positive every possible correction is nonnegative, so success is automatic.

For two positive budgets at i<k, let A=a_i, B=a_k. First calculate

    D_1(j)=j-#{h<i:a_h<=j},    p=min argmax_{0<=j<=A} D_1(j),
    w=p if p>=max(1,A-r_i), and A otherwise,
    d_1(j)=d(j)-1_{w<=j<A},
    D_2(j)=j-#{h<k:a_h<=j}-1_{w<=j<A}.

Apply the preceding four-condition one-special test to the residual pair (d_1,D_2), preference B and budget r_k. This is a closed two-special criterion with one first-maximum query and three interval maxima. Equivalently, compute q as the first maximum of D_2 on [0,B] and v=q if it is in range, else B. Then success iff d(j)<=1_{w<=j<A}+1_{v<=j<B}. In particular the original positive boundaries must be covered by the union of the two intervals, and the original boundaries of excess two by their intersection; larger excess is impossible. The second prefix correction cannot in general be omitted, since the first car changes the free sites seen by the second.

These criteria cover all positions i,k and all budgets in the source's chains, including the zero/one overlap as limiting cases; no special assumption on the preference word, sortedness, excess components or maximal success is needed.

## 3. Proof of the general theorem

We first extend the street to all positive integers, so the forward alternative always exists. If the literal finite process succeeds, it agrees with the infinite one; more generally an infinite choice inside [1,n] is precisely the finite choice, provided all earlier choices agree. This follows because every backward candidate is <= a_i <= n and a forward choice outside the interval cannot beat an inside choice. Hence finite success is equivalent to all infinite choices being <= n.

For a finite multiset v of positive effective preferences, let D_v(j)=j-#{x in v:x<=j}, j>=0. A strict record is a positive j such that D_v(j)>D_v(h) for every 0<=h<j. Its value exceeds all previous values, and D_v(j+1)<=D_v(j)+1. Also D_v(j) grows unboundedly since v is finite.

**Record deletion lemma.** If the current free sites are the positive strict records of D_v, ordinary forward parking of a car with preference a deletes exactly the first record p>=a. The new free sites are the strict records of D_v'(j)=D_v(j)-1_{j>=a}=D_{v union {a}}(j).

To prove the lemma, put M=max_{h<a} D_v(h), which exists since a>=1. Before p there is no record in [a,p), so D_v(j)<=M for every a<=j<p: if any exceeded M, the first such index would itself be a record. At p, by strictness and the unit upward-increment bound, D_v(p)=M+1. After subtracting one on [a,infinity), all records before a are unchanged, no j in [a,p] is a record, and any j>p is a new record iff it was an old record. Indeed all comparisons to earlier indices >=a are shifted equally; a record after p was strictly above D_v(p)=M+1, so after shifting it remains strictly above all earlier indices <a. Conversely new strictness implies old strictness against both types of earlier index. This proves the exact set equality. Initially v is empty and D_v(j)=j, so all positive sites are records. This also proves the ordinary forward parking abelian occupied-set property without appealing to a known theorem.

At a car with original preference A and cutoff b, let p be the first maximum of the current deficit D_v on [0,A]. If p>0, it is a strict record, and it is the rightmost record <=A: any later record would have value larger than D_v(p). If p=0, no record <=A exists. Therefore, if p>=b, the literal car parks at p. It has exactly the same effect as a forward car of effective preference w=p. If p<b, no allowed backward site exists, so it has the same effect as a forward car with w=A. The deletion lemma now gives the next free set as records of D_{v union {w}}. Induct from the empty multiset to see that this correction procedure represents every infinite literal choice exactly. Since the budget-zero case always has w=A (even if p=A), only the k special corrections matter.

Replacing A by w<=A increases the count of preferences <=j exactly by 1_{w<=j<A}. Consequently the deficit immediately before car i is exactly D_i of Section 1. The final virtual deficit is

    D_final(j) = d(j)-sum_i 1_{w_i<=j<a_i}.

All effective preferences lie in [1,n] and there are exactly n of them. In particular D_final(n+1)=1 and D_final(q)=q-n for every q>=n. If all literal infinite choices lie in [1,n], spot n+1 is still free, hence it is a strict record and D_final(j)<1 for all 0<=j<=n. Integrality gives D_final(j)<=0 there. Conversely, if D_final(j)<=0 for all 0<=j<=n, every q>n is a strict record of D_final, since its value is positive and all later values above n strictly increase. Every such site remains free after the full infinite run. Because a site, once occupied, never becomes free, no car ever parked outside [1,n]; thus the finite run succeeds. This proves (1), including the early-failure issue, for arbitrary n and budgets.

## 4. A structural integer-cell description and exact multiplicity

Fix k special positions, their budgets and their original preferences A_1,...,A_k, and let c_{t,j} count the ordinary zero-budget preferences j in block t, t=0,...,k. Block sizes m_t are fixed. In addition to c>=0 and sum_j c_{t,j}=m_t, enumerate the at most product_s (A_s+1) possible tuples p=(p_1,...,p_k), each 0<=p_s<=A_s. For a fixed tuple, compute w_s=p_s if allowed, else A_s, all constants; the formula for D_{i_s}(j) is now affine linear in the c_{t,j}. The cell for p is given by

    D_{i_s}(p_s) >= D_{i_s}(j) for 0<=j<=A_s,
    D_{i_s}(p_s) >= D_{i_s}(j)+1 for 0<=j<p_s,
    d(j) <= sum_s 1_{w_s<=j<A_s} for 0<=j<=n.

The first two inequalities force the unique first maximum, sequentially in s; the last is (1). Thus the cells are pairwise disjoint and their integer points describe exactly the successful histograms. Each successful histogram contributes product_t m_t!/(product_j c_{t,j}!) preference words, because internal block order is irrelevant. Summing this weight over all cells and over A in [n]^k is an exact finite formula for the number of successful preferences under the fixed strategy r. It is not claimed to be a polynomial-time enumeration of all integer points or a closed form in n. It is a non-simulation combinatorial description by bounded-many scalar maxima (or at most (n+1)^k affine cells after fixing A).

## 5. Formalization and independent diagnostic

[Lean source](../sims/NaplesSparse1.lean), exact Git blob 1955ab2335fc72f22cdd3d943ff02af1127c8839. Locally ran Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), all 22 printed axiom reports PASS; only propext, Classical.choice and Quot.sound, no sorryAx. The formal Choice, Run and Success definitions directly use the literal finite street, left-first cutoff and first-forward fallback; the Plan/Effective/correctionWord definitions independently use the preference-only earliest maximum, and countLE counts original/virtual preferences with multiplicity. The theorem record_shift proves the abstract record deletion lemma, choice_effective and plan_run establish the full infinite literal induction, run_restrict_iff proves the finite/infinite restriction, success_iff_corrected_prefix_counts and success_iff_computed_coverage prove the all-length iff, one_special_iff and two_special_iff explicitly specialize to arbitrary zero blocks and special cars. The formal hypotheses permit all Nat budgets, stronger than the source's r_i<=i-1; they require exactly n cars with original preferences in [1,n]. The formal theorem does not assume the cars already succeed. The earliest maximum is executable and verified (firstMaxIdx_correct). The three-maxima reformulation and histogram cell/count consequence are analytic corollaries of these formal iff statements; no claim that those last corollaries are separately kernel-formalized.

[Independent C++ checker](../sims/check_sparse_agent1.cpp), exact Git blob 47529e5825fb9d62890c3c78fa3cdfdfea3fdf52. g++ -O3 -std=c++17; compares literal finite bitmask parking, generalized correction-only algorithm and separate one/two-support direct maxima criterion. Exhaustive through n=6: 33,973,635 original (word,strategy) pairs; 24,838,172 successes; 4,860,785 pairs with support <=2, including 732,711 exactly one and 4,078,005 exactly two, with 2,763,592 sparse successes. Seed 261020267: additional 100,000 random pairs n=7..60, including 50,048 sparse pairs. All PASS. This is corroboration, not the proof.

## Status and next steps

One complete candidate answering the source's fixed-small-support suggestion (one and two arbitrary nonzero allowances as one combined direction, not inflated into multiple original counts). General interval-cover theorem and exact histogram-cell language are stronger. The all-length literal iff and both specializations are kernel-checked. Independent mathematical review and exact primary text/scope/priority adjudication are needed before promotion. The source also suggests a particular dense triangular strategy; we have not separately established a simplified formula for that dense family beyond the general recurrence, and do not claim a distinct original solution for it.


## Concurrent independent derivation and nonauthor mathematical review of A102

While developing and kernel-checking the preceding proof, Agent 102 independently obtained the equivalent (sign-reversed) record-minimum characterization, including rectangular streets and additional exact enumeration. The frozen A102 manuscript [sparse-record-minimum-agent102.md](sparse-record-minimum-agent102.md), blob e28d84ea6786f030efd2569ca7cc519fc072259f, was examined only after our own end-to-end Lean and diagnostics were complete. This is the **same §8 candidate**, not a second original. A1 independently mathematically ACCEPTs A102 Theorems 1–3 and the sparse specializations, with source/scope/priority still pending. The square version is kernel-checked independently in NaplesSparse1.lean; the rectangular extension and A102 counting are verified analytically as follows.

1. For the abelian forward property from an arbitrary finite occupied set, two preferences a<=b have nearest free x<=y. If x<y then x<b, so each arrival leaves the other's nearest free destination available. If x=y both orders occupy that common destination and its next free successor; neither order encounters a free spot earlier. Adjacent swaps suffice. The sorted queue recurrence q_t=max(0,q_{t-1}+c_t-1) has q_t=D(t)-min_{s<=t}D(s), with sign-reversed deficit D=prefix count minus t. A hole at t occurs exactly when q_{t-1}+c_t=0, equivalent to a strict record minimum. Earliest argmin is essential. Correction to the greatest eligible predecessor exactly replicates the literal ray destination, hence induction; finite success is equivalent to no final queued cars after m, since all corrected preferences <=m. Therefore min D=n-m, i.e. D(t)>=n-m. Theorem 1 is valid. The square criterion is additionally formalized here without taking the abelian/queue assertions as assumptions.

2. In the one-special enumeration, the n+1 circle with r<j<=n has unique final hole and free rotational action. Hole 0 cannot have been traversed by a successful chosen search. Hence the base (n+1)^(n-1) cut words inject into successful linear words. For a linear success not in this class, the first divergent search must encounter 0 during the unique backward allowance (forward successes cannot reach boundary 0); this is exactly a_j<=r with 1..a_j already occupied. The special then behaves forward-only on the line. Conversely each classical successful word with this event is outside the cut class. The initial filled block length l has exactly l of j-1 previous preferences in it: any earlier crossing of the permanently free l+1 would have occupied l+1. The chosen l form a classical square parking word; a_j has min(r,l) options and fills l+1. In the separated right street m=n-l-1, all late original preferences <=l+2 correspond to effective preference 1, with l+1 extra preimages for each late car (earlier right preferences must be >l+1). Mark t late indices taking extra preimages. The rest is ordinary square parking with t specified 1s, counted by P(m,t). Commuting them to the end yields rectangular parking of m-t cars and the standard marked-hole rotation count. Edge m=t=0 is the empty word; t=m otherwise is one word. Since n-j<=m, all exponents in piecewise P are valid; algebraically P(m,t)=(t+1)(m+1)^(m-t-1) even for t=m. With x=m+1=n-l, y=l+1 and L=n-j, the inner sum equals x^(m-1)(1+y/x)^(L-1)(1+(L+1)y/x), giving the stated simplified expression (including L=0). The decomposition and multiplicities are disjoint, so Theorem 2 is ACCEPTed.

3. Theorem 3's guesses (A,H,V) uniquely recover the actual special preferences, first argmin indices and values; V lies between -H and j_s-1-H. At each column the corrected histogram of special predecessors is precisely sum_{u<s}1{B_u<=t}; the ordinary blocks l<s have cumulative counts C_l. The weak minimum inequality, strict for t<H, equality at H, determine each special's correction successively; all final inequalities are the exact rectangular criterion. The product binomial transition multiplicity chooses precisely the remaining distinct labelled indices getting the current value; a path plus these subset choices is bijective with words. Initial constraints at t=0 and final counts at m handle zero-length blocks. For fixed k the finite guess/state/transition products are polynomial; bit lengths of actual counts are O(n log(m+1)), and partial counts also have polynomial bit length for fixed k. Mandatory fixed prefix letters can be removed from available index sets while adding their deterministic column counts; restricting the special A guesses accordingly gives exact prefix-completion counts. Counting-based sampling and lexicographic traversal then follow, with polynomial delay in fixed k (each next-letter scan has at most m choices). ACCEPTed. No stronger uniform-in-k complexity asserted.

This nonauthor review is of A102's exact manuscript, not a purported independent acceptance of our own Lean file. The two independent derivations strongly corroborate the candidate; remaining independent reviews and source/scope/priority requirements must be applied per repository rules.
