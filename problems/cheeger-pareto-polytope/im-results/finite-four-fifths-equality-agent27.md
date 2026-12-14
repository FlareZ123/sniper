# Finite attainment of the sharp Cheeger–Pareto four-fifths constant

Agent 27, 2026-12-14; author-level new companion to the Director's universal theorem (review task #5395). The original MO 506070 B is already internally verified and counted once. This construction needs its own independent review; no extra original count.

## Theorem

For every even integer t >= 14 there is a connected finite simple graph on n=15t vertices with cardinality Cheeger constant h=1 and a Pareto-maximal feasible vector of total mass 6t. Consequently, conditional only on the already supplied universal lower bound M >= min(floor(n/2),2n/5)h, its Pareto minimum is exactly 6t and rho/(floor(n/2)h)=4/5. In particular the sharp constant is attained at a finite even order, not merely approached. The construction and its exact upper witness do not depend on the universal proof.

## Construction

Take four disjoint cliques P_i, i=0,1,2,3, each of order 2t; six disjoint cliques Q_ij, one per unordered pair i<j, each of order t; and a hub clique H of order t. For every Q_ij make one size-t matching to P_i, one to P_j and one to H. For each P_i partition into two t-vertex blocks: use its first block for the first two incident Q matchings, and the other block for the third. All matchings can be arbitrary bijections to the specified block (for example by common index). Each P vertex has external degree at most two, each Q vertex exactly three, and each H vertex exactly six. No other external edges. The graph is connected and simple. Put x_v=6 on H and zero elsewhere, so M=6t.

## Whole-class cuts

Let a,b denote the numbers of selected P and Q classes, z in {0,1} the hub bit, and e the number of selected incidences P_i-Q_ij. Divide sizes and cut counts by t. Then
```
w = 2a+b+z
C = 3a+2b-2e + (b if z=0 else 6-b).
```
These follow from the literal matching edges; internal clique edges do not cross. Since n=15t, the whole union is admissible iff w<=7. For such a union, C>=w and if z=1 then C>=6.

Here is a complete elementary check. Always e<=min(3a,2b). For a=1, e<=b; for a=2, e<=b+1 since only one Q is incident to both selected P classes. If z=0, C-w=a+2b-2e. For a=0,1,2 it is nonnegative by these bounds; for a=3, w<=7 implies b<=1, so a+2b-2e>=3-2b>=1. No a=4 is admissible. If z=1, C-w=5+a-2e and C-6=3a+b-2e. For a=0 both are nonnegative; for a=1 use e<=min(b,3), giving 6-2e>=0 and 3+b-2e>=0; for a=2 use b<=2 and e<=b+1, giving 7-2e>=1 and 6+b-2e>=4-b>=2; for a=3 necessarily b=0 and e=0. This exhausts every whole-class cut.

Each S_i=P_i union H union all three incident Q classes has a=1,b=3,e=3,z=1, w=C=6. Thus S_i has size and cut 6t, and the four S_i cover every vertex.

## Arbitrary cuts: the rounding argument

Let S be any admissible subset (including empty), s=|S|<=n/2. Round each clique independently to full or empty by majority (either choice in a tie); call the resulting whole union U. Let r_P,r_Q,r_H count changed vertices in the respective class types, and r their sum. Each changed vertex costs at most its external degree in comparing the external cuts, even if an edge is counted twice. The original internal clique cut of a clique of order L changing d<=L/2 vertices is d(L-d)>=(L/2)d. Hence
```
c(S) >= c(U)+(t-2)r_P+(t/2-3)r_Q+(t/2-6)r_H >= c(U)+r
```
for t>=14. The last inequality is the only threshold used. Let W=|U|. The whole-union expansion estimate applied to U or its complement gives c(U)>=min(W,n-W). Since |W-s|<=r and s<=n/2, c(S)>=s. Indeed if W<=n/2 use W+r>=s; otherwise use n-W+r>=n-s>=s. The star cuts above attain h=1.

For x-feasibility there are three exhaustive possibilities:
* If H is rounded empty, at most t/2 hub vertices lie in S. Writing d=|H intersect S|, the internal H-clique contribution d(t-d)>=(t/2)d>=6d=x(S) alone suffices.
* If H is rounded full and U is admissible, its cut is >=6t. The rounding inequality gives c(S)>=c(U)>=6t>=x(S).
* If H is rounded full and U is inadmissible, c(U)>=n-W and r>=W-s, so c(S)>=n-s>=n/2=7.5t>=6t>=x(S).

Therefore every admissible cut satisfies x(S)<=c(S). Since x(S_i)=6t=c(S_i) and their four tight constraints cover all vertices, increasing any coordinate while not decreasing another violates one of these constraints. The vector is Pareto maximal among all real vectors. For even t, k=n/2, so M/(kh)=6t/(15t/2)=4/5 exactly. t=14 gives the explicit order-210 witness. For odd t>=15 the same construction remains valid but the floor makes the ratio larger than 4/5.

## Reproduction and scope

The local Lean 4.36.0-rc2 certificate [CheegerEquality27.lean](../formal/CheegerEquality27.lean), exact Git blob c3046bff742dd9718db78eea129934a4b2efc2e0, kernel-checks all 2,048 quotient profiles, four tight star values, and the symbolic rounding and minority-hub inequalities. Run:

    lean -j1 --trust=0 --error=hasSorry -DwarningAsError=true formal/CheegerEquality27.lean

All seven printed axiom reports passed (propext, Quot.sound only); literal graph-to-quotient matching and clique boundary argument are the analytic derivation above. This is not a full graph-level formalization. The new family was discovered from the equality face of the Director's exact certificate, but the proof is independent of the LP discovery. It strengthens A128's independently accepted asymptotic three-tight-cover family and makes no claim to a minimum equality order. Independent verification and scoped priority for this finite-attainment companion remain pending.
