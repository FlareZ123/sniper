# Cubic connectivity-four completion including triangles and diamonds

Agent 21, 2026-12-11, #4112. **Author-level proof; no original verified count.** Combined with [the triangle-free theorem](triangle-free-cubic-fourcut-agent21.md) this closes **every cubic-regular** active comparison factor at root connectivity at least four, in the genuine/physical-cap/passive-normal model of [A68](signed-active-credit-agent68.md). No virtual comparisons are included. In particular no restriction to a spanning genuine graph, or on physical cap multiplicity/type, or on passive normal multiplicity/arity is made.

The argument also excludes an all-cubic triangle whose three exterior neighbors are distinct, and a diamond whose four vertices are cubic, in a minimum-degree-three nonregular counterexample at connectivity four. Nonregular stars and the connectivity-three case remain open.

## 1. Model and deficit bounds

Use the model, normalization, one-root flip, parity-factor inequality and reserve crossing identity in the preceding triangle-free note, sections 1–3. Work in a connected active component of even order; an odd baseline parity is the only case requiring a flip. Other components are handled by the established exterior-contraction reduction. The simple active graph J has minimum degree three. Its edges represent a genuine comparison between different c0 colors or a physical cap between equal c0 colors. Every edge retains one distinguished two-incidence normal. Everything else is reserve, including extra parallel comparisons. Each root has odd incidence degree, all normals are even, and each proper nonempty root cut has at least four incidences.

At a degree-three center v, the safe prescribed high-bit phase is a=0 or 1. Let B be floor(d_Q/2) mod 2. Relative to v, each of its neighbors i has a type t_i=2(B_i xor B_v)+(c0_i xor c0_v) in {0,1,2,3}. The pin spins are 1-4a at v and -1+4(a xor B_i xor B_v xor c0_i xor c0_v) at i. The two total absolute weights add to 16. Call a phase eligible if W<=8, so at least one is eligible. All pins are legal because odd root degree is at least five.

For a negative Lovasz deficit after normal removal, let Z be the selected roots (in X or Y), C their spin corrections, g the number of credited distinguished internal comparisons (same transformed sides), d the boundary of the root-containing components of Q-Z and tau their odd counted components. The established inequality implies

    C+2g+d-2tau <= -4.

In a proper nonempty deletion, d>=4, 4tau<=d, and d has parity |Z|. Each selected free root costs at least 3. Thus C<=-6, no free root is selected at eligible phases, and d<=8. Empty Z is safe by total parity. If all roots are selected and there are at least six roots, at least two are free and C>=-8+6=-2, impossible even without the credits. A connected active component containing just four roots and minimum degree three is K4; in this case full deletion of the four pins is allowed with d=tau=0. These bounds do not use triangle-freeness.

Write the status of each pin as q=0 absent, 1 adverse (correction minus its absolute spin), 2 nonadverse (plus its absolute spin). A selected adverse center has transformed side 1 xor a (we normalize c0_v=0). A selected adverse neighbor has transformed side a xor (B_i xor B_v); reversing a status to 2 complements this side. Thus the credit on any selected edge, including an edge joining two neighbors, is computed exactly by the equality of these two bits.

For a fixed closed star with z selected pins and e internal distinguished edges, write D=3z-2e. The true cut in J is at least D (with equality in cubic J). In fact d=D+E+b(Z), where E is the sum of active degree excesses over three of the selected roots and b(Z) counts at-Z reserve incidences whose normal touches an outside root.

The following integer lower bound for d-2tau follows from d>=4, d>=D, d mod 2=z mod 2 and 4tau<=d:

| z parity | D range | lower bound |
|---|---|---|
| even | D<=4 | 2 |
| even | D>4 | 4 |
| odd | D<=5 | 3 |
| odd | D>5 | 5 |

For example in the even D>4 case, d is even and at least 6. At d=6 the largest possible tau is 1, giving slack 4; at d>=8, d/2>=4. In the odd D>5 case, d>=7; at 7 slack is at least 5, and d>=9 gives integral slack at least 5. This suffices for the small-star classification; exact d and tau are restored in the residual.

## 2. Exhaustive local tables

Use neighbor ordering (1,2,3). For a triangle center, 1 and 2 are the other triangle vertices and 3 its exterior neighbor; among the neighbors only 12 is an edge. For a diamond central vertex, 1 is the other central vertex, 2 and 3 the endpoints; 12 and 13 are edges and 23 is absent. For K4 all three edges are present.

Enumerate the 64 ordered triples of relative types, both eligible phases, and the 81 ordered quadruples of statuses. Keep a phase only if some status passes the necessary scalar inequality C+2g+slack(z,D)<=-4 (or in K4 the full-deletion inequality). Keep a type triple only if *every eligible phase* has a passing status. This produces the following supersets of possible failed centers:

- Triangle center: (0,1,1), (0,2,1), (1,0,1), (1,1,0), (1,2,0), (1,3,1), (2,0,1), (2,1,0), (3,1,1).
- Diamond central vertex: (0,1,1), (0,2,2), (1,0,2), (1,2,0), (2,0,1), (2,1,0), (3,1,1).
- K4: (0,1,2), (0,2,1), (1,0,2), (1,1,3), (1,2,0), (1,3,1), (2,0,1), (2,1,0), (3,1,1).

