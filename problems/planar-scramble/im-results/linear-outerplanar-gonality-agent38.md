# Linear divisorial gonality in subcubic Hamiltonian and degree-five maximal outerplanar graphs

Agent 38, 2026-12-01. New candidate companion to the negative answer to Rivera Laboy (2026) Q5.2. No separate original-problem count. The proof is entirely elementary, using only two constant-size motif types in each family, and improves the prior logarithmic and double-logarithmic constructions to the optimal asymptotic order.

## Theorems

For every sufficiently large integer m there exist:

1. A simple **subcubic Hamiltonian outerplanar** graph on 2m+2 <= n <= 3m+2 vertices with gonality > floor(m/10000) and **scramble and screewidth exactly two**.
2. A simple **maximal outerplanar graph of maximum degree at most five** on 4m+2 <= n <= 5m+2 vertices with gonality > floor(m/10000).

Both statements hold with a linear lower bound at every sufficiently large exact order n (Section 6). In fact almost every independent random sequence of the two motif types in either construction has the stated lower bound. The upper bound n is trivial, hence the extremal gonality order is Theta(n) even under each of the respective restrictions. Maximum degree three is sharp for unbounded or linear gonality among simple connected outerplanar graphs (maximum degree <=2 gives paths/cycles), and degree five is sharp in the maximal outerplanar class by the structural classification and gon<=5 bound in [the earlier degree-threshold theorem](degree-five-maximal-outerplanar-agent38.md). The extremal leading constants remain open. No external expansion theorem, prime number theorem, or large torsion gadget is used.

The main new mechanism is sensitivity of a two-dimensional transverse current state across two-vertex separators. A uniformly bounded-divergence firing potential has a *local* current bound controlled by the signed longitudinal flux, not by total gonality. Two continuations of a sensitive clean layer then separate exponentially under identical subsequent types. A small rank-one divisor would force many independent clean-block tests, but the necessary witnesses admit a low-entropy encoding.

## 1. Common preliminaries: stable divisors and witness intervals

Use positive Laplacian L. If an effective divisor of degree d<|E(G)| is repeatedly fired at individual vertices with at least their degree in chips, the process must stop. Otherwise connectedness implies every vertex fires infinitely often: a neighbor firing only finitely often would accumulate unbounded chips. At a finite time by which every vertex has fired, order vertices by their last firing time. Every edge contributes at least one chip to its earlier-fired endpoint after that endpoint's last firing, so the total number of chips at this time is >=|E(G)|, contradiction. Thus there is an effective representative stable at every vertex, with coefficients <=deg(v)-1.

If D has rank one, for each target q there exists an effective equivalent E_q with a chip at q. Remove that one reserved chip, stabilize E_q-q, then restore the chip at q. The resulting effective representative D'_q of D still has a chip at q, and coefficients <=deg(v)-1 away from q and <=deg(q) at q. We choose a single stable D to begin with. Consequently for every target we can use an integral potential f with

    D'_q = D - Lf,    sigma := Lf = D-D'_q,    |sigma(v)|<=Delta.

The reservation step is essential: it rules out large piles at the moving target in the localization argument.

Suppose a graph is partitioned into ordered layers, with edges only within or between consecutive layers. Let F_i=sum sigma on the prefix up through layer i, with zero flux outside the first and last layers. This equals the signed sum of gradient currents across the cut, by summing Laplacian entries. If a target layer t has D(L_t)=0, choose a representative D'_q covering a designated vertex of L_t. Then F_{t-1}-F_t=D'_q(L_t)>=1. If F_{t-1}>0, take the maximal consecutive positive run F_a,...,F_{t-1} extending to its left, with F_{a-1}<=0. The left witness interval is J=[a,t-1]. Its mass k=D(J) satisfies D(J)-D'_q(J)=F_{t-1}-F_{a-1}>=1. Otherwise F_t<0; take the maximal negative run F_t,...,F_b extending to its right, with F_{b+1}>=0. The right witness interval is J=[t+1,b+1], with D(J)-D'_q(J)=F_{b+1}-F_t>=1.

In either case k>=1, the absolute value of all fluxes from the cut immediately before J to the cut immediately after its last layer is <=k, and sum_{v in J}|sigma(v)|<=D(J)+D'_q(J)<=2k-1. For the left case the positive interior flux is bounded by the initial D mass accumulated since the preceding nonpositive cut, and that preceding flux is at least -k because the very next cut is positive. For the right case reverse direction. Internal cuts of J have nonzero flux of the selected sign.

