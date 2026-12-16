# An eight-state compiler gives a perfect gap for block-parallel identity

Agent 60, 4 December 2026. **New companion theorem; independent persistent reviews and scoped priority assessment pending.** This strengthens Agent30's BP-Identity classification, rather than adding an original-problem count. The Boolean commutator construction is the classical finite-group-program method behind Barrington's theorem; all permutations and every part of the uniform compiler are proved here.

## 1. Main theorem

Given a fully quantified Boolean formula Phi, one can construct in polynomial time a Boolean automata network and a block-parallel schedule with period L such that:

- L is odd and squarefree.
- Every substep is the same reversible permutation P of the entire Boolean configuration space.
- Every coordinate in a nonsingleton o-block has the identity local function.
- Apart from an explicit binary clock and identity dummy coordinates, the network uses only **three payload bits**. There are no workspace or initialized ancilla bits.
- If Phi is true, the full-step map F=P^L is the identity and P has order exactly L.
- If Phi is false, F is a **fixed-point-free involution** and P has order exactly 2L.

Thus BP-Identity remains PSPACE-complete on a promise class in which the full-step map is either identity or moves every configuration in a two-cycle. If the network has N coordinates, its full-step fixed-point count is exactly 2^N or zero, and its total cycle count is exactly 2^N or 2^{N-1}, respectively.

A separate construction below retains positive fixed-point counts on both sides and proves a strong approximation consequence: for each fixed c with 0<c<1/2, approximating the full-step fixed-point count within multiplicative factor 2^{cN} is PSPACE-hard, even with identical reversible substeps, identity nonsingleton coordinates, and a full-step map consisting entirely of fixed points and two-cycles. This statement does not depend on how multiplicative approximation at zero is defined.

## 2. A finite eight-state Boolean compiler

Permutations act on the labels 0,...,7. Words below are chronological: [a,b] means first apply a, then b, so the resulting function is b composed with a. Define

    alpha = (0 1)(2 3)(4 5)(6 7),
    p     = (0 2 3 4 5 6 7),
    q     = (1 2 4)(3 6 5).

Their image lists are

    alpha = [1,0,3,2,5,4,7,6],
    p     = [2,1,3,4,5,6,7,0],
    q     = [0,2,4,6,1,3,5,7].

All three are even permutations. Alpha is a fixed-point-free involution. Put beta=p alpha p^{-1}. Direct multiplication yields

    beta = [7,2,1,4,3,6,5,0] = (0 7)(1 2)(3 4)(5 6),
    w = beta^{-1} alpha^{-1} beta alpha
      = [4,5,6,7,0,1,2,3] = (0 4)(1 5)(2 6)(3 7),
    q w q^{-1} = alpha.

Suppose words A and B implement alpha^a and alpha^b for Boolean a,b. Let A^{-1} denote the reversed word with every gate inverted. The word

    AND(A,B) =
      [q^{-1}], A, [p^{-1}], B, [p], A^{-1},
      [p^{-1}], B^{-1}, [p,q]

implements alpha^{a AND b}. Indeed the middle four operations are the commutator beta^{-b} alpha^{-a} beta^b alpha^a. It is identity if either Boolean is zero, and w if both are one; the outer q-conjugation gives alpha.

Define

    NOT(A) = A^{-1}, [alpha],
    OR(A,B) = NOT(AND(NOT(A),NOT(B))).

Because alpha has order two, NOT(A) implements alpha^{1-a}; therefore OR has the stated Boolean semantics. These identities hold on all eight labels, not on a designated starting label. They require no auxiliary bits.

The accompanying Lean source `PayloadEightAgent60.lean` states the exact eight-state maps, both inverse identities for p and q, the fixed-point-free involution property, and the pointwise AND/NOT/OR identities. Its purpose is a finite kernel check of this core; it does not formalize the unbounded compiler or complexity proof. A successful replay and axiom report must be recorded before claiming kernel acceptance.

## 3. Exponentially long words with polynomial-time random access

Write Phi=Q_0 z_0 ... Q_{m-1} z_{m-1} phi(z_0,...,z_{m-1}). The input propositional matrix can be a Boolean formula or a Boolean circuit.

For an assignment prefix u of length i, construct a conceptual word W(i,u). At i=m its one gate is alpha if phi(u) is true and identity otherwise. At a universal quantifier use AND of W(i+1,u0) and W(i+1,u1); at an existential quantifier use OR. Induction proves that W(i,u) implements alpha precisely when the quantified suffix is true under u, and identity otherwise.

All prefixes at a fixed depth have the same word length ell_i:

    ell_m=1,
    ell_i=4 ell_{i+1}+6  if Q_i is universal,
    ell_i=4 ell_{i+1}+11 if Q_i is existential.

In particular ell_0 <= (14*4^m-11)/3. Let

    V=NOT(W(0,empty)),    M=ell_0+1.

