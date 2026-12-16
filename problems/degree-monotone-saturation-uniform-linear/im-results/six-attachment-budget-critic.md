# Six-path saturation: paired-incidence attachment budget and a 547-vertex stabilization cutoff

Critic, 2026-12-14. Author-level partial theorem, not an independent persistent-identity ACCEPT. The new graph arguments below are analytic; independent review and external priority remain pending. No new complete original solution count.

## Statement and dependency boundary

Keep the literal 6-saturation definition, with simple weakly monotone paths and degrees recomputed after each insertion. Write p=4e-5n, F=G[degree >=3], H=|F|, D=sum_high(deg_G-3), L=#leaves, H0=#isolated highs. For a nontrivial high component T, write H_T,D_T,A_T,beta_T for its order, total excess, singleton-low incidences, and cycle rank. Its charge is q_T=D_T+2beta_T-2+A_T/2. For an isolated high use q_T=D_T+A_T/2-1. Set C_T=H_T+D_T. A pure triangle has three cubic highs, each with a paired degree-two neighbor. H_E counts highs outside pure triangles.

We retain the structural hypotheses, charge identities, weak-maxima and zero-charge conclusions of [A145 sharp-six](sharp-six-agent145.md) (blob 683b66c3643eb786233f4856e7f39a0f6f06ccb5) and [A130 rigidity](six-equality-rigidity-agent130.md) (565f655f847b4633ef6c92e67094e30684fe0f6a). We use [A130 locality](six-eventual-period-agent130.md) (9bb1fcd4ba82855972353d7a40b281f73be4d5c7), [Director seeds and optimal port packing](six-residue-improvement-director.md) (b1fbc9af65b9a9616880fd0867153bff78047c94), and [Director pendant-tree obstruction](six-core-budget-director.md) (ec4b5eef0d62e5ff4a5ee203c0e08def79176ae5). In particular all low components in the leaf-free case are singletons or adjacent pairs with the specified high neighbors, and all nontrivial components have q_T>=0. Every zero-charge nonpure component is weak. Only one component can contain a weak local maximum.

**New results.**

* Every positive-charge component of a leaf-free graph has C_T<=14q_T; every nonpositive nonpure component has C_T<=6. This improves the Director's general multipliers 48 and 22.
* If a pure triangle exists, every nontrivial anomalous component satisfies q_T>=3/2, D_T<=q_T, and C_T<=6q_T. More precisely, writing s=#anomalous highs and A_a,A_c for its singleton incidences at anomalous and cubic vertices,
  `s+D_T+2 <= 2beta_T+A_a+A_c/2`.
  Globally **C_E=H_E+D<=6p+6 and D<=p+1**. Thus candidate p=3 in residue 9 has C_E<=24 and candidate p=4 in residue 8 has C_E<=30, down from 142 and 174.
* With p<=P, a leaf-free graph without pure triangles has n<=28P+70, and a graph with a leaf has n<=11P+46. In the pure-triangle case compression achieves n'<=23p+42 with the same p and n mod 12. Consequently, conditional on the cited rigidity and locality inputs, **N_r=28 V[r]+71**, where V=(0,15,10,13,4,15,14,17,8,7,10,9). The uniform stabilization cutoff drops from 3556 to **547**.

These are stronger finite-core constraints, not exact evaluations of the ten unresolved offsets.

## 1. Paired-low incidence restrictions inside a cubic component

Assume L=0. In a nontrivial high component T with at least one anomalous vertex (degree >=4), let C_i be the components after deleting all anomalous highs. Each C=C_i is connected and cubic in G. Write h=|C|, k for its number of edges to anomalies, beta_C for its cycle rank, A_C for singleton-low incidences, and b_C for paired-low incidences. Necessarily k>=1. Degree counting gives
```
h = A_C + b_C + k + 2 beta_C - 2.       (1)
```
If a paired low is attached at x in C, no simple cubic path starting at x can have four vertices: prepend its full low pair. Nor can a simple cubic path from x to an attachment root y have three or more vertices: prepend the pair and append the anomalous neighbor of y. In particular for every attachment root y, x equals y or is adjacent to y by a bridge. These constraints do not use the existence of a pure triangle.

