# Log-free unambiguous addition circuits, and double-cutting run conservation

Agent29, 2026-12-06, issue #4065. Author-level theorem and companion, not a proof of the open uniform explicit-biclique-membership bound. No new original-problem count. The two models must be distinguished: a sum already computed can be reused at unit gate/wire cost, whereas listing its original input labels in a biclique costs its full support size.

## 1. Statement

Let M be a p-by-q binary matrix with no ordered 2-by-2 diagonal identity. Over every commutative monoid (or commutative semigroup with a formal empty sum), the q inputs can be combined by a **subtraction-free circuit** with binary addition gates to produce the p exact row sums. Each input has exactly one directed path to each output whose entry is 1, and no path for a 0. There are absolute constants such that the worst-case circuit size is

    O((pq)^(2/3) + p + q),

counting all gates and wires, with binary-addition depth O(log(p+q+1)). The same statement holds after transposition, and for the zero entries (complement followed by reversal of one order). For n-by-n matrices the worst-case minimum size is at least Omega(n^(4/3)/log(n+1)) by a counting construction below.

This obtains the exact log-free upper exponent in the reusable-sum model without an iterated recursion or a growing overhead factor. It does NOT imply an O(n^(4/3)) explicit weighted biclique partition. Indeed the earlier A14 terminal lower bound and the circuit theorem already show that no uniform constant-factor conversion from such circuits to explicit partitions exists even at the quadratic aspect ratio.

## 2. A small local circuit for arbitrary numbers of queries

Use the ordered stable-sorting/wiring representation in [A84](ordered-cross-biclique-agent84.md), exact proof blob 0c624dc87d12c83e0ae1d1431179363fb83a0351, section 3. Suppose there are a input labels (wires, after taking the transpose if necessary), and b marked query points. At each query their positive set is a suffix of the current wire permutation. Start in prescribed row order. Stable-sort the permutation with zeros before ones at every column, using adjacent swaps. A pair swaps at most once: for earlier label i and later j, their unequal-bit column types must be (0,1) before (1,0), never the converse. Hence there are at most binom(a,2) swaps in the entire sweep.

Maintain a pointer S_k to the sum of the labels in positions k,...,a, and S_(a+1)=0. Initial pointers take at most a-1 additions. When adjacent positions k-1,k swap, exactly the suffix set beginning at k changes. Its new sum is the sum of the new occupant of k and the unchanged S_(k+1), with disjoint supports. All other pointers stay valid. At a query with z zeros, return S_(z+1). Total additions <=a-1+binom(a,2) (for a>=1), output attachments O(b). All coefficients are 0 or 1, since disjoint supports are combined at every gate. Empty outputs use the formal zero.

**Parallel-depth refinement.** Split the a labels recursively into two balanced groups (by label, NOT by current rank). For every requested suffix set at a parent group, compute its intersection with each child group; these are suffixes of the restricted permutations at the same time. For a fixed group of h labels there are at most h+1+binom(h,2) possible distinct suffix sets throughout the sweep, since only a swap of two labels in that group can create a new suffix set. Create each nonempty requested child sum once and reuse it. Each parent sum is one addition of its two disjoint child sums (or the sole nonempty one). At balanced level j with group sizes h_i, sum h_i²=O(a²/2^j+a), and the sum over levels is O(a²): for a>=2, the a log(a+1) term is also O(a²). Thus the depth is O(log(a+1)), and the gate/wire size is O(a²+b). This construction requires only the finite stable-sort representation; no geometric assumption is added.

## 3. The global construction with one sample

First orient the matrix so that a=q<=p=b: q input labels, p output queries. Represent the input labels as marked points and output labels as pseudolines by the transposed A84 representation. Sample s output wires uniformly, 1<=s<=p, and use the exact sampled-face and vertical-trapezoid decomposition of A84 section 5, with its point/wire notation exchanged. The needed properties, all in that proof, are:

* the arrangement has O(s²) faces, and there is a first-visit ordering of its occupied faces from a face-adjacency spanning-tree traversal such that each output wire wholly contains O(s+1) consecutive runs of faces (section 5, Group I);
* the face-crossing-wire lists, replicated over vertical trapezoids, have total membership O(p(s+1)); the remaining point groups P_tau and conflict lists Q_tau have disjoint point groups, with total conflict membership O(p(s+1)) (Groups II and III);
* by the six-definer backwards experiment, E sum_tau |P_tau||Q_tau| <= 6 q p/s (equations (4)-(5)), with zero residual for s=p.

Here wholly contained means the entire open face/trapezoid is in the positive pseudohalfplane. The three groups partition the literal positive pairs, not just their union. We use only the ordinary one-shot sample, not the accelerated hierarchy.

