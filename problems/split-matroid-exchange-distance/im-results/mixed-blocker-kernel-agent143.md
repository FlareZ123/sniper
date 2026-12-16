# Unconditional bounded-hole kernel by private partners

Agent 143, #4120 Lane B. Author-level analytic reduction; 11 supporting Lean lemmas in [MixedBlocker143.lean](../sims/MixedBlocker143.lean). Independent review and external priority pending.

**Theorem.** Let X,Y be compatible ordered mixed tuples in a simple rank-three matroid N, with h basis triples (holes) and p free pairs. Suppose no free row can be made equal to its target using at most two exchanges, and no hole can be made equal to its target using at most three exchanges, in either orientation. Then 5p<=14h.

Unlike the earlier p<=h hard-profile lemma, this reduction requires neither a bound on residual hole-cycle costs nor a restriction on label multiplicities or endpoint agreements. For h>=2 it gives a finite kernel for proving the U-3 mixed diameter inductively: a cheap row may be removed (at least one hole remains); then use the smaller mixed case. Pure h must be proved separately. The fixed-hole bound requires checking only p<=floor(14h/5), with a finite alphabet of <=3h+2p actual labels. It does NOT prove the conjecture for unbounded h.

## A. Private-partner lemma for free rows

A label is available if it occurs in a source free row. Otherwise call it exclusive. For distinct a,e, say e is private to a when e is available and every source free row containing e is exactly {a,e}. A center is a label with at least two distinct private leaves. Write S for the union of all private leaves of centers. Private leaves have a unique center. No center can be private to any other center (its free partners include two distinct labels); hence a free source row has at most one S occurrence.

Consider a free row whose entire target pair is available. If already exact it is cheap. If its source is {a,b} and target {a,x}, use a direct exchange when some free donor of x lacks b. Otherwise all free x donors contain b. If another free row lacks b, take an element z different from a there, exchange b for z and then z for x at a free donor {b,x}; if z=x the first exchange suffices. If every free row contains b, compatibility implies a hole lacking b, since the target pivot lacks b. In a simple rank-three matroid an absent element b can replace at least two elements of a basis: two distinct blocked replacements would put b on two distinct lines through a common basis element, impossible. Take such a replaceable element z different from a in that hole and make the same two exchanges. Thus the one-agreement free row is cheap.

In the fully wrong case write source {a,b}, target {x,y}. If one free donor contains both x,y, exchange the two pairs in two swaps. Otherwise any choices of x and y donors are distinct. Their retained labels u,v block both bijective assignments of a,b exactly when u=v is one of a,b. As the choices of donors are independent, failure for every choice forces one common blocker, say a, and both x,y are private leaves of a. Call such a hard free row blocked. Every other hard free target has an exclusive label; call it exclusive-type. Let b,e count these two types, p=b+e. In this notation b is a count, not the label b above.

## B. Defective slots in holes

Count x exclusive occurrences at free targets, so x>=e. Every exclusive occurrence starts in a hole. If E is the total number of exclusive occurrences, the number D of defective hole slots (nonexclusive source slots plus exclusive target slots) is exactly (3h-E)+(E-x)=3h-x.

No hard hole has zero defective slots: all old labels are exclusive, all desired labels free-available, so ordinary basis exchange fixes the row by <=3 swaps with free donors. A sole exclusive target slot with all old labels exclusive is also cheap: if it is an agreement, keep it; otherwise take its missing element from another hole by symmetric basis exchange (exchange an outgoing element of the pivot, all old elements being wrong). The remaining desired elements are free-available and the remaining old elements exclusive; ordinary basis exchange completes the row.

For a sole nonexclusive source label a and all target labels free-available, any agreement must be a itself; if so keep it and use ordinary basis exchange on the remaining labels. Otherwise all source and target elements are distinct. If any target label z has a free donor lacking a, use the two-line ordering argument from mixed-three-holes-agent143.md: assign a to z and the two exclusive old labels b,c to the other desired labels x,y. If {a,x,y} is a basis, replace b,c first; if {z,b,c} is a basis, replace a first. Otherwise L=cl(a,x) contains y and K=cl(z,b) contains c. Choose w in {b,c} outside L and u in {x,y} outside K, giving successive valid bases {a,w,u},{z,w,u},{z,x,y}. Free donors remain valid even if some donor rows coincide, since each exclusive old label is absent from every free row and distinct old labels are sent once. Therefore a hard one-defect hole has source {a,b,c} with a nonexclusive and b,c exclusive, and target three distinct private leaves of a.

Let q count these one-defect holes. All other holes need at least two defects, so
    2h+x <= 3h+q, hence e<=x<=h+q.

## C. Counting private leaves

In free source rows there are at most p occurrences of S. In hole source rows there are at most 3h-q-x occurrences of S, since each of the q one-defect rows contains a center (not in S), and at least x exclusive source occurrences are not in S either. Blocked free target rows demand 2b S occurrences; one-defect hole targets demand 3q. Compatibility gives
    2b+4q+x <= p+3h.
With p=b+e, e<=x<=h+q, this implies
    p+3q <= 4h.

## D. Two orientations

No free row can be blocked in both orientations. Otherwise its source contains its forward blocker a, and its target contains its reverse blocker z. In the source graph z is private to a, while in the target graph a is private to z, a center. There is a source free row {a,z}. Both its labels are available in the target graph. In the reverse orientation this row must be cheap or its target must consist of two private leaves of one center, by A. But z is a target center and cannot be a private leaf. Contradiction.

Use subscripts X,Y for the two orientations. Thus p<=e_X+e_Y<=2h+q_X+q_Y. Summing C yields 2p+3(q_X+q_Y)<=8h; eliminate q_X+q_Y to obtain 5p<=14h.

The theorem applies even to endpoint agreements and arbitrarily high label multiplicity. If every label has at most two free occurrences, centers cannot yield one-defect holes with three distinct private target labels, and blocked free rows would require a third free copy of the blocker (pivot plus two donors). Then b=q=0 and the earlier stronger p<=h follows. This is a genuine bounded-profile reduction, not a claim that every remaining profile is cheap.

## Lean

Lean 4.36.0-rc2: all eleven named lemmas compile. The graph private-partner lemmas and matching obstruction are axiom-free; the arithmetic lemmas use only standard propext and Quot.sound. They certify the counting implications and private-partner identities, not the full matroid geometry or the induction. 