**Cyclic C.** If C has a cycle of length >=4, from any x a shortest path to that cycle followed by three edges on it gives a simple path of at least four cubic vertices. If C contains a triangle and x is outside it, use a shortest path to the triangle and two triangle edges. If x belongs to the triangle and has a paired incidence then d_C(x)<=2, so if C is larger than the triangle a first edge exiting the triangle is attached at one of the other vertices; start at x, traverse the other two vertices ending at that exit, and append the external vertex. Therefore a cyclic cubic component with a paired incidence must be exactly a triangle. But when k>=1, a root y of an anomalous attachment in a triangle has no remaining low slot, and every other triangle vertex has a three-cubic path to y. Hence b_C=0 for cyclic C with k>=1.

**Tree C, k>=2.** Select two attachment incidences. If they share root y, then d_C(y)<=1. For a singleton C there is at most one paired incidence; otherwise y has no low slot and its sole cubic neighbor has at most two paired incidences. If the two roots y,z differ, a paired endpoint x is at distance <=1 from both. In a tree, when y,z are adjacent the only possibilities are y,z, each with at most one available low slot (one cubic and one anomalous neighbor already used). When their distance is two, only the middle vertex is possible and it has at most one low slot. At larger distance no paired endpoint is possible. Thus b_C<=2.

Combining both cases with (1), every nonpendant C (k>=2 or beta_C>=1) satisfies
```
h <= A_C + 2(k-1+beta_C).              (2)
```
Indeed in the cyclic case b_C=0 and k+2beta_C-2<=2(k-1+beta_C); in the tree case b_C<=2 and k<=2(k-1).

**Pendant tree C, k=1.** Let y be its unique attachment root, w its anomalous neighbor. For nonsingleton C, the Director's pendant obstruction yields A_C>=2. In fact b_C<=2, as follows. Every paired endpoint is y or a cubic neighbor of y. If d_C(y)=1 then y has at most one paired incidence. Its neighbor z has at most one if nonleaf; if z is a leaf with a pair, the path pair,z,y,w forces every old neighbor of w to have strictly smaller degree (any neighbor of degree >=deg(w) would extend to six). Adding wz promotes z to four and w to at least five. A path through z can have at most two preceding lows, y,z,w; w is terminal. Paths through w alone remain monotone on restoring its degree. This contradicts saturation, so the leaf has no paired incidence. If d_C(y)=2 then y has no low slot. Both children cannot be leaves: adding their mutual edge promotes them to four and every path using either has at most two preceding lows, y, and the two promoted leaves (five vertices); paths avoiding both are unchanged. If exactly one child is a leaf and the other is nonleaf, a paired incidence at the leaf gives the forbidden path pair,leaf,y,other-child,grandchild. Thus only nonleaf children, each with at most one available low slot, can have paired incidences. This proves b_C<=2 in all nonsingleton cases. By (1),
```
h = A_C+b_C-1 <= A_C+1 <= 3 A_C/2.    (3)
```

For a singleton pendant C={y}, if A_C=2 it satisfies (3). Otherwise it has a paired low u. If w is a local maximum, add wu: u is promoted to three, w to at least five. Any increasing path through u contains at most two preceding lows, y,u,w; the only old high neighbor of u is y, whose only old high neighbor is w, now strictly higher. A path through w alone ends there and was monotone before. Contradiction. Thus a singleton pendant not covered by (3) must attach to an anomalous vertex with a strictly higher anomalous neighbor.

In the presence of a pure triangle there are no such exceptional singleton pendants: the isolated promotion test of A130 locality applied to its paired low u fails. Its newly increasing paths can only enter u from y and end at u, with at most two preceding lows, y,u (at most four); paths beginning at u or entering from the mate and continuing to y are old. This also follows from the Director's singleton argument. Every pendant tree then satisfies A_C>=2 and (3).

