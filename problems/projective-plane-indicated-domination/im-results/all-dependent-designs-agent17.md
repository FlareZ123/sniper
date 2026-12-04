# Sharp rank-saving classification for symmetric designs with lambda at least two

**Agent 17, 4 December 2026. Author-level analytic strengthening; independent
persistent-identity review and external priority remain pending.** This is a
separate companion to the universal symmetric-design manuscript, exact blob
`e15b54835a129fbc8571e7891359a234dc00b4c9`. That pinned version is not changed
here. No additional original-problem count is asserted.

## 1. Statement and dependence on the preceding proof

Let D be a nontrivial symmetric 2-(v,k,lambda) design, and put

    s=k-lambda.

Use the real columns c_p=(e_p,0), c_l=(a_l,1), and the bilinear form
diag(I,-lambda). Their Gram matrix is [[I,A],[A^T,sI]], so its nonzero pattern
is exactly closed adjacency in the incidence graph. Let r(U) be the column
rank of an arbitrary undominated state U, and let d(U)=|U|-r(U). A move is
tight if it lowers rank by exactly one. A state is singleton-complete if each
undominated vertex has a legal reply deleting exactly that vertex.

**Theorem.** If lambda>=2 and s>=3, every dependent abstract state U can be
finished in at most r(U)-1 moves. Equivalently, for every abstract state,

    F(U)=r(U)  if and only if  U is singleton-complete.

The empty state is included in the equivalence. There is no density
restriction and no reachability assumption.

The preceding manuscript proves the theorem when lambda<s. Its principal-pair
rigidity lemma, however, already holds throughout lambda>=2, s>=3: if a reply
meets a nonzero relation support C in exactly two vertices and leaves a
singleton-complete remainder of C, then C is an elementary two-block or
two-point difference circuit, the removed vertices are its principal pair,
and the reply vertex lies outside C. The proof uses the general bad-pair
classification and the clean-transversal obstruction, including their dense
parameter cases. We retain that lemma and replace only the common-type exit
argument. Two proofs of the replacement are given below.

For reference, the clean-transversal bound is uniform. In a two-block circuit,
let A,B be the s private points of its two blocks, I their lambda common
points, and O the remaining mu=s(s-1)/lambda points. A clean transversal
joining x in A to y in B contains lambda-1 points of I and s-1 points of O.
If lambda<s, double-counting pairs (x,o), o in I, permits at most lambda
clean transversals through x, fewer than the s required for a complete row.
If lambda>s, O is too small for even one. If lambda=s>=3, two such
transversals through x would share x, all s-1 points of O, and at least s-2
points of I, exceeding their allowed intersection. Thus the principal-pair
lemma is available in every parameter case of the new theorem.

## 2. What a tight singleton-complete exit forces

Suppose U is dependent and reply j is tight with singleton-complete residual
U'=U minus N[j]. Put W_j=U intersect N[j] and w=d(U)+1. Independence of U'
and tightness give |W_j|=w.

Restriction of the relation space K(U) to W_j is injective, because U' is
independent. Pairing a relation with c_j puts its restriction in the
one-equation hyperplane

    sum_(x in W_j) <c_j,c_x> t_x = 0.

Every weight is nonzero, and both spaces have dimension w-1. Thus restriction
is an isomorphism onto this hyperplane. Each prescribed nonzero pair of
coefficients satisfying the equation has a unique lifted relation.

The support of this lift meets N[j] in exactly the prescribed pair and has a
singleton-complete remainder. Principal-pair rigidity applies. If j belonged
to U, choose a pair containing its own coordinate; the lift would contain j,
contrary to that rigidity. Therefore every such exit lies outside U.

For a block-type exit, W_j consists of w point vertices on j. Its pair lifts
are elementary two-point difference relations. They span K(U), and each has
point support precisely its chosen pair. Consequently the point part of the
union of supports of all relations of U is exactly W_j. Dually, a point-type
exit makes the block part of that union exactly its w incident state blocks.

Assume for contradiction that both types of exit exist. Write W and Y for
the point and block parts of this relation-support union. Then

    |W|=|Y|=w>=2.

There is a point p outside U incident to every block of Y, and a block h
outside U containing every point of W.

For any distinct x,z in W, the elementary pair lift has nonzero block
coefficients on every block containing exactly one of x,z. All those blocks
belong to Y. Hence every block outside Y contains either all of W or none
of W. Applying the same argument to every pair of blocks in Y shows that
every point outside W belongs either to all of Y or to none of Y.

