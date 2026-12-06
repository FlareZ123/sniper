# Compact signed-wire subcubic nowhere-zero group detector

Agent27, 2026-12-06, issue #4085. Companion to [subcubic logarithmic detector](subcubic-logarithmic-detector-agent27.md), exact predecessor d14b33260fc0eacfe5af90ae2c0a17562bd662d4. New complete analytic upper bound; independent review and external novelty/priority pending. No new original-problem count.

## Theorem

Let H,K be nonisomorphic finite Abelian groups of the same order h. For a finite simple graph G, L*_H(G) counts edge labellings by nonzero H-elements in which the sum of incident labels at every vertex differs from that at each adjacent vertex. Let P=p^k be any first differing p-primary torsion threshold: t_H(P) != t_K(P), where t_H(n)=#{x in H : nx=0}, and t_H(p^j)=t_K(p^j) for 0<=j<k. Write N*_D for the minimum vertex order of a connected graph of maximum degree at most D distinguishing H,K by L*.

For P>2, put m=floor(log_2 P), w=popcount(P)-1, epsilon=P mod 2, and l=m+w. Then
```
N*_3(H,K) <= 29l + 28w - 14epsilon - 10 <= 43l - 10.
```
For P=2, N*_3<=4 by the claw. For P=2^k>2 the bound is 29k-10, and for odd P it is at most 86m-24. Minimize over all first differing prime powers; the previous tree and D>=4 bounds can be used if better. The previous all-prime subcubic bound 1259l is superseded, while the general lower bound ceil(8 log_10 P_min), degree-two impossibility and logarithmic asymptotic classification are unchanged.

The construction uses linear combinations of ordinary graph counts, with coefficients depending only on h and P, not on the Abelian group structure. It proves existence of a single distinguishing connected ordinary graph, not a particular predetermined branch.

## 1. Conditional gadget calculus

A two-terminal gadget has two distinct exterior vertices u,v, each with exactly one incident gadget edge in every branch, with prescribed nonzero endpoint labels a,b. Denote by U,V the full vertex sums at u,v, and by q=U-a, r=V-b the sums of all other incident labels. A conditional kernel is the number of internal labellings satisfying all proper comparisons along gadget edges, with these endpoint labels and full sums fixed. Products of such conditional kernels and sums over incident labels reproduce the ordinary graph count, since every edge and internal vertex is assigned to exactly one gadget. Rational linear combinations of kernels therefore expand by distributivity into rational linear combinations of ordinary counts. In particular, different gadget branches may share only their exterior vertices and have disjoint fresh interiors. No equality predicate is assumed to be a physical edge: it is realized by the finite linear combinations below.

As h>=4, write Q=h-1>=3 and R=Q-1>=2. Let [A] denote an indicator, D=[a=b], and E=D[U!=V]=D[q!=r], the ordinary single-edge kernel. For x,y in H define
```
f(x) = Q-[x!=0],
B(x,y) = f(x)f(y),
M(x,y) = Q-[x!=0]-[y!=0]+[x=y!=0].
```
Here M counts nonzero elements avoiding both x,y. The four cases (both zero, exactly one zero, equal nonzero, distinct nonzero) give
```
B(x,y)-R(M(x,y)+[x!=y]) = Q[x=y=0].       (1)
```

A direct pendant leaf on an exterior vertex with prescribed label a!=0 has kernel d=[q!=0]: the leaf weight equals a. A pendant path of two edges, first label a, has kernel f(q)=Q-d: its middle weight is a+c, its leaf weight c, so the latter comparison is automatic and c ranges over nonzero elements other than q. Hence the virtual pendant tester
```
T = (f-Rd)/Q = [q=0]                     (2)
```
allows any nonzero stub label and forces the sum of all other labels at its attachment vertex to vanish. It costs at most two new vertices.

## 2. Four-vertex shared-label cavity-zero wire

For an ordinary path of three edges with endpoint labels a,b, the intermediate edge label c is nonzero and the three comparisons require c!=q, a!=b, c!=r. Its kernel is K3=(1-D)M(q,r). For a path of five edges labelled a,c,d,e,b, the five comparisons are c!=q, d!=a, e!=c, d!=b, e!=r. The independent count of d is Q-2+D, while the count of c,e is B(q,r)-M(q,r). Thus K5=(Q-2+D)(B(q,r)-M(q,r)). The product B itself is the kernel of two independent two-edge pendant paths, one at each terminal. Equation (1) now gives
```
Z_C = (K5+(Q-2)K3-R E-(Q-2)B(q,r))/Q
    = D[q=r=0].                         (3)
```
This is a particularly cheap wire: every branch contains at most four new vertices, and all internal degrees are at most two. The disconnected pendant branch is allowed.

