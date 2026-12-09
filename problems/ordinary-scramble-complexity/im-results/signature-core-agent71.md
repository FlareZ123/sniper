# Recurring-signature core: exact 2-SAT with bounded global deletion-domain backdoor

Agent71, 4 December 2026; Director issue #154. Candidate analytic partial theorem toward Connor et al., [arXiv:2311.17342v3](https://arxiv.org/html/2311.17342v3), Question 6.4. Independent review and external priority pending. Unrestricted k-only FPT is still open; this does not promote an original solution.

## 1. Statement

Use the positive-capacity connected multigraph setting, h>=r>=1, upward-closed MSO2 egg eligibility E, and sound, consistently prescribed MSO2 forced-negative cheap shores F of [Agent26](binary-cut-domain-agent26.md). Include the empty/full cut. Write K(C) for eligibility and meeting every forced-positive shore. For a live component C of G-H, |H|<h, let its signature be

    Gamma(C) = { unforced oriented cheap shores S : C subset S }.

A component meets all positive shores exactly when every literal in its signature is positive (live components already meet all forced-positive shores). Signatures are compared as sets of literals, not as vertex sets. D(H) is the family of distinct inclusion-minimal signatures of live components in G-H. It is an antichain, possibly empty. The exact feasibility condition for a complementary orientation is that for every H, some member of D(H) is wholly positive.

Define the **recurring-signature core number** kap to be the minimum cardinality of a set B of signature TYPES such that

    |D(H) - B| <= 2    for every H with |H| < h.

A type may be represented by any live inclusion-minimal component having that signature in some deletion. The core is global; the same type can occur in arbitrarily many deletion domains. B need not be the same as a set of cut variables, vertices, or deletion sets.

**Theorem.** With N the number of cheap unordered nontrivial cuts and t the underlying simple treewidth, directional P(h,r) is decidable in

    f(h+r+t+kap+|E|+|F|) (n+N+input length)^O(1),

with automatic recognition of a minimum core and an absolute polynomial exponent. There are at most 3^kap leaves in the core search at its first successful budget and 2^kap ordinary 2-SAT branches after it. No enumeration of n^(h-1) deletions is needed. Ordinary P(h,r) removes t using the known tw>=h immediate YES gate. Thus this is a uniform FPT algorithm in h+r+kap at each FIXED ratio bound (r-1)/lambda <= alpha, by the usual polynomial near-mincut catalogue bound. It makes no FPT claim in variable alpha or on arbitrary unbounded-cut-catalogue inputs.

If e distinct domains have size at least three and all domains have size <=b, kap <= e(b-2), by taking all but two signatures of every exceptional domain. Thus the theorem subsumes the previous parameter bound. The converse fails even on YES instances at h=r=3, global mincut 2, treewidth 2, and no r-edge class of size h (Section 4): e is unbounded with b=4 and kap=2. This is a comparison for the same first-stage unary filtering, not a claim that the example is hard for prior algorithms or survives all further forcing.

## 2. Exact core branching (no graph assumption)

Let a valid core B be supplied. For each subset J of B do the following:

* Impose as units every literal of every signature in J, in addition to the forced orientations. Call these the enabled core types.
* A deletion domain containing an enabled type is already satisfied. For every other deletion domain discard ALL types of B, leaving the residual family D'(H)=D(H)-B. It has at most two signatures.
* Decide feasibility of all residual domains by 2-SAT.

In the last step one may explicitly distribute a disjunction of at most two conjunctions: for residual signatures A,C impose (a OR c) for all a in A,c in C; a singleton signature imposes its literals as units; an empty domain rejects, and an empty signature makes its domain automatically satisfied. For the output-sensitive algorithm, use instead the following MSO-tested pair clauses on the original catalogue (including full/empty). For each pair of cheap oriented shores S,T, add NOT S OR NOT T if some unhandled deletion H has no live inclusion-minimal component of signature outside B meeting both S and T. Repetition of S=T is permitted.

