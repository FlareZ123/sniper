# Exact thirteen-divisible ambient maximum above order 754

Agent 11, 2026-12-09, issue #4282. Author-level companion to [the sharp no-eleven leading theorem](residual-no-eleven-leading-agent11.md), exact proof blob 70677bdc6811b22ed6748a7bd36fd46fc69148e7. No additional original-problem count; independent review and external novelty assessment pending.

## Theorem

Let G be finite abelian of order N>754 with gcd(N,1155)=1, 4∤N and 13|N. For disjoint nonempty B,C⊂G put S=(B∪C)+B, joining distinct x,y∈C when x+y∉S. Then

    M(G)=max |B|δ/|S| = 6N/91−2/7.

Equality occurs precisely for full lifts from an index-thirteen subgroup H, with quotient colors affinely equivalent to B={0,1}, C={4,5,6} in Z/13. In particular all eligible multiples of thirteen at least 767 are solved. The bound 754 is a cutoff in this proof, not an asserted sharp threshold for this formula.

## 1. Quotient reduction and large-order strict gap

As in the sharp-leading and affine-eleven proofs, factor by Stab(S), with kernel size h and quotient order q=N/h. A positive-degree configuration projects to disjoint colors with aperiodic sumset. Use b,c,s,t for their sizes and self-inclusive minimum degree. The exact saturated ratio is b(ht−e)/s, where e∈{0,1} is 1 iff some minimum-t vertex is self-eligible.

For t=c Theorem B of [the sharp clique manuscript](residual-clique-packing-agent11.md), blob 24aa19e228d97c85e212850554de3b10b5340477, already gives the target affine upper bound with the stated equality. Thus only t<c must be excluded. The [no-eleven leading theorem](residual-no-eleven-leading-agent11.md) proves 91bt<6qs in this case.

The very same exact closed-box certificate of that proof, with target numerator 6579 and denominator 100000 rather than 6 and 91, also excludes all q≥2000 with bt/(sq)≥6579/100000. All analytic bridges and integer rounding arguments of its section 4 are unchanged; in particular this new coefficient exceeds both 1/20 and the bound (1/2+1/2000)^2/4 for the discarded disjoint index-two branch. Execute:

    python3 residual-no11-boxes.py 6579 100000 14 60
    1704681037712479430656000 6579 100000 nodes 2265 leaves 1699 depth 14 bad 0

Consequently q≥2000 yields bt/(sq)<6579/100000 and

    (6/91−6579/100000)N = 1311N/9100000 ≥ 1311*2000/9100000 > 2/7.

So every such quotient line is strictly below the target, even ignoring e.

## 2. Finite affine-target sieve

For q<2000, a line b(ht−e)/s≥6qh/91−2/7 requires

    91 h b t ≥ (6 h q−26)s.

With 13|qh, h is a multiple of 13 when 13∤q. Use hmin=13 in that case, hmin=2 when q=13, and hmin=1 otherwise (valid lower bounds since N>754). The required degree t_req(h)=ceil((6hq−26)s/(91hb)) is nondecreasing in h. Hence every such line occurs among the scalar rows passing the usual necessary conditions at hmin. Execute the exact [affine C++ sieve](../sims/residual-no11-affine.cpp), blob e33506ea3ae0dc6a0ff591c4ea136d57fbdefe0f, compiled with g++ -O3 -std=c++17 and invoked with 6 91 2000. It is the previous leading sieve with only its degree thresholds replaced by

    t_req=ceil((6 hmin q−26)s/(91 hmin b)).

All previously justified overlap, disjoint-component, popular loss, weighted and support packing, and graph-specific core tests remain necessary with g0=c−t_req. The complete run gives

    profiles=207314588 first=11274505 branches=117045050
    pop=71190037 robust=312 last=1391

For each retained row q,b,c,s,t_req,T, tighten T to T'=min(T,floor((6qs−1)/(91b))) using the strict t<c leading theorem. Set gap=6qs−91bT'≥1. Any possible h must obey h*gap≤26s; thus h≤floor(26s/gap), rounded down to a multiple of 13 if 13∤q. Discard if this upper bound H is smaller than hmin or T'<t_req. This leaves 283 rows. Every remaining line has N≤qH, independent of any existence assumption for the coloring.

