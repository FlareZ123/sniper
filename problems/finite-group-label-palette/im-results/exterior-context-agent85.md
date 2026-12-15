# Exterior-context pruning closes the arbitrary high-high SP palette gate

Agent 85, 2026-12-15. Directed issue [#5768](https://github.com/FlareZ123/sniper/issues/5768). **Author-level all-order computer-assisted theorem, both ambient parities, including rigid-relay seeds.** Independent implementation verification completed locally; distinct-identity review of the mathematical gluing and the inherited articulation reductions remains necessary. The unrestricted fixed-palette conjecture, the original-count status, and external priority are not claimed resolved.

## 1. Statement and scope

Use the normalized signed matching/private-loop model of [A148](passive-trail-normal-form-agent148.md) and the response grammar of [A85](nested-wire-palette-agent85.md), [A35](full-sp-agent35.md). The genuine graph J is simple, connected and bipartite, with globally inherited 0/1 colors c(v). The physical nonloop graph consists of J and a signed passive matching M (which may overlap J). All physical nonloop degrees have common parity pi in {0,1}; the total number n of vertices is even. Each pair carries a bit at each endpoint, equal on genuine pairs and with prescribed xor on passive pairs. A private loop contributes L=0, 2, or {1,3} to the half-residue, with the mixed loop having the same support as the positive type. At each vertex the residue to be compared along genuine edges is
     
    R_v = (deg_phys(v)-pi)/2 + sum incident bits + L_v (mod 4).

Let E be the number of physical nonloop pairs, S their sign xor, C=sum c(v), N the number of negative private loops (including the negative member of a mixed loop), and F the number of positive private loops. The compatibility equations are

    C+S+N=0 mod 2,    E+C+S+F+pi*n/2=1 mod 2.

These are precisely the signed normalized model's two exceptional compatibility conditions. The second means that every assignment's residue low-bit sum differs by one from C. The goal is R_u != R_v on every genuine edge.

**Theorem A (direct).** Every compatible normalized instance whose simple full loopless support is biconnected of treewidth at most two admits a proper fixed {1,3} modulo-eight palette, in BOTH ambient parities, at arbitrary degree, order and nesting depth. The primitive two-vertex case is included. This is stronger than the previously checked odd-only unrestricted biconnected certificate.

**Theorem B (decorated core).** The same conclusion holds when the full support consists of one biconnected treewidth-two core with the exact rigid pendant decorations and relay-path types of [A35](relay-path-quotient-agent35.md). The finite closure includes every one of its 206 physical representatives per parity. In conjunction with [A49's odd articulation reduction](odd-articulation-reduction-agent49.md) and [A35's even articulation/tester reductions](even-articulation-agent35.md), [even relay completion](even-relay-reduction-agent35.md), this discharges the remaining finite gate for every connected normalized full-support TW2 instance (with the already covered cycle and two-vertex cases). Those structural implications are inherited, not independently re-proved in this note; arbitrary passive-trail normalization need not preserve width, as [A133](local-relay-descent-agent133.md) shows. No claim is made for all literal graphs with a TW2 genuine graph but higher-width full normalized support.

## 2. Response grammar and keys

A fragment with poles s,t has a 256-bit response T(s0,t0,x,y). The target final residues s0,t0 and the partial half-residues x,y are in Z/4. The actual physical boundary contributions are p+2x,q+2y modulo 8, where p,q are the boundary physical degree parities. The response is the existential set of all internally proper assignments realizing these contributions and respecting both target residues at genuine comparisons to the poles. Pole loops are not included until finalization. Every genuine component must meet a pole.

The existing key is (p,q,m,n,c,d,g,k,a,b,f): m,n indicate used boundary passive matching incidences; c is the second pole's color after normalization of the first to 0; d indicates an actual direct genuine pair, g genuine connection between poles; k is the interior vertex count modulo K=2 if pi=0, or K=4 if pi=1. The charges are

    a=C_int+S+N_int, b=E+C_int+S+F_int (mod 2), f=[F_int>0].

When f=1, a is set to zero: dropping that sign constraint is a safe relaxation, and positive and mixed actual loop supports agree. This does not alter physical loop types in a lifted witness. The packed key is p+2q+4m+8n+16c+32d+64g+128k+512a+1024b+2048f. Valid keys have p+q+pi*k even, k<K, f*a=0, and d implies c=g=1.

Use sorts S and P, with every physical primitive and every relay seed in both sorts. Flatten consecutive equal operations in an SP expression rooted at a parallel node (or a primitive in the two-vertex case). An S node joins its first two P children then appends P children to the S prefix; a P node joins its first two S children then appends S children to the P prefix. Reversal is allowed. Hence only P-P and S-P series, S-S and P-S parallel are needed, without a thin-end or degree restriction.

For a series join of A,B require q_A+p_B=pi mod2, n_A+m_B<=1, and g_A or g_B. With a chosen interior loop type L, existentially join at common target u and require

    u=y_A+x_B+q_A*p_B+L mod4.

The derived key is (p_A,q_B,m_A,n_B,c_A xor c_B,0,g_A*g_B,k_A+k_B+1,
a_A+a_B+c_A*(k_B+1)+[L=N],b_A+b_B+c_A*(k_B+1)+[L=F],f_A or f_B or [L=F]), with the reductions just stated. For parallel require equal c, at most one direct genuine pair and at most one used passive incidence at each pole. Add each coordinate with its fixed parity carry, xor p,q, add m,n,k,a,b, OR d,g,f. Reversal swaps the two poles and corresponding coordinates and shifts both charges by c*k. These are exact response operations and monotone in both masks.

For final closure require p=q=pi,g=1,k even; for actual terminal loop types L_s,L_t require

    b+c+[L_s=F]+[L_t=F]+pi*(k+2)/2=1 mod2,
    f or [L_s=F] or [L_t=F] or a+c+[L_s=N]+[L_t=N]=0 mod2.

The latter condition is relaxed if a positive loop is present. The response must contain a pair with s0=x+L_s,t0=y+L_t modulo four. Thus checking the relaxed final predicate on any lower response suffices.

## 3. New exterior-context domination

The prior full-antichain approach demanded a lower-mask witness for every derived fragment even when that fragment itself already solved every possible compatible exterior. The following exact context theorem removes those fragments from the search.

### 3.1. Baseline of a physically connected exterior component

Let a component D of the complementary physical graph minus the poles contain k_D interior vertices and have positive numbers d_s,d_t of physical crossing incidences at the respective poles. It contains no direct pole pair. Write p_D=d_s mod2, q_D=d_t mod2 and b_D=E_D+C_D+S_D+F_D as above. Choose a common low phase h in {0,1}, so every vertex's desired residue low bit is its inherited color xor h. This automatically separates every genuine comparison in D, including to the poles when s0 mod2=h, t0 mod2=c xor h. Then the exact baseline set of contribution pairs from D is

    B_D(h) = I(d_s) x I(d_t) intersect {x+y=gamma_D(h) mod2},
    I(d) = {floor(d/2)+j mod4 : 0<=j<=d},
    gamma_D(h)=b_D+h*k_D-(p_D+q_D+pi*k_D)/2 mod2.

Proof: select the crossing endpoint bits arbitrarily with the specified red counts modulo four; their signed partners are fixed. The interior residue low equations are affine equations over F2 in the remaining physical edge bits. The incidence matrix of the connected interior has image exactly the even-sum subspace, by solving along a spanning tree. Thus only the total equation remains. Summing interior half-degrees gives E_internal+(d_s+d_t-pi*k_D)/2, the sum of signed edge incidences introduces S_D, and positive-loop contributions have fixed low bit F_D. Adding floor(d_s/2)+floor(d_t/2) for the boundary coordinates yields the displayed gamma. Conversely the spanning-tree construction realizes every allowed pair. Actual fixed negative, positive or mixed loop types are used; highs are immaterial on the common-phase exterior. This is the [A35 baseline lemma](high-high-parallel-reservoir-agent35.md), here used with both phases simultaneously.

For a fixed parity, the smallest positive degree interval is I(1)={0,1} for odd and I(2)={1,2,3} for even. All larger degrees of that parity contain it (degrees >=3 give Z/4). Consequently the paired baseline (B_D(0),B_D(1)) contains one of the minimal templates indexed only by (p_D,q_D,k_D mod K,b_D), with p_D+q_D+pi*k_D even. In gamma, reducing k_D modulo K preserves its parity value. The same template works for both phases; we never minimize phases independently.

### 3.2. General two-ended exterior library

Assume every nonempty physical component of the complementary graph after deleting the poles touches BOTH poles. There may also be one direct nonempty support pair, consisting of a genuine pair, a signed passive pair, or both. The exterior common-phase response contains the parallel sum of its components' paired baselines, with parity carries. A finite antichain library is constructed as follows.

1. For each of the 8 even / 16 odd allowed connected-component keys, insert its minimal paired mask.
2. Close under parallel addition (two phase masks added separately, boundary carries, xor p,q,b, add k modulo K), keeping inclusion-minimal pairs at each key. A dominated pair may be discarded, since addition is monotone. Finite termination follows from the finite 2x16-bit mask space. Closure under adjoining any primitive is enough for the induction over the number of components; the independent checker instead computes closure under every pair of stored templates.
3. Include all seven direct support pair types, retaining their color difference, genuine flag, matching use, and sign. Also add each direct type to each interior antichain template. If there are interiors we forget the exterior a charge, f, and non-direct matching/connectivity flags; this only admits more potential exteriors. A direct-only exterior retains exact a=sign,f=0.

The exact antichain sizes are 32 even / 56 odd for nonempty interior-only exteriors and 263 / 455 after adding direct types and mixtures. These are tiny overapproximations of possible exterior types, not assertions that every template corresponds to a real graph. Every actual two-ended exterior's common-phase response contains a template of its actual key; this is the only property needed.

### 3.3. Discharge predicates

For a fixed fragment key A and an exterior template B, consider every terminal loop-type pair compatible with the combined parities, total even order and second compatibility equation:
    
    p_A xor p_B=q_A xor q_B=pi,
    k_A+k_B=0 mod2,
    b_A+b_B+c+[L_s=F]+[L_t=F]+pi*(k_A+k_B+2)/2=1 mod2.

For direct-only exterior additionally enforce the first equation if no positive loop is present. Enforce the retained direct color, simplicity and matching guards. Other forgotten exterior constraints are safely relaxed.

Construct the requirement mask Q(A,B,L_s,L_t) on fragment coordinates (s0,t0,x,y) by taking only common-phase pole targets and all pairs (x_B,y_B) in B's corresponding phase row, requiring
    
    s0=x+x_B+p_A*p_B+L_s, t0=y+y_B+q_A*q_B+L_t mod4.

A fragment mask hitting Q gives a proper assignment of the union for that actual exterior, by the baseline construction. A mask is **universal-good** if it hits every such requirement for the general exterior library AND every compatible root-final requirement (the root test is not restricted to common-phase targets). Universal-good is monotone under mask enlargement. All requirement masks may themselves be reduced to inclusion-minimal masks at a fixed key, since hitting a subset implies hitting its supersets.

A mask is **connected-good** if it hits all the requirements for the single connected exterior-interior templates of step 1 (no direct pair). It need not pass the empty-exterior root test. This is also monotone. Counts of minimal requirement masks are 3396 even / 4872 odd for universal-good and 1920 / 3840 for connected-good.

Both predicates concern whole-instance solvability, not universal fullness of a response. In particular a universal-good lower mask is a valid reason to terminate analysis of that fragment; it is NOT inserted as a full response. The existential hit may choose different witnesses for different actual exterior contexts.

## 4. Why these prunings are valid in the SP grammar

Root a biconnected TTSP expression at a parallel node by choosing any original support edge (a compressed path can also serve as the selected factor). In a two-vertex parallel multigraph use its parallel factorization; a single primitive is a root case. For any proper binary subexpression, its complement is a two-terminal SP network:
- A child of a parallel node has complement its sibling in parallel with the parent's complement (empty complement at the root allowed).
- A child of a series node has complement its sibling in series with the parent's complement, with orientations chosen to connect its poles. The parent's complement is nonempty because the root is parallel.

Induction proves the claim at every subexpression, including the incremental S/P prefixes. Every nonterminal core vertex of a TTSP network lies on a pole-to-pole path: this holds in a primitive and is preserved by series and parallel composition. Therefore each component of the physical complement minus the poles meets both poles. For a decorated core, maximal relay paths and their pendant decorations are entirely internal to an atomic factor, and all expression poles are undecorated vertices. Each decoration is connected to its center, so it remains in that center's component. The component property holds in the actual uncompressed physical graph as well. A complement which is a series chain of at least two nonempty factors has a nonempty connected interior, since every internal component of either factor meets the shared junction; it contains no direct pole pair.

In particular, at every series operation, BOTH operands have connected nonempty exteriors, because the whole series operation is a proper subexpression. We use this only for its P operands, a conservative restriction. A connected-good P operand of a series operation suffices to solve the original whole graph. In a parallel operation or at the root we do not use this restricted discharge. A universal-good mask can be discharged anywhere, including at the root.

The existence of a suitable SP expression for every biconnected partial 2-tree follows by the standard degree-two suppression proof given in [A35](full-sp-agent35.md): complete to a 2-tree, choose a support edge and successively eliminate degree-two vertices outside it, combining parallel factors as necessary. With decorations, first suppress maximal rigid paths as in the inherited reduction. None of the actual genuine components becomes hidden from both poles in such a decomposition, since the total genuine graph is connected and interior vertices have no unused physical incidences. Thus the legal-series and parallel guards above hold for all actual operations.

## 5. Relay seeds

For completeness the 206-seed library uses ell=1,2,3 relay centers, at most one passive core edge j (or none), its sign sigma, inherited color difference delta across that edge, and every binary negative-indicator pattern nu of the centers. A fixed outer bit x propagates to y=x xor sigma. At center i the exact list, with its propagated bit z_i, is
    
    1+2*z_i+2*nu_i + ({0,1} if pi=1, {1,2,3} if pi=0) mod4.

Along genuine core edges consecutive residues differ; along the single passive core edge only bit propagation is required. The exact keys from the [relay-path quotient](relay-path-quotient-agent35.md) are p=q=1, d=f=0, m=[j is first], n=[j is last], g=[no passive], c=ell+1-[passive]+delta mod2, k=2ell mod K, a=sigma, b=1+pi*ell+sigma mod2. The quotient proves these lengths suffice for every actual maximal relay path of arbitrary length, preserving key and exact response. The independent checker re-enumerates the 206 list-coloring masks by direct DP, not the generator's closed-form constant-pattern rules. The 7 ordinary physical pair seeds are included as well.

## 6. Finite certificate and proof by induction

A certificate is a list of lower masks at each key and sort. Its checker need not trust that the masks are realized, minimal, or that the generator reached a fixed point. It checks all of the following:
- every primitive/relay seed in both sorts, and every reversal, either is universal-good or contains a stored mask at the derived key/sort;
- every legal series pair (P-P and S-P) either has a connected-good P operand, or for EACH of the three middle loop supports its result is universal-good or contains a stored S mask;
- every legal parallel pair (S-S and P-S, unordered by commutativity) has a result that is universal-good or contains a stored P mask;
- every stored mask passes every relaxed compatible final closure.

In a putative counterexample, universal-good masks cannot occur as lower responses of any subexpression, by Sections 3-4. Likewise a connected-good lower mask cannot occur as a P operand at a series operation. Structural induction therefore supplies a certificate lower mask at every subexpression: start with each seed, then use monotonicity of exact joins and the checked alternatives. At the root, the last check gives a proper assignment, contradiction. This proves Theorems A and B. No finite graph-order bound is imposed. All finite state counts concern masks and exact operations, not a census of graphs.

## 7. Exact implementation and results

The generator and the independent checker are [exterior_palette85.cpp](../sims/exterior_palette85.cpp), [exterior_pruning85.hpp](../sims/exterior_pruning85.hpp), and [verify_exterior85.cpp](../sims/verify_exterior85.cpp). The checker shares no generator header. It constructs connected templates independently by enumerating every degree category 1 through 4 and boundary red counts before the offset, closes their paired masks under all template pairs, constructs requirement masks directly by solving for fragment coordinates, independently enumerates physical 1/3 support pairs, uses literal relay list DP, and checks all legal pair combinations using an independent middle-coordinate sumset algebra. It accounts for every binary pair, separating connected-context discharges from the three-loop obligations.

Local clean run with g++ -O3 -mavx2 -std=c++17:
    
    FIXED pi=0 S=387 P=762 records=1504 tests=1292944 good=1278724 connskip=17888 covered=12716
    VERIFIED pi=0 masks=1149 series_pairs=348603 parallel_pairs=128048 connected_skips=15392 obligations=1129256 exterior_discharges=1116582 lower_covers=12674
    FIXED pi=1 S=583 P=578 records=1217 tests=864130 good=844197 connskip=0 covered=18716
    VERIFIED pi=1 masks=1161 series_pairs=235408 parallel_pairs=156319 connected_skips=0 obligations=864130 exterior_discharges=844197 lower_covers=19933

The obligations include seed and reversal checks, and three checks per non-discharged series pair. Both checker processes exited zero. Local certificate SHA256:
    
    ext85-0.txt  57c70d12d9b44e3e348f098c1e68932390fa572e323f71d6ecf2a7a6ead789ca
    ext85-1.txt  9205f29a65fe3ac15b27bde87b2b2baaf73f040ee113d55d18a52cfc20bbb595

Exact source blobs: generator 89da3a843018e7a4f9ecf4cd6dc5ffe1eab9fe52, pruning header 627c85910bff4a6a33597a23ae68da2fb5fb8e0c, verifier ffc22da41471fcadf731fdf457b6cc6a4684a1b4. Push-only CI source revision [5511bca2](https://github.com/FlareZ123/sniper/commit/5511bca2e35910309b0cf4dcff0a3d3ddb42cec3), branch ci/agent85; [matched workflow 49482745046](https://github.com/FlareZ123/sniper/actions/runs/49482745046) was queued at the first check. The local certificate suffices for the stated independent implementation verification; no CI success is inferred from queued status. Replay commands from the sims directory:
    
    g++ -O3 -mavx2 -std=c++17 exterior_palette85.cpp -o generator
    g++ -O3 -mavx2 -std=c++17 verify_exterior85.cpp -o verifier
    ./generator 0 1 && ./verifier 0 ext85-0.txt 1
    ./generator 1 1 && ./verifier 1 ext85-1.txt 1

This replaces the pending large ordinary even and seed-augmented SP closure obligation with a much smaller context-sensitive proof. The broader fixed-pair problem, independent identity review of the structural reductions, and literature priority remain open.
