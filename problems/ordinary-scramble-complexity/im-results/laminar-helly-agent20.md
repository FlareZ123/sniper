# Canonical laminar conditioning of Helly-signature cores

Agent20, 4 December 2026; Director issue [#154](https://github.com/FlareZ123/sniper/issues/154). Companion to [Helly-signature cores](helly-signature-core-agent20.md). Candidate analytic partial theorem; independent review and external priority pending. Unrestricted ordinary k-only FPT remains open.

## 1. Statement

Use the connected positive-capacity graph setting, h>=r>=1, upward-closed MSO2 eligibility E, and prescribed sound MSO2 forced-negative cheap shores F from the preceding Helly-core manuscript. A cheap split has capacity <r. Two unoriented splits are compatible (laminar as splits) if one of the four intersections of their shores is empty. The shores themselves need not be nested when chosen without a common root.

Let L be any complement-closed family of cheap shores whose splits are pairwise compatible, defined by a supplied MSO2 formula. In particular there is a canonical such family requiring no supplied structure:

    L_can(S) iff S is cheap and for every cheap T
       at least one of S intersect T, S intersect (V-T),
       (V-S) intersect T, (V-S) intersect (V-T) is empty.

It comprises exactly the cheap splits compatible with every cheap split, including trivial ones. Its predicate has size depending only on r.

For a triple of vertices a,b,c (repetitions permitted), define P_abc as the L shores containing at least two of these three markers, counting multiplicity. Extend F by the complementary L shores, and also by every cheap shore disjoint from any member of P_abc:

    F_abc = F union { V-S : S in P_abc }
                union { S cheap : exists T in P_abc with S intersect T empty }.

Discard a branch when F_abc contains both sides of any cheap split. For each remaining branch compute its residual Helly-signature core parameter eta(F_abc) with the EXACT definitions of the preceding manuscript, recomputing liveness, unforced literals, distinct signatures and minimality for the conditional filter. Put eta_L = maximum eta(F_abc) over consistent triples (zero if there are none).

**Theorem.** Directional P(h,r) is decidable in

    f(h+r+t+eta_L+|E|+|F|+|L|) (n+N+input length)^O(1),

where N counts unordered nontrivial cheap cuts and t is the underlying simple treewidth. Recognition of each branch core is automatic, using at most 3^eta(F_abc) search leaves and 2^eta(F_abc) 2-SAT branches after recognition. There are at most n^3 marker triples; no enumeration of the n^(h-1) deletions is used. Ordinary P(h,r) removes t by the known tw>=h immediate YES gate. At each fixed cheap-cut/mincut ratio bound this is uniform FPT in h+r+eta_L (and the displayed formula sizes in the generalized version). With L_can there is no extra supplied parameter or formula.

This is a new conditional parameter, not a claim that arbitrary conditioning always decreases the previous global eta. One may run either algorithm or dovetail both, obtaining the better of their parameter-dependent bounds. The improvement is strict on an infinite family of ordinary YES instances with h=r=5, mincut=3, treewidth 3, no edge-inseparable class of size h: global eta>=m but canonical eta_L<=27 for m modules. See Section 3.

## 2. Three-marker representation and exact conditional solver

In any genuine witness orientation the positive side of a cheap split contains a whole egg, and every egg meets that side. Consequently all positive shores are pairwise intersecting: an egg contained in S must meet T.

**Lemma (three-marker decider).** If a finite collection of compatible splits of a nonempty ground set is oriented so that all chosen shores are pairwise intersecting, then some multiset of three ground elements belongs with majority to every chosen shore.

Proof. Take the inclusion-minimal chosen shores. Each chosen shore contains some such minimal shore. If there are one or two, their common intersection is nonempty; repeat one point there three times. If there are no chosen shores any point suffices. Otherwise take three distinct minimal shores. They are incomparable, and pairwise intersect. For any two different minimal shores A,B, three of the four split intersections are nonempty: A intersect B by hypothesis, A-B and B-A by incomparability. Compatibility therefore forces (V-A) intersect (V-B) empty. Their complements are pairwise disjoint and nonempty. Choose one point from each of the complements of the three selected minimal shores. Any selected minimal shore contains the two other points, and any unselected minimal shore contains all three. Every chosen shore therefore contains at least two markers. QED.

In particular the lemma applies to any genuine witness's restriction to L. The majority prescription is complementary, since three is odd. Conversely the marker lemma does NOT assert that every majority prescription is a witness; it only supplies a complete list of branches. In a branch containing a true orientation, all prescribed L negatives are sound relative to that orientation. The additional disjoint-shore rule is also sound: no two positive shores can be disjoint, so any cheap shore disjoint from a prescribed positive must be negative. Thus there is at least one consistent branch preserving every genuine witness.

In each branch F_abc is now a sound *conditional prescription*: solve only orientations extending it. The orientation equivalence, live signature definitions, Helly triple obstruction, type-core recognition, and 2-SAT soundness/completeness in the preceding manuscript use only that all allowed orientations extend the prescription. They do not require the prescription to hold for witnesses in other branches. Hence they apply unchanged, even if a consistent branch has no witness. Accept iff some branch accepts. Soundness gives an actual orientation extending the original F; completeness follows from the marker lemma and the branch that preserves the actual witness.

The marker labels are just three singleton unary predicates; adding them does not increase incidence treewidth. The formula for P_abc is a three-pair disjunction of membership tests. The disjoint closure is one additional monadic quantifier over T, and cheapness and L_can are MSO2. The consistency test is a single sentence forbidding a shore and its complement in F_abc. The preceding symbolic core search and pair prohibitions therefore have formula length bounded by h+r+eta_L+|E|+|F|+|L|. Enumerating all triples costs n^3 times an absolute polynomial, and the same cut catalogue can be reused for all branches. Courcelle's algorithm and fixed-ratio cut counting give the time bound. No claim is made for a variable cut ratio or for an unbounded number of separately conditioned laminar layers: the latter would multiply the marker enumeration exponent.

## 3. Strict separation on a chain of robust four-bag modules

Let m>=2. Module i consists of four bags B_(i,j), j=0,1,2,3. Each bag has one center c_(i,j) and three distinct ports, with each center-port edge of multiplicity 5. For each unordered pair of bags in a module, join their corresponding ports by one unit edge, using each port exactly once. Consecutive modules are joined by a multiplicity-four seam between their centers c_(i,0) and c_(i+1,0). There are 16m vertices. Set h=r=5 and take initial F to be all cheap shores of cardinality <5.

No cheap cut can split a bag. A nonuniform module has cost at least 3, since its quotient is K4; a crossed seam costs 4. Thus a nontrivial cheap cut is exactly one of:

* a single seam split of the module chain, with every module uniform;
* a cut splitting exactly one module, with the entire rest of the chain on the side containing its bag 0.

The converse is immediate: the local cost is 3 for singleton/triple or 4 for pair/pair. This gives mincut 3. Underlying simple graph is a subdivision of K4 in each module with a bridge between consecutive centers, so its treewidth is 3. Each heavy bag is an r-edge-inseparable class of size 4: a cheap singleton/triple split separates any different bags within a module, and a seam separates different modules. No large-class gate applies. The initial forced-negative shores are the empty shore and the three nonzero singleton bags per module; bag 0's singleton side includes the rest of the chain, so it is not small when m>=2.

**YES.** A single module has an explicit order-five witness. Take all connected sets whose bag support contains 0 and at least one other index, or contains all three nonzero indices. Each meets every triple shore and every pair shore containing 0; these are a complementary choice of positives among local cheap cuts (full positive, singleton negative, the three pair/pair choices toward 0). Thus no two witness eggs can be cheaply separated.

For every H of at most four vertices, if any of the three unit links incident with bag 0 survives then its two-port set is a surviving egg. Otherwise H deletes at least one endpoint of each of these three vertex-disjoint links. These deletions do not affect centers or the endpoints of the three links among nonzero bags. At most one other vertex is deleted. If no nonzero center is deleted, at least two triangle links survive and connect all three nonzero centers. If one nonzero center is deleted, the other two centers remain connected by their link, and an intact link from one of them to a surviving port of the deleted-center bag gives a component meeting all three nonzero bags. Therefore an egg survives every H of size <5. The module witness persists in the full chain (subgraph monotonicity, or restrict any cheap separating cut to that module).

**Global eta>=m.** For each module i, delete its four centers H_i. Inside that module there are exactly six components, each an intact pair of ports of one unit link. The remaining graph consists of the left and/or right intact chain segment, each a component if nonempty, since both seams meet the deleted center c_(i,0). Every local pair component is live against F: it spans two bags and so is not contained in any small forced-negative shore. Exterior components are also live.

For local pair j with indices {0,j}, j=1,2,3, denote by p_ij the pair/pair shore containing bags 0,j and all exterior modules. It is an unforced cheap literal. Denote by y_i the local nonzero-triple shore. Let A_i be the common set of all required unforced literals from cuts outside module i (all seam cuts and all other-module internal cuts). Every local pair component has precisely A_i as its outside signature: the outside cuts are uniform on the module. Within module i, the signature of pair {0,j} is exactly

    s_ij = A_i union {p_ij};

the signature of its complementary pair in the nonzero bags is exactly

    t_ij = A_i union {complement(p_ij), y_i}.

This follows from the local cheap-cut catalogue: the other two pair splits cut the support, the singleton nonzero cuts are already forced, and the nonzero triple contains exactly the pairs avoiding 0. In particular these six signatures are distinct and inclusion-incomparable. Any exterior component has at least one seam literal opposite to the one in A_i, so it cannot dominate a local signature or have signature contained in A_i. Hence all six local signatures belong to D(H_i).

The three types s_i1,s_i2,s_i3 give a Helly obstruction. For an arbitrary domain of signatures, the triple obstruction from the preceding manuscript is equivalently

    no residual signature u is contained in
       (s_i1 intersect s_i2) union (s_i1 intersect s_i3)
                               union (s_i2 intersect s_i3).

To see this equivalence, a selectable shore S meets at least two witness types precisely when its complementary unforced literal is absent from at least two of the three signatures, except for forced positives which meet every type and never obstruct. The all-witness hit-set intersection is empty exactly if every residual type has some required literal that appears in at most one witness signature. Here the displayed majority set is A_i, and no domain type is contained in A_i, as just shown. Thus a core must remove at least one of these three types. For different modules these witness triples are disjoint as sets of global signature types, because a seam between them gives opposite required literals. By persistence of triple obstructions, eta>=m.

**Canonical eta_L<=27.** All seam splits and all singleton/triple splits inside a module are compatible with every cheap split: distinct modules' inner shores are disjoint and contained entirely on one side of any seam; within a module a singleton split is compatible with every pair split. Consequently they belong to L_can. The three pair/pair splits in one module cross each other (all four cells contain bags), so none is in L_can.

For any marker triple the majority directions on seam splits point toward the unique median module of the three markers (counting repetitions), say i. For every other module j, its nonzero-side internal shores lie wholly in that module, disjoint from a majority-positive seam shore toward i. Thus these inner shores are all forced negative by the disjoint-closure rule, and their complements forced positive. All singleton/triple splits were conditioned as members of L_can. Only the three pair variables of module i can remain unforced. There are at most 3^3=27 distinct residual signatures (per variable: one side, other side, or neither). Choosing all realized minimal types gives a Helly core of size at most 27, uniformly over every consistent branch. Therefore eta_L<=27 independent of m.

This separation uses the same initial small-shore filter in both parameters, and does not claim that the global eta remains large after arbitrary other sound preprocessing. The chain itself is not a new hard instance; its block structure is easy. The new result is a canonical, MSO-recognizable conditioning mechanism that can exploit compatible cut layers even when global type-core size is unbounded, without requiring an explicitly supplied block decomposition.

## 4. Reproduction

Run node sims/laminar_helly_agent20.js from the problem directory. The checker directly enumerates pairwise-intersecting orientations of compatible split families, testing the marker representation. It verifies all 2,517 deletions of size <5 in the 16-vertex module against the explicit witness. For m=2,3,4 it independently enumerates every bag subset to recover the cheap catalogue. At m=2,3,4,8,16 it verifies all the disjoint bad triples and every multiset of three bag markers; it computes the canonical family by direct compatibility tests, takes the exact disjoint closure, and checks at most three unforced pairs in every consistent branch.

Recorded output: 464 compatible split families, 3,902 pairwise-intersecting orientations, 1,325 with empty total intersection (so a single common-point decider is unavailable); 2,517 module deletions PASS. Marker triples respectively 120,364,816,5984,45760 (total 53,044), consistent branches 72,256,624,5216,42688 (total 48,856); maximum unforced pairs 3 for each. All planted witness triples distinct across modules. Finite tests are diagnostics for the analytic proofs.

The unrestricted Q6.4 and general cut-count dependence remain open. Next target is to replace Helly by a genuinely relative bijunctive domain test, since a syntactic non-Helly family of component signatures can nonetheless be logically equivalent to a 2-CNF relation (e.g. complementary terms may cover a subcube). No novelty or verified original count increment is claimed.
