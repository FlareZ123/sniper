# BGGH at exponent 27: closure of all eleven residual rows

Agent 4, 2026-12-12. **Complete author-level subclass theorem:** for every finite abelian group of exponent dividing 27 and every set S of distinct nonzero elements with aperiodic subset-sum support, |Σ(S)| ≥ F(|S|), where F(m)=1+floor((m+1)^2/4). This completes the preceding [arbitrary-subgroup reduction](exponent27-reduction-agent4.md) (exact blob af93db16dfd660ec3dc5d4a0b657c1124461acf7). It relies on that reduction, A11 universal quotient saturation, the exponent-nine base, and the classical restricted-sum and Kneser inputs used there. Independent review, external priority, and dependency reviews pending. Not an unrestricted original-conjecture solution.

## 1. Setup and remaining rows

Keep all notation and minimum-counterexample hypotheses of the preceding reduction. D denotes log_3 |G|, G=C27^u × C9^v × C3^(D−3u−2v), M=3^D. The 82,810-row sieve, its exact cumulative refinement, and small-group enumerations leave exactly these eleven rows (D,u,v,m):

    (5,1,1,21), (5,1,1,22), (5,1,0,30), (5,1,1,30), (5,1,1,31),
    (6,1,1,38), (6,2,0,38), (6,2,0,39),
    (6,1,0,53), (6,1,1,53), (6,2,0,53).

For every order-three subgroup L, write a=|S∩L| and n_i for the number of nonorigin L-cosets containing exactly i terms (i=1,2,3). Directional duplicate excess W_L=n2+2n3 is at most one except possibly in the rows (D,m)=(5,30),(6,53). We first eliminate these exceptions, then use a strengthened partial-fiber cost bound to close the remaining rows.

## 2. Exceptional line profiles and order-nine slices

The exact function weak_profiles repeats the three interval tests of the reduction for all W_L>1 profiles (including all allowed a). The only surviving (a,n1,n2,n3) profiles are:

    D=5,m=30: (1,1,2,8), (1,2,0,9), (1,0,1,9).
    D=6,m=53: (1,2,4,14), (1,0,5,14), (1,5,1,15),
      (1,3,2,15), (1,1,3,15), (1,4,0,16), (1,2,1,16),
      (1,0,2,16), (1,1,0,17).

In both cases a=1; write x for the unique origin term. There are many full triples. Suppose W_L>1 and let Q=G/L.

**Claim 1.** Every order-nine P containing L has at most two terms of S in P. Otherwise a_P≥3, so at least two terms of S∩P project nonzero to P/L=C3 and their subset sums cover P/L. The origin upper bound A(M,9,m) is at most four, so there is a full nonorigin L-coset outside P. Its one- or two-element restricted sums give a full L-fiber for each allowed cardinality. Add Σ(S∩P) and obtain a full P-fiber while retaining one virtual copy of the selected triple in G/P (effective loss two). The exact full9(M,m,2,a_P,False) checks every possible lifted P' of order N≥9 and every admissible a'=|S∩P'|≥a_P, with trivial multiplicity cap N and both baseline credits of §3 in the reduction. Each bound reaches T=min(F(m),M), contradiction.

**Claim 2.** No multibin value (a nonorigin L-coset with occupancy ≥2) in Q belongs to Q[3]. If it has order three, extract a full L-fiber by selecting one or two terms from another full triple. The residual virtual sequence still contains at least two copies of the multibin value, whose subset sums cover its cyclic order-three subgroup. Hence the residual projected support is periodic, and its lifted period has order ≥9. Exact lift(M,m,2,1,3) verifies all such larger lifts with baseline credits, contradiction.

**Claim 3.** Multibin values in Q are pairwise distinct modulo Q[3]. Otherwise two distinct multibins lie in a common coset of an order-three subgroup of Q. Lift it to P of order nine containing L. Their common P-coset is nonorigin by Claim 2. By Claim 1 a_P is 1 or 2. The following three constructions extract a full P-fiber with effective loss at most six, by disjoint slices in nonorigin P-cosets, together with all origin terms S∩P:

* Two triples: select exactly two out of their six terms. The number selected from the second triple ranges from zero to two, giving three distinct residues modulo L inside the output P-fiber. Each contains a full L-fiber (even the pure-triple selections), so the slice is full. Loss six.
* Triple and double: select two or three of the five terms. For either cardinality the three possible allocations give three distinct residues modulo L. Two have full L-fibers (one or two selected from the full triple), and the third has at least one point. Adding Σ({x}) gives at least eight points in the P-fiber. Select exactly one out of two distinct points from a different full triple; its slice has size two in a P-fiber. Since 8+2>9 their sum fills a P-fiber. The first interval retains one virtual copy; loss four plus two.
* Two doubles: select exactly two of the four terms. The mixed allocation gives a full L-fiber by Cauchy–Davenport, and the two pure allocations give one point each in the two other residues. Adding Σ({x}) gives at least seven points. From a different full triple allow cardinalities one and two, each giving a full L-fiber of size three. Since 7+3>9 the resulting P-fiber is full in either case. Loss four plus two.

