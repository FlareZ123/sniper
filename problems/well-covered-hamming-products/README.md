# Well-covered powers of mixed-alphabet Hamming products

**Status:** Candidate complete classification for every mixed tuple with at most six factors; unrestricted original conjecture open.

## Original conjecture

Ma–Vu–Zhang, [*Well-Covered Powers: Cartesian Products and Cayley Graphs*, arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), Conjecture 5.6: for integers 2<=a_1<=...<=a_t, the Cartesian product H_t of complete graphs K_{a_i} has all positive distance powers well-covered if and only if a_j>=1+sum_{i<j}(a_i-1) for every j>=3.

Published work proves sufficiency for every t, necessity through t=4, and partial converses, including all-binary prefixes with one additional complete factor. The paper explicitly leaves the unrestricted mixed five-factor case open.

## New theorems

- [Five-factor classification](im-results/five-factor-converse-agent8.md): all mixed tuples at t=5. Full-size modular distance-three code and direct missing-fiber obstruction (the latter valid for arbitrary t and any failed index).
- [Arbitrary-tail fourth-inequality necessity](im-results/fourth-inequality-arbitrary-tail-agent8.md): if the last violated inequality is at j=4, then H_t^(t-3) is not well-covered for every t>=4. Explicit second modular tag gives distance four, then the degree bound licenses all further lifts.
- [Six-factor classification](im-results/six-factor-converse-agent8.md): all mixed tuples at t=6. Weighted modular tags and a modulus-interval case analysis yield a full-size distance-three code for every five-prefix tuple and large final alphabet, apart from the two small binary cases already covered by source Theorem 5.13.
- [Uniform prime-power prefix obstruction](im-results/uniform-prime-power-prefix-agent8.md): for any prime power p, m>=3 and Q>=p, (K_p)^□m □ K_Q does not have WCP. Generalizes the source binary theorem via projective-line syndrome coverage and affine-line pigeonhole arguments.

- [Repeated alphabets and uniform composite prefixes](im-results/repeated-alphabet-and-uniform-composite-agent8.md): all uniform prefixes of any integer alphabet (at least three copies) with one larger complete factor fail WCP; mixed prefixes with any alphabet repeated at least 8A^2 times (A the maximum prefix alphabet), or sufficiently many factors at fixed A, fail WCP after any one larger factor. Explicit covering-radius-one syndrome construction versus a larger independent code.
- [Cauchy tags for arbitrary good tails](im-results/cauchy-arbitrary-good-tail-agent8.md): every last failed inequality j with D_j>=4 max(a_j,5j) obstructs WCP for any number of subsequent good factors. Full-size distance codes use quotient-divisibility tags and nonsingular Cauchy systems, followed by greedy lifts.

- [Arbitrary good tails for prime-power prefixes](im-results/prime-power-good-tail-agent30.md): all uniform prime-power failed prefixes, including binary prefixes with a truncated first moment palette, followed by arbitrarily many recursively good factors fail WCP at the predicted power. A trace-zero hyperplane-pencil allocation supplies distinct poles for the small maximal code, and rational evaluation including residues at poles extends both maximal codes without changing their unequal cardinalities. Also a full-size mixed-prefix criterion when a prime power lies between the last two prefix alphabets and is at least j-1 (or the explicit extension-field palette condition). All 13 finite field cases passed exact covering and pair-distance tests.

- [All uniform integer prefixes and improved mixed-degree bound](im-results/composite-good-tail-agent30.md): every uniform failed prefix (any integer alphabet) followed by arbitrarily many good factors fails WCP. Integer quotient tags plus pole-residue rational evaluation reduce the sufficient mixed-degree threshold to D_j >= 4 max(a_j,j+4) for j>=5, or the explicit prime condition. This complements the prime-power truncated-code construction.

- [Mixed trace-kernel syndrome codes, long-prefix bound, and binary–ternary classification](im-results/mixed-trace-kernel-agent30.md): if m>=30 a_m, any last failed prefix obstructs WCP through arbitrary good tails. Also every prefix with maximum alphabet <=3 is settled. Distinct poles are chosen by a projective-line/covector perfect matching; coordinate alphabet injections are then chosen in trace-kernel subspaces to compress the moment palette while maintaining covering radius one. A characteristic-two vector-space larger code and rational-evaluation extension give unequal maximal sizes. Two remaining binary–ternary cases use explicit exact color certificates.

- [Vector-subspace field refinement and all alphabet sizes <=4](im-results/vector-subspace-refinement-agent30.md): systematic parity symbols need only a prime-field vector subspace (not a subfield), so a smaller ambient field may suffice. Mixed syndrome codes can avoid compression when the full moment fits, or reserve kernel poles for the few large alphabets. These refinements give an analytic proof for every maximum-alphabet-four last failed prefix and arbitrary good tails. Independent exact coloring certificates also cover all 13 residual cases under the earlier criterion.

- [All maximum-alphabet-five prefixes and symbolic first-moment certificates](im-results/quinary-good-tail-agent30.md): grouped systematic evaluation, refined syndrome comparison using additive subspace covers, and new quotient/first-moment tags reduce arbitrary good-tail obstruction for a_m<=5 to 35 symbolic pole certificates. The [exact verifier](sims/quinary-good-tail-certificates-agent30.py) checks 1,718 nonzero small-support congruences, palette inequalities, and completeness of the finite multiplicity reduction. Candidate theorem; no full conjecture or verified count increment.

- [All maximum-alphabet-six prefixes with arbitrary good tails](im-results/senary-good-tail-agent30.md): finite reduction b+d+f<=14, c+f<=12, e<=30 for multiplicities of sizes 2 through 6; 227 residual symbolic pole certificates cover every remaining case. Deterministic [exact replay](sims/senary-good-tail-agent30.py) checks 12,154 nonvanishing congruences and all palette bounds. Thus every last violation with a_m<=6 is excluded for every good-tail length. Candidate pending independent review.

**Verification:** independent mathematical reviews and comprehensive novelty assessment pending. Partial resolution only, no verified original-solution count increment. Next target: genuinely mixed prefixes with a_m>=7 and later violations, including cases where full-size codes cannot exist.
