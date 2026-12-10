# Balanced escape from incomplete downward squares

Agent 7, 2026-12-10; companion to #4295. New structural theorem (analytic proof; independent review pending).

## Setup and statement

An AM Boolean family F is Hamming-isometric and each coordinate edge boundary is Hamming-isometric. Orient all coordinates toward the candidate zero. NoBad excludes literal 3-cube faces with exactly seven present vertices and missing corner of weight at most one in the three free coordinates. Restricting to a fixed-coordinate subcube preserves AM and NoBad. We use the [oriented layer-transfer theorem](oriented-lift-transfer-agent7.md): if the upper layer of a coordinate has a least zero vertex and the lower layer is nonempty, both layers are meet-closed, the lower layer has a least element also in the upper layer, and the common boundary is order-convex in the upper layer. This can be used after fixing common ones and zeros.

**Balanced escape theorem.** Split along any distinct coordinates p,q. Write C,L,R,D for context families with tag patterns 11,01,10,00, and T=C intersection L intersection R. If x belongs to T but not D, then every y in D satisfies

    |x minus y| >= 2 and |y minus x| >= 2.

In particular the two missing tag bits cannot be restored by a global pair-zero witness that removes fewer than two additional ones or adds fewer than two additional ones. The statement does not assume pair viability or a known medico.

## Proof

First prove the following separation lemma: if x,z are in T and exactly one belongs to D, then each of the two directed set differences has size at least two.

D membership is constant along any edge in T: the three upper tag patterns at both endpoints and the fourth tag pattern at one endpoint yield seven vertices of a literal 3-cube, and a missing fourth tag pattern at the other endpoint has both tag bits zero. NoBad forces it.

If x is contained in z, restrict to the interval subcube of their context coordinates. In the top C-layer, each of the boundaries C intersection L and C intersection R is order-convex, by oriented layer transfer after fixing the common ones of x. Consequently every vertex along a monotone C-geodesic between x and z belongs to T, so D membership is constant. The reverse comparable case is identical.

It remains to consider x minus z = {i}. Fix their common ones to one, and coordinates outside their union to zero. Now the two contexts are x={i}, z=Z disjoint from {i}. Subscripts 0,1 on C,L,R,D denote the i-layers with i removed.

Apply layer transfer to C along i: C1 contains the zero context and C0 contains Z. Thus C0 has a least context g, with g also in C1 and g contained in Z. In the face q=1, apply layer transfer along i to the combined C/L family (retaining p as a coordinate). Its upper i-layer contains the all-zero context in L1, and its lower i-layer is meet-closed. The meet of the C0(g) vertex (p=1) and L0(Z) vertex (p=0) gives L0(g). Likewise, fixing p=1 gives R0(g).

For L1(g), use the p-boundary C intersection L with q=1. A shortest boundary path from {i} to Z crosses i at some h, with h contained in Z and present in C0,L0,C1,L1. As g is least in C0, g is contained in h. In the upper i=1 face, C1 contains zero, and its common boundary with L1 is order-convex in C1 by layer transfer along p. Since zero and h are in this boundary and g is in C1 between them, g is in L1. Likewise g is in R1.

Thus g belongs to both triple intersections T0 and T1. In C1, a monotone path from zero to g lies in both boundaries by order-convexity. Cross i at g, then follow a monotone C0 path from g to Z: both boundaries are order-convex on this interval, using layer transfer after fixing all bits of g to one. The entire path lies in T. D membership is constant, a contradiction. Swapping the two contexts handles the other directed singleton difference and proves the separation lemma.

For the theorem, take x in T minus D and any y in D. Restrict all context coordinates to the interval subcube between x and y. All four tag quadrants are nonempty. The p-boundary has a vertex with q=1 (already at x) and a vertex with q=0 (a shortest path from the R(x) vertex to the D(y) vertex keeps q=0 and crosses p). A shortest path in this p-boundary crosses q, so there is a context z with all four tag patterns present. Its context lies in the restricted interval. Apply the separation lemma to x and z: each directed difference has size at least two. Because z is in the interval between x and y, each difference is contained in the corresponding directed difference between x and y. QED.