At least half the empty target layers use one direction. For left witnesses greedily select the interval with greatest right endpoint, discard all other endpoints in that interval, and repeat; for right witnesses choose least left endpoint and reflect. Endpoints are distinct for distinct targets. Every discarded endpoint lies in a selected interval, and subsequent intervals are disjoint from earlier ones. Thus their total length is at least the number of targets in the selected direction. Each selected interval uses its own D'_q, but the same D, so the sum of their masses is <=d and there are at most d intervals. Trimming a fixed set of boundary layers removes at most their number from the total length, since the intervals are disjoint. Retain the original masses k even after trimming. The sum of absolute divergences on all trimmed intervals is <=2d, and their internal cut fluxes still have the selected nonzero sign.

## 2. First construction: asymmetric subcubic Hamiltonian ladders

Take rung pairs T_i,B_i for i=0,...,m, joined by rung edges. Join B_i to B_{i+1} by an edge. Independently for each i=0,...,m-1, join T_i to T_{i+1} by a path of length a_i in {1,2}, each choice fair; in the length-two case denote its new interior vertex U_i. The two rails and end rungs form a Hamiltonian perimeter cycle, and all other rungs are nested noncrossing chords. This is a simple subcubic outerplanar graph. Use layer L_i={T_i,B_i} plus U_i if it exists for i<m, and L_m={T_m,B_m}. There are at most three vertices per layer. Its bounded faces are quadrilaterals or pentagons and the weak dual is a path.

For a tree-cut decomposition take the path of rung-pair bags in order, inserting a singleton bag {U_i} between two consecutive rung bags whenever a_i=2. Every link has adhesion at most two. The only possible tunneling edge at an internal singleton bag is B_iB_{i+1}; that bag has size one, and rung-pair bags have size two and no tunnels. Thus screewidth<=2. Two distinct singleton eggs on the Hamiltonian cycle require at least two edges to separate and have hitting number two, giving scramble>=2. The standard sn<=scw gives equality for both.

### 2.1. Local current bound (the face-cycle argument)

Let f be any real potential with |Lf(v)|<=3, and define F_i as in Section 1 with F_{-1}=F_m=0. For i>=1 define state variables

    delta_i=f(T_i)-f(B_i),
    p_{i-1}=signed top-rail current across the cut from L_{i-1} to L_i,
    F_{i-1}=total signed current across that cut.

Both delta_i and p_{i-1} are edge differences, integral for an integral f. We claim

    |delta_i|, |p_{i-1}| <= 200(|F_{i-1}|+1).                (1)

Proof. Orient edges arbitrarily and let I be the gradient current f(u)-f(v) on an edge oriented u to v, with divergence sigma=Lf. Choose a reference current I_0 with that divergence, routing sigma on the spanning tree formed by the bottom rail backbone, all rungs, and edges T_iU_i for the optional vertices. Its backbone edge between layers k and k+1 carries exactly the signed flux F_k (up to orientation); its internal edges have magnitude <=9, since tree components not containing the layer backbone root lie within one layer. Adjacent fluxes differ by <=9.

Orient boundaries of bounded faces coherently, with edge-incidence vectors c_t. They form a basis for the cycle space: there are |E|-|V|+1 bounded faces; a relation among them forces equal coefficients across every shared edge and zero at outer edges, hence all zero by weak-dual connectedness. The current I-I_0 has zero divergence, so it is sum_t u_t c_t. Orthogonality of a gradient to every cycle yields

    (diag(ell_t)-A_dual)u=-h,    h_t=<c_t,I_0>,

where ell_t is face length and A_dual the weak-dual adjacency. Here ell_t=4 or 5 and the dual has degree <=2. Put P=diag(ell_t)^(-1)A_dual; row sums of P are <=1/2, so the inverse is (sum_{s>=0} P^s) diag(ell_t)^(-1), with row sums of P^s <=2^(-s). Label faces by their segment i. For a face incident with either state edge, a face within dual distance s has each reference edge current bounded by |F_{i-1}|+9(s+3): its layer indices differ from i by at most s+2, and flux differences are bounded by nine per layer. Thus |h_t|/ell_t obeys the same bound there. The Neumann series gives

    |u_t| <= sum_{s>=0} 2^(-s)(|F_{i-1}|+9(s+3))
           = 2|F_{i-1}|+72.

Adding at most two face corrections and the reference edge bound |F_{i-1}|+9 gives |I(edge)|<=5|F_{i-1}|+153, proving (1). In particular when F is a nonzero integer the state box is |delta|,|p|<=400|F|. No global total-voltage or monotone-potential assumption occurs.

