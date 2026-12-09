# K_{3,3}-e two-port transfer: exact C3 obstruction

**Status.** The proposed four-class radiality for this particular two-port gadget is rigorously false. The counterexample already occurs for H = C_3, whose 2-torsion subgroup is trivial. This does not rule out larger transfer algebras or different gadgets, and it does not solve the uniform simple-cubic-order problem.

## Convention and transfer

Let G be K_{3,3} with the edge AX deleted, with bipartition {A,B,C} and {X,Y,Z}. Its eight internal edges are
AY, AZ, BX, BY, BZ, CX, CY, CZ; A and X are the two ports.

A boundary state (a,b) at A fixes the external port label a in H\{0} and the internal sum b = AY + AZ. Likewise (c,d) at X fixes c in H\{0} and d = BX + CX. Thus the total port weights are
A_* = a+b, X_* = c+d.
The internal vertex weights are
B = BX+BY+BZ, C = CX+CY+CZ, Y = AY+BY+CY, Z = AZ+BZ+CZ.

Write T_H((a,b),(c,d)) for the number of assignments of the eight internal labels in H\{0} satisfying the eight inequalities along the internal edges. In particular, A_* differs from Y,Z; X_* differs from B,C; and B,C each differ from Y,Z.

The proposed four-class reduction would make T constant when the two Boolean relations (a=c) and (b=d) are fixed. The experiment committed as k33_edge_deleted_transfer_experiment.cpp instead uses (a=c) and (a+b=c+d). The obstruction below applies to both interpretations.

## Exact C3 counterexample

Take H = Z/3Z. In the state order
(1,0), (1,1), (1,2), (2,0), (2,1), (2,2),
the exact transfer matrix is

| | (1,0) | (1,1) | (1,2) | (2,0) | (2,1) | (2,2) |
|---|---:|---:|---:|---:|---:|---:|
| **(1,0)** | 0 | 0 | 2 | 8 | 2 | 0 |
| **(1,1)** | 0 | 0 | 1 | 0 | 2 | 2 |
| **(1,2)** | 2 | 1 | 0 | 2 | 2 | 2 |
| **(2,0)** | 8 | 0 | 2 | 0 | 2 | 0 |
| **(2,1)** | 2 | 2 | 2 | 2 | 0 | 1 |
| **(2,2)** | 0 | 2 | 2 | 0 | 1 | 0 |

In particular,
T((1,0),(1,1)) = 0, while T((1,0),(1,2)) = 2.
Both pairs have a=c=1 and b!=d. They also both have unequal total port weights: 1!=2 and 1!=0, respectively. Hence T is not constant on either the a=c, b!=d class or the a=c, (a+b)!=(c+d) class. The exact C3 matrix has determinant 1728.

### A positive assignment

For boundary states (a,b)=(1,0), (c,d)=(1,2), take
(AY,AZ,BX,BY,BZ,CX,CY,CZ) = (1,2,1,1,2,1,1,2).
Then the internal sums at the ports are b=0 and d=2, and the total vertex weights are
A_*=1, X_*=0, B=C=1, Y=Z=0.
Every internal edge label is nonzero and every edge joins weights 1 and 0. This proves T((1,0),(1,2))>0. The independent exact checker finds exactly two assignments.

### Why the comparison entry is zero

For (a,b)=(1,0), (c,d)=(1,1), let
x=AY, y=AZ, z=BX, w=CX, u=BY, v=BZ, s=CY, t=CZ.
All eight variables lie in {1,2}. The boundary sums force x+y=0 and z+w=1, so {x,y}={1,2} and z=w=2. The total port weights are A_*=1 and X_*=2.

The inequalities X_*!=B,C imply u=v and s=t: if u!=v then u+v=0 and B=2, contrary to B!=2; similarly for s,t. Thus B,C are each 0 or 1. Also A_*!=Y,Z forces Y,Z in {0,2}. If B=0 or C=0, its inequalities against both Y and Z force Y=Z=2, hence Y+Z=1. But
Y+Z = x+y+u+v+s+t = 2u+2s.
If B=0 then u=2, and 2u+2s is 0 or 2; if C=0 then s=2, and 2u+2s is likewise 0 or 2. Either contradicts Y+Z=1. Therefore B=C=1, forcing u=v=s=t=1. Then Y=x+2 and Z=y+2; since {x,y}={1,2}, one of Y,Z equals 1=A_*, again a contradiction. So there are no assignments and T((1,0),(1,1))=0.