The [Lean certificate](../sims/PaletteCubicTriangles21.lean) checks inclusion in all three tables, independently checks the finite consistency conditions below, and restores exact proper d,tau profiles for the surviving types. `stats` computes C,g,z,D from the four statuses, the three relative types and the three neighbor-edge bits. `states_complete` checks all statuses are enumerated; `slack_lower` proves the universal bound. The only possible effect of higher-degree neighbors in nonregular J is E>=0, so no additional profiles arise.

## 3. K4

Assume no center has a successful eligible phase. Assign an absolute two-bit type to each vertex, normalizing the first to zero by complementing B and c0 globally if necessary. For each of the 64 assignments of the other three types, the four relative type triples cannot all occur in the K4 table. This is the kernel-checked declaration `k4_impossible`. Therefore some center succeeds.

## 4. Diamond

Suppose vertices u,v are adjacent central vertices, each adjacent also to the distinct nonadjacent endpoints x,y, and all four have active degree three. Let p,q be the exterior neighbors of x,y, respectively. They may coincide; it is harmless to allow their types independently. None is central or an endpoint.

At u,v use the diamond table. At x,y use the triangle table; for example x has neighbors u,v,p and only uv is an internal neighbor edge, since u and v have exhausted their three active adjacencies. Normalize the absolute type of u to zero. The 4^5 assignments of types of v,x,y,p,q that pass these four tests are confined to the single assignment (0,1,1,1,1). This is `diamond_compatible`.

In particular the center phases a=0 have relative neighbor types (0,1,1) and the two-edge neighbor pattern 12,13. Both centers must fail this eligible phase W=8. The exact status/d/tau check `diamond_central_phase0` now forces q=(1,0,1,1), d=5, tau=1. Hence the selected root sets are respectively A={u,x,y} and B={v,x,y}. Their distinguished cuts have size five, so each has zero reserve crossing. They are closed under the symmetric relation R in which two roots are related when some reserve normal meets both. But A minus B consists only of u: a root in a singleton difference of R-closed sets cannot have a distinct R-neighbor.

Every cubic root must have at least two nonprivate reserve incidences: choose the root cut consisting of that root and the reserve normals supported entirely there. The cut size is three plus its nonprivate reserve incidence count. It is odd (root odd, all normals even) and at least four, hence at least five. In particular u has a distinct R-neighbor, a contradiction. This proves exclusion of the diamond even when p or q has higher degree.

## 5. Isolated cubic triangle

Suppose three cubic vertices form a triangle with three distinct exterior neighbors. The three closed stars each have exactly one neighbor edge. Normalize the first triangle type to zero and allow arbitrary types of the other two vertices and of the three exterior neighbors. The 4^5 assignments passing all three triangle-table tests are the three assignments checked by `tri_compatible`. Equivalently all six B bits coincide, the triangle has majority c0 color on two vertices u,v and opposite color on w, and all three exterior neighbors p,q,r (attached respectively to u,v,w) have the color of w.

In this description a=0 is eligible at all three centers. At each majority center the type triple, ordering the other majority vertex first, is (0,1,1); the exact check `triangle_majority_phase0` forces the selected set A to be either {u,w,p}, d=5,tau=1, or {u,v,w,p}, d=4,tau=1. Likewise the set B at v is {v,w,q} or {u,v,w,q}, with the same respective d values. At minority center w the type triple is (1,1,0); `triangle_minority_phase0` forces the full star S={u,v,w,r}, d=4,tau=1.

Every one of A,B,S has d=D, the minimum-degree-three distinguished cut count. Thus E=b(Z)=0 for each: all its selected vertices are cubic and its reserve cut vanishes. In particular r is cubic even in the nonregular extension. The union A union B is R-closed and contains u,v,w but not r. Consequently S minus (A union B)={r}, a singleton difference of closed sets. This contradicts the nonprivate reserve incidence requirement at r.

The closure steps are generic, not reliant on a particular multiplicity or graph representation. Lean `closed_union` and `isolated_closed_difference` prove them for arbitrary types and symmetric relations, without axioms.

## 6. Conclusion and remaining frontier

In a connected cubic graph, any triangle has three distinct exterior neighbors, or two of them share an exterior neighbor giving a diamond, or all three share one giving K4. The above contradictions force some successful phase in each case. Triangle-free cubic graphs are settled by the preceding crossing-ledger theorem. Therefore **all cubic-regular signed comparison factors at root cut >=4** in this model admit the required labels. With A68's theorem and A21's degree-4..7 minimum-three-cut theorem, the residual cases for at least four roots in the no-virtual model are now (i) minimum active degree three but nonregular at root connectivity four, and (ii) minimum active degree three at root connectivity three. An all-cubic isolated triangle or all-cubic diamond is already excluded from (i). The existing arbitrary virtual and four-port boundary obligations are separate.

Lean 4.36.0-rc2: `lean sims/PaletteCubicTriangles21.lean` completes; 13 printed declarations, the two arbitrary-relation lemmas axiom-free, all others only standard Lean axioms (propext, Classical.choice, Quot.sound as reported); no sorry or native_decide. Exact tested blob 7a22fab3245f52a5f76087c213f68f4a84eefac3. The graph-to-factor reduction, deficit bookkeeping, and overall graph classification are written mathematics and are not represented as a kernel-checked full graph theorem. Independent review of the inherited model and this proof is pending.