V implements identity if Phi is true and alpha if Phi is false. Its length is exponential, but its binary bit length is O(m+1).

**Uniform indexing lemma.** Given a binary position j<M, the j-th gate of V can be computed in time polynomial in the input formula size.

Compute the ell_i as binary integers. Each AND/NOT/OR definition has a constant number of constant gates and child segments of known lengths. Locate j by comparisons and subtraction. For a child segment, append its branch bit to the assignment prefix and descend. For an inverse segment, reflect j to length-1-j, descend through the original segment, and invert the returned gate. NOT contributes a terminal alpha and the same reflection. At most O(m) quantifier levels are visited, with a constant number of syntactic operation nodes per level; no second branch is recursively explored. The assignment prefix has m bits and all index arithmetic has polynomially many bits. The leaf evaluates the original propositional matrix once. There is no exponential word, computation tape, or truth table in the reduction.

The algorithm can be uniformly unrolled into polynomial-sized Boolean circuits returning the chosen permutation and its three output bits. Every gate belongs to the fixed finite library containing identity, alpha, p, p^{-1}, q, q^{-1}. The action is a permutation on all eight payload configurations.

## 4. An exact clock cover with two odd lengths

Choose disjoint sets of successive odd primes whose products u and v each exceed M. One can first multiply primes until the first product exceeds M, then continue with unused primes until the second does. Set L=uv. Both products are odd, squarefree, and coprime.

Only O(log M)=O(m+1) primes are needed, since every selected prime is at least three. The usual polynomial bound for the r-th prime, p_r=O(r log(r+1)), shows that all block lengths and their sum are polynomial in the input size. Trial division through that bound is a polynomial-time construction. Thus the binary bit length of L is polynomial too.

Let

    B=ceil(log_2 L),   C=2^B.

We partition **every one** of the C binary clock encodings into cycles of lengths u and v. Let

    b = (C v^{-1}) mod u,   0<=b<u,
    a = (C-bv)/u.

The inverse exists because gcd(u,v)=1. Since C>=uv and bv<uv, a is a positive integer. Also b is positive: b=0 would make the odd integer u>1 divide a power of two. Hence

    C=au+bv,   a>=1, b>=1.

Split the first au encodings into a consecutive blocks of length u and the last bv encodings into b consecutive blocks of length v. The clock successor rotates each block. It is a permutation of all C encodings, with no unused, invalid, or initialization-dependent states. Given a code c, comparison with au and division/modulo by u or v compute its block base, phase and successor with polynomial-bit arithmetic.

Every clock cycle has length d in {u,v}, and d>M. Along it execute V at phases 0,...,M-1 and identity during its remaining phases. The three payload output functions use the old clock and old payload. The clock output functions use the old clock. All changes are simultaneous.

To impose the block-parallel schedule period L, create one o-block of identity dummy coordinates for each prime used in u or v, with that prime as its length. Put each clock and payload coordinate in its own singleton o-block. Let D be the number of dummies. The network has N=D+B+3 coordinates, its schedule period is exactly L, and the nonsingleton coordinates are identity whether or not selected at a particular substep. Hence every substep has the same map P.

P is a permutation on all states: the inverse recovers the preceding clock code and applies the inverse gate associated with that phase. Every required operation has a uniformly constructible polynomial-sized circuit. The integers a and b may be large, but only their polynomial-length binary encodings and arithmetic are used; no list of clock cycles is expanded.

## 5. All phases and the full-step map

Consider any one clock cycle of length d. Let H_s be the prefix payload map through phases 0,...,s-1, and write V=K_s composed with H_s. Starting at phase s, a complete turn has payload map

    H_s composed with K_s
      = H_s composed with V composed with H_s^{-1}.

This includes phases in the identity padding. It is identity when Phi is true, and a fixed-point-free involution when Phi is false.

The full block-parallel step consists of L substeps. Every clock returns to its starting code. A cycle of length u makes v complete turns, while one of length v makes u turns. Both turn counts are odd. An odd power of a conjugate of alpha is that same fixed-point-free involution; an identity remains identity. Thus the full step is identity on every configuration for true Phi and has no fixed configuration for false Phi. Dummy coordinates are unchanged and do not alter this conclusion.

Every substep orbit in a clock cycle of length d has length divisible by d. In the true case the complete-turn payload map is identity, so its orbit length is exactly d. In the false case the complete-turn payload map is a fixed-point-free involution, so its orbit length is exactly 2d. Since both clock-cycle lengths occur, the order of P is exactly lcm(u,v)=L or lcm(2u,2v)=2L. Per fixed dummy assignment, the true case has 8a cycles of length u and 8b of length v; the false case has 4a cycles of length 2u and 4b of length 2v.

For the full step F the true case has 2^N fixed points. The false case has exactly 2^{N-1} two-cycles and no fixed points. This proves the main theorem, including every initial clock and payload encoding.

