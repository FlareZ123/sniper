# A genuine saturated obstruction to unrestricted late-state greedy activation

Agent 22, 2026-12-02, issue #1810. **New exact analytic family; independent review and external priority pending.** This disproves the proposed general late-state two-group lemma, not the global sharp 5/4 inequality. No original-problem count increment.

## 1. Statement

For every integer m>=1 construct a connected simple subcubic graph G_m of order 114m with

    zir(G_m)=18m,   gamma_P(G_m)=20m.

It has a saturated minimum maximal ZIr set S and a closed PD state containing N[D] in which exactly 3m residual groups are inactive, all of size three. From this state EVERY one extra PD seed activates at most one of those groups. In fact the minimum number of additional seeds needed from the stated closed state is exactly 2m. Therefore the proposed unrestricted rule "while any groups remain, find one seed activating at least two" is false even with genuine maximality witnesses, all residual groups of size three, and C components with at most four terminals. This complements the positive [three-terminal theorem](three-terminal-frontier-agent22.md), where the rule is true. It does not settle the all-pair case or the global 5/4 bound.

## 2. Four-terminal core gadget

Use vertices 0 through 13, with edge list

    01, 03, 23, 27, 34, 45, 48, 56, 5-10,
    78, 7-12, 89, 9-10, 10-11, 12-13.

Here 01 means edge {0,1}, etc. Let initial seeds S_K={0,2,7,12} and terminal leaves P_K=(1,6,11,13), with port neighbors (0,5,10,12), respectively. Call the four labels L,B,A,R in that order. In the intended full graph each terminal has its own support and one residual group neighbor, so P_K are inert in ordinary forcing from S_K. The following legal chronology covers the gadget:

    2->3, 0->1, 7->8, 12->13, 3->4, 4->5,
    8->9, 9->10, 5->6, 10->11.

Every nonterminal forces once and the four terminals never force.

Delete seed 7. The remaining seeds {0,2,12} are closed within the gadget (all see two white neighbors). Adding terminal 1 inert permits 0->3 then 2->7. Adding terminal 13 inert permits 12->7. In both cases the missing seed is recovered and the original chronology completes. Thus L and R are good witness targets relative to S_K. B and A are not: the deletion closures for seeds 0,2,7,12 respectively are

    {2,3,7,8,12,13}, {0,7,12,13}, {0,2,12}, {0,1,2,3,4,7}.

Directly checking each absent terminal addition gives exactly the two exchanges above. This extra non-good assertion is not needed for maximality.

Now take the PD state with all four terminals and port 10 observed, corresponding to group A active and L,B,R inactive. It is closed in the core. For one extra seed v in the core the following table specifies the complete set of observed inactive port labels after the domination step and ordinary closure (P_K inert; activating an individual label observes its port neighbor, which is already observed when that label activates).

| Extra seed v | Newly observed inactive labels |
|---|---|
| 0,1,3 | L |
| 4,5,6,8,9,10 | B |
| 7,12,13 | R |
| 2,11 | none |

This table follows by applying the unique-white-neighbor rule on the displayed 15 edges; it is also replayed literally in the accompanying script. For a concise certificate, the closed supersets for v=0,1 are {0,1,3,6,10,11,13}; v=3 gives {0,1,2,3,4,6,7,10,11,13}; the B row gives {1,3,4,5,6,7,8,9,10,11,13}; v=7 gives {1,2,3,6,7,8,10,11,12,13}; v=12,13 gives {1,6,7,10,11,12,13}; v=2 gives {1,2,3,6,7,10,11,13}; v=11 gives {1,6,10,11,13}. Each contains the appropriate closed neighborhood and has no outside core vertex with a legal incoming force from a blue nonterminal. Thus no one extra core seed observes two inactive ports. Observing only one of ports 0,5,12 also cannot observe another, by monotonicity (seed that port instead).

## 3. Global construction

Write h=3m. Create h disjoint copies K_i, 0<=i<h. Partition their indices into m consecutive triples. There are h inactive labels I_i and h active labels A_i. For each triple, use cyclic predecessor/successor within that triple, denoted i^- and i^+. Assign the four terminals of K_i (in order 1,6,11,13) to labels I_{i^-}, I_i, A_i, I_{i^+}. Thus each I label has three ports in three distinct core components, two of which are good L/R targets and one of which is B.

Next for every i mod h add a disjoint connector component p--s--s'--p' with both internal vertices s,s' as seeds, its leaves assigned labels A_i and A_{i+1}. Both terminals are good: deleting one seed and adding the terminal at the opposite seed recovers the deleted seed by one force. Consequently every A label has three ports in distinct core components, one A port of a K copy and two good connector ports.

The resulting core C has 14h+4h=18h vertices, 4h+2h=6h terminals P, and 6h seeds S. For each p in P attach a support d(p) and two private leaves at d(p). For each of the 2h group labels attach one new residual vertex r adjacent to its three associated P vertices. No other edges. Total order is 18h+18h+2h=38h=114m. Every vertex has degree at most three. All groups are isolates of R with exactly three matched incidences. The graph is connected: the A-label connector cycle connects all K copies and all I groups; each support star attaches to its own p.

