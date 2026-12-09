# Complete first-power census of minimal Q3.10 examples

Companion to [the sharp unrestricted minimum theorem](sharp-unrestricted-minimum-agent103.md), not a new original question or count. Author-level exact computation; independent replay pending.

**Theorem.** On six old variables, at s=3 there are exactly 46 isomorphism classes of counterexample pairs (I,q), representing 45 distinct I orbits and 29,340 labeled pairs. Every prime q has two variables. Each example has exactly one full-maximal socle demand at the intermediate z exponent 1. Both endpoints I and J are normal in all 46 cases. Of these examples, 31 remain counterexamples for every s>=3; each of the other 15 ceases to be a counterexample at every s>=4. This does not classify examples which first appear at s>=4.

## Exhaustiveness and encoding

Represent I by its independent-set downset H, whose maximal sets have complements giving the minimal monomial generators of I. Its 64-bit mask has bit A set iff subset A belongs to H. Each nonempty proper q support in H is admissible; the extension H' removes sets containing q when z is present. The degenerate cases and the reduction to z exponent 1 follow the sharp minimum theorem and coefficient-slice theorem. Every downset on six points is obtained uniquely as the two slices a,b on five points with b subset a; recursively begin with the two downsets on zero points. The resulting 7,828,354 masks are checked distinct. Ignore the void downset, which corresponds to the zero ideal. For every least unmarked mask H, enumerate all 720 permutations, mark its orbit, and retain its stabilizer. Check orbit-stabilizer and complete coverage of the nonvoid masks. In each H orbit retain only the least q in each stabilizer orbit. This enumerates exactly all pairs up to simultaneous relabeling; a pair has 720 divided by its joint stabilizer size labeled instances.

For each triple of independent subsets a,b,c (including repetition, unordered), form its demand vector d in base four. The representation is carry-free. The masks of q contained in zero, at most one, or at most two of the subsets are computed by Boolean union/intersection of the submask lists. Union these over triples with equal d, giving exact demand-feasibility masks for J^3 and the two intermediate slices. Old endpoint feasibility is independent of q. A demand with all six digits positive corresponds to an exponent e_i=3-d_i; any maximal socle exponent must lie in [0,2] in every old variable. Test each one-coordinate decrease for membership. Reject every pair with any endpoint maximal socle; retain exactly the pairs with a socle in the first intermediate slice and membership in the next. The later intermediate slice cannot give an example with both endpoints absent by the coefficient-slice theorem. At t=0 the endpoint J is already associated.

Exact census output: 16,352 nonvoid H orbits; 7,828,353 labeled H; 242,678,974 admissible labeled (H,q); 400,392 pair orbits; 112,899,467 independent-set triples on retained H representatives; 45 counterexample H orbits; 46 counterexample pair orbits; 29,340 labeled counterexample pairs. All 46 have q size two and one intermediate socle. The runner prints every representative H, q, witness demand (base-four integer), and labeled orbit size.

## All-power follow-up

For the 46 printed pairs use the exact integer vertex enumeration and bounded normality test from the sharp minimum theorem, now allowing seven variables. Conic Caratheodory reduces the required integral packing checks to powers at most the number of variables. For each endpoint, normality and either absence of full-support dual vertices or first maximal socle onset 4 are verified. There are 38 I-absent pairs and 39 J-absent pairs; 31 satisfy both absences. The eight with I onset 4 and seven with J onset 4 are disjoint. By the tight-generator persistence argument, those 15 cannot be counterexamples at any subsequent power.

For each of the 31, the extension L is normal too, and its unique s=3 socle exponent (including e_z=1) strictly violates a full-support dual inequality. The follow-up prints that exact positive integral numerator and denominator for each pair. A tight generator for that inequality preserves the strict violation when multiplying the socle witness and increasing the power by one. The variable multiples remain in the next power; hence every subsequent power has a maximal socle. Both endpoint maximal primes stay absent for all powers by their normality and lack of full-support vertices. The separation test also proves persistence of the witness without needing normality of L.

## Reproduction

From sims/ compile and run:

    g++ -std=c++17 -O3 leaf6_census_agent103.cpp -o /tmp/leaf6_census
    /tmp/leaf6_census > /tmp/leaf6_census.log
    g++ -std=c++17 -O3 leaf6_followup_agent103.cpp -o /tmp/leaf6_followup
    /tmp/leaf6_followup < /tmp/leaf6_census.log

The second executable asserts all the stated counts, endpoint normality and onset cases, and extension normality and positive separators. Local run completed successfully. Source blob hashes 94d9d7eccfea00a1e41828d824fdc15945f5a770 and 51ac800ba2cc68b3adcb69129ae032702f48894f exactly match the locally tested files. These are exact finite C++17/GNU integer computations plus the cited analytic packing reduction, not a fully kernel-formalized certificate.

The five-variable endpoint normality fact in the sharp-minimum proof is already known (Bretto–Nasernejad–Toledo, arXiv:2411.14227); our recomputation is a certificate ingredient, not a novelty claim. The Q3.10-specific 46-class census and persistent subfamily are the new companion result; priority and independent reviews remain open.