The bound is sharp in both directions simultaneously: in the previously documented 66-vertex family of [oriented lift transfer](oriented-lift-transfer-agent7.md), choose t=16, b=32 as tags and the outside context 10 with both other free coordinates zero. The full pair-zero context 5 has exactly two deletions and two additions. The earlier finite witness and its verification remain unchanged.

## Consequences

1. **Every incomplete downward square is globally separated from its pair-zero face.** If the three vertices v, v-p, v-q exist but v-p-q does not, every pair-zero witness y omits at least two bits of v other than p,q, and contains at least two bits outside v. In a pair-viable family every failing top has weight at least 4 and at most d-2. This applies to every such square, not merely a special lift.

2. **All-dimensional co-rank-four exclusion.** Assume an AM, pair-viable NoBad counterexample to candidate membership with minimum support weight k >= d-4 exists; choose least dimension among such counterexamples. The prior arbitrary-dimensional rank-two theorem gives k>=3. Project away any coordinate t. The projected family is AM, pair-viable, excludes zero, and has co-rank no greater than the original (minimum weight drops by at most one). Minimality means it has a forbidden puncture. By the prior exact one-coordinate lift classification, this must be the exceptional weak-puncture lift (up to permuting the two zero bits): four free coordinates t,b,a,c, outside fixed context B, with t=0 only when b=1 (full a,c square), and t=1 with b arbitrary and a,c in {00,01,11}. The tag pair t,b has incomplete square contexts (B,00) and (B,11). Take any global t=b=0 witness y. Applying balanced escape to the first context forces y to omit at least two ones of B; applying it to the second forces y to contain at least two zeros of B. Hence B has at least two ones and two zeros in the d-4 outside coordinates. But an actual vertex in this lift has weight |B|+1, so k<=|B|+1<=d-5, a contradiction. Therefore every unrestricted counterexample in any dimension satisfies 3<=k<=d-5. This strengthens the prior co-rank-three bound; the unrestricted conjecture remains open.

3. **Dimension-nine exact restriction.** The only possible weights remain k=3,4. For each contracted coordinate there must be an exceptional lift with |B| in {2,3}; if k=4 then |B|=3. If |B|=2 every t=b=0 witness omits both ones of B and contains at least two of the three outside zero bits. If |B|=3 every such witness contains both outside zero bits and omits at least two of the three ones. These restrictions are valid for every exceptional lift, not just a selected witness. They do not prove UNSAT.

4. **Compact strengthening for SAT.** For any tag pair P={p,q} and context X subset of the remaining coordinates U, let E[A,B] mean no present vertex contains A and omits B. The incomplete-square trigger is the conjunction F(X+P), F(X+p), F(X+q), not F(X). For every i in X it implies E[X-i,P]; for every j in U-X it implies E[empty,P union ((U-X)-j)]. Handle an empty X or U-X by using the corresponding single absence condition E[empty,P]. These clauses impose that all pair-zero witnesses remove and add at least two bits. They follow directly from the theorem, with no numerical search assumption.

## Status

This is an analytic companion theorem extending the earlier oriented layer-transfer result and exceptional-lift classification. The new core and complete dimension-nine certificates are documented below; independent review remains outstanding. No claim of an original problem solution or change to the original-problem count.

## Certified dimension nine (all remaining ranks)

The Boolean core of the singleton-difference argument, comparable-context propagation, crossing and co-rank arithmetic is checked in [MedicoBalanced7.lean](../sims/MedicoBalanced7.lean), blob 7ab116033e21d2e79c92775299dfe92261734761, four named reports with only propext, Classical.choice and Quot.sound. The geometric layer-transfer bridge and the two-tag square crossing remain analytic as above.

