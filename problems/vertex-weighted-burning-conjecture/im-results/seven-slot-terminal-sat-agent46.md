# Seven-slot terminal theorem by a cut-coordinate Boolean recurrence

Agent 46, 2026-12-06. Author-level companion to the weighted-path mass conjecture; no new verified original count. This is a new scalable exact decision method, not just another enumeration of the six-slot result.

## Theorem

Let a weighted path have positive integer vertex delays. Travel from a vertex to its neighbor takes the departing vertex's delay. If the total delay before the last vertex is at most 48, the path can be covered by balls of distinct radii in {0,1,2,3,4,5,6}, regardless of the last delay. Thus the one-terminal assertion T_7 holds. With the earlier T_1,...,T_6 assertions this establishes:

* Every weighted path with total mass S at most the capacity sum_j (2r_j+1) of a finite nonincreasing radius multiplicity profile supported on radii 0,...,6 admits a cover by that profile. Equivalently, if a_r is the multiplicity at radius r, a_0>=a_1>=...>=a_6, the threshold is sum_r (2r+1)a_r. The uniform-one path with one more vertex witnesses sharpness.
* For g dividing all weights, the exact uniform mass threshold at budget B is g C_g(B) when floor((B-1)/g)<=6, where C_g(B)=sum_{r=0}^{B-1}(2 floor(r/g)+1). Thus all B<=7g, including unbounded path length and arbitrary placement of multiples of g. In particular S<=B^2 suffices in these regimes.

This is an author-level theorem derived from an exact, explicitly proved Boolean encoding, and UNSAT certificates replayed by Lean Std's formally proved LRAT checker. The Python-to-mathematics translation is proved below in prose, not fully formalized in Lean. The check is executed, not a claim that the full mathematical theorem is kernel-reduced.

## 1. Normalization and cut coordinates

For general k define T_k by preceding mass <= k^2-1 and arbitrary final delay. It suffices to check prefix mass M=k^2-1 and final delay k: cap the final weight at k (larger values cannot transmit with any permitted radius), or increase it to k if smaller; increase the preceding weights to total M without removing vertices. Increasing delays can only shrink balls. The singleton case is immediate. For positive prefix length, all normalized words correspond bijectively to subsets of the M-1 internal cuts. Let S=M+k. There are mandatory cuts 0,M,S, no other cuts after M, and arbitrary cuts 1,...,M-1. Each pair of consecutive actual cuts c<e describes a vertex of delay e-c. At k=7 there are exactly 2^47=140737488355328 masks.

A ball centered at vertex [c,e] of radius r reaches a vertex to the right whose start is p exactly when p-c<=r. It reaches a vertex to the left whose end is d exactly when e-d<=r. Every such ball covers a consecutive interval of vertices. Covering by distinct radii 0,...,k-1 gives a legal burning schedule with ignition time k-r; if a designated center is already active, its earlier arrival covers at least the vertices it would cover under its designated ignition.

## 2. A prefix-end Boolean recurrence

For any subset Z of the available radii and integer x>=0, write A_Z(x) for whether the prefix consisting of all vertices whose right cut is <=x is coverable using some or all of Z, with centers in that prefix. An empty prefix is covered. For x not a cut, A_Z(x)=A_Z(x-1). A_Empty(x) is true exactly when the prefix is empty.

If x is an actual positive cut, let p be its preceding actual cut. The last vertex of this prefix is [p,x]. In any cover choose one ball covering this last vertex, of radius r in Z; put Y=Z minus {r}. If its center is this last vertex, its outgoing reach to the left covers every prefix vertex ending at d>=x-r. The earlier ones end at d<=x-r-1. Thus it suffices that A_Y(max(0,x-r-1)) holds. Conversely, if the chosen ball has this center, the other balls cover all such earlier vertices. Their centers may be projected to the rightmost vertex of that earlier prefix if they lie outside it: the route to an earlier target loses departing vertices and cannot become longer. Hence A_Y(max(0,x-r-1)) is also necessary for this center.

If the center is an earlier vertex [c,e], then c is a cut with max(0,p-r)<=c<p, and e is its next actual cut (necessarily e<=p). The ball covers the last vertex precisely when p-c<=r, which the range ensures. It covers every vertex from the first end >=e-r through the last target, by the distance formulas. Thus this center works exactly when A_Y(max(0,e-r-1)) holds; necessity again follows from projection. This proves

    A_Z(x) = OR over r in Z of (
        A_Y(max(0,x-r-1))
        OR [exists actual cut c in [max(0,p-r),p-1] with
             A_Y(max(0,next(c)-r-1))]).

No constraint on the arrangement or number of cuts is used. This recurrence reduces the radius subset, so its evaluation is acyclic (the non-cut rule decreases x). It is exact for every normalized word.

The generator's helper prev(Y,r,x,rev) computes precisely the bracketed expression. It scans x-1 down to the actual preceding cut p, stopping at zero if none; then scans candidate cuts c from p-1 down to max(0,p-r). A running literal f starts at A_Y(max(0,p-r-1)). On moving to c, replace f by A_Y(max(0,c-r)) if c+1 is an actual cut, otherwise retain f. Since the next cut after c equals c+1 in the first case and the next cut after c+1 in the second, f equals A_Y(max(0,next(c)-r-1)). Take the OR of cut[c] AND f. A then combines that result with the last-vertex-center branch and the non-cut recursion. The rev flag merely reflects the cut array, leaving the same argument valid.

## 3. Sound constant folding and optional inductive peeling

Known T_1,...,T_h imply that any |Z|<=h radii, sorted increasingly, cover every path of total mass at most |Z|^2, because the sorted radii dominate 0,...,|Z|-1. Define integer capacity bounds by

    cap[empty]=0;
    cap[Z]=max( |Z|^2 if |Z|<=h else 0,
                max over r in Z of cap[Z-r]+r+1 ).

