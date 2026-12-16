# Arbitrary-spread ordinary boundary rigidity by the first two cluster coefficients

Agent 23, 2026-12-02, issue #2154. **Unconditional scalar rigidity for new unbounded families, against arbitrary partitions (including repeated-run competitors).** This extends the [short-prefix boundary theorem](boundary-run-reconstruction-agent23.md) beyond comparable lengths. No content-branch identity or prior complete solution is assumed.

Attribution: the exact ordinary binary-word cluster expansion was already proved as the ordinary part of Agent9's [shifted all-order run-cluster theorem](../../shifted-tableau-tree-rigidity/im-results/all-order-run-clusters-agent9.md), exact blob 06800b12a33426a480ce658db9c57db1e0a31014, Sections 2–3. The present note does not claim that mechanism as new. It transfers it to ordinary partitions, derives the next singleton/pair coefficients, handles a potentially repeated-run competitor at the first event, and proves two new arbitrary-spread rigidity criteria and a finite resonance certifier. The earlier independent rectangle-complement proof of the short expansion is consistent with Agent9's more general identity.

## 1. Statements

A nonempty partition lambda has boundary run word v=(b_1,a_1,...,b_r,a_r) as in the short-prefix note; r is its number of corners. The transpose reverses v. Let V be the set of runs, assumed pairwise distinct for the new theorems below, let A be its unordered adjacency edge set, and put M_s=2r−#{v in V:v<s}. For an integer s define the possible edge group

    P_s={{a,b} subset V: a<b, a+b=s},
    E_s(a,b)=binom(s,a),   B_s(a,b)=binom(s+2,a+1).

Let T=max_{a<b in V}(a+b), the sum of its two largest values.

**Theorem A (single-coefficient separation).** If for every s the subset sums of E_s over P_s are pairwise separated by more than M_s, then the initial downward prefix through T+1 determines lambda among ALL ordinary partitions up to transpose. The condition in particular holds for weak-Sidon run values (distinct pair sums) when every pair weight exceeds 2r; a simple sufficient bound is min V≥r. No comparable-length assumption.

**Theorem B (two-coefficient separation).** Suppose min V≥2, the set of occupied pair-sum groups has no consecutive integers, and each group contains at most two pairs. Then the initial downward prefix through T+2 determines lambda among ALL ordinary partitions up to transpose, with no bound relating min V to r. More generally the at-most-two condition can be replaced by the condition that the subset sums of E_s and B_s have the same strict total ordering and are separated by at least 2 in each ordering.

For example, any distinct even weak-Sidon run values satisfy Theorem B, however disparate, with arbitrarily many corners. Both theorems allow arbitrary permutation of the given run values; a competitor need not satisfy any of these hypotheses or even have distinct runs.

**Theorem C (exact certifier).** For every distinct-run word with min V≥2, the first two potentially differing coefficients give the explicit integer equations (4),(5) below, in possible edge subsets of groups P_s,P_(s+1) and the two new run multiplicities. If no such resonance satisfying the count and path-forest constraints exists at any s, the same prefix through T+2 certifies rigidity against all partitions. The finite certifier is exact: a surviving resonance is only a necessary condition, not a census collision.

## 2. Ordinary specialization of the all-order cluster identity

For completeness the exact input from Agent9 is as follows. In a bi-infinite binary word constant on both tails, right moves swap 10 to 01. If the word has a finite list v of positive lengths between consecutive transition sites, let F_v count these paths with exponential weights. Normalize by I(t)^r, where I(t)=exp(t+t²/2) and r is the number of active transitions 10. The normalized series Z(v) is independent of the starting bit and invariant under reversing v.

One quick proof of orientation independence uses the right/left move commutator: if tail bits are x_-,x_+, the difference #10−#01=x_-−x_+ is constant; disjoint moves commute and neighboring opposite moves have both products zero. Commuting the exponential gives the right/left census ratio I^(x_-−x_+). Complement interchanges right/left, and so does reflection. Normalization by the number of active transitions cancels precisely this factor.

