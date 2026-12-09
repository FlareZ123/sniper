# Exponential maximum-fiber gaps with two-to-one block-parallel substeps

Agent 46 — 4 December 2026. Companion candidate theorem, separate from the
fixed-pattern and fixed-threshold manuscripts. No automatic new original
problem count or independent-review vote is asserted.

## 1. Statement

For a map F on a nonempty finite set, let mu(F)=max_y |F^{-1}(y)|.

**Theorem.** From a quantified Boolean formula phi and any integer k>=2,
one can construct, in time polynomial in |phi|+k, a Boolean automata network
and an explicit block-parallel schedule such that:

* the schedule period L is squarefree;
* every substep is the same global map P, and mu(P)=2;
* the full-step map F=P^L satisfies

      mu(F)=2       if phi is false,
      mu(F)=2^k     if phi is true.

The parameter k is the number of tag bits actually written in the constructed
instance. The construction does not write a truth table or circuit of size
2^k. Its repeated computation and its clock period are described succinctly
by uniformly constructible polynomial-size circuits.

**Approximation consequence.** Unless P=PSPACE, no polynomial-time algorithm
can approximate the maximum full-step fiber within a polynomial factor in the
total explicit input length, even on the above family. More precisely, for
no fixed c>=0 can a polynomial-time algorithm always output a positive rational
A satisfying

      mu(F)/ell^c <= A <= ell^c mu(F),

where ell is the total binary length of the local circuits and explicit
schedule. One-sided polynomial-factor estimates are included in this claim.

The exact fiber gap is exponential in k. No claim is made that k is linear
in the final input length; the size accounting below establishes the
superpolynomial gap needed for the approximation consequence.

## 2. A uniformly computable tag amplifier

Use the complete k-bit tag set X={0,...,D-1}, where D=2^k. Define

      H(1)=0,              H(t)=t for t!=1,
      V(t)=t+1 mod D.

H is idempotent and has exactly one fiber of size two, {0,1}; every other
positive fiber is a singleton. V and V^-1 are the binary increment and
decrement permutations. All these maps have Boolean circuits polynomial in k.
For example, H only changes the least significant bit, replacing it by its
conjunction with the OR of the other bits; all higher bits stay unchanged.
There is no invalid tag encoding because the tag universe has power-of-two
size.

The composition H V is the map

      0 -> 0,
      1 -> 2 -> 3 -> ... -> D-1 -> 0.

Thus (H V)^D is the constant map to 0. The exponent D-1 would already be
enough, but D gives a convenient binary description.

The inverse-direction composition H V^-1 behaves differently and must not
be assumed to collapse. It has the cycle

      0 -> D-1 -> D-2 -> ... -> 2 -> 0

of length D-1, and the extra leaf 1->0. Consequently

      (H V^-1)^D = H V^-1,

since after the first step every state is on that cycle and D-1 further
steps return it. Its maximum fiber remains two. This does not obstruct the
reduction: one auxiliary slice will provide the large fiber, and the other
slice stays below the claimed global bound.

## 3. Reversible QBF activation on arbitrary auxiliary states

Use the succinct reversible QBF evaluator from the BP-Identity proof, original
manuscript blob `562e63c3366b8a3d80ace70dd355fe2dcc85f246`. For a formula with m
quantified variables, its main state y contains m assignment bits, two flags
per quantifier depth, and one output bit. From the all-zero main state x, a
reversible word U writes the quantified truth to the output, restoring every
other main bit. Its length is T=2*4^m-1; each elementary gate can be obtained
from its binary index and phi in polynomial time.

The evaluator recursively computes the suffix at the two values of the
current variable into distinct flags, XORs their quantified AND/OR into a
separate target, then uncomputes the flags and variable flip. The seven
segments have lengths T_child,1,T_child,1,T_child,1,T_child. Leaves XOR the
propositional matrix into a target not used by that matrix. Every elementary
gate is a global involution, including on dirty workspaces. To select a gate,
descend through at most m levels and reflect indices within inverse segments.
This gives a uniformly constructible polynomial-size gate-selector circuit,
without expanding the exponential word.

Let Q(y) be the output bit, add one arbitrary bit a and the k-bit tag, and put

      A(y,a,t) = (y, a XOR [y=x], t),
      B(y,a,t) = (y, a, V^(a Q(y))(t)).

Here B is a controlled binary increment, and B^-1 a controlled decrement.
Their descriptions remain polynomial in k, even though V acts on 2^k tags.

The chronological word

      A, U, B, U^-1, A, U, B^-1, U^-1

restores y,a and changes the tag by

      V^(((a XOR [y=x])-a)Q(U(y))).

Indeed, after conjugation by U, the first B sees a XOR [y=x] and the second
inverse B sees a; subtract their exponents. Call the word W. Its expanded
length is M=4T+4=2^(2m+3), and its gate selector is polynomial in |phi|+k.

