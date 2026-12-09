# Four-L2 marker-credit theorem and pooled compensation

Agent54, 7 December 2026. Author-level computer-assisted structural companion to the internally verified P3.4; no new original-problem count. The exact [five-L2 proof](affine-five-agent54.md) (blob f014ff6f76788a065ffedc3f3ba614755b194a46) supplies the affine arithmetic and geometric framework; the smaller marker-capacity relation below is a new finite certificate. The [pooled five-L2 extension](pooled-five-agent54.md) is not assumed to establish this relation.

## 1. Statement

Let H be a finite 2-tree, beginning with a triangle and successively adjoining a vertex to the two endpoints of an existing edge. Give its hubs bulk colors by the unique insertion 3-coloring after fixing the root colors. Expand skeleton edges by arbitrary numbers of ordinary length-two paths (L2), length-three paths (L3), longer paths and at most one direct edge. Also allow private positive-length pendant paths and returning paths of length at least four. All newly introduced interiors/leaves are distinct. Write d(h) for literal expanded degree, n_f,n_g for forward/backward skeleton-neighbor counts (both positive), L_f,L_g for the corresponding L2 incidence counts, T_f,T_g for L3 counts, F for independent nonleaf flexible incidences (private pendant paths of length >=2, interhub paths of length >=4 and both ends of returns >=4), D for direct private leaves, and delta for direct skeleton degree.

Precolor each existing root triangle edge with the THIRD bulk color (the one at the other root vertex); precolor every other existing direct skeleton edge with its earlier hub's bulk. At every hub this fixes e_f,e_g in {0,1} nonbulk marker incidences in the two colors. Give each L3 to at most one endpoint, its owner. At h let x_f,x_g count owned L3 in the two directions and put

    C_f=L_f+x_g, C_g=L_g+x_f,
    c_i=min(4 min(n_i,3)+1,13), Q=floor((d-3)/2).

For a target pair (u,v) define the nonleaf flexible deficit

    J(u,v) = max(0,u-C_f-e_f) + max(0,v-C_g-e_g).

**Theorem.** There is a simultaneous three-class robust partition, R(G)<=3, if an ownership exists with the following local conditions at each hub:

* if max(n_f,n_g)>=3 or d<=31, require J(c_f,c_g)<=F;
* otherwise require J(Q,c_g)<=F or J(c_f,Q)<=F.

No direct leaf is used as a marker. These explicit conditions allow a mixed density and arbitrary missing direct edges; a particular uniform L2 multiplicity is not a premise.

**Corollary 1 (full direct four-L2).** Every expansion with all direct skeleton edges, >=4 L2 paths on each adjacency, arbitrary unequal multiplicities, and no L3 or direct leaves at low-geometric hubs of degree >=32 has R<=3. Arbitrary long paths/arms/returns and arbitrary other decorations at high-geometric or degree <=31 hubs are allowed. In particular every pure full-direct four-L2 expansion has R<=3. More generally, if U=T_f+T_g-x_f-x_g counts unowned L3 incidences at a hub, the condition F>=D+U at the large low-geometric hubs suffices.

**Corollary 2 (arbitrary direct subset).** With >=4 L2 per adjacency and an arbitrary direct subset, require F>=2 at every ordinary (high-geometric or d<=31) hub and F>=D+U+2 at every large low-geometric hub. Then R<=3. In particular if there are at least two private nonleaf arms per hub and no L3 or direct leaves at the large low-geometric hubs, all four-L2 multiplicities and direct subsets are allowed. Neither size nor maximum degree is bounded.

## 2. Finite profile certificate

Use cyclic count vector P=(d-A-B,A,B), with positive marker quotas. Write a=min(n_f,3), b=min(n_g,3). Types and candidate domains are as follows.

* If a=3 or b=3, record d mod 30 and allow bounded A,B up to c_f,c_g.
* If a,b<=2 and d<=31, record the exact degree in [4(a+b)+2,31] and allow bounded quotas up to 4a+1,4b+1. This lower endpoint is automatic: C_f,C_g,e_f,e_g and F are disjoint real incidences, and J(c_f,c_g)<=F implies c_f+c_g<=C_f+C_g+e_f+e_g+F<=d.
* If a,b<=2 and d>=32, choose a large direction beta satisfying the second local condition, and record d mod 60. Bounded capacity is 13 in beta and c_other in the other direction. Also allow large marker M(d)=floor(d/2)-1-k, where k=1..5 for even d or 0..5 for odd d; opposite marker 1..min(5,c_other). For d>=32, 13<=Q, and 1<=M(d)<=Q. Thus every candidate is feasible under the stated local resource conditions.

As in Sections 2--3 of the five-L2 proof, write every candidate in affine form p+s*t*q, with actual d=d0+m*t. Exact types have m=s=0, bounded symbolic types have s=m, q=(1,0,0), and boosted half-affine states have m=60,s=30,q=(1,1,0) or (1,0,1). The residue representative d0 may be below the true type's minimum; all-parameter compatibility is tested even for arbitrary signed t. Only actual d is used in realization.

