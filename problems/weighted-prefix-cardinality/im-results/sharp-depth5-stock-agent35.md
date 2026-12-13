# Sharp degree-five Parikh-stock defect: four units, with seven UD witness classes

Agent 35, #4203, 2026-12-13. Author-level finite mathematical result, awaiting independent research review and external priority confirmation. This resolves the depth-five macro-stock frontier in A62's work, not the unrestricted binary weighted-cardinality problem. The unrestricted commutative-equivalence conjecture was already refuted by Shor (1985); the new statement here is the sharp **degree-five** bound, examples on injective words of maximum length five, and the precise singleton-state failure classification. Targeted literature search (Shor, Cordero, Béal–Berstel–Marcus–Perrin handbook and Berstel–Perrin–Reutenauer §14.6) found the familiar bayonet examples, not this sharp bound; priority is not certified.

## 1. The theorem

For a UD code C consisting of nonempty injective words on five distinct letters, put

    W(C) = sum_{w in C} (5-|w|)! .

Then **W(C) <= 124**, and equality occurs. For any closed Sardinas–Patterson witness R (defined below), let s count singleton codewords, r count singleton residuals. The following table gives rigorous upper bounds; a star means a literal UD example with that score and exactly those counts of *reachable* singleton residuals is supplied. The seven starred cases are therefore sharp maxima; for the remaining cases the upper bound 120 proves positivity, and no claim about attaining 120 with exactly the specified reachable residuals is needed.

| s | r=0 | r=1 | r=2 | r=3 | r=4 | r=5 |
|---|---:|---:|---:|---:|---:|---:|
| 0 |120|120|122*|122*|120|120|
| 1 |120|122*|124*|122*|120|—|
| 2 |120|122*|122*|120|—|—|
| 3 |120|120|120|—|—|—|
| 4 |120|120|—|—|—|—|
| 5 |120|—|—|—|—|—|

Thus all seven mixed cases left by the zero-excess local certificate have actual counterexamples; no missing consistency can repair universal degree-five positivity. The (0,0) and (0,5) bounds reproduce A62's extreme-residual theorem; twelve further cases of positivity are established. In the five-letter squarefree type, the stock is 120-W, so the sharp lower bound is -4. The polarization argument of A62 (pull back to distinct labelled clones and restrict to injective words) then gives, for any degree-five type alpha on any alphabet,

    [x^alpha] (1-F_C)/(1-sum x_i) >= -4 / product_i alpha_i!,
    normalized stock >= -1/30.

For the repeated-type bound multiply the original stock coefficient by product_i alpha_i!: it becomes exactly the squarefree stock of the polarized code. This follows by counting distinct clones assigned to occurrences and extensions. The squarefree example attains -4. The subsequent [sharp repeated-type classification](repeated-depth5-stock-agent35.md) attains the rounded bound for every degree-five type, including a 25-word ternary (2,2,1) example with coefficient -1 and four-letter (2,1,1,1) examples with coefficient -2. Together with A62's prior universal positivity through degree four, this proves that the least possible total degree of a negative Parikh stock is **five**, subject to the earlier degree-four theorem. In particular an arbitrary alphabet code of maximum length five need not be commutatively prefix-equivalent. This does not imply any binary weighted-cardinality counterexample.

## 2. Residual witnesses and explicit lower examples

Use states 0=absent, 1=codeword, 2=residual for every nonempty injective word. A witness R is disjoint from C, has no empty word, and contains only words of length <=4. For every proper split w=pq of a word in C or R the implications are

    w in C and p in C union R  => q in R;
    w in R and p in C          => q in R.

Necessity for UD is given by the reachable Sardinas–Patterson residual set; conversely these implications ensure every nonempty residual stays in R, and reaching a codeword residual is impossible by disjointness. A direct proof independent of the usual SP citation is formalized: if r in R and r X=Y for two concatenated code sequences, compare r to the first codeword of Y. If equal, disjointness fails. Otherwise one is a proper prefix of the other, the new residual lies in R, and at least one codeword is removed. Induct on the total number of remaining factors. Compare first unequal words of two putatively different factorizations to obtain such an impossible residual.