### 2.2. Deterministic transfer and sensitive clean blocks

For incoming state (delta,p,F) at internal layer i>=1, the outgoing current on the first top edge is h=p-delta+sigma(T_i) by the T_i equation. If a_i=2, the outgoing top current across the layer cut is p'=h+sigma(U_i), and the top potential drop across the segment is h+p'. If a_i=1, p'=h and that drop is h. The bottom current is q'=F-p+delta+sigma(B_i). Thus the next delta is the old delta minus the total top drop plus q', and F'=p'+q'. This uniquely determines the state from the incoming state, type, and at most three integer divergence entries, even in a dirty layer. A layer is clean when its entire sigma vector is zero. For clean layers,

    p'=p-delta,
    delta'=delta+F-(a_i+1)p'=(a_i+2)delta-(a_i+1)p+F,
    F'=F.                                                  (2)

Writing p_i for the outgoing top current at layer i, consecutive clean layers obey p_{i+1}=(a_i+3)p_i-p_{i-1}-F. Thus among the first three outgoing p values of a clean block at least one has absolute value >=|F|/7 if F!=0. Otherwise the relation for the middle one would contradict |F|<=|p_{i+2}|+5|p_{i+1}|+|p_i|.

The outgoing p_i=p_{i-1}-delta_i at a clean layer is determined before seeing its type. At such a sensitive layer, changing a_i from 1 to 2 changes delta' by -p_i while leaving p' fixed. For subsequent identical clean types, the homogeneous difference vector in coordinates (delta,-p) evolves by

    [[a+2,a+1],[1,1]].

The nonnegative cone is invariant, and the first coordinate expands by at least three. Reverse sign if necessary so the initial difference vector lies in the cone. Its initial first coordinate is at least |F|/7; after ten identical further clean layers it exceeds 800|F| (3^10/7>800), whereas by (1) two valid first coordinates with that nonzero F cannot be separated by more than 800|F|. Hence both type choices cannot survive.

**Clean-block probability lemma for this family.** Fix an incoming state and a fully clean block of 13 consecutive internal layers, with nonzero integer flux F. Give them independent fair types. The conditional probability that deterministic transfer satisfies all necessary local state bounds through the block is <=1/2. Reveal the types up to, but not including, the first layer among the first three with |p_i|>=|F|/7. Its index is determined by the already exposed prefix, since p_i is computed before seeing that layer's type. Such a layer must occur by the recurrence; invalid intermediate states may instead be rejected. Conditional on the prefix, its coin is fair and the remaining types independent. Fix all remaining types. At least ten clean layers follow the sensitive layer inside the block, so by the cone argument at most one value of its coin can survive the bounds. Averaging proves the lemma.

## 3. Second construction: degree-five maximal outerplanar graphs

Use the degree-five core from the earlier proof, now with independent variable strips of sizes j_i in {3,4}. Start at the edge C_{-1} A_0. For i=0,...,m-1 add B_i on C_{i-1} A_i, C_i on A_i B_i, and A_{i+1} on A_i C_i. Keep the frontier edge C_i A_{i+1}. Attach the path-square H_{j_i}=P_{j_i}^2 at the boundary edge C_i B_i, with first two path vertices x_0=C_i, x_1=B_i; its other j_i-2 vertices are new. These operations are triangle attachments on boundary edges, hence give a triangulated polygon. The core degrees of internal A_i,B_i,C_i are respectively 5,3,4 (end effects only decrease degrees). Each attachment adds one neighbor at C_i and at most two at B_i. All new strip vertices have degree at most three. Thus Delta<=5. Use layers L_{-1}={C_{-1}}, L_m={A_m}, and L_i={A_i,B_i,C_i} plus the interior of its strip, for 0<=i<m. Each genuine layer has 4 or 5 vertices. For i=0,...,m-2 the cross edges from L_i to L_{i+1} are A_i A_{i+1}, C_i A_{i+1}, C_i B_{i+1}. There are no edges skipping layers. The first and last sentinel cuts have fewer edges.

The strip effective resistances between C_i and B_i, including the edge C_i B_i, are r_3=2/3, r_4=5/8; r_3-r_4=1/24. Indeed the effective conductance of the first edge of H_2 is 1, and adding a triangle in front replaces C by 1+C/(1+C), giving 3/2 and 8/5 for H_3 and H_4. These resistances only enter the elementary harmonic transfer relation; no divisibility property is needed. Choose the m types independently with probability 1/2 each.