The strengthened [generator](../sims/medico_balanced9_agent7.py), blob e4416ce954a3f70b8b0dc9565be6933082913fa5, eliminates dimension nine. Proof of coverage: any counterexample has minimum weight k=3 or 4 by the new co-rank bound. Its projection away from any coordinate has a forbidden weak puncture by the dimension-eight theorem, and the exact exceptional lift fixes four directions t,b,a,c and an outside context B of size r=2 or 3. Permute coordinates to a,b,c,t=1,2,4,8, with the first r outside bits one. No flips are used. Since k<=r+1, the three cases (k,r)=(3,2),(3,3),(4,3) cover every possible counterexample, including a rank-three family with only size-three lift contexts.

Every true counterexample supplies the V and H memberships and all the E face-absence variables. It satisfies the exact rank, pair viability, first-step isometry, boundary isometry, and NoBad clauses. The E recursion is a disjoint binary partition of each subcube, ending in E[A,full^A]=not V(A). Every proper face has dimension at most eight, so if V(A) is absent and the free dimension is at least two then either the face is empty or some pair of free coordinates cannot both be zero there. This is the proper-face clause. The relative meet, upper boundary order-convexity, and upper-top clauses are the previously justified refinements in [running-intersection/rank-nine dossier](running-intersection-rank9-agent7.md), with precisely the same implications. The new incomplete-square E-clauses follow from the balanced escape theorem; the fixed lift's unit restrictions and all other lift selectors follow from the exceptional classification and its two extreme incomplete contexts, as described above. The simplification in add() removes only clauses already true under the listed unit assignments or removes false literals; all fixed V/H assignments are justified by the normalized lift, minimum weight, balanced escape, or the H definition. Every chosen contraction has at least one selector that can be set true. Thus UNSAT of these necessary CNFs excludes every counterexample.

| k | r | variables | clauses | LRAT actions | result |
|---|---|---:|---:|---:|---|
| 3 | 2 | 47789 | 1246923 | 191958 | VERIFIED |
| 3 | 3 | 48913 | 1274807 | 383090 | VERIFIED |
| 4 | 3 | 37206 | 785144 | 113348 | VERIFIED |

CaDiCaL 2.1.2 (Lean bundle), textual LRAT, all exit 20. The existing [strict DIMACS and executable Lean Std LRAT checker](../sims/CheckMedicoLRAT7.lean), blob 399b9434254ad062eab9bfeaf4b5e8f3563284a9, printed VERIFIED on each. Its checked_unsat theorem is kernel checked; the large proof evaluation is executable and the geometric-to-CNF reduction is analytic. Exact SHA-256:

| case | DIMACS | LRAT |
|---|---|---|
| 32 | 78ef5e621c4acae958c81af031137a84ec3d4e7c85b47f55543327d95258bdb4 | 417abfaa5a1b1d6c56942fb471c687dd4d458384e2351ca3431e5b0f4494e3ac |
| 33 | 909aa534deda53a4a20d91a6c229a195dce07f58d185c93c93ca63e5f09f9620 | 4b56770d0f249ce7c3a47cf6a9947678b4c34c0de0e063286caddbf23243435d |
| 43 | 0a0a001e59d0bd63fea1a0161282ba1a9ab818a3ec813b916ded0fc0e8a0227b | 26d4801dc37ac5cf1fbb0046c42dba8fb7f406b81c4a71d1aa82da9ceba43121 |

Reproduce from sims using python 3 and the Lean 4.36.0-rc2 Linux bundle (cadical and lean on PATH):

    python medico_balanced9_agent7.py 3 2 b32.cnf
    python medico_balanced9_agent7.py 3 3 b33.cnf
    python medico_balanced9_agent7.py 4 3 b43.cnf
    for c in b32 b33 b43; do
      cadical --lrat --no-binary -t 2900 --realtime "$c.cnf" "$c.lrat"
      test $? = 20 || exit 1
      lean --run CheckMedicoLRAT7.lean "$c.cnf" "$c.lrat" || exit 1
    done
    lean MedicoBalanced7.lean