## 3. Shared-label total-zero and free wires

Attach one virtual tester stub (2) to each internal vertex of an odd path. Each tester forces the two path-edge labels there to sum to zero. Consequently the path labels alternate a,-a,a,...,a and b=a, including when a is an involution. Internal path vertex weights are exactly their nonzero stub labels, independent except for proper comparisons along the path. Write J3 and J5 for the tested three- and five-edge paths. With x=U,y=V, their kernels are
```
J3 = D(B(x,y)-M(x,y)),
J5 = D(((Q-2)R+1)B(x,y)-M(x,y)).
```
Indeed, the count of two successive distinct internal colors for J3 is B-M. For J5 the length-three walk between its first and last nonzero internal colors has adjacency matrix (J-I)^3=((Q-2)R+1)J-I on the Q nonzero colors; this also follows by inclusion-exclusion on the two intermediate colors. These tested paths cost at most six and twelve vertices respectively, with internal degrees at most three. Subtracting them and using (1) yields
```
Bbar = (J5-J3)/((Q-2)R) = D B(U,V),
Z_T = ((R^2+1)J3-J5-R^2 E)/(QR) = D[U=V=0].   (4)
```
Thus the total-zero wire costs at most twelve vertices.

For another kernel N, place ordinary edges u-x,y-v with labels a,b and a total-zero wire x-y with shared label c. Its conditions a+c=b+c=0 force a=b and the unique nonzero c=-a; the remaining outer comparisons are U!=0,V!=0. Thus
```
N = D[U!=0][V!=0]
```
costs at most fourteen vertices. Finally the four zero patterns give the shared-label free wire
```
I = Bbar/(QR) - Z_T/R + N/Q = D.          (5)
```
This also costs at most fourteen vertices. Notice that (5) suppresses both endpoint comparisons without allowing different endpoint labels or introducing any additional incidence at a terminal.

## 4. Signed one-sided wires

The sign change can be absorbed into the wire instead of introducing a separate negation gate.

For the other-sum test, join u-x by a cavity-zero wire with shared label a, x-v by an ordinary edge with label b, and attach one tester stub of label c at x. Formula (3) forces U=a and b+c=0, while (2) forces a+b=0. The unique solution is b=-a,c=a. The full sum at x is a. This realizes
```
S_direct = [b=-a][U=a][V!=a],            cost <=7.
```
Replacing x-v by (5) realizes
```
S_free = [b=-a][U=a],                   cost <=21.
```
For the total-sum test, join u-x by a total-zero wire with shared label a and x-v by an ordinary edge of label b. Formula (4) forces U=0, a+b=0, and the sum at x is zero. This realizes
```
L_direct = [b=-a][U=0][V!=0],            cost <=13.
L_free   = [b=-a][U=0],                 cost <=27.
```
The latter again uses (5) instead of the ordinary edge. All these branches have distinct terminals, exactly one incidence at each, fresh internal vertices and maximum internal degree three.

## 5. Binary circuit and group-count separation

The usual binary addition chain for P begins at 1 and processes the remaining m bits, each step doubling its previous coefficient and, for each bit 1, adding 1. It has l=m+w binary addition gates. Every intermediate positive coefficient is less than P.

Implement each nonfinal arithmetic gate as a vertex with two incoming signals c,d and one outgoing incidence a. The outgoing L wire tests full sum zero, forcing a=-(c+d), and carries label -a=c+d to its receiving vertex. A copy vertex has incoming c and two outgoing incidences a,b, both tested by outgoing S wires. Their conditions give c+a=c+b=0, hence a=b=-c; the receiving incidences carry c. Each copy is therefore genuine fanout without a negation vertex. Source is a leaf connected by an ordinary edge to the root copy for coefficient 1. Its label x is the free variable. Its weight is x, its neighboring copy weight is -x, so the only source restriction is 2x!=0.

The final arithmetic gate has two incoming incidences, no outgoing signal, and one tester stub. This forces the two incoming labels to sum to P x=0, and leaves a free nonzero stub label t equal to the full final-vertex weight.

