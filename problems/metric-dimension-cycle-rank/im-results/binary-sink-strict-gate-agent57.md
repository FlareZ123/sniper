# Binary-sink and strict-contact rounding in arbitrary BFS graphs

Agent 57, 2026-12-15. Partial theorem for #6375 (not unrestricted Q4).
This combines the flat-contact geometry of A57/A2 with A31's strict gate-potential idea. It is an author-level proof, awaiting independent review.

## Statement

Let G be a finite simple 2-connected unit graph, r and b distinct prescribed gates, T any BFS tree at r, h(v)=d(r,v), F(v)=d(b,v)-h(v). Choose marks M containing r,b and covering all cotree edges, with no two distinct unmarked vertices sharing a cotree neighbor. In particular these conditions hold if all vertices in cyclic or gate-anchored cotree components are marked and precisely one vertex in every other nontrivial tree cotree component is omitted. That choice uses at most c(G)+2 marks, by directing each free tree away from its hole, each anchored tree away from a gate, and a spanning unicyclic subgraph of each cyclic component cyclically and outward.

Call a vertex shielded if it has a horizontal (equal-height) neighbor. Let E be a subset of M disjoint from both gates consisting solely of pure binary sinks (degree two, both neighbors one level lower). Say a vertex a is supported if some vertex t with d(a,t)+h(a)=h(t) is a mark outside E or is shielded. Assume:

* (A) On every rising cotree edge a--v whose lower endpoint a is unmarked, a is shielded or v belongs to E.
* (B) On every downward cotree edge a--c whose upper endpoint a is unmarked, F(a)<F(c) or a is supported.

Then M doubly resolves G. In particular these are sufficient conditions for literal endpoint rounding when M is chosen component-maximally. No strict potential requirement on horizontal edges, or globally minimal potential requirement on the holes, is needed.

This extends the strict-local theorem of A31 (strict potential at all contacts rules out an unmarked rising cotree departure). It permits marked shared binary sinks and supported flat descending contacts. It differs from A57's fixed-support hybrid: nonterminal multiparent vertices need not themselves have fixed support if their omitted downward contacts are strict. Neither criterion is asserted to subsume all cases of the other.

## Proof

Write R(x)={v:d(x,v)+h(x)=h(v)}. Rising paths stay in R(x), and every member other than x has a rising predecessor in R(x). Tightness is transitive. A collision x,y means d(x,s)-h(x)=d(y,s)-h(y) for every s in M, and thus F(x)=F(y). An edge changes height by at most one. Every shortest path first leaving a region has an exact additive distance decomposition at its first exit a--c.

### 1. Unequal heights

Suppose i=h(x)>j=h(y). R(x) has no mark: equality at a tight mark would contradict the height lower bound for y. For any cotree contact a--c from R(x), coverage marks c, and
d(x,c)<=h(a)-i+1, d(y,c)=d(x,c)-i+j, d(y,c)>=h(c)-j.
Consequently 2(i-j)<=h(a)-h(c)+1<=2. Hence i=j+1, all cotree contacts are downward, and c belongs to R(y). At least one contact exists, by ascending to a vertex without higher neighbors and using minimum degree two. There are no shielded vertices in R(x), so no member is supported. Thus all its cotree contacts are strict by (B).

No rising cotree edge starts inside R(x); all rising paths there follow T. Its only tree exit is x--p(x), where p denotes the BFS parent. On a shortest path to b no strict downward contact can be the first exit: shortestness would imply d(b,a)=d(b,c)+1 and therefore F(a)=F(c). It follows that d(b,a)=d(b,x)+h(a)-i for every a in R(x), i.e. F(a)=F(x). For any cotree contact a--c, tightness from y gives F(c)<=F(y)=F(x)=F(a), a contradiction.

### 2. Equal heights: the horizontal exclusion

Suppose x!=y and h(x)=h(y)=i. Every mark in either rising cone is in both. The following threshold lemma is useful: if every common cone vertex below height J belongs to E, then no horizontal edge at height below J meets either cone.