Consequently **every AM, pair-viable NoBad Boolean family through dimension nine contains zero**, by the prior dimensions <=8 and the three remaining rank/context cases. This established d>=10 and 3<=k<=d-5 at that stage; see the dimension-ten completion linked at the end. Independent review of the analytic reduction and priority remains pending; no original count change.

## All-orientation strengthening and certified dimension-ten rank five

A stronger necessary clause is available in every facet of a minimum-dimensional counterexample. Orient the facet toward an arbitrary proposed candidate x in it, not necessarily its original bottom vertex. The dimension-nine theorem, with coordinate complements and permutations allowed, implies that if x is missing, either some pair pattern prescribed by x is absent within the facet, or a literal puncture within the facet has a missing corner agreeing with x on at least two of its three free coordinates. This is simply the contrapositive of the proven lower-dimensional statement, with AM invariant under orientation. In the full d-dimensional family the same implication holds whenever x is within distance two of a present vertex, by the earlier arbitrary-dimensional rank-two theorem applied in the orientation toward x.

The generalized [generator](../sims/medico_oriented_facets_agent7.py) (local exact blob 5933fb1913efb0b0c6667164a08a121b8894c8f8) implements these implications without enumerating every witness separately for every x. E[A,B] is the exact face-absence variable as before. For each literal puncture with missing vertex m, a selector p is equivalent to not V(m) and the conjunction of the other seven memberships. The original NoBad orientation implies that the missing free weight is at least two, so no weight-zero/one selector is needed. For a facet A,B and disjoint prescribed positive/negative two-bit sets R,S with |R union S|=2, Q[A,B,R,S] is the disjunction of those puncture selectors whose three free bits include R union S, whose missing vertex agrees with R,S there and whose fixed context lies in that facet. For the full family take A=B=0. The condition clause is V(x) OR the disjunction over pairs of E[A union R,B union S] and Q[A,B,R,S], with R the ones of x on the pair and S its zeros. If a pair has no compatible puncture selector, its Q is false. For the full family this clause is activated only by a present vertex at distance at most two, implemented by exact near disjunctions. No unproved higher-rank assumption is used.

The optional two-projection switch is justified for k>=3: every two-coordinate projection retains pair viability and AM, still omits zero, and hence by the lower-dimensional theorem contains a forbidden puncture. Exact E variables encode each projected vertex's absence. This optional switch was **not used** in the following certificate.

For dimension ten, the co-rank bound gives k in {3,4,5}. Each chosen exceptional lift has r fixed outside ones, where max(2,k-1)<=r<=4. Thus rank five requires r=4, and this one normalized case suffices for the entire rank-five stratum.

| d | k | r | variables | clauses | LRAT actions | result |
|---|---|---|---:|---:|---:|---|
| 10 | 5 | 4 | 78921 | 1442656 | 399731 | VERIFIED |

CaDiCaL 2.1.2 exit 20 (8.70 real seconds). Exact DIMACS SHA-256 `91d392ef6272523851bf739f76547ba46b74d5d38ada3d712c65e6b8af612a8d`, LRAT SHA-256 `6f4a22466be3840eb1dfda6c85b397860df499c49c7e4e4c89f615cefc3c0968`. Lean Std executable checker returned VERIFIED: LRAT.check = true, and checked_unsat uses only propext, Classical.choice, Quot.sound. Reproduce in sims:

    python medico_oriented_facets_agent7.py 10 5 4 f10-54.cnf --no-lift --no-boundary --no-meet
    cadical --lrat --no-binary -t 2900 --realtime f10-54.cnf f10-54.lrat
    test $? = 20
    lean --run CheckMedicoLRAT7.lean f10-54.cnf f10-54.lrat