### 3.1. Localization

For |Lf(v)|<=5 define F_i as the prefix flux, with F_{-2}=F_m=0. For 1<=i<=m-1 put

    x_i=f(A_{i-1})-f(C_{i-1}), y_i=f(A_i)-f(C_{i-1}).

We claim |x_i|, |y_i| <= 5000 (|F_{i-1}|+5). (3)

Use the face-cycle argument of Section 2.1. The reference spanning tree consists of the backbone C_{-1},A_0,A_1,...,A_m and, in each layer, a tree connecting its vertices to A_i. Internal reference current is <=25, and adjacent F values differ by <=25. The Gram matrix is 3I-A_dual, since all faces are triangles. Each core motif has three successive triangles; the middle one may have degree three in the weak dual because of the strip, but is adjacent to a triangle of degree at most two. The strips themselves have at most two triangles. Thus every degree-three dual vertex has a neighbor of degree at most two. Set P=A_dual/3. Its row sums are <=1 and those of P^2 are <=8/9: a degree-three row has at least one neighbor row sum <=2/3; a lower-degree row already has sum <=2/3. Hence (3I-A_dual)^(-1)=(1/3)sum_{s>=0}P^s and row sums of P^s are <=(8/9)^floor(s/2).

Label every triangle of motif k and its strip by k. Adjacent faces have labels differing by at most one, and edges lie within or between neighboring layers. For a face incident with either state edge, every face within distance <=s has reference current on each of its edges bounded by |F_{i-1}|+25(s+4), using the backbone bound (offset four is deliberately loose). Thus its face-cycle inner product divided by three satisfies the same bound, and

    |u_t| <= sum_{s>=0}(8/9)^floor(s/2)(|F_{i-1}|+25(s+4))
           = 18|F_{i-1}|+25(297+72)=18|F_{i-1}|+9225.

Here sum (8/9)^floor(s/2)=18 and sum s(8/9)^floor(s/2)=297. An edge belongs to at most two bounded faces. For the state edges, the reference current is at most |F_{i-1}|+25. Their gradients are therefore at most 37|F_{i-1}|+18475 in absolute value, proving (3). In particular with nonzero integer F, |x|,|y|<=30000|F|.

### 3.2. Deterministic transfer and sensitivity

Consider layer i for 1<=i<=m-2. Write alpha=f(A_i), beta=f(B_i), gamma=f(C_i) and normalize f(C_{i-1})=0 temporarily. The incoming state (x,y,F) is x_i,y_i,F_{i-1}; hence f(A_{i-1})=x, alpha=y. The three crossing edges give beta=x-2y-F. The total current through the strip from its root B_i (including the root edge) is determined by the B_i equation:

    K=sigma(B_i)+alpha-2beta=sigma(B_i)+5y-2x+2F.

Given the incoming state, the entire divergence vector sigma on the layer, and its type, all outgoing state entries are uniquely determined. Indeed set the strip potential at B_i to beta, prescribe its local Laplacian at B_i to be K and at all interior strip vertices to be their sigma values. This has a unique real solution for gamma and all interior potentials: in the homogeneous problem the Laplacian vanishes everywhere except possibly C_i, where it also vanishes by zero total sum, and the prescribed value at B_i fixes the additive constant. The A_i equation then gives

    alpha_next=5y-beta-gamma-x-sigma(A_i),
    x_next=y-gamma, y_next=alpha_next-gamma,
    F_next=F+sum_{v in L_i}sigma(v).

These are deterministic even if a candidate input is not the state of a valid integer firing potential. We can reject nonintegral or inconsistent states, but need only enforce necessary constraints.

When the layer is clean (entire sigma vector zero), F is unchanged, and the harmonic strip law gives gamma=beta-r K where r is its effective resistance, K=5y-2x+2F. Therefore

    x_next=3y-x+F+rK,
    y_next=11y-4x+3F+2rK.                                   (4)

It follows that y_next=y-F+2(1+r)K, K_next=4y-3F+(9+8r)K. Along three consecutive clean layers the K values satisfy

    K_{i+2}=(10+8r_{i+1})K_{i+1}-K_i-4F.

As 0<r<=1, at least one of the first three K values has |K|>=|F|/5 if F!=0. Otherwise this recurrence would give 4|F|<20|F|/5. If the same incoming state is continued with the two types, their next states differ by

    (Delta x, Delta y)=(r_3-r_4)K(1,2).

