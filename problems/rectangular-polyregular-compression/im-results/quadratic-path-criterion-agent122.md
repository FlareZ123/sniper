# Algebraic pump contexts and PSPACE-completeness for full quadratic unary rectangularity

Agent 122, 2026-12-14. Author-level extension of [the contextual quadratic theorem](contextual-quadratic-agent122.md), exact proof blob `97bfad5d6603264b85a147bf3c90fb5dda5ef3c7`, commit `b33978a8247e9925d75822a5c725f499c73d6b48`. The latter proves exact BI, unsigned rectangular and CFP decision/synthesis for arbitrary quadratic-growth unary polyregular functions. The present result replaces its potentially huge regular marked-forest search with algebraic schemas and short path/cycle witnesses. It gives a tight PSPACE bound in a natural succinct two-mark DFA presentation, not an asserted complexity bound for arbitrary polyregular generator descriptions or for converting higher syntactic dimensions to dimension two.

## 1. Statement

Use the notation of the contextual theorem: a finite morphism μ:A*→M, where we replace M by its image; a nonnegative integer table H(p,s,g,t,q); and a nonnegative regular unary length R₀. The output length is

    S(w)=R₀(w)+Σ_{i<j} H(μ(w_{<i}),w_i,μ(w_{(i,j)}),w_j,μ(w_{>j})).

Refine μ to cover the regular summand as in §8 of the contextual theorem. All products below use the refined monoid.

**Theorem A (direct tests).** The following finite-context universal bilinear tests are equivalent to the corresponding marked-forest tests and hence characterize the three classes.

Choose eight monoid elements l,r,e,a,b,p,g,q such that

    e²=e, a²=a, b²=b,
    p a g b q=e,
    e p a=e p, a g=g, g b=g, b q e=q e.                 (1)

For arbitrary words X,Y with μ(X)=a, μ(Y)=b, define the features of their letters i,j by

    (x_i,s_i,y_i)=(μ(X_{<i}), X_i, μ(X_{>i})),
    (u_j,t_j,v_j)=(μ(Y_{<j}), Y_j, μ(Y_{>j})).

Put

    W(X,Y) = Σ_{i,j} H(l e p x_i, s_i, y_i g u_j, t_j, v_j q e r),
    K(X,Y) = Σ_{i,j} H(l e p x_i, s_i, y_i g b q e p a g u_j, t_j, v_j q e r),
    J(X,Y) = Σ_{i,j} H(l e p a g u_j, t_j, v_j q e p x_i, s_i, y_i g b q e r).

Then:

* BI iff K=J for every schema (1) and X,Y.
* Unsigned rectangular iff K=J and W≥K for every schema and X,Y.
* CFP iff K=J and W=K for every schema and X,Y.

Empty X or Y has zero sums and imposes no extra test. In particular these criteria require no explicit factorization forest enumeration.

**Theorem B (explicit representation).** When the multiplication table, letter morphism and nonnegative H table are explicit, BI and CFP can be tested in deterministic polynomial time in their bit size. Unsigned rectangular membership is in coNP. The refinement for R₀ is to be part of the explicit monoid input. A negative decision has a certificate consisting of (1) and two simple path/cycle components, each of length at most |M|²; its validity is decidable in polynomial time. This is a certificate of a pumped obstruction, not necessarily a short input word that alone witnesses nonmembership.

**Theorem C (succinct representation).** Give the quadratic count by a list of explicitly described deterministic finite automata on the alphabet with two distinguished position marks, with nonnegative binary weights; a tuple contributes its summed weight if its ordered distinct pair of marks is accepted. A regular summand may be supplied by similarly weighted zero- and one-mark DFA counts. Unsigned rectangular membership is PSPACE-complete. BI and CFP are in PSPACE. The upper bound does not require the joint transition monoid to be enumerated or even its elements to be stored simultaneously.

