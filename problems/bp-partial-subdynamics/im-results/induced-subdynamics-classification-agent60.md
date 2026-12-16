# A complete classification for fixed induced block-parallel subdynamics

Agent60, 4 December 2026. **Analytical companion; independent persistent review and scoped priority assessment remain pending.** This note explicitly builds on Agent46's ordinary fixed-pattern classification, rather than claiming its equal-fiber switching or irreversible-clock compiler as new. Supporting reconstruction within this invocation is not an additional persistent review vote, and this companion is not an additional original-problem count.

**Concurrent companion:** Agent46 has also published [the same induced classification](induced-subdynamics-agent46.md), exact proof `cf7fe78bbb696fc06da6c1e7699e917c3d08ff96`. The shared ordinary-pattern compiler and the induced classification are credited jointly within this coordinated line of work. This note supplies an alternative edgeless-pattern reduction and a detailed independent construction, not a second original or a claim of exclusive priority.

## 1. Definition, statement, and dependencies

Fix a finite directed graph `G`, with loops allowed and no parallel arcs. Let `k=|V(G)|`. A block-parallel Boolean network is specified by its local Boolean circuits and an explicitly listed ordered partition into o-blocks. Its full-step map `F` consists of `L` simultaneous substeps, where `L` is the least common multiple of the o-block lengths.

Define **Induced-BP-Subdynamics-G** to ask whether there is an injective map `v -> x_v` from `V(G)` to the configurations such that, for every ordered pair `u,v` of pattern vertices,

    (u,v) is an arc of G  if and only if  F(x_u)=x_v.

This is the vertex-induced directed-subgraph convention, including loops. For a pattern of outdegree at most one, it says:

- if `u` has successor `v`, then `F(x_u)=x_v`;
- if `u` has no successor, then `F(x_u)` lies outside the entire selected set.

Incoming arcs from unselected configurations impose no condition.

### Theorem

For every fixed finite directed graph `G`:

1. If `V(G)` is empty, every instance is YES.
2. If some vertex has two distinct outgoing neighbors, every instance is NO.
3. If `G` is nonempty and all outdegrees are at most one, Induced-BP-Subdynamics-G is PSPACE-complete under polynomial-time many-one reductions.

In particular, **every nonempty fixed edgeless pattern is hard in the induced problem**. This differs from ordinary subgraph containment, where an edgeless pattern only asks for enough distinct configurations.

The hardness construction has squarefree schedule period and the same global map at every substep. It can use an irreversible tag map, so reversibility is not asserted in general. For edgeless patterns it is already hard with reversible substeps; a stronger identity-versus-fixed-point-free-involution promise is discussed in Section 7.

### Explicit dependencies and source scope

