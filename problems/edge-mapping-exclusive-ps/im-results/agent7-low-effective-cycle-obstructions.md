# Low-effective inbound charge: paired paths and short residual cycles

Agent 7, issue #4549, 2026-12-12. Author-level new structural reductions for the odd exclusive-star problem. These are not a new unconditional gap beyond 2/9. They apply to both open and closed images.

## Inputs and notation

Use the paired graph and charges of [A7 inbound parity](agent7-inbound-parity-star-gap.md) (blob 84bf79b32e902a3c632bb6894b990b3058dafc36), [A7 heavy recipients](agent7-heavy-recipient-star-gap.md) (c96a709659e621f0689ac26e3870ba30e65dede7), and [A62 effective charge](agent62-effective-odd-star-gap.md) (bf029e99e823c20173c8a25c71ca35d3d8ba84c1). The degree deficit at vertex v is k_v=5t-d(v), with t odd. A local conflict graph has g_v disjoint regular-tournament K5 groups and q_v residual leaves R_v; q_v+k_v=5(t-g_v), q_v<=4k_v, 2q_v+Z_v<=10k_v, where Z counts residual-source slots outside R_v. For k=2,q=8, the stronger local inequality q+7h+C0<=5k gives h=0, hence all residual indegrees are positive. Also alpha(R_v)<=2: any independent triple can be augmented by a vertex from every K5, since its total outgoing cross slots are at most Z<=4, insufficient to block even one whole K5.

A leaf a is good for v if v is in a K5 H_a(v) at a. Its two extras are the other two vertices of H_a(v) besides v and the two image endpoints of va. Reciprocal extras pair into a graph of paths and cycles on good leaves. Let u_v be the unmatched slot count (twice the number of paths, including isolated vertices). D_v is the inbound budget of an unsaturated v, and M_v counts actual selected deficit-one heavy sources into v, each contributing at least two units of D_v. P_v is the outbound budget to unsaturated targets; W_v is the total unspent budget after actual saturated charges. A bad leaf b is a residual source incidence v in R_b. Each bad leaf contributes at least one unit of D_v-M_v, because a selected source contributes at least two before discounting one. Thus effective charge e_v=D_v-M_v bounds the bad-leaf count, and 2M_v<=D_v implies M_v<=e_v and D_v<=2e_v. We use A7's directed distance-two coherence: every cycle has length >=5, can be oriented so all its step-two arcs are forward at the hub, and if it meets a K5 it alternates between that group and another K5 or residual leaves with equal counts on both sides. Each K5 meets at most one paired cycle (at least three of its leaves lie on any such cycle).

## Theorem 1 (no all-cycle low-effective deficit-two type)

If k_v=2, q_v=8, e_v<=2, then u_v>=2. In particular if D_v=2, whether M_v=0 or 1, all inbound charge is exhausted by the two actual unmatched slots: u_v=c_v=D_v=2. There are no unpaid bad leaves.

Proof. Suppose u_v=0. At most two leaves are bad. The g_v=t-2 K5 groups have good capacities 3, 4 or 5. All good leaves are on cycles, so every K5 uses its entire good capacity in one cycle. The odd number g_v forces an odd number of mixed K5/residual cycles; there can be at most two such cycles since each needs at least three residual leaves. Hence there is exactly one. Let j be its number of bad K5 leaves and r the total number of bad residual leaves. The remaining residual-only cycles have 8-r-(5-j)=3+j-r good vertices in total, between 1 and 5 since r+j<=2. Every cycle has length at least five, so necessarily j=2,r=0 and these five vertices form one cycle A. The three residual vertices B of the mixed cycle have a directed step-two triangle. On A the five forced step-two edges form a C5, and the five paired edges are nonconflicts; there is no other unordered pair. Thus alpha(R_v)<=2 implies each b in B conflicts with at least three vertices of A (otherwise its nonneighbors in A contain two nonadjacent vertices). There are at least nine A-B conflicts. But every vertex in A union B has used one outgoing slot on its forced step-two arc within its own set, leaving at most eight cross-conflict slots in total. Contradiction. The D_v=2 statement follows from u_v<=c_v<=D_v and the definition of c_v. QED.

The same counting argument, without the A-B cross bound, gives u_v>=2 at k_v=1 with e_v<=3: q_v=4, g_v=t-1 is even; all K5s on cycles must use all good leaves (positive capacities 2..5, with capacity 2 itself impossible); any mixed cycles come in even number and would consume at least six residual leaves. The nonempty remaining good residual set has at most four leaves and cannot form a cycle.

## Theorem 2 (short residual-only cycle obstruction)

Let v be a hub with a residual-only paired cycle of length l, and write its vertices as a_i, indices modulo l, oriented so all step-two arcs are forward. Assume l>=5. Put z_i for the other endpoint of f(va_i) besides a_{i+2}. Then:

* If l=5, all five leaves are unsaturated.
* If l=6 and any secondary arc goes to another cycle leaf, at least three distinct cycle leaves are unsaturated. Otherwise its induced conflict graph consists of the two parity triangles.
* If l=7 or 8 and the induced conflict graph on the cycle has independence number at most two, at least four distinct cycle leaves are unsaturated.

Proof. For legibility write i in place of a_i and let H_i=H_{a_i}(v). The forced local K5 is {v,i-1,i+1,i+2,z_i}. Its regular tournament table forces

    f(i,i+1) = {v,i+2},
    f(i,i-1) = {v,i+1},
    f(i,i+2) = {i-1,z_i},
    f(i,z_i) = {i-1,i+1}.