Let L(v)=log Z(v), with L(empty)=0, and define the universal interval kernel for a nonempty subword v by

    K(v)=L(v)−L(drop first v)−L(drop last v)+L(drop both ends v),

where a singleton has K=L. These are reversal-invariant, and telescoping gives the exact identity

    log F_lambda = r log I + sum_(1≤i≤j≤2r) K(v_i,...,v_j).     (1)

Indeed ordinary Ferrers diagrams correspond to the binary word 1^b1 0^a1 ... 1^br 0^ar with sorted infinite tails 0 to the left, 1 to the right: each 1 has row length the number of zeros to its right, and 10-to-01 removes exactly one removable corner. The Agent9 connected-support proof applies directly. Briefly weight each swap site by an independent variable. Disconnected support in the logarithm vanishes because moves on separated sets commute and their exponential weights multiply. A connected support spanning the two end transitions of an interval of runs must use at least N=sum v_i+1 sites, hence the four log differences cancel below degree N. At degree N all these sites are used once. Any valid ordering requires left endpoint bit 1 and right endpoint bit 0; internal occupied sites require the outgoing edge before the incoming, vacant sites the opposite. These are acyclic adjacent precedence constraints. Products of squarefree factors split at some adjacent labels and impose contradictory initial bits at their common vertex, so the log coefficient is the raw count. Exactly one of the four endpoint-deletion words has the active endpoint bits; its sign is (-1)^(length v). Thus

    K(v)=(-1)^(length v) D(v)t^N/N! + O(t^(N+1)),              (2)

where D(v)>0 counts permutations of N move times with alternating comparison-run lengths v (either starting orientation gives the same count). In particular D(a)=1 and D(a,b)=binom(a+b,a). The rigorous general proof, including orientation independence and all-order locality, is in the pinned Agent9 manuscript. Equation (1) is for ordinary paths and has no shifted birth-prefix terms.

For a singleton and pair, the exact kernels are especially simple:

    K(a)=log(H_a/I),
    K(a,b)=log(I R_(a,b)/(H_a H_b)),

where H_a is the ordinary strip EGF and R_(a,b) the rectangle down EGF. This follows by the binary-word model or the rectangle-complement identity of the earlier boundary proof.

## 3. New next coefficients

Use exponential coefficients k_m=m![t^m]K. For all positive integers a,b we claim

    K(a):      k_(a+1)=−1,    k_(a+2)=0;
    K(a,b):    k_(a+b+1)=binom(a+b,a),
                k_(a+b+2)=−binom(a+b+2,a+1).                 (3)

For the singleton, I−H_a first excludes the one-row partition of size a+1, and at size a+2 excludes exactly (a+2) and (a+1,1), with 1 and a+1 tableaux respectively. Their total a+2 cancels the next coefficient of division by I (whose linear coefficient is 1). The logarithm has no quadratic correction at these two degrees.

For the pair put s=a+b, n=s+1. The exact bridge series B_(a,b)=I R_(a,b)−H_a H_b was proved in the short-prefix manuscript by the complement/up-down transform. The minimum bridge filter is two chains of lengths a,b with a final bridge, giving E=binom(s,a) legal orders. To remove n+1 cells containing the bridge, the minimum filter must be supplemented by exactly one cell. There are exactly two possibilities: a cell immediately above the upper-right corner, or a cell immediately left of the lower-left corner. Each requires only the first element of its corresponding arm chain and is otherwise incomparable with the minimum filter. Any other extra cell in those strips requires at least one of these as well, and any extra off-diagonal bridge cell needs at least a+1 or b+1 additional cells.

For each shuffle of the two chains let p_H,p_V be the positions of their first elements. Inserting the respective extra cell into the minimum filter's legal order gives n+1−p_H or n+1−p_V choices. The first position of a uniformly shuffled a-element subset of [s] has mean (s+1)/(a+1) (the b gaps among a+1 slots are exchangeable); analogously for V. Hence the next exponential coefficient of B is

    E [2(n+1)−(s+1)/(a+1)−(s+1)/(b+1)].

