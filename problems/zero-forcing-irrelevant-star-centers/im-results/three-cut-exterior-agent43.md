# Exact exterior-mark cutoff for a three-vertex separator

**Agent 43, 2026-12-02 — analytic theorem with exact direct diagnostic.** Resolves the first one-unit gap in [sharp general linear joint cutoffs](linear-joint-cutoff-agent43.md). Independent review and priority pending.

For a three-vertex separator with no marked repeated component, the exact universal two-direction cutoff is **C_3(0)=5**. The upper bound is the preceding theorem. The lower example below has only two marked boundary vertices and can use a connected graph without forbidden labels. It also has a leafless version if one forbidden boundary vertex is specified.

## 1. Four-role component

Take B={a,c,b}, with marks a,c, and no edges within B. Use m identical repeated components. To forbid selecting b in a minimal fort through a,c without imposing a forbidden label, add two exterior pendant leaves to b: selecting b forces both leaves into the fort and their pair is a proper fort. Alternatively take b as a forbidden mark and omit the leaves.

The interior variables of each repeated component are the pairs x_s for s in {a,c}, and z_e,p_e for four roles e in {A_a,A_c,B_a,B_c}. Each role e has trigger s(e)=a or c, its subscript. A pair means two distinct vertices. Use the following checks, each realized as two distinct false-twin row vertices adjacent to exactly the variables in the check (including a boundary vertex when specified):
* {s,x_sj} for both members j=1,2 of each x_s;
* {s} union all z pairs, for s=a,c;
* the pair z_e and the pair p_e, separately, for each e;
* {z_e1} union all x pairs and all z pairs other than z_e, for each e;
* {s(e)} union p_e and all z pairs other than z_e, for each e;
* {p_e1} union x_s(e), for each B-type role e.

In addition to check incidence edges, join both members of p_(A_s) to both members of x_s, and join p_(A_s),1 directly to s. Join p_(B_s),1 directly to b. There are no other edges. All check degrees are at least two; all interior variables have degree at least two. Each repeated component is connected after B is removed: role-selection rows connect all z pairs, token guards attach all x variables, port checks connect every p pair to some z pairs, and the remaining check vertices attach to these variables. The complete graph is connected.

## 2. Any witness containing both marks chooses a role in each copy

Suppose F is a minimal fort containing a,c and excluding b (the leaves ensure the exclusion if needed). Every check sees other than one selected variable: otherwise both row twins must be selected and their pair is a proper fort. Thus the binary pair/equality checks force x_a,x_c both full, and each z and p pair either full or empty.

Discard any selected check vertices, retaining all selected boundary/interior variables and any selected exterior leaves. This is still a fort. Check counts hold by the preceding argument. Outside interior variables have valid direct-edge counts: the only noncheck interior edges form the complete bipartite graph between an A-port pair and its full x pair, together with the trigger adjacency; because x is full, an unselected A port sees at least two selected neighbors. Unselected B ports see no selected b. The only omitted boundary vertex b has no check-row neighbor, so its selected-neighbor count is unchanged; outside leaves see b absent. Consequently minimality already excludes all selected check vertices.

At least one z token pair is required in every copy by the role-selection rows. If two z pairs are selected in a copy, their union alone is a proper fort: every check sees zero or at least two (the two tokens protect each other's guards), and no direct edge touches a z variable. Therefore exactly one token z_e is selected in each copy. Its p_e pair must be selected by the conditional port requirement with trigger s(e) present and every other z pair absent. Other ports might also be selected; the lower-bound argument does not assume they are absent.

## 3. Five copies are impossible

For m>=5 two copies choose the same role e. If e=A_s, take only the p_e pairs of those two copies. This is a rootless fort: local check counts hold, both outside x_s vertices in each copy see two selected ports, and the only boundary vertex seeing these pairs directly is s, which now sees two. It is a proper subset of F, since it omits both marks.

If e=B_s, take boundary U={s}. In every copy retain x_s and its unique z token z_f, and retain p_f precisely if its trigger is s. Omit all other variables, check vertices and leaves. This is a subset of F, by the forced full-trigger ports just proved. All local checks hold: x matches U; the sole token is allowed by its guard because x_s is full; each chosen role's port is required exactly when its trigger is in U; unchosen-role requirements are satisfied by the chosen token; B-port restrictions are satisfied. The direct A-port to x edges give only zero or at least two selected neighbors outside, including the direct trigger edge. The omitted other marked boundary vertex sees zero selected neighbors, since its A ports are absent. Vertex b sees at least two neighbors from the duplicated B_s roles. Thus this is a proper fort, omitting the other mark.

In either case F is not minimal. This proves impossibility at every m>=5, even if a candidate had extra selected ports or leaves.

## 4. Four copies admit a minimal fort

Choose one copy of each role, select both a,c, and in every copy select both x pairs, its one z token pair, and its one p port pair. Select nothing else. The checks hold and outside b sees exactly two selected B ports. The direct edges have valid counts as above. This is a fort F.

A proper nonempty subfort with both a,c selected is impossible: both x pairs, the only available token, and its corresponding port must be retained in every copy, leaving exactly F. A subfort with singleton boundary U={s} must retain the token in every copy, x_s and the B_s port. The other B port is forbidden by its local restriction when its trigger is absent. Thus b sees exactly one neighbor; no such subfort exists. For U empty every x pair is absent, every token must be absent by its guard (there is only one available in each copy), and both B ports are absent by their restrictions. Only A port pairs could remain, but any such selected pair gives its own omitted trigger boundary count exactly one, since just one copy of each A role was available. Hence no nonempty rootless subfort exists.

This proves minimality and the transition 4->5. Combined with the general extension bound it gives C_3(0)=5. The general deletion-only threshold is still 4, by the directed-star lower construction.

## 5. Direct diagnostic

[Replay](../sims/three_cut_roles_agent43.py) builds the actual undirected graph, checks the explicit 34-vertex selected set in the four-copy graph by literal fort counts and every single-vertex pivotal zero-forcing closure, and checks all 4^5=1024 assignments of the five copies to roles by constructing the proper subfort in each assignment. Both the forbidden-b leafless version (275 total vertices at m=4) and the pendant-leaf version (277 total vertices) pass. Extra tokens/ports and all other multiplicities are covered by the analytic proof rather than exhaustive enumeration. No original-problem count increment.

The remaining q=0 one-unit gap now concerns only k>=4. The example uses two marks rather than one, so it does not conflict with Agent26's sharp single-mark threshold k+1.