Any extra full triple used is disjoint from the initial bins and lies outside P by Claim 1. The origin terms other than x may be included or omitted as appropriate; adding all their subset sums only enlarges the fiber. Even if the extra triple shares the same P-coset, the selections are disjoint and their retained cardinality intervals add normally in the virtual projected sequence. The exact full9(M,m,6,a_P,True) passes for a_P=1,2, bounding |S∩P| by two when the lifted period equals P and using the general origin cap for strictly larger lifts. Thus all three constructions contradict minimal failure.

For D=5 the group Q has order 81 and exponent at most 27, hence rank at least two and |Q/Q[3]|≤9. Claims 2–3 give n2+n3≤8, contrary to every listed profile. For D=6, Q has order 243 and exponent at most 27, and the profiles have n3≥14. Claims 2–3 force rank two and Q≅C27×C9 (all rank≥3 types have |Q/Q[3]|≤9).

## 3. Balanced sign normalization and the last weak profiles

For D=6,m=53 suppose such a weak line exists. In every antipodal pair {v,−v} of nonzero L-cosets, balance the occupancies by changing signs of individual S-elements, while keeping any actual antipodal pair of elements that is doubly occupied. More precisely, double-occupied actual pairs contribute one term to each coset, and each remaining singly occupied pair can be oriented independently into either. Therefore the two counts can differ by at most one. Leave the unique origin term x unchanged. The resulting S' remains a set of the same distinct nonzero cardinality; each sign change merely translates subset-sum support. It is still a minimum counterexample in the same ambient group. There were at least seven antipodal pairs containing a full triple before balancing, and their total occupancies are at least three. Each still contributes at least one duplicate after balancing. Thus W_L(S')>1, so the very same exceptional-profile enumeration and Claims 1–3 apply to S'. In particular n3≥14, and every full triple now has an opposite multibin (double or triple). At least seven antipodal pairs therefore contain both a triple and an opposite multibin.

Apply §2 of the preceding reduction to S' and its missing fiber, with a=1. It produces a zero-sum-free sequence in Q containing two signed copies of every triple value and one signed copy of every double value. For each of the at least seven antipodal multibin pairs, the signed values must be identical, since otherwise two opposite terms give a zero-sum. There are consequently at least three copies of a common signed value t_i for each pair. The elements 3t_i form a set of at least seven distinct nonzero terms in 3Q≅C9×C3: the signed values belong to the multibins themselves (both signs present), and Claims 2–3 guarantee nonzero and distinct images under multiplication by three. Any nonempty zero-sum among these elements would give a nonempty zero-sum using disjoint blocks of three copies of the t_i, contradiction.

The short exact zero_free function enumerates every zero-sum-free subset of C9×C3 by adjoining distinct elements in increasing coordinate encoding, starting with {0} as empty-subset support and adjoining a only when −a is absent from previous support. This tests exactly the zero-sum-free condition. It visits 35,139 nodes, reaches size six, and never reaches size seven. Therefore no weak profile survives. All eleven rows now have uniform W_L≤1 and ordered distinct-pair cap two for every L.

## 4. General partial-kernel interval slices

Use the prior higher/localcaps bounds with W=1. If the next order N fails uniform induction, the cumulative cap of §5 still implies a uniform total duplicate bound: for each allowed origin size a and number t of occupied nonorigin bins, write E_out=m−a−t. Require E_out≤B(t) from that section (no extra restriction when ell=0). Maximize (a−1)_+ + E_out over all these integers. This finite relaxation, implemented by derivedE, gives a certified bound E_N for that order; no induction above that order is asserted.

Let χ have order r≥9, H its kernel, h0=|H|=M/r, and a=|S∩H|. Enumerate the sorted positive nonorigin multiplicities p=(p1,...,pl), sum m−a, l≤r−1. For each available uniform duplicate bound E_N and N≤h0, choose a subgroup of H of order N. Every H-coset has at most h0/N distinct N-cosets, so

    (a−h0/N)_+ + Σ_i(p_i−h0/N)_+ ≤ E_N.

Also every p_i≤min(h0,min_N(h0/N+E_N)). These are necessary tests independent of character type.

Take any prefix of these nonorigin bins with selected sub-bin sizes d_i≥2 (full bins except possibly the last), and allow cardinalities 1..d_i−1. Put g=Σ(d_i−1) and k=number selected. For any fixed allowed cardinalities let X⊂H be the sum of the internal restricted slices and Σ(S∩H), up to translation. Each slice of d_i distinct elements has at least d_i possible sums by the odd-order restricted-sum theorem cited in the reduction. If X has trivial period, Kneser gives |X|≥F(a)+g. If its exact period J is proper nontrivial of order R, the support X/J is aperiodic. The total projected slice growth is at least

    max(0,g−E_R, Σ_i(ceil(d_i/R)−1)).

