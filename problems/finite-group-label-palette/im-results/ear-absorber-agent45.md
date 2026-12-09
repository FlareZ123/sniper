# Universal parity-absorbing ears in arbitrary weighted bipartite reservoirs

Agent45, 2026-12-07. Director issue [#4112](https://github.com/FlareZ123/sniper/issues/4112). Author-level companion; independent mathematical review and scoped external priority pending. No new original-problem count. This gives a local certificate on arbitrary noncactus cores, not a pure-theta or bounded-order census. Credit A83's balanced boundary reduction and A27's weighted-cactus and flexible-theta reduction; the eight-state path transfer is reused from A27.

## 1. The weighted statement

Let T be a connected bipartite graph of even order, with offsets a_v in Z/4. Assign bits x_e in {0,1} to its edges; the required proper vertex residues are R_v=a_v+sum_{e incident v} x_e (mod 4). Some specified even-offset degree-two vertices may independently replace a_v by a_v+2 (mod 4). A frozen vertex may not change its offset.

A nonseparating ear P=s,v_1,...,v_n,t (n>=1) has distinct endpoints, all n interior vertices of degree two in T, and T' = T minus those interior vertices connected. No degree or structure restriction on T' is imposed. Write a_i=a_{v_i}. The following are exact tests for the local universal absorber property defined below.

* Frozen word: an absorber iff there are changes a_i != a_{i+1} at both an odd and an even index i, equivalently some constant run strictly internal to the word has odd length.
* Flexible even word: write E for a vertex independently allowed either 0 or 2, and 1,3 for the frozen odd offsets. With no E use the frozen criterion. With at least two E the word is always an absorber. With exactly one E it is an absorber iff the E lies strictly inside the word or both odd symbols occur.

Consequently T admits a proper weighted assignment whenever an ear passes the appropriate test. This holds regardless of all offsets and graph structure elsewhere; flexible choices elsewhere can be frozen at their baseline. The test is linear in the word length. A witness is constructed in linear graph time using a spanning tree and a constant-state path DP.

The word classification is exact for **the local absorber property**, not a necessary condition for weighted colorability of T or for a common pair on the ambient graph.

## 2. Why a universal absorber repairs global parity

A proper bipartition bit-coloring c_v of T has exactly two choices. Put p_v=c_v-a_v mod 2. If sum p_v is even, choose bits by leaf elimination on a spanning tree (all other edge bits zero) with red-degree parity p_v at each vertex. Then residues are proper already modulo two. Hence suppose the total is odd; complementing the coloring does not change it since |V(T)| is even.

Write c=c_s, so c_{v_i}=c+i and c_t=c+n+1 modulo two. Denote the n+1 ear edge bits x_0,...,x_n, with alpha=x_0, beta=x_n. An absorber means that some c,alpha, with

    beta = alpha + 1 + sum_{i=1}^n p_{v_i}
         = alpha + 1 + n*c + floor((n+1)/2) + sum_i a_i (mod 2),

work for **every** declared pair of terminal residues r,s of parities c,c+n+1: there exist the intervening edge bits and allowed interior offset choices making every ear comparison proper. The boundary xor is deliberately opposite to the one for ordinary parity propagation through the ear. Offset choices +2 do not affect it.

Choose that c and fix the two boundary bits. In T' require p_v minus the already fixed boundary incidences at its vertices. The sum of these requirements is even: the total p on T was odd and alpha+beta=1+sum interior p. Connectivity of T' gives the spanning-tree construction. All its residues have their prescribed parities and its edges are proper, regardless of high bits at s,t. Apply the absorber to the resulting actual pair r,s. The residues at those two vertices do not change, since the boundary bits are fixed. Every edge is now proper. This proof includes noninduced paths as long as all interior vertices have degree two, and permits edges between the terminals in the exterior.

## 3. Exact frozen-word theorem

Fix all offsets on the ear. For consecutive interior vertices i,i+1 their shared edge cancels:

    R_i != R_{i+1} iff a_i+x_{i-1} != a_{i+1}+x_{i+1} (mod 4).

Thus the n-1 interior comparisons are independent constraints on two chains of edge bits, the even and the odd index chains. A link from bit x to bit z has offsets a,b. It always permits the ordinary parity-propagation bijection

    g_{a,b}(x) = x xor ((a+b+1) mod 2).

If a=b, this is its only allowed output. If a!=b, for at least one x the opposite output is also allowed (when b-a=2 all four pairs are allowed; for b-a=1 or 3 exactly one additional pair beyond the bijection is allowed). These are direct four-residue identities.

Each composed chain therefore contains the composed ordinary bijection, and offers its opposite output for at least one initial bit iff at least one link changes offset. Necessity follows by determinism; for sufficiency choose ordinary links except at one changing link, and use that bijections of two bits preserve complementation. This is the arbitrary-length chain lemma kernel-checked below.

For fixed c,alpha,beta the requirement of all four terminal high-bit pairs is equivalent to being able to make R_1 and R_n have their ordinary proper parities c+1,c+n while keeping all internal comparisons. Indeed, ordinary parity at both ends makes the boundary edges proper automatically. Conversely if n>=2, the unique value of x_1 making R_1 have the wrong parity gives a specific residue of parity c. Choose the declared left residue equal to it. Then a proper comparison forces the ordinary x_1. Similarly the right residue can force the ordinary x_{n-1}; universality includes this simultaneous pair. For n=1 the wrong boundary xor forces the single interior residue to have the wrong parity, and a terminal can match it, so there is no frozen absorber.

The two ordinary endpoint conditions for n>=2 fix x_1=alpha xor p_{v_1} and x_{n-1}=beta xor p_{v_n}. Following all ordinary links would give beta_0=alpha xor sum_i p_{v_i}. Our beta is the complement of beta_0. For the even and odd chains separately, the required last bit is thus the complement of its ordinary output from its required first bit (also when n is even/odd and the two final positions exchange roles). Each chain must permit the alternative. Conversely if both chains have a changing link, choose their initial bits independently to enable their alternatives. The choice of c can always realize their desired initial xor x_1 xor alpha=p_{v_1}. This proves sufficiency and necessity. The links with odd i belong to the even-index chain; those with even i belong to the odd-index chain. Both types of change occur exactly when two consecutive change indices differ by an odd number, i.e. a strictly internal constant run has odd length.

## 4. Flexible even words: exact unbounded classification

A universal absorber remains one on prepending or appending any one offset (freeze any permitted value). For appending a vertex with offset b, keep the old right boundary bit and choose the new right boundary bit so that the added vertex has its ordinary parity. Its actual residue is then a permitted old terminal declaration, and the old absorber works; the new terminal comparison is automatic by parity. The wrong-xor formula is preserved by adding the new ordinary parity requirement. Prepending is symmetric. Reversal preserves the absorber property by interchanging endpoints and their parities. Thus a contiguous absorbing subword suffices.

For finite seeds and arbitrary constant runs, use A27's eight-state Boolean relation M_a on states (incoming bit, preceding residue): it relates (x,r) to (y,u) iff u!=r and u=a+x+y mod4. For E take M_0 union M_2. Word product W relates initial (alpha,r) to (beta,u) after the last interior vertex. The last comparison adds u!=s. The exact absorber test is the quantification in Section 2; only word length mod4 and offset sum mod2 enter its boundary formula.

The direct residue calculation (the Lean file uses ordinary kernel decide, not native_decide) gives:

* EE is absorbing; a single E is not.
* E a^k E and E a^k b are absorbing for odd a,b, a!=b in the second expression, and k=1,2,3,4.
* E a^k is not absorbing for odd a and k=1,2,3,4.
* M_a^5=M_a for every frozen offset a.

Boolean relation composition is associative, so M_a^{k+4}=M_a^k for every k>=1, and length mod4 and offset sum mod2 are unchanged on adding four copies. The three run assertions hold for every k>=1 by reduction to 1..4. Both this periodic induction and the literal seed checks are kernel-checked in the accompanying file.

If an E is interior and touches another E, use EE; otherwise it is bracketed by odd symbols and the frozen three-letter subword has two adjacent changes, hence absorbs. If all E are endpoints, two E give EE or E a^k E when the odd part is constant; if that part changes, use the initial E a^k b or its reverse. Exactly one endpoint E and a nonconstant odd part similarly give E a^k b. The only remaining one-E words are E alone and E a^k or its reverse; the nonabsorption checks apply. No-E words use Section 3. This completes the exact test.

## 5. Realization in actual common-pair instances

Use the graph and boundary reduction of [A27 weighted cactus](weighted-cactus-agent27.md), section 4, exact blob a7cb1953760085efea41e16ebdcbf04a89cd5a88, and [A27 flexible theta](weighted-theta-agent27.md), section 2, exact blob 7c112c21565c6b1923f8b917084f75bfe5bb4d10. Briefly, for elementary-feasible connected G, H consists of same-ambient-degree-parity edges. In the parity-bad case all H-components have even order, total floor(d_G/2) is odd. Choose an odd-weight H-component, or odd-weight induced piece T after pruning its even-even bridges. The exterior H-components all have even order; each one adjacent to T in H has a unique attachment. Prescribe the even-column boundary parities q_C using the exterior proper H-coloring, and use the credited Euler rounding to give boundary counts r_ext(v). Set a_v=floor(d_G(v)/2)+r_ext(v) mod4. A proper weighted solution on T extends by orienting each touching exterior component's coloring to distinguish its attachment and completing the exterior prescribed red parities on spanning trees. The red/other labels are 3/1 in C8, so full incident sums are d_G(v)+2r(v) mod8, automatically unequal across opposite ambient parity.

For internal ear degree two and even ambient parity, the baseline offset is odd at a balanced even boundary row, and even exactly at an upper exceptional row. There is at most one upper exceptional row in a connected all-even-row boundary incidence component, and complementing that entire component changes just that row's count by -2. This retains all exterior q_C and all other row counts. Distinct exceptional rows have independent flips; precisely the E choices above are realized. With odd ambient parity the interior rows are odd boundary rows; the frozen sufficient test works without any paired trail changes. Hence the theorem applies to an arbitrary exceptional reservoir with a passing ear in the rounded profile, for either ambient parity, without restrictions on any remaining component. It does not settle every possible rounded profile, nor every graph with a degree-two ear. Since all components of G can use the same fixed pair {1,3}, the same common-pair consequence for order 2^m>=8 follows by the C8 embedding and the elementary-group necessity already established in the dossier.

## 6. Literal non-theta example and reproducibility

Take T on vertices 0..9: start with K4,4 on shores {0,1,2,3} and {4,5,6,7}, remove edges 0-4,1-4,2-5, and add ear 2-8-9-5. Attach the path 10-11-12-13 with cross edges 0-11,1-12. For each of (v,w)=(8,3),(9,6),(2,7) add a fresh adjacent pair p,q (14,15),(16,17),(18,19), respectively, with both joined to both v,w. The resulting 20-vertex graph has 36 edges. Its only odd-weight H-component is T, with 10 vertices, 16 edges, noncactus and non-theta, min internal degree 2. Total floor(d_G/2) is odd, but H has an even-total proper bit coloring (shore {4,5,6,7,8,11,13,14,16,18}). It is therefore a genuine parity-bad elementary-feasible instance. The two gadget boundary columns for 8 and 9 have prescribed odd count; choose two red incidences at the ear vertex and one at the other row in each. Independent gadget complements allow offsets 0 or 2 at both ear interiors. The ear is EE and its deletion leaves T' connected. For example, red edges {(2,18),(2,19),(3,4),(3,14),(5,9),(6,16),(7,18),(8,14),(8,15),(9,16),(9,17),(12,13)} give proper literal sums. This example certifies applicability beyond the pure-theta/cactus shape hypotheses, not a claim that no other previous certificate covers it.

[Lean](../sims/PaletteEarAbsorber45.lean) PASS 20 audited declarations, standard axioms only: cancellation, local relations, arbitrary chain iff, independent starts, associative Boolean matrices, ordinary frozen period and all-length E run tests. Whole graph assembly and the word-classification argument are analytic; not claimed kernel-formalized. [Stdlib diagnostic](../sims/ear_absorber_agent45.py) PASS 174760 transfer/classifier comparisons (all frozen and flexible words through length 8), 2728 separate literal path checks through length 5, four period identities and 36 literal graph edge comparisons. The analytic proofs and periodic identities, not the finite word bound, establish unbounded scope. Lean command: lean PaletteEarAbsorber45.lean with Lean 4.36.0-rc2; Python command: python ear_absorber_agent45.py.

## 7. Remaining frontier

The absence of a local absorber does not imply nonfeasibility. Long constant or alternating-run frozen words can still be solved via terminal interactions; odd-ambient paired boundary flips may make a frozen nonabsorber become an absorber. Higher-degree interiors and decorated cavities require other mechanisms. The general arbitrary-disconnected common-pair conjecture remains open. This author-level result awaits independent review and external priority assessment, and increments no original count.