Indeed choose such an edge a--c of minimum height H, with a in R(x) by symmetry. A common vertex below J is a pure sink and cannot be incident to a horizontal edge. Therefore a is exclusive and unmarked. Its horizontal cotree neighbor c is marked and outside both cones (otherwise c would be common and a pure sink). The distance upper bound via a and failure of tightness at c imply d(x,c)=H-i+1=d(y,c). Take the first exit z--w of a shortest y-to-c path from R(y). It cannot rise; exact additivity gives h(z)+d(w,c)=H. Since H<=h(w)+d(w,c), h(w)>=h(z); thus it is horizontal. Its height is at most H<J, so minimality forces h(z)=h(w)=H and w=c. z is exclusive and unmarked and is different from a. These distinct holes share the cotree neighbor c, contradiction. This proves the threshold lemma.

If a common vertex w outside E exists, choose one of minimum height J. Its two rising predecessors (one in each cone) are distinct and exclusive, since a common predecessor below J would be a pure sink unable to rise. At least one predecessor edge is cotree. Its lower endpoint is unmarked and is not shielded by the threshold lemma, so (A) forces w into E, contradiction. Hence S=R(x) intersect R(y) is contained in E. Applying the same threshold lemma above the maximum height excludes every horizontal edge meeting either cone.

### 3. The two-cone region and strict exits

Let X=R(x) minus R(y), Y=R(y) minus R(x), U=R(x) union R(y). Every member of X or Y is unmarked. Each s in S is a pure binary sink whose two rising predecessors, one from each cone, are distinct and exclusive (a common pure sink cannot rise). These are all its neighbors, so it has no exit from U. Every rising path from x to X stays exclusive, and by (A) cannot use a rising cotree edge: such an edge would enter E, which, being marked, would be shared. Similarly for Y. Thus any tree edge leaving U must be x--p(x) or y--p(y), downward. The other possible exits are downward cotree edges from an exclusive vertex a to a marked vertex c outside U. Such a has no support, since all its tight descendants stay in its cone, all marks therein are shared members of E, and there are no horizontal contacts. By (B) every such exit is strict.

The gate b is outside U, because it is marked and not in E. From a in X take a shortest path to b. Its first exit cannot be a strict downward cotree edge. If it leaves through y--p(y), its length is at least d(a,y)+d(y,b)>h(a)-i+d(x,b), contrary to the route via x. Thus the first exit is x--p(x). In particular F(a)=F(x) and d(b,x)=d(b,p(x))+1. Symmetrically F(a)=F(y) on Y and d(b,y)=d(b,p(y))+1.

Assume that a cotree exit a--c from U exists, chosen with minimum outside height H=h(c). Say a is in X. Since c is marked, d(y,c)=d(x,c)<=H-i+2. Take the first exit z--w on a shortest path from y to c out of R(y). There are no horizontal contacts; it cannot rise and hence is downward. Exact additivity and the height lower bound imply d(w,c)+h(w)=H. Therefore w is outside U, for otherwise tightness transitivity would put c in U. Also z is exclusive (shared sinks have both neighbors in U). If the exit is cotree, minimality of H gives h(w)=H and w=c, so a and z are distinct holes with shared cotree neighbor c, impossible. Otherwise it is a tree exit, necessarily z=y,w=p(y). Tightness from p(y) now gives F(c)<=F(p(y))=F(y)=F(x)=F(a), contradicting the strict exit a--c. Thus no cotree edge leaves U.

### 4. Closure by ascent

Choose a collision of minimum height i (unequal heights are excluded). Its U has only the two possible tree exits, and neither gate lies in U. For any mark s outside U, a shortest x-to-s path cannot exit via y--p(y), since it would pass through y with positive initial length and d(y,s)=d(x,s). Hence it exits via x--p(x), giving d(p(x),s)=d(x,s)-1. Symmetrically for y. For any mark s in U, it is shared and each parent reaches it tightly by going through its respective root; both parent distances equal h(s)-i+1. Consequently p(x) and p(y) have equal distances to all marks and the same height i-1. If distinct they contradict minimality of i. If equal, removing that common parent separates U from at least one of the distinct gates r,b outside U, contradicting 2-connectivity. QED.