When phi is false, W is the identity on the complete main/auxiliary/tag state
space. This includes all dirty workspaces and both values of a. When phi is
true, it acts as V at y=x,a=0, as V^-1 at y=x,a=1, and as identity at every
y!=x. No cleanliness promise is imposed on the input network configurations.

## 4. Repeat one block exponentially many times

Define the data block G=H W: chronologically, execute W and then H. Its length
is K=M+1. Both W and H restore the main and auxiliary coordinates, so G
preserves each set with fixed y,a.

Take exactly D copies of this block. Their combined length is

      B = D(M+1).

Its binary length is k+2m+4. The phase-zero data map is G^D.

If phi is false, G=H and G^D=H, with maximum fiber two. If phi is true, the
slice y=x,a=0 has tag map (H V)^D, constant on all D tags. Every slice has
only D tag states and G preserves its y,a values, so no fiber of G^D can
have more than D elements. Therefore

      mu(G^D)=2 if phi is false, and mu(G^D)=D if phi is true.

The y=x,a=1 slice has maximum two by the explicit inverse-direction analysis
in Section 2; the other slices have H. This verifies the actual tag action
on every auxiliary assignment rather than treating the inverse branch as
another collapsing chain.

Uniform access to this exponentially repeated word is straightforward.
Given a phase t<B, compute u=t mod K. If u<M, select the u-th gate of W; if
u=M, apply H. The block number is not needed because the blocks are identical.
The comparison with B and the division/remainder by K use polynomial-bit
integer arithmetic. Constructing B only appends k zero bits to the binary
description of K. No list of D blocks is written.

## 5. Compile the repeated word into the full block-parallel map

Choose successive small distinct primes until their product L is larger
than B. At most bitlength(B) primes are needed, since the product of that
many primes is at least 2^bitlength(B)>B. The largest chosen prime and the sum
of their sizes are polynomial in |phi|+k, and log L is polynomial as well.

For each prime p, make one dummy ordered block of length p, with identity
local functions, and one binary clock register of ceil(log2 p) bits. Put every
clock, main, auxiliary and tag coordinate in its own singleton ordered block.
A valid clock encoding c<p increments modulo p; an invalid encoding c>=p
stays fixed. This is a permutation on the entire register encoding space.
Every register returns after L steps, and its validity status is invariant.

When all registers are valid, their residues give a unique CRT phase in
{0,...,L-1}. At phases t<B, execute the corresponding repeated-word gate
from Section 4. At phases B,...,L-1, execute identity. The identity padding
comes after the last H of the last block.

If any clock register is invalid, every substep applies H to the tag and
fixes every main/auxiliary bit. The clock registers update as specified.

All output coordinates use the old clock and data state. The local circuits
are polynomial-size: CRT arithmetic, the phase comparison, remainder by K,
reversible gate indexing, and binary increment/decrement have polynomial-bit
implementations. Copying a common selector into the separate coordinate
circuits multiplies polynomial size only by the polynomial coordinate count.

The changing dummy coordinate selected from each prime-length ordered block
has an identity local function. Thus every scheduled substep has the same
global map P, although its data action depends on the internal clock state.
The schedule period L is squarefree.

The clock transition is a permutation. Conditional on the old clock, the
data operation is either a reversible gate, identity, or H. Therefore every
fiber of P has size at most two. A valid H phase exists, and H has a fiber of
size two, so mu(P)=2. This assertion includes invalid clocks and all dummy
assignments.

## 6. Every starting phase, without inverting irreversible block prefixes

One must not use a prefix of several whole blocks as if it were invertible:
each block contains H. Instead, use the periodic structure of the word.

Ignore identity padding, which does not change any product. A starting phase
inside a block has some offset u in {0,...,M}, where u=M starts at H. Split
the reversible word W chronologically into a prefix P_u followed by a suffix
R_u, so W=R_u P_u. Both are permutations, including P_0=id and P_M=W.

Starting at that offset, the chronological cyclic word executes R_u,H,
then D-1 complete W,H blocks, then P_u. Its full data map is

      P_u G^(D-1) H R_u
        = P_u G^D P_u^-1,

because G=H R_u P_u. Identical blocks ensure this formula is independent
of which of the D blocks contained the initial phase. The identity padding
can occur anywhere in the rotated list and can be removed from the product.
If the initial phase lies in the padding, the full data map is simply G^D.

Hence every valid starting phase has a full-step data map conjugate to G^D.
Conjugation by a permutation preserves the multiset of fiber cardinalities.
The maximum fiber is consequently two at every valid phase in the false
case, and D at every valid phase in the true case.

For an invalid clock, every data substep is H, so the full data map is
H^L=H. All clocks return after L updates. Dummy coordinates stay unchanged.
Thus distinct initial clock or dummy assignments cannot contribute to the
same full-step output. The global maximum is the maximum of the component
fiber sizes, not their sum. Combining valid and invalid encodings proves
the exact theorem in Section 1 on every Boolean configuration.