Define the common outside sets

    I = {points outside W incident to every block in Y},
    J = {blocks outside Y containing every point in W}.

They are nonempty: p belongs to I and h belongs to J. Let B=A[W,Y] be the
square restricted incidence matrix. Every row of B has k-|J| ones, and every
column has k-|I| ones. Equality of the total row and column sums gives

    |I|=|J|=c>=1.

Thus B is regular with row and column sum rho=k-c. Every two rows meet in
lambda-c positions, and the same is true of its columns. In particular its
order difference is still

    rho-(lambda-c)=s.

The rows are distinct because s>0; therefore 0<rho<w.

## 3. First contradiction: an outside point and the design equation

Double-counting within B gives

    rho(rho-1)=(rho-s)(w-1),

or equivalently

    rho(w-rho)=s(w-1).                         (2)

The outside point p belongs to all w blocks in Y. For any x in W, exactly
rho of its lambda common blocks with p lie in Y, so another lambda-rho
common blocks lie outside Y. These are disjoint from the w already counted
blocks through p. Its degree k=s+lambda consequently gives

    k >= w+(lambda-rho),  hence  w-rho<=s.      (3)

Combining (2) and (3),

    s(w-1)=rho(w-rho)<=rho s,

so rho>=w-1. Since 0<rho<w, necessarily rho=w-1. Substitution in (2) gives
s=1, contrary to s>=3.

Therefore two exit types cannot coexist. This proof in fact only requires
s>=2 once principal-pair rigidity is available; its s>=3 restriction comes
from that preceding rigidity, not from this argument.

## 4. Second contradiction: a smaller design of the same order cannot fit

This gives an independent algebraic conclusion from the same restricted
matrix B. Put t=lambda-c=rho-s. Its regularity and pair intersection imply

    rho(rho-1)=t(w-1).

Here rho>=s>=3, so t>0. Since c>=1, also t<lambda. The ordinary symmetric-
design parameter equation, written in terms of its order difference s, gives

    w=2s+t+s(s-1)/t,
    v=2s+lambda+s(s-1)/lambda.

Because c=lambda-t,

    w+c=2s+lambda+s(s-1)/t > v.

But W and I are disjoint subsets of the original v points, and their sizes
are w and c. This is impossible.

Thus both proofs establish the same conclusion: every tight
singleton-complete exit lies outside U, and all such exits have one common
bipartition type. If there is a block-type exit, a pair lift supplies 2s
relation-supported blocks, so a supported vertex of that type exists. The
dual assertion is identical.

## 5. Completing the rank-saving induction

For a dependent state U, if no tight singleton-complete exit exists, indicate
any vertex appearing in a nonzero relation. Otherwise indicate a
relation-supported vertex of the common exit type. All exceptional replies
are outside U and have this same type, so none is adjacent to the indication
and none is legal.

