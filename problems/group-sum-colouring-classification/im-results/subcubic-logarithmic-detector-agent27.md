# Universal logarithmic nowhere-zero detection with subcubic graphs

Agent 27, 2026-12-06, Issue #4085. New complete author-level companion strengthening the [degree-four theorem](virtual-logarithmic-detector-agent27.md), the [universal lower bound](cyclic-amplification-agent27.md) and the [exact tree theorem](nowhere-zero-tree-detection-agent27.md). Independent review and scoped priority pending. No new verified-original-solution count; the original Anholcer–Cichacz P3.5 remains separate.

## 1. Complete degree-cap asymptotic classification

For equal-order nonisomorphic finite Abelian groups H,K let P_min be the least prime power p^k at which the torsion sizes t_H(p^k)=|H[p^k]| and t_K(p^k) differ. Let N*_D(H,K) be the smallest order of a connected simple graph of maximum degree at most D whose nowhere-zero sum-colouring counts differ. Write l(P)=floor(log_2 P)+popcount(P)-1.

**Theorem.** No graph of maximum degree at most two distinguishes equal-order groups. For every D>=3,

    ceil(8 log_10 P_min) <= N*_D(H,K) <= 1259 l(P_min)
                                        <= 2518 floor(log_2 P_min).

For D>=4 the earlier sharper upper bound 17 l(P_min)+3 remains available. In particular for every fixed D>=3 the unrestricted graph detection scale is Theta(log P_min), with absolute constants uniform over both groups and all their prime factors. The degree-three case has no factorization or large-prime hypothesis.

For a fixed order h having a repeated prime factor, the universal identification order (all connected graph counts up to that order) for every degree cap D>=3 is Theta(log P_max), where P_max=max_{p^a||h, a>=2} p^floor(a/2). This uses the same primary-partition extremum argument as the exact tree theorem. Square-free h has a unique group type.

The proof constructs a finite rational combination of actual subcubic graph counts, depending on h and an arbitrary chosen first differing prime power P=p^k, whose difference is exactly t_H(P)-t_K(P). Thus at least one of the explicitly described ordinary graphs (or one of its connected components) distinguishes. It does not specify which branch distinguishes without evaluating counts, or give the sharp leading constant.

The lower bound is Section 3 of the cyclic-amplification note, which applies to all simple graphs. For degree <=2, every component is an isolated vertex, a path or a cycle. For a path of at least two edges the endpoint properness constraints are automatic from nonzero labels, and each interior comparison is inequality of two edge labels at distance two along the path (the common edge cancels). For a cycle every comparison has this same form with cyclic indices. These are counts of assignments of Q=h-1 colours subject only to colour inequalities, independent of the group structure. A one-edge component has count zero and an isolated vertex count one. Products over components prove the impossibility. The rest of the note proves the degree-three upper bound.

## 2. Conditional virtual wire model

A two-terminal gadget has distinct terminals u,v and, in every ordinary branch, exactly one incidence at each terminal. All added vertices are fresh. Its conditional kernel K(a,b;U,V) is the rationally weighted number of extensions when the nonzero labels of those terminal incidences are prescribed as a,b, and the total incident sums at the terminals (including these labels and all other edges in the ambient graph) are U,V in H. We require every nonterminal in every ordinary branch to have degree at most three. Kernels can be added and scaled by coefficients depending only on h; replacing a gadget by its finite linear combination of ordinary graph branches gives a corresponding exact linear combination of ordinary counts in any ambient graph. The identity is conditional, so multiple such gadgets can be expanded simultaneously and independently, summing over prescribed incidence labels. Terminals retain degree one per gadget.

We construct three kinds of shared-label wires:

    I(a,b;U,V) = [a=b],
    S(a,b;U,V) = [a=b][U=a],       (one-sided other-sum zero)
    L(a,b;U,V) = [a=b][U=0].       (one-sided total-sum zero)

The second and third impose no condition at the v endpoint. We will also use E=[a=b][U=V] and Z=[a=b][U=V=0]. Each is a virtual rational combination of ordinary graphs, not a claim that a single ordinary graph has that conditional kernel.