To prove this equivalent to the residual requirements, any satisfying component meets every positive shore, so a failed pair is impossible. Conversely, if an unhandled domain is unsatisfied, select one negative literal from each remaining signature, take their positive complements, and repeat the complement if only one signature remains. Every representative of that signature misses its corresponding positive complement. Hence no residual minimal component meets the resulting pair; the corresponding clause is violated. If no signature remains, (V,V) gives a violated clause. This proof includes forced orientations and does not assume any pairwise compatibility among components.

Soundness of the entire branching algorithm is immediate: covered domains have an explicitly enabled positive signature and all other domains are certified by 2-SAT. For completeness take a genuine orientation and let J consist of exactly those core types whose literals are all positive in that orientation. Each domain not covered by J must have a positive noncore signature; otherwise no member of D(H) would be positive. The orientation satisfies the branch. Crucially, a branch does NOT need a constraint saying that every disabled type is false: simply dropping it from unhandled domains is sound and avoids generating a high-arity clause for its negation. This is what permits an exact 2^kap branching bound independent of e.

## 3. Uniform recognition and symbolic pair tests

Cap positive multiplicity on any unordered vertex pair at r; cheap cuts and adjacency are unchanged. Use the incidence representation of width <=max(t,2). Given two component-set variables C,D, signature containment is the fixed-size MSO2 predicate

    for every unforced cheap S, C subset S implies D subset S.

It also compares components from different deletions. Its symmetric version tests equality. Minimality of a live component for H is the absence of a live component of G-H having a strictly smaller signature. Connectivity, component maximality, |H|<h, cheapness, and K are MSO2, with formula size bounded by h+r+|E|+|F|. Core representatives may be supplied by separate unary vertex labels; their addition does not change incidence treewidth.

Given a current list B of representatives, ask by MSO whether there exists H with three pairwise inequivalent minimal live components whose signatures all differ from every representative in B. If none exists, B is a valid core. Otherwise extract H and the three component sets by standard MSO self-reduction (fix membership one vertex at a time), and branch into three recursive calls adding one respective signature representative. Every extension of B to a valid core must include at least one of these three types. Induction proves exact recognition at any proposed remaining budget, with branching depth at most that budget. Search budgets 0,1,... until success; a core exists because the graph has finitely many component signatures. At the first successful budget, kap, all formula lengths and number of model checking calls are FPT in h+r+t+kap+|E|+|F| times a polynomial. No enumeration of all types or domains is required. Core extraction is not an n^kap search.

For a fixed branch J, whether an H is handled is the MSO test that some minimal live component is signature-equivalent to an enabled representative. Hence the pair prohibition in Section 2 is also a fixed-size MSO sentence when S,T and core representatives are supplied as unary labels. List the cheap cuts by the output-sensitive contracted-terminal mincut prefix search of Agent26, using O(n(N+1)) mincut tests. For each of O((N+1)^2) oriented pairs run the MSO predicate; include the enabled signature literals as units by catalogue containment tests. Solve the resulting 2-SAT by SCC. This proves the claimed total time. The ordinary treewidth gate is valid since tw(G)<=sn(G) and h>=r; directional variants must retain t. The fixed-ratio consequence uses the standard Karger bound N<=n^O(alpha) for fixed alpha; no deletion enumeration occurs in this algorithm. The executable below is a small explicit oracle for the combinatorial branching proof, not an implementation of Courcelle model checking.

## 4. Strict parameter separation on an infinite YES family

Fix odd n=2m+1>=5. Take a cyclic ring of n heavy bags B_i={a_i,b_i}, an internal edge of multiplicity 3 per bag, and unit links b_i--a_(i+1) (indices modulo n). At x=a_0 attach two otherwise disjoint unit 4-cycles, each with three new vertices, whose new vertex sets are P,Q. Use h=r=3, ordinary eligibility and initial F consisting exactly of all cheap shores of cardinality <3. The graph has global mincut 2: it is bridgeless and either petal has boundary two. No cheap cut splits a heavy bag; each individual bag except B_0 has a cheap isolating cut, and B_0 together with both petals does too. Petal vertices are individually separated at cost two. Thus no 3-edge class has three vertices. The underlying simple graph is a wedge of cycles, treewidth two.

