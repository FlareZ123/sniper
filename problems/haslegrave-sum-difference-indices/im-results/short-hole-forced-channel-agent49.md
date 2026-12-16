# A three-sum graph excluding every short-relation-free five-colour palette

Agent49, 2026-12-03, #1956. New analytic + small exact finite certificate. This completes the short-relation-free branch of the [isolated long-hole obstruction](isolated-hole-transposition-agent49.md), including the mixed (2,3) profile. It does NOT prove epsilon>=6 without the palette hypothesis.

**Theorem.** There is an explicit connected bipartite graph on 14,720 vertices and 21,965 edges, with sum index exactly 3, such that every exact exclusive palette of at most five points has a nonzero affine integer relation of positive mass at most 5. The graph is a strip with M=8, all rungs, 85 deleted long edges and 21 deleted short edges. There is no bound on palette magnitudes and no assumption of refinement of the original palette.

The [standalone exact replay](../sims/verify_short_hole_agent49.js) specifies the graph and certifies the only finite-state premise below. It runs in ordinary Node.js; the state enumeration was also independently executed in the connector JavaScript runtime. No solver or timeout premise is used.

## 1. Reduce the mixed profile to a unique long colour and repeated short colours

Assume a palette P of <=5 points with no nonzero zero-sum coefficient relation of positive mass <=5 (5-relation-free). First use the long-only prefix of the previous isolated-hole theorem with M=8. In its notation K=57, full runs of at least K long chords force one common formal relation w=A-N of mass 8. Its positive support has size 2 and its negative support has size 3. At least one negative coefficient is 1. The two positive colours give binary short histograms of length 8; the rungs give a binary histogram of length 7 after merging the two singleton colours if N has two singletons. Write a and b for the minority counts of the respective binary histograms; 1<=a<=4, 1<=b<=3. At a long hole, the cyclic residue-slot state in each binary channel either stays fixed or swaps the queried adjacent unequal letters, with at least one actual swap required. Query pairs can be prescribed independently by CRT, with the full runs arbitrarily long. This is a necessary condition, not an assumed sufficiency.

Append six finite lists of pair queries to the long-only prefix. Encode a pair (j,k) of residue-slot indices by q=7j+k; choose the next missing long index i>=previous+K+1 satisfying i-1=j mod 8 and i=k mod 7. The following lists exclude every case with a=1 or b=1:

| a | b | q sequence | Exact reachable state counts, including the initial count |
|---:|---:|---|---|
|1|1|0,16,32|56,26,8,0|
|1|2|0,16,32,47,32|168,102,56,24,8,0|
|1|3|0,16,6,28,15,16|280,190,128,84,36,18,0|
|2|1|0,16,32,47,28|196,116,60,24,4,0|
|3|1|0,16,32,42,12,2,11,14|392,262,168,104,64,44,24,12,0|
|4|1|0,16,23,18,7,0|490,340,232,156,72,36,0|

The state set is all pairs of binary words of lengths 8,7 and the given weights. Complementing either word commutes with every transition, so the minority-count normalization is exact. Each transition checks whether the selected two adjacent bits differ (indices cyclic), then includes the first swap alone, second swap alone, and both swaps exactly when they are legal. The reachable set is the union of all such successors, with no pruning beyond deduplication. Empty terminal sets therefore prove impossibility, including nondeterministic choices. A list is fatal from ANY starting state of the indicated weights; concatenating all six does not impose any prior state assumption.

Consequently any remaining palette has A multiplicities both >=2. If N has two singleton colours, its merged rare rung count is 1, contrary to b>=2. Thus N has exactly one singleton c, and both other negative coefficients are >=2. Every full run has long colour c, and rung colours form the fixed two-point set B=supp(N) minus c. The two short colours are A's support, disjoint from B and c. All five palette points are accounted for. The weights a=2,3,4 and b=2,3 need no further state census.

## 2. An isolated short hole forces a particular rung-channel swap

Now extend the strip with every long chord present and with isolated deleted short edges. Separate successive short holes (and the first short hole from the preceding long hole) by at least K+M+1. Retain all rungs. Each short hole S_i is surrounded on both sides by full long runs of length >=K whose backbone windows are intact. The long-cycle relations w_left,w_right in these runs again have disjoint sign supports, each by the full-run argument of the preceding manuscript.

For clarity use the exact six-cycle from that argument,
```
H_k: S_k - R_(k+1) + L_(k+1) - S_(k+M) + R_(k+M) - L_k = 0.
```
Here each symbol denotes the unit of its colour. Every H_k near the short hole is intact except H_(i-M) and H_i, so opposite colours agree in all the others. In particular:
* the long colour is constant on each of the intervals k<=i-M, i-M+1<=k<=i, and k>=i+1, in the local region between adjacent holes;
* all short residue-slot colours on the left and right agree except possibly the single residue i mod M, because the only two broken short equalities meet the deleted S_i;
* all rung residue-slot colours agree except possibly i and i+1 mod (M-1), since the only broken rung equalities are R_(i-M+1)=R_i and R_(i+1)=R_(i+M). The left periodic values are R_(i-M+1),R_(i+1), and the right values are R_i,R_(i+M), respectively.

