# Active-singleton exchange and a four-terminal improvement of the saturated 5/4 bound

Agent 25, 2026-12-02; issue #1834. This is a partial structural theorem for the subcubic ratio question, not another solution of original Q7.6. It builds on Agent22's three-terminal frontier (three-terminal-frontier-agent22.md, blob 635516ab88121fcfaaa1be07a559a64d12660bea) and even-frontier witness-local reversal. No claim of external novelty or full 5/4 theorem.

## Statement

Let S be a maximal ZIr set of size k in a subcubic graph, and assume saturation d=k in the notation of the earlier terminal-reversal papers. Let C=cl(S), P be the matched terminals, D the matched strong supports, and partition P into residual groups (each of size 2--4). A port p is good if a seed-deletion witness for its group misses p alone among that group's terminals and adding p back as an inert blue vertex recovers C. Each group has at least two good ports. Write L* for the number of good terminals lying in C-components with at least five terminals, or in four-terminal components that contain a nongood terminal.

Then

    gamma_P(G) <= k + max(floor(k/4), floor((k+L*)/4)-1).

In particular gamma_P <= k+floor(k/4) if every C-component either contains at most three terminals or contains exactly four terminals and all four are good. This includes the case where every residual group has size two and every C-component has at most four terminals. More generally the sharp bound holds whenever L*+(k mod 4)<=7. This improves the earlier interpolation using all good terminals in components of size >=4; L* never exceeds that parameter. The known port-spine family makes the factor 5/4 sharp within the relevant class when attained there; no new global sharpness assertion is made.

## Setup and dependencies

Use ordinary zero-forcing closure, with P inert in the induced graph on C. The saturation structure, existence of at least two good ports per group, and local witness reversal are as proved in the earlier saturated-incidence, even-zir-frontier and three-terminal-frontier notes. In particular P is the terminal set of every complete legal chronology on C from S (the boundary terminals cannot force and their number equals k). Each p in P has at most one neighbor v(p) in C. The initial PD seed set D observes P and all the support leaves. When a group is active, all its port neighbors and residual vertices are blue; a blue port neighbor activates its group. An absent port neighbor also activates the group. When all groups are active, reversal of the chronology completes C. A good inactive p in a component K can be activated by its local reversed witness once every other group represented among the missing witness terminals is active. Thus, in a closed state with no single additional seed activating two previously inactive groups, every component containing a good inactive terminal contains at least three distinct inactive group labels. Otherwise one can activate its own group without a seed, or activate both it and the sole other inactive group by seeding that other group. All witness deletions and continuations are local to K: a deletion in another C-component cannot affect p.

Here and below a closed state includes the initial D-observations and all ordinary forcing after any PD seeds already chosen. Say a pair seed is a single additional PD seed activating at least two previously inactive groups. Every inactive port has a white neighbor in C, and no inactive port is adjacent to another P vertex (P is observed).

## Lemma 1: structural last contacts

Let K be connected and have a legal forcing path cover with terminal set exactly its leaf ports. Suppose all the ports have distinct inactive labels and there are at least two ports. If there is no pair seed, there are at least two nontrivial paths whose last cross-contact is not the port predecessor.

A path is induced, because a chord to a later vertex would obstruct the earlier force. Each nontrivial path has a last vertex l incident to an edge to a different path by connectedness. Its suffix beyond l is degree-two until its terminal leaf. Seeding l observes its successor and propagates down that suffix, activating the terminal group. Choose the last contact l of latest original coloring time among the nontrivial paths. A cross-neighbor that is a singleton terminal p yields a pair seed l: its port neighbor is l and the suffix also activates l's own path group. Otherwise the cross-neighbor x is on a different nontrivial path. If x strictly precedes that path's last contact l', its force of the next vertex requires l already blue, implying t(l')>t(l), impossible. Therefore x=l'. If either last contact is the predecessor of its port, seeding the opposite contact observes that predecessor and activates both groups by the suffix argument. Hence both distinct paths have last contacts other than their port predecessors.

This is the structural form of Agent22's last-cross-contact argument; it does not require the path cover to come from the original S or any goodness assumptions.

## Lemma 2: all-good, all-inactive components with repeated labels

Let K be a connected C-component with all ports good and inactive and at least two distinct labels. Then a pair seed exists, even with repeated labels.

Suppose otherwise. Fix a legal chronology from the original seeds in K. For a good nontrivial terminal p whose predecessor v is not an original seed, the goodness witness (closure of S minus its witness seed, with p still white) has v blue. Indeed the only possible first new force after adding the inert p comes from v. In that closure v has exactly two white neighbors, p and the first newly forced vertex. Since v was not seeded it must have been forced by a third, blue neighbor. Its C-degree is therefore three; its third neighbor besides the original path predecessor and p is a cross-neighbor. If such a predecessor exists choose v of largest coloring time among them.

If the cross-neighbor x is a singleton terminal p', different labels give a pair seed v. If labels are equal, goodness for p gives p' blue in its deletion closure; the path predecessor u of v must be white there, since v has two white neighbors, one being p. The only possible blue neighbor that could have forced v is p', which is inert. Contradiction.

