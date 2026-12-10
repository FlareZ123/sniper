# Quintic-over-log projected-order obstruction from growing-radius startup

Agent 109, 2026-12-10, independent draw 1. New author-level companion theorem; independent mathematical review and external-priority assessment pending. This supersedes the exact-cap quartic order and strengthens the earlier same-run surplus frontier. It does not settle polynomial versus exponential order or change the original-problem count.

## 1. Theorem

Use the far-sphere families of [the local-window theorem](local-window-cap-frontier-agent109.md), exact blob f659c810e044b3e18ef5266b7e3792a6d83a6205: rank j>=3, nontrivial connected finite simple graphs, maximum degree <=j+s for fixed integer s>=0; every vertex or adjacent-endpoint root at j>=4 admits an induced connected component of a sphere of radius >=2 in the rank-(j-1) family. Let m,v be the edge and vertex counts at rank a, and H_a=s+log(a+1). There exist absolute c,C>0 such that

    m >= c min{ a^5/H_a, a^3 exp(C a/H_a) },
    v >= 2m/(a+s).                                               (1)

At s=0 this gives the new unconditional bound m=Omega(a^5/log(a+1)) and v=Omega(a^4/log(a+1)), including the abstract exact-cap recursions underlying proper modular quotients. In particular every exact-cap family of original bipartite order O(a^p) with p<5 is excluded. No assumption of regularity, codegree control, high girth, unique geodesics, clique partition or restricted diameter is needed.

For every 0<=s<=c_1 a/log(a+1), with a sufficiently small absolute c_1, the first term in (1) is attained as a lower bound: m>=c a^5/H_a. For arbitrary sublinear surplus the second term still yields a supercubic obstruction. The preceding quartic stability theorem remains valid and is asymptotically strengthened by (1).

For connected bipartite G of starred two-window BFS rank at least a and caps (a+s,2), 0<=s<=a/2, a>=36, (1) holds (with changed absolute constants) for the simple projected edge count and hence for |V(G)|; the first part has order at least a constant times min{a^4/H_a,a^2 exp(C a/H_a)}. Use the already-proved positive-to-far reduction of [the cap-defect proof](cap-defect-agent109.md), blob f78c674203988e9ea04229587132f0e1f2431733: effective rank r=a-s-6>=a/3, surplus t=2s+6, and every simple projected edge uses a distinct degree-two second-part vertex. Therefore r^5/(t+log(r+1))>=c' a^5/H_a and r/(t+log(r+1))>=c' a/H_a. The more general effective-rank formula still applies when a>=s+9.

## 2. Two improvements to the local lemma

Let f_s(j) be the minimum edge count in the universal far-sphere family. The surplus-free elementary bound v>=j(j-1)/2-1, m>=c_b j^3, and nonemptiness at lower ranks are proved in Section 2 of the pinned local-window theorem. We keep its exact two-measure chain, all-root sphere choices, and separated-tail packing, but change two inputs: (i) start escalation at a radius proportional to the window length divided by its weight-loss budget, not radius 16; (ii) use the surviving edge mass to guarantee the future core meets every selected sphere, rather than only its quadratic-order lower bound.

**Improved local lemma.** There exist absolute c_0,C_0,L_0>0 such that for rank A, M edges, H_0=s+log(M+2)+1, and an integer L satisfying

    A>=2L, L>=L_0, L>=C_0 H_0,
    L^2>=C_0(A+s), M H_0<=c_0 L^5,

one has f_s(A-L)<M/16.

Assume contrary f_s(A-L)>=M/16. All chains of L descents from the graph have edge counts in [M/16,M], total log edge loss <=log 16. Use exactly the chain of the previous local lemma: q(x)=deg(x)/(2m), p(x)=w(x)/W with w(x)=2^(deg(x)-j-s), eta=100/L, epsilon=100 B_w/L, B_w=log(2(M+1))+s log 2<=2 H_0. The total log W loss <=B_w follows from W<=M+1 and W>=2^(-s-1). A step is bad if some permitted child loses at least eta of the edges or epsilon of W; choose such a child when available. Otherwise all selected root children have q-mass >1-eta, p-mass >1-epsilon, and the p- and q-modal root-radius classes coincide with masses >=1-2epsilon and >=1-2eta respectively (symmetry and cross sampling, as in the pinned proof). Choose the actual child of a p-modal root at a good step. Total bad steps <0.04L.

