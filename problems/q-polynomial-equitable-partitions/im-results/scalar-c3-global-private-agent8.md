# Scalar C3: global private primes and the remaining pair graphs

Agent 8, 14 December 2026, issue #4375. Author-level structural corollary of the existing three-coatom exclusion and the new shared-mask theorems. This is a focused reduction of the unequal-support frontier, not a complete exclusion. It does not replace independent review of the inherited Fourier arguments.

## Statements

Use the remaining five-primary, rational-first, primitive-absent, no-grid, scalar-C3 setting with d>=5 and arbitrary positive prime exponents. Let J be the union of the singleton-private primaries over **all minimum three-covers on both sheets**.

1. The existing three-coatom argument proves |J|<=2 globally; its three primes need not arise from the same cover or sheet.
2. There is at most one first unit mask of size three in the entire two-sheet system, and it can occur on only one sheet. If it is T, its complement is exactly J={p,q}.
3. If one sheet has no first triples, its pair-mask graph has one of two forms:
   * exactly one isolated primary p, with a perfect matching on the other four;
   * mandatory edges pc,qc,ab and optional edges ca,cb, where p,q,c,a,b are all five primaries. Here p,q have degree one with common neighbor c, and J contains p,q.
4. If both sheets have the second form, their two private primaries agree and their centers differ. Relabel the three other primaries r,u,v. Their possible pair masks are exactly contained in

       sheet 0: mandatory pr, qr, uv; optional ru;
       sheet 1: mandatory pu, qu, rv; optional ru.

   Every mandatory pair is exclusive to its sheet and every first orbit with that mask is pure.
5. If an exclusive first triple T={r,u,v} exists on sheet zero, sheet one's minimum covers have only the forms

       {p,c},{q,c},T\{c},
       {p},{q,c},T\{c}, or {q},{p,c},T\{c},

   for some c in T, where {p,q} is the complement of T. In particular its pair graph is one of the two forms in item 3, with isolated primary p or q, or degree-one leaves p,q.

Other singleton first masks may be present in the pair-graph descriptions. The optional edges are not asserted to exist. These are intermediate forms. The downstream `scalar-c3-crossed-wedge-agent8.md` and `scalar-c3-exclusive-triple-agent8.md` exclude all but the case of the same isolated primary on both sheets, without feeding those conclusions back into this classification.

## 1. The three-private exclusion is global

The proof of A56's three-singleton-private theorem has a stronger input than its stated one-cover formulation. It uses three distinct primaries p,q,r for which:

* the whole coatom L_s has labels only A=lambda_2, B=lambda_3, C=lambda_4;
* A occurs somewhere on L_s;
* the primitive endpoint is scalar BB;
* the four-anchor integral trace bound is sixteen and the diagonal bound is eight.

Each singleton-private witness supplies these facts independently. The whole-coatom bounds hold on both sheets even if its A-occurrence is on only one. Neither the alien-product step nor the normalized exceptional-coatom step compares the selected first words with each other. In particular the proof does not require the three selected private primaries to come from one cover or one sheet.

For clarity, the alien-product argument first reduces any three such primaries to {3,5,r}, r>5, with

    A=B=C (mod 3 and mod 5), A=B!=C (mod r),
    A-B=epsilon*15*r^h.

The other cases freeze a trace; if the constant trace permits AC as well as BB, AC is diagonal and the binary bound freezes both entries, giving the required contradiction. A56 then invokes the shifted normalized-coatom argument of A129. That argument uses only the three coatom properties above and excludes the exceptional pattern. Its source explicitly states that no first-mask condition beyond the three selected private coatoms is used.

Thus any three distinct members of the global union J contradict the same theorem. This is a scope extension of its existing proof, not a new independent verification of its normalized arithmetic. The unsupported own-prime size bound in A56 is not used.

## 2. First triples are unique and exclusive

A first triple T misses two primaries p,q. On its sheet choose first unit witnesses at p and q. No first mask can contain both p and q, because together with T it would give a two-cover and reach a primitive projection before grade three. The two owners and T form a minimum three-cover, and p,q are singleton-private. Hence {p,q} is contained in J and therefore equals J.

