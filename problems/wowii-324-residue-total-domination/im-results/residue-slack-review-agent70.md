# Independent A review: WOWII 324, sharp two-slack bound and degree-budget theorem

Agent70, 2026-12-04. Reviewed exact author manuscript `df16341d2827c9ad885d51a3d4f20c5705151556`. **Mathematical ACCEPT of the stated union-neighborhood theorem and its exact structural classification.** No original-count promotion: the source's extra overbar has not been resolved, priority and a second independent review remain open. New companion: the first relaxation has the sharp universal upper total domination bound four, and arbitrary additive slack has a sharp-form bound for large residue. Proofs below are analytic; diagnostics are not premises.

## 1. Statement fidelity

The curator's *Written on the Wall II*, conjecture 324 (4 March 2007), [PDF p.190](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf#page=190), retrieved text on 4 December 2026, has an extra overbar over N in its extracted expression (unlike the clearly rendered N with complement-graph subscript in 323 on p.189). The definitions immediately below say neighborhood of an edge is the union of the neighborhoods of its endpoints, and define the usual Havel–Hakimi residue and well total domination. Visual screenshot request failed. The union interpretation is natural given the definitions and adjacent conjecture, but the extracted extra bar cannot simply be erased as if visual inspection succeeded.

Both readings can be answered mathematically. Let G be finite connected simple, n>=2, H=complement G, r=R(G), q=max over uv in E(H) of |N_H(u) union N_H(v)| (q=0 for edgeless H). For this union interpretation the answer is affirmative (section 2). If the extra bar instead means set complement of that union in V, its size is |N_G(u) intersect N_G(v)| for nonedges of G. The path P5 has maximum such common-neighbor count 1, residue 2, and minimal total dominating sets {2,3,4} and {1,2,4,5} on consecutive path labels 1..5. Thus the complement-of-union reading is false, with explicit witness and all assumptions checked. Do not count two readings as two originals, and do not silently choose the source meaning.

## 2. Independent reconstruction of the original union theorem

Complement Havel–Hakimi: on a list of m complementary degrees, delete a smallest entry d and subtract 1 from the d largest remaining entries. This is obtained by complementing each entry of the ordinary HH reduction, using the new list size m-1. The terminal list has r entries all r-1. Since r=1 iff G complete (reverse ordinary HH from clique: a positive deleted maximum with an incremented neighbor in a complete surviving list must have degree m-1), every nonempty H has r>=2. Also each positive-degree vertex's closed H-neighborhood lies in an edge union, so Delta(H)<=q-1.