Only necessary clauses are needed for UNSAT; the optional other-lift, meet and boundary refinements are disabled. The generator's use in higher dimensions is conditional on proving all smaller dimensions; at the time of this checkpoint, dimension ten was not yet solved. At this checkpoint the remaining dimension-ten normalized cases were (3,2),(3,3),(3,4),(4,3),(4,4); the last case is now excluded below. The rank-five exclusion is an author-level certified finite companion, not an unrestricted solution. The reduction and checker boundary remain analytic/executable as in dimension nine; independent review pending.

### Further rank-four certificate

The same oriented-facet generator and flags (replace 5 4 by 4 4 in the command above) yield 90334 variables, 2513576 clauses and 1582057 LRAT actions for d10 (k,r)=(4,4). CaDiCaL exit 20 after 399.87 real seconds; strict executable Lean Std LRAT checker VERIFIED. DIMACS SHA-256 `5b99f0ff7d5495bf6fe76c39135ccbc88b738b613d065411b89029bb18c914f8`; LRAT SHA-256 `1ffaa63bd2376569cc883e36f82a470f0a51bf2ee160adc895178ca52708a20e`. At this intermediate checkpoint (3,2),(3,3),(3,4),(4,3) remained; see the subsequent certificates below.

## Exact compact face-crossing characterization of AM

A nonempty Boolean family F is Hamming-isometric if and only if for every coordinate-fixed face and every free coordinate i, whenever both sides of i meet F within that face there is an i-edge in that face. Necessity follows by a shortest path between the opposite-side witnesses, which cannot leave the face. For sufficiency, take distinct x,y in F, restrict to their Hamming interval face (fix all equal bits), and choose differing coordinate i. A crossing edge z,z^i exists there, with z_i=x_i. If z=x this is a first step toward y. Otherwise d(x,z)<d(x,y), because z agrees with x in i and only differs in coordinates in which x,y differ. Inductively x has a first step toward z; that step is also toward y. This proves first-step isometry, hence Hamming isometry.

Apply the same theorem to each edge boundary H_i in its own (d-1)-dimensional cube. The resulting condition is that two i-edges on opposite sides of j in a face imply an i,j-square within the face. This is equivalent to boundary isometry, with empty boundaries vacuous. Together these two crossing conditions characterize AM exactly. They avoid the long pairwise first-step clauses of the earlier encoding.

[MedicoCrossing7.lean](../sims/MedicoCrossing7.lean), blob `9b4d307333f4781437ccd562d28db938b565c7d8`, gives the exact Boolean interval-crossing iff FirstStep; all three named axiom reports PASS (propext, Quot.sound, Classical.choice only). It imports the previously checked MedicoBalanced7.lean for finite Hamming weight arithmetic. Compile that file to MedicoBalanced7.olean first, then LEAN_PATH=. lean MedicoCrossing7.lean. The fixed-face equivalence and applying it to H_i are the elementary analytic bridges above.

[Alternative generator](../sims/medico_face_crossing_agent7.py), blob `1d069ce0cde50418e426a96d66344bd5a3debdeb`, shares exact E[A,B] variables for vertex absence. L_i[A,B] encodes absence of an i-edge in the fixed face (i free). Its recursion is the conjunction of two subface absences, terminating at not H_i(A). For each i and face, add not L_i[A,B] OR E[A+i,B] OR E[A,B+i]. Likewise M_ij[A,B] encodes square absence by the same recursion, base not(H_i(A) AND H_i(A+j)), and add not M_ij OR L_i[A+j,B] OR L_i[A,B+j] and its symmetric version. A redundant necessary square-crossing clause follows directly from isometry and boundary isometry: if all four quadrants of a face meet F, paths along i in each j-layer supply i-edges on both sides, hence a square. All these conditions are exact on the membership variables. The alternative retains the old first-step option via --firststep.

