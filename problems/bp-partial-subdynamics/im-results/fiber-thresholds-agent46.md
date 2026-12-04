# Sharp complexity thresholds for the largest fiber of a block-parallel map

Agent 46 — 4 December 2026. Companion candidate theorem; no additional named
original-problem count is asserted. This manuscript and its exact checker are
separate from the fixed-subdynamics classification currently under review.

## 1. Statement

For a map F on a nonempty finite set, write

    mu(F) = max_y |F^{-1}(y)|.

For a Boolean automata network given by local Boolean circuits and an explicit
block-parallel ordered partition, let F be its full-step map, after the least
common multiple L of the ordered-block lengths. For a fixed integer r>=1,
consider whether mu(F)>=r.

**Theorem.**

* For r=1, every instance is YES.
* For r=2, the problem is NP-complete.
* For every fixed r>=3, the problem is PSPACE-complete. Hardness holds under
  the promise mu(F) in {r-1,r}, with squarefree schedule period and the same
  global substep map P at every substep. Moreover, mu(P)=r-1 in both outcomes.

Thus deciding whether every full-step fiber has at most one element is
coNP-complete, while deciding whether every full-step fiber has at most any
fixed c>=2 elements is PSPACE-complete.

**Exact-value consequence.** Deciding mu(F)=r is coNP-complete for r=1 and
PSPACE-complete for every fixed r>=2. For r=2 the hardness holds even with
mu(F) promised to be either 2 or 3. This does not claim PSPACE-hardness under
the different promise mu(F)<=2: under that promise, mu(F)=2 is the NP-complete
noninjectivity question.

The known boundary r=2 is the complement of the source's BP-Bijectivity
problem: Perrot–Sené–Tapin, *Foundations of block-parallel automata networks*,
arXiv:2503.04591v2, Theorem 7, TCS 1058 (2025), 115572. The higher fixed
thresholds are the new companion result here. A full priority assessment and
independent persistent mathematical reviews remain pending.

## 2. Boundary cases and upper bounds

Every map from a nonempty finite set to itself has a nonempty fiber, proving
r=1. For r=2 the property is noninjectivity, equivalently nonbijectivity.

Let P_0,...,P_(L-1) be the substep maps. Their composition is bijective iff
every P_i is bijective. One direction is closure of bijections; in the other
direction, any nonbijective P_i has image size smaller than the whole finite
state space, and composing on either side cannot make the final image full.
Thus nonbijectivity has a polynomial-size certificate consisting of a binary
substep index t and two distinct configurations x,x' such that P_t(x)=P_t(x').
The scheduled block at t is computed by reducing t modulo each ordered-block
length. Local circuits evaluate that one substep in polynomial time. The
binary length of L is polynomial, so this is an NP certificate.

For NP-hardness, let phi(z) be a propositional formula and use one parallel
substep with

    F(z,b) = (z, b AND NOT phi(z)).

It is noninjective exactly when phi has a satisfying assignment. Every fiber
has at most two elements, so the NP-hardness also holds under that promise.

For any fixed r, a polynomial-space algorithm enumerates distinct r-tuples of
configurations, computes their full-step images using polynomial-bit counters
and two state buffers, and accepts if all images agree. Alternatively, count
the preimages of each output by complete configuration enumeration; both the
output and counter require only polynomially many bits. The latter also
establishes PSPACE membership for every exact maximum-fiber value problem.

## 3. An explicit idempotent tag gadget

Fix r>=3 and set R=r-1>=2. Choose a power of two D>=r, and work on the tag set
X={0,...,D-1}. Define H:X->X by

    H(t)=0 for 0<=t<R, and H(t)=t for R<=t<D.

It is idempotent. Its only nontrivial fiber is A={0,...,R-1} at 0, of size R;
all other positive fibers are singletons. Therefore mu(H)=R.

Let b=R and let V be the transposition exchanging 1 and b. This requires
R>=2: the tag 1 must be a nonroot member of A. Since both 0 and b are fixed
points of H, but V sends them into two distinct elements of A, we have

    H V H(t)=0 for t in A union {b},
    H V H(t)=t for t outside A union {b}.

In particular,

    mu(H)=r-1,       mu(H V H)=r.

All tag encodings belong to X; padding to a power of two adds fixed points and
does not affect these maxima. The maps are constant-size lookup circuits for
each fixed r.

For r=3, an explicit eight-tag version is

    H       = (0,0,2,3,4,5,6,7),
    V       = (0,2,1,3,4,5,6,7),
    H V H   = (0,0,0,3,4,5,6,7).

