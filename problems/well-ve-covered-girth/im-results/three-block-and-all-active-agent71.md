# Three-group obstruction and maximum-coverage active-set switching at girth seven

Agent 71, 9 December 2026. **Author-level partial results**, not a solution of Büyükçolak–Kuenzel Conjecture 5.6 (arXiv:2612.08962v1). Concurrent Agent 9's [selector theorem](selector-and-hole-pair-agent9.md) already gives a stronger two-cubic-leaf obstruction in the efficient branch; the cubic argument below is an independent local corroboration, not a new priority claim. The new contributions here are the three-group compatibility/counting obstruction and the all-size active-set exclusion with its general switch consequences.

Let G be a finite simple graph of girth at least seven. An independent isolating set D is an independent vertex set for which V(G) minus N[D] is independent. Assume every inclusion-minimal independent isolating set has the same size m. Consequently every independent isolating set has size at least m, and every such set of size m is minimal. The original additionally assumes connectedness, minimum degree at least three, and girth exactly seven.

## 1. Efficient minimum sets and pair blockers

Assume minimum degree at least three and that some minimum independent isolating set D dominates. It is efficient: if a vertex w has two or more D-neighbors U, replacing U by w creates an independent set of size less than m. The removed centers are covered by w, and newly uncovered vertices are among their private neighbors. They have no edges to each other (a triangle within a center, or a 5-cycle through w between centers), so the new set isolates, contradiction.

The stars with centers d in D and leaf blocks C_d=N(d) now partition the graph. Every leaf has exactly one D-neighbor; no two leaves of one star are adjacent. Each pair of stars has at most one cross edge between their leaf blocks (two would give a 4- or 6-cycle). In particular all external neighbors of a leaf occur in distinct other blocks, and the sets of neighboring blocks reached by distinct leaves of a fixed center are disjoint.

Fix d in D, distinct leaves a,b of d, and cross edges a-x, b-y to blocks e,f. Write A_a, A_b for the respective groups of neighboring centers; e in A_a and f in A_b. Label x,y by 0 in their own blocks and label the other leaves arbitrarily. Choose nonzero leaves p in C_e, q in C_f. Call (p,q) valid by the following rule:
- no e-f cross edge: all pairs;
- cross edge with labels (0,r), r nonzero: q != r, with p arbitrary;
- cross edge with labels (l,0), l nonzero: p != l, with q arbitrary;
- cross edge with both labels nonzero (l,r): exactly one of p=l and q=r.

Both endpoints cannot have label 0 (a 5-cycle through d). The rule simultaneously ensures independence of {a,b,p,q}, no cross edge from x to q or y to p, and coverage of the possible e-f edge. For a valid pair, S=(D minus {d,e,f}) union {a,b,p,q} is independent isolating: all retained stars stay covered, the removed centers are covered by the inserted leaves, the three possible interblock edges of removed stars are covered, and the leaf blocks are independent. The four inserted vertices are essential, witnessed respectively by edges ax, by, ep, fq. Indeed deleting each makes both endpoints of its witness edge uncovered, using the conditions above and the uniqueness of cross edges.

A retained center h can be removed from S only if each of its leaves has a neighbor among the inserted four vertices. Call this a blocker. Every nonblocker has a private edge to an uncontacted leaf. Deleting all blockers simultaneously preserves isolation: all their leaves are still covered and the newly uncovered centers are independent. The remaining set is minimal, so its size m+1 minus the number of blockers equals m. **There is exactly one blocker for every valid pair.** It has degree exactly three: it receives at most one cross edge from each of d,e,f, and its three leaves must all be contacted, by one of a,b and by p,q. Its center therefore belongs to (A_a union A_b) minus {e,f}. For fixed e,f, a center h can serve at most one pair, because its e- and f-edges determine p,q uniquely.

Put P=deg(e)-1, Q=deg(f)-1. The four possible counts are PQ, P(Q-1), (P-1)Q, P+Q-2. Each is at least P+Q-2 for P,Q >=2, and each blocker is cubic. Thus

    deg(e)+deg(f)-4 <= #valid pairs <= |A_a|+|A_b|-2.

In fact the last bound can be replaced by the number of cubic centers in those groups other than e,f. In particular deg(e)+deg(f) <= deg(a)+deg(b), and a cubic center must exist. This independently recovers Agent 9's regular-graph obstruction. For a cubic graph specifically, d has three groups of size two. For e in one group and f in another, at least two valid pairs and at most two available blockers imply that both partner centers are used. Fix e and its group partner h. For each of the four f in the other two groups, h must be a blocker. Its d- and e-contact leaves are distinct, and each f-contact must lie at its third leaf. Three distinct f already force three cross-block neighbors of a cubic leaf, impossible. The argument does not require the fourth contact.

