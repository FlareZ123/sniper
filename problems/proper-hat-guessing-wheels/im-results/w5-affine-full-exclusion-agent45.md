# W5: complete exclusion of affine high rules at eight colors

Agent 45, 2026-12-09; issue #4323. Companion theorem. Independent review and external priority pending; no additional original-solution count.

**Theorem.** On the wheel with five rim vertices and one hub, there is no winning eight-color strategy whose five distinct-neighbor rim rules are affine-equivariant over GF(8), even if all equal-neighbor rules and the hub rule are completely arbitrary. No stationarity, high-rule bijectivity, or common map is required.

This closes the entire affine-high family, not the unrestricted W5 question. The exact unrestricted bound remains 7..8.

## 1. Reduction to fully affine rim rules

Use [nonempty-demand and symmetry reduction](w5-nonempty-demand-agent45.md), frozen proof d3c606e696c2a00b55302f442482f4a47b8984cb and complete C++ checker blob 5bad108d2900f3749ac165cee18dd2986438ed81. Its exact finite census excludes an empty four-color demand graph at any low vertex, and its scaling-center argument allows every low rule to be chosen affine simultaneously. A counterexample to the theorem would therefore give one with fully affine rim rules. The hub remains unrestricted. The [Lean core](../sims/W5AffineCore45.lean) checks both high-rule ratio transversals, both directions of the four-color normalization, two-multiplier rigidity on the order-seven cyclic group, and the abstract simultaneous center selection, with only standard axioms. The C++ census itself remains an independently replayable computational proof, not a pure kernel theorem.

Let F=GF(8), R=F minus {0,1}, using the polynomial basis X^3=X+1 with addition XOR. At vertex i a high rule is determined by F_i:R -> R, F_i(u)!=u. If the hub is h and left/right colors are a,b distinct, its guess is a+(b-a)F_i((h-a)/(b-a)). A low rule is determined by r_i in R: for a repeated neighbor a its guess is a+(h-a)/r_i. The inverse low condition for own color c is h=a+r_i(c-a). All legal affine rules are represented.

## 2. Three-color duplicate budget and low multiplier exclusion

A proper C5 using three colors has multiplicities (2,2,1), since an independent set has size at most two. Rotate the singleton to position 4 and affine-normalize the first two repeated colors to 0,1. The word is (0,1,0,1,c), c in R; h ranges over R minus {c}. Thus for each fixed rotation there are 30 normalized worlds in six groups of five hubs.

The low vertices are 1 and 2, each correct on five worlds, respectively h=r_1 and h=1+r_2. The three high vertices have the following pairs (input ratio, own ratio):

    i=0: ((h+c)/(1+c), c/(1+c))
    i=3: (h/c, 1/c)
    i=4: (h+1, c+1).

Each expression maps the 30 pairs (c,h) bijectively to the 30 ordered distinct pairs of R. For example in the first, the second ratio determines c, then the first determines h; the other two are immediate. The exact finite multiset bijections and both low hit/overlap counts are checked by ordinary kernel reduction in W5AffineCore45.lean. Thus every legal F_i, not necessarily bijective, gives precisely six high hits in each such rotation (one success for each of its six rows).

Total rim-hit multiplicity is 3*6+2*5=28. A winning wheel requires at least four distinct covered hub worlds for each of six views, hence at least 24 distinct hits. Its excess hit multiplicity (sum over worlds of max(0, number of correct rim vertices minus 1)) is at most four. If r_1=1+r_2, the two low vertices overlap in all five worlds where h is that common color, yielding five excess hits already. Hence r_i != 1+r_{i+1} for every cyclic i. Conversely this inequality only ensures the two low hits never overlap, not that the strategy wins.

Under this necessary condition the lows cover exactly ten different worlds per rotation. The excess multiplicity is precisely the sum of all high hits in low-covered worlds plus max(0, high-hit count minus 1) in each other world. This is the redundant but much stronger propagation bound used below.

## 3. Exhaustive low case reduction

There are six possible r_i values. Enumerate all 6^5 tuples satisfying the five adjacent inequalities. The exact [generator](../sims/w5_affine_full_cases_agent45.py) obtains 3126 tuples. It takes lexicographic minima under all 5 rotations, 2 reflections, and 3 Frobenius automorphisms x -> x^(2^k). These operations preserve the full game, legality, and affine family. Reflection swaps the left/right variables of each high rule; in its normalized map this is F'_i(u)=1+F_i(1+u), and it does not change a low multiplier other than the vertex permutation. Frobenius conjugates all maps and sends each r_i to its square. The subgroup has at most 30 elements. The generator enumerates each entire orbit and explicitly asserts that their union is the full set of 3126 tuples. There are exactly 130 representative cases. No symmetry on the high maps is imposed beyond choosing a low representative.

## 4. Exact CNF and justified propagation