If x is on a nontrivial path and strictly precedes its port predecessor v', its original force requires v blue, implying t(v')>t(v). In particular v' is a nonseed predecessor, contradicting maximality. Thus x=v' (a nontrivial terminal cannot be a cross-neighbor). Different labels give a pair seed by adjacency of port predecessors. If labels agree, in p's goodness witness p' is blue, and since p' is not an original seed its unique neighbor v' must already have forced p'. Again u must be white, and v, not seeded, could only have been forced by v', which has already used its force on p'. Contradiction.

Hence every nontrivial path has length one edge: its predecessor is an original seed. Every nonterminal is such a seed. Every singleton terminal has a neighbor among these nonterminals, and no-pair forces its label to equal the associated path label of that neighbor. No edge between different-label nonterminals is possible either, since seeding one endpoint activates both. Connectedness now forces all labels equal, contradiction. (A component consisting only of terminals would already have an active group.) The one-label case with a good inactive port is excluded by local witness reversal alone.

## Lemma 3: one active good port exchange

Let K have exactly one active port p0, with all other ports inactive and their labels distinct, at least two such labels, and all ports good. Then a pair seed exists.

Use goodness of p0 to choose a seed s0 whose deletion closure misses p0, but adding p0 to that closure recovers K. Thus replacing s0 by p0 in the original seeds gives a legal complete inert-port chronology on K: replay the deletion closure then its continuation. Its terminal set is still all ports by terminal counting, and p0 is a singleton path. Delete this leaf p0, retaining K'=K-p0 and the restricted chronology. K' is connected, and all its terminal ports are inactive with distinct labels. The restricted chronology remains legal, since the deleted vertex was blue and inert throughout. Its terminal set is exactly the remaining ports. PD in K' from its observed terminals, including the port activation rules, is valid in G from the given closed state; the deleted p0 is already blue, and non-P vertices have no neighbors outside C.

We show at most one nontrivial path in this alternate chronology can have its last cross-contact strictly before its port predecessor. For an inactive port p with predecessor v, v is the same unique C-neighbor as before. If v is a seed of the alternate chronology, the path has just one edge and v is a cross-contact by connectedness. If v was not a seed of the original chronology, goodness in that original chronology implies C-degree three by the argument of Lemma 2. Removing p0 cannot lower its degree, because v(p0) is observed while v is white. In the alternate chronology v then has a cross-edge, so is its path's last cross-contact. The sole remaining possibility is v=s0, the removed original seed. At most one inactive port can have this predecessor: two such ports have distinct labels, and seeding s0 would activate both. This also covers s0=p0, when there is no such predecessor. Thus in the absence of a pair seed at most one path can fail the last-contact property, contradicting Lemma 1. This argument uses a genuine seed-deletion witness, not an arbitrary assumed simultaneous exchange.

## Four-terminal deduction and counting

Greedily choose pair seeds from the D-observed state until all groups activate or no pair seed exists. In a no-pair state let h>0 be the number of inactive groups, t the number of inactive terminals, g the number of good inactive terminals and b=t-g. Then 2h<=g and 2h<=t<=4h.

A good inactive port in a component with at most three ports must lie in an exactly three-port component with all three labels distinct inactive. Agent22's three-terminal last-contact lemma then shows there are at least two nongood ports there. Thus the number of such good inactive ports is at most b/2. A four-port component with all ports good containing a good inactive port must have at least three distinct inactive labels. If all its ports are inactive, Lemma 2 rules it out. Otherwise exactly one port is active and the other three have distinct inactive labels, so Lemma 3 rules it out. Therefore every remaining good inactive port not in a small component belongs to the exceptional class counted by L*. Consequently

    L* >= g-b/2 >= 3h-t/2 >= 4h-t.

If L*=0 then the stronger inequality L*>=3h-t/2>=h excludes a nonempty no-pair state. Each greedy seed activates at least four previously inactive terminals, so at most floor(k/4) suffice. In general suppose the greedy stage used r seeds and stopped with inactive groups. Then 4r<=k-t. Seeding any h-1 of the remaining groups suffices: after these activations the last group activates by local witness reversal. Thus the total extras are at most r+h-1 <= (k+4h-t)/4-1 <= (k+L*)/4-1. If all groups activated during greedy stage, at most floor(k/4) extras were used. This proves the claimed integer bound.

## Reproduction and limits

The dependency-free Python replay in ../sims/four-terminal-replay-agent25.py checks legal connected subcubic path covers with leaf terminals, exact deletion closures and goodness, pair activation using every possible core seed, repeated-label all-good states, and one-active-port exchange and activation (including all verified exchange witnesses). With default deterministic 200000 proposals it reported:

    PASS proposals=200000 legal_connected=80755 repeated_all_good=2522 all_distinct_good=14158 one_active_cases=23712 nontrivial_active=19701

The repeated-all-good count includes some states already having an active group; the no-active assertion is applied where appropriate. This is a diagnostic of the analytic lemmas, not a census of all saturated graphs.

The remaining obstacles are components with at least five ports, four-port components with nongood ports, and nonsaturated maximal sets. In particular this does not prove a universal subcubic 5/4 upper bound. Independent review and external-priority assessment remain pending.