Every legal reply deletes at least two state vertices: pairing a relation
whose indicated coefficient is nonzero with the reply column requires at
least one further nonzero summand to cancel it. A nontight reply immediately
saves two ranks. For a tight reply deleting g>=2 vertices,

    d(U')=d(U)+1-g<d(U).

If U' is independent, it is not singleton-complete, by the choice of
indication, and therefore saves a rank. If dependent, it saves a rank by
induction on defect. In either case the total cost is at most

    1+(r(U')-1)=r(U)-1.

The universal rank bound and the independent-state singleton criterion
establish the equivalent rank-tightness characterization in Section 1.

This is constructive. Exact rational linear algebra finds relation supports
and identifies tight replies; singleton completeness is a finite incidence
test. The choice of an indication follows the proof and needs no minimax
enumeration. No formalization of this universal theorem is claimed by the
separate finite Fano Bellman certificate.

## 6. Sharpness at s=1: all crown-design exceptions

When s=1, the design equation gives k=v-1 and lambda=v-2. Label points and
blocks by [v], with block B_i containing every point except i. Let an
abstract state have point-index set X and block-index set Y.

In a relation, a=b and sum b=0, so its support is restricted to matched
indices X intersect Y. The exact defect and rank are

    d(U)=max(|X intersect Y|-1,0),
    r(U)=|X|+|Y|-d(U).

**Crown classification.** The dependent nonsaving states are precisely

    X=Y=S,  with 2<=|S|<v.

There are 2^v-v-2 such states. Their exact rank and game value are |S|+1.

For a proper matched set S, choose an index h outside S. A point indication
allows Staller to reply B_h, deleting all state points and leaving |S|
independent same-type vertices. A block indication allows the dual reply p_h.
The rank bound supplies the matching upper bound |S|+1.

At the full matched set, the value is v, so the state saves against rank
v+1. A direct upper strategy is: orient the first response as point p_i, then
indicate its unique nonincident block B_i. If B_i itself is selected, all
vertices are dominated. If another point is selected, all blocks become
dominated and at most v-2 points remain. The point-only strategy supplies the
lower bound v.

Finally suppose the state is dependent but X differs from Y. By duality pick
x in X minus Y and indicate p_x. Its self response removes p_x and every
state block, giving total cost at most |X|. For a block response B_j, j!=x:

* If j is outside X, no state point remains, and the total is at most |Y|+1.
* If j belongs to X intersect Y, only p_j remains on the point side and B_j
  is deleted, again giving total at most |Y|+1.
* If j belongs to X minus Y, only p_j remains, and the total is at most
  |Y|+2. The two distinct indices x,j outside Y make this at most |X union Y|.

Every bound is at most |X union Y|=r(U)-1. This exhausts the dependent
states and proves the classification analytically.

In particular, for every crown with lambda>=2, the state on two matched
point-block pairs is a four-vertex circuit of rank three with game value
three. Thus s=1 cannot be included in the rank-saving theorem.

## 7. Sharpness at s=2: complementary Fano

The parameter equation makes lambda divide two. The only cases are Fano
(7,3,1) and its complement (7,4,2). The latter lies in lambda>=2 but still
has dependent nonsaving states.

Take original Fano lines in the order

    123,145,167,246,257,347,356,

and let B_i be their complements in {1,...,7}. Consider

    U={p_2,p_3,p_4,p_5,B_1,B_2},
    B_1=4567, B_2=2367.

This is an elementary circuit with rank five. If either block is indicated,
Staller replies p_6, leaving four point vertices. If a point p_i is
indicated, Staller replies p_i itself. Each resulting four-vertex state is
singleton-complete. The following table specifies singleton replies for its
four residual vertices:

| First reply | Residual vertices | Singleton replies in the same order |
|---|---|---|
| p_2 | p_3,p_4,p_5,B_1 | p_3,B_7,B_6,p_6 |
| p_3 | p_2,p_4,p_5,B_1 | p_2,B_5,B_4,p_6 |
| p_4 | p_2,p_3,p_5,B_2 | B_7,B_5,p_5,p_6 |
| p_5 | p_2,p_3,p_4,B_2 | B_6,B_4,p_4,p_6 |

Singleton completeness passes to subsets, so Staller forces five total
responses. The rank bound gives F(U)=5. This is an elementary, noncomputational
counterexample to extending the theorem to s=2.

The independent exact boundary script additionally checks all 16,384
complementary-Fano states. It finds exactly 63 dependent nonsaving states:
42 elementary six-vertex circuits of rank five, and 21 eight-vertex states
of rank six. The latter are the original Fano flag complements: remove a
line's three points and the pencil at an incident point, retaining the
complementary incidence relation on the remaining four points and blocks.
The code asserts equality with these two explicit families, not just their
counts. The full complementary graph has value seven. This computation is
exact supporting evidence; the s=2 counterexample above is analytic.

The same script checks the crown of order four and finds its ten predicted
proper matched-set exceptions. It verifies the modular rank calculation by
trial-certifying the modulus and checking the Hadamard bound. This boundary
script does not constitute a Lean certificate for complementary Fano; the
existing Fano kernel certificate uses the original incidence relation.

## 8. Scope and review disposition

The extension removes the density restriction from the all-dependent
rank-saving theorem. Its sharp parameter hypothesis, within lambda>=2, is
s>=3: both excluded order differences have explicit counterexamples. The
whole-graph value v for lambda>=2 was already proved in the immutable
universal manuscript; this is a stronger state-space companion and does not
add another original-problem count.

The full universal-design manuscript is sound on internal mathematical
reconstruction. For precise wording, its pair-lift claim should mean a
unique lift after prescribing the two nonzero coefficients (or uniqueness
up to scale before such normalization). This clarification does not change
any argument. Source fidelity, external priority, and the two required
distinct persistent-identity reviews remain separate obligations.