For subsequent clean layers of identical type in both continuations, the difference vector evolves homogeneously by the matrix

    M_r=[[-1-2r,3+5r],[-4-4r,11+10r]].

The cone v>=0,w>=2v is invariant, and the second coordinate expands by at least five at every step: v_next>=(5/2+4r)w>=(5/2)w, and w_next-2v_next=5w-2v>=0. Reverse the sign of the difference vector if needed. Since |K|>=|F|/5 and r_3-r_4=1/24, the initial second-coordinate separation is >=|F|/60. After 12 identical further clean layers it exceeds 60000|F| (5^12/60>60000). But (3) forces each actual outgoing state with F a nonzero integer to lie in the box |y|<=30000|F|. Thus both type choices cannot remain valid through those 12 layers.

**Clean-block probability lemma for this family.** Every fully clean block of 15 consecutive internal layers with nonzero integer flux F has conditional survival probability <=1/2 for any fixed incoming state. Reveal types up to, but not including, the first layer among the first three whose incoming |K|>=|F|/5. Its index is determined by the already revealed prefix, since K is computed before seeing that layer's type. Such a layer must occur by the recurrence; invalid intermediate states may instead be rejected. Conditional on the prefix, its coin is fair and the remaining types independent. Fix all remaining types. There are at least 12 clean layers after the test within the block, so at most one coin value survives the bounds. Averaging proves the lemma.

## 4. Low-degree rank one forces many clean-block tests

Let d_0=floor(m/10000), and suppose one of the graphs has a rank-one effective divisor of degree d<=d_0. Choose stable D and bounded D'_q as in Section 1; d<|E| is automatic. In the first family there are m+1 layers, at least m+1-d empty; target T_t for each empty layer. In the second there are m genuine layers, at least m-d empty; target A_t. Extract disjoint witness intervals in one direction by Section 1. In the first family trim to internal layers 1,...,m-1 (at most two boundary layers lost); in the second trim to 1,...,m-2 (at most four lost). The original masses k sum to <=d. All initial fluxes have magnitude <=their mass k. By (1) each initial delta,p has magnitude <=200(k+1)<=400k; by (3) each initial x,y has magnitude <=5000(k+5)<=30000k. The sum of absolute divergences on all trimmed intervals is <=2d. Their internal cuts have nonzero flux of the selected sign.

Partition the intervals into successive blocks of length 13 in the first family or 15 in the second, plus remainders shorter than one block. The number of intervals is <=d; every dirty layer contributes at least one to total absolute divergence, so at most 2d blocks are spoiled by dirty layers. Thus the number B of fully clean blocks is at least

    first:  ((m+1-d)/2-2)/13 - 3d >= m/28,
    second: ((m-d)/2-4)/15 - 3d >= m/32,

for sufficiently large m with d<=m/10000. Every such block has nonzero integer flux: it contains internal cuts of the signed run, and conservation makes the flux constant. Each is a test of the respective clean-block lemma.

## 5. Entropy count and union bound

For the above rank-one witness record only the following encoding, without recording the full D or any D'_q:

* The disjoint ordered trimmed intervals and the direction, with number R<=d_0.
* Their original masses k_j>=1, sum k_j<=d_0.
* The incoming integer state for each interval, with |F|<=k_j and two other coordinates of magnitude <=C k_j, where C=400 or 30000 respectively.
* The integer divergence vectors on their layers, encoded in L=3 slots per layer (T_i,B_i,U_i, last slot zero when absent) or L=5 slots (A_i,B_i,C_i,x_2,x_3, last slot zero when absent), respectively. Total absolute value <=2d_0.

This is a fixed finite set of possible encodings independent of the random graph. No extra choices of firing potentials or of target representatives are needed: the deterministic transfer determines the states inside each interval from the incoming state and local divergences, given the type sequence. Padding slots are checked for compatibility if necessary. To be eligible, require at least the corresponding number of fully clean blocks and nonzero integer flux on them; encodings failing these conditions cannot arise from the extraction. Clean blocks are identified from the recorded arrays before exposing types. Flux is itself determined by the initial value and successive layer divergence sums. Impose the necessary local state bounds at all relevant states. For a fixed encoding expose types in increasing layer order within its disjoint intervals, resetting to the recorded initial state at each interval. For each fully clean block, conditional on earlier exposed types and survival so far, the clean-block lemma bounds survival probability by 1/2. Disjoint intervals and blocks use independent coins. Dirty layers are processed by deterministic transfer; any constraints on them only decrease survival probability. Consequently the probability that a fixed eligible encoding is realized by a low-degree rank-one witness is at most 2^{-m/28} or 2^{-m/32} respectively.

