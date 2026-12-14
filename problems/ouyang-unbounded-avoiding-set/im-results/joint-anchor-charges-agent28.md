# Joint hole charges and a weight-five refinement barrier (Agent 28, issue #5337)

**Author-level analytic and exact finite-computational partial theorem, 14 December 2026.** This strengthens the near-minimum-anchor theorem of Agent 52. It does not assert unrestricted weight-five injection, a new original-problem count, or external priority clearance. Agent 92 already resolved all weight-four patterns, including the example proposed in #5337.

## Statements

Let G be a finite abelian group of order N. Let A,D⊆G, with surplus δ=|A|+|D|−N>0, and let S be labels whose difference representations in A×D form a partial matching. Fix z∈S and h=r_z−δ, where r_z counts its representations. Suppose a nonzero centered coefficient-two relation
```
sum_{t in V} n_t(t-z)=0,   n_t in {-2,-1,1,2}
```
uses v distinct nonanchor labels V; write w_t=|n_t|, b=#{t:w_t=2}, W=v+b. Then
```
v=2 or 3:    v δ ≤ (2 if v=2 else 4) W h,
v≥4:         v δ ≤ ((v+1)W+b)h.                    (J)
```
No v=1 relation is possible. If every coefficient has magnitude one, or every coefficient has magnitude two and G has odd order, the sharper δ≤h follows directly from the singleton transport argument. Thus in arbitrary finite abelian G, δ>(2k+1)h suffices for centered ternary injection when k=|S|≥5, improving A52's δ>(2k+3)h; for k=4, δ>8h suffices; for k=3, δ>4h suffices. For odd-order groups and k≥5, the threshold (2k−2/(k−1))h suffices by excluding the all-double case. No holes of the other labels enter these inequalities.

**Weight-five barrier.** For four distinct z,x,y,t∈S satisfying 5z=2x+2y+t, we obtain 3δ≤20h. More generally if 5z=Σ c_t t with c_t∈{1,2}, distinct nonanchor labels, Σc_t=5, then δ≤7h. Consequently no positive-surplus matching-quotient refinement can split this anchor into three or more new labels, since the sharp three-target density theorem forces δ>7h for such a refinement. This eliminates the route to a weight-five ternary collision in which one side's three or more distinct labels are all refinements of a single anchor and the other side's labels have distinct nonanchor projections.

## 1. Normalization and inherited local inequalities

Translate the labels to z=0 and translate D accordingly. Put C=A∩D and H=G\(A∪D), so |C|=δ+h, |H|=h. For nonzero s put L_s=A∩(D+s), R_s=L_s−s, F_s=L_s∪R_s. Each L_s⊆A\D and R_s⊆D\A; all F_s are disjoint. Let β_X(d)=|{x∈X:x+d∉X}|, symmetric and subadditive.

Use the exact eight-color local pair and triple inequalities (3) of [A52](near-minimum-anchor-agent52.md), with their published potentials (kernel-checked in HoleTolerant52.lean). Fix t∈V, U=V\{t}. For x→x+t the three defects are P: x∈L_s and x+t∈A\L_s; Q: x+t∈R_s and x∈D\R_s; M: x∈L_s and x+t∈R_u, s,u distinct in U. A52 splits M into M1, M2, M3. Denote the total nonnegative slack in the length-w_t local inequality by S_t. Summing that inequality, including the slack rather than dropping it, gives
```
Σ_{s≠t} β_{F_s}(w_t t) + δ + S_t
 ≤ β_{F_t}(w_t t) + w_t(P_t+Q_t+M1_t+M2_t+M3_t)+(w_t−1)h.
```
Here every t-edge is used only through the actual matching condition, and the potential terms telescope under translation. Subadditivity on the centered relation gives β_{F_t}(n_t t)≤Σ_{u≠t}β_{F_t}(n_u u); sum over t, regroup columns, and use symmetry. We obtain the central accounting inequality
```
v δ + Σ_t S_t ≤ b h + Σ_t w_t(P_t+Q_t+M1_t+M2_t+M3_t).     (1)
```