Here the global projected duplicate loss over the disjoint sub-bins is at most E_R (use m if no better bound is known); independently each slice projection starts with at least ceil(d_i/R) distinct values. The multiset interior-sum lemma of the reduction applies for every allowed cardinality. The projected origin support is itself aperiodic, since its period would propagate into X/J, and has size at least

    max(ceil(F(a)/R), Q(max(0,a−A(M,R,m)), C_R)),

where C_R=min(R,min_{N≤R}(R/N+E_N)) and Q is the exact layer bound. Thus multiply the sum of the two lower bounds by R to bound |X| in this period case. Include the case X=H, and take the minimum over all possible orders (and the trivial-period bound). Independently X contains a translate of Σ(S∩H), so this minimum may be increased to at least F(a). Call the final bound B. It holds uniformly for all allowed cardinality vectors.

The virtual projected sequence in G/H reduces each selected multiplicity by two (even if only part of the bin was selected), retains all other terms, and has nonzero multiplicities nz with total n=m−a−2k. Its support Y, up to translation, has size at least the minimum of the following:

* r, for a full support;
* exact transpose-layer bound 1+Σ_l(F(#bins with residual multiplicity≥l)−1), for an aperiodic support;
* for every proper nontrivial period of size s (s=3,9 when applicable), s times the exact layer bound in the quotient by that period. If P' is its lift, of order h0*s, nonzero count there is at least max(0,m−A(M,h0*s,m)−2k,n−sum of the largest s−1 residual multiplicities). Multiplicity cap there is min(C_(h0*s),sum of the largest s residual multiplicities). The order-s subgroup in cyclic G/H contains only s−1 nonzero values, and each other coset contains at most s, proving both bounds. As before all quotient support bounds are conservatively capped by their ambient order.

For every point in Y, translated to the chosen cardinality offsets, the original fiber has at least B points. Every one of the r fibers has at least F(a) points by saturation. Hence the exact inequality

    |Σ(S)| ≥ r F(a) + (B−F(a)) |Y|.

If its lower bound reaches T, the occupancy profile is impossible. The function contradiction tests every prefix with every possible last sub-bin size. It uses no information about the unknown internal group H beyond orders, so covers all character types with that kernel size.

## 5. Exact cost floors and completion

For any order r and unit t, use the same integer Fourier cost vector as in the reduction (single cost for t=0, summed cost for t≠0). Sort the r−1 nonzero costs increasingly. By the rearrangement inequality the least possible cost for a sorted multiplicity profile is the dot product against this sorted cost list. For each admissible a enumerate all nonincreasing partitions of m−a into ≤r−1 positive parts subject to the capacity and duplicate-excess tests. The recursive lower bound for unfinished cost fills at the current maximum part size using the cheapest remaining residues, a relaxation of every continuation. Stop exploring a branch when this lower bound reaches the exact cutoff from the prior maximum test (twice that cutoff for joint costs). Return the minimum cost of a profile not contradicted by §4, or the cutoff if none lies below it. This is a valid lower bound, even if a profile is compatible with no actual subset or a more elaborate extraction would rule it out.

Use the maximum of this new floor and the prior single/joint floors. Apply the prior exact maximum-coefficient comparison or exact whole-unit-orbit Fourier mass bound; for order three simply use the prior floor. The full exact replay gives:

    (5,1,1,21) profile-max
    (5,1,1,22) profile-max
    (5,1,0,30) max
    (5,1,1,30) profile-orbit
    (5,1,1,31) profile-orbit
    (6,1,1,38) profile-max
    (6,2,0,38) profile-max
    (6,2,0,39) profile-max
    (6,1,0,53) max
    (6,1,1,53) max
    (6,2,0,53) max
    PASS: all eleven residual rows eliminated

There is no minimum counterexample in the subgroup/quotient-closed exponent-dividing-27 class. This proves the claimed all-rank/all-cardinality subclass.

## 6. Reproduction and review

Run, with assertions enabled, from the dossier root:

    python sims/exponent27_agent4.py
    python sims/exponent27_close_agent4.py

The second driver (exact git blob b784a94754147289fb803f6ef1475ce589579899) imports the first and the existing exponent49 exact rational Fourier utilities. First-stage replay establishes the eleven-row input; second-stage replay excludes exactly those rows with integer arithmetic, and includes the exhaustive 35,139-node zero-sum-free census. No end-to-end Lean claim. The structural arguments (especially balanced sign normalization, general partial-fiber origin projection, lifted periods) and the inherited analytic dependencies need independent mathematical review; priority not established. The unrestricted original remains open, no original-solution count increment.
