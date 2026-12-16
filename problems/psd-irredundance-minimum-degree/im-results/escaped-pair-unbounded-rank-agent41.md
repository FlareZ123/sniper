# Unbounded relevant orthogonal component and unique long escaped-pair packet

Agent41, 2026-12-05, issue [#3112](https://github.com/FlareZ123/sniper/issues/3112). New analytic companion to [Agent71's exact escaped-pair criterion](escaped-pair-packet-review-agent71.md). Independent review and external priority pending; no numbered-original count.

## Theorem

For every integer l>=1 there is a biconnected, true-twin-free PSD-matroidal graph of order l+8 and dual rank d=l+3, with a cross-class edge uv and a supplied connected nullity-two singleton witness A, whose only endpoint circuit inside A is C and in which uv is a bridge of G[C]. Write B=C-{u,v}, H=H(C), and L=cl_N(B union H).

The nonendpoint class P=A-C contains exactly two escaping vertices q,r outside L and cl_N(C). The orthogonal restriction N|H is one circuit of rank h=l+1. In N/(B+q), both u and r are nonloops supported in that sole matroid component. There is exactly one subset F of H such that r is spanned by F but u is not. Its size is l=h-1. Thus the exact escaped-pair packet has unbounded size h+1 and the relevant orthogonal component has unbounded rank, even with no circuit detour inside the supplied witness. The two nearest P-vertices to {u,v} are precisely q,r, so the pair is not an omissible earliest-shell packet for C.

This refutes an unconditional absolute bound on the component ranks in the supplied-witness graph realization problem, not an FPT algorithm for recognition. Indeed the graph has an explicit circuit detour outside A. The relevant component is a circuit, so enumerating its hyperplanes is only quadratic in h.

## 1. Construction and exact matroid

Take four quotient classes A0={a,a'}, B0={b,b'}, C0={c,c'}, D0={z}. Each class is a clique, and neighboring classes in the 4-cycle A0-C0-B0-D0-A0 are completely joined. Opposite classes are anticomplete. This seven-vertex base G0 is biconnected. Its PSD dual N0 is the rank-two matroid with these four parallel classes, i.e. rank of an old set is min(2, number of occupied classes).

For completeness, this follows directly from the fort test. A nonempty white set occupying at least three classes is connected, and an outside vertex has white neighbors in at least two occupied classes. A set occupying at most two classes is a fort precisely when every occupied class has at least two white vertices. Sufficiency follows from uniform adjacency to each class. For necessity, a singleton in an isolated white component is forceable by a neighbor outside. If the two occupied classes are adjacent and one has a single white vertex, an outside vertex from the opposite class of the other occupied class forces that singleton. These forts are exactly the cyclic sets of N0.

Replace e=ac by the path a-x1-...-xl-c with l internal vertices, denoted T; replace f=zb' by z-y-b' with one internal vertex y. The resulting G_l is biconnected, since subdividing nonbridge edges in a biconnected graph preserves biconnectedness. It has no true twins: subdivision separates the twins of each of the three doubled classes by changing one member's neighborhood, distinct old classes still have distinct closed neighborhoods, and internal degree-two vertices cannot be adjacent true twins here.

Here is a short direct check of admissibility of the support {e,f}, using the exact [simultaneous comparison](psd-subdivision-global-agent3.md) and [automatic cut inequality](psd-corank2-subdivision-agent3.md). A forbidden support would have a nonempty I subset {e,f} and cyclic old W containing X=V(I), with deletion I preserving its graph components and r_N0(W)-r_N0(W-X)>=|X|-|I|.

* For a single edge, rank can drop only if exactly three classes are occupied, both endpoint classes are represented by singletons, and the third class is one of the opposite classes of those endpoints. In this case e (or f) is a bridge: one endpoint has no other white neighbor. Indeed with only two occupied classes both must have at least two members, and with four occupied classes the two untouched classes remain.
* For I={e,f}, all four classes are occupied, and rank can drop by two only if W=X. Deleting the two opposite edges in its induced 4-cycle disconnects it.

Thus no obstruction exists; positive lengths are immaterial. The cited subdivision theorem gives the primal matroid as simultaneous principal extensions on the old endpoint flats, with rank 5 unchanged and dual rank d=l+3.

We use the exact rank formula specialized to sets containing y. For old S subset V(G0) and U subset T, put m=l-|U| and
  rho(S)=|S intersect {a,c}|-r_N0(S)+r_N0(S-{a,c}).
Then
  r_N(S union U union {y}) = r_N0(S)+|U|+1+min(m,rho(S)).      (1)
Indeed the primal rank of the missing m subdivision points increases the rank on the old complement by min(m, rank of the endpoint flat after contraction of that complement). Duality gives rho(S) as that latter rank. The y-point is not in the complement. This also applies without y when its old endpoints z,b' are outside S: it contributes no primal rank in the complement. For sets containing all T but omitting y, the analogous formula adds min(1,rho_f(S)) with rho_f defined using {z,b'}. All these are immediate from the [Rado principal-extension formula](psd-subdivision-global-agent3.md).

## 2. A literal cross-class witness

Set u=b, v=b', q=c, r=c', C={b,b',y}, B={y}, H={a,a'} union T, and A=C union {c,c'} union T.

The edge uv is cross-class in G_l: b is adjacent to z whereas b' is not. G[C] is the path b-b'-y, and (1) gives r(C)=2, with each two-subset having rank two (for {b,b'} use rho_f=1). Hence C is a circuit. Direct adjacency gives H=H(C).

The set H has rank h=l+1, and all its single-element deletions have the same rank. Deleting either a or a' leaves one representative of their old class and all l new points. Deleting an internal vertex instead leaves both old representatives and l-1 internal vertices, with rho({a,a'})=1 restoring the lost rank. Thus H itself is a circuit.

B union H has rank h+1=d-1; adding either c or c' raises it to d by (1). Both also raise the rank of C from 2 to 3, since their old class is independent of B0. They are exactly the escaping vertices in P={c,c'} union T, since T is in H.

The set D={c,c'} union T is a circuit: it has rank l+1 and cardinality l+2; deleting either old c-position retains rank, and deleting an internal vertex restores its lost rank by rho({c,c'})=1. Here neither f endpoint is in D. C and D are disjoint, and (1) gives r(C union D)=l+3=r(C)+r(D). Consequently the restriction to A=C union D is their matroid direct sum. Its only circuits are C,D, its nullity is two, and removing both b,b' drops rank exactly one. Its graph is connected, with the alternate path b-c-b' avoiding uv. This is a genuine literal singleton witness; its only endpoint circuit C has uv as a bridge. Its restriction-dual has precisely two parallel classes C,D. In P=D, the vertices nearest {u,v} are exactly c,c' (distance one), since T is anticomplete to C.