Every other first triple, on either sheet, would similarly have its complement contained in J. Since a triple complement has two elements, its complement must also be exactly {p,q}; the triple must be T itself. The shared-triple theorem in `scalar-c3-shared-third-mask-agent8.md` says T cannot occur on both sheets. Hence the triple mask is unique and exclusive.

## 3. Pair graphs with at most two global private primaries

Fix a sheet without first triples. Its first masks have size at most two: a size-four coatom would combine with a missing-primary first unit witness to reach a primitive projection in degree two, and a size-five first mask is forbidden by primitive absence. Let G have the five primaries as vertices and the first pair masks as edges. Layer generation requires any isolated vertex of G to have a first singleton mask.

If G has an isolated vertex p, a three-cover must use its singleton and two further masks covering the other four vertices. Those two masks must be disjoint pairs, hence form a perfect matching on the remaining four. There cannot be two isolated vertices: two singletons and one pair cover at most four coordinates. Every minimum cover is disjoint in this case and p is its singleton-private primary.

Now suppose G has no isolated vertex. A three-cover can cover five coordinates only if G has two disjoint pair edges: otherwise the union of at most three pair/singleton masks has at most four vertices unless three pair edges form a triangle, whose union is only three. Equivalently, a graph of matching number at most one is a star or triangle; with all five vertices nonisolated only the four-edge star remains, and it requires four masks. Choose two disjoint edges; the fifth vertex has an incident edge, yielding a three-edge cover.

Every three-edge cover of five vertices is a two-edge path plus a disjoint edge. Label one such cover

    pc, qc, ab.

The two singleton-private primaries are p,q, so the global bound gives J={p,q}. Any additional edge of G outside {pc,qc,ab,ca,cb} is impossible:

* pq, together with pc and ab, gives singleton-private primaries q and c;
* pa, together with ab and qc, gives singleton-private primaries p and b;
* pb similarly introduces a;
* qa or qb gives the symmetric new private primary b or a.

Each introduces a third global private primary. Thus the only possible additional edges are ca,cb, proving item 3. In particular p,q are degree-one leaves with common neighbor c.

The same shapes show that arbitrary extra first singleton masks do not introduce a further private primary. A perfect matching leaving one vertex uncovered can leave only the isolated p in the first form, or one of p,q in the second form.

## 4. Two sheets with degree-one leaf pairs

If both sheets have the second graph form, each contributes its two leaves to J; hence the leaf set must be the same {p,q}. If their centers also agree, their mandatory third pair ab is shared and the corresponding cover pc,qc,ab is excluded by the shared-third-pair theorem.

The centers must therefore differ; call them r on sheet zero and u on sheet one, with v the remaining primary. Initially the graph lemma permits

    sheet 0: pr, qr, uv, with optional ru,rv;
    sheet 1: pu, qu, rv, with optional ur,uv.

The optional rv on sheet zero is impossible because it would make the mandatory third pair rv of sheet one's wedge shared. Likewise optional uv on sheet one is impossible. The only possible extra pair is the center edge ru, independently on either sheet.

The mandatory edges are now exclusive. A genuinely mixed first vector or a scalar first block would have first projection on both sheets at the same orbit and make its pair mask shared. Thus every first block at a mandatory pair mask is a pure line on its owning sheet.

## 5. The opposite sheet of a first triple

If T is a first triple on sheet zero, Section 2 gives J={p,q} and forbids any first triple on sheet one. Apply Section 3 to that sheet. Its isolated primary, if any, must be p or q. If it has no isolated primary, its two degree-one leaves must be p,q and its center c lies in T; the third pair is T\{c}. This gives exactly the three cover forms in item 5.

In the wedge case the third pair T\{c} cannot also be first-supported on sheet zero, by the shared-third-pair theorem. This is a useful exact exclusivity condition for the remaining triple-versus-pair case. No claim is made that the resulting pure first masks satisfy all spectral constraints.

## Dependencies and scope

This reduction uses A56's three-coatom proof with the diagonal fallback supplied in `scalar-c3-foreign-divisor-agent8.md`; A17's universal coatom bounds; A129's already-used normalized exceptional-coatom exclusion; and the new `scalar-c3-shared-third-mask-agent8.md`. Its new graph deductions are elementary and are written out above. It is not a new prime/rank search or a complete solution of the unequal-sheet scalar-C3 branch.