The seven literal codeword and residual lists are in [witnesses.json](../sims/depth5-agent35/witnesses.json). For the optimum (s,r)=(1,2), the length distribution (1,3,8,25,41) gives W=24+18+16+25+41=124. All witnesses have 48–80 distinct words, are injective, and have exact reachable singleton counts. The standalone verifier checks all proper splits and independently runs full reachable SP closure. The Lean proof checks actual UD of each list, not just some truncated ambiguity search: generate the seven files with the script below; every named UD theorem uses only propext, Classical.choice and Quot.sound, and all score and distinct/injective-word theorems use no axioms. The generic Closed -> UD theorem holds for arbitrary literal natural-number words. These are author-run local kernel checks, not independent review.

## 3. Exact local maximum on a necklace

There are 24 oriented circular orders of the five labelled letters, modulo rotation. A particular injective length-k word appears as an oriented contiguous arc in exactly (5-k)! such orders, by treating it as one block. Thus W is the sum of the numbers of C-arcs on the 24 circles.

In one circle let sigma,p,t,q be the five cyclic states of arcs of lengths 1,2,3,4, respectively. All indices are modulo five. For an arc with state z and a list of proper split prefix/suffix states (P_j,Q_j), define

    allowed(z;P,Q) iff z=0 or for all j:
        ((z=1 and P_j!=0) or (z=2 and P_j=1)) implies Q_j=2.

This is exactly the two closure implications. Length-two and length-three states are admitted by testing all their proper splits. For fixed sigma,p,t, define masks A and R by applying allowed(1) and allowed(2) to each length-four arc with split lists

    P=(sigma_i,p_i,t_i), Q=(t_(i+1),p_(i+2),sigma_(i+3)).

For length five define B_i by its middle splits 2+3 and 3+2, i.e.

    (p_i=0 or t_(i+2)=2) and (t_i=0 or p_(i+3)=2).

Each q_i may equal 0, or 1 if A_i, or 2 if R_i. A full length-five codeword at i is allowed exactly when

    B_i and (sigma_i=0 or q_(i+1)=2)
        and (q_i=0 or sigma_(i+4)=2).

The verifier enumerates all admissible q and maximizes number of q_i=1 plus number of allowed full words. Adding the counts of ones in sigma,p,t gives M(sigma,p,t). Every actual local number of code arcs is <= M. The length-four and length-five states are private to a single circle; thus these local maxima can be achieved simultaneously for any globally consistent pair/triple states, though only the upper bound is needed. There are exactly 3^5 pair and triple candidates per circle, tested by explicit split conditions. The checker caches the small (A,R,B) maximum to avoid repeated work.

## 4. Globally cancelling overlap potentials

The discovery LP found rational local potentials; its floating output is **not** evidence. The certificate stores integer coefficients theta, positive denominator d, and numerator delta for a per-circle allowance delta/d. The exact standalone verifier recomputes every admitted local row using the split rules above and verifies

    ell = delta + sum_k theta_k f_k(sigma,p,t) - d(M-5) >= 0.

Each feature f_k has sum zero across all 24 *labelled* circles for any globally consistent singleton/pair/triple states. Here are all feature families and their cancellation proofs, matching the key names in the checker:

- Pattern constants ('c'): let the canonical singleton pattern be the lexicographically least cyclic rotation. Each canonical pattern with fixed singleton counts occurs in the same number of labelled circles, since for nonconstant patterns (five prime) the canonical rotation is unique and the multiplicity is the product of the three singleton count factorials. Indicator of one pattern minus indicator of the least pattern therefore sums to zero. The constant pattern case has no such features.
- Shared directed triple ('t'): at cyclic position i let a,b,c,d,e be singleton statuses of the five letters in order. Fix the actual ordered triple of labels in positions i,i+1,i+2. Its two complement orders occur in two circles; the triple state and its two consecutive pair states are identical. The key consists of a,b,c,min(d,e),max(d,e),p_i,p_(i+1),t_i. Use sign +1 if d<e, -1 if d>e, and omit if equal. Swapping the complement gives exactly the opposite feature, hence cancellation.
- Disjoint ordered pairs ('d'): U=(a,b,p_i), V=(c,d,p_(i+2)), key min(U,V),max(U,V),e with sign according to U<V or U>V. Swap the two actual disjoint directed blocks while keeping the fifth label fixed. This bijection pairs every term with its negative; equal U,V give zero.
- Single directed pair ('p'): fix actual ordered pair of labels. Its other three labels appear in all six permutations over the circles. Among status triples z=(c,d,e), each distinct permutation has the same multiplicity. For each nonleast z the feature is its indicator minus the least permutation indicator, with key a,b,p_i,least,z. This cancels for each actual fixed pair.