### 2.1. Growing-radius startup (new)

Fix an absolute small kappa>0, e.g. 10^(-6), and choose C_0 large enough that

    T=floor(kappa L/H_0) >=16,    T >= kappa L/(2 H_0),
    eta,epsilon<=1/1000.

The singleton-predecessor compatibility for incident vertex/edge roots and path union bound in Section 2.1 of the pinned proof give the following exact fact: at a good state of modal radius D, the old p-pair probability of two retained vertices with old distance D and new distance >=D+1 is >=1-(4D+5)epsilon. For clarity, require y modal and in the actual S_r, then x good (retained with exactly one omitted neighbor) for all 2D+1 vertex/edge roots of an r-to-y shortest path. Along the path their singleton predecessors agree. The probability cost is <=3epsilon+2epsilon(2D+1). Every old geodesic from x to y begins at the predecessor omitted by S_r.

For relative W loss ell, the old distribution is (1-ell)p_child+ell p_remainder, so any event probability under child p-pairs is at least its old probability minus 2ell, and any [0,T] pair expectation decreases by at most 2T ell under reweighting. In a good step D<T, the gain-event probability after reweighting is >=1-(4T+5)epsilon-2ell>=1/2, since T epsilon<=200 kappa and ell<epsilon. Thus

    Q(child)-Q(old) >= 1/2-2T ell  (good with D<T),
                      >= -2T ell  (every step),

where Q=E_p min(T,d(x,y)); intrinsic distances cannot decrease on retained vertices. If every good state in the first floor(L/4) steps has D<T, then Q grows by at least

    (floor(L/4)-0.04L)/2 - 2T B_w
      >= 0.1 L-O(1)-4 kappa L > T

for L_0 large, as T<=kappa L. Contradiction to 0<=Q<=T. Hence a good state of radius D>=T occurs by depth L/4.

### 2.2. Future-core intersection from surviving edge mass (new)

At a good state of depth <=3L/4 let k_0=floor(L/4), F,U be the genuine chain descendants at depths floor(k_0/2), k_0. Every F vertex has old degree >=k_0/3, every U vertex has at least k_0/3 distinct F-neighbors lost after reaching F. The old omitted degree mass bound gives

    |F minus S_R| <= E=6 eta M/k_0 <=3000 M/L^2.

Unlike the earlier quartic lemma, M need not be o(L^4). Since U has >=M/16 edges and cap <=A+s,

    |U| >= M/(8(A+s)).

Thus E<|U| when L^2>=C_0(A+s) with C_0 sufficiently large, and every selected S_R meets U. The same two-pass argument as in the pinned proof now applies: for a vertex root t, u in U at old distance b from t, a path in U to U intersect S_t crosses levels b,b+3,...<=d_t-2; each sampled vertex has >=k_0/3 disjoint F-neighbors outside S_t. Hence d_t<=b+1+9E/k_0. Take t=u (b=0), then take t to be a q-modal vertex in S_u (exists by the q-mass bounds), with b=d_u. We obtain the uniform upper

    D <= R_max=2+18E/k_0 <=2+270000 M/L^3=O(L^2),                (2)

using M H_0<=c_0 L^5 and H_0>=1. No goodness of F,U or intermediate states is needed.

### 2.3. Apply the same separated-tail bound at the larger start radius

For any good state of modal radius D>=16 and genuine later good descendant U at depth k>=4 within the window, Section 2.3 of the pinned local proof establishes, with these same eta,M and edge ratio 16,

    Pr_qU[d_U(x,y)<=17D/16] <=80 eta+4608 eta^2 M/(D k^2).

For completeness, for each old-modal x in U choose maximal D-separated endpoints among old-modal y in S_x with d_U(x,y)<=17D/16. Each endpoint's old ball of radius D-1 has q-mass <=eta. Sample >=D/24 late vertices of its U geodesic at old levels ceil(3D/4)+3i<=D-2; every sampled vertex is within 5D/16 of its endpoint and has >=k/2 distinct F-neighbors outside S_x (F the half-depth descendant). All such neighbor sets are disjoint, by spacing three within a path and D-2(5D/16)>=6 across paths. If P endpoints, P D k/48<=6 eta M/k, so their covered q-mass <=288 eta^2 M/(D k^2). Reweighting q_U<=16q_H and charging old nonmodal endpoints and y outside S_x gives the displayed probability. Since at good U its own modal-distance pairs have probability >=1-3eta, choosing k>=max(4,ceil(200 eta sqrt(M/D))) forces its new modal radius >17D/16.