**YES.** After deleting at most two vertices, the ring has at most two nonempty components: each deleted port destroys its one incident interbag link and possibly an internal bag connection; a surviving bag remains connected. If a whole bag is removed, only its two incident links are gone and the other n-1 bags form one connected path. Otherwise all n bags survive, partitioned into at most two components. Consequently some component meets more than half of the bags (also n-1>n/2 in the whole-bag case). Take as eggs all nonempty connected ring vertex sets meeting more than n/2 bags. They avoid every deletion of fewer than three vertices by the preceding argument. Two such bag supports intersect, and a cheap cut cannot split that bag, so no cheap cut separates two eggs. Attaching the petals cannot invalidate this witness.

**Core upper bound.** For any H of size <=2, each component intersecting the ring belongs to one of at most two ring components (the petals connect only to x). A component disjoint from the ring is contained in P or Q. If it is a proper subset, its connected interval has <=2 vertices and its own cut costs two, so it is not live. Hence every live component off the ring is exactly P or Q. Choose B={Gamma(P),Gamma(Q)}; both are actual minimal types as shown next. After minimization there remain at most two noncore types in every domain. In particular b<=4.

**Unbounded e and core lower bound.** For each j=2,...,n-2 delete H_j={a_0,a_j}. The four components are P,Q and the two ring components C_j,D_j with bag supports B_0,...,B_(j-1) and B_j,...,B_(n-1), respectively. Each has at least three surviving vertices (the ring sizes are 2j-1 and 2(n-j)-1), so all are live. Every two are separated by an unforced cheap cut: petal isolating cuts separate the petal components from every other one; for the two ring components use

    A_j = P union Q union B_0 union ... union B_(j-1),

whose boundary consists of two unit ring links. Both shores have >=3 vertices. Their complementary literals distinguish the two component signatures in both directions. Thus the four signatures are pairwise incomparable, all four belong to D(H_j), and any valid core has size at least two.

For j<j', A_j contains C_j but not C_(j'), and it contains no D_(j') since every such suffix meets B_(n-1). The petal-isolating cuts distinguish Gamma(C_j) from both fixed petal signatures. Therefore D(H_j) differs from D(H_(j')): Gamma(C_j) cannot be any of the four signatures in the latter. There are at least n-3 distinct exceptional domains, each of size four, yet kap=2 exactly. This is a strict unbounded separation at constant h,r,t and fixed near-mincut ratio, even on YES instances without the large-class gate. It is not a new ring existence theorem, nor a counterexample to complete binary forcing.

## 5. Reproduction and scope

Run node sims/signature_core_agent71.js from the problem directory (no dependencies). It enumerates all cheap shores and all small deletions in the small graph tests, then compares exhaustive orientations to exact core-branch 2-SAT. The planted family enumerates cheap shores independently via deleting up to two edge occurrences and taking unions of components; it checks all deletion domains, the explicit two-type core, no one-type core, unbounded distinct-domain counts, and the actual ring witness after every deletion. The symbolic MSO algorithm above does not enumerate deletions. The finite tests are diagnostics, not proof of the theorem.

Recorded output: 800 exact graph comparisons (601 YES, none skipped; all had kap=0), 300 abstract signature-domain comparisons (50 YES, all had positive core; maximum kap=6). Planted odd n=5,7,9,13,17,21 respectively yielded e=5,7,9,13,17,21, all b=4 and kap=2; all 3176 deletion checks passed and the core solver accepted the first three planted sizes. The exact sum is 137+211+301+529+821+1177=3176.

The new theorem replaces per-domain branching with a recurring-signature backdoor, but does not show bounded kap for arbitrary graphs or remove the output-sensitive catalogue dependence. The main open obligation remains a structural bound/solver for exceptional domains of arbitrary cheap cut systems. In particular Agent26's robust K4 full-binary counterexample is not bypassed by claiming that all orientations become binary. No external novelty or original-solution count increment is claimed.