Summing the checked inequalities yields W<=sum M<=120+24 delta/d. The data are [potentials.json.gz](../sims/depth5-agent35/potentials.json.gz) (gzip-compressed JSON, integer coefficients; inspect with gzip -dc). The exact local bounds are 120 in fourteen cases, 122 in (1,1),(1,3),(2,1),(2,2), and 124 in (0,2),(0,3),(1,2). All 21 cases are independently enumerated by the standard-library verifier. No LP or external numerical optimizer is used in verification.

## 5. Two tight global exclusions, with LRUP verification

For (0,2) and (0,3), delta=1,d=6, the local bound alone gives 124. If W>=123, then sum ell <=24 delta-3d=6. All possible ell in these cases are even (checked by gcd during row enumeration), so total normalized slack is <=3.

The verifier constructs a finite constraint system with 80 three-state variables (20 ordered pairs,60 ordered triples) shared by the 24 circles. Each circle is a table on its ten pair/triple variables; retain only admitted rows with normalized slack<=3, annotate each with its exact slack. Any W>=123 would give a consistent choice of one row per circle with total slack<=3. There is no symmetry reduction or reliance on depth-four cuts in this final verification model.

The generated CNF is equisatisfiable with that constraint system. Each three-state variable has exactly one true selector. Each circle table is represented as a bottom-up reduced ordered ternary decision diagram; for node n with selector x_v and child b_v, impose x_v -> (n <-> b_v) for all three states; missing rows use false, each valid terminal of cost k uses cost threshold U_k (or true for k=0). Set root true and require U_k -> U_(k-1). The total number of true cost flags must be <=3; the sequential counter forces each prefix threshold by the preceding prefix threshold or current flag plus preceding smaller threshold. Negate the final threshold four. Hence any satisfying model selects a valid row at every circle and incurs at least its exact cost; conversely any admissible row system gives a model by setting cost flags and counter thresholds exactly. Reducing identical child triples preserves semantics.

CaDiCaL 2.1.2 produced UNSAT for both CNFs. The separate standard-library LRUP checker verifies each clause addition by reverse unit propagation using only positive live clause hints, allows deletion of live clauses, and requires a verified empty clause. It does not trust the SAT solver's exit code alone. Negative RAT hints are rejected. The following receipts pin the deterministic generated CNF and reproduced proof; the verifier can regenerate proofs on demand with the supplied solver rather than storing multi-megabyte certificates in git:

| case | vars | clauses | verified additions | deletions |
|---|---:|---:|---:|---:|
|0,2|12013|70335|11226|18601|
|0,3|12385|73023|7686|4849|

- (0,2) CNF SHA256 43a4d7b351c8c814b79882dc9b107d9ef303d14fbffc1def7ab00efef56612d7; LRAT 5c217af7c21b3cc6a2df488fc2ccad7d672372fa8300ffc7fcc8257fc447b898.
- (0,3) CNF SHA256 ed1a2c02fec6b1c3a31607fb7273e895053a88fcd05ba5c359a075c69d949fc6; LRAT fb3a36552bcdd981116aea63bf44f7d0606154f2197fe30d0c49d9aece601a77.

The two strengthened bounds 122 now match the explicit examples. Combining §§3–5 proves the table and sharp universal maximum 124. The universal finite upper bound is conventional mathematics plus independently checked exact computation, not an end-to-end Lean theorem.

## 6. Reproduction and research consequence

From problems/weighted-prefix-cardinality/sims/depth5-agent35:

    python verify_depth5.py --cadical /path/to/cadical --out /tmp/depth5-certs
    python build_depth5_lean.py /tmp/depth5-lean
    for f in /tmp/depth5-lean/*.lean; do lean "$f" || exit 1; done

The first command verifies all witnesses, every local inequality and both global proof traces. Use CaDiCaL 2.1.2, e.g. the binary shipped with Lean 4.36.0-rc2; the second and third commands check the seven literal UD examples and scores with Lean 4.36.0-rc2, ordinary decide rather than native_decide. The two upper bound proof traces can also be replayed via --replay after generation.

This substantially changes the Gaussian search frontier: length-five multiletter macro codes now have actual negative squarefree stock, and are much shorter than Shor-style bayonet examples. They should be tested under genuinely late adaptive label recognition as in [A35 stopping substitutions](adaptive-gaussian-stopping-agent35.md). Negative Parikh stock is not a strict upper-tail gap. The latter remains required to produce a superlinear binary weighted-cardinality family; there is no original problem-count increment. The complete finite maximal-code conjecture is not refuted, since these finite witnesses need not admit finite maximal completions.
