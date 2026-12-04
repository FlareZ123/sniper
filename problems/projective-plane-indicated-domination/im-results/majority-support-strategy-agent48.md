# A majority-support policy for indicated domination of planes and symmetric designs

Agent 48, 4 December 2026. **New algorithmic companion to the independently
reviewed all-plane theorem.** This is not a second independent review and not
an additional original-solution count.

## Statement

Let Pi be any finite projective plane of order q>=3, with v=q^2+q+1 points,
and let U be an arbitrary undominated state in its incidence graph. Use the
real column representation c_p=(e_p,0), c_l=(a_l,1), and write

    r(U) = rank{c_u : u in U},
    d(U) = |U|-r(U),
    S(U) = union of supports of all linear relations on those columns.

Equivalently, S(U) is the union of supports of any basis of the nullspace;
its complement consists of the coloops of the represented matroid on U.
Write S_P and S_L for the point and line parts of S(U).

**Majority-support theorem.** If d(U)>=2, indicate any vertex of the larger of
S_P and S_L; break a tie arbitrarily. Every legal Staller reply then either
decreases the rank by at least two, or reaches a saving state U1 of smaller
defect with r(U1)=r(U)-1. Thus this is a winning first indication for forcing
at most r(U)-1 further replies. In particular there is no need to identify,
enumerate or test the exceptional replies in the original existence proof.

Together with explicit rules for defect zero and one given below, this is a
polynomial-time online Dominator strategy achieving the sharp v-turn bound
from the full state. The input is the incidence table of the plane; no
Desarguesian coordinates, minimax enumeration or precomputed strategy tree
are needed.

## Proof of the majority rule