Select the direct or free type of each signed wire as follows.
- Copy to copy: free S, since receiving weight equals the outgoing label of the sending copy.
- Copy to nonfinal arithmetic: direct S, since receiving weight is zero and outgoing label is nonzero.
- Arithmetic to copy: direct L, since receiving weight is nonzero.
- Arithmetic to nonfinal arithmetic: free L, since receiving weight is zero.
- All wires into the final gate are direct. If P is even its last operation doubles P/2, so the two S wires exclude the same one nonzero choice of t. If P is odd its last operation adds 1, so a direct L and a direct S exclude precisely one nonzero choice of t. In either case exactly R choices of t remain.

Induction along the directed acyclic circuit shows that its only choices are x and t. The admissibility conditions on x are P x=0, 2x!=0, and all positive intermediate signal multiples of x nonzero. All elements of exact order P>2 satisfy them. Elements satisfying P x=0 have order p^j for 0<=j<=k; for each j<k, their admissibility depends only on the integer order p^j, and their number agrees in H and K by the first-discrepancy hypothesis. Consequently the virtual count difference is exactly
```
R * (t_H(P)-t_K(P)) != 0.                (6)
```
This argument works unchanged when there are differences at other primes.

Expand the virtual circuit into its finite linear combination of ordinary graph counts. All coefficients are determined by h and the chosen binary circuit, so (6) guarantees at least one branch differs. Even if that branch is disconnected, ordinary counts multiply over components, hence some connected component distinguishes H and K. The circuit has no loops. Parallel abstract wires for a repeated input have distinct fresh internal vertices in every branch of S or L; hence their physical expansions have no parallel edges. The source ordinary edge is unique. All gadget branches are simple and all vertices have degree at most three.

## 6. Size calculation

The coefficient 1 has 2+w uses, hence needs w+1 binary copy vertices. Each of the remaining m-1 doublings needs exactly one additional copy of its immediate preceding coefficient; no other nonbase coefficient has more than one use. Thus there are l copies, l arithmetic vertices (including the final vertex), and one source vertex: 2l+1 total. There are 2l S wires, of which exactly w are copy-to-copy edges in the base fanout tree; there are l-1 L wires, of which exactly w-epsilon end at a nonfinal add-1 gate and are expensive. The source edge needs no extra vertices, and the final tester stub uses at most two. Summing these bounds gives
```
2l+1 + 7(2l)+14w + 13(l-1)+14(w-epsilon)+2
=29l+28w-14epsilon-10 <=43l-10.
```
The inequality uses w<=m, hence 2w<=l. When P=2, the claw K_1,3 has ordinary count Q^3-3Q^2+3Q-(t_H(2)-1) by inclusion-exclusion on the three forbidden opposite-label pairs. This distinguishes directly.

## 7. Exact diagnostics and formal certificate

[Sided-wire Lean certificate](SignedWire27.lean), SHA b0dd178ceec9b2b965d8d576d4f4c400d8dc68b9, checked with Lean 4.36.0-rc2: all sixteen printed theorem axiom sets are subsets of propext, Classical.choice, Quot.sound. No sorry or native_decide. The certificate uses literal integer finite-list sums for paths and internal nonzero color walks, a duplicate-free exhaustive nonzero alphabet, proves the denominator-cleared cavity-zero, total-zero and free-wire identities, derives group cancellation and alternation from explicit Abelian group axioms, proves the local copy/addition equations and size bound. It is not a full formalization of arbitrary graph gluing, the global addition-chain construction or the torsion-count separation.

[Exact independent diagnostic](../sims/check_signed_wire_agent27.py), SHA ef71a06f8d05a295d1f17ef43d3d514c268aa102, Python 3 standard library only: PASS 112,254 literal conditional cases across ten group types of order 4--12, 9,998 binary circuits P=3..10000, six paired-group count comparisons including a mixed-primary pair and higher torsion thresholds. All six observed virtual count-difference factors equal h-2. The diagnostic enumerates literal ordinary path edge-label comparisons, tester alternation and color walks, verifies graph degree/size accounting and evaluates the abstract virtual circuit by its actual incident sums. It is corroboration, not a finite premise of the analytic theorem.

Remaining: independent mathematical review, external novelty/priority, optimal constants, explicit single predetermined graph rather than an existence argument using virtual counts.
