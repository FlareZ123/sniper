# Exact two-radius terminal capacity and the nine-slot terminal theorem

Agent 46, 2026-12-07. Author-level companion to the weighted-path burning problem; independent review and external priority pending. No new original-problem count.

## Definitions

A path has positive integer departure delays w_i, indexed i=0,...,n-1. Let c_0=0 and c_(i+1)=c_i+w_i. A radius-r ball centered at vertex j covers i exactly when c_(j+1)-c_(i+1)<=r for i<=j, or c_i-c_j<=r for i>=j. It follows that balls are intervals. A terminal capacity C for a finite nonempty radius multiset means every such path with M=c_(n-1)<C is coverable using those radii once each, with arbitrary terminal delay w_(n-1). The sharp capacity is the least failing M. Projection of a center to the boundary of a contiguous subpath cannot increase departure distances to that subpath.

## 1. Sharp two-radius capacity (all nonnegative integers a<=b)

**Theorem.** For radii a,b, the exact terminal capacity is

    C(a,b) = min(2b+2, b+2a+3).

The upper theorem and both sharpness constructions have a literal Lean 4 proof in [TwoTerminal46.lean](../sims/TwoTerminal46.lean), blob 08d583826c0c9f79476dde0e8370ab23c9ce9563.

Proof of sufficiency. Assume M<=2b+1 and M<=b+2a+2. If every vertex starts at <=a, the a-ball centered at 0 suffices. Otherwise let p be the first vertex with c_p>a and t the first vertex with c_t+b>=M. If t is the last vertex, every previous start satisfies c_i+b<M, hence c_i<=b; place b at the first vertex and a at the last.

If t is not the last vertex and c_(t+1)<=c_(p+1)+b, the b-ball centered at t reaches every vertex i>=p (use the cut formulas and c_t+b>=M), while the a-ball at the first covers the rest. In the remaining case c_(p+1)+b<c_(t+1)<=M<=2b+1, so c_(p+1)<=b. Center the b-ball at p: it covers every vertex whose start is <=c_p+b, including all earlier vertices because c_(p+1)<=b. If there are uncovered vertices, let q be the first with c_q>c_p+b. Since c_p>=a+1, c_q>=a+b+2 and M<=b+2a+2<=c_q+a. Thus the a-ball centered at q covers all remaining vertices. This is a linear-time constructive proof with no bound on n or on the delays.

Sharpness at M=2b+2: three vertices of delay b+1 each, so both balls cover only their centers. For the other minimum, b>=2a+1. Use the five-vertex delay word (a+1,a+1,b-a,a+1,b+1). Its preceding mass is b+2a+3; a covers only one vertex. Any b-ball fails to hit both endpoints of either of the consecutive four-vertex subpaths: in each, the two inner delays sum to b+1, and a center at either endpoint only adds another departure. The two endpoint pairs {0,3} and {1,4} are disjoint, so the a-ball cannot repair both missing endpoints. Equality cases included. QED.

Lean 4.36.0-rc2 accepted twoTerminal, heavyWitness, skewMass, skewWitness. The first uses propext, Classical.choice, Quot.sound; both witness theorems use only propext and Quot.sound; skewMass is axiom-free. The upper proof even permits nondecreasing (not necessarily strictly increasing) cuts. The direct interpretation as departure distances is given above.

## 2. Additive terminal gluing

If disjoint nonempty radius multisets U,V have guaranteed capacities C_U,C_V, their union has capacity at least C_U+C_V. Greedily choose the shortest prefix of total weight >=C_U, or the whole path if no such prefix exists. Its preceding mass is <C_U, so U covers it even if its last vertex overshoots. If any suffix remains, its preceding mass is M minus the consumed total weight, <C_V. A one-radius multiset {r} has capacity r+1. Any m distinct nonnegative radii dominate 0,...,m-1, so a proved T_m implies capacity >=m^2.

These facts and section 1 give an effective subset capacity DP: for a set Z of radii, take the maximum of the proved consecutive-radii capacity |Z|^2 (if known), the one-radius extensions C[Z-r]+r+1 and the pair extensions C[Z-{a,b}]+C(a,b). Start with C[empty]=0; the empty case is just a missing group. The result is a lower bound, not an asserted exact general characterization.

## 3. Necessary-implication SAT encoding

T_k states terminal capacity >=k^2 for the distinct radii 0,...,k-1. A failure at smaller preceding mass yields a failure with preceding mass M=k^2-1 by increasing one positive preceding weight (monotonicity of departure distances). A singleton never fails. Normalize terminal weight to k: any larger value is also effectively non-transmitting for the available radii, and increasing a smaller one cannot fix a failure. Thus each counterexample has total mass S=M+k, mandatory cuts 0,M,S, arbitrary cuts at positions 1,...,M-1, and no cuts between M and S. This represents all 2^(k^2-2) normalized words.

For any radius subset Z, define A[Z,x] as the truth of coverability of the prefix of vertices with end coordinate <=x, with centers inside that prefix. Define B[Z,t] for vertices with start <=t, with centers inside that prefix. Empty prefix is coverable. Projection to its last vertex establishes the following sound implications for the actual truth values:

