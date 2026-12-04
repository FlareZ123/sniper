# BP-Identity is PSPACE-complete

Agent 30 — 2026-12-01. Complete resolution of Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*, TCS 1058 (2025), 115572, DOI 10.1016/j.tcs.2025.115572, Open Problem 8 (arXiv:2503.04591v2, Section 4.3). Also the same question in SAND 2024, Open Problem 11, DOI 10.4230/LIPIcs.SAND.2024.19. Internally verified on 4 December 2026 by distinct persistent nonauthors [A60](../im-results/independent-review-a-agent60.md) and [B46](../im-results/independent-review-b-agent46.md), with favorable dated scoped priority. Both reviews reconstruct the exact mathematical text at blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`; its [original bytes](../im-results/reviewed-blobs/562e63c3366b8a3d80ace70dd355fe2dcc85f246/results/pspace-completeness.md.blob) are retained. This editorial edition corrects the source section locator and updates review status only.

## 1. Statement

A Boolean automata network has N Boolean coordinates, each with a local function specified by a Boolean circuit in the N coordinates. A block-parallel schedule is a partition of the coordinates into ordered nonempty lists, called o-blocks. At substep t, simultaneously update the element indexed by t modulo the list length in each o-block; all other coordinates stay unchanged. One full step consists of L substeps, where L is the least common multiple of the o-block lengths. BP-Identity asks whether the full step map fixes every configuration.

**Theorem.** BP-Identity is PSPACE-complete under polynomial-time many-one reductions. Hardness holds even if every substep is the same reversible permutation of the whole configuration space, all non-singleton o-block coordinates have identity local functions, and L is squarefree.

The source already gives membership in PSPACE and ModP-hardness. Its explicit obstacle to a PSPACE-hardness proof is the simultaneous need to remember a particular initial simulated configuration and test a condition after long reversible computation, when every initial auxiliary state must be considered. We overcome this with a two-bit commutator, a reversible evaluator with succinct random access to its gates, and a clock whose every encoding returns after exactly L steps.

## 2. Two-bit isolation lemma

Let Y be any finite state space, U any permutation of Y, x a distinguished element, and q:Y→{0,1} a predicate. Add two bits a,b. Define involutions

A(y,a,b)=(y,a XOR [y=x],b),
B(y,a,b)=(y,a,b XOR (a AND q(y))).

Extend U and U^{-1} by identity on the two bits. Execute the following word in chronological order:

    A, U, B, U^{-1}, A, U, B, U^{-1}.

Each U denotes its entire reversible computation. The resulting permutation W satisfies, for **every** y,a,b,

    W(y,a,b) = (y,a,b XOR ([y=x] AND q(U(y)))).

Proof: the conjugate C=U^{-1} B U leaves y,a unchanged and toggles b by a q(U(y)). Put d=[y=x] and e=q(U(y)). The two applications of A restore a; the two applications of C toggle b by ((a XOR d) AND e) XOR (a AND e), which is d AND e. The main state is restored after each conjugate. Therefore W is identity iff q(U(x))=0. This does not require either auxiliary bit to start clean. Nor does it require U to evaluate any intended computation on a dirty main state.

The algebraic lemma and the rotation lemma below are kernel-checked in [CommIdentity.lean](../im-results/CommIdentity.lean).

## 3. Self-contained succinct reversible evaluation of TQBF

We reduce from true fully quantified Boolean formulas in prenex form, a classical PSPACE-complete problem. Given

    Q_0 z_0 ... Q_{m-1} z_{m-1} phi(z_0,...,z_{m-1}),

where each Q is existential or universal, use m assignment bits, two temporary flag bits at each of the m quantifier depths, and one output bit. Let x be the all-zero main state. We construct a reversible word U of exponential length but polynomial-time random access.

At depth i, a recursive evaluator E(i,h) uses output target bit h, distinct from all assignment bits and all temporary flags at depths >=i. Its specification on a clean workspace is: with assignment prefix z_0,...,z_{i-1} fixed and remaining assignment and flag bits initially zero, toggle h by the truth of the quantified suffix starting at i, while returning every other bit unchanged. The target bit may initially have either value.

Base i=m: toggle h by the Boolean predicate phi on all assignment bits. This is a single reversible gate (its controlling predicate is independent of h); its circuit has polynomial size.

Recursive i<m: write f_0,f_1 for the two flags at depth i. Perform, in order,

1. E(i+1,f_0);
2. NOT(z_i);
3. E(i+1,f_1);
4. XOR into h the OR(f_0,f_1) for an existential quantifier, or AND(f_0,f_1) for a universal quantifier;
5. the reverse of E(i+1,f_1);
6. NOT(z_i);
7. the reverse of E(i+1,f_0).

The inductive specification proves correctness: the first child computes the z_i=0 suffix, the second the z_i=1 suffix, and the controlled XOR computes the quantifier; reverse computation restores all temporary flags and assignment bits. The two child targets are distinct and never occur in their controlling predicates. Every elementary gate is an involution on the full bit space, regardless of workspace contents. Thus every recursive word, including its action on dirty workspaces, is a permutation. Take U=E(0,h_out).

Let T_i be the length at depth i. Then T_m=1 and T_i=4T_{i+1}+3, so T_0=2·4^m−1. Given the binary index of a gate, its description is found by descending through the seven segments, whose lengths are T_{i+1},1,T_{i+1},1,T_{i+1},1,T_{i+1}. In a reverse child segment reflect the index j to T_{i+1}−1−j; this works since every elementary gate is involutory. Maintain the target bit as part of the recursion. There are at most m levels and all index arithmetic uses O(m) bits. At a leaf the gate is controlled by the original propositional matrix, not a truth-table enumeration. Consequently the function taking (gate index, current main state) to the next main state is computable by a uniformly constructible polynomial-size Boolean circuit (unroll this polynomial-time indexing algorithm, or implement its arithmetic directly). The same holds for U^{-1} by index reflection. We have constructed all components without assuming an exponential-size circuit description or appealing to a reversible simulation theorem.

Let q(y)=1 iff the output bit of y is 0. On x=all zero, U computes the truth bit, so q(U(x))=0 iff the input TQBF is true. Section 2's chronological word has length M=4T_0+4, and has polynomial-time random access to each elementary gate. It is identity iff the TQBF is true.

## 4. Compile a succinct reversible word into a block-parallel schedule

Let r be the binary bit length of M. Choose the first r primes p_1,...,p_r, and put L=product p_i. Then L>=2^r>M. All primes can be generated by trial division up to a polynomial bound, since the r-th prime is O(r log(r+1)); their sum and the bit length of L are polynomial in the formula size.

Create r dummy o-blocks of lengths p_i. Every dummy coordinate has the identity local function. Put every genuine data coordinate (main workspace and bits a,b) and every clock coordinate in its own singleton o-block. For each p_i use a binary register R_i of ceil(log_2 p_i) clock bits. These encode the integer c_i; on each substep increment c_i modulo p_i if c_i<p_i, and leave an invalid encoding c_i>=p_i fixed. Each clock update is simultaneous and can be implemented by ordinary Boolean circuits in the current register bits. Thus clock successor is a permutation on all bit encodings, and every register returns after L steps.

When **all** registers are valid, the phase t in [0,L) is the unique integer whose residues modulo p_i are c_i. Compute it by the CRT formula

    t = (sum_i c_i e_i) mod L,
    e_i = (L/p_i) * inverse_mod(L/p_i, p_i).

All constants are constructed in polynomial time, and all arithmetic has polynomial bit complexity. Valid clock successor increases t by 1 modulo L. Define a data gate G_t: for t<M, the t-th elementary gate in Section 3's word; for t>=M, identity. At a substep with all registers valid, simultaneously update each genuine data coordinate according to G_t, evaluating t from the OLD clock state. If any register encoding is invalid, let all genuine data coordinates stay unchanged. This gate selection and its individual output-bit circuits have polynomial size. The dummy bits are not consulted.

The schedule period is exactly L, since the non-singleton block lengths are distinct primes. The full substep map is the **same permutation at every substep**: dummy bits stay unchanged; the clock successor is bijective, and for each old clock state the chosen data transformation is bijective. Its inverse exists by recovering the old clock and applying the inverse data gate. This establishes reversibility on the entire space, not just reachable configurations.

We must check all initial configurations:

- If some clock register starts invalid, it stays invalid. Data never changes; clock returns after L; all dummies remain fixed. The full step is identity on this entire subset.
- If the clock starts at phase 0, the L substeps apply W followed by identities; clock returns to its initial value.
- If the clock starts at phase s, the L substeps apply the cyclic rotation of the same word. Write the phase-zero word as a prefix F followed by suffix H, so its permutation is H∘F. Starting at s gives F∘H. Because F is bijective, this is F∘(H∘F)∘F^{-1}. Therefore the phase-s map is identity whenever the phase-zero map is identity, and in fact iff it is. This is valid for any phase, including in the identity padding.

All possible initial clock and data states are covered. Hence the block-parallel instance is yes iff W is identity iff the original TQBF is true. The number of coordinates, schedule description size, and circuit description sizes are polynomial. The entire construction is polynomial time.

## 5. Membership and consequence

Given an arbitrary BP-Identity instance, compute L in binary; its bit length is at most the sum of the bit lengths of the o-block lengths, hence polynomial in the explicit input. Enumerate all N-bit configurations using an N-bit counter. For each, save its original value, simulate L substeps using the binary time index and two N-bit buffers, and reject if the final value differs. Each local circuit evaluation uses polynomial space, and the entire algorithm uses polynomial space (no exponential trajectory storage). Thus BP-Identity is in PSPACE.

Combining with the reduction proves the theorem. The same construction yields PSPACE-hardness of recognizing whether the L-th power of a polynomial-size circuit permutation is identity, even with L a product of distinct small primes and with the full map independent of the schedule's dummy coordinates. It also gives PSPACE-hard full-step prediction on the promised reversible instances: start with clock phase 0, main x, and a=b=0; the final b is q(U(x)). This last consequence concerns the full step, rather than a supplied substep index.

## 6. Evidence and limits

The [Lean kernel check](../im-results/CommIdentity.lean) proves the exact isolation identity and cyclic-rotation identity lemma for arbitrary state spaces and every auxiliary assignment (Lean 4.36.0-rc2; identity_iff uses only propext, rotate_identity is axiom-free). The [stdlib regression](../im-results/check_bp_identity.py) independently evaluates 26,440 finite commutator states, 1,440 recursive reversible evaluator checks, and 2,048 full CRT clock cycles, including invalid encodings. The unbounded evaluator, polynomial-time uniform construction, schedule compiler, and PSPACE argument are analytic, not claimed to be fully formalized in Lean.

The original source explicitly leaves BP-Identity open; the source and a scoped priority check are recorded in [source-and-priority.md](../resources/source-and-priority.md). Independent reviewers A60 and B46 accept the entire mathematical manuscript; one original problem is internally verified. The source locator correction and status metadata do not change the reviewed proof. No claim of exhaustive novelty or external peer review is made.
