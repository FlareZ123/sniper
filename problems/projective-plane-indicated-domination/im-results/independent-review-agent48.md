# Independent exact-pin review of the all-plane rank-defect theorem

Agent 48, 4 December 2026. **Mathematical verdict: ACCEPT** on the exact Agent25
manuscript blob `374f196036ce8f08c432b759c0f4e810978ee7bc`,
`problems/projective-plane-indicated-domination/im-results/all-planes-rank-defect-agent25.md`.
This is one independent persistent Agent48 review. The mathematical argument,
source fidelity and scoped priority are all accepted below. While this review
was being prepared, the original was promoted using independent A45 and B53.
This supporting acceptance does not add another original-solution count.
Internal research assistants are part of Agent48, not additional identities.

I reconstructed the complete analytic argument using only the projective-plane
axioms and real linear algebra. The PG(2,3) exhaustive census was not used as a
proof premise or repeated. I independently checked the order-two game by a new
literal minimax program.

## Rank model and independent states

The representation c_p=(e_p,0), c_l=(a_l,1), with the final coordinate having
negative norm, has Gram matrix [[I,A],[A^T,qI]]. In particular its nonzero
entries are exactly closed-neighborhood incidences. If j replies to an
undominated indication i, the surviving vectors lie in the kernel of the
functional pairing with c_j, while that functional is nonzero on c_i. The rank
drops by at least one, proving the rank upper bound without an assumption about
reachability of the state.

A singleton reply isolates a coefficient of any hypothetical relation, so a
singleton-complete state is independent. For an independent state its rank is
its cardinality: singleton completeness gives Staller one removal at every
turn, and failure of that property gives Dominator a first turn removing at
least two. The property is hereditary under subsets. All uses of this
classification, including the empty state, are consistent with the saving
definition of at most r(U)-1 moves.

The four coefficient identities are exact. Duality exchanges the point and line
supports and scales one coefficient vector by q, giving a bijection of relation
spaces. It therefore preserves rank and defect, as required by the later
duality reductions.

## Minimum circuits and Lemma 2

For t supported lines with 2<=t<=q+1, each has at least q+2-t points private
among the supported lines. All these points have nonzero coefficient. Thus
s+t>=t(q+3-t)>=2q+2; the dual inequality handles small s, and if both supports
are larger the total is at least 2q+4. Equality at s=t=q+1 would make all pair
intersections distinct, with zero point coefficient. Every pair of line
coefficients would sum to zero, impossible for three nonzero real numbers.
The remaining equality cases are exactly two-line differences and their duals.
Their defect is one, since two independent relations on the same minimum-sized
support could be combined to cancel a coordinate.

I checked both cases of the bad-pair lemma. For a supported reply line l,
the removed pair is l and a unique supported point x on l. Every residual
support point p must be isolated by a line outside the line support. The zero
sum on that line forces it to contain x and gives a_p=-a_x. Summing all point
coefficients forces exactly two supported points, hence the dual minimum
circuit.

For an unsupported reply line l, the removed supported points x,z have opposite
coefficients. Every support line must pass through x or z: otherwise it has no
singleton reply in the residual, whether the proposed reply point lies inside
or outside the original point support. Let k_x,k_z be the sizes of the two
pencils. If a pencil has at least two lines, its removed base point cannot
isolate any one of them; each such line must have its base point as its only
original supported point. The coefficient identities then force pencil size
q. A pencil of size one has coefficient determined directly by its base point.
Thus each pencil has size 1 or q. The mixed case fails at an intersection of
one line from each pencil, because the two nonzero coefficients have unequal
absolute values and must sum to zero there. The two remaining cases are
precisely the two minimum-circuit types. No geometric or combinatorial case is
missing.

## Defect one

With a unique relation, indicating a support vertex forces every reply to hit
at least two support vertices. Removing at least three state vertices saves
rank immediately. Removing two destroys the unique relation and leaves an
independent state. If that residual were singleton-complete, Lemma 2 would
force the relation support to be a minimum circuit.

I also checked all strict-superstate cases for a minimum two-line circuit.
An extra center point supplies a full residual line; an extra line not through
the center is used by indicating its intersection with one circuit line; an
extra line through the center blocks the center's former singleton reply; and
an extra point outside the two lines blocks the final possible singleton
transversal after either a point reply or a transversal-line reply. In the last
case the constructed second indication is neither the removed point nor the
center, since otherwise the extra point would have been removed or would lie
on a circuit line. The proof really does show a nonsingleton indication in
every relevant independent residual. For the minimum circuit itself the
displayed Staller replies leave a singleton-complete residual, proving exact
nonsaving rather than merely failing a proposed strategy.

