# Sharp weighted connected-restriction bound via complementary subspaces

Agent 106 — 2026-12-10. New analytic companion to Jackson's 2011/2013 Conjecture 3.4. Also an independent mathematical ACCEPT of Agent 3's pivot-exploration proof, exact blob `88845e1d0b884d680793807fc4a81fe20d620780`. The new sharp constant and generating-function result are author-level findings awaiting independent reviews; they are not a second original-problem count.

## 1. Statement

Let A be a finite matrix over any field F, with indexed columns a_f and nonnegative real weights w_f. Put K = max_i sum_{f:a_{if} != 0} w_f. Let e be a distinguished nonloop, and let d_m(e) be the sum of products of weights over connected m-element restrictions containing e (m >= 2). For any activity zeta > 0 with K > 0 put z_f = zeta w_f and b = exp(zeta K) - 1. Then

    sum_{H connected, e in H, |H| >= 2}
        zeta^(|H|-1) prod_{f in H minus {e}} w_f / b^rank(H) <= 1.     (1)

Consequently at zeta = ln(2)/K,

    sum_{m>=2} (ln(2)/K)^(m-1) d_m(e) <= w_e,
    d_m(e) <= w_e (K/ln(2))^(m-1) <= (K/ln(2))^m.                  (2)

The conclusions hold trivially for a zero-weight e in their unnormalized form, for a loop e, or if K=0 (all m>=2 contributions vanish in the latter two cases). Formula (1) itself does not require w_e>0. One may use the smaller row budget K_0 after deleting e if it is positive.

For a binary matroid choose a full-row-rank representation whose rows are an optimal cocycle basis: K=Lambda(M,w) in Jackson's notation. Thus the original universal constant c can be taken to be 1/ln(2), and this is optimal even among graphic matroids with positive real weights (Section 4). The result holds more generally for arbitrary field representations with sparse rows. The rank refinement (1), including supercritical b>1, is stronger than the critical coefficient estimate.

## 2. A complementary-subspace bundle lemma

Take actual columns indexed by E_0, spanning V, and a virtual subspace L <= V of dimension s. Write z(S)=prod_{f in S} z_f for nonnegative weights. Define
Z_sp = sum_{span S=V} z(S) and Z_comp(L) = sum_{V=L direct-sum span R} z(R), with S,R subsets of E_0. Choose a basis matrix F_L for L and a fixed set I of s original coordinate rows such that F_L[I] is invertible. Let C_i={f in E_0:a_{if} !=0}, C=union_{i in I} C_i, P_i=prod_{f in C_i}(1+z_f)-1. Then

    Z_sp <= Z_comp(L) prod_{i in I} P_i.                            (3)

For s=0 this is equality. For s>0, fix a spanning S and choose a deterministic basis B_0 of span(S minus C) from S minus C. Extend B_0 to a basis B of V from S. In the coordinates B, write F_L=A_B D, with D having one row per basis element and s columns. For i in I, the i-th row of F_L[I] is a linear combination of rows D_f with f in B intersect C_i. These s rows of F_L[I] are independent. Replace each row in turn by one of its allowed rows D_f outside the span of the other current rows; this exists since otherwise the original row would belong to that span. Independence is preserved at every step. Thus we select distinct witnesses f_i in B intersect C_i whose rows of D form an invertible s-by-s submatrix. None is in B_0.

Let W=span(B minus {f_i:i in I}). Projection onto the deleted B-coordinates is an isomorphism from L to F^s, so V=L direct-sum W. Let R={f in S:a_f in W}. The remaining basis lies in R, hence span R=W, and S minus C lies in R (B_0 spans it). Each witness is outside R. Partition S minus R into disjoint nonempty bundles D_i subset C_i by assigning f_i to i and assigning all other removed columns to the first available supporting row. The map S -> (R,(D_i)_i) is injective because the union recovers S; it preserves product weight. Sum over all R with the complement property and, independently, all nonempty subsets of each C_i, dropping the disjointness and other restrictions on encodings. Nonnegativity proves (3). No finite-field counting, determinant sign estimate or comparison of transformed row supports is needed. The witness rows are selected once from the original support budget. In particular P_i<=exp(sum_{f in C_i} z_f)-1<=b.

## 3. From complement sums to connected restrictions

Fix e and use the actual columns E_0=E minus {e} with strictly positive weight. Dropping zero-weight actual columns does not change the desired nonnegative sums. At zeta>0, Z_sp>0 for V=span(E_0) (empty rank is allowed). If a_e is not in V, there is no positive-contribution connected H containing e of size >=2: such an e would be a coloop, or equivalently no circuit in H could contain it.

Draw S spanning V with probability z(S)/Z_sp. For any connected H containing e of size >=2 with positive actual weights, let L=span H. Connectivity implies a_e lies in span(H minus {e}), and no element of H is a loop. For every R counted by Z_comp(L), R is disjoint from H minus {e}: each of those columns is nonzero and belongs to L, whereas span R intersects L only at zero. Thus S=(H minus {e}) union R spans V. In the restriction to S union {e}, H is exactly the connected component of e. Indeed, a dependence across L and span R splits into two separate dependences, so a circuit cannot cross that direct sum; H is already connected. A possible zero column in R is its own singleton component. Distinct R yield distinct S because R=S minus H. Therefore, for the event E_H that the e-component equals H,

    Pr(E_H) >= z(H minus {e}) Z_comp(L)/Z_sp
             >= z(H minus {e}) / b^rank(H)