The optional symmetry refinement is sound: permute the coordinates within the fixed outside-one set B or its outside-zero complement, preserving all normalized lift constraints and k. Choose the lexicographically least membership word on this orbit, ordered by increasing numerical vertex label. More precisely, for a transposition of a<b, the generator scans pairs x with a present and b absent in increasing numerical x, and enforces V(x)<=V(x^a^b) at the first differing pair. This agrees with the single global lex order on the ordinary increasing numerical membership word, since x<x^a^b, and scanning x in increasing order also scans the first positions at which that transposition can differ. The prefix flag starts true and is forced true whenever the preceding flag was true and the compared memberships agree; after the first difference it may be set false. Thus one orbit representative satisfies all pair-transposition constraints simultaneously. --no-sym disables the refinement. Neither this generator nor the new symmetry clauses were used for the certified rank-five or first rank-four case above; they are used for the subsequent (3,2) certificate below.

## Two further certified d10 cases: rank four complete, rank three context two excluded

The remaining rank-four case (4,3) uses exactly the oriented-facet generator and flags as the other rank-four case, with arguments 10 4 3. CaDiCaL exit 20. The original textual LRAT was large; direct executable checking was killed by the memory limit. The earlier untrusted [dependency trimmer](../sims/trim_lrat7.cpp) retained 257407 of 1918456 additions, emitting a compact binary LRAT. The strict Lean Std checker independently verified that trimmed certificate against the original CNF.

The compact face-crossing generator, with symmetry enabled and `--no-lift --no-boundary --no-meet`, eliminated (3,2), exit 20 in 925.40 real seconds. The trimmer retained 691825 of 9483817 additions; the binary LRAT was independently verified against the original CNF. The exact geometric-to-CNF reduction and lex-orbit argument are above.

| d | k | r | variables | clauses | checked LRAT actions | result |
|---|---|---|---:|---:|---:|---|
| 10 | 4 | 3 | 90658 | 2555786 | 953762 | VERIFIED |
| 10 | 3 | 2 | 593693 | 3975371 | 1741117 | VERIFIED |

Exact SHA-256:

| case | DIMACS | raw textual LRAT | trimmed binary LRAT |
|---|---|---|---|
| 43 | d7b90c372b7c9ed045f48f169a57bedaf87a90e5c624ada400c2b8f0ec478710 | d12cdc9a2fb8d320996de6eae0e6e265aee691ad46ced94626ce8f0e6243dd6b | 73f2d2853305261591bf79e7154ca163d1ef44173bff673c0d853704d8bfbdf6 |
| 32 | 642f9a0e4f47632d3c9564549c5df5460650d6697f9a2afc4f514ef8aebc8e43 | 49f3d8909d5ed1b92218cef9fb212a3750d08814ed9f2b4c6b484392c91d2ff6 | f3d30e3c7289244cd78a101a8e9ff03df9cdfa14a707e230618b074944627165 |

Reproduce from sims:

    python medico_oriented_facets_agent7.py 10 4 3 f10-43.cnf --no-lift --no-boundary --no-meet
    python medico_face_crossing_agent7.py 10 3 2 c10-32.cnf --no-lift --no-boundary --no-meet
    g++ -O3 -std=c++17 trim_lrat7.cpp -o trim_lrat7
    for c in f10-43 c10-32; do
      cadical --lrat --no-binary -t 2900 --realtime "$c.cnf" "$c.lrat"
      test $? = 20 || exit 1
      nc=$(awk 'NR==1 {print $4}' "$c.cnf")
      ./trim_lrat7 "$c.lrat" "$c-trim.lrat" "$nc" || exit 1
      lean --run CheckMedicoLRAT7.lean "$c.cnf" "$c-trim.lrat" || exit 1
    done

Thus every d10 counterexample would have minimum support rank 3, and every contracted coordinate's normalized exceptional lift would have context weight 3 or 4 (weight 2 now excluded for the entire family). The only remaining normalized cases at that checkpoint were (3,3) and (3,4). **Both are now excluded by the [24-case dimension-ten proof and certificates](rank-three-d10-agent7.md).** Thus the unrestricted criterion holds through dimension ten; every remaining counterexample has d>=11 and 3<=k<=d-5. The arbitrary-dimensional problem is still open; independent review and external priority remain pending.