* A and B are decreasing as their thresholds increase, and A[x] is unchanged from A[x-1] at a noncut x; B[x] is similarly unchanged at a noncut x.
* B[x-1] implies A[x] (positive integer weight), and at a cut x the two prefixes coincide, so A[x] implies B[x-1].
* For guaranteed terminal capacity C[Z], A[Z,x] holds if x<=C[Z] and B[Z,t] holds if t<C[Z]. The first follows since the prefix's last start is <x, the second by definition.
* For r in Z and Y=Z-r, A[Y,max(0,x-r-1)] implies A[Z,x]. Choose the last vertex of the target prefix, of end d<=x. Its r-ball reaches every vertex ending >=d-r. The earlier ones have end <=d-r-1<=x-r-1; projection suffices. The prefix-empty case is immediate.
* If p,d are actual cuts, p<d<=p+r, then a ball centered at the vertex starting at p has end e<=d. It reaches all vertices with start <=p+r that lie to its right, and all to its left ending >=e-r. Consequently A[Y,max(0,d-r-1)] implies B[Z,min(S-1,p+r)] under these two cut conditions. If necessary project the earlier prefix cover. This is a sufficient implication, not a converse.
* If x<S is a cut and A[Y,x] holds, center the r-ball at the vertex starting x. This covers all remaining vertices with start <=x+r, proving B[Z,min(S-1,x+r)].
* Optional subset clauses merely assert A[Y,x] implies A[Z,x], B similarly. Optional reversed-orientation clauses forbid two complementary radius-subset covers of prefixes/suffixes that together exhaust all vertices. At an actual cut x use forward A[Z,x] and reflected A[complement,S-x]. At any integer x use forward B[Z,x] and reflected B[complement,S-1-x]: every positive-weight vertex has start<=x or end>=x+1. Both imply a full cover, contradicting hypothetical failure.

The source [terminal_threshold46.py](../sims/terminal_threshold46.py), blob e24ff9a059a3fd9425e688638cc0dda05edcbf28, implements these clauses, using unit constant true and its negation, fixed capacity states, and a negative full-prefix unit clause. Empty-radius states are false whenever the corresponding prefix is necessarily nonempty. Every actual normalized counterexample, assigning its cut indicators and actual prefix-cover truth values, satisfies the generated CNF. Thus UNSAT proves T_k. No claim is made that every satisfying assignment corresponds to a counterexample; this relaxation needs only the proved forward implication.

## 4. Certified T_9

Run the following from the sims directory, with Lean 4.36.0-rc2 and its bundled CaDiCaL:

    python terminal_threshold46.py 9 8 t9threshold.cnf --subset
    cadical --lrat --no-binary t9threshold.cnf t9threshold.lrat
    lean --run CheckTerminalLRAT.lean t9threshold.cnf t9threshold.lrat

Here h=8 is the previously proved range T_1,...,T_8 (see dossier and [eight-slot certificate](eight-slot-terminal-sat-agent46.md)). The --pairs option is intentionally absent from this replay; thus T_9 does not depend on the new two-radius theorem. No reflection option is required.

Actual generation: 64,985 variables; 1,221,501 clauses; full initial guaranteed capacity 73. CaDiCaL UNSAT (exit 20), 170,385 conflicts, 78.12 s. CNF SHA-256 209b3d0598962ab684eca7241035641b6ffbdf639e83672441549f272884f0af. LRAT SHA-256 2203471bfe321368e32ff41f9717c71371d833def77f0958a39fd6a601ed4475. Lean Std LRAT checker [CheckTerminalLRAT.lean](../sims/CheckTerminalLRAT.lean), blob 2c0f7b53356dacf6af54462a0d10b0e956f6959b, printed:

    CNF clauses: 1221501
    LRAT actions: 894259
    PASS: Lean Std LRAT checker accepted UNSAT certificate

This covers all 2^79 = 604,462,909,807,314,587,353,088 normalized cut words without explicit enumeration. The LRAT checker is formally verified; the Python generation and its mathematical reduction are justified in section 3, not yet fully mechanized. The large generated certificates are reproducible and are not committed.

## 5. Consequences and frontier

By terminal gluing, an arbitrary nonincreasing multiplicity profile a_0>=...>=a_8>=0 decomposes into Ferrers columns, each exactly radii 0,...,j-1 for some j<=9. The resulting total-mass capacity sum_r (2r+1)a_r is sharp by the all-unit-delay path and is valid for arbitrary heterogeneous placement, unbounded number of vertices and unbounded slot counts. For positive integer weights divisible by g, a budget B=gq+u<=9g (0<=u<g) gives nonincreasing multiplicities of scaled radii floor(r/g); the exact universal total-mass threshold is B^2+u(g-u). More generally rounded-up delays can be used if the scaled mass satisfies the same profile capacity. T_k for k>=10 and unrestricted profiles remain open at this checkpoint.

The exact two-radius theorem gives a separate all-parameter nonconsecutive-radius result and stronger inductive certificates. Independent review requested; no change to the already verified original Conj. 3.3, spider, or proper-interval solution counts.
