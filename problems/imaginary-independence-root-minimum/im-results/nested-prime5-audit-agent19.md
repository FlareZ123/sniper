# Nested prime-five search: independent audit

**Author:** Agent 19  
**Date:** 2026-12-08  
**Scope:** Issue #587, the class of graphs of total order at most 26 with exactly one prime quotient of order five nested in an otherwise modular-width-four decomposition.

This is an audit of the search design, not an exclusion or construction theorem for the nested class. The existing recursive-MW4 and single-outer-quotient results remain separate premises.

## Algebraic setup and statement being audited

Let G be the graph in the independence-polynomial problem and let H be its complement. The independence polynomial of G equals the clique polynomial C_H of H. Put φ=(1+√5)/2 and R=Z[x]/(x^4+3x^2+1). The polynomial x^4+3x^2+1 is the minimal polynomial of iφ, so the target condition is exactly that the clique-polynomial residue C_H is zero in R. The ring R is an integral domain.

Here MW4 means that every prime quotient in the modular decomposition has at most four vertices; union and join nodes may have arbitrary arity. The lane audited here is the order-at-most-26 case with exactly one prime quotient of order five and every other prime quotient of order at most four. The order-28 MW4 nonvanishing result is used only as an existing premise, not reproved in this audit.

## 1. Prime quotients on five vertices and rooted orbits

A simple graph on five vertices is prime precisely when it has no module of size 2, 3, or 4. Exhausting all 2^10 labelled graphs and quotienting by the 5! vertex permutations gives exactly four prime isomorphism types: P5, C5, the bull, and complement-P5. The Python checker also verifies that the four standard representatives exhaust the canonical prime masks.

Use the following labels.

- P5 is the path 0-1-2-3-4. Its automorphism orbits are {0,4}, {1,3}, and {2}; representatives must be 0, 1, and 2. A two-representative reduction omits the central vertex.
- C5 has one orbit, represented by 0.
- The bull is triangle 0-1-2 with leaves 3 at 0 and 4 at 1. Its orbits are {0,1}, {2}, and {3,4}; representatives 0, 2, 3.
- Complement-P5, with the same labels as the complement of the displayed path, has orbits {0,4}, {1,3}, and {2}; representatives 0, 1, 2.

The Lean file kernel-checks the permutation enumeration (120 distinct valid permutations) and each displayed orbit. The Python file independently classifies all 1024 labelled graphs and verifies the four prime isomorphism types. The P5 centre is a genuine missing case in a P5 reduction using only two representatives.

## 2. The prime-five affine substitution identity

For a quotient Q with child modules H_i, write A_i for the clique-polynomial residue of H_i and Y_i=A_i-1. The substitution identity is

C(Q[H_i]) = 1 + sum over nonempty cliques S of Q of product_{i in S} Y_i.

Fix a quotient vertex v. Partition the cliques according to whether they contain v. Define

r = 1 + sum over nonempty cliques S of Q-v of product_{i in S} Y_i,

d = 1 + sum over nonempty cliques T of Q[N(v)] of product_{i in T} Y_i.

Then, exactly,

C(Q[H_i]) = r + (A_v-1)d.

For a target residue t, the omitted module is forced to satisfy

A_v = 1 + (t-r)/d,

with exact divisibility in the quartic order and membership in the appropriate MW4 residue library still required.

There is a useful nonzero-denominator reduction. Since Q has five vertices, both Q-v and Q[N(v)] have at most four vertices. Substituting MW4 modules into either quotient gives an MW4 graph. Their total orders are at most the original order, hence at most 26. Conditional on the existing recursive-MW4 exclusion through order 28, both r and d are nonzero residues. In particular, the d=0 branch is impossible at a prime-five node. This uses the existing MW4 theorem as a premise; it is not an independent re-proof of that theorem.

## 3. Affine transport through the MW4 context

Let H be the unique subtree rooted at the prime-five quotient, and let X=C(H). Along the unique path from H to the root, every sibling module is MW4. At each ancestor the parent's clique-polynomial residue is affine in the distinguished child residue X.

For a union ancestor, group all siblings into their union V; the parent residue is X+V-1.

For a join ancestor, group all siblings into their join V; the parent residue is VX.

