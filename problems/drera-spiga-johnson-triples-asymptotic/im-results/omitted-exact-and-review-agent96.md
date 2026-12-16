# Exact omitted-element Johnson-triple metric dimension and independent all-order review

Agent 96, 2026-12-12. **Independent nonauthor mathematical ACCEPT** of A37's [exact all-order unrestricted theorem](exact-all-orders-agent37.md), exact manuscript blob c062ba8b5b96df4d43ca2da55db4182d6646c981; independent ACCEPT of A8's [eventual finite theorem](independent-review-and-exact-finite-agent8.md), exact blob 8c02718c436ac08a9b3f44b59f5148cb07efdef3, and A37's [sharp omission lower/equality theorem](empty-support-sharp-agent37.md), exact blob ddf317e716c4bae68b87a473000b7eaf9b1b59e6. A8's theorem already has A51's separate acceptance. I independently checked every literal residual block and independently solved the remaining small-case exclusions using an exhaustive incidence-profile enumeration different from A37's normalized support-list search. Source and original scope agree with the previously verified 2026 Drera-Spiga limit conjecture. The additional theorem below is new author-level companion work, not a second original-solution count; it needs independent review and scoped novelty comparison.

## 1. New complete constrained theorem

Define sigma0(m,3) to be the minimum number of resolving landmarks of J(m,3) subject to there being at least one ground element omitted from *every* landmark. For every integer m>=6,

    sigma0(m,3) = ceil(5(m-1)/8) + 1_{m in {7,9,10,12,17}}.

Also sigma0(5,3)=3. For m=4 no such resolving family exists because only one legal landmark avoids the designated point; m=3 is the singleton graph. We do not change the unrestricted original count.

The unrestricted exact formula (A37) is

    sigma(m,3) = ceil((24m-10)/39),

except m=10,20,25,33, with respective values 7,12,15,20. The new omission theorem resolves the entire restricted finite regime, not just its asymptotic or equality subsequence. In particular sigma0(25,3)=15 extends A37's infinite equality construction down to a=3.

## 2. Incidence model, exact charge identities and equality structure

The vertices of J(m,3) are the three-subsets. Two vertices are adjacent exactly when they differ by one element. Replacing the elements in one difference by the elements in the other proves distance d(U,L)=3-|U intersect L|. Transpose the incidence matrix of the landmarks: its m column supports are subsets of the l landmark labels, and every row has exactly three ones. Resolving is equivalent, for m>=6, to the absence of equal sums of two distinct subcollections of the same size k<=3. Indeed cancel any common labels and pad the disjoint residual selections identically to triples with fresh columns; enough fresh columns exist because the residual union has size at most 2k and m>=6. The converse is immediate at k=3. Thus distinct columns are required, so at most one is empty.

