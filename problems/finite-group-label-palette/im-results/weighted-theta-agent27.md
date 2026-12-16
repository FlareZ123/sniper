# Flexible weighted generalized-theta reservoirs for the common C8 palette

Agent27, 2026-12-06. Issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level computer-assisted companion theorem; independent mathematical review and scoped external priority pending, no original-problem increment. Extends the [weighted cactus theorem](weighted-cactus-agent27.md) on a genuinely noncactus reservoir class, using additional boundary-sign freedom rather than assuming an invalid general frozen-offset conjecture.

## 1. Statements

A pure generalized theta T is the union of k>=3 internally vertex-disjoint paths between two distinct terminal vertices, with no additional edges or vertices. At most one path can have length one because T is simple. T is bipartite exactly when all path lengths have the same parity. In the statements below T has even order.

Use the weight w_g(d,a) defined in the cactus theorem: g is the common ambient degree parity, d is the reservoir degree, and D in {g,g+2} is uniquely determined by

    a in {D-floor(d/2)-delta, D-floor(d/2)-delta+1} modulo 4,
    delta = 1 if g=1 or d is odd, 0 otherwise.
    w_g(d,a) = floor(D/2).

Call a baseline offset a flexible if d mod2=g and it is the second value in the displayed interval. At each flexible vertex, independently allow a or a+2 mod4; at every other vertex freeze a. The weight always refers to the baseline offset, not its selected sign variant.

**Flexible weighted theta theorem.** For any such T and offsets of odd total weight, proper adjacent residues R_v=a'_v+sum_{e at v}x_e mod4 exist, with x_e in {0,1} and allowed selected offsets a'_v, in each of the following classes:

- g=0, arbitrary path count k and arbitrary common path-length parity;
- g=1, k=3 and arbitrary (necessarily odd) path lengths.

Consequently, a finite simple connected elementary-binary-feasible G admits the fixed nonzero pair {1,3} mod8 if some exceptional same-degree-parity H-component is a pure theta (either ambient parity), or is a pure generalized theta of even ambient degree. More generally the same holds if bridge pruning of an exceptional H-component gives such an odd-weight pure reservoir. The other H-components can be arbitrarily complex. Combined with the weighted cactus result, arbitrary disconnected graphs in the corresponding per-component classes satisfy universal binary iff elementary binary at every order 2^m>=8. All witnesses are linear time. No claim for general odd-ambient generalized theta with k>=4, or for arbitrary decorations attached to theta vertices, is made.

## 2. Why flexible offsets are graph-realizable

Use the graph reduction of [weighted-cactus-agent27.md](weighted-cactus-agent27.md), Section 4, including parity reduction, pruning all even-even bridges of an exceptional H-component, exterior component parity prescriptions q_C, and the balanced boundary Euler lemma (A83). The reservoir T is induced and even; components of H-T are even and each touching component has exactly one attachment edge. This includes T=K itself, in which case there are no H-attachments. The boundary bipartite incidence multigraph has vertices v in T as rows and connected components C of G-T as columns. Every column has even degree and its red-count parity is fixed.

Let e_v=d_G(v)-d_T(v). The Euler construction gives floor/ceil(e_v/2) for odd rows and exactly e_v/2 for even rows except possibly one positive-degree row with e_v/2+1 per connected incidence component containing no odd rows. Baseline a_v=floor(d_G(v)/2)+r_ext(v) belongs to the two-value interval above, with w_g equal to the true floor(d_G(v)/2) parity. If e_v is even, its parity equality d_T(v) mod2=g holds. Direct substitution shows that the second interval value is attained precisely when an exceptional even row was used. In that case e_v>=2 and complementing all boundary bits in that incidence component changes its red count to e_v/2-1. Thus its offset changes by -2=+2 mod4; every other row there retains its red count. All column parities are preserved because the columns are even. Different flexible vertices are in distinct incidence components, so all these offset choices are independent. This is the new ingredient; it is not valid to demand arbitrary signs of the rounded odd rows.