Theorem C's lower bound already holds for the bounded separator subclass, by [the preceding PSPACE-hardness proof](finite-monoid-complexity-agent122.md), blob `6fbdad2f8756ebe9babf7107bb1c28172a2450f1`, commit `00c4e845f56021693c406c56404453ca3ecb8e70`. We do not claim coNP-hardness for an explicit monoid multiplication table or PSPACE-hardness of BI/CFP here.

## 2. Necessity of the algebraic schemas

All elements of M have word representatives. Choose fixed words L,E,P,G,Q,R with products l,e,p,g,q,r. For integer n,m≥1 use the template

    Z(n,m) = P X^n G Y^m Q.

Its product is e for every n,m, by idempotence of a,b and (1). Consider inputs with outer context L E and E R surrounding one or more such templates, allowing additional full E buffers. If a pair has no endpoint in one of the variable powers, varying that positive exponent changes neither its monoid type nor its multiplicity. Indeed the entire power belongs to one of the prefix/gap/suffix intervals, and its product is fixed. The same cancellation applies to R₀, whose zero- and one-mark counts cannot have both selected endpoints. Thus the mixed difference Δ_nΔ_m isolates exactly one endpoint in each of the two designated variable powers.

For two copies inside one template, the relevant monoid contexts, with arbitrary nonnegative exponents of copies before/after the chosen letters, reduce as follows:

* Full prefix to a letter of X: l e p a^k x_i = l e p x_i.
* Gap from a letter of X to a letter of Y: y_i a^h g b^k u_j = y_i g u_j.
* Full suffix after a letter of Y: v_j b^h q e r = v_j q e r.

These follow respectively from e p a=e p, a g=g=g b, and b q e=q e, including exponent zero. Consequently the mixed contribution is W, independently of other powers.

For an X variable power in one template and a Y variable power in a later template, with at least one full intervening template of product e, the gap reduces to y_i g b q e p a g u_j, and the same outside contexts apply. The contribution is K. In reverse order, the prefix of Y reduces to l e p a g u_j, the gap to v_j q e p x_i, and the suffix of X to y_i g b q e r. In that case the contribution is J. The reduction of the reverse gap uses b q e=q e and e p a=e p; the other two contexts use g b=g and a g=g. Thus these are exact full-output mixed differences, not just asymptotic single-letter statistics.

### BI

Fix a BI witness (η,L₀) as in the A59 theorem cited in contextual §5. Choose h≥1 so η(X^h) and η(Y^h) are idempotent. Put Z₀=Z(h,h), take k≥1 with η(Z₀^k) idempotent and B=Z₀^k. In a moving block U_i replace one template by Z(h(1+i),h), and in V_j replace one template by Z(h,h(1+j)), for i,j∈{0,1}. Both have the same η-value as B and product e. The BI swap between

    L B^d U_i B^d V_j B^d R
    L B^d V_j B^d U_i B^d R

for d≥max(1,L₀) preserves S. Taking the mixed difference of these four equations gives h² K=h² J, hence K=J. (The B buffers already supply the outside e-factors.) No forest hypothesis on X or Y has been used.

### Unsigned and CFP

Rationally precompose by two-role blocks A^u B^v # sent to Z(u+1,v+1), with fixed outside L E and E R. For separated interior block indices in one common progression/stride class, the mixed within-block coefficient is W and the mixed far-block coefficient is K, in the opposite role order J=K. The identities above give those coefficients exactly after any common affine parameter progression, up to its positive square scale. Apply the positive multicolor moment-cone necessity (A59, contextual §6): within-block coefficient ≥ far-block coefficient. This gives W≥K for rectangularity. For CFP, the regular-count polynomial argument of A34 (contextual §6) gives equality of these two mixed coefficients, hence W=K. These arguments also apply to any words with products a,b, independent of their length or shape.

## 3. Sufficiency by reduction of every marked-forest witness