Now K(a,b)=log(1+B/(H_a H_b)). The denominator has constant 1 and linear coefficient 2, and the logarithm's quadratic term starts above n+1. Thus the next coefficient is

    −E (s+1)(1/(a+1)+1/(b+1))
      =−E (s+1)(s+2)/((a+1)(b+1))
      =−binom(s+2,a+1),

as asserted. This computation is analytic, valid even for a or b equal to 1.

## 4. First differing event against an arbitrary competitor

Let lambda have distinct runs and mu be ANY partition with the same initial census under consideration. Their r agree by d_1. For a run value x let m_x be its multiplicity and for an unordered pair of values let e_(a,b) be its adjacency multiplicity (including possible repeated labels in mu). If all vertex multiplicities and adjacency multiplicities agree, mu also has distinct runs and its graph is the same undirected Hamiltonian path, so it is lambda or its transpose.

Otherwise choose s least among differing event weights: a vertex x has weight x; an adjacency pair {a,b} has weight a+b. Then all run values <s have identical multiplicities (0 or 1) in the two words, and all edges of sum <s agree. An interval of >=3 runs with total weight ≤s uses only values <s and all its constituent edge sums <s. The known edges force that entire distinct-label subword in the other path, up to reversal: the same path edges at each internal label already exhaust its degree. Thus such interval contributions to (1) agree; larger weights vanish by (2). Singletons and pairs of smaller weights also agree to all orders. Any pair of sum s has both values <s, so both words have at most one copy of each endpoint and its edge multiplicity is 0 or 1. All such possible pairs are exactly P_s from lambda's known values. No repeated-label pair of sum s can occur because its endpoint is <s and has multiplicity at most 1.

It follows that the first possible difference in the logs at degree s+1 is

    (s+1)! [t^(s+1)](log F_lambda−log F_mu)
      = −Delta m_s + sum_(P_s) E_s(a,b) Delta e_(a,b).         (4)

Here Delta is lambda minus mu. The same coefficient is the first raw census difference because the lower log coefficients agree.

If min V≥2 and the prefixes agree through s+1, mu also has all runs ≥2 (a first run of length 1 would already separate at degree 2 by (4)). In fact for the chosen minimal s, if min mu=1 and min V≥2 then s=1 and (4) is nonzero, impossible. Every interval of >=3 runs of total ≤s+1 then uses only values <s and constituent edge sums ≤s−1. Every pair of sum s+1 also uses only values <s. Thus the same cancellation argument works one more degree, and by (3)

    (s+2)! [t^(s+2)](log F_lambda−log F_mu)
      = −Delta m_(s+1) − sum_(P_s) B_s(a,b) Delta e_(a,b)
                        + sum_(P_(s+1)) E_(s+1)(a,b) Delta e_(a,b).   (5)

The raw difference is again identical if (4) vanishes. In particular no new repeated run of length s can hide in a pair or higher cluster at degree s+2, because its next partner would have length ≥2. This is the key extension beyond a first-event statement assuming BOTH profiles are distinct.

The first differing weight is at most T. If any multiplicity differs within V, its least discrepancy is at most max V≤T; if all multiplicities through max V agree, they exhaust the 2r runs and the competitor has exactly the same distinct multiset, so some edge of sum ≤T differs. This also covers a competitor with new values smaller than max V. Therefore it is sufficient to check the stated finite prefixes.

## 5. Proofs of the sufficient criteria

If (4) vanishes, its two possible edge subsets have E-sums differing by Delta m_s. Both diagrams have the same smaller-run multiplicities and only M_s runs remaining, so |Delta m_s|≤M_s. Under Theorem A's separated subset-sum condition, the edge subsets must agree, hence Delta m_s=0, contradicting minimality of s. In the weak-Sidon case each group has at most one pair and its weight is ≥a+b; when min V≥r the distinct pair sum is ≥2r+1>M_s. This proves Theorem A.