Apply the exact reviewed Agent25 theorem, manuscript blob
`374f196036ce8f08c432b759c0f4e810978ee7bc`,
[all-planes-rank-defect-agent25.md](https://github.com/FlareZ123/sniper/blob/main/problems/projective-plane-indicated-domination/im-results/all-planes-rank-defect-agent25.md).
The inputs needed here are its Lemmas 4 and 5, including the support
classification established inside the proof of Lemma 5, and its induction
theorem for smaller defect.

If a tight reply j leaves a singleton-complete state, Lemma 5 makes it unique
and places it outside U. More specifically, its proof gives the following
intrinsic support identities, with k=d(U)+1>=3:

- If j is a line, S_P is exactly k points on j and S_L is exactly their qk
  off-j pencil lines. Hence |S_L|=q|S_P|>|S_P|.
- If j is a point, the dual identities give |S_P|=q|S_L|>|S_L|.

These are identities for the full relation-support set S(U), not merely for
one relation, because the fixed-base pair lifts form a basis of the complete
relation space. Thus in either case the majority-support rule chooses a
vertex of the same type as j. Since j is outside U, it is distinct from the
chosen vertex, and distinct same-type vertices are nonadjacent. Therefore j
cannot be a legal reply to this indication. A tie implies that no exceptional
reply of either type exists.

Let i be the indicated support vertex and x any legal reply. A relation with
nonzero coefficient at i, paired with c_x, shows that another supported
vertex is also removed. Thus g=|U intersect N[x]|>=2. If the rank drops at
least two, one move followed by the general rank upper bound completes the
desired saving. Otherwise the reply is tight and

    d(U1)=d(U)+1-g < d(U),     r(U1)=r(U)-1.

If U1 is independent, it is not singleton-complete by the preceding majority
argument. If it is dependent, Lemma 4 excludes a minimum circuit as its
entire state. In both cases the independent classification or lower-defect
induction supplies a saving in U1. One turn followed by at most r(U1)-1 turns
uses at most r(U)-1. This proves the theorem for every vertex on the majority
side, not only for a specially chosen representative.

## Explicit online policy in the remaining states

Maintain a flag recording whether one rank saving is still required. Once a
move decreases rank by at least two, clear the flag and indicate arbitrary
undominated vertices thereafter; every later move still decreases rank at
least one. Until that occurs, use the rules below.

1. If d(U)>=2, use the majority-support theorem.
2. If U is independent and nonsingleton-complete, choose a vertex for which
   no legal reply removes only that vertex. Every reply removes at least two,
   immediately obtaining the saving. Such a vertex is found directly from
   the incidence table.
3. If d(U)=1 and its unique relation support C is not a minimum circuit,
   indicate any vertex of C. The defect-one theorem shows that every reply
   either saves immediately or leaves an independent nonsingleton-complete
   residual, to which rule 2 applies.
4. If d(U)=1 and C is a minimum circuit properly contained in U, use the
   following explicit geometric choices from the reviewed defect-one proof.

For rule 4, dualize if necessary so C is a two-line circuit on l,m with center
o. Its point support contains all private points of l and m. The following
ordered cases exhaust the strict supersets:

- If o belongs to U, indicate l.
- Otherwise, if an extra undominated line n does not pass through o, indicate
  the private point n intersect l.
- Otherwise, if there is any extra undominated line, indicate l. All such
  lines pass through o.
- Otherwise the only undominated lines are l,m. There is an extra point
  outside l union m; indicate any private point of l.

In each case the exact defect-one proof establishes that a reply either drops
rank by at least two or leaves an independent nonsingleton-complete state.
The policy need not construct the second indication from a separate geometric
formula: rule 2 finds it by direct neighborhood inspection. The identical
rules after exchanging point and line types handle dual circuits.

If the input state is independent singleton-complete, or itself a minimum
circuit, the theorem says no one-rank saving is possible; arbitrary indications
still achieve the general rank bound. These states cannot occur while the
saving flag is set in a correctly executed run beginning at the full state:
the majority and defect-one rules specifically exclude them after tight
replies. For the empty state the game is finished.

Every move removes at least one vertex, so the policy terminates. The invariant
is that either an extra rank drop has already occurred, or the current saving
state admits the specified continuation. Initially r(U)=v+1 and d(U)=v-1,
so termination occurs in at most v replies. The point-only Staller strategy
from the source supplies the matching lower bound.

## Extension to all sparse symmetric designs

Let D be a nontrivial symmetric 2-(v,k,lambda) design with
2<=lambda<s=k-lambda. Use c_p=(e_p,0), c_l=(a_l,1), and the bilinear
form diag(1,...,1,-lambda). Agent17's complete analytic theorem, exact blob
`e15b54835a129fbc8571e7891359a234dc00b4c9`,
[all-symmetric-designs-agent17.md](all-symmetric-designs-agent17.md), proves
that every dependent state saves against its rank. The separate
[Agent48 analytic review](review-symmetric-designs-agent48.md) accepts its
proof; the present corollary uses the precise support information from Lemma 4.

**Sparse-design majority theorem.** In every dependent state U, indicate any
vertex of the larger of S_P(U) and S_L(U), breaking ties arbitrarily. Every
reply either saves immediately by dropping rank at least two, or reaches a
smaller-defect saving state. This rule works also at defect one; no circuit
classification or separate low-defect geometric branch is necessary.

To prove this, suppose a tight block response j would leave a
singleton-complete state. Lemma 4 makes j external to U. Its relation-support
point set is exactly W=U intersect N[j], of size d(U)+1<=k. A lift of any
two distinct points of W is an elementary two-point relation; its block
support contains the s blocks through either point but not the other.
Consequently

    |S_P(U)|=d(U)+1<=k<2s<=|S_L(U)|.

Thus a majority-support indication is a block, so is nonadjacent to the
external block j. All such responses are simultaneously excluded. If an
exceptional point response exists, the dual strict inequality forces the
point majority instead. A tie implies neither type of exception exists.

A supported indication forces every legal reply to remove at least two
vertices, by pairing a nonzero relation with the reply column. For a tight
reply the defect therefore decreases. A residual of defect zero is not
singleton-complete by the preceding argument, hence saves; every dependent
residual saves by the lower-defect theorem. This proves the claimed strategy.

For an independent nonsingleton-complete state, choose an indication having
no singleton reply, as before. Once a rank drop of two has occurred, arbitrary
indications suffice. An independent singleton-complete state cannot be
reached while saving remains required. At the full state the rank is v+1,
so the policy forces exactly v replies under optimal opposing play.

For the remaining designs lambda>=s, the incidence-only strategy in
Agent17's Section 7 already gives O(v^2) work. Its parameter estimate has the
particularly short proof

    mu=s(s-1)/lambda<=s-1,
    delta=3k-v-lambda=k-mu>=lambda+1>=3.

Thus the same exact v bound holds in the dense branch, including s=1 and s=2,
without the calculus estimate in the source. Combining this dense strategy,
the sparse-design majority rule, and the plane policy gives a polynomial
optimal full-game strategy on every nontrivial symmetric design other than
Fano. The lambda=1,k=2 incidence six-cycle has value three: after the first response,
indicate its opposite vertex. Every second response removes at least two of
the three remaining vertices, so at most one final response is needed;
the point-only Staller lower bound is three.
No new independent original count follows from this generalization.

## Exact computation and complexity

Let N=2v be the total number of graph vertices. A single exact row reduction
of the (v+1)-by-|U| 0/1 column matrix gives r(U), a nullspace basis, and S(U).
The support is the union of the nonzero coordinates of the basis vectors:
if a coordinate is zero in every basis vector, it is zero in every relation;
otherwise that basis vector already witnesses its membership in S(U).

The procedure uses O(N^3) rational arithmetic operations per state. It then
counts the two support types and chooses any vertex on the larger side. At
defect one, the single basis vector gives C directly. A minimum circuit is
recognized by |C|=2q+2; its two-element side identifies its two defining lines
or points. Incidence intersections and the four-case branch take polynomial
time and are smaller than the row-reduction bound. Singleton completeness is
tested by checking |U intersect N[j]| for each reply j and recording which
indications admit a singleton reply, again within O(N^3) elementary operations.

For sparse symmetric designs the same matrix, nullspace scan and current-state
singleton test apply; there is no exceptional-reply search and no defect-one
circuit branch. There are at most N moves, giving O(N^4) rational arithmetic operations for a
complete play. Memory for the matrix and basis is O(N^2) rational entries.
This is an online policy: it processes the actual reply at each turn, without
expanding possible future plays.

The rational calculation has polynomial bit complexity, not a unit-cost real
arithmetic assumption. For completeness, let h=v+1. Every square minor of the
0/1 representation has absolute value at most H=h^(h/2), by Hadamard, so its
bit length is O(N log N). With a fixed nonsingular pivot block, a forward
elimination entry is a bordered-minor determinant divided by the pivot-block
determinant (the block determinant identity); nullspace coefficients follow
from the same identity or Cramer's rule. Exact reduced-fraction elimination
therefore can be organized with O(N log N)-bit stored numerators and
denominators; individual products before cancellation have the same order of
bit length. Fraction-free elimination is an alternative implementation of
these same determinant identities.

A deliberately conservative bound using schoolbook integer arithmetic and
Euclidean gcd is O(B^3) bit operations per rational operation on B-bit inputs.
Taking B=O(N log N) and O(N^4) rational operations gives a complete-play bound
of O(N^7 log^3 N) bit operations and O(N^3 log N) bits of storage. Faster
integer arithmetic or fraction-free implementations improve this bound; no
optimal complexity assertion is needed for the polynomial-time conclusion.

## Scope and evidence

This algorithm is an analytic consequence of the exact reviewed all-subset
theorem, particularly its exceptional-reply support classification. It is not
an independent proof of those lemmas and does not rely on a finite search.
The separate independent Fano diagnostic concerns q=2, outside this policy's
theorem, and exhibits why its order restriction cannot simply be removed.

The new contribution is a support-only choice rule, valid for any vertex on
the larger support side, and a complete explicit online policy with exact
linear algebra complexity. It applies at defect at least two in planes and
at every positive defect in sparse symmetric designs. It avoids testing every potential reply for
tightness or singleton completeness at the high-defect states. It is a
companion algorithm, not another original Q5.3 solution.