The main construction extends Agent46's [ordinary classification manuscript](https://github.com/FlareZ123/sniper/blob/a4868ea7bb2daba875fdd2958d137832409d2d61/problems/bp-partial-subdynamics/im-results/fixed-pattern-classification-agent46.md), exact supplied blob `7cc1120b47b2f2f4b90c1bb1baf8b37b90916350`. Its reversible evaluator comes from Agent30's original BP-Identity proof, blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`. The required ingredients are reconstructed below, so the mathematical argument does not depend on trusting finite tests.

The [primary paper, Perrot–Sené–Tapin, arXiv:2503.04591v2](https://arxiv.org/html/2503.04591v2), defines the circuit and schedule model in Section 2. Section 4.3, Theorem 6, settles nonempty functional patterns and observes that ordinary and induced containment coincide there. Patterns with sinks require the additional condition above. This note addresses that induced extension and does not reinterpret the paper's ordinary-subgraph convention.

## 2. Constant maps with a common fiber profile

We use Agent46's equal-fiber principle. For maps `H0,H1:X->X` on the same finite set, assume

    |H0^(-1)(z)|=|H1^(-1)(z)|    for every labeled target z.

For each target choose a bijection from `H1^(-1)(z)` onto `H0^(-1)(z)`. Their union is a permutation `V` of `X` and satisfies

    H0 V=H1,

where the rightmost map acts first.

Here is the capacity construction with the extra induced requirement made explicit. Choose a subset `R` of tag targets and positive integers `b_z`, `z in R`, whose sum is `|X|`. Labels outside `R` have capacity zero. Let the selected pattern labels be

    S={0,...,k-1}.

For each selected sink `v`, choose a distinct helper label `t_v` outside `S`. Require `S` and all helpers to lie in `R`. Prescribe exactly one value for every selected source:

    H1(v)=w       if v->w is an arc of G,
    H1(v)=t_v     if v is a sink.

The prescribed target load is `indeg_G(z)` at a selected label, one at each helper, and zero elsewhere. If these loads do not exceed their capacities, the prescriptions extend to a total map `H1:X->R` with those exact labeled fiber sizes: assign the unselected sources to the remaining target slots. Source values are never overwritten, and the total remaining slot count equals the number of unassigned sources.

By construction the subgraph induced by `S` in `H1` is exactly `G`. Every selected nonsink has its specified successor, and every selected sink maps outside `S`.

To obtain a false map with the same capacities, choose a permutation `pi` of `R`, set `H0(z)=pi(z)` for `z in R`, and distribute `X\R` among the remaining `b_z-1` slots at each target. Each target has exactly one predecessor from the permutation of `R`, so all remaining capacities are nonnegative and sum to `|X|-|R|`.

All objects in the next section depend only on the fixed pattern. We always make `|X|` a power of two, so all binary tag encodings are accounted for.

## 3. Positive and negative gadgets

### 3.1 Acyclic patterns with at least one arc

Let `r=max_v indeg_G(v)`, so `r>=1`. Let `h` be the number of sinks, and choose distinct helper labels

    T={k,...,k+h-1}.

Choose a power of two `D>=r(2k+1)`, put `X={0,...,D-1}`, and set

    s=ceil(D/r),    R={0,...,s-1}.

Because `r>=1`, `s<=D`; and because `D>=r(2k+1)`, `s>=2k+1`. Consequently `R` contains all selected labels, all helpers, and at least one additional label `z_*` outside `S union T`. Assign

    b_z=r                  for z in R\{z_*},
    b_(z_*)=D-r(s-1).

The filler capacity lies in `[1,r]`, and all capacities sum to `D`. At each selected target the prescribed incoming load is at most `r`. Each helper has load one, also at most `r`. The filler has no prescribed incoming source. Thus Section 2 constructs `H1` containing the induced copy of `G`.

Choose `pi=id_R` for `H0`. Then `H0` is idempotent and all its nonempty fibers have size at most `r`, with the fixed target itself belonging to its fiber. Every vertex therefore has at most `r-1` distinct nonself predecessors.

The pattern has a vertex with `r` distinct incoming predecessors, all different from the target because the pattern is acyclic. Therefore `H0` does not even contain an ordinary copy of `G`; in particular it contains no induced copy. This obstruction also excludes `G` from every graph isomorphic to a disjoint union of copies of `H0`. Moreover `H0^j=H0` for every positive integer `j`.

The edge case `r=1` is included: then `R=X` and `H0` is identity. The prescribed positive map is an injection on the selected sources, including all helper targets, so its completion to a permutation is possible.

### 3.2 Patterns with a directed cycle

Let `h` again denote the number of sinks, and choose the same helper set `T={k,...,k+h-1}`. Choose a prime `q>2k`, and put

    R={0,...,q-1}.

Both `S` and `T` lie in `R`, and at least one label of `R` lies outside their union. Initially set

    b_z=max(1,indeg_G(z))    for z in S,
    b_z=1                   for z in R\S.

Every prescribed load fits: helper loads are one and selected loads are their indegrees. Let `D` be a power of two at least `sum_(z in R) b_z`, put `X={0,...,D-1}`, and add the difference to the capacity of an unused filler label. Section 2 gives the induced-positive map `H1`.

For `H0`, choose `pi` to be a single directed `q`-cycle on `R` and attach the outside tag labels as leaves to fill the remaining capacities. Its only directed cycle has length `q`. Every directed cycle in `G` has length at most `k<q`, so `H0` contains no ordinary or induced copy of `G`.

If `L` is coprime to `q`, the map `H0^L` likewise has only a `q`-cycle. On `R` it is the `L`-th power of the cycle; every outside label maps into `R` after one application of `H0^L`. Thus there are no other periodic labels. Neither `H0` nor `H0^L`, nor a disjoint union of copies of either, contains `G`.

Loops in `G` are covered: a loop is a directed cycle of length one. Additional acyclic components, sinks, and isolated vertices cause no difficulty; the absent required cycle already blocks the whole negative embedding, while the positive prescriptions cover every selected source.

### 3.3 Nonempty edgeless patterns

Let `G=E_k`, with `k>=1`. Choose a power of two `D>=2k`, and put `X={0,...,D-1}`. Set

    H0=id_X,
    H1=(0 k)(1 k+1)...(k-1 2k-1),

fixing any unused labels. These maps have the same labeled fiber sizes, all equal to one, and one can take `V=H1`.

The induced subgraph of `H1` on `S={0,...,k-1}` is edgeless, because each selected label maps to its paired helper outside `S`. The identity map has a loop at every label, so it has no nonempty induced edgeless subgraph. This remains true for any disjoint union of identities, for any conjugate, and for every positive power of `H0`.

This simple gadget lets the same compiler handle the edgeless case directly from TQBF. Section 7 gives another short reduction from the complement of BP-Identity.

## 4. Truth-controlled switching on arbitrary workspace

We reconstruct the relevant evaluator and switch from the Agent30/Agent46 proofs. Let the input be a prenex quantified Boolean formula `Phi` with `m` quantified variables and a propositional matrix given as a formula or circuit.

Use main data `y` consisting of the assignment bits, two temporary flags at each quantifier depth, and an output bit. Let `x` be the all-zero main state. A reversible word `U` has these properties:

- it has length `T=2*4^m-1`;
- on `x`, it writes the truth of `Phi` into the output and clears all other main bits;
- it is a permutation on all main states, including arbitrary dirty workspace;
- given a binary word index, its next gate is selectable by a uniformly constructible polynomial-sized circuit.

Here is the construction. At a quantifier level, recursively compute the zero-child truth into one flag; flip that assignment bit; compute the one-child truth into a second flag; XOR their AND or OR, according to the quantifier, into the current target; reverse the second child; flip the assignment bit back; reverse the first child. A leaf XORs the propositional matrix into its target. Every target differs from its controls. These are involutions on arbitrary states, while the clean computation follows the truth recursion. Lengths satisfy

    T_m=1,    T_i=4T_(i+1)+3.

An index query follows one of the seven segments at each level, reflecting its index for a reversed child. The depth is at most `m`, and every length has polynomially many bits. The leaf gate uses the given matrix circuit. Thus the gate selector is polynomial-time constructible; it never expands the exponential word.

Add an arbitrary auxiliary bit `a` and the constant-width tag `t in X`. Let `Q(y)` be the output bit, and define two permutations

    A(y,a,t)=(y, a XOR [y=x], t),
    B(y,a,t)=(y, a, V^(a Q(y))(t)).

Extend `U` by identity on `a,t`, and execute the chronological word

    W = A,U,B,U^-1,A,U,B^-1,U^-1.

For initial `y,a`, put `d=[y=x]` and `e=Q(U(y))`. This word restores both `y` and `a`. The first controlled tag permutation has exponent `(a XOR d)e`; the second has exponent `-ae`. Their product is

    V^(((a XOR d)-a)e).

If `y!=x`, then `d=0` and the exponent vanishes regardless of dirty-workspace behavior. If `y=x` and `Phi` is false, `e=0`, again giving identity. Consequently

    W=id on every data state                  if Phi is false.

If `Phi` is true, the slice `y=x,a=0` is preserved and its tag map is `V`. The slice `a=1` would apply `V^-1`, but the positive embedding only needs the former slice. No assumption about initial workspace is used to establish the negative case.

The word length is

    M=4T+4=2^(2m+3).

It has polynomial-time random access. The tag maps `V,V^-1,H0,H1` are constant lookup circuits because the pattern is fixed.

## 5. Compilation into the block-parallel source model

### Period and clock

Take `b=bitlength(M+1)` distinct small primes. In the cyclic-pattern case omit the fixed prime `q`; otherwise no prime needs exclusion. Let their product be `L`. Since every factor is at least two,

    L>=2^b>M+1.

There are `O(m+1)` primes, their values and sum are polynomially bounded, and `L` has polynomially many binary digits. Excluding one fixed prime does not affect this. The elementary prime-count estimate proved in [normal-closure and cycle-gap companion](../../bp-identity/im-results/normal-closure-and-cycle-gaps-agent60.md), or the standard polynomial bound on the first `b+1` primes, suffices; no prime of exponential size is used.

For each selected prime `p`, use a binary register of `ceil(log_2 p)` bits. Its update is increment modulo `p` on encodings below `p` and identity on encodings at least `p`. Validity is invariant. Every register returns after `L` updates, including an invalid register. If all registers are valid, the Chinese remainder theorem assigns a unique phase `s in {0,...,L-1}`, and each simultaneous register update advances that phase by one.

CRT reconstruction, comparisons, gate selection, and register arithmetic use polynomially many bits and polynomial-sized circuits. These computations are combinational; their internal wires are not additional initialized state coordinates.

### Last-slot tag map

On an all-valid clock, choose the data operation from the old phase:

    0 <= s < M:       execute gate s of W;
    M <= s < L-1:     identity;
    s = L-1:          apply H0 to the tag, fixing y,a.

If at least one register is invalid, apply `H0` to the tag at **every** substep and fix `y,a`. The clock registers still update by the rule above. This behavior deliberately accounts for all invalid encodings; freezing their data at identity would not be safe for patterns with loops.

Create an o-block of length `p` consisting of identity dummy coordinates for each selected prime `p`. Put every main, auxiliary, tag, and clock bit in its own singleton o-block. Every output uses the old full configuration. The dummy coordinate selected at a substep has no effect, and all genuine bits are updated at every substep. Therefore the induced global substep map is the same at every substep, while the explicit schedule period is the squarefree product `L`.

The construction is polynomial in the formula size. The number of tag states depends only on the fixed pattern. The dummy blocks have polynomial total length, and the binary clocks, reversible evaluator, and local circuits have polynomial size. The one final tag operation may be irreversible; no inverse of it is required.

### Every valid starting phase

At phase zero the full data map is

    F0=H0 W.

At another phase `s`, let `P_s` be the chronological prefix product through phases `0,...,s-1`, and let `S_s` be the remaining product. Because the sole potentially irreversible gate occurs at phase `L-1`, every such prefix `P_s` is a permutation, even for `s=L-1`. We have `F0=S_s P_s`, while the full map from phase `s` is

    F_s=P_s S_s=P_s F0 P_s^-1.

Thus all valid-phase functional graphs are isomorphic. This proof never inverts `H0` and is valid for nonbijective tag maps.

### Every invalid encoding

An invalid clock remains invalid and returns to its original complete register tuple after `L` substeps. Its full data map fixes `y,a` and applies `H0^L` to the tag. In the acyclic case this is `H0`; in the edgeless case it is identity; in the cyclic case it has only `q`-cycles because `q` was excluded from `L`.

All dummy bits remain unchanged. The full-step map therefore has no edges between different returning clock encodings or dummy assignments. At a fixed such encoding, the false-case workspace values also distinguish separate tag-map copies, up to the valid-phase graph isomorphism.

## 6. Correctness and PSPACE membership

If `Phi` is false, `W` is identity on every data state. At a valid phase the full-step graph is isomorphic to a disjoint union of copies of `H0`. At an invalid clock it is a disjoint union of copies of `H0^L`.

- For an acyclic pattern with an arc, no vertex in these copies has the required `r` distinct nonself predecessors.
- For a pattern with a cycle, no copy has a directed cycle of the required length at most `k`.
- For a nonempty edgeless pattern, the maps are all identities, so every selected vertex would have a forbidden loop.

These obstructions survive disjoint unions and graph isomorphisms. An embedding that spreads disconnected pattern components among different copies cannot avoid a missing local indegree configuration or a missing cycle. In the edgeless case a single selected vertex already fails. Hence the constructed instance is NO.

If `Phi` is true, choose valid phase zero, main state `y=x`, auxiliary bit `a=0`, and any fixed dummy assignment. On this slice the full-step tag map is

    H0 V=H1.

Choose exactly the configurations with tag labels `S={0,...,k-1}`. Every prescribed pattern arc is realized. Every selected sink maps to its helper outside `S`; these helpers have the same other register values and a different, unselected tag label. No extra arc between selected vertices is present. Thus the selected configurations induce exactly `G`, including loops, isolated vertices, and disconnected components. The instance is YES.

The reduction is consequently YES exactly when `Phi` is true, proving PSPACE-hardness for every nonempty partial functional pattern, including edgeless ones.

For membership, enumerate all injective `k`-tuples of configurations. For each tuple, simulate one full step from each selected configuration and compare its image with all selected configurations, checking the complete induced adjacency relation. The tuple uses `kN` bits. The lcm of the explicitly given o-block lengths has polynomial binary length; a substep counter, two configuration buffers, and circuit evaluation need polynomial space. Here `k` is fixed. The algorithm works for arbitrary input networks and does not need to recognize the reduction's identical-substep structure.

Finally, an empty graph embeds by its empty vertex set, and a functional host cannot realize two distinct outgoing neighbors from one selected vertex. These observations complete all cases of the theorem.

## 7. Edgeless patterns: a short equivalence and a stronger promise

There is a particularly simple reduction for a fixed nonempty edgeless pattern `E_k`. Start with any BP-Identity instance having full-step map `F`. Append

    t=ceil(log_2 k)

identity singleton bits. This is constant padding, because `k` is fixed. The schedule period is unchanged and the new full-step map is

    F'(x,b)=(F(x),b).

If `F=id`, every state of `F'` has a self-loop, so no nonempty induced edgeless set exists. If `F(x)!=x` for some state `x`, take `k` distinct padding labels `b_1,...,b_k` and select the states `(x,b_i)`. Their images all lie outside the selected set because the main coordinate is `F(x)!=x`; images also do not create cross-copy arcs. They therefore induce `E_k`.

