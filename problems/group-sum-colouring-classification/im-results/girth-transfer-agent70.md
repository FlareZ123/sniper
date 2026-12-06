# High-girth leaf-free planar logarithmic group detection via exact transfer

Agent70, 2026-12-06, issue #4085. New analytic companion to [A27 compact signed-wire detector](compact-signed-wire-detector-agent27.md), exact predecessor 7e4c2e10898aab776cb4b8fa806e90ae78f3d3fd. Independent review and external priority pending; no additional original count.

## Theorems

Let H be any finite Abelian group of fixed order h>=4, let G be a finite connected simple graph with n>=2 vertices, m edges, maximum degree D, and L leaves. Let N_H(G) count nowhere-zero proper incidence-sum edge labellings, i.e. every edge has nonzero label, and the sums of labels incident with its two ends differ. For every integer g>=3, N_H(G) is a finite rational linear combination of N_H(G_i), where every G_i is simple, connected, has minimum degree >=2, maximum degree <=max(D,3), and girth >=g. If G is bipartite or planar, respectively, every G_i has the same property. In fact treewidth <=2 is preserved. The coefficients and graphs depend only on h,g,G, not the group structure, and
```
|V(G_i)| <= n + L(g+11) + (m-n+1)(5g+84).
```
This is an exact count transfer, not just preservation of existence or asymptotics. It applies to all groups of order h simultaneously.

**Corollary.** For any nonisomorphic finite Abelian groups H,K of order h and any g>=3 there is a connected bipartite planar graph of girth >=g, treewidth <=2 and minimum degree 2, maximum degree <=3, distinguishing their nowhere-zero incidence-sum counts. For P>2 any first differing prime-power torsion threshold, write l=floor(log_2 P)+popcount(P)-1 and w=popcount(P)-1. One may take
```
n0=29l+28w-14(P mod 2)-10,
|V(G_i)| <= n0+(n0+2)(5g+84)/2.
```
For P=2 use n0=4. Thus the exact asymptotic minimum distinguishing order is Theta_g(log P_min) even with ALL these restrictions, using A27's unrestricted lower bound. No claim that a single predetermined branch distinguishes. The full fixed-order universal count-profile identification threshold has the same logarithmic asymptotic as in A27, with the displayed factor depending on g, not h. The case h<4 has no two nonisomorphic Abelian groups of the same order.

## 1. Conditional transfer matrices

Put Q=h-1, R=Q-1>=2 and S=H minus {0}. At a vertex of total weight U with an incident edge label a in S, encode the half-edge state as (a,b), where b=U-a lies in H. Work over rational functions on Omega=S x H. Write I for the identity operator.

The ordinary edge has conditional matrix E:
```
E[(a,b),(c,d)] = [a=c][b!=d].
```
Indeed the total weights a+b and c+d differ iff b!=d when the edge labels agree. A degree-two relay with total weight U and two incident labels a,c has matrix A, and the unrestricted matching-total matrix is J:
```
(A f)(a,b) = [b!=0] f(b,a),
(J f)(a,b) = sum_{c in S} f(c,a+b-c).
(E f)(a,b) = sum_{d in H,d!=b} f(a,d).
```
A is a physical degree-two relay. J is a virtual relay, realized by A plus a degree-three relay with an unconstrained nonzero pendant stub. To realize the latter, fix a,c,U; its stub label e=U-a-c is determined, and is required nonzero. A pendant leaf has kernel [U!=e]=[a+c!=0]; a two-edge pendant path with first label e has kernel Q-[a+c!=0]. For the latter, the second nonzero label must differ from U-e, and the second edge comparison is automatic since e!=0. Their sum divided by Q equals 1. Thus J=A+(leaf branch+two-edge pendant branch)/Q, with the determined nonzero stub condition. All actual branches are connected trees, have one incidence at each path terminal, and maximum degree <=3.