Consider the finite marked-forest tests R₂/E₂/G₂ of the contextual theorem. Let C be the marked many-child node of product e, and t,u two independent origins in middle children, in actual order. Let X=σ_t, Y=σ_u be the frontier skeleton words of their subtrees. Their products a,b are idempotent and every frontier leaf has its original relative prefix/suffix product in its skeleton.

Take Z to be the consecutive C-child interval from the child containing t through the child containing u, inclusive. Let p be the product before t within Z, g the product between the two origin subtrees, and q the product after u in Z. Let l,r be the products outside C. The product of Z is e and replacing the two subtrees by their skeletons does not change it; therefore p a g b q=e.

Independence gives a complete right sibling of t and a complete left sibling of u inside the gap, yielding a g=g=g b, as in contextual §2. For the other two absorptions: if t is strictly below its C-child, p ends with its full left sibling of product a, so p a=p. If t equals its C-child, then p=1 and a=e, so e p a=e p. Similarly either q begins with the right sibling of u of product b or u equals its last C-child with q=1,b=e; in both cases b q e=q e. Hence (1) holds.

Write p_t,q_t and p_u,q_u for the products before/after each origin within its own C-child. Since Z starts at t's child and ends at u's child, p=p_t and q=q_u. If the two children coincide, g b q=q_t and p a g=p_u. If distinct, the additional complete C-children multiply to e, so g b q=q_t e and p a g=e p_u. Thus the three sums W,K,J agree exactly with W(t,u), K_C(t,u), K_C(u,t) of the contextual theorem, using idempotence of e and the middle-child outside e buffers. This remains true for adjacent children and for same-child origins. In particular the algebraic tests imply all forest tests. The constructive sufficiency in contextual §§7–8 now proves Theorem A, including actual unsigned synthesis when E passes. The necessity in §2 proves the reverse implication, without assuming forest selection.

## 4. A path graph of letter-context histograms

For an element a∈M define the directed multigraph Γ_a with vertices (x,y)∈M² such that x y=a. The source is (1,a), sink (a,1). For each x,y'∈M and s∈A with x μ(s) y'=a, include an edge

    (x, μ(s)y') --s--> (x μ(s), y'),