## 2. New obstruction: no independent triple across three leaf groups

Choose three distinct leaves a,b,c of a fixed efficient center d and centers e in A_a, f in A_b, g in A_c. Suppose the three blocks e,f,g have no cross edges between each other. Let P,Q,R be their counts of nonzero leaves, each at least two. Every (p,q), (p,r), (q,r) is a valid pair as above, with uniquely determined blockers h_ef(p,q), h_eg(p,r), h_fg(q,r).

For any choice of (p,q,r), remove the four centers d,e,f,g and insert a,b,c,p,q,r. The resulting independent set isolates: the removed centers are covered, the three edges from d are covered, there are no edges between e,f,g, and all retained stars remain covered. All six insertions have essential edges, exactly as in the two-group exchange. The same simultaneous-blocker argument gives exactly two blockers for this larger exchange, of whatever degrees are permitted. Each of the three pair blockers persists as a blocker: it is not any of the four removed centers (its d-group is one of its two pair groups) and its three distinct leaves are covered by its original pair's inserted vertices. Thus at least two of the three pair blockers must coincide. All three cannot coincide, since no center belongs to all three pair-group unions.

There are PQ+PR+QR entries in the three pair-blocker tables. Each center occurs at most once in each table, by uniqueness of the other two cross edges, and can occur in at most two tables, since it is in just one d-group. When it occurs in two, its contacts determine at most one compatible triple (the fixed p,q,r). Each of the PQR triples must therefore consume two distinct entries of the tables, and no entry can be consumed for two triples. This gives

    2 P Q R <= P Q + P R + Q R.

But P,Q,R >=2 gives each of PQ,PR,QR <= PQR/2, a strict contradiction. Hence every transversal of three distinct d-leaf groups has at least one quotient edge among its three chosen blocks.

More generally, without assuming the three quotient edges absent, restrict to triples whose three pairs are valid by the rule in Section 1. Exactly the same six-insertion argument works: independence, coverage of all three possible edges, and the essential-edge witnesses follow pairwise. If T is the number of compatible triples and M_ef,M_eg,M_fg the counts of valid pairs, then

    2 T <= M_ef + M_eg + M_fg.

This bound is necessary for every three-group choice in an efficient minimum set. It complements the pair counts, not a claim that arbitrary quotients satisfying the inequalities are realizable.

## 3. New obstruction in the nondominating branch: no all-active private set of any size

Fix a minimum independent isolating D that maximizes |N[D]| and let Z=V minus N[D]. For d in D let E_d be the vertices outside D with exactly one D-neighbor d (its private leaves), and A_d the subset of E_d adjacent to at least one hole in Z. Each E_d is nonempty, since deleting d with E_d empty creates at most the isolated newly uncovered vertex d. Each E_d is independent by triangle exclusion.

**Singleton swap.** If E_d={t}, replace d by t. This retains independence and all old coverage, so maximality forces t to be inactive, the new holes equal Z, and the new set is again maximum coverage. If t touches q in E_v for v different from d, then the new private set of v is exactly E_v minus {q}. No second member can touch t (4-cycle), and no formerly shared neighbor of v,d can become newly private (a 5-cycle through v-q-t-d). The latter remains true if the shared neighbor had additional D-neighbors. Thus the active/inactive status of all remaining private leaves is unchanged.

**Theorem.** For every maximum-coverage minimum D and every center v, E_v is not equal to A_v.

Proof by strong induction on k=|E_v|, simultaneously over all maximum-coverage configurations. k=1 is the singleton rule. For k>=2 suppose E_v=A_v={p_1,...,p_k}. Pick holes z_j adjacent to p_j. These are distinct, and p_i is not adjacent to z_j for i!=j, by the 4-cycle exclusion around v. Remove v and insert X={p_1,z_2,...,z_k}. Independence follows from privacy, the hole property, and these exclusions. The resulting set isolates: the removed center and every private leaf remain covered; every formerly shared neighbor retains a D-neighbor. The edge vp_1 is essential for p_1, and p_j z_j is essential for each z_j, j>=2 (the private leaves are independent, and none of the other selected holes contacts p_j). A minimal subset must thus delete exactly k-1 other centers H.

Each h in H has all its private leaves contacted by X: h is not adjacent to X or any remaining center, so an uncovered private leaf would leave an uncovered edge. If no such leaf contacts p_1, every private leaf contacts some z_j. There is at most one per chosen hole, by the 4-cycle exclusion around h. Hence E_h=A_h has size between 1 and k-1 in the OLD maximum-coverage D, contrary to induction. Thus each h has a private s_h adjacent to p_1.