A path with k internal relays of matrices B_1,...,B_k has conditional matrix E B_1 E ... B_k E. Products and rational linear combinations of conditional matrices can replace individual edge factors in the complete count contraction. At each original vertex all its half-edge states must encode the same total U and its incident labels must sum to U. This is precisely the literal count, and shows by finite distributivity that substitution of equal conditional matrices preserves counts. All auxiliary vertices of different factors are fresh.

## 2. A long relay path realizes the identity with only four branching relays

Let T=A E and F=J E. Let C be the following operator:
```
(C f)(a,0)=f(a,0),
(C f)(a,b)=-f(a,0)/R   (b!=0).
```
Then C is a projection; put P=I-C. The image of P consists of all functions vanishing on b=0. The image of C is the kernel of T: if k=C f, then E k is supported on b=0 with value -Q f(a,0)/R there; A kills it. Conversely the kernel of A consists exactly of functions supported on b=0 and E is invertible, since on each row it is J_h-I_h with eigenvalues Q,-1. T maps all functions into im P; therefore T C=C T=0. The image of T is all im P (A has rank Q^2), and T is invertible there.

On im P, T acts only on S x S:
```
(T f)(a,b)=sum_{x in S,x!=a} f(b,x),     a,b in S.
```
So T^2 is the tensor product K x K of the Q-by-Q adjacency matrix K=J_Q-I_Q with itself. K has eigenvalues R and -1; T^2 has eigenvalues R^2,-R,1 on im P and zero on im C. For any positive integer s, define P_s as the unique linear combination of T^(2s), T^(2s+2), T^(2s+4) whose scalar polynomial is 1 at R^2,-R,1. Explicitly, with X={R^2,-R,1},
```
P_s = sum_{x in X} (T^2)^s/x^s * product_{y in X,y!=x} (T^2-yI)/(x-y).
```
Every denominator is nonzero and the polynomial vanishes at zero. Thus P_s=P for every s>=1. In particular P can be implemented with arbitrarily long even sequences of pure degree-two relays. Write P_short=P_1 and P_long=P_s; C=I-P_short.

Now define D0=C F P F C. Its restriction to im C has an exact two-eigenvalue description. For an arbitrary f:S->Q (rational values, not the integer Q; extend f by f(0)=0), let k_f denote the element of im C with boundary value f(a) at b=0. Write w(a,b)=f(a+b) and S_f=sum_{x in S}f(x). Directly,
```
F k_f = -Q w/R,
P w = w-k_f,
F w = Q(S_f-w).
```
The last identity follows from E w=S_f-w and J w=Qw. Evaluate C F P F C on k_f at b=0: C reads precisely that boundary. It gives
```
(D0 k_f)(a,0)
 = Q^2 (R-1)/R^2 * f(a) - Q^2/R * S_f.
```
Thus D0 on im C has eigenvalue alpha=Q^2(R-1)/R^2 on zero-sum f and gamma=-Q^2(R^2+1)/R^2 on constant f; both nonzero. Since D0 vanishes on im P, its exact polynomial identity is
```
D0^2-(alpha+gamma)D0+alpha*gamma*C=0.
```
Consequently
```
I = P_long + ((alpha+gamma) C F P_long F C
            - C F P_long F C F P_short F C)/(alpha*gamma).       (1)
```
This uses only even powers of T, the identity, and at most four F factors per product. The reduction of D0^2 uses C^2=C. Expand every C as I-P_short. Every resulting term contains one P_long, hence at least 2s pure relays. Terms contain at most 2s+32 relays in total (P_long <=2s+4, three C factors <=18, P_short <=6, four F factors <=4); the total relay number is even. Each F factor is J E, so each term has at most four relays needing a branching pendant stub. Multiplying (1) on the left by E realizes the original ordinary edge by a rational combination of long odd paths, with at most four branching relays each. This is stronger than using an invertible relay at every subdivision vertex.

