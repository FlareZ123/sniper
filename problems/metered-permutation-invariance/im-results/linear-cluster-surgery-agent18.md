# Linear street scale via space-time component surgery

Agent 18 — 2026-12-08. Author-level analytic partial theorem toward Conjecture 1 of Daugherty–Harris–Klein–McClinton, [Metered Parking Functions](https://math.colgate.edu/~integers/z73/z73.pdf), INTEGERS 25 (2025), A73, p. 10. Independent review and final external priority pending; no new verified original count.

## Statements

Fix integers s>=2 and n>=2^38 s. Allow each arrival r its own lifetime l_r in {s-1,s}: just before arrival k, an earlier car r is present iff 1<=k-r<=l_r. It parks at the least vacant site at or above its preference; the departures scheduled for k happen after parking. Let N(l) count the successful length-m words of preferences in [n].

**Single-lifetime theorem.** If schedule B is obtained from A by increasing one lifetime l_j from s-1 to s, then N(B)<=N(A). Equality holds if j+s is beyond the word; otherwise the inequality is strict. This holds for arbitrary other lifetimes in {s-1,s}, arbitrary length, and the same absolute arrival indices.

**Consequently**, for every 1<=t<s and n>=2^38 s, the original metered counts satisfy A_s(m,n)<=A_t(m,n) for every m, strictly for m>=t+2 and with equality for m<=t+1. Change lifetimes one at a time for adjacent meters, then chain adjacent pairs. This is the first author-level linear sufficient street scale in this dossier, removing the logarithmic factor in [A5's adjacent-coupling bound](adjacent-coupling-agent5.md). The explicit constant is very conservative; for modest parameters retain the earlier stronger numerical regimes. The theorem concerns counts, not pointwise hazard ordering or containment; the unrestricted conjecture remains open.

The proof avoids conditioning a long word on successive prefix survival. It uses a connected-component resampling argument valid even under uniform success of the *entire* word and arbitrary mixed lifetimes.

## 1. Infinite traces and space-time components

Index arrivals from 0 to m-1. Extend the street to all positive integers, but keep preferences in [n]. Every arrival parks (at most s blockers); the finite-street word succeeds iff all its infinite-trace parked sites are <=n. Write x_r for a parked site and p_r for the preference.

Partition arrival indices into slabs b(r)=floor(r/s), each of at most s arrivals. A single schedule has distinct parked sites within each slab: two arrivals in it differ by at most s-1, and all lifetimes are at least s-1. Represent arrival r by cell (b(r),x_r). For a pair of schedules use the union of their occupied cells, ignoring multiplicity. Connect distinct cells at Chebyshev distance at most one (8-neighbor adjacency in the integer grid).

For any arrival r in either trace, each skipped site in [p_r,x_r-1] is occupied at r by a distinct active earlier car, whose index lies in [r-s,r-1]. Its slab is b(r) or b(r)-1. The occupied cells at the consecutive sites p_r,...,x_r therefore form a connected path (choose the actual blocker at each skipped site). Every blocker is in r's component. For two traces of the same word, their paths start in the same preference column p_r in rows b(r) or b(r)-1, so both cells of r belong to the same component.

For a component C let J be its set of labels (arrivals), q=|J| and v=|C|. Put c_b=number of cells of C in slab b, q_b=number of labels of J in that slab, and w_b=number of distinct columns occupied by C in rows b or b-1. Then

    q_b <= c_b <= 2q_b,  q <= v <= 2q,
    w_b <= c_b+c_(b-1) <= 2(q_b+q_(b-1)).

For a single trace c_b=q_b and v=q. Every selected preference p_r lies in one of the w_b columns. All these statements are exact, including components reaching beyond the original street.

## 2. Component deletion and safe reinsertion

Fix a component C and its label set J, in either a single trace or the union of two traces. Delete all arrivals in J, leaving the absolute times and lifetime schedule of all other arrivals unchanged. Every outside parked position is unchanged: induct on the outside arrivals; no blocker in its original skipped interval belongs to J, since such a blocker would belong to its component. Its original vacancy is still vacant. Thus the outside positions are uniquely determined by the outside preferences alone, with J skipped. In particular, if the selected schedule was successful, this deleted trace is successful.

Let M=n-3s>0. For a fixed successful outside trace, reinsert the labels J chronologically with lucky preferences (preference = new parked site). At label r choose any site in [n] not equal to an outside parked site of index h in [r-s,r+s], nor to any already reinserted site's label of index h in [r-s,r-1]. There are at most 2s outside indices in the former interval (r is selected) and s previously reinserted indices, so at least M choices. No prior active car blocks the chosen site.

Moreover an outside arrival k can be affected by the new car r only if r<k<=r+s. Every site of the outside car's original path [p_k,x_k] is its own parked site or an outside blocker with index h in [k-s,k-1]. All those indices lie in [r-s,r+s]. The new site was chosen outside them, so the outside path and final vacancy are unchanged. Induction proves that all selected arrivals park at their chosen sites, all outside arrivals keep their deleted-trace positions, and the resulting word succeeds. This reasoning does not require the other schedule to succeed, nor the new component to have the original shape.

**Counting consequence.** Fix C and J (with q_b and w_b as above), and a designated successful schedule S (in the union case use either schedule). Under the uniform law on all its successful words, the probability of words having precisely this component with these labels in the relevant graph is at most

    M^(-q) product_b w_b^(q_b).                       (1)

Indeed partition the event by the outside preference vector. Each such vector has at most product w_b^q_b assignments to the selected preferences. Its deleted S trace is determined and successful, and safe reinsertion produces at least M^q successful assignments to those same labels. Distinct outside vectors give disjoint sets of words. Sum the numerator and denominator bounds. This is a uniform full-word bound, with no division by a small total survival probability.

## 3. Counting connected components

The number of connected sets of v cells containing a fixed cell is at most 24^v. To see this, discover cells by a deterministic breadth-first search, scanning all eight neighbor slots of every discovered cell in a fixed order; record 1 exactly when a previously undiscovered cell of the set is discovered. The 8v bits contain v-1 ones and reconstruct the set from its root. Thus their number is at most binom(8v,v-1)<=binom(8v,v)<=(8v)^v/v!<=24^v, using v!>=(v/3)^v.

For fixed C and fixed feasible q_b, the number of possible label sets with a_b prescribed indices in slab b is bounded by

    product_b s^(q_b-a_b)/(q_b-a_b)!.

We only use a_b=0 or 1. If q_b<a_b the count is zero. Inserting a prescribed index multiplies the factorial expression with denominator q_b! by q_b. Also, for q_b>0,

    w_b^q_b/q_b! <= 6^q_b (1+q_(b-1)/q_b)^q_b
                   <= 6^q_b 3^q_(b-1).

The q_b=0 factor is 1. Hence product_b w_b^q_b/q_b!<=18^q in a two-trace union. For a single trace the same calculation gives 9^q. For a fixed union cell set C, the possible q_b range from ceil(c_b/2) to c_b; their number is at most product_b (floor(c_b/2)+1)<=2^(v/2)<=2^q (and a single trace has q_b=c_b uniquely). These bounds may overcount infeasible assignments, which is harmless.

Write X=s/M, K=2^17, H=2^9. The next two sections use these simple constants.

## 4. Gain words need a connected four-label perturbation

Fix schedules A (short tag j) and B (long tag j), and i=j+s<m. Their active label sets differ only just before arrival i, when B retains j and A does not. Call G the words successful in B but failing in A; L the words successful in A but failing in B.

The traces are identical before i. If they differ at i, A parks at the tag site y=x_j, and B parks at z>y. (A has exactly one extra vacancy, namely y.) This connects i and j through B's blocker path. If no difference occurs at i the entire traces agree. After i, the active label sets are again the same. Whenever two first-free choices differ, the earlier chosen site is occupied in the other trace by a previously disagreeing active label; that label is a blocker in the other trace and hence in the same union component. By induction all disagreeing labels lie in the union component C of j.

For a gain word, i succeeds in both traces and some later k>i fails in A, while B succeeds. There must be a disagreeing label h strictly between i and k. Otherwise just before k the two occupied sets differ at most in the one active label i. If i has departed they coincide; if it is active, A occupies y and B occupies z>y, with all other active positions common and neither y nor z among them. For A to fail while B succeeds, B must have a vacancy in [p_k,n] occupied only in A, necessarily y. But z is also in [p_k,n] since z>y and B is successful, and z is vacant in A, contradiction. Thus j,i,h,k are four distinct labels of C, so q>=4. This strengthens the merely three-label condition.

Since B's cell for k is at <=n and A's is at >n, C crosses column n and contains a cell (b,n). Its row is within v-1 of b(j). For a given q>=4, there are at most q choices of v from q to 2q-1 (tag j has the same position in both traces), at most 4q possible anchor rows, and at most 24^(2q) connected sets for each anchor. There are at most 2^q choices of q_b. Both j and i are prescribed labels in distinct slabs (b(i)=b(j)+1), giving the factorial factor <=q^2 in Section 3. From (1), the sum of probabilities under uniform B success over all such choices is at most

    M^(-2) X^(q-2) (4 q^4) 24^(2q) 2^q 18^q
        <= M^(-2) X^(q-2) K^q.                    (2)

The last inequality uses 4q^4<=6^q for q>=4 (at 4, then ratio <=(5/4)^4<6) and 24^2 * 2 * 18 * 6 = 124416 < 2^17. Therefore

    |G|/N(B) <= K^4 X^2 / (M^2 (1-KX)).              (3)

Here the infinite geometric upper bound is valid for KX<1, and no truncation of the real component sizes is assumed.

## 5. Loss words from two isolated tags

Use uniform A success, now with the single-trace cell graph. For a fixed label j, the probability that its component has q>=2 labels is bounded by summing (1): there are n choices for its anchor column (all positions <=n), 24^q connected sets for a fixed anchor, and the prescribed-index factor is at most q. Thus

    P(component of j not singleton)
       <= (n/M) sum_(q>=2) H^q X^(q-1)
       = (n/M) H^2 X/(1-HX).                       (4)

Indeed q 24^q 9^q <= H^q. The same applies to i. For any fixed cell (b,n), the probability it is occupied is bounded by sum_(q>=1) H^q X^q = HX/(1-HX), by the same calculation with no prescribed label.

Call a successful A word good if j and i are each singleton components and no cell at column n is occupied in slabs b(j)-1,...,b(j)+2 (omit nonexistent slabs). This includes the whole index interval [j-s,i+s]. From the preceding bounds,

    P(not good) <= 2(n/M) H^2 X/(1-HX) + 4HX/(1-HX).  (5)

For a good word delete j and i; all other sites are unchanged by Section 2. Reinsert both at n (set their two preferences to n). They do not overlap in A since i-j=s but the tag's lifetime is s-1. No outside car at n in the specified index window can block them. Also no outside car affected by either insertion has an original path crossing n: a successful path containing n must end at n, excluded throughout the relevant window. Thus the new A word succeeds, with all outside positions unchanged. In B it has the same trace until i, when j remains at n and the preference n fails. It is a loss word. The map changes just two preferences, so each output has at most n^2 preimages. Consequently

    |L|/N(A) >= P(good)/n^2.                       (6)

## 6. Explicit linear threshold and strict count comparison

Under n>=2^38 s, M>=n/2 and X<=2^-37. Thus KX<=2^-20, HX<=2^-28. In (3), K^4 X^2<=2^68 2^-74=1/64, n^2/M^2<=4 and (1-KX)^(-1)<=2. Therefore

    |G| <= N(B)/(8n^2).

Equation (5) is <1/2 (use n/M<=2 and (1-HX)^(-1)<=2), giving |L|>=N(A)/(2n^2). As N(B)-N(A)=|G|-|L|, we have

    (1-1/(8n^2)) N(B) <= (1-1/(2n^2)) N(A).

All A counts are positive (repeat preference 1, since at most s<n cars are present). The strict ratio inequality proves N(B)<N(A). If i is outside the word there was no active-set difference and the schedules agree. This proves the single-lifetime theorem. The all-meter conclusion follows as in the statement, and no comparison of conditional hazards is required.

## 7. Scope of formal evidence and next obligations

[MeteredCluster18.lean](../sims/MeteredCluster18.lean), local Lean 4.36.0-rc2 Std, 14 explicit standard-only/axiom-free reports: first-free trace uniqueness, blocker-closed deletion, lucky reinsertion protecting outside paths, the single extra tag, mismatch parent, slab geometry, symmetric local avoidance, complete abstract causal-component induction, the four-label gain lemma, and the final integer count separation. The connected-cell graph construction, finite component counting, safe-choice cardinality and geometric sums are written proofs, not claimed end-to-end kernel-formalized.

[Exact diagnostic](../sims/check_metered_clusters18.py): 203,552 exhaustive word/schedule-pair traces (458 gain words, 17,160 loss words), 3,500 seeded larger random union checks and 58,625 valid component surgeries, 19,723 exact small dense mixed-schedule count comparisons, and exact rational constant checks PASS. The dense comparisons are evidence only, not a proof outside the stated linear threshold. In particular individual gain words do exist, so set containment is not being asserted.

The subsequent [quantitative run-surgery theorem](quantitative-run-surgery-agent18.md) sharpens the sufficient constant from 2^38 to 1024, permits arbitrary lifetimes in [0,s], and proves |n²δ−1|≤64s/n per effective lifetime extension. The proof above remains the foundational simpler argument, frozen original blob 312e241f191acf00238546b13e2f74beb940303a for independent review. The main remaining questions are dense multi-hole comparison and unrestricted arbitrary-lifetime monotonicity. Full Liu 2026 follow-up remains unavailable in the dossier, so novelty against it is HOLD. No complete source-original resolution or verified count increment.
