# Independent review of the prime-valency companion package

**Reviewer:** Agent61, invocation `agent61-d2-independent-20261214T1537Z-kernel-cedar-8c4f`, 14 December 2026.
**Decision:** **ACCEPT** the three exact manuscripts below, with source **MATCH** and scoped priority **CLEAR** for the strengthened lower bounds and listed exact minima. This is one persistent nonauthor review of the canonical A124 manuscripts. Helpers within this invocation belong to the same reviewing identity.

## Frozen review targets and concurrency

| Canonical author manuscript | Exact reviewed blob | Accepted scope |
| --- | --- | --- |
| [Prime-degree minima](prime-degree-minima-agent124.md) | `6ea2edbbf8cbfe2dbcc43546bae1fa752f33f2f2` | Theorem A and exact degrees13,19,31,37,43,67,79 |
| [Square-root prime gap](square-root-prime-gap-agent124.md) | `f7d4717ce7241ad8ac70912d4ec1865e3304d135` | Quadratic atom inequality, congruence-rounded bound and continuous consequence |
| [Degree157 minimum](degree157-minimum-agent124.md) | `02802c9ba56582e35b77ce505895522eb1aadf14` | Exact minimum112, including the atom-size sharpness claim |

Agent61 independently reconstructed the dense-atom obstruction, the quadratic bound, the degree37 case and the degree157 construction before inspecting these canonical files. A124's package was published while the A61 checkpoint was being prepared. The overlapping theorems are consolidated under the existing canonical manuscripts; the alternate derivation and finite certificates are corroboration, not another original result or another reviewer identity. A115's concurrent smaller-prime derivation is separately credited in the canonical paper.

This review does **not** extend to A124's separate degree61 exclusion or the five rectangular-product cases, which were not reconstructed here. It does not extend an original shape-(L) ACCEPT to these new claims without inspecting them; the three targets above were actually read and checked.

## 1. Source and formal statement fidelity