The removed centers v and H have pairwise disjoint open neighborhoods. For v,h, use the length-three path v-p_1-s_h-h: a common neighbor gives a 5-cycle. For h,h', use h-s_h-p_1-s_h'-h': a common neighbor gives a 6-cycle. In each path privacy and independence ensure all vertices are distinct, and that a common neighbor cannot be an internal vertex. Consequently every formerly shared neighbor of a removed center retains a center in D minus ({v} union H). All their private leaves and v itself stay covered. At most the k-1 centers H are lost from old coverage, while all k distinct old holes are gained (z_1 via p_1, the others selected). The minimal subset of size m has strictly greater coverage, contradiction. This completes the induction.

This strengthens the size-two exclusion used in Agents 73 and 9's tight-cycle arguments to every size. No degree assumption beyond no isolated vertices is needed for this part.

## 4. General switch with one inactive private leaf

Let v have k>=1 active private leaves p_1,...,p_k and choose an inactive q in E_v. Choose distinct holes z_j adjacent to p_j. Remove v and insert X={q,z_1,...,z_k}. The set is independent. Any newly uncovered vertices are inactive private leaves of v, which are independent and have no edges to old holes; all active leaves and v stay covered. Thus it isolates. The edges vq and p_j z_j witness that all insertions are essential. A minimal subset removes exactly k other centers H. Each h has every private leaf contacted by X. By Section 3, at least one private leaf s_h is inactive, hence it must contact q. At most one private leaf can contact q (4-cycle), so s_h is the unique inactive private leaf of h. The remaining private leaves are active and contact chosen holes. The paths v-q-s_h-h and h-s_h-q-s_h'-h' give pairwise disjoint open neighborhoods of the removed centers, just as above.

Now assume q is the **only** inactive private leaf of v. Then the minimal subset D' has maximum coverage: all removed private leaves stay covered, as do all shared neighbors by disjointness. Exactly k previously covered centers H become holes (they have no adjacency to X); exactly k old holes z_j become covered (q is inactive and holes are independent). Thus Z'=(Z minus {z_1,...,z_k}) union H.

In D', the private leaves of q are precisely v and the s_h, h in H. The vertex v is inactive and every s_h is active to h. To see the precise private sets of z_j, a private leaf in any removed block can contact at most one chosen hole: if from E_v this is the 4-cycle exclusion; if from E_h, two contacts would yield the 6-cycle t-z_j-p_j-v-p_l-z_l-t. A formerly shared leaf has a retained center neighbor. The holes are independent, and removed centers have no chosen-hole adjacency. Thus E'_{z_j} consists precisely of p_j and the private leaves of H contacted by z_j. None can also contact q, since that would be a second q-contact in E_h or a triangle in E_v. All the latter leaves are active to their old centers h now in Z'. Section 3 applied to D' forces p_j inactive. It follows that **each original p_j had exactly one old hole neighbor**, z_j. (It cannot touch another chosen hole and any unchosen hole would remain in Z'.)

Moreover every chosen z_j must contact at least one private leaf of H. Otherwise E'_{z_j}={p_j}, an inactive singleton, and its singleton swap in D' preserves maximum coverage and removes precisely v from E'_q, by the edge p_j v. This produces the all-active private set consisting of the k vertices s_h, prohibited by Section 3. This proves the switch lemma.

As a further consequence, if any active private set exists, among such centers over all maximum-coverage D choose one with the fewest inactive private leaves. That number is at least one by Section 3. In the general switch, a deleted h with E_h={s_h} allows its old singleton swap h to s_h, which removes exactly q from E_v, preserves A_v and maximality, and decreases the number of inactive leaves. This is impossible by minimality (and Section 3). Every h in H therefore has an active leaf and exactly one inactive private leaf, proving the minimum number of inactive private leaves is one. If among centers having exactly one inactive leaf we minimize their positive active count k, every h in the switch has at least k active leaves, at most k by the distinct hole contacts. Thus all H have exactly k active leaves, each chosen hole contacts one at each h, and all h have one inactive leaf. This recovers the tight-pair mechanism when k=1, while giving a useful higher-active-count structure.

## 5. Formalization and open obligations

The local cubic contradiction, the minimum-two-valid-pairs lemma and the arithmetic inequality in Section 2 are checked in [GirthSevenCore71.lean](../sims/GirthSevenCore71.lean) using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35c). The axiom reports contain only propext, Quot.sound, and (for the finite case lemma) Classical.choice. The Lean model states its contact hypotheses explicitly; the original graph-to-model and exchange/cardinality proofs are the analytic arguments above, not hidden axioms and not a complete Lean formalization of Q5.6. Independent review is pending.

The efficient irregular case still requires ruling out all local configurations satisfying the pair and triple constraints. The nondominating case still requires using the switch/rotatable cycles to contradict minimum degree three. No original solution, promotion or count increase is claimed. The source question has been checked against the indexed original arXiv v1; full direct PDF retrieval was unavailable.