For each representative p=(r_0,...,r_4), use 150 primary Boolean variables X_{i,u,t} with i=0,...,4, u,t in R, u!=t. They assert F_i(u)=t. Exactly one is true in each row; at-least-one plus all pairwise at-most-one clauses represent precisely the arbitrary legal high maps.

Affine-normalize the first two adjacent rim colors to 0,1. Every proper word is represented, giving 300 normalized words. For every absent hub h in each such word w, the five hit literals are:
- high i: X_{i,(h-a)/(b-a),(w_i-a)/(b-a)}, where a=w_{i-1}, b=w_{i+1};
- low i: constant truth value [(h-a)/(w_i-a)=r_i].

Discard a hub from the residual list iff some low already hits it. A winning hub decoder exists exactly when every proper word has at most one all-rim-miss hub; hence for each pair of residual hubs add the disjunction of their high hit literals. This is a necessary and sufficient finite condition, with the row clauses. The executable generator uses Python booleans for constants, and distinguishes bool from integer literal IDs explicitly (is True and type(x)==int).

Two redundant extensions preserve satisfiability:
1. For each residual list of size at least two, introduce loss flags z_h. Require at most one flag, and require z_h or some high hit for each hub. A successful strategy extends by setting the flag only at the missed hub, if any. This is exactly the same residual coverage condition.
2. In each of the five normalized three-color rotations, make a list D of Boolean inputs for the duplicate budget: at each low-covered world include every high-hit literal, and at each residual world include a fresh threshold variable d_j for j=2,3 (or up to the number of high literals). For every size-j subset of hits, its joint truth implies d_j. A successful strategy extends by setting d_j iff at least j hits are true. The number of true inputs D (with multiplicities) is then precisely the excess hit count, at most four by Section 2.

The sequential counter encodes at most four truths. For each prefix of D create variables S_j for having at least j true inputs, j from 1 to min(4,prefix length). Add implications that a true new input implies S_1, each previous S_j implies the next S_j, previous S_j plus true new input implies next S_{j+1}, and forbid a true new input together with previous S_4. A list of at most four true inputs extends by setting each counter to the literal prefix threshold; if more than four are true, induction forces overflow. The proof only needs the forward implication from winning strategies to CNF models, which follows from these explicit assignments. No dependence on prior mixed-bijectivity exclusions.

For every p the generator produces exactly 2680 variables and 6900 clauses in the verified pld mode. A satisfying assignment would give a winning fully affine strategy by the primary variables and pair clauses, but all cases are contradicted.

## 5. Verified finite contradiction

Each of the 130 cases was independently solved to UNSAT by CaDiCaL 2.1.2, emitting binary LRAT, and all 130 proofs were accepted by [the existing Lean LRAT checker](../sims/C4CheckLRATAgent11.lean), exact blob f0fe64be544e998a247c9901c5a2e4865c31411f. Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Its soundness declaration reports only propext, Classical.choice, Quot.sound. All check exits zero; no timeout is treated as UNSAT. Case 103 needed a longer solver limit after one inconclusive run and subsequently passed the full proof check. 22,191,719 LRAT actions total, largest proof 326,222 actions, total binary proof bytes 2,194,049,065. The exact action counts in lexicographic representative order are preserved in [the receipt](w5-affine-full-receipt-agent45.json). The original local ordered TSV manifest containing all CNF SHA256, LRAT SHA256, and action counts had SHA256 ce9f66bfa9ed04a05683c457539fdc9db37fab951fe11e2cc098a9413cffb97a. After consolidating the generator into a standalone file, all 130 regenerated CNF hashes matched the original manifest.

Reproduce from sims:

    python3 w5_affine_full_cases_agent45.py 0 case.cnf
    cadical --lrat case.cnf case.lrat
    lean --run C4CheckLRATAgent11.lean case.cnf case.lrat
    python3 w5_affine_full_replay_agent45.py --output w5_affine_replay.tsv

The last command checks all 130 cases and records hashes and action counts; --case N permits a single case. The large proof files are regenerated, not stored. Proof hashes/action counts can change with solver/version/settings; actual Lean LRAT acceptance is decisive. The replay driver is a clean packaging of the local checked sequence, not itself separately executed across all cases at this checkpoint.

The [Lean core](../sims/W5AffineCore45.lean) has 14 printed axiom reports, all standard-only. In particular it checks the exact three-color ratio bijections, low hit and overlap counts, pair-separation equivalence and numerical duplicate-bound implications. The full game-to-CNF correspondence and coverage of the Python and C++ computations are the explicit mathematical arguments above and in the preceding proof; this is not a claim that one Lean theorem end-to-end proves W5 unrestricted or the entire C++/Python program.

Combining the 130 contradictions with the earlier exact nonempty-demand theorem and simultaneous affine-low reduction proves the stated affine-high exclusion. Arbitrary nonaffine highs remain genuinely unaddressed. No original-count increment.