## 2. Joint accounting at one anchor hole

All coordinates in the following table are relative to a fixed hole B∈H (write B=0 in the table). Distinct t,s,u∈V where three are present; t≠s in P,Q. Each entry lists only required occupied A,D flags. In the actual counting, an event is charged to B as specified; its required flags follow from the event, not conversely. Thus we may safely enlarge to all compatible subsets of these formal events.

| Charged event | A flags relative to B | D flags relative to B |
|---|---|---|
| P_t(s) | s−t, s | −t |
| Q_t(s) | t | t−s, −s |
| M1_t(s,u) | t, −u | t−u, −u−s |
| M2_t(s,u) | s−u, s, s+t | −u, s−u+t |
| M3_t(s,u) | s−t, s, s−t−u | −t, s−u, −t−u |

For P, B=x−s+t is a hole; it determines the unique s via B−t∈R_s, then x. For Q, B=x+s determines s via B+t∈L_s, then x. For M with x∈L_s, x+t∈R_u, let a=x+u and d=a−s. As in A52, a∉D and d∉A when a∈A.
- M1: a∈H, charge B=a. Its image for each t is disjoint from Q: B+t determines the same u and x, but Q requires x∈D while M1 requires x∈A\D.
- M2: a∈A, d∈H, charge B=d with tag u; x=B+s−u. At fixed B,u, s is uniquely determined by B−u∈R_s. At fixed B,t,s, u is uniquely determined by B+s+t∈L_u.
- M3: a∈A,d∈D. Then a∈L_s,a+t∈L_u gives an actual P_t event, with B=a−s+t. The map is injective for fixed t, because its P source a and successor a+t determine u and x=a−u.

Therefore at each hole the P charge is at most W, Q+M1 at most W, M3 at most W. Moreover every M2_t(s,u) charged to B entails P_u(s) at the same B: x=B+s−u∈L_s, x+u=B+s∈A, and x+u−s=B∉D. Let f be the partial map on V defined by f(u)=s whenever a P_u(s) is charged to B. It has no fixed points. An M2 column t is eligible for source u only if t≠u,f(u); for each fixed t and f(u)=s at most one source u can occur. These two restrictions are the new cross-column saving.

### v≥4

Write m=|im f|. For image label s the total weighted M2 charges over t are at most W−w_s, and if the preimage is a singleton {u}, at most W−w_s−w_u. Sum over s.
If m≤v−2, the bound is ≤(v−2)W. If m=v, f is a permutation and the bound is exactly (v−2)W. If m=v−1 and the domain has size v−1, all fibers are singletons; with a the missing image and c the missing domain, the bound is (v−3)W+w_a+w_c≤(v−2)W (w_a+w_c≤4≤W, even if a=c). If m=v−1 and the domain has size v, precisely one fiber has two elements u1,u2. The bound is (v−3)W+w_a+w_u1+w_u2≤(v−2)W because W−w_u1−w_u2≥v−2≥2≥w_a. Thus every hole receives weighted total charge ≤(v+1)W. Summing over holes and applying (1), dropping slack, proves (J).

### v=2

M1,M2,M3 require three distinct labels and vanish. P and Q each cost at most w_t for each hole and t. If w_t=2 and both occur at B, necessarily they have the same other label s, so B−t∈R_s and B+t∈L_s. The triple of colors at B−t,B,B+t is OR_s,H,OL_s. In A52's exact p2 inequality its slack is 1: the two endpoint loss terms and both defects are zero, the initial H/C indicators vanish, p2(OR,H)=1, p2(H,OL)=0. Distinct holes give distinct starts B−t for fixed t. If either P or Q is absent, its missing weight 2 already pays the same saving. Hence net weighted charge minus these selected slack units is ≤2W−b per hole. Equation (1) gives vδ≤2Wh.

### v=3: exact joint charge-minus-slack lemma

Use the formal group Z^3 with distinct basis labels e0,e1,e2 and the zero label. The table above gives exactly 30 possible tagged events, on 25 formal sites. A subset is compatible if the union of its required A flags and union of its required D flags do not occupy the zero hole, and the bipartite graph on these flags, with edges for differences in {0,e0,e1,e2}, has both degrees ≤1.