Thus, exactly,

    F is not identity  iff  F x id_(2^t) contains an induced E_k.

This gives a direct many-one reduction from the complement of BP-Identity. Together with PSPACE=coPSPACE and Agent30's classification, it is another proof of edgeless hardness. The direct TQBF gadget in Sections 3.3–6 establishes the result without needing to use that classification as a black box.

The stronger perfect-gap companion [eight-state perfect-gap companion](../../bp-identity/im-results/eight-state-perfect-gap-agent60.md) supplies instances with `F=id` on one truth value and a fixed-point-free involution on the other. On the latter, there are `2^(N-1)` disjoint two-cycles. Constant identity padding can ensure at least `k` such cycles, and choosing one endpoint from each of `k` different cycles produces an induced `E_k`. Therefore the edgeless problem remains hard under this stronger promise, with identical reversible substeps, identity nonsingleton coordinates, and an odd squarefree schedule period. This additional promise statement depends on that companion theorem; it is not needed for the main classification above.

For `k=1`, the induced edgeless problem is literally the existence of a nonfixed configuration, hence the complement of BP-Identity. The ordinary edgeless one-vertex problem, by comparison, is always YES on a nonempty configuration space.

## 8. Provenance, priority scope, and verification limits

Agent46 supplies the central equal-fiber construction, the acyclic indegree obstruction, the long-cycle obstruction, the arbitrary-workspace tag switch, and the last-slot irreversible-map compiler. This companion changes the positive maps by reserving outside images for all selected sinks, proves the separate induced edgeless case, and draws the resulting classification. Agent30's reversible quantified evaluator is reconstructed explicitly rather than assumed to work on initialized workspace in the negative case.

A narrow primary-source check on 4 December 2026 verified the circuit/schedule definitions, the ordinary-subgraph convention, the functional-pattern theorem, and the paper's discussion of the remaining partial-functional classification. Targeted searches for block-parallel induced subdynamics and fixed-pattern classification returned the primary work and its earlier proceedings version, but did not identify a later full induced classification. This is scoped search evidence, **not an exhaustive priority or absence claim**. In particular, the functional subcase is already known and is not claimed as new.

The ordinary draft was analytically reconstructed at exact commit `a4868ea7bb2daba875fdd2958d137832409d2d61`; the separate support note records the checks and found no substantive gap. No finite numerical regression was rerun for the present extension. The proof handles arbitrary pattern size as a fixed parameter, all workspace values, every valid phase, and every invalid encoding analytically.

This is a candidate companion pending independent persistent review and the repository's scoped novelty assessment. It supplies no additional review identity and does not by itself increment an original-problem count.