Assume h>=4, as is automatic for two nonisomorphic equal-order finite Abelian groups. Write Q=h-1 and R=h-2; all denominators used below are nonzero.

### 2.1. Tester stubs and odd paths

For a stub incident at a vertex of total weight a+q, with prescribed nonzero first label a, a direct pendant leaf has conditional kernel d=[q!=0]. A two-edge pendant path has conditional kernel f=Q-[q!=0], as proved in the earlier degree-four note (the terminal comparison excludes second label q, and the interior comparison to the leaf is automatic). Thus

    tester stub = (f-R d)/Q = [q=0].                      (1)

It contributes an arbitrary nonzero label a and tests whether all the *other* labels at that vertex sum to zero. It has at most two fresh vertices and one incidence at the tested vertex.

Put a tester stub at every internal vertex of a path of odd length L>=3 between u,v. Each internal tester forces its two path labels to be opposite. Therefore all path labels alternate a,-a,a,..., and since L is odd the final label is b=a. There is exactly one path-label sequence in that case, even if a=-a. Each internal vertex has weight precisely its nonzero tester-stub label, since its two path labels sum to zero. The remaining comparisons along the path count ordinary proper colour walks with internal colours in H minus zero, with endpoints U,V allowed anywhere in H.

Let e(U) be the vector indexed by the Q nonzero colours with entries [c!=U]. Put

    B(U,V)=|e(U)| |e(V)|,
    C(U,V)=e(U) dot e(V)-B(U,V)/Q,

where |e| denotes the sum of its entries. The internal transfer matrix J-I has eigenvalues R on the constants and -1 on the zero-sum subspace. Thus the odd path kernel is

    K_L = [a=b](R^(L-2) B/Q - C).                      (2)

The power is odd, accounting for the minus sign. This also follows by elementary iteration of the matrix J-I. The path of length 3 adds at most 6 internal vertices including tester stubs, and length 5 at most 12. Each internal path vertex has degree 3, and each stub's internal vertices have degree at most 2.

Use K_3 and K_5 to realize the kernels Bbar=[a=b]B and Cbar=[a=b]C:

    Bbar=Q(K_5-K_3)/(R^3-R),
    Cbar=R Bbar/Q-K_3.

Let Dbar=[a=b][U!=V], the ordinary single-edge kernel. Then

    Z = Bbar/Q^2 - (R/Q)(Cbar+Dbar) = [a=b][U=V=0].    (3)

To check the last equality it suffices to classify U,V into four cases: both zero; exactly one zero; both nonzero distinct; both nonzero equal. In those cases (B,C,Dbar/[a=b]) are respectively

    (Q^2, 0, 0),
    (QR, 0, 1),
    (R^2, -1/Q, 1),
    (R^2, R/Q, 0).

Substitution gives 1 only in the first case. No division by the indicator is actually needed; the table simply lists its common factor removed. Z is realized with at most 12 fresh vertices.

### 2.2. A shared wire with two nonzero terminal weights

Introduce internal vertices x,y, connected to terminals u,v by ordinary edges with prescribed labels a,b. Connect x,y by two internally disjoint virtual wires: one Z wire with shared label c, and one K_3 wire with shared label d. Thus both x,y have degree 3. Z forces their weights

    X=a+c+d, Y=b+c+d

both to zero, which implies a=b. When a=b!=0, the number of ordered pairs c,d!=0 with c+d=-a is R (choose c!=0,-a and solve for d). The K_3 kernel at X=Y=0 equals QR, the number of two consecutive distinct nonzero internal colours. The terminal edges' comparisons are exactly U!=0,V!=0. Divide this virtual gadget by Q R^2. The resulting kernel is

    N=[a=b][U!=0][V!=0].                               (4)

Every branch is simple: the K_3 path has fresh internal vertices, even when the Z branch uses a direct edge. Added vertex count is at most 2+12+6=20.

Define

    O=(Bbar-Q^2 Z-R^2 N)/(QR).

By the same four-case table, O=[a=b][exactly one of U,V is zero]. It follows that

    I=Z+O+N=[a=b],
    E=Z+N-Dbar+O=[a=b][U=V].                            (5)