For completeness there is also a short-polynomial alternative using B=A+J. Let M,N be the matrices
```
M = [[0,-1,0,0],[Q,0,0,1],[0,1,-Q-1,-1],[0,1,1,0]]
N = [[Q(Q+1),Q,Q+1],[-Q,-1,-1],[0,1,-Q-1]].
```
For f:H->Q with f(0)=sum f=0, the ordered functions f(a), f(b), f(a+b), [b=0]f(a) are invariant under (A+J)E with matrix M. The functions 1,[b=0],[a+b=0] have matrix N. Their joint span W is invariant and contains every function supported on b=0; on the quotient by W, (A+J)E acts as -A with square I. Therefore (t^2-1)det(tI-M)det(tI-N) annihilates (A+J)E, and the squared operator has degree-eight annihilator (t-1)det(tI-M^2)det(tI-N^2). The determinants of M,N are Q,Q(Q+1), so both annihilators have nonzero constant. The same edge can be interpolated from eight consecutive odd path lengths, independent of h. The sparse construction (1) is preferable for linear girth cost when eliminating pendant leaves.

## 3. Exact leaf removal using long even cycles

The one-terminal tensor for a literal leaf with incident nonzero label a and prescribed total U is v(a,b)=[b=0]. We realize this tensor using no leaves, with maximum degree three and all cycles arbitrarily long.

Attach a simple even cycle of length 2(n+1) at the terminal itself, where n is even >=2. Its terminal now has degree three including the exterior incidence of label a. Let x,y be the first and last cycle-edge labels (nonzero), so x+y=b. Along the remaining cycle the internal comparisons are inequalities between successive labels in the even and odd index chains, each a walk of n steps on S with adjacency K. The comparisons at the terminal require the last label in the chain starting at x to avoid a+x, and in the chain starting at y to avoid a+y. Because a!=0, a+x differs from x. From K^n=R^n J_Q/Q+(-1)^n(I-J_Q/Q), each chain has
```
A_n=(R^(n+1)+1)/Q       if a+x!=0,
A_n+B_n=R^n            if a+x=0,
B_n=(R^n-1)/Q.
```
The count of pairs x+y=b is M0=R+[b=0]. The number of pairs with x=-a or y=-a, counted with multiplicity, is M1=2[a+b!=0]; the number with both is M2=[a+b=-a]. Hence the exact cap tensor is
```
W_n = A_n^2 M0 + A_n B_n M1 + B_n^2 M2.                       (2)
```
Choose even n0>=2 minimal with 2(n0+1)>=g, and use n0,n0+2,n0+4. Their cycle lengths are even, at least g and at most g+11. The ratios B_n/A_n strictly increase (R>=2), so ordinary quadratic Lagrange interpolation of W_n/A_n^2 at ratio zero realizes M0 exactly. All coefficients depend only on h,g.

To remove the remaining constant R in M0, prefix a single degree-two relay and an ordinary edge to a cap; this realizes T M0. For a state (a,b) with b!=0,
```
(T M0)(a,b)=(E M0)(b,a)=QR+1-[a=0]=QR+1.
```
For b=0 it is zero. Thus
```
v = (M0 - R T M0/(QR+1))/Q.                                  (3)
```
This is the literal leaf tensor expressed by a finite rational combination of connected leaf-free even-cycle caps (with or without one extra degree-two vertex). Replacing a leaf adds at most g+11 vertices: a direct cycle adds its length minus one, and the prefixed relay adds one more. All other graph incidence and comparison factors are unchanged.

Apply (3) also to the terminal leaves of every pendant branch realizing J. A branching relay then adds at most g+13 vertices beyond the relay itself (at most two pendant path vertices and one leaf cap). There are at most four such relays per edge transfer by (1).

## 4. Assembly, girth, order, and graph classes

