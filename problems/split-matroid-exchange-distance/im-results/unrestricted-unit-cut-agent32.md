# Unrestricted-multiplicity unit-defect cuts: exact two-step preparation and sharp five-swap balancing

Agent 32 — 2026-12-08. Issue [#4120](https://github.com/FlareZ123/sniper/issues/4120). Analytic companion to [A66 unit-defect cuts](unit-defect-cut-agent66.md), exact blob 5a3720ec792a04481f3976d2ae28788bad23d868. Independent review and scoped priority pending; no new original-solution count. This is a sharp result about balancing a cut, not about the full ordered-tuple distance.

## One-sided theorem

Let n source bases be actual three-element sets of a rank-three sparse-paving matroid, with aggregate multiset C. Assume C-a+b is the aggregate of n bases, where a,b are distinct labels and a occurs in C. Call a row ready if it contains a, lacks b, and replacing a by b gives a basis. The minimum internal symmetric-exchange preparation distance to a ready row is at most two.

More precisely it is zero if there is already a ready row. Otherwise it is one except in the following exact exceptional case, when it is two:

* Every a-containing row contains b.
* There are distinct labels c,t outside {a,b} such that F={b,c,t} is forbidden.
* Every a-containing row is {a,b,c} or {a,b,t}, and every b-free row contains both c,t.

The premise ensures at least one b-free row. In the exceptional case the group has a row L={b,p,q} with p,q outside F and neither equal to a.

### Proof: exclusive-row case

If A={a,p,q} is exclusive (contains a but not b), the arbitrary-multiplicity part of A66 applies. For completeness, if not already ready let F={b,p,q} be forbidden. If a b-free row H lacks p or q, exchange that missing label of A with an element of H by symmetric basis exchange. The new A is a basis, and its virtual a-to-b replacement is a different triple sharing two labels with F, hence is a basis. If instead a b-containing row H lacks p,q, write it as {a,b,z} or {b,z,w}. In the first case exchange one of p,q for z, choosing a legal new A (at least one of the two choices is a basis by packing); in the second exchange p for one of z,w, again at least one choice is legal. The new H and virtual A share two labels with F without equaling it. If neither preparation exists, every row contains exactly two elements of F: the b-free rows contain p,q and the b-containing rows contain p or q. The feasible aggregate C-a+b would then contain 2n+1 F incidences, impossible. Thus at most one internal swap is needed.

### Proof: all a rows contain b

Choose any A={a,b,c} and b-free H, necessarily a-free. If c is absent from H, select z in H so that H-z+a, H-z+b and {b,c,z} are all bases. Inserting a while deleting one label of H rejects at most one of three choices by packing; likewise for insertion of b. The third condition also rejects at most one choice. The last two conditions cannot reject different choices z,w, since H-z+b and {b,c,w} then share b,w and are distinct (c is absent from H). At most two choices are rejected overall. Swap a from A with z from H, making H ready.

If H={c,x,y}, and both {b,c,x},{b,c,y} are bases, at least one of {a,c,x},{a,c,y} is a basis. Exchange a with the complementary label of H; the new H is ready.

Suppose neither preparation is possible for any A,H. Then every b-free H contains the third label c of every a-row, and for each such H one of its other two labels forms a forbidden triple with b,c. For fixed A, the forbidden mate t is unique, so all b-free H contain c,t. For another a-row {a,b,c'} with c' outside {c,t}, its forbidden mate t' yields a distinct forbidden triple through b. Packing requires {c',t'} disjoint from {c,t}. But every b-free row would have to contain their four-element union, impossible. Thus all a-rows have the stated form. Conversely in this form every A and H has exactly two labels in F. A single internal swap creating an exclusive a-row must touch an a-row A and a b-free row H: it either moves a to H or moves b out of A. Their combined F count stays four, whereas subsequent virtual a-to-b replacement raises it to five, impossible for two bases. No other single swap produces an exclusive a-row. This proves the one-step obstruction is exact.

In the exceptional case C has at most 2n-1 F incidences, since C-a+b is feasible. A row with fewer than two F labels must exist. It cannot be an a-row or b-free row; therefore it is L={b,p,q} with p,q outside F, neither equal to a. Select A={a,b,c}, interchanging c,t if necessary. Swap c with one of p,q. At least one choice gives a basis A'={a,b,p} by packing, and its partner {b,c,q} is a basis because it shares b,c with F and differs from F. Choose any H={c,t,z} initially b-free, not touched by this first swap. If p is absent from H, the first preparation argument applies to A',H. If p=z, both {b,p,c},{b,p,t} are bases (distinct from F and share two labels with it); apply the second preparation argument. Thus two swaps always suffice, and one never suffices in exactly this case.

## Cut theorem and sharpness

For a nonempty proper cut of compatible ordered tuples with aggregate defect one, the source aggregate of one side must change by -a+b, the other by -b+a. Let e,f in {0,1} indicate whether each side is exceptional in the above exact classification. Prepare each side independently, then cross-swap the ready a,b. The balancing cost is at most

    3+e+f <= 5.

Thus A66's three-swap gluing extends to arbitrary multiplicities whenever neither side is exceptional, including many instances lacking any exclusive row. An exceptional side contains at least two b-occurrences (an a-row and L), plus an outside b-occurrence by defect, so the incoming label has global multiplicity at least three. In particular A66's maximum-two result is recovered. If neither side is exceptional, the sharp 3(k-1) bound glues from two sharp subinstances exactly as before. If one or both are exceptional, extra internal savings of one or two respectively would be required for sharp gluing; they are not automatic from the induction hypothesis.

The unrestricted upper bound five is sharp. Use pairwise distinct labels a,b,c,t,z,p,q,d,u,w,r,s. Let the only nonbases be F={b,c,t} and G={a,d,u}, a disjoint packing. The cut has three rows on each side:

    X_S=(abc,ctz,bpq), X_T=(abd,duw,ars),
    Y_S=(bcp,btz,bcq), Y_T=(adr,auw,ads).

Both sides are exceptional. A five-swap route is c/p in S rows 1,3; a/c in S rows 1,2; d/r in T rows 1,3; b/d in T rows 1,2; a/b between S row 2 and T row 2. All resulting rows are bases, and the final rows are exactly those displayed.

To exclude every shorter cut-balancing route (not merely one-crossing routes), use the exact finite meet-in-the-middle certificate below. Canonicalize states by sorting rows within each side; this is legitimate because row permutations within a side preserve all possible moves and the aggregate-goal predicate. Enumerate every symmetric exchange, including all cross exchanges, checking literal absence and the two forbidden triples. In a balanced target, every S row contains b and every T row contains a by saturation. Remaining label multisets are c,c,t,z,p,q and d,d,u,w,r,s. Pair each remaining multiset into distinct-label pairs and exclude forbidden triples. There are 9 canonical goals. Forward exact layers at distance 0,1,2 have cardinalities 1,83,3000. Backward multi-source layers at distance 0,1,2 have cardinalities 9,729,21294. The full forward and backward radius-two balls are disjoint, excluding every route of length <=4. The exhibited route gives length 5.

Reproduce: python sims/unrestricted_unit_cut32.py. [Exact Python checker](../sims/unrestricted_unit_cut32.py) blob c51cb070ac5925716a5c27c09cf2c06a048d756b; it reports the layer counts, zero intersections and a depth-five witness. The proof of the unbounded upper bound is analytic; [PureSourceCore32.lean](../sims/PureSourceCore32.lean) blob 1b100a75b3f2380df7887b2d7888d2faa77b9fdb kernel-checks the final cut budget and saturated-pair arithmetic, not the matroid argument.

The next useful obligation is to exploit exceptional structure to recover the sharp global diameter budget rather than simply charge five for all unit cuts. This example refutes a naive unrestricted three-swap cut-balancing assertion; it is not a counterexample to the original sharp diameter conjecture.