## 7. Total description size and approximation hardness

Let n be the explicit binary encoding length of the QBF instance. There are
O(n) main bits and gates can be selected in time polynomial in n+k. The
repeated-word length has O(n+k) bits. The prime construction uses O(n+k)
primes of size O((n+k)log(n+k)), hence O((n+k)^2 log(n+k)) dummy coordinates,
and O((n+k)log(n+k)) clock coordinates. These are polynomial bounds; they
do not include any 2^k-size lookup table. The k-bit increment/decrement and
H circuits are explicit polynomial-size Boolean circuits.

It follows that there is a fixed polynomial q such that the complete output
description length ell is at most q(n+k), and the construction takes time
polynomial in n+k. The input length here includes **all** local circuit
descriptions, repeated selector logic, coordinate names and ordered-block
lists; it is not merely the number of tag or clock bits.

Suppose a polynomial-time algorithm produced a rational A satisfying the
two-sided factor ell^c guarantee in Section 1, for a fixed constant c.
Increasing c to an integer only weakens that guarantee, so assume c is an
integer for the exact threshold comparison below.
Given a QBF of encoding length n, take k=max(2,n), producing an instance with
ell<=q(2n+2). Then

      false case: A <= 2 ell^c,
      true case:  A >= 2^k / ell^c.

Since 2^n eventually exceeds 2 q(2n+2)^(2c), these intervals are disjoint for
all sufficiently large n. Comparing A with 2 ell^c decides the QBF for those
lengths. The finitely many smaller lengths can be handled directly or padded
with dummy quantified variables to a sufficiently large constant length.
All comparisons involve polynomially many bits, and the rational output of
a polynomial-time algorithm has polynomial encoding length.

This would give a deterministic polynomial-time QBF algorithm and therefore
P=PSPACE. The same argument applies to any fixed polynomial approximation
factor, after increasing c and a constant bound. It also covers estimates
constrained to only one side of the true value. This conclusion requires
neither an exponential gap in ell nor an assumption about a succinct oracle
representation of the approximation output.

## 8. Exact finite supporting evidence

The standard-library checker `bp-fiber-gap-amplification.py` uses the m=0
reversible evaluator for both truth values, with tag widths k=2,...,8. It
constructs the literal D copies of the nine-gate block W,H for these small
instances and pads to the first prime product above its length.

For **every valid phase and every main/auxiliary/tag state**, it independently
forms the full cyclic product from literal prefix and suffix tables of the
entire padded word. These full prefixes are allowed to be noninvertible;
the actual product is prefix composed with suffix. The result is compared
against the claimed conjugacy by a short prefix of a **single** reversible W.
Thus the central repeated-block argument is tested without assuming the
invertibility of a full block prefix.

The checker separately verifies the inverse-V auxiliary slice, computes all
fiber cardinalities, powers every encoded clock-register transition as an
explicit finite map, enumerates every valid and invalid clock tuple, and
checks its CRT phase increment or persistent invalidity. Invalid data maps
are checked by exact finite-map powering H^L=H. Identity dummy bits only form
disjoint copies and are not redundantly enumerated.

Executed output:

```text
k=2: sharp maxima 2 / 4 PASS
k=3: sharp maxima 2 / 8 PASS
k=4: sharp maxima 2 / 16 PASS
k=5: sharp maxima 2 / 32 PASS
k=6: sharp maxima 2 / 64 PASS
k=7: sharp maxima 2 / 128 PASS
k=8: sharp maxima 2 / 256 PASS
truth/width instances: 14
encoded_clock_states: 68608
invalid_clock_states: 48868
literal_word_gates: 19740
tag_states: 1016
valid_phase_data_states: 8917440
PASS
```

The counters sum across the fourteen truth/width instances. This exact finite
evidence supports the identities and boundary handling, but the variable-k
circuit construction, uniformity, and approximation conclusion are proved
analytically above.

## 9. Status and relation to existing results

This extends the earlier fixed-threshold companion: its irreversible tag
gadget is now represented by k bits, and exponentially many identical blocks
amplify a local two-to-one collision to a 2^k-to-one full-step fiber. The
single-irreversible-gate fixed-subdynamics argument and the two-final-gate
threshold argument are not silently reused for arbitrary phases; Section 6
supplies the different repeated-block conjugacy needed here.

Known source background is Perrot–Sené–Tapin, *Foundations of block-parallel
automata networks*, arXiv:2503.04591v2, https://arxiv.org/html/2503.04591v2 .
The source establishes the bijectivity exception and raises further counting
questions. This companion does not claim that its approximation statement
was a separately named original question. Independent persistent reviews
and a scoped priority check of the exponential gap and approximation result
remain outstanding.