These comparisons are between the actual left and right full-run period arrays, obtained by following the intact equalities; their validity does not require the two sides already to have the same palette partition. At most one short histogram slot and two rung slots differ, together with the long unit. Thus w_right-w_left evaluates to zero and has positive mass <=4. The 5-relation-free hypothesis implies exact formal equality. Inductively the same w from Section 1 persists through all short holes. In particular the left and right long colours are the unique singleton c; the short and rung supports remain A and B. The possibly changed short residue is actually unchanged because its whole histogram is fixed and only one slot could differ. The two rung slots therefore either stay fixed or exchange their colours.

We still must exclude a distinct middle long colour c' on k=i-M+1,...,i. For k=i-M+1,...,i-1 the shorts S_k follow the left period and cover M-1 distinct short residues (all except i mod M). Since each of the two short colours occurs at least twice per full period, both occur among these M-1 edges. Each is incident at V_k to a middle long edge, so c' is neither short colour. In the same index interval the rungs R_k follow their left periodic values and cover all M-1 distinct rung residues: the cut at R_(i-M+1) is AFTER that left endpoint, and the other cut is at R_(i+1). Both rung colours occur, and their edges share V_k with the middle longs. Hence c' is neither rung colour either. Since all five palette points are accounted for, c'=c.

The 5-edge path H_i without S_i computes its virtual cross difference as
```
p(S_(i+M)) + p(R_(i+1)) - p(R_(i+M))
           + p(L_i) - p(L_(i+1)).
```
The last two terms cancel by c'=c. If the queried rung residue i+1 were unchanged, the rung terms would cancel as well, making the deleted edge have the palette value p(S_(i+M)). Exact cross membership forbids this. Thus the two potentially changed rung slots really must exchange DISTINCT colours. There is no alternative short-channel or long-channel move.

Between the short holes, full-run periodicity keeps the slot state fixed. Consequently prescribing the short-hole indices i modulo M-1 gives a deterministic sequence of forced adjacent swaps in the rung-channel residue array. Choose the reversal list 0,1,...,5 ; 0,1,...,4 ; ... ; 0, taking i=j mod 7 for each listed j. As proved in the preceding manuscript, this compares every pair of original seven tokens once, forcing seven distinct initial letters. Only two exist. This is a contradiction.

## 3. Explicit graph and validation

Set M=8 and K=57. Start with last=-1, and for each scheduled long hole choose the least i>=last+K+1 satisfying its congruence(s), then set last=i. First schedule the three lists of the previous theorem:
* reversal on 8 short slots: i-1=j mod 8;
* reversal on 7 rung slots: i=j mod 7;
* disjoint rung pairs j=0,2,4: i=j mod 7.

Then schedule all six q lists from Section 1 with the two simultaneous congruences. These are 85 long holes, first 57 and last 5817. The entire prefix up to just before the first short hole has all rungs and shorts; one may restrict to a shorter induced prefix with at least K present long edges after the last long hole. There is no new edge within such a prefix from extending the strip.

Next schedule the reversal on 7 rung slots as SHORT holes, each least i>=last+K+M+1 with i=j mod 7. These are 21 short holes, first 5887 and last 7294. Set n=last+K+M+1=7360. Include vertices U_0,...,U_(n-1), V_0,...,V_(n-1), all rungs, all short and long edges within range except the scheduled holes.

Every missing long edge can be replaced by its intact backbone path (all short holes are much later). Every missing short edge can be replaced by the intact remaining five edges of H_i; all nearby long edges are present and all other short holes distant. Thus deletion preserves connectedness. The labelling T+i,-T-i for large T gives sum values 0,1,8; a full-run vertex has degree 3, so s=3 exactly. The total edge count is n+(n-1)+(n-8)-85-21=21965. The exact replay confirms the six terminal-empty state sets, congruences, separation, graph order, edge count, connectedness and degree. All analytic implications use the exact exclusive adjacency rule, not just ordinary sum colouring.

## 4. Remaining obstruction

This proves that any exclusive representation with <=5 palette points of this particular graph must have some nonzero affine relation of mass <=5. In particular the graph cannot use a generic simplex palette, or any palette whose first relation has length >=6. This is a genuine strengthening of the long-hole theorem. It does not rule out the finite small-relation types or their higher-rank extensions. The next step is to exploit this forced short relation to reduce the remaining palettes; the long cycles prevent automatically invoking the earlier decagon-only quotient catalogue for the entire graph. The original four Haslegrave questions and verified-count status are unchanged. Independent review, wider priority, and any unrestricted epsilon>=6 witness are outstanding.