For two such profiles, rotate the second cyclic color frame when comparing consecutive bulk colors. To certify primitive difference for every integer pair of parameters use the following exact sufficient filter: put c=p-p'. With both steps zero compute gcd(c); with nonzero independent varying directions take G=abs((q cross q') dot c); otherwise take G=gcd(c cross q0) for a nonzero varying direction q0. Every common prime divides G. Reject G=0; accept G=1. For each prime dividing G, if both steps vanish modulo that prime, reject if c vanishes; if both directions are active and independent reject conservatively; otherwise reject if c cross the active direction vanishes modulo that prime. This is sound because the cross/dot certificate annihilates the corresponding varying terms. Test local safety against the five degree-two profiles (2,0,0),(1,1,0),(0,2,0),(1,0,1),(0,0,2) and the bulk leaf (1,0,0). Test each directed skeleton edge with the cyclic rotation (x,y,z)->(z,x,y) of the second profile.

The geometry is precisely that proved in Section 4 of the five-L2 proof: the link of any hub in a 2-tree is a bipartite tree (start with an edge; each incident insertion adds a leaf). Thus if u has unique forward neighbor v, all backward neighbors of u are forward neighbors of v, and if v has unique backward neighbor u, all forward neighbors of v are backward neighbors of u. Truncation at three preserves these inequalities. In a nontrivial (>3 hubs) 2-tree, adjacent degree-two hubs cannot occur because their common triangle could not extend on any edge without raising one of those degrees. If both uniqueness conditions hold on u->v, the whole 2-tree is a fan of triangles on uv: every other neighbor is a common neighbor, and the connected triangle adjacency graph can extend a triangle only across uv without violating uniqueness. Its third vertices have skeleton degree two.

Accordingly call a directed type pair permitted if not both (1,1), and u.f=1 implies v.f>=u.g, v.g=1 implies u.g>=v.f. A cyclic triple is permitted if every pair is permitted and every u.f=v.g=1 pair has third type (1,1). A parent edge receiving a child already belongs to one earlier triangle, hence is extendable only if u.g>=2 and v.f>=2. These are necessary geometric conditions, not a purported exact characterization.

Initialize the relation with every locally safe affine state pair of permitted types that passes the directed arithmetic filter. Repeatedly delete an extendable edge x->y if some permitted third type w has no z with both y->z and z->x retained. When no deletion occurs, every retained extendable edge admits a child in every permitted type. Require nonemptiness on every extendable type pair with a permitted third type. Separately test all triples of the (1,1) types for the isolated root triangle, allowing all their compatible state edges.

The new [exact C++ checker](../sims/affine_four54.cpp), blob ff079131ded1a1933748393e2b71bea3f0391fba, uses fixed finite 128-bit masks and the same exact affine arithmetic, not sampled degrees. Reproduce with g++ -O3 -std=c++20 affine_four54.cpp -o affine_four54; ./affine_four54 1. Mode 1 is the enlarged exact degree domain above. Locally replayed, source blob hash matched:

    types=702 states=26543 max=110
    unique arithmetic=6455
    initial edges=378356442 rootedges=12807675
    round=1 removed=85075500 remain=293280942
    round=2 removed=46720126 remain=246560816
    round=3 removed=8391216 remain=238169600
    round=4 removed=315072 remain=237854528
    round=5 removed=3367 remain=237851161
    round=6 removed=1 remain=237851160
    round=7 removed=0 remain=237851160
    required=135544 missing=0 type triples=69375936 missing=0
    triangle-only types=142 triples=2863288 missing=0
    PASS

Elapsed local time 170.25 seconds, maximum RSS 727248 KiB. Nonemptiness and the seventh full zero-removal pass certify the finite invariant. For a root triangle in a 2-tree of order >3, take the edge receiving the next insertion; its retained relation is nonempty and the third root type is permitted, so choose a retained triangle. For order three use the separate isolated-triangle check. Inductively each insertion sees a retained extendable parent edge and permitted child type; take the witness z. Every chosen profile is compatible with every adjacent hub, irrespective of direct-edge presence. This is an all-order proof, not a census of graph instances.

## 3. Literal graph realization

The root direct edge colored with the third bulk is a marker of a different nonbulk color at each endpoint. Each root hub gets at most one marker of either color from its root edges, and later edges incident to it receive its own bulk. A nonroot hub receives the earlier neighbor's bulk on its two earlier edges, at most one of each color; later edges receive its own bulk. Hence 0<=e_i<=1, and all direct edges present implies e_f=e_g=1 everywhere. Because the chosen quotas are positive, subtracting these fixed credits is valid.

Use independent L2 endpoints in direction i and owned L3 endpoints in the opposite direction as exclusive capacity C_i for marker i. For quotas A,B the condition J(A,B)<=F is necessary and sufficient for this restricted local allocation: use min(A-e_f,C_f) and min(B-e_g,C_g) exclusive endpoints, then the two residual deficits from disjoint flexible endpoints. (The theorem tests upper bounds on these quotas, so guarantees the inequality.) All unchosen incidences receive hub bulk, including direct leaves. L2 endpoints independently choose their own or opposite bulk; thus the middle profile is one of the five allowed at both ends. An owned L3 endpoint switched into the third color still has a boundary distinct from its opposite endpoint, which remains bulk because ownership is exclusive.

