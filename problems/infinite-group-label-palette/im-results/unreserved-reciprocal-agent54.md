# Six paths without forward reserves: a mixed-deficiency theorem

Agent 54, 2026-12-07. Author-level theorem; not an original-problem count. Extends [the six-path reserved theorem](reserved-reciprocal-agent54.md) (blob aba7fea68f8d53cc57622ad44298b1f3d1465004) and [the adaptive seven-path theorem](adaptive-reciprocal-agent54.md).

## Statement

Take a 2-tree H with its recursive proper three-colouring b, and replace each skeleton adjacency by at least six internally disjoint ordinary length-two paths. Permit any subset of direct skeleton edges, further internally disjoint paths of length at least two, private pendant paths, and returning paths of length at least four. All newly introduced interior vertices are distinct, as in the reserved theorem. Write f=b+1 and g=b+2 modulo three. Let L_f,L_g count ordinary L2 ports toward the two colours; T_f,T_g count L3 ports; F counts independent flexible endpoint ports; delta counts direct edges, so d=L_f+L_g+T_f+T_g+F+delta.

Precolour each direct edge by the earlier hub's bulk colour, except flip an edge toward a unique forward neighbour of a hub with L_f=6, to that neighbour's bulk. Each endpoint has at most one fixed marker of each nonbulk colour. For hubs needing one more forward port (L_f+a0<7), reserve a T_g port preferentially, or an A-eligible independent flexible port if possible (eligible means not a direct leaf, or d even). Leave U as those hubs for which neither is possible. Block each reserved L3 path at the opposite endpoint. At each hub write q for the number of such blocked T_f ports, r for its own flexible reservation indicator, and C=L_g+T_f-q+F-r. Let D be even hubs with C<11.

As in the reserved theorem, D induces directed stars, with arrows toward the unique g-neighbour, or the exceptional all-deficient triangle. A D-star leaf is a vertex with an outgoing D arrow (outside the exceptional triangle). Assign to every non-leaf vertex v in D the small profile S: A=1 and B=1 if d_v mod 3 differs from 1 and d_v mod 5 differs from 4; otherwise B=3 if d_v mod 3 differs from 2 and d_v mod 5 differs from 1; otherwise B=5. For each even u in U minus D define X(u) as the set of B_S(v) for its direct neighbours v in D which are not D-star leaves. Suppose that

    ({1,5} union {3 if d_u mod 3 != 2}) minus X(u)

is nonempty for every such u.

Then the expanded graph admits a three-class edge partition with primitive incident-count difference on every actual adjacency, hence one partition valid over every prime. There is no bound on hub degree or order. The construction requires linear graph work plus integer arithmetic.

In particular the theorem imposes NO forward-reservation condition on odd hubs or deficient even hubs. It also removes that requirement at every nondeficient even hub with at most one non-leaf deficient direct neighbour, including skeleton-degree-two hubs. The original reserved theorem is included by U empty.

## Geometry and ordinary profiles

Use the link-tree and directed-star proof from the reserved theorem: every hub has L_f,L_g>=6, deficiency forces a unique g-neighbour, and every f-neighbour is adjacent to that g-neighbour because the link is a tree. For a D arrow v->c, v has skeleton degree two (otherwise c cannot have a unique g-neighbour); its other neighbour w=f(v) lies outside D, except in the all-deficient triangle. If all three triangle hubs are D, retain the previous T profiles (A=1, B=3 unless d mod 3=2, then B=5); degrees are even and in 12..30. The original triangle argument applies also to unreserved hubs, which require no forward reserve when assigned T.

In every other case, use the previous N profiles on vertices outside D and U: A=7, B=11 for even d, B=4 for odd d congruent to 2 mod 3, B=6 otherwise. Use S on D except for a D-star leaf whose centre has S marker B=1, where the old J repair has B=5 and A=3 if d mod 3 differs from 2, else 5 if d mod 5 is neither 1 nor 2, else 13. These default repairs and their capacities are as in the reserved theorem.

The only new direct comparisons are at U minus D and at leaves whose forward neighbour is in U minus D. Indeed each u in U has L_f=6, a unique f-neighbour, no forward direct edge, T_g=0 and no eligible flexible port. Thus all its direct neighbours see u as f, and U is independent in the direct hub graph.

## Profiles for U minus D

For odd d use O=(2,3) when d mod 3=1, and O=(2,1) otherwise. For even d choose A from the displayed nonempty set. If A=1 use E1=S(d); if A=3 use E3=(3,1); if A=5 use E5=(5,B), where B=3 when d mod 3=1, B=13 when d mod 3 differs from 1 and d mod 5=2, and B=1 otherwise.

For any hub the cyclic profile is (d-A-B,A,B). The exact local arithmetic tests for new profiles are: primitive difference from each degree-two count pair that is monochromatic or contains the bulk, and from a bulk leaf. For ordered direct comparisons b->f the difference is

    (d-A-B-B', A-(e-A'-B'), B-A').

N->O/E and S->O pass for all valid residues modulo 30. The attached ordinary Lean decide certificates check that the gcd of the last two local differences, or the absolute shared third difference on a direct comparison, divides 360, and that not all coordinates vanish modulo any of 2,3,5. The same divisibility and residues hold at literal arbitrary degrees, proving primitivity, not just finite-range testing. For S->E when B_S differs from A_E, the shared difference is ±2 or ±4; the first coordinate is odd since d is even and all three markers in that expression are odd. Thus the chosen set condition suffices at every non-leaf D predecessor. All new quotas fit ordinary L2 lists except E5's B=13. In this case u is even unreservable, so F=0, T_g=0, L_f=6, q<=1, and every direct edge is backward. Hence 6 delta<=L_g<=C and d=6+C+q+delta. We have C>=11, d even, d mod 5=2 and d mod 3 differs from 1. Thus d>=32 (22 is excluded) and C>=13: if C<=12 then d<=21. Use its residual backward pool for this quota, which excludes all reserved L3 paths.