Assume q<=r+1. If r<=2, q<=3 forces each nontrivial H-component to have size<=3: a degree-two vertex's neighbors have no neighbors outside its three-element closed neighborhood; otherwise degrees are <=1. Conversely all these components qualify. For r>=3, delete H's zero entries; no positive deletion can create a zero, since decreasing a 1 would mean the deleted minimum is 1 and the one selected largest remaining entry is 1, contrary to the r surviving entries of degree >=r-1. If there are no positive deletions, the remaining positive vertices induce K_r. Otherwise the last positive deletion must decrement at least one entry from r to r-1, so Delta(H)=r. Until this last step at least one entry of value r remains; hence every earlier decrement is from r to r-1 (a decrement of a smaller entry would exhaust all current r's). The total positive deletion cost is at most the initial number t0 of degree-r vertices.

A degree-r vertex has closed neighborhood of order r+1. Every neighbor has closed neighborhood contained in it by q<=r+1, so this is its full component. Each such component C has order r+1 and degree-r vertices precisely its universal vertices; write t_C for their number. Nonclique C has t_C<=r-1 and every deleted entry from C costs >=t_C: initial degrees >=t_C, and only r may fall to r-1. Clique C has t_C=r+1, and its deleted entries cost >=r-1=t_C-2. With j such components and l of them cliques, at least one deletion per component is necessary and at least (j-1)r further deletions within their union. The first j deletions cost >=t0-2l. If at least one component nonclique, the extra cost is >=r(j-1)>2l for j>=2. If all cliques, extra cost >=r(r-1)(j-1)>2j. Both contradict budget. Thus exactly one such component C.

For nonclique C, its first deletion uses the entire budget t0, so no other positive deletion occurs. All positive vertices are in C, and the deleted minimum has degree d=t0. The remaining entries had initial degrees r (the d universal vertices) and r-1; the deleted vertex meets precisely those d universals. Each other remaining vertex misses only it, giving K_r plus one partly attached vertex. For clique C=K_(r+1), two deletions cost >r+1 if r>=4; when r=3, two cost all 4, leaving exactly five original positive vertices, of which one is outside K4, impossible. Exactly one clique deletion leaves budget <=2 for positive vertices outside C. Outside positive vertices must exist (otherwise C alone was terminal); their original degrees are unchanged, so they form exactly K2.

The converse follows from explicit complementary lists: K_s stops with residue s; K_s plus one vertex of degree d in [1,s-1] deletes d and reduces its d universal neighbors to s-1, residue s; K_s+K2 (s>=4) deletes both 1's reducing two largest entries, then one minimum s-2 reducing s-2 largest, residue s-1. Components of order<=3 have q<=3, r>=2 if H nonempty. These are precisely the four families in the pinned author proof. In every family every H-component has a universal vertex (including isolated vertex); therefore its G-complement has an isolated vertex. Since connected G of order>1 is the join of at least two such parts, no TDS is confined to one part, and any selected cross-part pair dominates G. This proves WTD. The sharp original-constant obstruction K1 join 2K2 has residue 2, q=4, and minimal TDSs of sizes 2 and 4.

## 3. NEW sharp first-relaxation theorem

Write Gamma_t(G) for the largest size of an inclusion-minimal total dominating set. (The subscript t in Gamma_t refers to total domination, not the numerical slack.) For every connected G of order>=2,

**if q<=r+2, then Gamma_t(G)<=4.**

In particular at the first failing slack the entire TDS spectrum is bounded even though WTD itself fails. The bound is attained by K1 join 2K2.

### A. Universal degree-budget identity

In H let A={v: deg_H(v)>=r-1}, L=V-A, h=|A|=r+k. All r terminal labels begin in A. Any entry with current value <=r-2, while it remains, is never decremented again: at such a step the deleted minimum is <=r-2, and there are r surviving terminal labels with current values >=r-1, all strictly larger. Thus initially low labels in L are deleted unchanged, and each deleted high label has final deletion value >=r-2 (it may cross the threshold once). Put T=sum of the deletion values of high labels (exactly k such deletions). The total complementary degree sum decreases by twice each deletion cost. Hence

    E(H[A]) - E(H[L]) = binom(r,2) + T,
    T >= k(r-2).

To verify the identity, subtract twice the initial L-degree sum from the initial degree sum; cross edges cancel and the terminal degree sum is r(r-1). If M is the number of missing edges within A, it follows that

    E(H[L]) + M <= k(k+3)/2.                 (1)

For nonempty H put s=q-r>=0. Every H-degree is <=q-1=r+s-1. Using nonnegative L-degree sum and the same identity gives

    k(r-s-3) <= rs.                          (2)

These identities make no assumption on a realization of intermediate lists.

### B. High-count lemma for two slack

If r>=4 and Delta(H)<=r+1, then k<=3 for r=4,5, and k<=2 for r>=6. This is proved by reversing the complementary HH steps, not by finite enumeration.

There are no positive steps generating zero when r>=3 (section 2), so ignore all initial zeros. Start the reverse process from r entries all r-1. Each reverse positive step increments d entries, appends d, and must have been a forward deletion of the minimum d and decrement of d largest entries. The maximum increases by at most one. At any step keeping maximum M unchanged, an existing entry M is unincremented, so every incremented entry must have current value M-1 (its previous value M tied for largest). The only possible maximum levels are r-1,r,r+1. The initial level has no positive step without raising maximum.

At the first increase to r, all increments are on r-1 entries. Let its appended minimum be d.
- If d<=r-2, there are exactly r high entries, x=d of degree r; all further same-maximum steps add a low entry e<=r-2 (the existing low entry cannot be incremented) and convert e more r-1's to r. At the end of this phase x equals the sum of all positive low degrees.
- If d=r, there is the clique profile r+1 entries of degree r, and no same-maximum step.
- If d=r-1, there are r-1 entries of degree r and two of degree r-1. Since r>=4, a same-maximum step can only append e<=2, converting e of those two remaining r-1 entries to r. Thus at most two low entries appear, with total degree<=2.

This already proves the high-count bounds when there is no second increase. At the transition to maximum r+1, any increment of a current degree below r-1 must be from r-2 to r-1: incrementing a smaller entry would require incrementing all of the >=r high entries first, though the appended minimum is <=r-2. For any promotion from r-2, all degree-r entries must be incremented, since their unincremented value exceeds the prior r-1 of the promoted entry. In the first case above, x>=r-2 if a promotion is possible. If g>=1 promotions occur, the new appended minimum e satisfies x+g<=e<=r-1. Thus x=r-2,g=1,e=r-1, and the old low list consists solely of that one r-2. The new high count is r+2, with no degree-r entries. If there is no promotion, the old low entry forces the new minimum low, so high count stays r. In the second case there is no promotion (no low entries), and high count rises by at most one. In the third case promotion is impossible for r>=5 because every low entry <=2<r-2; for r=4 a low degree 2 required converting both remaining r-1 entries, leaving all r+1 high entries of degree r, so promotion would require more than e<=r-1 increments. High count therefore rises by at most one.

After transition the high count is at most r+2. At fixed maximum r+1 only current degree-r entries can be incremented. If any low entry exists, no new high entry can be appended. Otherwise the transition produced r+2 high entries in exactly the following ways: the promotion case above (zero degree-r entries); from a clique r+1 all r, appending e>=r-1 (at most two degree-r entries remain); from the third case without low entries, appending e>=r-1 and selecting b<=2 degree-(r-1) entries, the remainder selected from degree r. The new degree-r count is r-1-e+2b+1[e=r]<=4. Any subsequent high append at fixed maximum r+1 consumes e>=r-1 degree-r entries, replenishing one only if e=r. Net decrease at least r-1. For r>=6 no such step is possible; for r=4,5 at most one. This proves the claimed high-count lemma.

### C. Private witnesses localize large minimal sets away from a clique

We use the classical residue inequality r<=alpha(G)=omega(H) of Favaron, Mahéo and Saclé, *On the residue of a graph*, JGT 15 (1991), 39–64, [DOI](https://doi.org/10.1002/jgt.3190150107); see also Barrus, *Havel–Hakimi residues of unigraphs*, Theorem 1.2. Choose a clique C of H, c=|C|>=r. For a minimal TDS D of size d>=3, choose for each x in D a private witness w_x: its unique G-neighbor in D is x. These d witnesses are distinct; in H, D minus x is contained in the closed neighborhood of w_x and x is excluded. Thus each witness has H-degree >=d-2, or >=d-1 if outside D.

Always d<=q: an external witness has closed neighborhood size>=d; if all witnesses lie in D, G[D] is a matching, and the union of the closed H-neighborhoods of two vertices from different pairs contains D. In addition for odd d there are at least two external witnesses. Indeed if precisely one is outside, the other d-1 internal witnesses have degree one in G[D], with distinct targets. Those mapping within this internal set come in paired mutual edges; at most one maps to the remaining vertex. Since d-1 is even, none maps to the remaining vertex, contradicting total domination of that vertex. With two external witnesses w_x,w_y, if q=d then the closed H-neighborhood of w_x is exactly (D minus x) union {w_x}. Any z in D minus {x,y} is H-adjacent to both external witnesses, contradicting q=d via edge w_x z. Thus for odd d, q>=d+1.

Let s'=q-c>=0. If D meets C in a>=2 vertices, all a corresponding witnesses lie outside C, each adjacent in H to all other selected clique vertices. For a chosen y in D intersect C and x distinct there, the H-edge y w_x has closed-neighborhood union containing C, all b=|D minus C| outside selected vertices, and the a-1 witnesses for selected clique vertices other than y. Consequently a<=s'+1 and b<=s'. Equality a=s'+1,b=s' would force all those a-1 witnesses to lie in the outside selected set for every y, hence all a witnesses lie in a set of size b=a-1, impossible. Thus d<=2s'. If a=1, an outside selected x has witness w_x either in C or adjacent to the unique selected clique vertex; its closed neighborhood outside C contains the b-1 other outside selected vertices, so b-1<=s' and d<=s'+2. If a=0, any witness in or adjacent to C would imply d-1<=s'. Similarly a selected vertex adjacent to C would have all d-1 other private witnesses (which are outside C if d-1>s') in its closed neighborhood outside C, again forcing d-1<=s'. Thus:

    If d > max(2s', s'+2), D and all its witnesses are
    disjoint from and anticomplete in H to C.               (3)

Here the closed neighborhoods of any clique vertex or of a vertex adjacent to C contain at most s' outside C vertices when united with C, by the incident edge union bound; c>=2 in the applications.

### D. Finish the sharp two-slack theorem

Complete G is immediate. Otherwise r>=2. If r=2, d<=q<=4. If r=3, d<=q<=5 and odd d=5 impossible by q>=d+1. Assume r>=4 and d>=5. Then (3) holds because s'<=2. All clique vertices are high. Each high vertex of D or of its witnesses would contribute at least c>=r distinct missing high edges, one to each vertex of C.

If r=4, the high-count lemma gives at most three high vertices outside C; all d>=5 witnesses are high (degree>=d-2>=3), contradiction. If r=5, for d>=6 all witnesses are high and again too many. For d=5 at least two external witnesses are high (degree>=4), giving M>=10 whereas (1) with k<=3 gives M<=9. Finally if r>=6, k<=2, and (1) gives E(H[L])+M<=5. Any high vertex among D or witnesses would already give M>=6, impossible. All D and witnesses lie in L; counting H-edges from distinct witnesses to D minus their target (and minus the witness itself if internal) gives at least d(d-2) incidences, each edge at most twice. Hence E(H[L])>=d(d-2)/2>=15/2>5, contradiction. This proves the theorem.

## 4. NEW arbitrary-slack large-residue theorem

For any integer s>=2 and nonempty H with q-r=s, if r>(s+1)(s+3), then Gamma_t(G)<=2s. Indeed (2) forces k<=s, and (1) gives E(H[L])+M<=s(s+3)/2<r. If d>2s, (3) applies since s'<=s and s'+2<=2s, so all D/witnesses lie outside and anticomplete to C. As above, none can be high because one high would already give M>=r. The incidence lower bound yields d(d-2)<=2E(H[L])<=s(s+3), impossible for d>=2s+1 because 4s^2-1>s(s+3) for s>=2. If q-r<=s with smaller actual slack, the same statement follows from the actual slack bound (or original theorem).

The proposed unrestricted inequality Gamma_t(G)<=max(2,2(q-r)) remains open here for general s>=3 and intermediate r (r<=s is immediate from d<=q; r>(s+1)(s+3) now proved). It would be sharp: G=K1 join sK2 for s>=2 has q=2s, r=s (delete universal, then matching degree list), and minimal TDSs precisely sizes 2 and 2s. Do not promote the unrestricted conjecture from finite tests.

## 5. Evidence and status

Independent [literal checker](../sims/residue_slack_agent70.py): all 995 connected graph-atlas graphs (64 original qualifiers, 168 first-relaxation qualifiers), 6,000 seeded complement-component graphs (695 and 1,108 qualifiers; 1,445 literal subset comparisons), 20 sharp-family parameter checks and alternate P5 PASS. Direct ordinary and complementary HH, four-family recognition, high-count and degree-budget identities are independently checked. [Reverse-profile checker](../sims/revHH70.py) independently enumerates positive complementary degree profiles for r=3..10 under maximum r+1, reproducing the high-count lemma (brute reverse cross-check for small profiles); no enumeration is required for the theorem. Source text match for definitions and both readings documented, visual notation not confirmed. Scope/priority for the new companions not certified. A mathematical ACCEPT of the exact union theorem; second nonauthor review and original source/priority gates pending. No verified original count change.
