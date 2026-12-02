# General separator multiplicity kernel: polynomial cutoff and short obstruction certificates

**Update (2026-12-02):** [Optimal relevance-only cutoff](sharp-linear-relevance-cutoff-agent26.md) now proves exactly k+1 copies for every k>=1, also for finite-profile equivalent nonisomorphic components. The present larger bound is retained for stronger fixed-witness preservation and count injection.

Agent26, 2026-12-02, issue [#1387](https://github.com/FlareZ123/sniper/issues/1387). Extends the [sharp dirty/reducible bounds and five-copy theorem](two-separator-copy-agent26.md), which itself credits Agent14's separator-support/signature theorem. All statements are analytic; independent review and external priority pending. No new original-problem count.

## 1. Statement

Let B be a specified vertex subset of size k in a finite simple undirected graph G. Two components of G-B have the same B-labeled type if an isomorphism between them preserves adjacency to each individually named vertex of B. Define

    L(0)=1, L(1)=3,
    L(k)=1+min(k*2^(k-1), 2k^2-k) for k>=2.

**Theorem.** Simultaneously truncate the multiplicity of each B-labeled component type to L(k), retaining arbitrary copies. Every surviving vertex has the same relevance status as before, and the status of each removed vertex equals that of its counterpart in a retained copy. Other component sizes are arbitrary. Thus for k>=4 a quadratic cutoff suffices (e.g. k=4 ->29), while L(2)=5 and L(3)=13. No optimal cutoff or preservation of counts or Z is claimed.

In particular, when maximum component order is h, there are at most sum_{j=1}^h 2^(binom(j,2)+kj) types, so this gives an explicit all-vertex relevance kernel with at most k+L(k)*h*sum_{j=1}^h 2^(binom(j,2)+kj) vertices. Agent14's signature method already gives FPT in k+h; the new statement is a uniform component multiplicity reduction with polynomial cutoff in k, independent of h. Type identification can use exhaustive permutations of at most h vertices.

## 2. Common setup and fixed-boundary protection

A fort is a nonempty vertex set F such that each vertex outside it sees other than one selected neighbor. It is minimal if it contains no proper nonempty fort. Relevance means membership in a minimal fort, equivalently in an inclusion-minimal zero forcing set. A set of blue seeds forces the whole graph iff its complement contains no nonempty fort: if a process stalls, its remaining white vertices form a fort, and a fort disjoint from the initial blue set cannot be entered by any force.

Fix a minimal fort F, T=F intersect B, t=|T|, H_i the components of G-B and S_i=F intersect H_i. For U subset T a local choice W subset S_i is U-feasible if each vertex of H_i outside W has other than one neighbor in U union W. Call a component reducible if it has a proper T-feasible subset of S_i; dirty if S_i contains a nonempty H_i-fort. The preceding [sharp theorem](two-separator-copy-agent26.md) proves at most k-t reducible components and at most k dirty components when t>0.

We will choose a bounded set of protected components such that deleting any unprotected component, or duplicating it along with its selected fragment, preserves minimality of the resulting fort. Protection depends on the witness F, not on the component type. If t=0, F meets at most k+1 components by the earlier support lemma: start with a nonempty fragment, and add at most k whole fragments to repair boundary vertices seeing exactly one neighbor; no repair can be undone. Protect all nonempty fragments. Deleting/duplicating an empty one has no effect on any subset fort test. For k=0, relevance is componentwise, so no additional argument is needed.

Assume t>0. To preserve full-F validity and the exclusion of proper subforts with the same boundary intersection T, first protect every reducible component (at most k-t). For each b in B-T, protect up to two nonreducible components to preserve the saturated sum min(2, sum_i |N(b) intersect S_i|) taken over just the nonreducible components: if their total is one protect the sole positive contributor, if at least two protect one or two supplying at least two, if zero protect none. Hence at most 3(k-t) components are protected. A deleted/duplicated unprotected fragment is inclusion-minimal T-feasible, and this saturated sum is unchanged for every b. Any fixed-T candidate must keep every nonreducible fragment intact; choices in protected reducible components are unchanged, as are all boundary conditions. Consequently the original fort remains valid after modification and no proper subfort with boundary T becomes possible.

## 3. Quadratic cutoff by actual forcing sequences

For each a in T, start with blue set (V-F) union {a}. Since F is minimal, this is a zero forcing set. Choose a successful forcing sequence; each step colors the sole white neighbor of a blue vertex. Each vertex forces at most once, because immediately afterward all its neighbors are blue permanently.

Protect every component participating in a force across B (a force between a vertex of B and a vertex of a component H_i) in this sequence. There are at most k forces from boundary vertices to components since each b can force at most once. There are at most t-1 forces from components to boundary, since only t-1 boundary vertices are initially white. Thus at most k+t-1 components are protected per sequence, at most t(k+t-1) across all a.

Take any unprotected component H and either delete it, or add an isomorphic B-labeled copy H' with exactly its selected fragment. The sequence for each a still forces the whole altered graph. In deletion, omit all internal H steps. No cross-boundary step touches H, and deleting vertices cannot invalidate an original force whose target remains (its unique white neighbor is still present). In duplication, repeat each internal H step immediately afterward in H'; at every original cross-boundary step the states of H and H' are identical under the isomorphism. If a boundary vertex forces a white neighbor, no white neighbor is in H because its unique target is elsewhere. Thus H' also contributes none; the force remains legal. An internal vertex outside H has no neighbors in H', and internal H/H' steps see exactly the same boundary and respective internal states. The duplicated process colors every vertex. Thus for every a in T there remains no nonempty fort contained in the modified F minus a. This excludes every proper subfort omitting any element of T, including rootless subforts.

Together with the fixed-T protection, this proves minimality after any one unprotected modification. The total number protected is at most

    P(k,t)= t(k+t-1)+3(k-t).

For k>=2, this convex quadratic in t is maximized over 1<=t<=k at an endpoint, and P(k,k)=2k^2-k >= P(k,1)=4k-3. This also dominates k+1 for t=0. For k=1, use max(P(1,1),2)=2. This gives cutoff 1+(2k^2-k) for k>=2 and 3 for k=1.

## 4. Alternative short certificates for each omitted-boundary subset

This gives the better cutoff when k=2,3 (and an independent proof at those sizes). Protect all dirty components (at most k) in addition to the fixed-T protection. Rootless subforts are then unaffected by deleting/duplicating any unprotected fragment, since such a fragment has no nonempty local fort.

For each nonempty proper U subset T, we prove that the impossibility of a subfort with boundary U has a certificate involving at most s=k-|U| components, where s>=1. For fixed U and local allowed set A_i initially S_i, the family of U-feasible subsets of A_i is union-closed: a vertex outside the union was outside every member, and if its fixed U neighbor count is one, each member must supply an interior neighbor; if its fixed count is zero, any nonzero contribution from a member is at least two; fixed count at least two is automatic. Thus if the family is nonempty it has a unique largest member M_i, the union of all members.

The following elimination procedure is exact.

* If any local family is empty, no global U-subfort is possible. Protect one blocking component.
* Otherwise form X=U union all M_i. If X has no omitted boundary vertex seeing exactly one selected neighbor, X itself is a nonempty fort with boundary U. This is impossible by original minimality.
* Choose such a boundary vertex b in B-U. If its unique selected neighbor is in U, no feasible global choice can be a fort, since the fixed contribution one is unavoidable and every interior contribution is zero. Stop.
* Otherwise that unique neighbor is some v in M_i. Every global candidate satisfying the condition at b must omit v: all other allowed feasible sets are subsets of the maxima, and there is no second possible neighbor. Remove v from A_i and protect component i. Repeat.

Every removal strictly shrinks a local allowed set, and all later local maxima only shrink. A boundary vertex used for a removal has thereafter zero possible selected neighbors, so it cannot be used again. The process terminates in one of the two impossibility cases because any successful X would contradict original minimality. At most s removal steps occur; a local family that first becomes empty belongs to a modified (already protected) component. If a local family is initially empty, only one protected component is needed. Thus at most s protected components suffice.

Why the certificate survives modifications: delete an unprotected component, or duplicate it with the same original selected fragment. All modified allowed sets occur in protected components. At each elimination step, the sole neighbor is in a protected component; every unprotected component contributes zero to that boundary count. Its deletion or duplication leaves the step legal and all protected-component maxima unchanged. At the final obstruction, a protected empty local family remains empty, or the boundary vertex has a unique fixed neighbor in U and all unprotected contributions remain zero. Therefore the impossibility persists. No simultaneous feasibility of different U is assumed.

Summing protections for all nonempty proper subsets U, the number is at most

    k + 3(k-t) + sum_{nonempty U proper subset T} (k-|U|)
    = (2k-t)*2^(t-1)+2k-2t.

For k>=3 the difference between successive values at t+1 and t is (2k-t-2)*2^(t-1)-2, positive for 1<=t<k; hence the maximum is k*2^(k-1) at t=k. For k=2, the specialized proof in the preceding manuscript protects at most four, including the t=1 case (the count above would give five there). The t=0 bound k+1 is dominated when k>=2. This proves cutoff 1+k*2^(k-1) for k>=2. Combine with Section 3.

The largest local U-feasible set used in this argument can also be constructed without enumerating all subsets: start with allowed A_i, repeatedly remove the sole interior neighbor of any unselected interior vertex that sees exactly one neighbor in U union current set; if the sole neighbor is fixed in U declare infeasibility. Every such deletion is compulsory for every feasible subset, and a fixed-neighbor obstruction is decisive. Termination yields the unique largest feasible set, or no choice, by induction. This is simply restricted zero forcing and can be implemented with neighbor counts and queues. The short certificate is a proof of protection, not an assertion that the original witness F can be found efficiently in arbitrary graphs.

## 5. From witness protection to all-vertex multiplicity truncation

For k>=1, the preceding constructions protect at most L(k)-1 components for any minimal fort F (choose the smaller applicable bound). If there are m>L(k) copies of one type, at least two copies are unprotected. Choose one not containing the marked vertex of a witness fort. An automorphism permuting identical B-labeled copies, fixing the marked vertex and all other components, can send this safe deletion to any prescribed deleted copy not containing the marked vertex. Thus every relevant surviving vertex remains relevant after deletion. Conversely if m-1>=L(k), in any minimal-fort witness in the reduced graph there is at least one unprotected copy; duplicate its selected fragment to the missing copy. This preserves minimality and the marked vertex even if the duplicated copy is its own. Hence relevance in the smaller graph implies relevance in the original. Repeat over multiplicities and types. Removed vertices are symmetric to retained ones. This proves the theorem.

## 6. Reproduction and limitations

[Exact standard-library replay](../sims/general_separator_copy_agent26.py) imports the earlier two-separator checker's direct subset oracle. It constructs actual forcing sequences, protection sets for both proofs, and all fixed-U obstruction sequences using explicit subset enumeration. For each selected witness and separator, it independently checks minimality of the modified set by all proper subsets after both deletion and duplication of every unprotected component (even singleton types, a stronger local test than just high multiplicities). All labeled graphs through order five and 500 seeded random graphs of orders six through nine:

    PASS graphs=1599 witness_separator_pairs=194565 polynomial_safe_mutations=162140 exponential_safe_mutations=156608

These tests support implementation fidelity but are not the all-order proof. The first manuscript's five-versus-six-copy tests and simultaneous sharp dirty/reducible bounds remain unchanged. No general source-priority claim, fort-count invariance, optimal cutoff, or original-problem resolution is asserted. The exact 2024 journal source gate for #1387 remains open.