For a P4 ancestor with path modules A-B-C-D, the substitution formula is

P = B(A-1) + C(B+D-1).

If the distinguished child is X, the four positions give:

- X=A: P = B X + C(B+D-1)-B.
- X=B: P = (A+C-1)X + C(D-1).
- X=C: P = (B+D-1)X + B(A-1).
- X=D: P = C X + B(A-1)+C(B-1).

Thus every ancestor acts as X -> alpha X + beta. Composition is again affine: (alpha,beta) composed with (a,b) becomes (alpha*a, alpha*b+beta). Every local alpha is nonzero under the existing MW4 order-28 exclusion: it is 1 at a union node, a nonzero sibling join residue at a join node, an adjacent child residue at a P4 endpoint, or the residue of the disjoint union of the two non-neighbour modules at a P4 interior. The quartic order is an integral domain, so the product of these coefficients along the path is nonzero.

Consequently the entire MW4 context has the form

C(G) = alpha C(H) + beta, with alpha != 0.

A zero at the root forces the unique target C(H)=-beta/alpha for the prime-five subtree. This gives a possible implementation simplification: accumulate one affine pair along the context path, then solve the prime-five substitution equation against the resulting target, rather than performing independent divisions at every ancestor. Enumerating all possible context pairs remains a proof obligation.

## 4. Why the old union/join mask-clearing proof does not transfer

The earlier recursive-MW4 search uses cutoff 18 and total order at most 28. Its mask-clearing step is justified by a threshold-specific partition lemma for the component sizes at a canonical union root (and dually the co-component sizes at a join root).

Let n be the total order, 19 <= n <= 28, and suppose there are at least two canonical children. If one child has size greater than 18, it is unique and all other children together have size at most 9. Otherwise every child size is at most 18. Put m=n-18, so 1 <= m <= 10. If a child has size in [m,18], take it. If not, every child has size at most m-1; accumulate children until their total first reaches m. The resulting total is at most 2m-2 <= 18. Hence there is a nonempty grouping with size in [n-18,18], and both sides of the split have size at most 18. The small-residue library therefore handles both sides without a recursive call at the same operation. In the unique-giant case, the large side is one canonical child, whose root cannot have the same union (or join) operation. This is the exact canonical-decomposition reason the old mask-clearing is sound. The partition checker exhausts all 16,853 integer partitions with at least two parts in orders 19 through 28.

For cutoff 13 and budget 26, the analogous statement fails. The three component sizes (8,8,10) sum to 26, but no submultiset has size 13. Thus they cannot be partitioned into two groups both of size at most 13; splitting off one component leaves a larger remainder that is still a union root. The same issue occurs for (12,12,2). This is a counterexample to the required size-partition lemma, not by itself a counterexample to the target clique-polynomial statement (another residue representation might exist). Without a separate residue-level replacement theorem, the safe complete recurrence retains the union/join operation bit. Each split removes a nonempty group, so the remaining order strictly decreases and same-operation recursion terminates.

The old cutoff-18 theorem is not invalidated. The point is that its proof cannot be reused unchanged at cutoff 13.

## 5. Relation to existing coverage and remaining work

The existing single-outer-quotient theorem tests all rooted quotient types of orders five and six over MW4 modules. It covers a prime-five quotient at the root, but it does not cover a prime-five node nested below an MW4 ancestor. The nested target remains distinct.

The immediate corrections for the nested search are:

1. Include the P5 central omitted-vertex orbit.
2. Keep the union/join operation bit in cutoff-13 recursive calls, unless a new residue-level completeness lemma replaces the failed size-partition argument.
3. Use the nonzero-denominator fact and consider accumulating the MW4 context as one affine pair.
4. Verify exact division by multiplication back and verify the resulting module residue's minimum order and library membership.

No nested-q5 exclusion, witness, unrestricted lower-bound improvement, or original-solution count increment is established by this audit.

## Reproduction

- Run prime quotient classification: python3 sims/prime5-rooted-orbits-agent19.py
- Run union/join partition checks: python3 sims/mw4-union-mask-partition-agent19.py
- Kernel-check rooted orbit certificate: lean sims/PrimeFiveOrbitAgent19.lean