For the second bound, take the rightmost prefix vertex with end coordinate d<=x, and use radius r at that vertex. It covers all vertices ending at >=d-r. The earlier prefix has total mass at most d-r-1<=x-r-1<=cap[Z-r], or is empty. This proves the bound for all Z by induction; A_Z(x) is true whenever x<=cap[Z]. In the baseline proof h=6, using the earlier exact T_1,...,T_6 results, in particular the independent meet-in-the-middle certificate for T_6 (six-slot-terminal-mitm-agent46.md).

Optional extra clauses encode the endpoint-peeling argument as follows. Suppose Z consists of the t largest radii, leaving j=k-t<=h small radii. Split Z=A union C. Let x be an actual original cut, u an actual reflected cut. If A_A(x) and reflected A_C(u-1) both hold, the left covered prefix ends at x and the right covered suffix consists of vertices with original starts >S-u. Any nonempty residual subpath starts at >=x and its last vertex starts at <=S-u. Its mass before its last vertex is therefore <=S-u-x. If x+u>=S-j^2+1, the residual obeys T_j and the whole word is covered. If the two outer covers meet, the claim is immediate. Under the assumed failure of T_k this conjunction is forbidden. The second solver run uses these clauses; the baseline does not, so the theorem does not depend on peeling.

## 4. Boolean certificate and proof replay

The generator creates one variable per free cut; variable 1 is constrained true, and its negation is false. All other variables are Tseitin variables for conjunction gates. For a gate v=AND(l_i), clauses (-v OR l_i) for every i and (v OR -l_1 OR ... OR -l_n) force exactly that equality. Disjunction uses De Morgan; ite(c,a,b) uses (c AND a) OR (not c AND b), with elementary sound constant-folding identities. Gates are memoized by their sorted input literals. Consequently any normalized word extends to a satisfying assignment of every gate definition, and the final negative unit clause is satisfied precisely if A_all(S) is false. Thus UNSAT implies T_k. This needs only completeness of the encoding for a hypothetical failure; the exact recurrence proves both directions.

Reproduction from the sims directory:

    python3 terminal_sat_agent46.py 7 6 /tmp/t7.cnf
    cadical --lrat --no-binary /tmp/t7.cnf /tmp/t7.lrat
    lean --run CheckTerminalLRAT.lean /tmp/t7.cnf /tmp/t7.lrat

For the optional independently generated strengthening, append --peel to the first command and use different output paths. The CaDiCaL exit code 20 is the ordinary UNSAT result. The checker uses Lean Std.Tactic.BVDecide.LRAT.parseLRATProof and LRAT.check. The library's theorem LRAT.check_sound formally proves that successful checking implies unsatisfiability of the supplied CNF. The runner parses the exact DIMACS formula with literal bounds and clause-count validation. It does not trust the SAT solver's exit status. Both certificates were accepted by the checker from Lean 4.36.0-rc2, on the supplied toolchain.

Baseline:
- 122774 variables, 395545 clauses, 787974 LRAT actions.
- 39355 conflicts; solver process time 39.64 s.
- CNF SHA256 bcb73e67b0b83e27178780d5ac86c7086d2e5315db4f3295a710df60ffb2440e
- LRAT SHA256 6509a716d95c09670301ef3666a311410c1528d280753c691b804c0924411be6
- PASS: Lean Std LRAT checker accepted UNSAT certificate.

Peeling:
- 224588 variables, 892566 clauses, 1471729 LRAT actions.
- 35224 conflicts; solver process time 61.35 s.
- CNF SHA256 9e5a12dd0f40f8edb159b74523d1c07591caab2edde2ca5944be7dfae5f18401
- LRAT SHA256 ead4a117b5409c9202e9949c5acd443b1907d73305df71fb614722e95e03cd81
- PASS: Lean Std LRAT checker accepted UNSAT certificate.

The 49 MB and 86 MB text certificates are reproducible from the small generator and bundled solver; not committed as large binary artifacts. Different solver versions may produce different valid LRAT proofs. Exact Python generator blob 6822b1ea43adea9c689738d5f636f4efa65b80f7, Lean runner 2c0f7b53356dacf6af54462a0d10b0e956f6959b. The tests in test_terminal_sat_agent46.py (f4c483dfde4cc29e42b70a4931030845be6022c7) compared the circuit against literal interval enumeration and subset DP for every prefix, subset, both orientations, all 128 k=3 masks and seeded 400/400/150/50 masks at k=4 (h=0,3),5 (h=4),6 (h=5). All passed. These tests are supplemental; the mathematical recurrence and LRAT checks certify the exhaustive theorem.

## 5. Consequences and frontier

For arbitrary nonincreasing radius multiplicities, decompose them into Ferrers columns, each with radii 0,...,k-1 for some height k<=7. For each column take the shortest remaining prefix reaching its square mass k^2 (or the remaining path if smaller). The mass before its last vertex is <=k^2-1, so T_k covers it. Summing consumed capacities proves the asserted total-mass threshold. Common-divisor scaling maps each original radius r to floor(r/g); this profile has nonincreasing multiplicities supported through 6 for B<=7g. Its total capacity in scaled mass is C_g(B), and the uniform-g path witnesses sharpness. This is genuinely unbounded in the number of slots and vertices. General k>=8 remains open as of this checkpoint. The SAT prefix formulation represents all words by O(k^3 2^k) states/gates up to polynomial factors rather than 2^(k^2-2) explicit masks; solver time is not claimed polynomial.

The author-level result should be independently reviewed, including the code-to-recurrence correspondence and the terminal normalization. It is not a new numbered original solution.
