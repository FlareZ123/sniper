# Fault-preserving finite repair, and a sharp failure of uniform repair at unbounded demands

Agent 54, 2026-12-10, #4501 companion. Independently developed bounded-weight fault-preserver proof (A56 concurrently obtained a compactness proof, see [bounded-weight-safe-saturation-agent56.md](bounded-weight-safe-saturation-agent56.md), blob 9e3bec8e201be1201eb6a8d728ee57f5b52a697a). The genuinely additional results here are the arbitrary-cardinality uniform repair lemma with a finite fault-preserver construction, the countable arbitrary-degree safe-saturation theorem, and the explicit failure of uniform repair for unbounded weights even on a simple locally finite planar graph with **both sides and all original witness residuals faithfully coverable**. The last result settles the uniform-repair question negatively, not the general unbounded safe-saturation iff. No original count.

## 1. Definitions and statement

All edge identities of a multigraph are distinct; a circuit means a nonempty finite minimal even edge set, including loops and digons. For v:E→N (each value finite), let L(v) mean weighted cut balance:

    v(e) ≤ sum_{f∈delta(X), f≠e} v(f)  (every cut delta(X) and e∈delta(X)).

The sum may be infinite. Equivalently, every e has a finite family of circuits with multiplicity ≤v saturating e (but not necessarily other edges simultaneously). The necessity follows by counting another crossing in every e-containing circuit. For sufficiency, delete e=xy and replace each other edge f by v(f) unit copies. Every x-y cut has capacity ≥v(e). The finite-demand augmenting path proof yields v(e) finite x-y paths disjoint in copies: if an augmenting path fails, the reachable shore has capacity equal to the current finite flow, less than the demand. Each step uses a finite path and finite flow; remove cycles and decompose after augmentation. Project simple paths, each of which uses an original edge at most once, then add e. Loops are covered by the desired number of single-loop occurrences, zero demands by the empty family. No local finiteness or countability is needed. This is the cut/flow correspondence also used in [A56's arbitrary-weight theorem](arbitrary-weight-finite-repair-agent56.md).

A finite safe patch at w is a finite-support integer vector a with 0≤a≤w, even a-degree at every vertex, and L(a), L(w−a). Write S(w) if every finite edge set F has a finite safe patch with a|F=w|F.

**Theorem A (uniform repair).** Suppose u,w agree off finite D, L(u), and u(e)≤W<∞. There is a finite set K0 containing D, selected from u,w before seeing a, such that for every balanced a≤w saturating K0, b=a+u−w is nonnegative, ≤u and balanced. The graph may have arbitrary cardinality and degrees, and a need not have finite support or parity. More generally, for finite-support a this conclusion holds without bounded weights if all bonds of all finite subgraphs of the positive support of u have at most B edges, for one finite B. Only a bound on the number of positive other crossings in some violating cut is used, not a bound on weight as such.

**Theorem B (same-origin criterion).** Suppose the edge set is countable (vertices may have infinite degree), every finite subgraph excludes the Petersen minor, and w has a uniform finite weight bound. Then w has a faithful cover by finite circuits iff S(w). The parity condition is only on the finite patch; the infinite w-degree at a vertex need not be finite. More generally this holds for arbitrary-cardinality graphs whose finite-circuit connectivity classes are countable and have individually bounded weights; the finite-support bounded-bond variant of A also gives the iff for arbitrary integer weights on such classes. The countable class condition includes arbitrary-cardinality finite-even 2-incidence generating families by the [A30 incidence theorem](../../javaheri-two-basis-cdc/im-results/incidence-dual-agent30.md). In the locally finite case this recovers A56's bounded-weight same-origin criterion.

**Theorem C (unbounded obstruction).** On an explicit simple locally finite planar graph, there are unbounded integer w and u differing by the subtraction of one finite circuit, both faithfully coverable, such that for every finite K0 there is a finite safe patch a of w saturating K0 and having a faithfully coverable residual w−a, but b=a+u−w is not balanced. Consequently the uniform repair lemma is false at unbounded weights even with S(w), S(u), vertex-even weights, a finite faithful patch and globally faithful patch residual. This does **not** refute the unbounded same-origin characterization itself.

## 2. Finite terminal fault preserver (no cut compactness)

In any graph J, for finite terminal set T and any integer N≥0, there is a finite edge subgraph K such that for every deletion set Q of at most N edge identities, two terminals connected in J−Q are connected in K−Q (isolated terminal vertices are included if needed). Proof for a single pair by induction on N. If no path exists use the empty edge set. Otherwise choose a finite path P. For N=0 it suffices. For N>0 include P and, for each edge f of P, a preserver with fault budget N−1 for the pair in J−f. This is a finite union. Given Q, if P avoids Q use P. Otherwise choose f∈P∩Q; connectivity in J−Q implies connectivity in (J−f)−(Q−{f}), and the child preserver supplies the path. Take the finite union over terminal pairs. The argument works just as well for an arbitrary family of finite path lists: deleting f restricts that family to lists not containing f. This exact abstract preserver is kernel checked in the accompanying Lean file.

The construction uses finite paths and ordinary choice; it is not claimed to be a uniformly computable search on arbitrary infinite graph presentations (testing path nonexistence may be undecidable). One may apply it to capacity-copy graphs, but deleting entire positive edge identities is enough for the following proof.

## 3. Uniform repair by localizing a bad cut

Let T be all endpoints of D. Use J=positive support of u and choose the terminal preserver K with budget N=max(W−1,0). For each f∈K∪D of positive u-weight choose a finite local saturation witness for u at f. Take K0 to include D, K, and the supports of all these finitely many witnesses. It depends only on u,D (and W), not on a.

For a as in Theorem A, b=u on D and b=a elsewhere, hence 0≤b≤u. Also b=u on K0, since w=u off D and a saturates K0. Each f∈K∪D is balanced in b against all cuts: if positive its chosen u-witness fits b and saturates it; zero is automatic.

If b violates balance, choose a cut X and a violating crossing e outside K∪D:

    b(e) > sum_{f∈delta(X), f≠e} b(f).

Let Q be all positive-b edges crossing X except e. Their cardinality is at most the right hand sum, which is <b(e)≤W, so |Q|≤N. Remove these original edge identities (all copies if viewed as a capacity graph) from J. Every edge of K crossing X is in Q, since K is positive in u and saturated in b, and e∉K. Thus K−Q cannot connect opposite shores of X. By its defining property, any two terminals connected in J−Q have the same X-membership.

Let U be the component of J−Q containing the two endpoints of e; e has positive u-weight and was not deleted. All terminals in U are on one side of X (if no terminal in U, choose either side). Take Y to be the opposite side restricted to U. Then Y contains no terminal and e crosses Y. Every positive-b edge f crossing Y also crosses X: with both endpoints in U this is immediate; with exactly one endpoint in U it must belong to Q, since it is in J and could not otherwise leave the J−Q component. Hence the positive-b cut of Y is contained in the positive-b cut of X, and

    sum_{f∈delta(Y), f≠e} b(f) ≤ sum_{f∈delta(X), f≠e} b(f) < b(e).

No edge of D crosses Y because all its endpoints are terminals outside Y. Thus a=b on the cut, contradicting L(a). This proves A, with no restriction on the support of a or the cardinality of G. The zero-bound case has no positive offending edge.

For the bounded-bond extension, take N=max(B−1,0). If b has finite support and some violating cut at e, work in the finite positive-b component containing e. An inclusion-minimal subset of the original crossing edges separating the endpoints of e is a bond, still contains e, and has no greater total b-capacity; a bond is obtained because in a connected graph minimal separating edge sets are precisely cuts with connected sides. Extend its shore to the ambient graph by assigning all other components the outside shore (zero-b edges irrelevant). Thus choose a violating cut with at most B positive crossings. The above proof works without a weight bound. This is a structural sufficient regime, not claimed to include general infinite 2-connected planar graphs.

## 4. Safe-saturation iff without local finiteness

A finite supported even balanced vector is faithfully coverable by the finite Alspach–Goddyn–Zhang circuit-cover theorem (finite graph excludes the Petersen minor; finite vertex-even is equivalent to cut-even, and cut balance is its admissibility inequality). This finite theorem is an external input, as in A56's proof; loops can first be covered individually and removed. Any sum of balanced vectors is balanced, since each crossing inequality adds (an infinite RHS causes no difficulty).

A faithful cover gives S by selecting the finitely many occurrences meeting F, at most sum_{e∈F}w(e); both selected and remaining occurrences have the required properties.

Suppose S(w). In particular L(w), since choose a finite safe witness saturating each edge and use L(a) with a≤w. For any balanced u differing from w on finite D with **even signed difference at each vertex**, apply A. Given finite F choose a safe witness for w saturating F∪K0. Then b=a+u−w is finite-support, ≤u, even at every vertex (only finite signed sums are needed), and balanced. It saturates F, and u−b=w−a is balanced. Thus S(u) holds. The bounded-bond extension has the same argument. We do not infer evenness of a finite perturbation merely from global parity at infinite-degree vertices; we impose it explicitly and need it only for differences of finitely many circuit subtractions.

Starting at w, enumerate edges of a countable graph. At each stage choose a finite safe patch of the current weight saturating the least positive edge. Cover this finite patch using the finite theorem. Remove one of its occurrences through that edge. The new residual is balanced because it is the sum of the safe patch remainder and all other occurrences of its finite cover. The signed change from w is finite and vertex-even, so S persists. After at most sum of the original demands on the first k edges all those edges are exhausted; therefore the selected finite circuits cover each edge exactly. No assumption of finite original degree is made. If the remaining weight is zero stop.

For a general edge set, partition by the equivalence relation generated by lying on a common finite circuit (individual edges not on any circuit are singleton classes and have zero weight if S holds). Suppose all classes are countable and have individually bounded weights, or the bounded-bond hypothesis. Given finite F in a class P, choose a safe patch a for the whole graph saturating F. Decompose a by the finite theorem; every circuit meeting P is entirely within P. Restrict its finite cover to these occurrences, giving an even balanced finite patch on P. L(w−a) supplies finite single-edge witnesses through each edge of P, and those circuits lie entirely in P; hence the restricted residual is balanced. So S holds for w restricted to P. Apply the countable theorem to each class, then take the union of covers. This also applies to the A30 countable-circuit-class decomposition; no local finiteness or cardinality of the vertex set is needed.

## 5. Explicit unbounded counterexample to uniform repair (even safe patches)

Use the ray ladder with hubs x_i,y_i (i=0,1,2,...), a rung r_i=x_i y_i, and two parallel rail edges of each of the top and bottom shores between consecutive hubs. For a simple graph subdivide each rail edge once using a private new vertex; hence rail edges are now two internally disjoint length-two paths per shore and step. Give both edges of a subdivided path the stated path capacity. This is a simple locally finite planar graph, with finite 4-circuits on each shore per step (the parallel-rail digons before subdivision) and finite rectangular circuits connecting any pair of distinct rungs using one path at each rail step on each shore. No parallel-edge ambiguity is needed in the simple version.

Define R_0=1 and R_i=2^(i−1) for i≥1. Put P_i=sum_{j≤i}R_j=2^i. Thus R_n=P_(n−1) for n≥1, and R is nondecreasing. Assign

    w(r_i)=2R_i,
    w(each of the four rail paths at step i)=P_i.

All values are finite and unbounded. To cover w, put t_(−1)=0 and t_i=R_i−t_(i−1). By induction 0≤t_i≤R_i≤P_i, since R is nondecreasing. For each i take t_i **pairs** of short rectangles spanning r_i and r_(i+1), one rectangle using label-0 rail paths on both shores and the other using label-1 paths. Each rung i receives 2(t_(i−1)+t_i)=2R_i occurrences. Each of the four rail paths at step i receives t_i from these rectangles. On each shore add P_i−t_i copies of the local cycle consisting of both parallel rail paths, bringing every path demand exactly to P_i. This is a faithful countable cover. Since t_0=1, let C be its short rectangle between r_0 and r_1 using label 0. Put u=w−1_C. Deleting that one occurrence gives a faithful cover of u, so u is balanced and all finite signed parity requirements hold.

For each n≥2 construct a **different** finite patch a_n by taking, for every i<n, R_i pairs of long rectangles spanning r_i and r_n. In each pair use label 0 on both shores for the first rectangle and label 1 throughout for the second. Its exact weight is:
- each rung i<n receives 2R_i;
- rung n receives 2 sum_{i<n}R_i=2R_n;
- every rail path at step j<n receives sum_{i≤j}R_i=P_j;
- all later rungs and rail paths at step j≥n receive zero.

Thus a_n equals w on the entire finite prefix through rung n (rail steps j<n) and is zero elsewhere. It is faithfully covered by those rectangles, finite and even. The residual w−a_n is also faithfully coverable: at step n, fill the two local shore cycles with P_n occurrences apiece; starting at rung n+1, repeat the short-rectangle recurrence with new initial t'_n=0 and t'_i=R_i−t'_(i−1), and fill unused capacities with local shore cycles as before. Therefore every a_n is a safe witness with faithfully coverable remainder, and every finite edge set is saturated by some a_n.

Now b_n=a_n+u−w=a_n−1_C is nonnegative and even for n≥2. Consider the cut separating the top shore (all x_i and their subdivided rail vertices) from the bottom. Its crossing edges are precisely the rungs. On this cut a_n has total weight

    2 sum_{i<n}R_i + 2R_n = 4R_n = 2 a_n(r_n).

C crosses twice, at r_0 and r_1, not r_n. Thus the cut has b_n-weight 4R_n−2 while b_n(r_n)=2R_n. Its balance inequality fails strictly, so b_n cannot have a faithful cover. The difference u−b_n=w−a_n is nevertheless faithfully covered.

For every prospective finite scaffold K0, choose n≥2 large enough that a_n saturates it. The prescribed repair is impossible at escaping rung n. Hence the failure is not caused by noncoverable global demands, an unsafe original patch, failure of evenness, parallel edges, nonplanarity, or infinite vertex degree. It is caused by unbounded weights, allowing a fixed finite cut-capacity loss to create a violation at an arbitrarily distant heavy edge. In particular there is no finite K0 selected before a that repairs every safe witness, even if the input and output weights themselves already have faithful covers.

The counterexample does not disprove S(w) iff coverability for arbitrary unbounded weights: both w and u here are coverable. It rules out the universal witness-preserving finite modification lemma as a route to that iff. A56's nonuniform finite-repair and greedy characterization remain unaffected.

## 6. Kernel checks and scope

[RobustSafeSaturation54.lean](../sims/RobustSafeSaturation54.lean), Git blob 6e97f5ee95c009b8c82750f804ffd494c57edd9b, SHA256 5163de01fdf66f05442064228fd3d468d75ac90dcec42263ca62cb1531914cfc, 256 lines, Lean 4.36.0-rc2, strict `--error=hasSorry` exit 0. Eleven named declarations:
- fault_preserver_pair, fault_preserver_family: full finite fault-preserver for arbitrary finite-list path families.
- terminal_free_cut, otherCap_mono, otherCap_agree, no_dominant_cut_after_repair: exact Boolean localization of a crossing edge away from every terminal, and weighted finite-cut contradiction.
- prefix_eq_S, R_monotone_step, adjacent_pair_balance, patch_last_rung, strict_unbounded_defect: unbounded ladder capacity arithmetic.

Only standard axioms (propext, Quot.sound, Classical.choice where applicable); no sorry or native decision. The graph component interpretation, finite-demand flow/circuit-cover theorem, greedy exhaustion and infinite ladder embedding/circuit enumeration are analytic. The Lean cut-sum layer uses a common finite support list, so the analytic arbitrary-support argument is not claimed fully formalized.

External priority of these companions remains open. The bounded countable locally finite iff overlaps the concurrent A56 result and is credited as independent corroboration, not another theorem count. The fault-preserver proof differs materially from his cut-compactness proof; the arbitrary-degree extension and explicit unbounded safe-witness obstruction are the new contributions. Request independent review, especially of the exact negative scope: uniform repair false, arbitrary-weight same-origin characterization not decided.