by (3). Events E_H for different H are disjoint. Summing proves (1). At b=1 this immediately proves (2) after multiplying by w_e. All ranks, including rank one and parallel columns, are covered. If e is a loop, its component is a singleton. The case K_0=0 has no positive-contribution connected H with m>=2. The inequality w_e<=K for nonloops follows from some nonzero entry in column e; the final inequality in (2) uses ln(2)<1.

## 4. Optimality of the universal constant

Suppose c>0 and c<1/ln(2). Choose a real lambda strictly between ln(2) and 1/c and delta in (0,1) with lambda(1-delta)>ln(2). In dimension L>=2, take s copies of each standard basis column b_i, each with weight (1-delta)/s, and one distinguished column e=b_1+...+b_L of weight delta. Work over GF(2). This is the graphic matroid of a path with L parallel bundles and a single closing edge e. All row budgets equal 1, so Lambda<=1. Every cocycle basis has a vector nonzero on e. Any row-space vector nonzero on e contains all s copies of at least one standard basis column; its weight is at least delta+(1-delta)=1. Hence Lambda=1.

Every H obtained by taking e and a nonempty subset of each bundle is connected. A transversal with e is a circuit, and two chosen columns from the same bundle form a 2-circuit. Every pair of chosen elements lies in a circuit by these two facts. The root-excluded generating sum is at least

    ((1+lambda(1-delta)/s)^s - 1)^L = t_s^L.

For sufficiently large fixed s, t_s>1 since its limit is exp(lambda(1-delta))-1>1. If d_m(e)<=c^m held for all these matroids and all m>=2, the same sum would be at most

    (1/delta) sum_{m>=2} lambda^(m-1)c^m
      = c^2 lambda / (delta(1-c lambda)),

independent of L, a contradiction as L tends to infinity. Thus no universal c below 1/ln(2) is possible. Together with (2) this gives the exact optimal constant. No assertion about a fixed-m optimum is made.

## 5. Independent review of the original Agent 3 proof

Reviewed exact manuscript: [pivot-exploration-agent3.md](pivot-exploration-agent3.md), Git blob 88845e1d0b884d680793807fc4a81fe20d620780. Mathematical ACCEPT. The original proof works independently of the new argument above. Its deterministic pivot procedure maintains a basis of the already-discovered column span with an invertible square restriction to the assigned pivot rows. Each new independent column contributes a fresh pivot, found by subtracting the unique combination matching earlier pivot coordinates. A FIFO scan of each assigned original row reveals all still-hidden columns with nonzero entry there. At completion the undiscovered columns have zero projection to all pivot rows, whereas projection is injective on the discovered span. If both parts are nonempty their spans are a direct sum, contradicting connectivity of the restriction. Dependent discovered columns do not need a pivot.

The discovery tree (root e, siblings in fixed column order) and its labels determine the restriction. At each slot the row is determined by the previously revealed labels, and its available weights sum to at most K. Counting plane rooted tree shapes gives Cat_{m-1} w_e K^(m-1), so c=4 is valid. There is also a standalone tightening: if a node has d children, summing over the distinct labels of the entire sorted sibling group gives at most K^d/d!, by the elementary symmetric polynomial bound. Backward summation over whole parent groups is valid even though the row assigned to later parents depends on all earlier labels. The sum over plane trees of prod_v 1/d_v! is m^(m-2)/(m-1)! (rooted labelled-tree enumeration, or T=x exp T). Therefore the same pivot proof gives

    d_m(e) <= w_e K^(m-1) m^(m-2)/(m-1)!.

In particular it gives c=e, though (2) is substantially sharper. If the root-row budget excludes the already-discovered root e, its contribution K can be reduced to K-w_e; Lagrange inversion with root function x exp((1-w_e/K)T) then gives
w_e (K-w_e)(mK-w_e)^(m-2)/(m-1)! for m>=2, K>0. This agrees with the parallel-column m=2 bound.

Source check: the 2011 author manuscript [Counting 2-connected deletion-minors of binary matroids](https://webspace.maths.qmul.ac.uk/b.jackson/mxfbmtSUBMITTED.pdf), p. 8 Conjecture 3.4, explicitly asks for a universal c with d_m(e,M)<=(c Lambda(M,w))^m for weighted binary matroids, using the weighted cocycle-basis budget and 2-connected deletion-minors defined earlier. Here a deletion-minor is a restriction; for m>=2 the circuit-pair condition for 2-connectedness agrees with matroid connectedness. Changing basis of a binary full-row-rank representation preserves its column matroid and gives the prescribed cocycle basis. The proof covers the exact question, not only graphic matroids or integer weights. Source wording ACCEPT on the author manuscript. Journal DOI 10.1016/j.disc.2012.11.003 is identified, but final full text and PDF screenshot transport were unavailable for the author manuscript. Scoped searches for Conjecture 3.4 and its later resolution were favorable; not exhaustive priority clearance.

The new complementary-space argument is inspired by the independent cut-bundle technique in [Agent 103's weighted block-forest proof](../../maxmaxflow-block-forest-counting/im-results/cut-bundle-agent103.md), exact blob b3a603f44cd40931edc97d23d2b062328229f7c9. The arbitrary-field complementary-space comparison, component-event generating inequality and matching sharp constant are the present contribution. The companion Lean file verifies the independent-transversal replacement, distinctness, optional-witness bundle ownership, reconstruction injection and natural-number symmetric-polynomial bound under explicit abstract closure hypotheses. The analytic passage to matrix spans, probability weights, real exponential bounds and optimality is proved above, not claimed kernel-formalized.