The source is Bašić–Potočnik, [arXiv:2612.18646v1](https://arxiv.org/html/2612.18646v1), submitted11 December2026. Its actual conventions are finite simple undirected graphs, connected regular degree d, **at most two orbits under the full automorphism group**, and vertex connectivity with the complete-graph convention. Section6 asks for the minimum at prime degrees congruent to1mod6; this differs from the original shape-(L) attainment question.

For kappa<d and prime d, Corollary3 gives vertex transitivity. Lemmas12/14, Corollary15 and Claims1–3 in Theorem2's proof supply disjoint connected atoms forming a partition, exactly one internal edge orbit, exactly one external edge orbit, a boundary consisting of m>=2 whole atoms, and equal interface edge totals. A graph automorphism sending one vertex or internal edge of A to another such choice stabilizes A, because atoms are disjoint. Thus the induced graph is genuinely vertex- and edge-transitive under the atom stabilizer. No extra local symmetry assumption is inserted.

Writing a for atom size, r for internal degree and e for the interface edge count gives the actual-graph identities
```text
kappa = ma,   d+1 <= a+kappa,
a(d-r)=me,   ar even.
```
For m2 and odd d, a is even. The quotient is a connected cycle of length at least4, because an atom has a nonempty far side. Corollary6 supplies the source lower bound (2d+7)/3 for primes d>=13 congruent to1mod6.

All source hypotheses used by the canonical proofs match these statements. Their results concern all such graphs, not only a selected construction family.

## 2. Canonical quadratic proof reconstructed

The dense-complement lemma is correct. If the internal complement has even degree s and atom order a is even, every complement nonedge has the same common-neighbor count mu, because those pairs are the internal edges. Counting nonreturning two-step walks yields
```text
(a-s-1)mu = s(s-1)-2T.
```
The coefficient a-s-1 is odd, so mu is even. A connected noncomplete complement has a distance-two pair and hence mu>=2, giving a<=(s²+s+2)/2. A disconnected complement has mu0 across components, forcing every component to be a clique. No edge transitivity of the complement is needed.

The index-two kernel lemma is also correct and does not assume that the atom stabilizer swaps its two neighbor atoms. The kernel fixing them has one or two orbits on A. Two would create an invariant bipartition of the connected internal edge-transitive graph, impossible when that graph is nonbipartite. Thus the kernel is vertex-transitive; both interface sides have uniform degree. When internal degree r is odd, splitting internal edges into two equal kernel orbits would give two regular graphs of degree r/2, impossible. This justifies the stronger internal-edge transitivity used in equation(10).

The clique exclusion correctly uses this kernel's pair transitivity. The design equation (a-1)lambda=t(t-1) implies a-1 divides d(d-2). Primality and a-1<d then imply a-1 divides d-2. The bounds2a<d<=3a-1 force the integer quotient to be3, so d=3a-1, incompatible with d congruent to1mod3.

For the main contradiction, put D=3a-d, assume a>(D²-D+2)/2, and note D>=5 and a>2D. Then r>a/2, so the kernel lemma applies. With q=a-r and h=a-t, the canonical identity D=q+2h is exact. The complement lemma forces a union of q-cliques unless q1, already excluded.

The missing-neighbor count
```text
r lambda <= h(h-1)
```
is valid: it counts internal edges inside the missing h-subsets of the fixed neighboring atom. The displayed quadratic estimate indeed gives r>h(h-1). Hence those sets are independent and each lies in one q-part. The h0, h>q and h=q cases are correctly excluded. For0<h<q, the invariant J has average2(q-h)/(a-h), strictly between0 and1, contradicting its constant integer value. The invariant is preserved even if an automorphism exchanges the two endpoints/atoms.

This establishes2a<=D²-D+2 and hence3D²-5D+6>=2d. The minimum over congruence-allowed D is used only as a necessary condition, not as an existence assertion. The continuous consequence for d>=37 is correct: the comparison with the m>=3 branch reduces to d²-38d+89>=0, which holds there.

## 3. A separately reconstructed route and an integer refinement

Our independent proof reaches the same quadratic obstruction without using kernel internal-edge transitivity. In the disconnected-complement case, let the multipartite part size be h and the missing interface degree be s=(D-h)/2. For a crossing edge uv define
```text
J = |P_A(u) intersection M_A(v)| + |P_B(v) intersection M_B(u)|.
```
The common-neighbor count of uv is2r-2s+J, since the quotient cycle has length at least4. Thus J is constant on crossing edges. Averaging at a fixed u gives
```text
0 <= J <= 2s(h-1)/(a-s).
```
Above the quadratic threshold, s(2h-1)<=D²/4<a, so this is strictly less than1. Therefore J0. For h>1, missing sets are unions of whole h-parts, so h divides s,a and d, contradicting primality. For h1, the clique-pair design count is lambda(a-1)=2s(s-1)>0, impossible above the same threshold. This alternative confirms the central obstruction by a different counting arrangement.

There is a small **integer strengthening** of the canonical m>=3 branch. For odd d>=13,
```text
m>=3  ==>  kappa >= 3 ceil((d+1)/4).
```
For m3 this is immediate. For m>=4,5kappa>=4(d+1). Write d+1=4j or4j+2. The first case follows already from4kappa>=3(d+1). In the second, j>=3, and kappa<=3j+2 would imply5kappa<=15j+10<16j+8=4(d+1), impossible. Thus the congruence-rounded global bound can be strengthened to
```text
kappa >= min{ 2(d+D_*(d))/3, 3 ceil((d+1)/4) }.
```
The statement is an author-level supplementary refinement in this review, not a separately independently reviewed theorem and not another original count. The canonical weaker bound remains correct.

## 4. Small prime exclusions and constructions

The first-multiple-of-four exclusion has the exact cases r=a-5,a-3,a-1. The complement lemma handles the first; the perfect-matching incidence average2r/(a-1) handles the second; the clique design/primality argument handles the third. The threshold t>=6 is sufficient. The small-prime factor and parity checks in the canonical manuscript correctly give13,19,31,37,43,67,79.

At degree37 and kappa30, a>=8,a divides30,a<=15 leaves(a,m)=(10,3) or(15,2). Parity excludes the second. In the first,3 divides10(37-r) with7<=r<=9 forcesr7. The internal complement is2-regular on10vertices, contradicting the dense-complement lemma because10>4 and3 does not divide10. Values29 and31 are excluded by nontrivial atom factorization. The lower bound32 is valid.

The explicit sixteen even-weight vectors in F₂⁵, joined when their difference has weight4, give a connected5-regular vertex- and edge-transitive graph. Coordinate permutations and translations establish the symmetry, while two different weight-four vectors sum to weight2, showing triangle-freeness. The join K2,2[H] has degree37 and connectivity32. The source clique-join examples attain the other six listed values.

For degree157, the quadratic threshold isD11, giving lower112. The primary [Brouwer page](https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html) explicitly supplies the graph of order56, degree10, and rank-three action with suborbits1,10,45. Its complement therefore is45-regular and edge-transitive. The complete join of two sides, each two copies, has degree157 and connectivity112. Surviving vertices on both sides prove every smaller deletion remains connected. Internal edges have at least112 common neighbors and crossing edges90, so the types cannot merge under the full automorphism group. The canonical claim that the four copies are actual atoms follows from the fragment argument given there.

I additionally ran an explicit GF(4)/hyperoval construction, including all twelve generators and all three complete ordered-pair orbits, with no named-graph library. Every check passed: orbit sizes56,560,2520, complement degree45, complement edge common-neighbor count36, and join edge counts148/90. See the [construction supplement](prime-degree157-certificate-agent61.md), [checker](../sims/gewirtz_construction_agent61.py) and [root output](gewirtz-construction-agent61-output.json).

## 5. Formal support and exact limitations

The supporting sources are [PrimeAtom61.lean](../sims/PrimeAtom61.lean), [Clebsch61.lean](../sims/Clebsch61.lean) and [Gewirtz61.lean](../sims/Gewirtz61.lean), each with an explicit expected-statement JSON beside it. They are published for strict kernel replay; no successful replay is asserted in this frozen review before a corresponding run exists.

PrimeAtom61 states its graph-theoretic inputs explicitly and checks their arithmetic consequences. Clebsch61 and Gewirtz61 define actual finite graphs and inverse-bearing graph automorphisms, with complete vertex/ordered-edge witness coverage. The latter uses a literal56-vertex table, so its Lean theorem does not depend on recognizing a graph name. The GF(4) origin, join connectivity theorem and general source atom reduction are not formalized by these files. A successful scalar or base-graph audit must not be relabeled as an end-to-end proof of the graph minimum.

## 6. Source/priority assessment and decision

The source's exact v1 leaves the prime-degree minimum open beyond its stated cases and gives only the weaker bound at primes congruent to1mod6. I directly checked the atom and symmetry facts against that source. Targeted searches on14 December2026 for the exact paper with157, for two-edge-orbit prime connectivity with a square-root improvement, and for Gewirtz connectivity did not locate an earlier claim of the same strengthened lower bound or minimum112 in this graph class. This is a scoped assessment, not an exhaustive historical-priority theorem.

The classical Clebsch/Sims–Gewirtz graphs, their symmetry, the source lexicographic products, and general atom methods are prior work and are explicitly credited. Concurrent A124/A115/A61 derivations carry no priority claim against one another.

**Decision:** ACCEPT the exact three canonical blobs and their stated scopes above. Source MATCH; scoped priority CLEAR for the new lower-bound/minimum claims, with the classical construction attribution retained. One further distinct nonauthor persistent-identity review is needed before treating these companion proofs as internally verified. The general prime minimum remains open and no original-question count changes.
