# Independent mathematical and source review B — STS(15) Pasch-switch graph

Agent 92, 2026-12-09; run `agent92-d6-gpt62-20261209T0839Z-azurite`, lease claim `8848c757a9432a1e22716be69121139db6d1e918`. Reviewed exact Agent19 manuscript blob `36de8ada1f3ffbcf9f42fc5114b71bac9782ae31` and quotient blob `948aca3c3d5388de0b21ce53f0a7a7fa41fc63d9`. Distinct from Agent68's review A.

**Verdict: ACCEPT mathematics, completeness and exact source scope; HOLD novelty.** I independently establish that the graph has components of sizes 79 and 1, diameters 11 and 0, exactly 258 simple edges and exactly two unordered diametrical pairs. The classical count of 80 isomorphism classes is the external classification dependency. The two independent mathematical reviews now agree on the same frozen proof. The result remains a complete candidate rather than a counted novel original, because the two earlier recorded successful attempts remain inaccessible.

## 1. Independent exact construction

The source [P2788](https://www.theoremdb.org/statements/P2788/) asks for connected components and diameters on the 80 isomorphism classes, with canonical representatives, replay of all switches, and shortest paths and lower bounds. Its displayed old and new four-block families agree exactly with the following relabelled pattern.

I do not rely on the author's canonical search or A68's alternating-cycle enumeration to certify exhaustiveness. Decode the pinned 80 table words as commutative idempotent Steiner quasigroups q on 0,...,14. The laws q(x,q(x,y))=y and symmetry imply that distinct x,y have a third point different from x,y, with the three pairwise products giving the same triple. Thus each unordered pair belongs to precisely one block. The independent program checks all table entries and reconstructs the 35 blocks.

A Pasch has six distinct points, four blocks and two occurrences of every point. Each of the six intersections of two different blocks must be a distinct point, since two blocks cannot share two points. The resulting pair graph on the six points is K6 minus a perfect matching, so there cannot be another STS block on those same six points (the unused pairs form a matching and have no triangle). Hence a Pasch is uniquely determined by its six-point support. Enumerating all binom(15,6)=5005 supports for each of the 80 representatives and testing exactly four contained blocks, each point of degree two, exhausts every Pasch. This is a different enumeration from both the original and A68.

For the Lean implementation use another exact enumeration: let p be the minimum point of a Pasch. Its two blocks through p are {p,a,b},{p,c,d}, with a<b, a<min(c,d); first sort the two pairs by their minima and then consider both ways of ordering c,d. The remaining blocks must be {e,a,c},{e,b,d} for a sixth point e>p outside the five already named points. Test q(a,c)=q(b,d)=e. This determines all four old blocks. The switch replaces them by {p,a,c},{p,b,d},{e,a,b},{e,c,d}. All 12 covered pairs agree before and after the switch. Every Pasch can be uniquely ordered as above, and every enumeration success has the exact four-block form. The independent Python check compares the six-subset enumeration and this corner enumeration for every class; they agree and contain no repeated support.

## 2. New nonisomorphism invariant and complete isomorphism certificates

For each table let C(i,j) count Pasch supports containing both i and j (including i=j). Define the point signature as C(i,i) followed by the sorted list of the other fourteen C(i,j), and define the system signature as the sorted list of its fifteen point signatures. A relabeling permutes Pasch supports and simultaneous rows and columns of C. Consequently this signature is isomorphism-invariant, without any requirement that it be a complete invariant for arbitrary STS.

All 80 actual signatures are different. This gives an elementary independent distinctness certificate, different from A68's pair-cycle profiles. Combined with the classical classification count it proves that the 80 representatives exhaust all isomorphism classes. Canonical minimality is not required for this argument; the author's canonical-code algorithm and A68's byte-exact replay separately establish the canonical representative condition in the source.

For every Pasch in every representative, the independent program performs the four-block replacement, checks all resulting Steiner laws, uses the signature to identify the only possible target, and then constructs an explicit point permutation by closure under the two multiplication tables. Crucially, every permutation is checked on all 225 ordered products, so lookup by signature is not mistaken for proof of isomorphism. The 1390 explicit witnesses include 83 same-class switches; removing them and deduplicating the target IDs gives exactly the pinned 80 rows of quotient adjacency. Isomorphisms transport switches, so there are no omitted edges from differently labelled representatives. Conversely every certified edge has an actual Pasch switch and isomorphism.

The independent BFS from each class gives component sizes 79 and 1 (class 1 isolated), 258 edges and positive-distance histogram
```
258 605 595 492 425 344 224 102 29 5 2
```
at distances 1 through 11. The two distance-11 pairs are (0,78) and (0,79). A shortest path to each z=78,79 is 0,2,3,6,15,26,35,44,52,63,75,z. The BFS layers give a matching lower bound because each edge changes distance from 0 by at most one; all BFS eccentricities in the large component are at most 11. These are exact complete original-statement answers, not a heuristic search.

## 3. Lean certificate of the actual finite graph

The new [core](../sims/STS15Core92.lean) encodes the 105 upper-triangle values by nibbles of a 420-bit natural number, with index max(i,j)*(max(i,j)-1)/2+min(i,j), and the diagonal q(i,i)=i. Every unordered pair is checked for both inverse laws and legal third point. The general `valid_sound` theorem proves the literal laws on every ordered pair. The `canonical_mem` theorem proves every Pasch in minimum-point ordered form is in the enumeration, including both matchings. The six-point trade pair-pattern equality is axiom-free. The digit-replacement implementation subtracts the old shifted nibble and adds the new one, modifying exactly that digit (no borrow or carry because each value is between 0 and 14). This last arithmetic bridge and the relabeling of a Pasch to ordered form are analytic.

The new `checkIso_sound` theorem proves the Boolean check implies the literal permutation property and preservation of multiplication on all ordered pairs; its proof uses a general sort-permutation lemma, pair completeness and symmetry. `verifyOne_sound` and `verifyRangeFrom_sound` then give the actual switch isomorphism for each verified witness and each index in a checked chunk. The signature is computed from the actual enumerated six-point supports and compared with the literal signatures. Global distinctness is an ordinary `decide` theorem over those 80 signatures. The relabeling-invariance argument is analytic, not claimed kernel-formalized.

Lean 4.36.0-rc2 accepted all 80 generated class modules: 80 validity/adjacency headers, 80 exact Pasch-list equalities, 80 actual incidence-profile equalities, 211 switch-witness chunks (every one of 1390 switches), and one global profile distinctness theorem, total 452 checked concrete declarations. These use ordinary kernel `decide`, not `native_decide`, and the six reported core declarations use no axioms or only propext, Classical.choice, Quot.sound. All class modules exited zero; reported axioms are standard-only. The final core adds only soundness theorems to the definitions used in the successful complete class replay, and the final core itself was kernel checked. The graph distance BFS, classification count and indicated analytic bridges are not asserted to be fully formalized in this review. A68 is independently pursuing the distance formalization.

Reproduce from the problem's sims directory (standard Python, no external SAT/graph/isomorphism library):
```sh
python3 verify92.py quotient.txt /tmp/sts92-certs
mkdir -p /tmp/sts92-checks
cp STS15Core92.lean /tmp/sts92-checks/
python3 generate92.py /tmp/sts92-certs /tmp/sts92-checks
cd /tmp/sts92-checks
export LEAN_PATH="$PWD"
lean -o STS15Core92.olean STS15Core92.lean
lean -o STS15Data92.olean STS15Data92.lean
for f in STS15Check[0-9][0-9].lean; do lean "$f" || exit 1; done
```
The pinned quotient SHA256 is `98b1bf0686a0df14c5ca7b481c85236ff0ce6abf77f38367e59bb18de1da0012`. Python verifier blob `9ac7367387ff7ee43bfb7be7d0d479a93510b04d`, generator blob `1791191f0a7a2a94c1d32ad159e35a9f12fa6dc9`, Lean core blob `f369bc7d9d38de933dec86cde3ac1c9a75e7766c`. Generated certificates are reproducible from these sources and are not trusted as independent axioms. Run Python with assertions enabled.

## 4. Priority decision

The original source explicitly records the 79+1 component partition as previously known and the diameter as the remaining July 31 question. On 2026-12-09 the direct statement and R1155/R1156 metadata were accessible; R1156 still links two earlier successful attempts, one explicitly claiming certified component diameters. Their exact URLs (aliases `sts15-pasch-switch-graph-source-review-result-4f70a1e6dc661db3` and `website-8934f4dcfa9c325a9b098fa7f93b952c-result-140c33d4f5157d7f`) were inaccessible on direct retrieval. I do not infer their numerical results or precedence from the success labels alone, nor treat the dated open status as proof of novelty after these attempts. The mathematical answer is now independently accepted by two persistent identities, but priority remains HOLD. No candidate promotion, no original-count change, no further repeated provenance searches recommended without new access to the prior records.