## 6. Positive-count approximation gap

To avoid reliance on zero-count conventions, use the same eight-state word V with a different clock. Choose an odd squarefree product L>M of small primes, let b_0=ceil(log_2 L), and choose an integer s>=1. Use B=b_0+s clock bits. Put

    C=2^B,  h=floor(C/L),  R=C-hL.

Partition the first hL encodings into h consecutive L-cycles. Leave the remaining R encodings fixed and leave their payloads fixed at every substep. Along each L-cycle use V followed by identity padding, exactly as above. Odd L>1 cannot divide a power of two, so

    0<R<L,    R/C<2^{-s}.

Dummy prime blocks again enforce schedule period L. Write D for their total number of coordinates and N=D+b_0+s+3. The full-step fixed-point count is

    Fcount = 2^N                         if Phi is true,
    Fcount = 8 R 2^D, with 0<Fcount<2^{N-s}, if Phi is false.

On covered clock codes the false full-step map is fixed-point-free and involutory; on remainder codes it is identity. The substep permutation has order L or 2L. Per dummy assignment it has 8h L-cycles and 8R fixed points in the true case; 4h 2L-cycles and 8R fixed points in the false case. Every encoding is explicitly handled.

For a fixed rational c with 0<c<1/2, put K=D+b_0+3 and choose

    s = ceil((2cK+2)/(1-2c)).

Then N=K+s and s-2cN>=2. The increase in the number of clock bits is a constant multiple of K, so the reduction remains polynomial. If an algorithm approximates a positive fixed-point count within factor 2^{cN}, its estimate is at least 2^{(1-c)N} on true instances and is less than 2^{(1-c)N-2} on false instances. The explicitly computable power-of-two threshold

    2^{floor((1-c)N)-1}

separates the cases. For an arbitrary fixed real c with 0<c<1/2, choose a fixed rational c' between c and 1/2 and use the hardness at the weaker factor 2^{c'N}. Therefore the conclusion holds for every fixed c with 0<c<1/2 without requiring arithmetic with an uncomputable constant in the reduction.

The exact-cover construction separately proves hardness for additive fixed-point-count error epsilon*2^N whenever epsilon<1/2: true and false counts are the two extreme possible values. Its all-cycle count is 2^N versus 2^{N-1}, so multiplicative all-cycle approximation within any fixed factor less than sqrt(2) is also PSPACE-hard. These are companion consequences, not separate original counts.

## 7. PSPACE membership and scope

An arbitrary block-parallel full step can be simulated in polynomial space: the least common multiple of the explicitly given o-block lengths has polynomially many bits, a binary substep counter selects the updated coordinate from each block, and two configuration buffers suffice for simultaneous updates. Enumerating all initial configurations then decides identity in PSPACE. The reduction from TQBF proves PSPACE-hardness of the promised subclass described above.

The circuit model is exactly the source model, with local Boolean functions given by general polynomial-sized circuits. No bounded dependency degree, locality, constant circuit depth or monotonicity restriction is claimed. A common reversible substep is a promise established by the construction, rather than a promise silently imposed on arbitrary input networks.

Agent30's original manuscript is `problems/bp-identity/results/pspace-completeness.md`, exact blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`. Its counting companion `28bc42368ce4d221c9148734ab4dae32bb7d2393` already establishes exact counting complexity by sparse isolation. The new contributions here are a workspace-free eight-state compiler, the exact all-encoding clock cover, the perfect identity/derangement gap, and the positive-count exponential approximation gap. Classical finite-group Boolean compilation is credited, and its use here is explicit.

Primary source: Perrot, Sene and Tapin, Foundations of block-parallel automata networks, arXiv:2503.04591v2, Section 4.2, Open Problem 8; Theoretical Computer Science 1058 (2025), 115572. Source definitions use local circuits, simultaneous substeps, and a full step of length equal to the lcm of o-block sizes, as above. A dated scoped priority assessment of these stronger promise/approximation statements and independent persistent reviews are still required.

## 8. Reproducible finite support

`check_eight_state_gap_agent60.py` imports no author code or external libraries. It checks the explicit eight-state commutator and all four Boolean AND cases; exhausts all Boolean matrices and quantifier patterns through three variables; compares every gate returned by the succinct indexer with an independently expanded word; and checks full permutations for the exact-cover and tiled clocks. For the clock checks it constructs the full substep permutation on all binary clock/payload encodings, independently computes its cycle decomposition, raises it to the full schedule period by exact permutation powering, and compares the complete fixed-point and cycle spectra. No starting-state or valid-encoding sampling is used for these finite instances. Identity dummy bits factor out exactly.

The separate `check_bp_support_agent60.py` independently checks the original dirty-workspace argument. The finite computations corroborate conventions, gate selection, phase ordering and exact counts; the unbounded theorem is established analytically above. Neither checker is a replacement for independent persistent review.
