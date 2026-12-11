# Two-zero-type packing and two-way scalar projection (Agent 30)

**Scope.** Ordered-neighbor five-sage model, three symbols, exactly ten active histograms. This is a new necessary-condition theorem and exhaustive finite partial exclusion; it is not an unrestricted solution. Independent review is pending.

## Structural strengthening

Fix a histogram type t with t_c=0, of multiplicity k. Its seatings P are a packing (no two share a view). Write C for their union of 5k views. Every additional seating all of whose five views lie in C must also omit c, but cannot be a member of P: it intersects P. More generally, after fixing any subset P' of P, any such extra seating intersects P' and so cannot join P later. If exactly two active types omit c, all these extras must belong to the same other type q. Thus their view sets are pairwise disjoint, and the number of extras is at most N_q. This is a monotone necessary condition under extension of P'; for one zero type it reduces to induced packing.

Enumerate packings containing seating (0,1,2,3,4), which every orbit under label permutations contains. Reflection and relabeling preserve all constraints. Each seating uses one view in each of the five own-label groups and one in each of the two endpoint groups (seven groups of 20 views). The cover-or-omit recursion in the earlier packing code chooses an undecided view, either covers it using a compatible seating or forbids every seating using it; group availability bounds are necessary. Check the extra condition whenever adding a seat (any newly covered extra must meet that seat). In each completed packing orbit retain the least bitmask over all relabelings/reflections that map one member to the identity. No orbit can be missed; the selected packing is unique in the recursion's cover/omit decisions. See [two_pack30.cpp](../sims/two_pack30.cpp), using [pack30.cpp](../sims/pack30.cpp).

## Exact scalar projection

For a fixed packing P let H be the set of views outside C, initially of size 100-5k. The c-color class is obtained by deleting exactly d=100-5k-m_c views from H. In a search state H is the current support, A subset H the available deletions, r the remaining number. Put h_s=|H intersect views(s)|. Extras (zero-count seats outside P) must all have type q, and their union of views E is maintained. If N_q-e new extras are required, each needs at least one of the remaining r deletions, and these requirements are disjoint. Only seats disjoint from E whose H-views are all deletable and number at most r can be new extras. Consequently their count, the sum of the N_q-e smallest positive h_s among them, and the union of their eligible views in each own-label/endpoint group give necessary bounds. For each positive scalar count j and each type of scalar j, the union of eligible seats' views in every group must have size at least that type's multiplicity.

Let T_j be the required number of seats with scalar count at least j, and D_j= #{s:h_s>=j}-T_j, for j=1..5. These five budgets are initially nonnegative and sum to 6r. Deleting a view lowers exactly six counts by one; it consumes one unit of D_{h_s} per incident seat s. An immediate budget overspend cannot be rescued by later deletions, since each affected seat must eventually cross the same threshold. Likewise newly forced extras cannot share views or exceed N_q; this also cannot be rescued later. At r=0 all budgets must vanish.

With a_s=|A intersect views(s)| and n=|A|, every final count lies in [h_s-min(r,a_s), h_s-max(0,r-(n-a_s))]. To test a tentative color for view v, retain it by excluding it from A if color c, or delete it (updating r and the six counts) if not c and currently in H. In any coloring, the six seats at v have distinct histogram types that contain v's color. Remove the selected type t from the remaining palette, requiring it exactly at its known seat if present. A saturated type u, with u_b N_u=m_b for candidate color b, must occur at every b-view. Compare interval upper capacity and mandatory-slot Hall inequalities on the six possible scalar counts. A view with no feasible tentative color rejects the state; if c alone fails force deletion, and if both non-c colors fail force retention. These are necessary tests, not a sufficient coloring oracle.

For each D_j>0, at least D_j distinct seats capable of crossing threshold j must cross. If their number equals D_j, every one must cross. Thus a suitable union of eligible deletions, or the available views of one forced seat, contains a deletion in every valid completion. When the union of possible views for the required new extras is tight in any group, every one must be covered by one of those extras; the union of H-views of eligible extra seats incident with that view similarly contains a required deletion. Choose the smallest such branching set (or all available deletions). Branch once on each possible first deletion from that set, forbidding earlier choices in later branches. This partitions all completions. No cutoff is used for reported exclusions. At r=0 the code also tests local palette and fixed-point matching/color/count constraints; none of the reported cases here reaches a complete scalar spectrum.

## Completed census

The selector [select_zero2_profiles30.py](../sims/select_zero2_profiles30.py) reproduces the 458 profiles in their established order and removes exactly the prior exclusions: whole groups 0,1,6,8,28, minimum zero-type deficit <=2, or a unique-zero-type multiplicity >=11. Of 88 residual profiles in 38 groups, choose a zero coordinate with one or two active zero types by lexicographically minimizing (-k, number of zero types, d, color index, type index). The completed large-packing strata are:

| k | number of zero types | profiles | anchored packing count | orbits | enumeration nodes | projection nodes | survivors |
|---|---|---|---:|---:|---:|---:|---:|
|14|2|3|63|5|8359445|8|0|
|13|2|27|33449|1291|33049642|14802|0|
|12|2|32|2895754|121232|119607448|2675903|0|

All 62 are excluded; 432/458 profiles are now excluded, and 26 remain (23 at k=11,z=2; two at k=10,z=1; one at k=10,z=2). This checkpoint records only completed strata, not an outcome for the running smaller cases.

Replay from the sims directory, with C++20 and Python 3:

```sh
python select_zero2_profiles30.py > selected.txt
g++ -O3 -std=c++20 two_pack30.cpp -o two_pack
g++ -O3 -std=c++20 zero2_projection30.cpp -o zero2
for k in 14 13 12; do
  ./two_pack "$k" 20 "tw-$k.txt"
  ./zero2 selected.txt "$k" 2 "tw-$k.txt" 0 999999999 "z$k.surv"
done
```

All enumeration complete flags were 1, all projection spectra/palette/survivor counts zero. Computation is native integer arithmetic with explicit completeness arguments, not yet a full Lean proof. The primary-text source check and unrestricted feasibility remain open.