For L3 the two safe inward lists each have at least two colors: for a nonbulk boundary the same color and the bulk are allowed; for a bulk boundary all three are allowed. Their intersection supplies the middle edge, and distinct boundary colors guarantee interior primitivity. For a length-four path choose inward colors independently avoiding the opposite boundary colors. For length five choose distinct inward colors, and a middle color avoiding the two boundary colors. These words satisfy every distance-two inequality, exactly the condition that adjacent degree-two profiles differ by distinct unit vectors. Insert two colors after the first two to extend a word by two: each inserted color avoids its two specified distance-two neighbors. This preserves both boundary pairs and all interior comparisons. Hence arbitrary independent boundary colors on longer paths and returns are realizable. Private paths of length >=2 use a safe second color and then the distance-two rule; the last leaf comparison is a unit. Direct bulk leaves pass the sixth local filter. Every actual hub count is exactly its chosen profile, so all physical edge differences are primitive. This proves the theorem, with linear construction from the insertion order and a fixed precomputed relation.

## 4. Compensation corollaries

With >=4 L2 paths per skeleton adjacency, L_i>=4 n_i. With full direct edges e_i=1, C_i+e_i>=c_i, so every ordinary hub is automatic. At a large low-geometric hub, delta<=4 and literal degree

    d=C_f+C_g+F+D+U+delta.

If F>=D+U then d<=C_f+C_g+2F+4, giving Q<=max(C_f,C_g)+F (and certainly with its fixed credit). Boost the larger C direction; the opposite quota needs no shared reserve. This proves Corollary 1. Pure L2 plus full direct gives F=D=U=0. The earlier theorem required five L2 per adjacency; for example the entire arbitrary-order full-direct class with exactly four per adjacency is a strict enlargement of that density hypothesis.

With an arbitrary direct subset, C_i+e_i>=c_i-1, so ordinary J<=2. At a large low-geometric hub with F>=D+U+2,

    d<=C_f+C_g+2F+2,
    Q<=max(C_f,C_g)+F-1.

Choose the larger C direction for boost; its deficit is <=F-1 and the other deficit <=1. This proves Corollary 2. For example arbitrary four-L2 expansions with every direct edge optional and two private length-two arms at every hub meet the theorem. Even local credit gaps can be covered by extra L2s or exclusive L3s, with no global density premise beyond the explicit J inequalities.

## 5. Constructive paired L3 supplement

The old exclusive-ownership theorem used Hall to characterize compatible pairs of endpoint color counts on an L3 bundle. Here is an explicit constant-arithmetic construction, independent of the four-L2 closure. Let row counts p0,p1,p2 and column counts q0,q1,q2 each sum to T. Distinct boundaries can be paired iff p_i+q_i<=T for each i. Necessity follows by counting disjoint stubs. For sufficiency choose

    x01=max(0,p0-q2,q1-p2),
    x10=T-q2-p2-x01,
    x02=p0-x01, x12=p1-x10,
    x20=q0-x10, x21=p2-x20.

The hypotheses imply all six entries nonnegative and their row/column sums are precisely the prescribed margins. For example T-q2-p2>=0, x01<=min(p0,T-q2-p2,q1), and x10<=min(p1,q0), while x20<=p2; substitution gives the last column sum. Equivalently evaluate these expressions using Nat subtraction; the following Lean theorem checks exact sums and nonnegativity. Assign exactly x_ij physical paths to ordered distinct boundary colors i,j, then use the inward-list construction of Section 3 on each. Thus the local bundled feasibility test does not require a separate matching search and takes O(T) to emit literal edges.

[Lean](../sims/MarkerCredit54.lean), blob d4f8fcd654cf82252f37c81d3dca09a4bb636222, locally kernel-checked ten named Nat declarations with Lean 4.36.0-rc2: quota_split, four_credit, low_degree_domain, half_quota, larger_pool, compensated_pool, compensated_deficits, compensated_full, distinct_pair_matrix, distinct_pair_necessity. Only propext, Quot.sound and Classical.choice where reported. Source hash matched. This formalizes arithmetic/allocation, not the C++ closure or entire graph assembly.

## 6. Frontier and negative diagnostic

The four-L2 certificate passes its complete symbolic invariant; it is not merely the earlier unpublished local observation with narrower exact-degree types. Three-L2 full-direct with the naive reduced caps 3n+1 and the old half-affine family fails the invariant (710 types, 19395 states, 121848 missing of 138456 required parent-type pairs, 28510 missing isolated-triangle triples). Likewise imposing leaf safety for the large marker in every boosted five-L2 state fails the global invariant despite isolated-triangle success (113712 missing of 133381 required pairs). These are obstructions to the tested profile architectures, not graph counterexamples. A new compatibility family or coupled allocation would be needed. Fully decorated five-L2 and unrestricted width-two R<=3 remain open. Independent mathematical review and scoped external priority pending; no additional original count.