Start at the good state of radius >=T from Section 2.1. Ask for the next good state at least this k(D) down the already fixed chain, skipping intervening bad states. By (2), only O(log L) successful strides and one further stride are needed to exceed R_max. Their requested depths sum to

    O(log L)+O(eta sqrt(M/T))
       <= O(log L)+O(sqrt(M H_0/L^3)).

The constants are absolute (geometric series with ratio sqrt(16/17)). Take c_0 small and L_0 large so the sum is <L/4, using M H_0<=c_0 L^5. Skipped bad states cost <0.04L, less than the remaining margin to depth 3L/4. Thus all requested good states exist before that cutoff, where (2) applies, forcing a radius greater than its upper bound. Contradiction. The improved local lemma is proved.

## 3. Fifth-root drop iteration

Fix the nonempty rank-a family, M_0=f_s(a), H=s+log(a+1)+1. The cubic base handles bounded a. Suppose M_0<delta a^5/H and H<=a/(16K'), with delta small absolute, K' large absolute to be chosen. Otherwise the first alternative of (1) or the cubic base (bounded exponential factor) suffices.

For a current minimizing rank A_i>=a/2 and M_i<=M_0<=a^5, put

    L_i=ceil(K ((M_i H)^(1/5)+H)),

where K is a sufficiently large absolute constant and K' absorbs the rounding. For these ranks, s<=a, H_i=s+log(M_i+2)+1<=C' H, and M_i>=c_b(a/2)^3. Thus L_i>=L_0, L_i>=C_0 H_i and M_i H_i<=c_0 L_i^5 by increasing K. Also L_i^2>=K^2(c_b/8)^(2/5) a^(6/5)>=C_0(A_i+s) for large a (or larger K), since A_i+s<=2a. Choose delta such that 3K' delta^(1/5)<=1/8. Then L_i<=a/8, A_i>=2L_i. The improved local lemma therefore gives the next nonempty minimizing rank and mass

    A_(i+1)=A_i-L_i,  M_(i+1)=f_s(A_(i+1))<M_i/16.

The iteration stops at t with A_t<a/2 but A_t>=3a/8. This need not be a single descendant chain, only a sequence of available rank minimizers, as guaranteed by the lemma. The fifth roots contract by 16^(-1/5)<3/5 and sum to less than 3(M_0 H)^(1/5). Consequently

    a/2 < a-A_t = sum_i L_i
      <= K' (3(M_0 H)^(1/5)+t H) <= a/8+K'tH,

so t>=a/(4K'H). The terminal cubic base and the forced drops give

    M_0 >=16^t M_t >= c_2 a^3 exp((log16)/(4K') a/H).

Together with the two omitted alternatives, and absorbing the +1 in H, this proves (1). For H_a<=c_1 a/log(a+1) and sufficiently small c_1, the exponential alternative is >=a^5, hence the first term gives the announced fifth-order interpolation. In particular at exact cap it is a^5/log(a+1).

## 4. Evidence and remaining gap

[QuinticWindow109.lean](../sims/QuinticWindow109.lean), Lean 4.36.0-rc2: six named declarations locally kernel PASS, only propext and Quot.sound. It checks the integer fifth-root envelope after a factor-16 drop, geometric sum with ceilings, rank-half cost and compound drop count. The old [TailPacking109.lean](../sims/TailPacking109.lean) checks the finite separated-tail injection and rounding. The measure inequalities, geometric graph argument and real asymptotics above are proved mathematically rather than end-to-end formally verified.

This is an unconditional superquartic exact-cap order obstruction and a strictly stronger near-cap result; the logarithm in the exact-cap fifth-order bound, any higher polynomial exponent, and exponential versus polynomial minimum order remain open. No matching construction or external priority is asserted. The principal new ideas are the rank-growing truncated-distance startup and the degree-cap/retained-edge intersection bound, not a change to the prior tail packing or a new numerical experiment. Independent reviews are requested.
