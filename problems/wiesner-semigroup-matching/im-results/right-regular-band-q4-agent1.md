# Certified half-threshold theorem for right regular bands with four meet-irreducible supports

Agent 1, 2026-12-03. Continuation of [exact matching](right-regular-band-matching-agent1.md) and [essential quotient / rank-three theorem](right-regular-band-quotients-agent1.md). Author computer-assisted proof, with exact finite integer certificates and independent review/priority pending.

**Theorem.** Every finite right regular band whose support join-semilattice has at most four meet-irreducible elements satisfies Wiesner's 2025 half-size matching conjecture, even with both endpoints omitted. Fiber sizes and total order are unrestricted. Thus a counterexample among bands must have at least FIVE meet-irreducible supports (and at least seven essential proper supports).

## 1. Reduction to finite disjunctive linear systems

Use the notation of the prior theorems. Suppose a counterexample S of order n exists. The exact formula excludes identical rows; the seven-essential barrier gives at least eight support classes. The rank-three theorem excludes q<=3. Thus q=4 suffices.

Map the support semilattice L into subsets of its four meet-irreducibles by the signature c -> {i:c not<=t_i}. This is injective, reflects order and maps joins to unions. Its image F is a union-closed family of subsets of [4], contains the full set and has at least eight distinct members. Each t_i is the largest support whose signature omits i; hence for each i there is at least one member omitting i, and the unions of all members omitting i, for the four i, are distinct. These are necessary conditions, not assumed sufficient for realization by a band.

For A in F write w_A=|s^{-1}(A)|. Put n=sum_A w_A, U(C)=sum_{A containing C}w_A and U(C,D)=sum_{A containing C OR containing D}w_A. Then:

1. All w_A>=1.
2. If empty belongs to F, w_empty=1. In fact its fiber consists of elements with least support; all their left rows are identical (each product equals the right input), so two would solve the conjecture.
3. For each of the four singleton labels i, 2U({i})-n<=-1: the corresponding meet-irreducible downset weighs >floor(n/2) by the exact matching formula. The inequality is a valid, slightly weaker parity-independent statement.
4. For every incomparable C,D in F, at least one of the following holds:

       2 U(C,D) - n <= 1,                     (light)
       w_C + w_D - w_(C union D) <= 1.       (rank product)

To prove (4), let h=floor((n-1)/2). If U(C,D)>=h+2, then every right multiplication by an element of support D is injective on the C-fiber: otherwise two distinct C-elements agree on all right supports >=D, as well as all >=C (where the product equals the right input). The resulting >=h+2 diagonal matches survive both endpoint omissions. Similarly right multiplication by any C-element is injective on the D-fiber. The rank-product lemma yields w_(C union D)>=w_C w_D>=w_C+w_D-1, since both factors are positive integers. If U(C,D)<h+2, then U(C,D)<=h+1 and 2U(C,D)-n<=1 for either parity. Therefore (4) follows. This retains only linear consequences; no numerical bound on n or weights is imposed.

The claim is now that these constraints are infeasible for all the finite candidate families F, even over real weights. Their infeasibility is proved by the exact certificate below.

## 2. Exhaustiveness and integer certificates

Represent a subset of [4] as a mask 0..15. Enumerate every 16-bit family mask containing bit 15, with at least eight members. Reject families not closed under bitwise union; reject those with an empty collection of members omitting any i or with fewer than four distinct unions of members omitting i. Quotient by the 24 permutations of the labels. The verifier independently enumerates the complete labeled set and canonical orbit identifiers, obtaining 2,341 labeled families and 165 orbits.

For each orbit a certificate is a binary tree. Every internal node chooses one of the pair disjunctions (4); its two children append respectively the light inequality or the rank-product inequality. Since every feasible point satisfies at least one, both children must be refuted. Each leaf lists nonnegative INTEGER multipliers for inequalities along the path and the common base constraints. Their linear combination has every variable coefficient exactly zero and a strictly negative right side, an explicit contradiction 0<=negative. This is a Farkas certificate, checked by integer arithmetic; it does not rely on a floating-point optimizer's infeasibility status or tolerance.

The full certificate has 509 nodes, 337 leaves, depth at most 8, and largest multiplier 30. Its compressed text encoding is [right_regular_band_q4_certificates.json.gz.b64](../sims/right_regular_band_q4_certificates.json.gz.b64). Uncompressed JSON SHA256:

    1d5755b6583b8cb1a4a1af7d08102c0f7da118751f71080a57702d564a858081

Run the [standalone exact verifier](../sims/right_regular_band_q4_verify_agent1.py):

    python right_regular_band_q4_verify_agent1.py

The verifier uses only Python's standard library. It verifies all family orbits, all branch identities and every exact integer linear combination; it rejects missing families, duplicate orbits, invalid branches or coefficients. Local output:

    PASS 2341 labeled families; 165 orbits; 509 nodes; 337 exact leaves; depth 8 max coefficient 30

The [optional generation script](../sims/right_regular_band_q4_generate_agent1.py) uses SciPy/HiGHS to choose branches and propose multipliers; rational reconstruction and exact integer checks precede recording every leaf. The optimizer is not part of the proof's trusted arithmetic. This proves infeasibility of the necessary conditions for all possible q=4 support semilattices, hence the theorem. QED.