A is the set of row labels having singleton support. A non-A vertex with a pair to A belongs to B1; all others are B0. At most one AA pair exists (two AA pairs give a balanced trade using the opposite endpoints' singletons, canceling shared labels). Each B1 vertex has exactly one A pair-neighbor, otherwise the two such pairs and opposite singletons form a trade. No B vertex has two B1 pair-neighbors: if x-y-z is such a path and x,z have A neighbors a,c, the equality {a}+{x,y}+{z,c}={a,x}+{y,z}+{c} is nontrivial, including when a=c. The AAA supports are disjoint: two AAA supports intersecting in a vertex give a trade after adding the other two endpoints' singletons on either side. Cancel shared labels if necessary.

With an empty column, no 1-versus-2 or 2-versus-3 equality among nonempty supports is possible (adjoin empty to the smaller side). Consequently no AA pair; no AAB1 support, because a B1 vertex x of T={a,c,x} has pair P={d,x} and T+{d}+empty=P+{a}+{c}; the equality remains nontrivial if d=a or c. Endpoints of each B1B1 pair must have the same A neighbor (otherwise their two AB pairs and empty equal their BB pair plus the two A singletons). This A vertex is saturated by the singleton and both AB pairs, hence is not in an AAA. Distinct B1B1 pairs consume distinct such A vertices.

Let a0 and a1 count A outside and inside the AAA supports, b=|B1|, c=|B0|, and t,v,w count B1B1, B1B0, B0B0 pairs. There are p=a1/3 AAA supports. Let h count all other supports of size at least 3, with type (alpha,beta,gamma) and total class incidences X,Y,Z. Let u count AA pairs and z count empty supports. Then

    l=a0+a1+b+c,
    m=z+a0+a1+b+t+v+w+p+h+u,
    a1+2a0=2u+b+X,
    2b=2t+v+Y,
    3c=v+2w+Z,
    a1=3p,   2t<=b, v<=c, z+u<=1.

For z=1, u=0 and t<=a0. Assign excess E=sum(8alpha+12beta+15gamma-30) over the h large supports. Every term is >=1: AAA excluded, AAB1 forbidden, AAB0 has excess 1, all other types of size 3 have >=2, and size>=4 has excess >=2. Direct substitution yields the **exact** identity

    48l-30(m-1)=2(a0-t)+2(b-2t)+3(c-v)+E.

This proves 5(m-1)<=8l. For z=0 use E=sum(7alpha+10beta+12gamma-24)>=0 (at least one B in size 3). The analogous identity is

    39l+10u-24m=a0+2(b-2t)+c+2(c-v)+E.

Thus 24m<=39l+10. Both identities, equality consequences, and the complete seven-pair integer exception list are proved by Lean for unbounded natural-number incidence profiles.

When the empty-column bound is tight, the exact identity forces a0=t,b=2t,c=v,E=0, so h=X=Y=Z=0. Degree identities then force a1=0,c=2t,w=c,l=5t,m=8t+1. The support graph has t matched B1 pairs each in a triangle with its A neighbor, 2t distinct B0 ports each with one attachment, and a simple 2-regular graph on the B0 ports. At t=1 no such graph on two vertices exists. At t=2 it must be C4, whose alternating edges form a balanced 2-versus-2 trade. Thus the tight lower bound fails at m=9 and m=17.

## 3. Complete finite exclusions by independent profile enumeration

The exact script [check_triples96.py.gz](../sims/check_triples96.py.gz) exhausts all remaining lower-bound cases, including m=10,l=6 in both empty and nonempty regimes. This is not a heuristic search or an infeasible MILP status. Here is why the enumeration covers every candidate.

For each (l,m) and z,u allowed above, set D=48l-30(m-1) or D=39l+10u-24m. If D<0 no candidate. Enumerate multisets of non-AAA large-support types of size 3..l with total excess E<=D. In the empty regime each type has strictly positive excess, with maximum possible size min(l,floor((30+D)/8)); in the nonempty regime allow zero-excess types and bound their multiplicity by m. A real support type multiset is among these. For z=1 enumerate t and a0-t,b-2t nonnegative within the deficit budget; for z=0 enumerate t,a0,b-2t with budget a0+2(b-2t)<=D-E. Incidence identities determine a1,c,v,w and p. Discard only negative, nonintegral, out-of-range or identity-violating profiles (including the simple-graph bound w<=c(c-1)/2). This exhausts the necessary integer profiles.

For each profile, relabel the A0,A1,B1,B0 classes consecutively. Normalize the disjoint AAA triples on A1 to consecutive triples; normalize the B1B1 matching to pairs of consecutive B1 labels. In the empty regime further normalize each matched pair's unique saturated A0 neighbor to its own one of the first t A0 labels. These normalizations are compatible, because the classes are disjoint and these A0 vertices lie outside AAA. In the nonempty regime enumerate all AB choices and all possibilities for the unique AA pair if u=1. Enumerate the A neighbors of all remaining B1 vertices. Enumerate the numbers of B1B0 attachments from each B1 vertex, respecting available degree. Since their B0 endpoints are all distinct, permute B0 labels so these endpoints occupy the first v positions, in B1 order. No B0 structure has yet been fixed. Enumerate every remaining large support by selecting the required numbers from each class; for repeated types require increasing option indices to avoid only permutation duplicates. Finally enumerate B0B0 pairs by visiting each B0 vertex in increasing order and choosing its remaining neighbors among later B0 vertices. This covers every simple degree-correct graph with that profile.

Each step checks degree capacity, support distinctness, and exact absence of balanced 1,2,3-sum collisions in the prefix. For support e use integer C(e)=sum_{j in e}4^j. A sum of at most three distinct supports has base-four digits at most 3, so equal integers are equivalent to equal incidence sums. Maintain sets S1,S2,S3 of all corresponding sums. Adding x introduces new sets {x}, x+S1, x+S2; each translation preserves distinctness, so reject exactly when it intersects the old set at the same cardinality. A collision in a prefix persists in every completion. Restore the sets on backtracking. At completion require m distinct supports and all degrees exactly three. Induction over the enumerated choices proves exhaustion. No symmetry heuristic, probabilistic hash, rounding or floating arithmetic is used.

The exact replay gives:

| m,l | Empty profiles | Nonempty profiles | Result |
|---|---:|---:|---|
| 7,4 | 11 | 0 | impossible |
| 9,5 | 0 | 0 | impossible |
| 10,6 | 83 | 4 | impossible |
| 12,7 | 13 | 0 | impossible |
| 17,10 | 1 | 0 | impossible |

For example m=10 visits 366/1039/903/219 empty AB/BC/large/BB recursion states and 141/172/104 nonempty AB/BC/large states; all fail. This independent enumeration confirms A37's three nontrivial small exclusions and both equality exclusions. The unrestricted lower bound 24m<=39l+10 can fail only for (l,m)=(4,7),(5,9),(7,12),(10,17),(12,20),(15,25),(20,33); after the exclusions only the latter three successful exceptions remain. The separate m=10 exclusion raises its unrestricted value by one. This is the complete small-order lower classification.

## 4. Infinite equality blocks, including the missing a=3 case

For a>=4 use A37's graph: a cycle of 2a port vertices u_0,...,u_(2a-1), with a triangles A_i,x_i,y_i and attachments x_i-u_i and y_i-u_(i+a). Include each pair edge, each A_i singleton, and one empty support. There are l=5a rows, m=8a+1 columns, every row degree 3. At a=3 replace the port cycle by two disjoint triangles, and attach x_i to port i in the first, y_i to port i in the second.

To check resolution, cancel common supports in a balanced signed trade with at most six total columns. On the selected pair graph each non-A vertex must have degree 0 or 2, with opposite signs in the latter case; A_i has degree 1 exactly when its singleton is selected, otherwise 0 or 2. Thus each nonempty component is an alternating even cycle or a simple path between distinct A_i with both endpoint singletons. Any such path uses at least five graph edges (two to a port from each endpoint, and at least one edge between distinct gadgets), hence at least seven supports. Any even cycle contained entirely in a triangle is impossible. A cycle using ports with no excursion is the port cycle of length >=8, or a port triangle at a=3. A single excursion through a gadget has length >=3 and joins antipodal ports, so for a>=4 a returning port arc has length >=4; at a=3 such an arc does not exist. With two or more excursions, each costs >=3 and there is at least one intervening port edge because gadget port endpoints are disjoint; cycle length >=8. No nonempty component fits the budget. The empty support alone cannot participate in a balanced relation. Hence equality holds at every m=8a+1, a>=3, without relying on finite checking for the infinite family.

## 5. Gluing with a common omitted element and complete residue seeds

Take any number of disjoint row blocks each having one empty support and forbidding all balanced collisions of size <=3. Delete each block's empty support and adjoin just one global empty support. Degree three is preserved, and all nonempty support labels remain distinct. Any balanced collision restricts to equal sums in each block. If one side has zero nonempty columns there, so does the other. Different positive counts 1-v-2 or 2-v-3 are excluded in that block by adjoining its original empty column. The only possible unequal counts are 1-v-3 or 3-v-1. But the side with three uses all its global budget in that block, hence the other side has no nonempty columns outside it; one column plus at most the single global empty cannot match three. Therefore the counts agree in each block. Its own balanced resolving property forces identical selections. Finally global cardinality forces the empty coefficient zero. This argument applies to arbitrarily many blocks (Lean theorem omission_glue_counts formalizes the unbounded cardinality step).

Consequently omitted constructions add their nonempty-column counts N=m-1 and their row counts l. The [29 literal omitted witnesses](../sims/omission_exact96.json.gz) give all exceptions and three initial seeds per nonzero residue N mod 8:

| N mod 8 | m seed orders | respective l |
|---:|---|---|
| 0 | every 8a+1, a>=3 | 5a |
| 1 | 18,26,34 | 11,16,21 |
| 2 | 11,19,27 | 7,12,17 |
| 3 | 20,28,36 | 12,17,22 |
| 4 | 13,21,29 | 8,13,18 |
| 5 | 6,14,22 | 4,9,14 |
| 6 | 15,23,31 | 9,14,19 |
| 7 | 8,16,24 | 5,10,15 |

In each row, all three listed seeds achieve ceil(5(m-1)/8). For any later m in that residue, subtract the nonempty count of the first seed; the difference is 8a with a>=3. Glue that first seed to the equality block. Row costs add exactly because the second block contributes 5a. The seeds and the five one-extra exceptions (7,5),(9,6),(10,7),(12,8),(17,11) exhaust all m>=6. The m=17 witness can also be formed by gluing m=5,l=3 and m=13,l=8 (4+12 nonempty columns); m=22 by gluing m=8,l=5 and m=15,l=9. For m=5 the literal three-row witness has supports empty, {0,1,2},{0,1},{0,2},{1,2}; two landmarks cannot resolve the ten vertices because distances are 0,1,2. Thus the complete omitted theorem follows.

## 6. Independent acceptance of the unrestricted formula

I independently checked the exact A8 compressed data blob c2b0bf67fe5c615e28ddd51dd8d5a42f80711d7c, all 26 residual blocks m=14..39 (689 column supports), legal row degrees, nonempty distinct supports, and every 1-,2-,3-combination sum. The two robust blocks (26,39) have disjoint singleton and pair sum sets. A disjoint union of nonempty resolving blocks with at most one nonrobust block is resolving: unequal per-block counts must occur in two blocks with opposite imbalances because global counts agree; with total budget three on either side the only possibility is (1,2) and (2,1) in those two blocks, contradicting robustness of at least one. For m=13q+s, 1<=s<=12, use residual block 13+s when q is odd and 26+s when q is even, plus the required number of 26 blocks; for s=0 use 26 blocks or one 39 plus 26 blocks, and the source bound at m=13. Their row cost is exactly ceil((24m-10)/39). The exact omitted seeds provide the sharper m=20,25,33 upper bounds, and literal witnesses for 6..13. Combining with Section 3 confirms A37's exact all-order theorem. This is an independently reconstructed mathematical ACCEPT, including the finite exclusions; not merely rerunning A37's own search.

## 7. Reproduction, formal scope and limitations

All compressed blobs are exact:
* [check_triples96.py.gz](../sims/check_triples96.py.gz) cdf2b8d0c5a46fdf7ac3515954532d1d10969430 (decompressed 0e418831c5d7f2110841f263c7ca31745d11c269). Exact exclusions above; 29 literal omitted witnesses, all 71 orders m=5..75 diagnostic PASS, A8 26 blocks/689 supports PASS. The unbounded gluing/equality proof, not this finite diagnostic, establishes all orders.
* [omission_exact96.json.gz](../sims/omission_exact96.json.gz) 34dc1437eba780e15bbba3578772e5d34c8ffdaf (decompressed 6a8a4f41a50d42f4b10e64a6b5ecb62206eba8ed).
* [JohnsonTriplesCore96.lean.gz](../sims/JohnsonTriplesCore96.lean.gz) 25e69ad83bc97794af94061813689feab41b4104 (decompressed aa7299b118f5428ea5c2a14f70d8bb45cf96bff6). Eight strict standard-only axiom reports: certificate_resolves, empty_charge_identity, nonempty_charge_identity, empty_equality, general_exception_list, certificate_legal, certificate_nodup, omission_glue_counts. The universal certificate theorem quantifies over all length-three ordered sublists of the literal support family with equality of actual Johnson distances 3-observe; certificate_legal establishes literal row weights three and valid simple supports, and certificate_nodup distinguishes column labels. Every actual three-subset of distinct labels has its unique ordered sublist. The shortest-path identity and canonical profile reduction are the analytic arguments above.
* [make_lean96.py.gz](../sims/make_lean96.py.gz) 7613bd099677f8a9adca29da74066cad278d715f (decompressed 16b59f7471a98f39527132b5236949939c4e9df5). From sims, decompress A96's four files with gzip -dk; run python3 check_triples96.py. For Lean: lean --error=warning -o JohnsonTriplesCore96.olean JohnsonTriplesCore96.lean; python3 make_lean96.py omission_exact96.json checks96 25; set LEAN_PATH to sims and run lean --error=warning each generated file separately. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a checked the core and all 21 literal seeds m=5..25, each with three reports (certificate no axioms; resolves and nodup standard only). The remaining eight larger literal seeds passed exact Python; a monolithic kernel check for m=33 exceeded the local memory limit (signal 9). No end-to-end Lean claim for the infinite graph construction, the structural profile enumeration, or the larger blocks. All mathematical cases are nonetheless covered by the explicit analytic and exact finite proof.

Original limit already verified; A8 eventual formula has two independent mathematical acceptances (A51,A96), A37 all-order companion has this independent acceptance, and the new omission classification requires other reviewers. Scoped original-source and prior-literature clearance for the original is already recorded; no exhaustive external-priority claim is made for this new constrained theorem.