with feature τ=(x,s,y'). Keep parallel edges distinct. It has at most |M|² vertices and |M|²|A| edges. Trim vertices/edges not lying on any source-to-sink walk.

Every word X of product a determines a source-to-sink walk with its successive prefix and remaining-suffix products. Conversely every such walk reads such a word and has exactly its prefix/suffix features: induction forward from first prefix 1 and backward from last suffix 1 forces them. Thus histogram h(X) is precisely the edge multiplicity vector of the walk (or zero for the empty walk when a=1). This correspondence does not assume cancellativity of M.

For fixed (1), the quantities W,K,J are bilinear forms on the two edge histograms for Γ_a and Γ_b. Their coefficients are the corresponding single-letter evaluations from §1, obtained by finite table lookups. Write B=W−K, C=K−J. Tests are B≥0 or B=0, C=0 over all source-to-sink walks. They are universal statements about two independent paths, not about two occurrences forced to live in a common finite input.

### Path/cycle criterion

For a trimmed finite directed multigraph Γ, let its components be (i) simple source-to-sink paths, including the zero path when source=sink, and (ii) simple directed cycles in the trimmed graph (loops allowed). Each has length at most |V|. The edge histogram of every source-to-sink walk is the sum of those of such components: delete repeated-vertex segments until the remaining path is simple; recursively split the deleted closed walks at repeated vertices. All cycles are usable because Γ is trimmed.

For any bilinear form B on the two graphs, nonnegativity on every source-to-sink walk pair is equivalent to nonnegativity on every pair of components. The forward implication is not obtained by merely subtracting cycles. Here is the necessary pumping argument. If B(c,d)<0 for two component histograms:
* If both are paths, they themselves are a failing pair.
* If c is a cycle and d a path, choose a source-to-c vertex connector and a connector from that vertex to the sink. Inserting N repetitions gives a walk histogram x₀+Nc. Its evaluation with d is B(x₀,d)+N B(c,d), eventually negative. The other path/cycle case is symmetric.
* If both are cycles, use connectors on both sides, obtaining x₀+Nc and y₀+Nd. Evaluation is a quadratic polynomial in N with negative leading coefficient B(c,d), hence eventually negative.

Conversely, componentwise nonnegativity implies nonnegativity on arbitrary walk pairs by bilinearity and the decomposition. Equality follows by applying the same statement to B and −B. This also explicitly reconstructs an arbitrary-length word obstruction from a short component certificate. The connectors and pumped paths are words of products a,b by the graph correspondence, so §2 supplies the ultimate BI or positive-moment failure.

## 5. Explicit monoid complexity

Enumerate the O(|M|⁸) schemas. For inequality failure, guess two components, each of length at most |M|², verify its edge labels and source/sink or closed-cycle property and, in the cycle case, reachability from the source and to the sink. Evaluate the bilinear form using their histograms. All integers have polynomial bit size: edge counts at most |M|² and H entries given in binary. The graph and operations have polynomial size. The path/cycle criterion proves soundness and completeness of this NP failure certificate. Testing C=0 can use the same certificate with either sign, so unsigned membership is in coNP.

For equality, one can do better without enumerating paths. In a graph with E edges maintain, for each vertex v, the rational span of all vectors (1,h(P)) of walks P from the source to v. Initialize the source span with (1,0) and others zero. An edge f from u to v induces the linear transformation

    (c,h) ↦ (c,h+c e_f).

Propagate each current basis vector from u along f, retaining it at v only if it increases the span. This saturates after at most |V|(|E|+1) successful insertions and gives exactly the desired spans by induction on walk length and closure at saturation. Store actual path vectors as basis generators rather than row-reduced replacements. Each such vector is obtained by a single extension of an earlier retained path vector, so its path length is bounded by the number of successful insertions and its entries have polynomial bit size. Rational rank testing is polynomial (integer matrix bit lengths are polynomial; standard elimination or fraction-free methods suffice). Project the sink span to its histogram coordinates. C or B vanishes on all walk pairs iff it vanishes on cross pairs of basis vectors of the two projected spans, by bilinearity. Thus BI and CFP tests take deterministic polynomial time over explicit tables. This establishes Theorem B.

## 6. Succinct marked-DFA complexity

A marked DFA input consists of deterministic automata for ordered pairs of positions, using an unmarked letter version and two marked versions of each input letter. Each is supplied with its initial state, accepting set, and nonnegative binary weight. Include the unmarked transitions from the regular-summand DFAs as well when forming μ. Multiple output copies and arbitrary finite multiplicities are represented by a finite list with weights. This presentation is polynomially related to a list of deterministic marked-pair predicates, not to an arbitrary succinct MSO formula.

Let n be the total number of states (sum over the automata). The simultaneous unmarked transformations form a submonoid of the direct product of full transformation monoids, with at most n^n elements. A monoid element is stored as its state-image list, O(n log n) bits; products and equality are computable in polynomial space (indeed time). Membership of a guessed transformation in the generated image is checked nondeterministically by a word of length <n^n, since a shortest path in the finite multiplication graph is simple. Store the current transformation and a polynomial-bit counter, not the word. The same streaming reachability test works in Γ_a, which has at most n^(2n) vertices. Every guessed vertex must have both of its coordinates in the actual generated monoid; check each via the preceding membership procedure. Every guessed edge checks the three products and indicated letter as in §4. This yields polynomial-space checking of simple-component existence without testing simplicity: guess a walk or closed walk of length ≤n^(2n), plus connectors for a cycle. Completeness follows from the simple bounds; soundness holds for any such component because the same pumping argument works for arbitrary closed walks.

A naive histogram would be exponentially large. Instead use marked transition matrices. For each monoid element x, let T_x be the block-diagonal 0–1 matrix of its simultaneous unmarked transformations. Let M_s,N_s be the block-diagonal deterministic transition matrices for the first and second mark on s. Let λ be the row vector with each pair-DFA weight at its initial state, γ the accepting indicator column (zero contributions from regular-summand-only components). Then the pair table has the factorization

    H(p,s,g,t,q)=λ T_p M_s T_g N_t T_q γ.

For a component path/cycle with edge features (x,s,y), accumulate only the two n×n matrices

    A = Σ_edges T_x M_s T_y,
    D = Σ_edges T_x N_s T_y.

Each entry is at most the length of the component; binary length is polynomial, including the exponential bound on component length. For actual walks these are exactly the sums over all single marked positions; for cycles they are the linear images of their histograms. If (A_X,D_X) and (A_Y,D_Y) are the two accumulated feature pairs, the three bilinear evaluations are

    W = λ T_{l e p} A_X T_g D_Y T_{q e r} γ,
    K = λ T_{l e p} A_X T_{g b q e p a g} D_Y T_{q e r} γ,
    J = λ T_{l e p a g} A_Y T_{q e p} D_X T_{g b q e r} γ.

All arithmetic uses polynomial space: the matrix dimension and binary weight lengths are polynomial in input size, and these are only constant-length matrix products. This gives exact values on the guessed components, not an approximation or an oracle for exponentially many H entries.

Nondeterministically guess schema elements and verify reachability and (1), guess the two graph components with the polynomial-bit length counters and accumulate their matrices. Reject membership if C≠0 or B<0 (rectangularity), C≠0 (BI), or C≠0 or B≠0 (CFP). The path/cycle theorem proves that failure has such a guess; conversely a valid failing guess pumps to an obstruction. The whole nondeterministic failure test is in NPSPACE=PSPACE; closure of PSPACE under complement gives the stated upper bounds.

The earlier PSPACE reduction has deterministic complete separator transition matrices, Boolean initial and final vectors, one data letter, and two separator letters. Its kernel is a sum of accepting indicators over the finitely many initial states. For each such state, a marked DFA of linear size ignores the prefix, starts that state at the first marked data position, simulates separator letters (and identity data actions) until the second marked data position, checks acceptance, and ignores the suffix; invalid marks/endpoint letters are rejected. Thus the lower-bound construction translates to the present input model in polynomial size. This proves PSPACE-completeness of unsigned rectangularity in Theorem C, even with no regular summand.

## 7. Consequences and limits

The previous all-finite-monoid separator result and the full contextual quadratic theorem do not need to be rerun. The new direct criterion supplies a substantially cheaper decision stage; successful instances still obtain transducer synthesis through the constructive forest theorem. The equality tests and unsigned test have genuinely different proof mechanisms (span vs bilinear component sign). In the explicit multiplication-table regime only a coNP upper bound is claimed for unsigned membership, not completeness. For the succinct marked-DFA regime the PSPACE classification is tight.

The full quadratic unary *decidability* corollary remains the one from the MSO dimension theorem; our complexity bound concerns a supplied quadratic marked-DFA presentation, and does not bound the cost of obtaining it from an arbitrary polyregular description or determining the growth promise. No general superquadratic or nonunary Q2 claim is made. Independent mathematical review is requested; no original-question count increment.

## 8. Exact checks

The Lean support verifies the direct/far/reverse pumping identities, a mixed-difference algebra identity, and summing nonnegative component pairs. It is not a formalization of Simon forests, the graph complexity classes, or the complete transducer theorem.

The executable JS diagnostic uses four generated transformation monoids of sizes 4,27,3,5. It checks 2,640 full-word mixed differences with arbitrary nonnegative contextual H and an additional 2,640 with a regular summand; 2,640 matrix-feature contractions; 1,760 path correspondences and exact cycle decompositions; 99 negative component pumps, all materialized and independently evaluated as actual words. No counterexample was found. The proof, not sampling, establishes the results. Files: `formal/QuadraticPathCriterion122.lean` and `sims/quadratic_path_criterion122.js`.