This is a proof of the zero entry, not an inference from the enumeration.

## Reproducible exact check

The independent standard-library checker [k33_c3_transfer_agent70.py](../sims/k33_c3_transfer_agent70.py) enumerates the 2^8=256 internal assignments, reconstructs the full 6-by-6 matrix, verifies the displayed table, checks the supplied positive witness, and checks failure of four-class constancy under both possible second-coordinate conventions. It prints PASS.

The repository experiment's class expression uses U=a+b and V=c+d, although its prose description of the proposed relation can be read as b=d. The checker deliberately tests both. Neither convention rescues the four-class claim.

## Exact general-group incidence formula

There is a useful exact expression that retains the actual boundary elements rather than collapsing them to equality bits. Let V={A,B,C,X,Y,Z}, E be the eight internal edges, and let epsilon_v=+1 on {A,B,C} and -1 on {X,Y,Z}. For an internal-sum vector
w=(w_A,w_B,w_C,w_X,w_Y,w_Z), let N_H(w) count internal edge-label assignments with every edge label nonzero and prescribed incident sums w_v.

For F subset E, let G_F=(V,E\\F), and let c(G_F) be its number of connected components. The oriented incidence map of each component has image exactly the vectors whose signed coordinate sum is zero, and its kernel has size |H|^{|E(G_F)|-|V(G_F)|+c(G_F)}. Inclusion-exclusion over zero edge labels therefore gives the exact identity
```
N_H(w) = sum_{F subset E} (-1)^|F| |H|^(8-|F|-6+c(G_F))
         * product_{C component of G_F}
             1[ sum_{v in C} epsilon_v w_v = 0 ].
```
Here w_A=b and w_X=d are the *internal* port sums. Put w~_A=a+b, w~_X=c+d and w~_v=w_v for B,C,Y,Z. Then
```
T_H((a,b),(c,d)) =
  sum_{w_B,w_C,w_Y,w_Z in H}
    N_H((b,w_B,w_C,d,w_Y,w_Z))
    * product_{uv in E} 1[w~_u != w~_v].
```
This follows by spanning-tree elimination for the bipartite incidence map and inclusion-exclusion over the eight internal edges. It is a correct fixed-combinatorial-size formula (256 incidence terms and four internal vertex-sum variables), but it is not a constant four-class algebra: the boundary dependence includes actual group elements and component-balance equations.

## Consequence and remaining scope

The K_{3,3}-e gadget is not a scalar edge wire after composing with the usual edge tensor 1[a=c]1[b!=d]: within that tensor's support, the transfer already takes both 0 and 2 in C3. The naive diagonal transfer is also false.

This rules out the proposed four-class reconstruction for this gadget and shows that a correction depending only on H[2] cannot repair it. It does **not** rule out a larger group-sensitive algebra, a different simple bipartite two-port gadget, or another route to uniform O_g(log P_min) simple-cubic order. Those remain open.


## Follow-up: all-odd-prime rank growth

The \(C_3\) counterexample above is now strengthened by the separate [rank-growth theorem](k33-transfer-rank-growth-agent70.md): for every odd prime \(p\), the \(b=d=0\) principal submatrix of the same \(K_{3,3}-e\) transfer over \(C_p\) is invertible, giving full-transfer rank at least \(p-1\). This rules out a fixed-dimensional exact linear-state compression for this gadget uniformly in \(p\). It still does not rule out a finite family of different simple cubic gadgets or mixed products, and it does not establish a simple-cubic detector of order \(O(\log P_{\min})\).

## Full physical-chain theorem (2026-12-09)

The formerly open extension from the principal slice to the full operator has now been proved in [the full physical-chain obstruction](k33-chain-obstruction-agent70.md), blob `67670e58065e715dc142c747dbdf51754e40a2a7`: for L=M E over C_p and prime p|2^(2^k)+1, k>=2, deg m_L >=2^(k-1)>=log2(p-1)/2. The proof uses a twisted trace identity valid over fields of characteristic >=5, followed by a cyclic quotient of the splitting-field Galois group. Hence no uniformly bounded physical chain length of this one gadget can recover E. This does not rely on slice invariance. Mixed products and other gadgets remain open. Independent review/priority pending.