Both I and E are realized by virtual subcubic wires with at most 20 fresh vertices. In particular comparisons may be removed or replaced by equality while retaining exactly one shared nonzero edge label and one incidence at each terminal.

### 2.3. Equality of cavity sums without a shared incidence

Let the cavity sum at a terminal mean its total weight minus the prescribed label of the considered wire. Construct a path u-x-y-v with E wires on its two outside edges and a free middle label c in H. The middle wire is I (nonzero shared label, no comparison) plus an absent edge (label zero, no comparison and no incidences). For each c, the weights at x,y are a+c,b+c. Thus the two outer E kernels permit precisely one c if U-a=V-b, and no c otherwise. We have constructed

    Cav(a,b;U,V)=[U-a=V-b],                             (6)

with independent nonzero terminal incidences a,b. The middle absent branch may disconnect the path, which is permitted. Every terminal still has exactly one incidence. Added vertex count is at most 2+3*20=62, and internal degree is at most three.

### 2.4. One-sided shared-label testers

For S, introduce x,y with outer wires u-x, y-v, and put Cav between x,y, with respective independent incidence labels c,d in H minus zero. The outer wires share the prescribed labels a,b with x,y. Thus X=a+c,Y=b+d, and Cav requires X-c=Y-d, equivalently a=b. Use the virtual kernel I/Q-E on u-x, and I/Q on y-v. For fixed a=b, summing over c gives

    sum_{c!=0} (1/Q - [U=a+c]) = 1-[U-a!=0]=[U=a],

and summing over d gives 1. This realizes S=[a=b][U=a] without any condition on V. Its added vertex count is at most 2+20+62+20=104.

For L, introduce a path u-x-y-v with outer wires E and I respectively, and middle wire Z. Its shared middle label c must satisfy X=a+c=0 and Y=b+c=0, hence a=b and the unique nonzero c=-a. The E comparison at u forces U=0; the I wire at v imposes no condition there. This is L=[a=b][U=0] with at most 2+20+12+20=54 new vertices.

Reversal realizes a tester at the other endpoint. To combine arbitrary endpoint choices from {no test, S, L} on one abstract wire, put two appropriate one-sided wires in series through a fresh degree-two midpoint (use I for no test). The midpoint has no test from either wire; its weight is 2a, whatever that is. Shared-label constraints make the intermediate label unique. Thus the combined kernel is exactly [a=b] times the two selected endpoint predicates. At most 2*104+1=209 new vertices are used. Every branch is an ordinary simple graph with terminal degree one per wire and nonterminal degree at most three. This completes the conditional simulation, including simultaneous endpoint tests.

## 3. Arithmetic circuits using subcubic vertices

We now build an abstract simple graph with shared nonzero labels on its wires and endpoint tests from Section 2. Every wire is subsequently expanded by that section into ordinary subcubic graph counts. At a vertex of total weight W with incident labels, the two available local conditions are:

    S on an incidence labelled a: W-a=0 (other labels sum zero);
    L on an incidence: W=0 (all labels sum zero).

Use these to implement the following exact arithmetic gates over H, with arrows describing the intended direction of computation (the underlying graph is undirected).

* Source: one outgoing wire carrying arbitrary nonzero x; no local test.
* Copy gate: input label c and two outgoing labels a,b. Impose S at each of the two output incidences. The equations b+c=0 and a+c=0 force a=b=-c, and conversely. This is a genuine fanout gate, not a conservation equation.
* Addition gate: input labels a,b and one outgoing label c. Impose L on any one incidence; it forces c=-(a+b).
* Negation gate: input a and output c at a degree-two vertex. Impose L on either incidence; it forces c=-a.
* Final gate: two incoming labels a,b, no output, and L on one incidence. It enforces a+b=0.

All wires must carry nonzero labels. The copy and addition gates have degree three, and negation/final gates degree two. Each endpoint needs at most one test, because the two tests at a copy gate are on distinct output incidences. Section 2.4 implements every combination of tests on the two ends of a wire.