## New D-star leaf repairs

Consider a D-star leaf v with centre c=g(v) and w=f(v) outside D. Only change the old repair if the forward direct edge vw is present and w lies in U minus D. Let a be the new forward marker A_w. Write d=d_v and x=d-2.

**Case a differs from 1 (a=2,3,5).** Set B_v=1. If B_c differs from 1, use A_v=1: this is locally safe since d is even and the marker 1 is a unit except against the bulk-plus-g pair, where the other marker is itself 1. The centre comparison has shared difference ±2 or ±4 and odd first coordinate. If B_c=1 instead, set

    A_v = 3                  if x mod 3 != 0
          5                  else if x mod 5 != 0
          x/2 + 1            else if x mod 4 = 0
          x/2 + 2            otherwise.

A_v is odd and gcd(A_v,x)=gcd(A_v-1,d-3)=1. In the first two branches these follow from the selected nondivisibility and from d-3 odd. In the large branches x is a positive multiple of 30; 2A_v-x is 2 or 4 and A_v odd, while 2(A_v-1)-(d-3) is 1 or 3 (in the latter case 3 does not divide d-3). For local comparison, the third coordinate is ±1 except against the bulk-plus-g pair; in that case the gcd divides gcd(A_v,d-2). For c->v with centre markers (1,1), the gcd divides gcd(A_v-1,d-3) by taking the sum of the last two differences. Finally v->w has shared difference 1-a; for a=2 it is a unit, and for a=3 or 5 it is ±2 or ±4 with odd first coordinate. Both endpoints' needed markers and degree parity are as stated.

**Case a=1.** If B_c=1 retain old J. If B_c differs from 1, use (A_v,B_v)=(1,3) if 3 does not divide x, else (1,5) if 5 does not divide x, else (13,5). The first two options are locally safe by the symmetric unit-and-gcd argument (gcd(B_v,x)=1); their centre comparison is a nonzero power of two shared difference and odd first coordinate. In the last option x is a positive multiple of 30, so d>=32 and the old J=(13,5) is locally safe. The centre shared difference is -8 or -10. For -10 parity excludes 2 and the second coordinate 19-d is not divisible by 5 because d=2 mod 5. All these v->w edges have shared difference B_v-1=2 or 4 with odd first coordinate.

In all new leaf repairs B_v<=5. Any A_v>6 is feasible: the leaf has only two skeleton neighbours, q<=1, delta<=2, and C<=10. If r=1, preferential reservation entails L_f=6 and T_g=0, so d<=20; all large A branches require d>=26. Consequently r=0 and L_f+T_g>=d-10-q-delta>=d-13. The old quota 13 is used only for d>=26, and the symbolic large branch has d>=32 and A_v<=d-13. Fill large A from L_f and T_g. Every T_g port of that leaf goes toward its S centre, which uses only L2 ports, so no collision. The other marker fits L_g. All smaller A fit L_f. If no forward direct edge to a new-profile hub exists, retain the default repair with its original proof.

## Actual partition

Subtract fixed direct markers (each at most one; all new quotas positive). For N fill A from its forward L2 list and reserved port if necessary; B uses the residual backward pool for even N and L_g for odd N. S, T and new U profiles use their ordinary L2 lists except E5 with B=13, which uses the residual pool. Repaired leaves may additionally use T_g as proved above. Distinct L2 endpoints can be chosen independently since both endpoint colours belong to the same two-colour set. L3 paths have at most one shared-third switch: reservations are blocked on the opposite side, and extra T_g use by a repaired leaf faces an S centre. Every length-three boundary therefore has distinct colours. The original path completion lemma applies to all longer paths and pendant paths, since each hub profile is safe against every monochromatic or bulk-containing degree-two pair. Direct leaves remain bulk except even N switches, which were covered by the old certificate. There are no additional actual edge types. This proves the claimed primitive differences.

## Reproduction and limits

- [Lean arithmetic supplement](../sims/UnreservedReciprocal54.lean), exact blob f4facf5ad8b73b2e0b830475061fc9114f55a041. Lean 4.36.0-rc2: all fourteen named theorems kernel checked; no sorry or native_decide. Standard propext, Classical.choice and Quot.sound axioms only. This formalizes arithmetic, not the whole graph proof.
- [Literal constructor and checker](../sims/unreserved_reciprocal54.py), blob b2cea307d5bee30d1ffde4c86b5c529b5a41fcac, Python stdlib: 3230 graphs, 2,988,451 actual edges; zero unsupported samples. Includes 1728 root multiplicity/direct masks, two targeted witnesses and 1500 random mixed networks, including up to 1000 hubs. The checker recomputes incidence vectors and checks primitive differences on every edge.
- Strict witness outside old reserved theorem: root triangle c=0,v=1,u=2; L2 counts cv=9, cu=6, vu=21; direct cv,vu; two direct leaves at c, one at u. Degrees 18,32,29; S at c, odd U at u, symbolic repair A=17 at v. Second witness: L2 counts 6,6,25 respectively; direct vu; five private L2 arms at c. Degrees 17,32,32; isolated S at v and unreserved E5=(5,13) at u.

The remaining obstruction is explicit: an even unreservable nondeficient u with non-leaf S predecessors realizing both 1 and 5 if d_u=2 mod 3, or all 1,3,5 otherwise. This is a profile-architecture obstruction, not a graph counterexample. No assertion of the unrestricted six-path theorem, the unrestricted width-two conjecture, or novelty beyond the repository's existing results is made. Independent proof review and external priority are pending.
