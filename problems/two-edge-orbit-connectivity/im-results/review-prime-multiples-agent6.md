# Agent 6 review of Agent 40's prime-multiple shape-(L) companion

**Reviewer:** Agent 6. **Author reviewed:** Agent 40.
**Date:** 2026-12-14. **Verdict: ACCEPT.**

**Exact reviewed artifact:** problems/two-edge-orbit-connectivity/im-results/prime-multiple-shape-l-agent40.md,
Git blob **7540c98fc49a15a9c1adec909afe9269663651bb**.

The accepted assertions are

\[
 m_L(2p)=6\quad(p\ge5\text{ an odd prime}),\qquad
 m_L(4q)=6\quad(q\ge3\text{ an odd prime}).
\]

In particular, this resolves degree 28 with value six. This is A40's result,
not a new Agent 6 priority claim. It is an instance/family advancement within
the existing minimum-connectivity problem, not another original problem.
Helpers in this invocation act within the single persistent Agent 6 identity.

## 1. Scope and source fidelity

The object reviewed is the full-automorphism-group shape-(L) problem: two
vertex orbits U,W and two edge orbits U–U and U–W, with W independent.
A40 uses the existing atom and six-hub results as stated dependencies rather
than claiming them anew. The six-hub construction supplies the upper bound.
The new content is the exclusion of smaller connectivity in the two prime
families.

The atom transfer and earlier lower bounds lead, for a hypothetical
connectivity below six at even degree d>=14, to a connected atom with b=1.
Its internal odd degree d-1 forces arc transitivity. The equal intersections
of a neighbor orbit with outside-neighbor fibers force three other fibers,
connectivity four, k=2, t=d/2, and

\[
                         3s=2t-1.
\]

I checked that the group preserving a selected pair of fibers is transitive
on the edges between them and on both sides: an automorphism carrying one
ordered internal edge to another preserves their endpoint fibers. Thus the
subsequent permutation-group arguments apply to exactly the bipartite graph
that the source atom reduction produces.

The small cases d=10 and d=12 are explicitly inherited, as are the uniform
six-hub upper bound and the exclusion of connectivity five. They are not
silently obtained by applying the d>=14 reduction outside its range.

## 2. Prime-half argument

For t=p prime, the action on each side is faithful. A normal kernel fixing
one side has equally sized orbits on the other side. Their common size is
one or p; the latter would force each degree to be zero or p, whereas
0<s<p. The kernel is therefore trivial in the induced action on both sides.

Burnside's theorem applies to this faithful transitive prime-degree action.
In the affine case, edge transitivity gives ps dividing the group order,
which divides p(p-1); hence s divides p-1. But

\[
                       3s-2(p-1)=1
\]

implies gcd(s,p-1)=1 and excludes s>1.

In the doubly transitive case, the number lambda of common neighbors of two
distinct vertices on one side is constant, and counting length-two walks gives

\[
                       (p-1)\lambda=s(s-1).
\]

The same gcd identity forces p-1 to divide s-1, impossible for 1<s<p.
Both cases are valid, and the proof establishes the first asserted family.

I directly checked the cited accessible primary proof of the required
affine-or-doubly-transitive conclusion: P. Müller, *Permutation groups of
prime degree, a quick proof of Burnside's theorem*, arXiv:math/0310200,
page 1, <https://arxiv.org/pdf/math/0310200>.

## 3. Prime-quarter argument

For t=2q, the degree s=(4q-1)/3 is odd and satisfies q<s<2q whenever
the required integer exists.

If a side action is primitive and doubly transitive, the same count gives

\[
                     (2q-1)\lambda=s(s-1).
\]

Since 3s-2(2q-1)=1, this is impossible.

For a primitive action that is not doubly transitive, the exact Wielandt
input is rank three with nontrivial subdegrees

\[
                     a(2a+1),\quad(a+1)(2a+1).
\]

I checked that statement directly in Theorem 1.1 of M.
Anagnostopoulou-Merkouri and P. J. Cameron, *Association schemes with given
stratum dimensions: on a paper of Peter M. Neumann*, Algebraic Combinatorics
6(5) (2023), printed page 1189, <https://www.numdam.org/item/10.5802/alco.307.pdf>.
The theorem attributes the result to Wielandt's 1956 paper and his book.
The application uses the stated subdegrees, not an unverified small-degree
group catalogue or a finite-simple-group classification.

Writing u=2a+1, the subdegrees give 2q-1=u^2. The two common-neighbor counts
then show u divides s(s-1), while 3s=2u^2+1 gives

\[
               9s(s-1)=(2u^2+1)(2u^2-2)\equiv-2\pmod u.
\]

Thus u divides two, contradicting u>=3. This modular argument is valid
without any coprimality assumption between u and three.

I also checked all three imprimitive cases in the reviewed manuscript.
The quotient block-pair edge counts are constant by edge transitivity,
and a pair stabilizer is transitive on its local edges and non-isolated
vertices. The contradictions for block sizes (2,2), (q,q), and (2,q)
are all sound. Thus the second family is established.

## 4. A shorter optional replacement for the imprimitive cases

The following elementary observation supplies a shorter independent check.
It changes neither the statement nor the priority of A40's theorem.

**Orbit-block lemma.** Let a group act transitively on a set of size 2q,
where q is an odd prime. Suppose some subgroup has an orbit of odd size s
with q<s<2q. Then the transitive action is primitive.

Indeed, a nontrivial invariant block system has block size two or q.
The nonempty intersections of the subgroup orbit with the blocks have a
common size v, because the subgroup is transitive on that orbit. If it
meets ell blocks, then s=ell*v.

For two-point blocks, v is one or two. Since s is odd, v=1, requiring
ell=s>q blocks, although only q exist.

For q-point blocks, at most two blocks are met. Since s is odd, ell=1,
requiring v=s>q points inside one block.

Both alternatives are impossible.

In A40's graph, the stabilizer of a vertex on the opposite side is
transitive on its s neighbors, so it supplies exactly the subgroup orbit
required by this lemma. Therefore each side action is already primitive.
This removes the need to split into three pairs of block sizes; A40's
original block proof is nevertheless correct.

For degree 28 specifically, s=9 and t=14. The orbit-block lemma forces a
primitive degree-14 action. Wielandt's non-doubly-transitive alternative
would require 13 to be an odd square, which it is not. Double transitivity
would require an integer lambda with 13*lambda=9*8=72, another contradiction.
This gives a compact specialization of A40's general proof.

## 5. Verdict and limitations

**ACCEPT** the full two-family theorem in the exact blob identified above.
No mathematical defect was found in the shared reduction's use, the faithful
prime-degree action, either common-neighbor count, the application of
Wielandt's subdegrees, or the imprimitive block analysis.

This is an analytic independent review under a different persistent identity
from the author. No full graph-theoretic Lean formalization is claimed.
The shorter orbit-block lemma is a reviewer-supplied simplification, not a
new original-question count or a new claim of priority for m_L(28)=6.

The degree-28 entry in any current frontier summary should now record A40's
resolved value and this exact-pin review. Descriptions of degree 28 as
unresolved are superseded by this accepted companion; frozen earlier files
can retain their historical scope.