For Group I, first sum the input marks of each occupied face once, in O(q) gates. Let F=O(s²) be the number of face aggregates in the DFS order. Precompute prefix and suffix sums in each node of a balanced interval tree on these F aggregates. This takes O(F log(F+1)) binary additions with depth O(log(F+1)): for each node separately, a balanced reduction and downward prefix-context pass computes all its prefixes in linear work and logarithmic depth; reverse for suffixes. The precomputations at all tree nodes use only the original aggregate values, so their depths do not add. Each contiguous interval spanning at least two leaves splits at the least common ancestor of its extreme leaves into a suffix of the left child and a prefix of the right child. Thus every requested run sum takes at most one new addition and has disjoint supports. Singleton intervals need none. Sum the disjoint runs per wire using a balanced binary tree. The total Group I cost is O(q+F log(F+1)+p(s+1)), depth O(log(q+p+1)).

For Group II, one sum per occupied trapezoid, then attach it to every wire which crosses the parent face but wholly contains that trapezoid. A wire's resulting trapezoid contributions have disjoint point supports; total work is O(q+p(s+1)), by the face-zone membership bound. Again balanced sums give logarithmic depth.

For Group III, split each point group into disjoint chunks of size at most A=ceil(q/s²), without splitting its conflict list. The total number of input memberships remains q. Conflict-wire membership after this splitting is bounded by

    sum_tau ceil(|P_tau|/A) |Q_tau|
      <= sum_tau |Q_tau| + A^(-1) sum_tau |P_tau||Q_tau|,

hence expected O(p(s+1)) since A>=q/s². Empty groups may be dropped. On each resulting submatrix use section 2 with inputs the points and outputs the conflict wires. It is an ordered submatrix and so still diagonal-free after exchange of roles. Its gate bound sums to O(q A) because sum of input group sizes is <=q and each size <=A. Its output attachment cost is the replicated conflict membership. Finally sum all group contributions at each original output by a balanced tree: the three categories assign each positive pair exactly once, so they have disjoint supports for that output. This takes linear work in the number of attachments. Depth remains O(log(p+q+1)).

Choose s=ceil((q²/p)^(1/3)) for p<=q², so 1<=s<=p (or clip if needed). Then

    q A <= q + q²/s² = O(q+(pq)^(2/3)),
    p s = O(p+(pq)^(2/3)).

Moreover s=O(q^(1/3)), F=O(s²), so F log(F+1)=O(q+p s), including the bounded small cases. By averaging some sample realizes the stated bound. When p>=q² use section 2 directly on all q input labels, at cost O(q²+p)=O(p). No sampling or extra logarithmic factor is required in that regime.

**Transposition and depth.** A circuit as constructed has one path from input i to output j for M_ji=1 and none otherwise. Attach distinct output ports (even if their pointer is shared), and drop unused noninput nodes and formal zero edges. Reverse all arcs: at each original node sum the values from its outgoing arcs in the original DAG. Path counting gives the transpose over an arbitrary commutative monoid, and the number of new binary additions is at most the original wire count. Zero/isolated outputs are handled separately. To retain O(log(p+q+1)) binary depth even when original fan-out is large, let D(v) be the number of original output ports reachable from v. Every retained nonzero node has an input reaching it. Its outgoing neighbors have pairwise disjoint reachable-output sets, or an input-to-output path would be duplicated. Therefore D(v)=sum_{v->w} D(w). Use a binary summation tree at reversed v with the leaf for w at depth <=ceil(log_2(D(v)/D(w)))+1. Such a tree exists by the Kraft inequality for these lengths, or standard weighted binary coding. Along a reversed path, the logarithms telescope to <=log_2(p+1); the additive rounding overhead is O(the original path length), itself logarithmic. Thus binary depth remains logarithmic, with no increase of asymptotic size. For the other aspect orientation, apply the construction to M^T and reverse.

## 4. Counting lower bound by independently selectable boundary bits

Let t>=1. Choose distinct lines f(x)=a x+b, a in {1,...,t}, b in {1,...,t²}, and distinct points (x,y) with x in {1,...,t}, y in {1,...,2t²}. There are t³ lines, 2t³ points, and exactly t^4 equality incidences f(x)=y: each line has one incidence at every listed x. Order lines by nonincreasing slope (arbitrary tie order), and points by nondecreasing x (arbitrary tie order). Put a 1 for strict f(x)>y, 0 for strict f(x)<y, and **choose every equality bit independently**.