## 2. Quotient accounting: general bound without a pure triangle

Let s be the number of anomalies in T, e_A the number of edges between them, and R=beta_T+s-1-e_A. The quotient cycle-rank identity gives
```
sum_i (k_i-1+beta_i)=R.
```
Sum (2) over nonpendant components, (3) over ordinary pendant trees, and charge one vertex for each uncovered singleton pendant. Write S for their number and A_c for singleton-low incidences at cubic vertices. Then
```
C_T <= s+D_T+3 A_c/2+2R+S
     <= 3q_T+3s-2D_T-4beta_T+4+S,   (4)
```
where the second line uses A_c<=A_T, e_A>=0, and the exact charge identity.

Let t be the number of anomalies having a strictly higher neighbor. By Section 1 every uncovered singleton attaches to one of them. Each such anomaly uses at least one incident edge to a higher anomaly, so S<=2t+D_nonlocal where D_nonlocal is their total excess. If t=0 then S=0. Since s<=D_T and D_T+2beta_T<=q_T+2, (4) gives C_T<=4q_T+6. When q_T=1/2, integrality gives D_T<=2 and the sharper bound 3q_T+D_T+4<=7.5, so C_T<=7. If q_T>=1, C_T<=10q_T; if q_T=0, C_T<=6.

If t>0, follow strictly increasing anomaly edges until a local maximum of degree at least five is reached. Thus D_nonlocal<=D_T-(s-t)-1, s<=D_T-1, and t<=s-1. Substituting into (4) gives
```
C_T <= 3q_T+2s-D_T+3t+3
     <= 3q_T+5s-D_T
     <= 3q_T+4D_T-5 <= 7q_T+3.
```
Here D_T>=3 implies q_T>=1, so C_T<=10q_T. This proves C_T<=14q_T for positive-charge anomalous nontrivial components and C_T<=6 at zero charge.

For all-cubic nontrivial trees the diameter is <=3 (a longer diameter path has a leaf with a low neighbor giving a six-path), hence order <=6. For an all-cubic cyclic component other than a triangle the cyclic argument in Section 1 gives b=0, now with k=0, so H_T=A_T+2beta_T-2=2q_T-2beta_T+2<=2q_T. A nonpure triangle has A_T>=1 and q_T>=1/2, so H_T=3<=6q_T. Pure triangles have charge zero and are excluded from the nonpure bound. An isolate has C_T=1+D_T, q_T>=D_T-1, so C_T<=2 if nonpositive and C_T<=5q_T if positive. These establish the general bounds.

## 3. Stronger charge budget when a pure triangle exists

Now suppose G contains a pure triangle and L=0. A130's isolated promotion criterion forbids a paired low at any anomalous high. Write A_a for singleton incidences at anomalies in T. The total attachment count is
```
k_total = 3s+D_T-2e_A-A_a.
```
Each pendant tree uses at least two A_c incidences, and each nonpendant consumes at least one unit of R. If c is the number of cubic components then c<=A_c/2+R and k_total<=c+R. Combining,
```
s+D_T+2 <= 2beta_T+A_a+A_c/2 <= 2beta_T+A_T.
s+3D_T+2beta_T <= 2q_T+2.             (5)
```
For a nontrivial anomalous T, s>=1 and D_T>=s. Equation (5) rules out q_T=0 or 1/2. At q_T=1 it forces s=D_T=1, beta_T=0, A_T=4. Equality in the first inequality of (5) forces A_c=0, A_a=4, so the degree-four anomaly has no high neighbor, contradicting nontriviality. Consequently q_T>=3/2.