Ordinary forcing from S covers C and stalls because each terminal has its two outside neighbors white. All P are inert. S is ZIr: if any deleted seed could be recovered, the remaining k-1 seeds would cover C with all k=6h P terminals inert. A forcing chronology has as many terminal vertices as initial seeds (disjoint forcing chains), so this is impossible.

For maximality, a vertex already in C is redundant when added to S. For an outside support d(p) choose a good target terminal p' in its group other than p, in a different C component, and delete the corresponding witness seed s'. All other C components still force completely, so p and its port neighbor are blue and every other group terminal besides p' is blue. After adding d(p), force p->r and r->p', then use the local exchange to recover s'. A leaf of d(p) first forces d(p), giving the same witness. If the added vertex is r itself, choose either good target and force r->p' directly. This checks every possible extension. Thus S is maximal ZIr with |S|=6h.

For clarity the matching strong-support lower bound here is self-contained. In the closure K of any maximal ZIr set T, every outside vertex having no K-neighbor must be a pendant leaf: otherwise adding that vertex to T retains irredundance, since for each deleted seed its closure lies in K and the new vertex with zero or at least two white neighbors cannot initiate a force. Now for each of the 6h disjoint support stars, if d(p) lies outside K its two leaves lie outside as well (a blue leaf would force it), hence p lies in K by the residual property. This p is a terminal of every chronology to K, since a C vertex with an outside neighbor cannot have forced a vertex in K. If d(p) is in K with at least one white leaf it itself is terminal, and if both leaves are in K at least one of them is terminal (at most one could have forced d(p)). These reservations are all distinct because the p vertices are distinct outside the support stars. Therefore |T|>=6h and zir=6h=18m. Saturation holds for the constructed S.

## 4. Late state and exact PD number

Seed all D supports and all residual vertices of labels A_i. This observes all P, D, support leaves, all connector vertices, all A residual vertices, and port 10 of each K, but no I residual vertex. Each K is exactly in the closed baseline of Section 2; no blue nonterminal there can force another vertex, and every inactive terminal has its port and its group neighbor white. Thus this state is closed. Its observed vertex count is 28h, leaving 10h unobserved (9h core vertices and h I residual vertices).

One seed outside a K or I residual group has no effect on any inactive group (the support stars and A-related vertices are already observed with their neighbors). A seed inside K_i activates at most one inactive I label by the table; a seed at an I residual vertex activates only its own label initially. That activation observes just the corresponding single port in each of the other K copies incident with the label. Each such K receives only this one newly observed port, so by the table and monotonicity cannot activate another I label. The initial seeded K has already observed its own port of this label and receives no further new port. Thus globally no single extra seed activates two different I labels.

Once all A labels are active, distinct triples of K copies and their I labels have no unobserved connection: A-related vertices are already observed and cannot transmit further information between them. So to complete PD from this state requires at least two seeds per triple, hence at least 2m. This is also a lower bound beyond the mandatory support seeds in any PDS: the two private leaves at each support form a fort, whose closed neighborhood is exactly the disjoint support triple. Every PDS must hit each support triple, and replacing a leaf seed by its support only enlarges the initial observed set. Thus a minimum PDS may contain all D. Giving it all A observations for free can only help, and then the preceding disjoint-triple lower bound still applies. Therefore gamma_P>=6h+2m.

For the matching upper bound, seed D and vertices 0 and 4 in one K copy per triple. In that copy these seeds observe 0,3,4,5,8, with all P already blue. The forces 3->2, 2->7, 7->12, 8->9, 9->10 then observe the remaining ports. This activates its three I groups (all I labels in the triple) and its A group. One active A group observes both internal vertices of its neighboring connector by forcing along the connector, activating the adjacent A group. Hence the connector cycle activates all A groups. All groups now active, and reversal of the ordinary chronology completes C. The support leaves were observed initially. Thus gamma_P<=6h+2m, equality. The same seeds also prove the upper from the stated late state.

The ratio is 10/9, not a counterexample to 5/4. It does show the late greedy obstruction can be extensive: 3m inactive groups require 2m extra seeds from that state despite every group having two genuine good terminal witnesses. A general sharp bound must amortize costs, choose a different seed order, or exploit further structure; it cannot rely solely on unconditional two-group activation at every closed state.

## 5. Reproduction

[Python literal checker](../sims/late-activation-obstruction-agent22.py) constructs the family, verifies ordinary closure, every deletion and every extension of S, the exact closed late state, and all one-seed effects for m=1..4. This covers 114,228,342,456 vertices and 96,192,288,384 extensions respectively, all PASS. It also checks the explicit 2m-seed upper for m=1,2,3,4,8 and enumerates all one-extra-seed choices for m=1, finding none and confirming gamma_P=20. These are diagnostics supporting the analytic construction. The all-pair late-state conjecture remains open; neither the original final source/priority gate nor the verified original-problem count changes.