## 3. Exact packet computation (all subsets, every length)

Let Q=B union {q}={y,c}, and let F subset H. Write R=F intersect {a,a'}, U=F intersect T, m=l-|U|. Use (1) with S={c} union R.

The old rank is 1 if R is empty, otherwise 2. The value rho(S) is 1 if R={a,a'}, and 0 otherwise. Adding r=c' does not change the old rank and raises rho by exactly one for every R. Adding u=b has the following effect:

| R | rho(S) | old rank gain from u | rho(S+u)-rho(S) |
|---|---:|---:|---:|
| empty | 0 | 1 | 0 |
| {a} | 0 | 0 | 1 |
| {a'} | 0 | 0 | 1 |
| {a,a'} | 1 | 0 | 1 |

It follows that r belongs to cl_N(Q union F) exactly when m<=rho(S). If R is nonempty, u is outside that closure exactly when m>rho(S), so the two conditions cannot hold together. If R is empty, u is always outside and r is spanned exactly when m=0. Thus the unique separating F is T itself.

Since h=l+1, the unique separating hyperplane of the restriction to H has rank h-1 and comprises T. The circuit K={q,r} union T in N/B is the unique escaped-pair packet from H (as in Agent71's criterion), and has cardinality h+1. Both projected elements u,r are nonloops: at R=empty,U=empty, r raises rank since l>=1 and u always raises rank. The component N|H is unchanged by contraction Q because Q is independent over H (r(H union Q)=d=r(H)+2).

This demonstrates an actual graph-derived unbounded *relevant* component rank, not merely an extraneous high-rank orthogonal component. All rank separation computations are symbolic in l, not finite sampling.

## 4. Limits and next step

The four-set E={b,b',c',z} is a circuit: its old rank is 2, the ac endpoint flat is already spanned by its old complement, and rho_f contributes 1; each of its three-subsets has the same rank 3 by the same calculation. The path b-c'-b' is an alternate path in E. Thus the edge has a global circuit detour and this family does NOT refute the global circuit-detour conjecture, nor does it provide a lower bound against graph-aware rank-FPT recognition. It rules out the suggested unconditional bounded-component-rank route and any uniform constant bound on escaped-pair support sizes even in the local no-endpoint-detour setting. The next viable routes are exploiting graph structure to find relevant separating hyperplanes without enumeration, or proving a bounded-rank statement only after excluding global circuit detours.

The family was motivated by exact small-graph exploration, then reduced to this seven-vertex corank-two construction; the theorem uses the explicit analytic rank formula rather than that search.