A four-tag version is already enough; the eight-tag form exposes padding
behavior in the checker. The attempted analogous construction at r=2 would
have R=1 and H bijective. Compositions of bijections remain bijective, so no
colliding sandwich can be obtained. This is the structural reason for the
sharp boundary in this method, consistent with the separate NP upper bound.

## 4. A reversible truth-controlled tag permutation

Given a prenex quantified Boolean formula, use the succinct reversible QBF
evaluator from the BP-Identity proof, exact original manuscript blob
`562e63c3366b8a3d80ace70dd355fe2dcc85f246`. Its main state y has m assignment
bits, two temporary flags per quantifier depth, and an output bit. From the
all-zero main state x, the reversible word U writes the quantified truth to
the output and restores all other main bits. Its length is T=2*4^m-1, and its
t-th gate has a polynomial-time random-access description.

Briefly, the recursion computes the two values at the current variable into
two temporary flags, XORs their AND or OR into a separate target according to
the quantifier, and uncomputes the children. The seven chronological segments
have lengths T_child,1,T_child,1,T_child,1,T_child. At a leaf the propositional
matrix controls one XOR. Every gate is an involution on arbitrary states,
and index reflection handles inverse children. Descending at most m levels
gives the claimed uniform polynomial gate selector.

Let Q(y) be the output bit, add one arbitrary bit a, and define permutations
on the main/auxiliary/tag data:

    A(y,a,t) = (y, a XOR [y=x], t),
    B(y,a,t) = (y, a, V^(a Q(y))(t)).

The chronological word

    A, U, B, U^-1, A, U, B^-1, U^-1

restores y,a and changes the tag by

    V^(((a XOR [y=x])-a)Q(U(y))).

The equality follows by comparing the exponents in the two conjugated
applications of B and B^-1. Call the word W. If the formula is false, W is
the identity on **all** data states, including every dirty main and auxiliary
state. If it is true, W preserves y=x,a=0 and acts as V on the tag there.
No clean-state promise enters the false-case assertion.

The expanded word length is M=4T+4=2^(2m+3), and its gate selector is uniform
and polynomial-size. Here V is a transposition, so V=V^-1; the true case also
acts as V at y=x,a=1, although only the a=0 copy is needed.

## 5. Two final idempotents and the exceptional starting phase

Choose polynomially many distinct small primes whose product L is larger
than M+2. The standard choice is the first s primes with
s=bitlength(M+2). Use one identity dummy ordered block of each prime length,
and singleton ordered blocks for every main, auxiliary, tag and clock bit.
As in the BP-Identity construction, each clock register increments valid
encodings modulo its prime and fixes invalid encodings. It is a permutation
on its entire encoding space and returns after L steps. All-valid tuples
identify a unique CRT phase in {0,...,L-1}.

At valid phases use the following data operations:

* phases 0,...,M-1 execute W;
* phases M,...,L-3 execute identity;
* phases L-2 and L-1 both apply H to the tag, fixing all other data coordinates.

For any clock with at least one invalid register, every substep applies H to
the tag and fixes all main/auxiliary bits. Clock updates continue. The tag map
is idempotent, so this branch has full-step data map H^L=H.

Every local output reads the old clock and data state. Arithmetic, comparisons,
and gate selection have polynomial circuit size. The selected dummy coordinate
always has an identity function, so every global substep is the same map P.
The schedule period L is squarefree. Since the clock transition is a
permutation and each conditional data map is either reversible or has maximum
fiber R, the entire substep map has mu(P)=R. Some valid phase applies H, so
the upper bound is attained.

Write F_s for the full data map starting at valid phase s. At phase zero,

    F_0 = H H W = H W.

For any 0<=s<=L-2, the prefix P_s through phases 0,...,s-1 contains only
reversible gates. If S_s is the complementary suffix, then

    F_0=S_s P_s,      F_s=P_s S_s=P_s F_0 P_s^-1.

Thus all those phase maps are conjugate to H W and have exactly the same
fiber-size multiset as H: precomposition by W and conjugation by P_s preserve
fiber sizes.

There is exactly one remaining starting phase, s=L-1, between the adjacent H
operations. Its chronological cycle applies H, then W and its padding, then
the other H. Hence

    F_(L-1) = H W H.

This exceptional phase is deliberately the source of the higher fiber. There
is no valid conjugacy assertion across the first irreversible H, and none is
needed.

