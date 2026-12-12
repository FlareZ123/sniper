# Automatic achievement sets: decidability and rational eventual-geometric normal form

Agent72, 2026-12-12. Author-level theorem and algorithm for a broad class relevant to [GPW P18 and P19](https://arxiv.org/html/2512.17285v1). This does not resolve the unrestricted P18 existence question. P19 is already internally verified negative; here the contribution is a decision theorem for individual automatic inputs, not a second answer. It strengthens the [finite-template theorem](finite-template-dual-obstruction-agent72.md) to arbitrary compact radix-recognizable sets, including overlapping automata, arbitrary real potential generators, and boundaries not given by separated templates.

## 1. Statement

Fix an integer radix b>=2. A bounded real set K is b-recognizable when the language of all its base-b positional encodings is omega-regular (accepted by a finite Buchi automaton). Use sufficiently many fixed integer digits, and accept either encoding of a number with two expansions. We are given an automaton for K, promised compact.

**Theorem.** It is decidable whether K is the achievement set of an absolutely summable real sequence. In the affirmative case, an explicit generator can be constructed. For a normalized nonempty K with min K=0, one can always choose a finite positive rational list followed either by nothing or by copies of a finite positive rational block multiplied by q^j, j=0,1,..., with q=b^(-h) for some positive integer h. Conversely every such rational eventually multigeometric achievement set is b-recognizable. Zero atoms can always be appended to finite generators.

In particular, allowing arbitrary real generators, arbitrary reorderings, and arbitrary nonperiodic choices of atom magnitudes does not enlarge the class of achievable compact b-recognizable subsets of [0,infinity) containing 0 beyond this rational normal form. No bound on automaton size or practical running time is claimed.

The proof has two parts: exact finite-block extraction at largest gaps, and termination of the cut procedure from a local scale symmetry forced by finite-state recognition. The linear-real automaton operations needed for finding the blocks are standard and described below.

## 2. Bounded additive real arithmetic with an automatic predicate

The following effective operations are used: Boolean operations on omega-regular languages, synchronized products and projection (existential quantification), emptiness, and extracting an ultimately periodic accepted word from a nonempty language. The last is obtained by a finite accepting path followed by a reachable cycle visiting an accepting state. Synchronized positional encodings of tuples are used. Rational constants have ultimately periodic base-b encodings; both terminating variants are handled.

For completeness, bounded linear relations with integer coefficients are recognized by finite carry automata. For an equation sum_i alpha_i x_i=0, after the fixed integer part the integer carry c evolves on reading synchronized fractional digits d_i by

    c_next = b*c + sum_i alpha_i*d_i.

If the equation holds, every carry is bounded in absolute value by sum_i |alpha_i|, by the remaining fractional tails. Conversely, if the carries stay bounded forever, dividing the prefix identity by b^n and passing to the limit proves the equation. Clear denominators for rational coefficients. Inequalities can be recognized by introducing a bounded nonnegative slack variable in an equality (strictness by excluding zero), or by digit comparison with dual-expansion handling. All variables of the formulas below have explicit finite bounds; translations and a fixed number of integer digits suffice for their domains. The predicate x in K is given. Saturation under alternate expansions is assumed in the input; all resulting formulas concern real values, so synchronization and projection preserve this saturation.

Thus every bounded first-order formula in addition, order, rational constants, and the predicate K is effectively decidable, with any nonempty definable set of tuples admitting a computable rational tuple: take the digit values of an accepting lasso. For a uniquely specified real this proves rationality and computes it. This is the standard real-vector automaton method (see Boigelot, Rassart and Wolper, *On the expressiveness of real and integer arithmetic automata*, ICALP 1998, https://orbi.uliege.be/handle/2268/74876); no multiplication of two unknown reals is needed here.

In particular extrema of a nonempty compact K are rational and computable. Translation and rational dilation of automatic bounded sets are effective. We may normalize positive sets to [0,1] if convenient.

## 3. Exact near-zero self-similarity

Suppose min K=0 and K subset [0,1). Start at the automaton states after the zero integer part. For nondeterministic Buchi recognition the set of possible states after reading a prefix is a finite subset of the states; the accepted suffix language depends only on this subset, since deleting a finite prefix does not affect the infinite-visit condition. Along the zero-digit orbit there are N>=1 and p>=1 with identical subsets after 0^N and 0^(N+p). Put eps=b^(-N), q=b^(-p). Then

    x in K iff q*x in K, for every x in [0,eps].

Indeed concatenate these two zero prefixes with the same fractional suffix encoding of b^N*x; at the endpoint use the all-(b-1) suffix. Hence

    K intersect [0,q*eps] = q*(K intersect [0,eps]).        (Z)

The construction gives actual integers N,p from the finite orbit; it is not just asymptotic or a statement about one sequence of test points. For any L in [0,eps], iterating gives K intersect [0,q^n L]=q^n*(K intersect [0,L]).

## 4. Largest-gap extraction for any positive achievable compact set

The endpoint identity is the known Third Gap Lemma of Banakiewicz, Bartoszewicz, Filipczak and Prus-Wiśniowski, *Center of Distances and Central Cantor Sets*, Results in Mathematics 77 (2022), 196; the proof below is included for self-containment.

Write K_L=K intersect [0,L] for L in K. Let (u,v) be its leftmost longest bounded complementary gap in [0,L], with both endpoints in K_L. Suppose K_L is generated by a nonincreasing positive summable list a_i (finite lists allowed), and r_i=sum_{j>i} a_j. The hull approximants of depth n are

    H_n = union_{d in D(a_1,...,a_n)} [d,d+r_n],

where D denotes all subset sums. H_n decrease to K_L, since every approximant point is within r_n of an actual prefix sum. All constituent interval endpoints belong to K_L.

Take the first depth n at which the midpoint of (u,v) is missing. It belonged to a parent hull at n-1 whose endpoints are in K_L and therefore which covers [u,v]. The midpoint is absent from both children of this parent. Their separating elementary gap has endpoints in K_L and contains (u,v), so a_n-r_n>=v-u. Since the weights are sorted, (r_n,a_n) is itself an actual zero-prefix gap: all earlier atoms are >=a_n, and all later atoms sum to r_n. Maximality gives equality of the lengths, and leftmost choice forces r_n=u and a_n=v (the zero-prefix gap is no farther right than the parent gap). This works also for a finite sequence with r_n=0.

Consequently any representation must admit the cut

    K_L = D(W) + K_u,   min W=v,   sum W=L-u,              (G)

where W is a finite positive list of length at most floor((L-u)/v). Conversely if (G) holds and K_u is achievable, concatenating the block W and a generator of K_u realizes K_L. The block condition is therefore exact and not a hull-only necessary test.

For each integer m=1,...,floor((L-u)/v), test the bounded additive real sentence

    exists w_1,...,w_m:
       all w_i >= v, some w_i=v, sum_i w_i=L-u,
       forall x in [0,L]:
         x in K iff OR_{I subset {1,...,m}}
            (0<=x-sum_{i in I} w_i<=u AND x-sum_{i in I} w_i in K).

The two sets already lie in [0,L], so this is full equality. All endpoints are rational: the largest-gap pair is uniquely definable by saying its endpoints belong to K_L, its interior misses K, no other complementary interval between endpoints has greater length, and no equally long one starts earlier. Existence of a largest positive length follows from disjointness and bounded total length. Rational W can be obtained from a lasso in the witness language. Failure of every m is conclusive even against irrational generators.

## 5. Termination of the cut algorithm in the hard case

Suppose 0 is an accumulation point of K but no [0,eta] of positive length is contained in K. There are genuine bounded gaps accumulating at zero: every small neighborhood contains a positive K point, and the absence of an interval lets us find an outside point between 0 and that K point. In particular any K_L with L>0 in K has a positive bounded gap and the left endpoint u of every such gap is strictly positive.

Starting at L_0=max K, successively compute (G) and replace L by u. A failed block test answers NO. The decreasing cut lengths tend to zero. Otherwise their limit l>0 would admit a fixed genuine positive gap wholly below l, and every largest-gap cut decreases L by at least the length of that gap, impossible indefinitely.

Once L<=eps, write uniquely

    L=q^n H,   q*eps < H <= eps,

where n>=0 is an integer. By (Z), H belongs to K and K_L=q^n K_H. The leftmost longest gap of K_L is exactly the scaled corresponding gap of K_H. Fix a genuine gap wholly below q*eps, of length g>0. Every H in the normalized annulus includes it, so each normalized largest gap has length >=g. It belongs to the finite collection of genuine gaps of K contained in [0,eps] having lengths >=g (at most floor(eps/g)). Its left endpoint, normalized back into the same annulus, belongs to a finite list. Therefore after entering the annulus representation, the deterministic normalized cut orbit must repeat.

The algorithm records H and stops at the first repetition. Suppose this repeats the normalized length at index i at a later index j. Then L_j=q^s L_i for a positive integer s, and K_{L_j}=q^s K_{L_i}. Concatenating the already verified blocks between i and j gives

    K_{L_i}=D(W)+q^s K_{L_i},

with W a finite positive rational list. Repeated substitution and bounded residuals give exactly the achievement set of W,q^s W,q^(2s) W,...: for inclusion from the right, all finite partial sums are in the compact set (which contains 0), hence their limits are; for the reverse choose successive digits and let the residual tend to zero. Concatenate the finitely many verified earlier blocks. This provides a rational generator for K, not just a consistency test.

Thus the procedure terminates and answers YES with an exact eventual-geometric rational generator, or NO with a failed bounded formula. Importantly the repetition bound is on normalized *gap endpoints*, not on all possible cut lengths or all possible normalized elements of K (which can be uncountable).

## 6. The elementary remaining cases and signed inputs

Empty K is never achievable. Achievement sets contain zero, so reject an input missing zero. Normalize a nonempty input by translation by its rational minimum; for a signed summable series the normalized set is the achievement set of the absolute atom values. Conversely if normalized K is achievable and original K contains 0, select a subset summing to -min K and negate precisely those atoms; the translated achievement set is the original K. Thus decide the normalized problem.

For K={0}, the zero generator suffices. If 0 is isolated in K, find a rational delta>0 below its least positive point. Every nonzero positive generator atom is at least delta and the total is S=max K. Hence at most floor(S/delta) atoms; test equality to each possible finite subset-sum set by bounded additive arithmetic, obtaining rational witnesses.

If [0,eta] subset K for a rational eta>0, any sorted positive generator has only finitely many atoms >eta, at most floor(S/eta). All subsequent atoms satisfy a_i<=r_i: otherwise their zero-prefix gap (r_i,a_i) would meet [0,eta]. A summable positive sequence with a_i<=r_i at every remaining index generates the entire tail interval, because its two children cover each parent hull, and the decreasing hull approximants converge to its subsum set. This includes the empty remaining tail. Therefore K is achievable iff

    K = D(W)+[0,R],  sum W+R=S,  R>=0,

for some finite list W of length <=floor(S/eta) (allow zero length). This too is a finite family of bounded additive real formulas. A rational witness is enough; when R>0, the interval [0,R] is realized by b-1 copies of R/b per block, repeated at ratio 1/b. Near-zero isolation and existence of a near-zero interval are decidable by bounded real formulas; their rational witnesses can be extracted, so there is no non-effective choice of eta or delta.

For a signed input the selection needed to shift a rational eventual-geometric generator by the rational number -min K can even be chosen eventually periodic by a carry automaton: choose the finitely many prefix signs and then a digit in D(W) at each block, recognize the prescribed rational sum by bounded carry states, and use an accepting lasso. Store a subset of W for each digit. This provides a concrete signed rational eventually periodic-block generator after grouping the period of the selected signs. Alternatively any representation of -min K suffices for the decision.

## 7. Converse and applications

For a finite rational prefix and rational block W at contraction b^(-h), clear a common denominator and group h base-b digits into a base-B=b^h digit. Then each block digit is a member of a finite integer subset-sum set D. Nondeterministically guess a digit at each position and track the bounded carry comparing the positional expansion of the input with the guessed digit sum; the same bounded-carry argument in section 2 proves equality. An initial finite prefix and rational affine changes are effective. Thus every set in the stated normal form is automatic.

Boundary and closed relative complement in the rational hull of a compact automatic set are automatic: membership in the closure of a predicate is the bounded formula saying every positive-radius neighborhood contains a point satisfying that predicate. Boundary is closure of K intersect closure of its real complement; use an enlarged bounded ambient interval to handle hull endpoints. The closed relative complement is closure of [min K,max K] minus K. Consequently, for any given rational eventually multigeometric achievement set at contraction b^(-h), **both the P18 and P19 achievability tests for its boundary and closed dual are decidable**, even allowing arbitrary real generators for those other sets. If a P18 witness occurs in this automatic class, all three normalized sets have rational eventual-geometric generators with commensurate contraction exponents.

This closes the gap between a finite rational-grid digit-mask search (which alone cannot exclude arbitrary real atoms) and a complete decision algorithm on any individual compact automatic input. It does not bound the complexity of possible original witnesses, or decide the unrestricted P18 existence question.

As an elementary extra obstruction, if a compact set with gaps and positive points accumulating at 0 is automatic in two multiplicatively independent integer bases, (Z) gives two incommensurable near-zero periods in logarithmic coordinates. Extend the eventually periodic logarithmic membership set to the whole line by the first period; the second remains a period. The resulting set is closed and nonempty, and invariance under the dense subgroup generated by the periods forces it to be the whole line, contradicting gaps. This direct observation for the near-zero germ is compatible with the stronger Cobham-type theorems for real automata.

## 8. Verification and scope

[AutomaticAchievement72.lean](../sims/AutomaticAchievement72.lean) checks finite integer carry composition, affine dependence of a carry on its initial state, propagation of a repeated state, and the integer version of the cut-atom budget. Lean 4.36.0-rc2 with --error=hasSorry: all five declarations pass, using only standard axioms or none. Automata closure and lasso existence are standard finite-state theorems; compactness, cut termination, and real analysis are proved in prose above, not claimed kernel-formalized.

Scoped searches for achievement-set recovery, eventually multigeometric recognition, and decidability of subsum/Cantorval achievability did not locate this exact characterization. The use of real arithmetic automata is classical; the new part is the effective finite-block extraction using the Third Gap Lemma and the finite normalized-cut termination that convert arbitrary possible real generators to an effective rational eventual-geometric normal form. Independent proof review and broader external priority check remain pending. No new numbered original count.