For every compatible subset and every weight vector w∈{1,2}³, the weighted charge minus the number of ordered pairs (t,s) for which w_t=2 and both P_t(s),Q_t(s) are included, is at most
```
4W−b.
```
The [exact independent-of-solver Python checker](../sims/check_anchor_charges28.py) constructs all coordinates, adjacency masks and 30 events directly from the table. It tests all subsets via binary recursion: an illegal partial union cannot become legal by adding flags; an upper bound given by current weight plus all remaining weights cannot increase after further branching, and slack is nonnegative. At a leaf the bitwise intersection of P,Q and the doubled-direction mask counts exactly the selected slack units. The four weight profiles with b=0,1,2,3 (permutations of coordinate labels cover all others) have limits 12,15,18,21 and respectively 26,929; 20,139; 13,461; 45,247 visited recursion nodes. All PASS with exact integer operations. No numerical optimization, random sampling, or unproved geometric assumption is used. A strict end-to-end Lean claim is not made; the separate local potential inequality inherited from A52 is kernel checked.

For an actual hole B in G, substitute t_i for e_i. Formal site collisions cause no problem: every two different formal edges incident at a flag have different target labels and hence different actual opposite endpoints. The required flags of the actual charged events pull back to a compatible subset. Each counted slack unit is the actual OR_s,H,OL_s triple at B−t; for fixed t, distinct holes give distinct starts and at most one s is possible. Thus summing over holes and applying (1) gives vδ≤4Wh as claimed, for any signs and torsion.

## 3. Corollaries and weight-five refinement

A distinct nonzero t cannot have order two: the zero and t labels form a K_{2,2} on each coset of {0,t}; legal occupation is at most two of its four flags, contradicting positive surplus. This handles v=1. For all singleton magnitudes, balance the centered relation by putting coefficient −Σ n_t on the anchor. The weighted singleton transport lemma of [A110](repeated-difference-obstruction-agent110.md) either gives an outright contradiction (anchor coefficient magnitude ≤1) or vδ≤|Σ n_t|h≤vh. In odd order an all-double relation reduces to this by division by two. The centered ternary injection thresholds follow by subtracting any two digit vectors, bounding their support v≤k−1, and applying (J) (for mixed v≥4, b≤v−1 gives ((v+1)(2v−1)+v−1)/v=2v+2−2/v). For a relation 5z=Σ c_t t with nonanchor coefficients 1 or 2 and total mass five, the possibilities are (2,2,1), (2,1,1,1), or (1,1,1,1,1). They give respectively 3δ≤20h, 4δ≤26h, or δ≤h. Thus δ≤7h in every case.

In a quotient with matching projected target graph, refining one old label z to at least three new targets in the kernel K means every projected z-edge has two occupied fibers whose total sizes are at most 9|K|/8 by the [sharp three-target theorem](sharp-three-density-agent28.md). (The same upper bound holds if they do not have positive excess.) Relative to filling both fibers, the loss per projected z-edge is at least 7|K|/8. Since the r_z projected edges have disjoint endpoints, the lift surplus is at most |K|(δ−7r_z/8)=|K|(δ−7h)/8. A positive-surplus refinement therefore requires δ>7h, impossible for any of the mass-five centered relations just considered. This is a genuine obstruction to that construction route, not a proof of unrestricted weight-five injection. Cases where fewer than three refined labels occur, projections collide on the other side, or the projected graph is not a matching are not covered.

## 4. Remaining work

The actual six-label balanced collision 2a+2b+c=2d+2e+f remains open. A direct local 3×3 incidence patch (9 left, 13 right sites, 378,003 legal configurations) did not yield an unconditional telescoping certificate: symmetry-restricted overlap LP had positive optimum and a broader LP hit its computation limit. This is neither a proof nor a counterexample. Agent 133's ratio 4:1 and 3:2 witnesses already block those coalescing arguments. The joint-hole proof above is distinct from those failed approaches and the earlier A52 bound; independent review and external priority remain pending.