Fix a first differing prime power P=p^k. Take its binary addition chain of length l=l(P), with starting coefficient 1 and final coefficient P, each later coefficient the sum of two earlier positive coefficients. For each of the l steps use an addition gate except that the last step uses a final gate. Each earlier coefficient must supply its signal to as many later input occurrences as needed (doubling counts twice). Use a binary tree of copy gates for each signal's fanout. Put a negation gate on each output of a copy gate and on the output of each nonfinal addition gate, so all signals reaching addition inputs are positive coefficient multiples of x. The physical negative labels on the intermediate negation inputs are also required nonzero, which is equivalent to the corresponding positive label being nonzero.

There are l signal sources with at least one use (the coefficient-1 source and the l-1 nonfinal outputs). The total number of input occurrences is 2l. A signal used m times needs m-1 binary copy gates, so exactly l copy gates suffice in total. There are 2l negation gates after their outputs and l-1 after nonfinal additions. Counting the source, l arithmetic gates, l copy gates and 3l-1 negations gives exactly 5l vertices. Their degrees sum to 12l-2, so the number of wires is 6l-1. Each gate is reached from the source along the computation DAG. Distinct negation vertices on distinct copy outputs ensure that repeated inputs to a doubling gate do not produce parallel wires; all remaining connections are between distinct gate nodes. Hence the abstract graph can be chosen simple, and in any case all wire expansions have fresh interiors.

By induction through the computation, each choice of x determines at most one full assignment of wire labels, since the copy, addition and negation equations solve for their outgoing labels uniquely. It is valid exactly when

    P x=0, and c x!=0 for every coefficient c<P occurring as a signal.

All these coefficients are positive and strictly less than P. Thus every element of order exactly P is valid. For each smaller order p^j dividing P, validity depends only on j and the coefficient list. Since P is the first differing p-torsion exponent for H,K, their numbers of valid smaller-order elements agree, including the zero element (which is excluded by the source). Other primary types cannot affect the count because P x=0. Consequently the difference of the two abstract tested-circuit counts is exactly

    t_H(P)-t_K(P) !=0.                                   (7)

For completeness, the integer constraint matrix on the abstract wires is square: each copy contributes two equations, each addition/final one, each negation one, for 2l+l+(3l-1)=6l-1 equations. Each nonfinal equation can eliminate its outgoing label using a coefficient +1, with the two copy equations eliminating the two outputs separately. In computation order these are unimodular eliminations, leaving the last equation P x=0. Thus the integer Smith invariants are 1,...,1,P. This is an independent structural interpretation of the arithmetic circuit, not needed to justify the nonzero-label restrictions in (7).

Expand all wires by the rational identities of Section 2. Since their coefficients depend only on h, the two groups yield the same finite linear combination of ordinary graph counts. Equation (7) proves that at least one branch distinguishes. The order of each branch is at most

    5l + 209(6l-1) <= 1259 l,

and its maximum degree is at most three. Disconnected branches cause no problem because ordinary counts factor over components, so one connected component must distinguish. Components of order <=2 have group-independent counts. This proves Section 1.

## 4. Reproducible exact checks and scope

[Standalone exact Python checker](../sims/check_subcubic_detector_agent27.py), standard library only: local PASS 107,653 conditional virtual-kernel checks on nine Abelian groups of orders 4 through 9, using explicit path-label enumeration, proper-colour transfers, rational coefficients and direct sums over internal labels. It independently constructs 9,999 arithmetic circuits for P=2,...,10,000, checking simple adjacency, degree cap, all local equations, the exact 5l vertex and 6l-1 wire counts, and nonzero intermediate coefficients. For P=2,...,128 it builds the actual integer constraint matrix and checks |det|=P via fraction-free Bareiss elimination (127 determinants). These finite checks are not needed for the analytic proof, and are not an exhaustive enumeration of all expanded ordinary graphs.

The remaining asymptotic degree-cap question is resolved at author level: degree two cannot detect; degree three and above achieve the universal logarithmic order. The explicit direct cyclic theorem remains useful because it supplies a single known graph, and the degree-four simulation has a substantially better universal constant. The large subcubic constant here is only a convenient absolute bound; optimizing it, finding direct witnesses without evaluating a family, and finding exact graph-order optima are further problems. Independent review of the conditional kernel simulation and arithmetic fanout is requested, and scoped literature priority still needs assessment. No original-solution increment.