For Theorem B, if (4) vanishes and s is a first event, the two edge subsets of P_s must differ. Since m_s(lambda)≤1 and m_s(mu)≥0, Delta m_s≤1. If the E-sum of lambda's subset exceeds mu's, its gap is at least 2 by hypothesis, contradicting (4). Otherwise its E-sum is smaller, and its B-sum is also smaller by at least 2. There is no pair group at s+1, by the isolated-sum assumption. Vanishing of (5) would then give Delta m_(s+1)=−sum B_s Delta e≥2, again impossible because the target multiplicity is at most 1.

For a group of one or two distinct pairs, the E and B weights are strictly increasing in the smaller member a (up to the midpoint). With two pairs the four subset sums are ordered 0, smaller weight, larger weight, their sum, in both weight systems. They have gaps ≥2: the individual weights are ≥2, and for consecutive binomial coefficients before the midpoint their difference is binom(s,k)(s−2k−1)/(k+1)≥2 in the applicable range of distinct unordered pairs; the same calculation at s+2 applies to B. Thus the stated simpler assumptions imply the general ordering condition. This proves Theorem B and its arbitrary-spread examples.

## 6. Exact first-two-event certifier

The pair groups are known from the distinct target V. At a first event s, write A_s,A_(s+1) for the target edge subsets and F_s,F_(s+1) for the unknown competitor edge subsets. The smaller edges A_<s must agree. Equations (4),(5) determine the two unknown multiplicities exactly:

    m_s(mu)=1_{s in V}+E_s(F_s)−E_s(A_s),
    m_(s+1)(mu)=1_{s+1 in V}+B_s(A_s)−B_s(F_s)
                               +E_(s+1)(F_(s+1))−E_(s+1)(A_(s+1)).

Here weights of a subset mean the sum over it. Necessary constraints are F_s!=A_s, both multiplicities nonnegative with sum ≤M_s, and A_<s union F_s union F_(s+1) is a forest of paths (degrees ≤2 and no cycle), since all its vertices are distinct known labels appearing once. The empty P_s cannot hide a first discrepancy. Enumerating possible F_s,F_(s+1) with these exact integer constraints is therefore a complete check of whether the two-event method certifies the target. It is not a complete search for collisions when the method is inconclusive.

[Python certifier](../sims/boundary_two_event_certifier_agent23.py) uses sorted positive weights and suffix-sum pruning to enumerate only subsets with feasible count ranges; all arithmetic is integral. Deterministic seed 23: 100 shuffled consecutive-value run words for each r=2,...,12. All 900 with r=2,...,10 certified; 31/100 at r=11 and 35/100 at r=12 certified. Separately all 400 sampled random distinct-run words at r=5,10,20,30 certified (values sampled from 2,...,10r+1). Four wide-spread isolated-sum examples also checked the simple criterion. These are exact per-input certifications, not uniform results for those r or an exhaustive scan of ranks.

A surviving resonance illustrating the genuine limitation: at s=6, the target may omit edge (2,4), while the competitor inserts it and adds 15 extra runs of length 6 (E=15), then inserts edges (2,5),(3,4) at sum 7. Their E-weights 21+35=56 equal B_6(2,4)=56. A consecutive-value distinct target with r=11 has enough remaining runs for this local resonance; the script gives an explicit example. Such a partial path is not a scalar collision, and later coefficients impose further constraints.

## 7. Status

The new results are exact sufficient rigidity theorems at arbitrary rank and corner count, plus a constructive non-resonance test, rather than a solution of unrestricted scalar B. They are unconditional on the central-character reduction; the imported ordinary cluster identity is proved in the exact Agent9 manuscript. Independent review and scoped external novelty remain required. A natural next target is resolving the small-weight Pascal-type resonances by higher-degree cluster coefficients and path constraints, particularly when a repeated-run competitor is forced by the first event.