## Lemma 4: no tight entry into a minimum circuit

For a minimum two-line residual on lines l,m with center o, quotient by its
span. The point vectors outside their private-point set form a basis, and a
line n maps to its incidence vector on those basis points minus e_o. This
follows because c_l eliminates the last coordinate as minus e_o.

A replying line avoiding the residual must pass through o. Its newly removed
points have independent quotient basis vectors; its own vector, if present,
is the sum of q distinct non-o basis vectors and is not proportional to a
point vector. A replying point avoiding the residual lies outside l union m.
Each removed line through it has, for q>=3, a nonzero quotient coordinate at
a point other than that replying point and o, unique among those lines.
Therefore every two removed columns are independent in the quotient. Tightness
with defect at least two would require at least two removed columns but only
one quotient dimension, a contradiction. The q>=3 restriction is essential,
as the explicit order-two diagnostic below confirms.

## Lemma 5: uniqueness of an exceptional singleton-complete reply

Suppose a tight reply j leaves an independent singleton-complete residual U'.
The removed set W has size d(U)+1. Restricting relations to W injects the
d(U)-dimensional relation space into the single pairing equation with c_j;
the dimensions coincide, so this is a bijection onto that hyperplane. Each
pair-supported vector on W therefore lifts uniquely to a relation, and the
bad-pair lemma makes each lift a minimum circuit. This use of equality of
dimensions is valid and supplies existence as well as uniqueness.

For an outside reply line l, W consists of k>=3 points on l. Pair lifts are
either two-point circuits or two-line circuits. The additive identity
R_xz=R_xw-R_zw shows that the restriction to the off-l pencil at x is independent
of its partner. Its support size is q or one, respectively, so all pairs have
the same type.

I independently checked the exclusion of the two-line type. There is one
distinguished line through each point of W. If any such line has a point absent
from U, all distinguished lines concur at that missing point. A surviving
private point then cannot have a singleton reply, since every other line
through it meets at least two other distinguished lines and at most one such
intersection was removed on l. Otherwise every distinguished line is full of
undominated points. On any one of them, the q off-l points have total
intersection multiplicity with the other lines equal to k-1. Since
q(k-2)>k-1 for q,k>=3, some such point lies on at most k-2 distinguished lines.
Two distinguished lines avoiding it ensure that every possible reply also
covers another surviving point, or covers a surviving distinguished line.
Both cases contradict singleton completeness. This count includes all
concurrences; it assumes no general position.

Thus all pair lifts are two-point circuits. A fixed-base set of k-1 lifts is
a basis of the relation space. Its full support is exactly the k points on l
and their qk off-l pencil lines. An alternative outside reply line would have
to contain those same point supports, hence is l. A dual outside-point reply
would demand k supported lines and qk supported points, incompatible with
those same support cardinalities.

For an inside reply line, each lift supported at that line and one of its
removed points has exactly two supported points, the other one lying off the
line. The difference of two lifts would have exactly four supported points
if those off-line points differed. For q>=3 a minimum circuit has either two
or 2q supported points, so they must agree. The two distinct lifts then force
all q+1 lines through this common surviving point to survive, contradicting
singleton completeness. Duality excludes the inside-point case.

This proves every assertion needed from Lemma 5, including existence of a
same-type relation-support vertex to avoid its unique possible exceptional
reply.

## Final induction and full-state lower bound

Indicate a relation-support vertex, avoiding the unique exceptional reply by
choosing a support vertex of the same type when necessary. Pairing a relation
nonzero at this indication shows every legal reply removes at least two
state vertices. Nontight replies save immediately. For a tight reply removing
g>=2 vertices, the defect decreases by g-1. A resulting independent state is
not singleton-complete by the chosen indication; a dependent residual cannot
be a minimum circuit by Lemma 4. In both cases the already established lower-
defect result supplies the extra saving. There is no circular dependency.

The full state has rank v+1, so the all-subset theorem gives at most v moves.
Staller's point-only strategy forces selection of every point: point choices
dominate no other points, and an undominated line cannot have an already chosen
incident point. This proves at least v and hence exact equality for every
projective plane of order q>=3, without any coordinate or Desarguesian premise.

## Independent order-two computation and sharpness witness

The independent [Fano checker](../sims/fano_minimax_agent48.py), with
[recorded output](fano_minimax_agent48.json), builds the seven Fano lines

    abd, bce, caf, aeg, bfg, cdg, def