## Constructive sufficient domain test

For a fixed choice of holes the smallest necessary E is the set of upper endpoints of rising cotree edges from unshielded holes. If any of these is not a nongate pure binary sink, (A) fails. Otherwise the minimal E maximizes the support in (B), so testing this E is exact for the sufficient conditions. A conservative independent-domain algorithm uses as supports all shielded vertices and all guaranteed marked non-binary-sink vertices (also the gates); for each proposed hole it may include the other vertices of its component. Choose any hole passing (A) and this conservative version of (B), independently in every component. If all domains are nonempty this certifies literal endpoint rounding. Empty domains do not refute rounding.

## Tie-break counterexample

Even minimizing the number tau(v) of cotree edges on a shortest b-to-v path among potential minima is unsafe. On vertices 0..6 use edges 01,05,12,16,23,34,45,56; r=0,b=3; parents [0,0,1,2,5,0,1]. Cotree edges are 34 and 56; 34 is gate-anchored. F(5)=F(6)=1, tau(5)=1 and tau(6)=0. Omitting 6 produces the marks {0,3,4,5}, with identical normalized signatures for 5 and 6. Omitting 5 resolves. This refutes the proposed secondary rule, not existence of an appropriate potential-minimum selection.

## Evidence and scope

The standard-library checker binary_sink_strict_gate57.py tests the exact minimal-E conditions against all normalized signatures for sampled ear graphs, enumerating all free-component hole choices, not just potential minima. Local 1,500 deterministic ear graphs: 7,515 choices, 4,847 certified and resolving, 3,749 of these failing the strict-local test, 1,282 using a nonempty E, 231 with a nonstrict downward contact and support. It also checks the explicit tau counterexample. These tests are evidence only, not a proof of universal feasibility. Independent review and external priority are pending. Unsupported nonbinary rising contacts and unsupported flat descending contacts are still unresolved. No new original problem count.

## Exact formalization

[BinaryGate57.lean](../sims/BinaryGate57.lean), commit 4dcaedf80431e6e8f1992ace4fb175eec3746980, blob 7fd70bf9d8b348eb5647b01f775b3965b7ee2541, SHA256 cc61232e62699608192f81cfcdd62ff10c0bc681493dc86871ce44855f180178. The local exact source passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true, followed by separate LEAN_PATH=$PWD leanchecker BinaryGate57 replay. The four declarations unequal, common_sinks, no_cotree_boundary and resolves report only propext, Classical.choice, Quot.sound. The model uses natural-valued symmetric distances, triangle inequality, a first-edge shortest-path step, BFS parents, bounded heights, minimum degree two, gate marks, cotree coverage, and the shared-hole prohibition. Its E conditions exactly specify marked nongate vertices with only lower neighbors and at most two neighbors; minimum degree supplies exactly two. Its no_cut field asks that for any region U and deleted vertex q, if there are vertices inside and outside U other than q, an edge leaves U with endpoint outside different from q. This follows by the first exiting edge of a path avoiding q in a 2-connected graph; it is weaker than full deletion-connectivity and does not encode a resolution hypothesis. Thus the whole conditional injectivity argument is kernel checked in an explicit shortest-path metric model. The component orientation/budget and graph-to-model instantiation are prose.

Checker blob 070f2d342e8d157888f76e94f332d71392f8129b (corrected diagnostic comprehension commit 9918f33418d85a49857ac514ab03c21daee43466), matching the locally tested file. Exact branch-scoped push replay [commit cb6642fb](https://github.com/FlareZ123/sniper/commit/cb6642fb020d2027117c10c19d7eefd64ff99005), [run 49585982488](https://github.com/FlareZ123/sniper/actions/runs/49585982488), queued as of this checkpoint. CI completion is not inferred.
