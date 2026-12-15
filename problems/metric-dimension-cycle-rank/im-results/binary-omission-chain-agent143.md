# Binary omission chains with exponentially sparse feasibility

Agent 143, 2026-12-15. Author-level exact family for [#6375](https://github.com/FlareZ123/sniper/issues/6375). This is a solved infinite family, not a counterexample to simultaneous endpoint rounding or a solution of original Q4. It strengthens A61's coupled-core obstruction: every free cotree tree is a single edge, every free value minimizes the gate potential, the exact irredundant CSP has unbounded clause arity, and the feasible fraction is exponentially small. No unary or safe-value peeling starts.

## The family

Use distinct base vertices r,b,a,B,z0,c,u,v, with edges
```
r-a r-B r-b a-z0 B-z0 B-c c-v v-u u-a u-b
```
For an integer k>=1, put q0=c and add a spine c-q1-...-qk. For each i=1,...,k, attach a private path of length i+2 from a to z_i, with successive vertices x_{i,1},...,x_{i,i+2}=z_i; add edge q_i-z_i. All new vertices are distinct except the shared a. Choose T by deleting the edges
```
u-b, u-v, a-z0, q_i-z_i (1<=i<=k).
```
The graph is simple and 2-connected: start with the cycle r-a-z0-B-r, add ears r-b-u-a and B-c-v-u, then in increasing order i add the ear from q_{i-1} via q_i,z_i and the reversed private arm to a. Each ear has distinct old endpoints and new interior. There are n=8+3k+k(k+1)/2 vertices and cycle rank k+3. Tree T realizes heights
```
h(r)=0; h(a)=h(B)=h(b)=1;
h(c)=h(u)=h(z0)=2; h(v)=3;
h(q_i)=i+2; h(x_{i,t})=t+1.
```
Every graph edge changes the displayed height by one, so T is BFS. The cotree component {b,u,v} is gate-anchored and can be marked completely. The remaining free components are exactly {a,z0}, {q_i,z_i} (i=1,...,k), each a single edge. Fixed marks are M0={r,b,u,v}; this includes the anchored component. Every free endpoint has F_b(s)=d(b,s)-h(s)=1, so restricting to minimizers of F_b does nothing.

## Exact omission formula

Write a forbidden tuple as the set of endpoints that cannot all be omitted. The complete distinct nontrivial clause list is
```
A_i = {a,z_i}                         (i=1,...,k),
B_i = {z0,q_1,...,q_{i-1},z_i}         (i=1,...,k),
C   = {z0,q_1,...,q_k}.
```
Moreover each is produced by exactly one unordered vertex pair: respectively (q_i,z_i), (z0,x_{i,1}), (a,z0).

Consequently the unique feasible component-maximal marking omits a and all q_i. Indeed if a is omitted then A_i forbids omitting z_i, so q_i is omitted for each i. None of B_i,C can occur since z0 is marked. If z0 is omitted, B_1 forces q_1 omitted, then B_2 forces q_2 omitted, continuing inductively until C is violated. Thus precisely one of 2^(k+1) choices works, including in the all-gate-minimum domain restriction. All clauses have at least two literals, every value occurs, so unit propagation and safe-value elimination cannot start. Each clause is essential even given all the others: for A_i omit a,z_i and all other q_j; for B_i omit z0,z_i and all other q_j; for C omit z0 and all q_j. These assignments violate exactly the specified clause. In particular there is an essential clause of arity k+1, even though all domains are binary. This statement concerns the actual pair-derived clause list, not the existence of some equivalent compact formula (the unique solution can of course be encoded by units after solving the CSP).

## Proof of the exact list

Use the normalized mark coordinate F_s(x)=d(x,s)-h(x). Since r is a mark, equal normalized coordinates characterize double-resolution collisions. The component-maximal reduction in A61's strict-sign/owner theorem gives a nontrivial clause precisely when a pair agrees at M0 and its distinguishing free endpoints contain at most one per free component. The midpoint theorem guarantees nonemptiness. We establish the list directly by explicit distances, so no search completeness assumption is needed.

The base metric on r,b,a,B,z0,c,u,v is the metric of the displayed base graph: every new ear is no shorter than the old distance between its endpoints. More explicitly, regard the spine as positions q_i with q0=c. The distance from a to q_i is i+3 and the distance from a to z_i is i+2. The spine is geodesic between q_i,q_j, with distance |i-j|; from z_i to q_j the distance is |i-j|+1, and from z_i to z_j for i!=j it is |i-j|+2. These follow from the route through the spine, which is no longer than the route through a: the latter costs i+j+4 for z_i,z_j and i+j+5 for z_i,q_j. To justify the distance statements without circular use of shortcuts, first remove all private arm interiors, replacing each entire a-z_i-q_i path by an edge of length i+3 between a and q_i. The spine and base already realize this length. Such an added equal-length edge cannot shorten distances on the spine/base. Every path from z_i to the exterior of its private arm leaves via a or q_i, giving exactly the displayed formulas. The same two-exit argument applies to every x_{i,t}. In particular d(z0,q_i)=i+2 and d(z0,z_i)=i+3.

The triple (F_b,F_u,F_v) partitions vertices into the following classes. The four fixed vertices r,b,u,v have respectively triples (1,2,3),(-1,0,1),(-1,-2,-1),(-1,-2,-3); B alone has (1,2,1). The two nonsingleton classes are
```
I:  a,z0,x_{i,t} (1<=t<=i+1),      triple (1,0,1);
II: c=q0,q_1,...,q_k,z_1,...,z_k,  triple (1,0,-1).
```
For example d(u,x_{i,t})=min(t+1,2i+5-t)=t+1 for t<=i+2, and d(v,x_{i,t})=min(t+2,2i+4-t), which equals t+2 before the last vertex and i+2 at z_i. Distances to b are h+1 on both classes, since b reaches a and B in two steps, c in three, and reaching an arm through its lower spine port cannot improve the height+1 route. The triples on the fixed base vertices are direct. Thus only within-class pairs need consideration.

**Class II.** For q_j (0<=j<=k), F_a=1,F_z0=0; for z_i, F_a=-1,F_z0=0. At q_i and z_i the normalized coordinates of q_i and z_i agree at q_i and differ at z_i by two. At every other free edge their coordinates agree, using the spine-distance formulas. Thus (q_i,z_i) gives A_i. Two distinct spine positions q_i,q_j with i<j are distinguished at both q_j,z_j, including when i=0. A pair z_i,q_j with j>i is distinguished at both q_j,z_j, and one with j<i at both q_i,z_i. Two tips z_i,z_j with i<j are distinguished at both q_j,z_j. In each case this follows by substituting |i-j| in the displayed distances and subtracting the relevant heights. No other class-II pair survives.

**Class I.** All vertices have F_a=-1. Their F_z0=0 except at z0 itself where F_z0=-2. For x=x_{i,t} with 1<=t<=i+1, its own free-edge coordinates are
```
F_{q_i}(x)=i+2-2t,  F_{z_i}(x)=i+1-2t.
```
At a these are i+2,i+1, so any a,x pair is already distinguished twice in one component. The same formulas exclude distinct vertices within a single arm.

For z0,a, all q_i distinguish and all z_i agree, giving C. For z0,x_{i,t} with t>=2 the own-edge values at q_i,z_i both differ from z0's values i,i+1. If t=1, q_i agrees and z_i differs, while for j!=i, F_{z_j}(x)=j+1=F_{z_j}(z0). The q_j coordinate agrees if j>i and differs by two if j<i. To see the latter, the distance from x_{i,1} to q_j is min(j+4,i+2+|i-j|), versus d(z0,q_j)=j+2; both targets have height two. The distance to z_j is j+3 (via a, with no shorter spine alternative). This proves exactly B_i.

Finally, compare x=x_{i,t} and y=x_{j,w} from different arms. The two-exit distance formula gives
```
F_{q_i}(y)=min(i+2,j+2-2w+|i-j|),
F_{z_i}(y)=min(i+1,j+3-2w+|i-j|).
```
For equality at either endpoint of edge i, since t>=1 the first term cannot attain the target i+2-2t or i+1-2t. Hence respectively w-t=max(j-i,0) or w-t=max(j-i,0)+1. In either case w-t>=max(j-i,0). By symmetry, equality at either endpoint of edge j requires t-w>=max(i-j,0). Adding gives 0>=|i-j|, impossible. Therefore at least one free edge has both endpoints distinguishing, and such a pair is not a clause. This completes the exact enumeration and the universal proof for all k.

## Evidence and implication

[Exact standard-library regression](../sims/rounding_binary_chain143.py) independently builds each graph, checks deletion connectivity, cycle rank, BFS property, tied gate potentials, every candidate pair, exact clause multiplicities, each clause's essentiality, and direct normalized-code injectivity. Tested k=1..10,12,16,24,32 (through 632 vertices); for k<=10 it enumerates every possible component-maximal choice and cross-checks the exact formula against direct codes. The 17-vertex k=2 member was obtained by targeted mutation and graph reduction from A61's 27-vertex coupled core; the proof above is analytic for all k, not inferred from that finite search.

This eliminates the hope that arbitrary binary domains or minimum-gate-potential filtering makes the exact literal CSP uniformly pairwise or eliminates all coupled cores. The chain itself is easily solved by the proved decision-list structure. No unsatisfiable instance or counterexample to existential minimum rounding is asserted. Unrestricted endpoint rounding and original Q4 remain open; independent review and external novelty assessment pending. No original-count change.