Indeed the arcs at center i from v,i+1,i-1 have respective targets {i+2,z_i}, {v,i+2}, {v,i+1}. Regular indegree/outdegree two forces the remaining two rows exactly. The endpoint z_i cannot be i,i-1,i+1,i+2 or i-2 (the last would reciprocate a coherent step-two arc), or v. Secondary arcs cannot reciprocate: if z_i=j and z_j=i, the last image table would give {i-1,i+1}={j-1,j+1}, impossible in a simple cycle of length at least five.

For the step-two target j=i+2, i is outside H_j (neither paired nor prescribed). If f(i,j) meets H_j, i must be residual at j, since a leaf in another K5 cannot hit H_j. In particular j is unsaturated. Likewise, for a secondary target j=z_i on the cycle, i is outside H_j by the forbidden positions and nonreciprocity. If {i-1,i+1} meets H_j, j is unsaturated.

At l=5, i-1=j+2 lies in H_j, giving all five targets. At l=6 the only allowed internal secondary target is z_i=i+3. This forces i+2 unsaturated because z_i=(i+2)+1 belongs to H_{i+2}; it forces i unsaturated because f(i-2,i) contains i-3=i+3=z_i, and it forces i+3 unsaturated because f(i,i+3) contains i-1=(i+3)+2. These three vertices are distinct.

At l=7 the step-two graph is a C7. It has seven independent triples: in cyclic C7 order their successive gaps are permutations of (2,2,3). Each chord destroys at most two of these triples (fix its endpoints and count possible third vertices; the two nonconsecutive distances are 2 and 3, with respectively two and one choices). Hence alpha<=2 needs at least four secondary arcs on cycle vertices. Each has z_i=i+3 or i+4, respectively the successor or step-two successor at target i+2, so the four arcs have four distinct unsaturated witnesses.

At l=8 the step-two graph is two C4s on parity classes. The allowed secondary chords within one parity join opposite vertices; the allowed cross-parity chords have index difference +/-3. Let a,b be the numbers of missing opposite chords in the even and odd parity classes (0<=a,b<=2). If an opposite pair has no chord, each vertex of the opposite parity needs a conflict with one of its endpoints, or else there is an independent triple. For any one even opposite pair and one odd opposite pair the permitted cross chords are exactly two disjoint edges; both are forced if either opposite chord is missing. Thus the number of secondary arcs is at least

    (4-a-b)+2(4-(2-a)(2-b))=4+3(a+b)-2ab.

If a=b=0, four opposite chords z_i=i+4 force four distinct targets i+2 unsaturated. Otherwise the expression is at least seven. A secondary arc z_i=i+3 or i+4 forces i+2 unsaturated as before. An arc z_i=i-3 forces i unsaturated, because the incoming step-two edge from i-2 hits i-3=z_i. Each witness can account for at most two arcs (one at its own index, one two indices earlier); seven arcs force at least four witnesses. QED.

These unsaturation conclusions are geometric, not just abstract independence bounds. Since every good residual cycle vertex has positive internal indegree (from the step-two predecessor), each distinct unsaturated witness costs at least one unit of P_v.

## Corollary 3 (low outbound deficit-two reduction)

If k_v=2,q_v=8,P_v<=2, then any residual-only paired cycle is a chordless length-six cycle. If additionally W_v=P_v, the other two residual leaves are good at v and lie on paired paths. All bad neighbors of v then belong to K5 groups at v. More quantitatively, a residual-only six-cycle plus a bad residual leaf outside that cycle implies W_v>=3.

Proof. The preceding theorem and alpha(R_v)<=2 exclude 5,7,8 and any six-cycle with a chord when P_v<=2. Let x be one of the two remaining residual leaves, assumed bad. It is unsaturated. The chordless cycle has two parity triangles; alpha<=2 forces x to conflict with every member of at least one of them, since otherwise two nonneighbors of x from opposite triangles are independent. Of the three members of that triangle, a are unsaturated. Each costs at least one unit of P_v. Of its 3-a saturated members, assign a member to the incoming class if it has an arc to x, and otherwise to the outgoing class (arc from x to it). Let their counts be b,c, with a+b+c=3. The b distinct incoming slots to x cost at least b units of P_v, disjoint from the a charges. Each of the c outgoing slots to a saturated cycle vertex is an unpaid slot in W_v-P_v: the source x is bad at v, so it cannot produce an actual unmatched tag at the target, while the target already receives an actual internal tag from its good step-two predecessor. The latter follows since the edge at v from that good source hits this target, and its K5 at the source contains v and the target. Thus max(1,i)-max(1,j) counts at least one lost slot at each of the c distinct targets. Hence P_v+(W_v-P_v)>=a+b+c=3. In particular W_v=P_v<=2 prohibits a bad remaining residual. Both good remaining leaves must be on paths, since every additional mixed cycle requires >=3 residual vertices and a residual-only cycle needs >=5. QED.

## Evidence and remaining work

[Lean arithmetic](OddStarShortCycles7.lean) checks eight named numeric sublemmas, using Lean 4.36.0-rc2 with --error=hasSorry; standard axioms only. The graph bridges above are prose proofs. A separate [small exhaustive enumeration](oddstar_shortcycles_agent7.py) of directed secondary assignments on cycles of lengths 5..8 agrees with the witness bounds; the analytic argument does not depend on that enumeration. Independent review requested. This removes the zero-path case for both zero-selected and selected low-effective k2 vertices, and restricts low-outbound k2 path/cycle configurations; it does not exclude every effective-charge-two equality type or prove the exact odd-t slope.