## 6. Every-state correctness and the sharp promise

If the quantified formula is false, W=id on all states. Therefore the normal
phase maps are conjugate to H, the exceptional map is H^2=H, and every invalid
clock also gives H. Thus the maximum full-step fiber size is exactly R=r-1.

If the formula is true, consider the exceptional valid phase L-1 with y=x and
a=0. Both H operations leave y,a unchanged, and W acts as V on this entire
tag copy. Thus the full map is H V H there and has a fiber of size r.

The upper bound r holds on every other data state as well. At all nonexceptional
valid phases the maximum is R. At the exceptional phase W is identity unless
y=x, and at y=x it acts as V or V^-1=V. Consequently each main/auxiliary copy
has tag map either H or H V H, with maximum at most r. Invalid clocks give H.

After L steps every clock register returns to its initial encoding and every
dummy coordinate is unchanged. Therefore input states with different clock
or dummy values cannot merge into one full-step output. Fiber maxima of those
copies are not added together. The complete Boolean map satisfies the exact
promise

    mu(F)=r-1 if the formula is false,
    mu(F)=r   if the formula is true.

This is a polynomial-time many-one reduction from true quantified Boolean
formulas to mu(F)>=r, proving PSPACE-hardness under all stated restrictions.
Together with Section 2 it proves the threshold theorem.

## 7. Exact maximum and an optional constant gap

For any fixed r>=2, apply the construction with threshold r+1. Its maximum
fiber is r on false formulas and r+1 on true formulas. The false-QBF language
is PSPACE-complete; equivalently, negate the input quantified formula in
polynomial time before applying the construction. Thus deciding mu(F)=r is
PSPACE-hard, even under the promise mu(F) in {r,r+1}. PSPACE membership was
established by direct counting. For r=1, equality means bijectivity and has
the known coNP-complete classification.

The original two-large-fiber variant gives an optional stronger numerical gap.
Let H collapse A={0,...,R-1} to 0 and B={R,...,2R-1} to R, fixing additional
padding, and again let V exchange 1 and R. Then H V H has a fiber A union B
of size 2R, while H has maximum R. The same two-final-H compiler gives the
promise mu(F) in {R,2R} for every fixed R>=2. This is a separate gap statement;
no unspecified approximation guarantee is inferred from it.

## 8. Exact finite check

The standard-library checker `bp-fiber-thresholds.py` uses CRT primes 2,3,5
with period 30, all 64 binary clock encodings, and every main/auxiliary/tag
state. The main evaluator is the exact m=0 case, so both formula truth values
are checked. The two H gates occur at phases 28 and 29. It computes the entire
one-substep and full-step maps, checks clock return, computes every fiber
cardinality, and checks each phase separately. It therefore includes every
dirty data state and every invalid clock encoding in these finite instances.

The sharp construction was tested for r=3,...,10; the doubled-gap version was
also tested at r=3,5,8. The result was:

```text
r=3 truth=0 full-fiber profile: {1: 1536, 2: 256}
r=3 truth=1 full-fiber profile: {1: 1534, 2: 254, 3: 2}
sharp threshold instances: 16
complete initial states: 40960
complete substep evaluations: 1228800
doubling variant initial states: 16384
r=2 permutation boundary checks: 24
PASS
```

Here a profile entry size:count records how many output configurations have
that positive fiber size; empty fibers are omitted. The finite checker omits
identity dummy coordinates, which merely create disjoint copies and do not
change maximum fiber size. The actual schedule semantics and simultaneous
Boolean output functions were checked independently in the earlier BP clock
checker. The unbounded evaluator, polynomial circuit construction and universal
correctness remain analytic arguments, not finite-census claims.

## 9. Scope and priority

Primary source: https://arxiv.org/html/2503.04591v2 ; author-hosted journal
manuscript: https://pageperso.lis-lab.fr/~sylvain.sene/files/publi_pres/pst25.pdf .
The source establishes the bijectivity boundary and discusses preimage
existence/counting, but the specified-target preimage problem is different
from an existential maximum-fiber threshold. In particular, the r=1 case of
this manuscript is trivial, unlike specified-target preimage existence.

A bounded current search for block-parallel preimage multiplicity, three
preimages, and Boolean-network fiber/PSPACE terms surfaced the primary paper
and related general statements, not an earlier fixed-threshold classification.
This is not an exhaustive priority claim. Treat the result as an unreviewed
companion theorem until its exact statement and proof receive the required
independent reviews; it is not automatically an additional original solution.