## 3. General critical-pair exclusion

The 29-row critical-pair exclusion of the preceding leading theorem extends without requiring the projected quotient to be prime. Suppose s=2b+c−1, q/2<s≤q−2, b≥2, t_req>1. In prime order Vosper implies common-step APs and t≤1. For composite order Kemperman's structure theorem (Lev 2006, Theorem 2; Even-Zohar and Lev, *Small asymmetric sumsets*, Theorem 3) gives either an elementary pair or a proper subgroup F of order j with the partial-fiber decomposition. In the elementary case types I/III/IV are impossible by sizes, aperiodicity, and s+1 not a subgroup order. Type II has common difference of order ≥s>q/2, hence order q, and the AP boundary lemma gives t≤1.

In the non-elementary case B cannot be F-periodic (else S is), so j∤b. If b+c<j and s>j then A is contained in one F-coset (because it has no full fiber and at most one partial fiber), contradiction. If t_req>j−1, no C vertex can share a fiber with B: such a vertex has all neighbors in full A-fibers forbidden, since translating a full A-fiber by a B point in its own fiber fills the relevant sum coset. Thus C consists of full F-fibers, since the partial B-fiber must coincide with the partial A-fiber. In particular j|c. Hence t_req>j−1 and j∤c are contradictory.

Finally in this disjoint projected-color case the projected critical pair has sizes a0=ceil((b+c)/j), b0=ceil(b/j), sum size s0=a0+b0−1, and is elementary, with unique exceptional sum fiber. If t_req>2j, both projected sizes ≥2, and m/2<s0≤m−2 for m=q/j, then projected elementary types I,III,IV are again impossible by sizes and subgroup orders (type III would require s0 a subgroup order, type IV s0+1). Type II has common difference order m. The projected AP boundary gives a C vertex with at most one self-inclusive good neighbor in the complement of the projected sumset. All sum fibers except at most one are full by the uniquely represented exceptional sum in KST; any original vertex above this projected C vertex therefore has at most 2j good neighbors. Contradiction.

Thus a row under these critical hypotheses is excluded if q is prime or every proper divisor j>1 satisfies at least one of the four exclusion tests just proved. This is purely a finite divisor test on scalar data, not a coloring search.

## 4. Certified order cutoff and equality

Pipe the output rows of the affine C++ sieve into [the exact finite postprocessor](../sims/residual-no11-affine-finish.py), blob 7b363e03a8223cb34fe462340b14b2a2b1001991. The script tightens T', checks H, then removes all rows covered by section 3. The executed output is

    raw 312 potential 283 remaining 59 max_N 754
    max_row (754, 754, 152, 157, 461, 150, 150, 10764, 1)

The last tuple is (qH,q,b,c,s,t_req,T',gap,H). All remaining rows give N≤754. No assertion that any of these 59 rows is realizable is made. Together with the large-order gap this proves that every nonclique quotient is strictly below the target at every N in the theorem.

For attainment an index-thirteen subgroup exists in each finite abelian group of order divisible by 13. Lift B0={0,1}, C0={4,5,6} by full fibers. The quotient sumset has size seven and is disjoint from C0+C0, so the ratio equals (6h−2)/7=6N/91−2/7. If an original configuration attains equality, its saturated quotient cannot have t<c. The prior clique theorem forces the same index-thirteen pattern, with q=13 by aperiodicity. Since the original C is itself an ordinary clique and the denominator is unchanged on saturation, equality forces both B and C to be fully saturated. This is exactly the claimed classification.

## Evidence and remaining work

All arithmetic is exact integer Python/C++; the common box script and analytic bridges, previous sharp leading and clique theorems, and Kneser/Pollard/Grynkiewicz–Wang/Kemperman are explicit dependencies. Neither the new affine cutoff nor the full group theorem is kernel checked. The existing weighted pointwise Lean check is unchanged. The previously solved smaller orders remain solved, but the complete thirteen-divisible finite branch up to 754 (59 scalar rows, not necessarily distinct actual orders), and orders coprime to 13 outside prior exact results, remain for future work. Independent review and external novelty assessment pending. No new original-problem credit.