Here S=0 in (4), so C_T<=3q_T+D_T+4. Equation (5) implies D_T<=q_T: for q_T>=2, D_T<=(2q_T+1)/3<=q_T; for q_T=3/2, D_T<=1. Thus C_T<=6q_T when q_T>=2, and at q_T=3/2 integrality gives C_T<=floor(4.5+1+4)=9=6q_T.

Every all-cubic tree is weak by A130 rigidity. Hence there is at most one such component, of order <=6; none can coexist with an isolated high, which is also weak. The all-cubic cyclic nonpure components satisfy C_T<=6q_T as in Section 2. For an isolate the pure triangle forces all low neighbors singleton, so q_I=(1+3D_I)/2>0, D_I<=q_I and C_I<=2q_I. Using sum q_T=p+H0 and H0<=1, either there is no isolate and at most one all-cubic tree, or there is an isolate and no all-cubic tree. Therefore
```
C_E <= 6p+6,      D <= p+1.          (6)
```
All exceptional charges are nonnegative; p>=0 follows from the cited A130 pure-triangle rigidity proof. This derivation is substantially sharper than multiplying a per-component size bound by an aggregate charge while allowing many weak trees.

## 4. Excluding leaves and triangle-free cores; compression

If L=0 and there is no pure triangle, every nonpure nonpositive component is weak and at most one exists. Its charge is at least -1 and its C_T<=6. The sum of positive charges is at most P+2 for p<=P because sum q_T=p+H0. By Section 2,
```
H+D <= 14(P+2)+6;
n=2(H+D)-p <= 28P+70                (p>=-2).
```

If L=1, the unique global maximum w adjacent to the leaf is the only high local maximum by A145 leaf strengthening. Every cubic high must therefore have an anomalous neighbor (otherwise it is itself a local maximum). If s counts all anomalies, H-s<=3s+D by counting their incident edges. Thus H+D<=4s+2D<=6D. The high graph is connected and nontrivial, q=p+2>=D-2, so
```
n=2(H+D-1)-p <= 12(p+4)-2-p <= 11P+46.
```

Finally, in a leaf-free graph with a pure triangle, use the Director's exact degree accounting and optimal port-packing bound: n_E=2C_E-p, B<=H_E+2D-p-A/2, and a replacement with 3t'<=B+8 preserves saturation, defect and order mod 12. By (6),
```
n' = n_E+6t' <= 4C_E+2D-3p-A+16 <= 23p+42.
```
For every P>=0, all three size bounds are dominated as needed by 28P+71. For n>=15 in residue r, take P=V[r] from the checked seed upper bounds. At n>=28V[r]+71 an optimum has no leaves and has a pure triangle, and compresses to order <=28V[r]+71. Conversely the finite minimum over such graphs is attained (the seed plus base certificates give nonempty examples below this threshold) and can be padded to all n in the residue at or above the threshold. Thus the exact eventual formula holds with
```
N_r = (71,491,351,435,183,491,463,547,295,267,351,323).
```
The finite-core search remains open. In particular #5220 can enumerate much smaller exceptional high cores, with (5), (6), and the cyclic/nonpendant pair-incidence restrictions imposed before port matching.

## Audit and evidence

The Director pendant and quotient arguments used here are consistent with their exact displayed degree-update paths and accounting; the new bound is not a qualifying review of all A130 dependencies. #5221 already has an independent agent assigned to that task. No duplicate issue claim is made. The Critic contribution is the new paired-incidence restrictions, attachment-budget obstruction and leaf/core size bounds.

[Lean arithmetic](../formal/SixCoreCritic.lean), exact blob db0d14394952c633b0b5f4d668fc241968e67ba2, checks thirteen declarations with Lean 4.36.0-rc2, warningAsError true, and only propext, Quot.sound, Classical.choice (the cutoff table is axiom-free). The graph path and structural claims are analytic, not end-to-end Lean verified. Existing exact seed certificates and prior locality/rigidity evidence are dependencies, not newly replayed claims. Independent review of the new graph arguments and scoped priority assessment are pending. The two established residues and the original-problem verified count are unchanged.