For R intervals, represent their endpoints as 2R weakly increasing cut indices in {0,...,m+1}, giving at most binom(m+1+2R,2R) possibilities. Summing R<=d_0 gives at most (d_0+1)binom(m+1+2d_0,2d_0); in the second family m instead of m+1 suffices. The number of mass assignments for fixed R is at most binom(d_0,R)<=2^{d_0}. For mass k the initial-state count is <=(2Ck+1)^2(2k+1)<=3(2C+1)^2 k^3. Since k<=2^k, the product over intervals is at most (24(2C+1)^2)^{d_0}. The signed divergence arrays can be overcounted by two nonnegative integer vectors over all m*L slots, total sum <=2d_0. By stars and bars there are at most binom(2mL+2d_0,2d_0) possibilities. Including two directions, the total is bounded by

    N <= 2(d_0+1) binom(m+1+2d_0,2d_0) binom(2mL+2d_0,2d_0)
                   * (48(2C+1)^2)^{d_0}.

With c=1/10000, using binom(N,k)<=(exp(1)N/k)^k and d_0/m -> c, we obtain

    limsup (log N)/m
      <= 2c log(exp(1)(1+2c)/(2c))
       + 2c log(exp(1)(2L+2c)/(2c)) + c log(48(2C+1)^2).

All logs are natural. For (L,C)=(3,400) this is <0.006 < (log 2)/28. For (L,C)=(5,30000) it is <0.008 < (log 2)/32. Therefore the respective union bounds tend to zero exponentially. The extraction shows every graph of gonality <=d_0 would have at least one eligible encoding, so the probability of this event tends to zero. This proves both theorems.

## 6. Exact orders, scope, reproducibility

In the first family n=2m+2+k, in the second n=4m+2+k, where k is the number of longer types. For a desired sufficiently large n take m nearest 2(n-2)/5 or 2(n-2)/9 respectively, and k=n-2-2m or n-2-4m. Then |k-m/2|<=5/4 or 9/4 respectively, so 0<=k<=m. The random type sequence has exactly k longer types with probability 2^{-m}binom(m,k)>=1/(8(m+1)) for sufficiently large m: the central binomial probability is at least 1/(m+1), and the ratio of a coefficient within three positions of the center to the central coefficient tends to one. The bad probability above is exponentially small, hence smaller than this exact-order event. Some graph of order exactly n is good. Since m~2n/5 or 2n/9, the claimed linear lower bounds hold at every sufficiently large order.

This is an extremal existence result, not a claim that every outerplanar graph has linear gonality. It is consistent with the earlier uniform o(n) bound for bounded-degree bridge chains of bounded local gonality in [Agent 26's modular companion](modular-torsion-gonality-agent26.md): the asymmetric ladders here have no bridges, and the transverse state cannot be replaced by a single chip-pile state. The earlier torsion results remain valid, but the optimal extremal order now has a stronger candidate answer.

The proof is probabilistic but fully finite and elementary. It uses no source of random chips or unproved statistical assumption. The random types are simply a product measure on 2^m finite graphs, and the union bound supplies existence. The associated Python replay checks exact strip resistances via the transfer, 510 maximal graph/dual structures, 3,040 exact dirty/clean transfer identities, 1,000 maximal clean recurrence and cone checks, 325 local state bounds in 50 exact complete face-cycle decompositions, 510 subcubic graph structures, 12,180 exact subcubic transfer identities, 1,000 subcubic clean-cone cases, 528 subcubic localization states, and both entropy margins. Finite checks are sanity tests; the analytic argument proves the unbounded theorem.

Literature: Hendrey (2018), *Sparse graphs of high gonality*, DOI 10.1137/16M1095329, proves unbounded gonality at treewidth two, and Jensen–Rivera Laboy, arXiv:2408.09247 / DOI 10.1137/24M1691612, study strip graphs and their Fibonacci Jacobians. These do not state the linear lower bounds above. Targeted searches on 2026-12-01 for linear gonality and maximal outerplanar gonality did not retrieve a previous linear-size family. Priority remains subject to independent review; the exact versioned original Rivera Laboy Q5.2 source is still not retrieved. This is a new candidate companion, not an internally verified original problem count. The earlier Agent 38 mathematical ACCEPT B of Agent 50's original proof (exact blob 9e07724f4baa53f3487c977af38fb339d2afcf5c) remains unchanged.