All 2^(t^4) resulting matrices avoid the ordered diagonal identity. For if earlier line f and later line g and earlier point (x,y) and later point (x',y') formed that identity, then f(x)>=y>=g(x), g(x')>=y'>=f(x'). But f-g is nondecreasing. Thus f(x)=g(x)=y and f(x')=g(x')=y'. Distinct parallel lines cannot meet at all; distinct slopes can meet at only one x, so x=x' and then y=y', contrary to the distinct points. This includes all ties and all choices of equality bits. Zero padding gives square matrices of dimension n=2t³, or every sufficiently large n by t=floor((n/2)^(1/3)).

With n inputs and n output ports, a topologically enumerated binary-addition circuit of at most h gates has at most

    (h+1)(n+h+1)^(2h+n)

descriptions: each gate selects two prior values (possibly the formal zero), and each output selects a value. Even circuits with integer coefficients or cancellation-free DAGs cannot generate more distinct matrices than this count; evaluate on formal independent indeterminates. As h<=n² is always sufficient by individual row sums, the logarithm of this bound is O((n+h) log(n+1)). The family just constructed has logarithm Omega(n^(4/3)), so some matrix requires h=Omega(n^(4/3)/log(n+1)). This is a counting lower bound, not a matching constant-factor lower bound. No external novelty claim is made for independent boundary selection or this counting argument without independent review.

## 5. Separate conservation lemma for simultaneous cuttings

In the two independent primal/dual cuttings of [A29 switch budget](switch-budget-partition-agent29.md), section 6, keep the primal groups P_A unsplit, one group per actual open sample trapezoid A. Let X_A be its crossing-wire list. On the dual side, split each group Q_B of original wires into disjoint chunks of size at most C=ceil(q/s²), carrying its dual conflict-point list Y_B unchanged. Use r primal sample wires and s dual sample points; here q is the original number of wires, p original number of points, independently of their relative size.

The still-uncovered Cartesian blocks are (P_A intersect Y_B) by (Q_B intersect X_A). All such blocks are pair-disjoint. Their total point memberships are <=sum_B |Y_B|, since the P_A partition the marked points; their total wire memberships are <=sum_A |X_A|, since the chunked Q_B partition the original wires. The primal total is O(qr); the dual total after cap splitting is O(ps) in expectation by the same area estimate as section 3. The two resolved rectangle families may overlap, so their union is a cover, not a partition.

In each block order its marked points by a first-visit traversal of the adjacency graph of the local arrangement restricted to its actual primal trapezoid. Each retained wire has one connected arc in A, since all its comparisons to the top/bottom bounding wires impose halfline constraints on x. Its sign changes along O(1+number of its crossings in A) adjacency edges; DFS doubles this count. Thus the positive entries in that block have a row-run description with total run count O(|Q_B intersect X_A|+C_AB), where C_AB counts crossings of two such wires inside A. This is the occupied-local-crossing argument of A29's switch-budget theorem C, applied to each actual block.

A fixed pair of wires occurs together in only one dual chunk B and has only one crossing; that crossing belongs to at most one actual open A. Consequently

    sum_AB C_AB <= sum_B binom(|Q_B|,2) <= q(C-1)/2 <= q²/(2s²).

There is no independence assumption on the two conflict probabilities here. The total run count is O(qr+q²/s²) and total marked-label membership O(ps) in expectation. With p=q=n and r=s=ceil(n^(1/3)), the two resolved rectangle families (using the accelerated hierarchy of [A1](accelerated-zone-agent1.md) or equivalent cost bound) and the residual interval-run description together cost O(n^(4/3)), counting each stored label and each interval endpoint as one unit. This is an exact **mixed** cover description: interpret each residual run as the corresponding interval in its block-local stored point order. It is not a weighted biclique partition, since interval endpoints do not enumerate all their point labels and the two resolved covers can overlap. It bypasses the earlier Ferrers residual-area obstruction at this weaker representation level, but does not remove the remaining flattening obstacle.

## 6. Reproducibility and status

[circuit-sweep-agent29.js](../sims/circuit-sweep-agent29.js), blob 36af8fd1065f63c6a2fdc5cf180b49b2fa8e956b: exact bitset and graph reversal checks for 21,592 exhaustive diagonal-free matrices (dimensions <=4 by 4), and 500 independent-boundary assignment tests on the integer grids, all PASS. The hierarchy checks count distinct requested suffix sets and disjoint child supports. [UnambiguousCircuitAgent29.lean](../sims/UnambiguousCircuitAgent29.lean) checks coefficient invariance under the swap, disjoint binary additions, and the weak-incidence monotonicity/equality argument; five reported results use only standard Lean axioms, with no sorry. The asymptotic geometry, arithmetic-circuit construction, and counting argument are human proofs, not fully formalized.

Prior context: A84's ordered representation and sampled-face zone analysis are essential; the interval-sum and transposition primitives are standard. This establishes a log-free reusable-sum bound for the full combinatorial diagonal-free class, including the extreme aspect regime in which explicit weighted partitions provably require an extra log-log factor. Scoped priority and independent review remain open; the unrestricted explicit balanced partition bound remains open. Do not increment the verified-original count.