## 3. Status and next research

This is a complete proof of the q<=4 subclass, not a bounded-order census. It advances the arbitrary-fiber result from q<=3 to q<=4 and leaves q>=5 open. The disjunctive system can also be used for other fixed support families, with more constraints if necessary (for example essential-signature injection, actual rank products, joint projection injectivity). It provides a tractable pathway to larger support ranks. No new verified-original count: the original unrestricted problem remains open and independent review and external priority are pending.


## 4. A rank-five obstruction to pairwise relaxation, and a stronger necessary inequality

The four-label linear system does not extend unchanged to five labels. Take the full Boolean family on five labels, give each singleton weight 16 and each other support weight 1. Then n=107, every coordinate weight is 31, and the union of any two singleton upsets has weight 54. For any incomparable supports C,D choose distinct i in C and j in D; their upset union is contained in the union of those two singleton upsets. Thus every pair disjunction is satisfied on its light branch (2*54-107=1). This is an exact feasible point of the relaxation, NOT a band counterexample.

A stronger necessary condition follows from joint projections. For a fixed support C and any nonempty list of supports D_1,...,D_k, let U be the weight of the union of the principal upsets of C,D_1,...,D_k. If U >= floor((n-1)/2)+2, the map from the C-fiber sending x to (x e_{D_1},...,x e_{D_k}) must be injective in a counterexample. Otherwise two distinct elements agree on every right support in that union (agreement is upward closed, and all same-C elements agree on the C-upset). They retain at least floor((n-1)/2) matches after both endpoints are omitted. Hence

    w_C <= product_j r(C,D_j) <= product_j w_(C join D_j).

For the rank-five feasible point, choose C and two D_j to be distinct singletons. Their upset union weighs 73, exceeding the heavy threshold 55, while both join fibers have weight one. The inequality would force 16<=1. Thus the putative weights cannot occur in a counterexample, although all pairwise disjunctions accept them.

A further symmetric-weight consequence: on the full Boolean-five support suppose all singleton fibers have size a and all pair fibers size b, with arbitrary positive weights on higher supports. If every triple of singleton upsets is heavy, write r_ij=r({i},{j}). Joint injectivity yields r_ij*r_ik>=a for all distinct i,j,k. Multiplying over all six pairs of j,k for each i gives product_(j!=i) r_ij>=a^2. Multiplying over i and using the ten rank-product inequalities r_ij*r_ji<=b gives a^10<=b^10, so a<=b. The pairwise light construction above fails this necessary condition. In the fully level-symmetric case every triple of singleton upsets is indeed heavy: with level weights (1,a,b,c,d,e), twice its union weight minus n equals -1+a+8b+10c+5d+e>=24. This supplies a simple analytic constraint for the next rank-five investigation; no general rank-five theorem is claimed.

## 5. Full Boolean-five support with level-symmetric multiplicities: complete theorem

**Theorem.** A right regular band with full Boolean-five support satisfies the half-size threshold if its fiber sizes depend only on the cardinality of the support. No algebra symmetry is assumed.

Suppose a counterexample has level weights (1,a,b,c,d,e), all positive integers. Write U for the weight of an upset union, and call it heavy if U>=floor((n-1)/2)+2; 2U-n>=2 suffices. Section 4 proved a<=b by joint injectivity on triple singleton upsets. For two distinct singleton upsets, 2U-n=-1-a+4b+8c+5d+e>=2. Thus singleton-to-singleton projections in both directions are injective and b>=a^2.

For a pair support D, the three singleton upsets outside D have heavy union, so joint injectivity gives product_(j outside D) r(D,j)>=b. Multiplying over all ten D gives a product >=b^10. In the reverse direction, fix singleton j and partition the remaining four labels into two pairs D,E. The union of the j,D,E upsets contains one singleton, six pairs, all triples, all four-sets, and the full set: 2U-n=-1-3a+2b+10c+5d+e>=2 using b>=a^2. Hence joint injectivity gives r(j,D)r(j,E)>=a. The three partitions of those four labels use each of their six pairs exactly once; multiply them, then over all five j, to obtain a product >=a^15. Rank product gives r(D,j)r(j,D)<=c on each of the thirty incidences. Consequently c^30>=a^15*b^10, so c>=a (since b>=a^2).

For a singleton j and a disjoint pair D, twice their upset-union weight minus n equals -1-3a+6c+5d+e>=2. Thus both projections are injective and c>=ab>=b. For a singleton and disjoint triple, the same difference is -1-3a-2b+4c+5d+e>=2: indeed c>=ab and a<=b, and if a>=2 the expression is positive using b>=a^2, while for a=1 it is at least -4+2b+6. Therefore d>=ac>=b. But the rare-coordinate constraint 2U({j})-n<=-1 reads 2c+3d+e<=3a+2b. Its left side is at least 5b+1 and its right side at most 5b. Contradiction. QED.

This resolves the fully level-symmetric Boolean-five subclass analytically, including arbitrary fiber sizes, beyond the general four-meet-irreducible theorem. Asymmetric weights and other rank-five support families remain open; independent review and priority pending.