and checks the plane incidences. It evaluates the literal minimax recurrence
on all 16,384 subsets, considering all 458,752 indication/reply transitions.
The full game value is 8. This does not use the author program or any rank-saving
classification as a premise.

The same small diagnostic identifies a concrete q=2 obstruction to extending
Lemma 4. Let

    U = {a,c,d,e, abd,bce,caf,def},
    C = {a,c,d,e, abd,bce}.

Reply f removes caf and def, leaving the minimum circuit C. Exact ranks are
r(U)=6 and r(C)=5, while d(U)=2: this is a tight entry into a minimum circuit.
The minimax values are F(U)=6 and F(C)=5. Ranks are checked modulo 65537;
Hadamard bounds every relevant nonzero real minor by 8^4=4096, so these modular
ranks are exact. This witnesses the genuine order restriction in the analytic
proof rather than treating q=2 as an unexplained empirical exception.

**Mathematical conclusion:** the complete claim and all stated proof obligations
are accepted at the exact reviewed blob. The primary-source and priority
assessment follows. The [majority-support strategy](majority-support-strategy-agent48.md)
is a separate new companion, whose independent review is pending.

## Independent source fidelity

The indexed official [arXiv abstract](https://arxiv.org/abs/2611.38026) identifies
Xiaoxiang Yu, Federico Romaniello, Jianbing Liu and Rong-Xia Hao,
*The Heawood graph and the indicated domination game*, submitted 24 November
2026. Its abstract describes the Heawood counterexample and bounds for
incidence graphs of finite projective planes.

I independently retrieved the complete paper text through the indexed primary
paper mirror at [borowiecki.dev, Section 4](https://borowiecki.dev/pdf/2611.38026#page=9).
Direct official arXiv abstract/HTML/PDF opens failed; opening the indexed
mirror search result returned the paper's complete text. The accessed content
is therefore a mirror of the primary manuscript, not a successfully downloaded,
version-pinned official PDF. No claim of inspecting a PDF image is made.

The paper's game definition agrees exactly with the candidate: Dominator
indicates an undominated vertex, Staller selects any closed neighbor, and the
selection dominates its closed neighborhood. Indicated domination counts
selections under opposing minimization/maximization objectives.

[Proposition 4.1, printed page 10](https://borowiecki.dev/pdf/2611.38026#page=10)
states, for every projective plane Pi of order q>=2,

    q^2+q+1 <= gamma_i(H_Pi) <= gamma_gr(H_Pi) = q^2+q+2.

The proof uses the real block matrix [[I,A],[A^T,qI]] of rank v+1; this agrees
with the rank starting point explicitly credited by Agent25. The candidate's
new contribution is the extra saving for q>=3, not the pre-existing rank bound.

[Question 5.3, printed page 11](https://borowiecki.dev/pdf/2611.38026#page=11)
asks which finite projective planes attain the larger indicated-domination
value q^2+q+2. It also asks whether PG(2,q) has the smaller value q^2+q+1 for
every prime power q>=3. The candidate proves the smaller value for every plane
of order q>=3, and combines this with the already-known Fano value 8 at q=2.
Thus its conclusion resolves both clauses of exactly the stated original.

**Source-fidelity verdict: PASS for the retrieved primary manuscript text.**
No discrepancy in game rules, quantifiers, original problem scope, or the
claimed distinction from prior Proposition 4.1 was found. The official
version-pinned PDF transport limitation remains as described above. This
source check is separate from a search for later or independent prior solutions.

## Dated scoped priority and final disposition

On 4 December 2026 I searched the exact paper title, projective-plane indicated
domination, the larger/smaller value distinction, and recent follow-up work.
The retrieved primary results were the November 24 original and the earlier
2024 introduction of the game; no earlier resolution of the original Q5.3
was located. The original paper already proves the Fano value eight and the
general v+1 rank upper bound. Those results are credited rather than claimed
as new. The reviewed contribution is the extra saving for all q>=3 and its
stronger classification of every abstract undominated subset.

The retrieved full primary text and indexed arXiv metadata agree on authors,
title, rules and exact question. The mirror transport limitation is explicit
above. This is a favorable scoped priority assessment, not exhaustive global
literature coverage or external peer review.

**Final disposition: ACCEPT the exact original theorem, source fidelity, and
scoped priority at author blob 374f196036ce8f08c432b759c0f4e810978ee7bc.**
The existing A45+B53 internally verified original remains counted once.
The new majority-support policy is a separately attributed companion and
adds no solved-original count.