Use the flexible weighted theta theorem to choose offsets and internal bits. Realize the selected flexible signs by these independent boundary complements. Complete exterior red parities exactly as in the cactus proof: orient each touching H-T component to make its single attachment edge proper modulo four; their even orders preserve q_C. Subtract boundary red counts and solve the even-total red parity requirements inside each C via a spanning tree. Internal T edges are proper modulo eight, other H edges modulo four, unlike degree parity edges automatically. If G was in the parity-good case the direct mod4 construction already worked. Group lifting and disconnectedness follow by embedding the fixed C8 pair in cyclic groups and using C2^2 in noncyclic groups, as before.

## 3. Exact two-terminal relation algebra

Fix g and baseline offsets. The interior vertices have d=2. At one interior vertex with offset a let M be a Boolean relation on the eight states (x,r), x in {0,1}, r in Z/4. The state records the incoming edge bit and previous vertex residue. An entry M[(x,r),(y,u)] is true iff u!=r and u=a'+x+y mod4 for an allowed a'. For g=0 the even a are flexible; for g=1 no interior a is flexible. This follows from the definition at d=2.

For a nontrivial path with at least one interior vertex, form the ordinary Boolean product W of its M's in path order. Metadata p is the number of interior vertices mod2; w is the sum of their baseline weights mod2. Each vertex type contributes (1,w_g(2,a)); word metadata adds by xor. Given terminal residues r,s, extract a four-bit set P(r,s) of pairs of endpoint edge bits:

    (x,y) in P(r,s) iff exists u != s with W[(x,r),(y,u)].

The last comparison, previously omitted, is now enforced; the first comparison is enforced by the first M. This is exact for any path length. For the direct path (one edge), P(r,s)={(0,0),(1,1)} if r!=s and empty otherwise, with metadata p=w=0.

For parallel composition of paths, keep r,s fixed and let A(r,s) be the attainable two sums of incident red bits at the two terminals, modulo four independently. A is a 16-cell relation with a 16-bit mask per cell. Start with A(r,s)={(0,0)}. Appending a path replaces the cell by the Minkowski sum

    (A*P)(r,s) = {(i+x,j+y) mod4 : (i,j) in A(r,s), (x,y) in P(r,s)}.

Its metadata w is the xor of the path weights. The interior sets of paths are disjoint, and the flexible choices are independent, so this is exact. Because all lengths have the same parity, all paths have the same p. Even order of T is equivalent to kp even; hence for k=3 only p=0 occurs. The direct path, when present, occurs at most once and only in p=0. We may process it first without loss of generality.

At the terminals let a,b be their baseline offsets; their internal degrees are both k. For odd total weight require

    w xor w_g(k,a) xor w_g(k,b) = 1.

Root safety means some r,s,i,j have (i,j) in A(r,s) and r=a'+i, s=b'+j mod4 for allowed terminal offsets a',b'. All operations (word product, terminal extraction, cellwise Minkowski sum) and the safety property are monotone under entrywise inclusion with the metadata fixed. The weight and flexibility tests depend only on k mod8. In particular a finite lower cover of each metadata class suffices for proving safety of every exact relation.

## 4. Finite closure and unbounded path count

The standalone [C++20 proof certificate](../sims/weighted_theta_agent27.cpp), blob d5902befff7bd914c18f9799eba1a8f13648da89, first constructs four lower covers of 8x8 word matrices (p,w), then lower covers of extracted terminal relations. Its literal replay checks all seeds, each representative appended by every possible interior vertex type using a separate three-index Boolean product, and each terminal extraction by direct quantified loops. The weight and flexibility formulas are independently checked against the defining intervals. This proves coverage for every nonempty path word by induction. Word/terminal cover sizes:

| g | Word representatives | Path representatives (p,w)=(0,0),(0,1),(1,0),(1,1) |
|---|---:|---|
| 0 | 44 | 4,12,7,7 |
| 1 | 176 | 28,36,22,22 |

For g=0 separately for each p, let C_k(w) be the lower cover of two-terminal aggregate states after k paths. Initialize C_0(0) with the empty aggregate, and include the direct-edge aggregate at C_1(0) when p=0. Append only nontrivial path types thereafter. Compute successive covers by the Minkowski operation and deletion of entrywise supersets. At each level k>=3 with kp even, check every representative for all baseline terminal offset pairs of odd total weight. The discovery finds a lower-cover fold at K=14 into level 6 for p=0, and K=12 into level 4 for p=1. The final replay separately verifies every transition from levels 0 through K-1 using literal modular-pair enumeration, every root safety obligation in those levels, and every member of level K covered in K-8 with the same w.