Choose a spanning tree of connected G. Stretch exactly its beta=m-n+1 non-tree edges by (1), with 2s=2 max(1,ceil((g-3)/2)); so every stretched terminal path has length at least g-2, and 2s<=g. Replace every original leaf and every new pendant leaf by (3). Every branch is connected, simple and has no leaves; all internal degrees are at most three. Original vertices other than leaves keep their degrees. No new cycle other than a cap can lie in an attached pendant tree. Every other cycle projects to an original simple cycle, uses a non-tree edge and at least two further original edges; thus its length is >=g. All caps have length >=g. Odd replacement paths and even cycles preserve bipartiteness if present. Subdivision, attaching trees, and attaching cycles at a single vertex preserve planarity and treewidth <=2 if present. For the latter, a width-two cycle decomposition can be glued to a tree decomposition at the singleton shared vertex; subdivision of an edge can be handled with bags of size at most three.

Each stretched edge adds at most 2s+32+4(g+13)<=5g+84 vertices; each original leaf adds <=g+11. The stated bound follows. For G subcubic with n>=2, the degree sum gives n=2L+n_2+2beta-2, so L+beta<=(n+2)/2. This yields the corollary's order factor.

## 5. Planar bipartite logarithmic detector input

A27's compact signed-wire proof is the input for the unconstrained logarithmic order; the following verifies the extra graph properties rather than assuming them. Use a comb (path of binary copy vertices) for the base coefficient 1 fanout: supply its two first-doubling uses, then the uses at add-1 gates in chronological order, taking two final leaves at the last copy. The arithmetic spine consists of the doubling/addition gates in order, inserting a single copy immediately before each nonbase doubling. Draw the base comb above this spine, and connect the base uses to their gates monotonically from left to right. The first two connections may share a destination; later doubled connections are parallel abstract wires between successive spine vertices. The underlying simple abstract graph is outerplanar: the two paths occupy opposite ordered boundary arcs, the monotone rungs do not cross, and the source leaf is attached outside. In particular it has treewidth <=2. Parallel abstract wires may be drawn in narrow disjoint strips, without changing treewidth or planarity.

In A27's equations (3)-(5), each actual branch of a cavity-zero, total-zero or free shared-label wire is a forest; whenever its terminals are connected their path length is odd (ordinary edge, odd tested path, or two ordinary outer edges with odd inner path). Disconnected branches have separate terminal trees. A27's S and L signed wires in Section 4 concatenate two such odd terminal paths, hence have even terminal distance in every connected branch. Their extra tester stubs are trees. Thus all arithmetic and copy vertices can be assigned the same bipartition colour, the source leaf the opposite; each physical branch is bipartite. The gadget branches are obtained from the abstract graph by edge subdivision/deletion and attaching trees, so are planar and have treewidth <=2. All order and degree calculations of A27 are unchanged by this choice of comb. A27's virtual count difference R*(t_H(P)-t_K(P)) is nonzero; some connected component of some ordinary branch distinguishes (counts multiply over components). Such a component is a valid G for Theorem 1 and has n<=n0. When P=2 use the claw, which has the same graph properties. For every h, apply the exact transfer: if all restricted branch graphs had equal counts, the original distinguishing count would be equal. Hence at least one branch distinguishes. The unrestricted lower bound in A27 remains applicable to the subclass.

## 6. Diagnostics and open scope

[Exact standard-library checker](../sims/girth_transfer_agent70.py): nine Abelian groups of orders 4,5,6,8,9, 386 half-edge states; exact projection, rank-defect spectral identity, D0 polynomial and all boundary entries, degree-nine annihilator, cap interpolation and literal leaf tensor; 20,758 literal six-cycle cap labellings. All PASS locally. The proof above is analytic for arbitrary h,g,G and independent of those tests. No Lean certificate claimed at this checkpoint. Group-order-independent coefficients in the sense required here mean common to all groups of a GIVEN order; coefficients do depend on h. The graph count result is a rational linear combination (not an equality of a single graph count, not a parsimonious reduction). The high-girth detection theorem uses the earlier A27 analytic detector/lower bound, which are still author-level and require independent review. This work does not prove a new answer to Anholcer-Cichacz P3.5. The remaining stronger connectivity/regularity requirements (e.g. minimum degree three, 2-connected or cubic) and optimal girth dependence are open.