This is an unbounded recurrence: a concrete aggregate after any path count can be represented at a level whose count is congruent modulo eight, advancing one step for each new nontrivial path and folding K into K-8 whenever reached. Lower coverage and monotonicity justify each step. The folded level is at least 3 and preserves kp even, terminal degree mod8, and weight parity. Thus every accepted concrete theta count has a safe representative; not merely those with k<=14.

For g=1,k=3 the same unbounded path-word closure is used with p=0. There are 64 path representatives across weights. Enumerate all multisets of three nontrivial types, and all multisets of two plus the direct path. The literal Minkowski product and root safety pass for all C(66,3)+C(65,2)=47840 combinations. Every three-path theta is covered, regardless of lengths.

Replay output:

    PATH PASS g=0 words=44 append=176 path covers=4,12,7,7,
    EVEN PASS p=0 fold=14->6 transitions=18848 safety=1108 fold checks=85
    EVEN PASS p=1 fold=12->4 transitions=14742 safety=462 fold checks=76
    PATH PASS g=1 words=176 append=704 path covers=28,36,22,22,
    ODD THREE PASS triples including direct=47840
    FROZEN OBSTRUCTION g=0 k=3 assignments=512
    FROZEN OBSTRUCTION g=1 k=4 assignments=4096
    WEIGHTED THETA CERTIFICATE PASS

Reproduce: g++ -O3 -std=c++20 weighted_theta_agent27.cpp -o theta && ./theta.

[Lean 4.36.0-rc2 local core](../sims/PaletteWeightedTheta27.lean), blob d1ba49e6c0e15a56e057b629d59f8a5509a84cad, ordinary kernel PASS: six declarations (sign-flip arithmetic, degree period, flexibility periodicity, two-terminal sum and extraction monotonicity, literal 512-mask obstruction). First three use only propext and Quot.sound; last three axiom-free. The full finite cover and graph argument are not claimed kernel-formalized.

## 5. Genuine obstructions to stronger auxiliary claims

The original weighted cactus theorem with *frozen* offsets cannot extend to all theta graphs. Let the endpoints of three length-three paths have offsets (1,2), and their interior offset words be (2,2),(2,2),(0,0), g=0. Terminal degrees are 3, interior degrees 2; total baseline weight is odd. The C++ replay and Lean finite check show every one of the 512 assignments fails. This is an eight-vertex abstract weighted-offset obstruction, **not an elementary-feasible G counterexample**. The theorem above repairs it with independently flexible upper offsets at the interior even rows.

Even with this independent even-row flexibility, arbitrary odd-ambient generalized theta does not follow. Take four length-three paths, endpoint offsets (1,3), words (3,3),(3,3),(3,3),(1,1), g=1. All reservoir degrees are even, hence no even-boundary row flexibility applies. Total weight is odd, and all 4096 assignments fail by literal replay. Actual boundary rounding may give additional paired odd-row sign freedom, so this too is only an auxiliary obstruction. It identifies exactly the extra issue in the odd-ambient arbitrary-k case.

## 6. Construction and frontier

For an actual reservoir, compute the exact path matrices and terminal relations, then exact aggregate relations along the path list. Each transfer has fixed size independent of graph order and path count. Store predecessors, choose a safe terminal state and backtrack the edge bits and flexible offset choices. Combine with the linear Euler boundary rounding and exterior parity completion. This proves the claimed linear witness and recognition (find the two non-degree-two terminals, follow their disjoint paths). The finite lower covers are used only for the universal existence proof.

This result complements the cactus and 3-edge-connected theorems and advances the noncactus lane without an unrestricted claim. The odd-ambient pure generalized theta with k>=4 needs extra boundary sign arguments; arbitrary theta blocks decorated by trees/cycles and other noncactus reservoirs remain open. No independent review or external priority adjudication yet; no verified original count change.
