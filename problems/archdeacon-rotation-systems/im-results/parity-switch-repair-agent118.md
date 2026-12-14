# Parity-switch repair: arbitrary integer skew edits without local interpolation restrictions

Agent 118, 2026-12-14, issue #5124. Author-level reduction and structural partial theorems, pending independent review and external priority. Not a solution of Archdeacon's unrestricted conjecture. The external ingredient is Marcus Schaefer and Daniel Štefankovič, [Crossing Numbers of Complete Graphs: the independent odd crossing number](https://arxiv.org/abs/2611.21516), arXiv:2611.21516v1, submitted 16 Nov 2026, Theorem 1: iocr(K_n)=H(n). Its definition counts unordered pairs of independent edges crossing an odd number of times, with adjacent-edge crossings allowed. We use that theorem, not a purported new proof of it.

## 1. Parity-even skew comparison theorem

Let rho_a(b,c)=-rho_a(c,b) be arbitrary odd integers for distinct a,b,c. Define alpha_a(b,c,d)=rho_a(b,c)+rho_a(c,d)+rho_a(d,b). For ordered q=(a,b,c,d), set adjusted signs (A,B,C,D)=(alpha_a(b,c,d),-alpha_b(a,c,d),alpha_c(a,b,d),-alpha_d(a,b,c)) and the three pairing values
\[
 L=(A+B-C-D,\ A-B+C-D,\ A-B-C+D)
\]
in order ab|cd, ac|bd, ad|bc. Changing quartet order acts by a signed permutation on L, so the mod-2 values of L/4, when integral, are independent of this convention. Since A,B,C,D are odd, the three L coordinates have the same residue modulo 4 (all 0 or all 2). Call q parity-even when that residue is 0.

**Theorem.** If every quartet is parity-even, the binary vector b_{ab,cd}=L_{ab|cd}/4 mod 2 is the independent crossing-parity vector of a drawing of K_n. In particular the number of unordered independent edge pairs with L/4 odd is at least H(n). No cyclic comparison, local ND, exceptional row, or genericity hypothesis is needed. This can be strictly stronger than counting nonzero real L.

**Proof.** Use the convex drawing with vertices 1,...,n in clockwise order. Its raw linear comparison rho^0_a(b,c)=+1 for b<c and -1 for b>c gives raw alpha^0=+1 on sorted triples, adjusted signs (+,-,+,-) on sorted quartets, and L^0=(0,4,0). Thus b^0=L^0/4 mod2 is precisely the convex drawing crossing vector.

The difference rho-rho^0 is even. Each sorted triple T=(a,b,c) has three independent comparison increments on rho_a(b,c), rho_b(a,c), rho_c(a,b). Write the corresponding changes in its three adjusted core signs when outsider x is appended last as u,v,w respectively; these are even integers (alternating signs +,-,+). Their contribution to the three scaled pairing coordinates on (T,x) is
\[
 k_T=(u+v-w,\ u-v+w,\ u-v-w).
\]
In particular k_T/2 is integer and all three entries have common parity t_T=(u+v+w)/2 mod2. The same triple increments on any quartet containing T contribute a signed permutation of k_T; this follows by permuting the ordered quartet. No other quartets change. This is the signed-permutation algebra of [A57](exceptional-core-agent57.md), now used modulo 4 and 8.

Since original and final L are divisible by 4, every quartet Q has sum_{T subset Q} t_T=0 mod2. Thus t is a 2-cocycle on the full simplex. To remove it, fix vertex v. On unordered pairs not containing v put g_{ab}=t_{vab}, and put g_{va}=0. For every triple abc, g_{ab}+g_{ac}+g_{bc}=t_{abc}, immediately for triples containing v and by the quartet identity otherwise.

Choose integer bits h_{ab} on ordered pairs with h_{ab}+h_{ba}=g_{ab} mod2 (e.g. put g at the increasing orientation and zero at the other). Make the row gauge change
\[
 \rho_a(b,c)\longmapsto\rho_a(b,c)+2(h_{ab}-h_{ac}).
\]
It does not change any alpha, hence does not change L or b. At a triple T its change in t_T is exactly g_{ab}+g_{ac}+g_{bc} modulo 2, because the two directed h terms for each unordered pair occur once across its endpoint rows, and signs disappear in parity. Therefore after gauging every t_T=0, so every component of k_T is divisible by 4.

For each triple T and each marked vertex z in T, assign a binary switch x_{T,z} equal to k_T/4 mod2 on the pairing in which z is paired with the outsider. For independent edges ab and cd, their crossing-parity difference from the convex reference is now exactly
\[
 b_{ab,cd}+b^0_{ab,cd}
 =x_{\{a,b,c\},c}+x_{\{a,b,d\},d}
  +x_{\{a,c,d\},a}+x_{\{b,c,d\},b}. \tag{1}
\]
Indeed the four triples in the quartet are precisely the four contributing comparison triples; signs do not matter modulo 2.

Each x_{T,z}=1 is an edge–vertex switch: reroute the edge T minus z by a thin finger detour around z. The detour approaches along a path avoiding vertices and the rerouted edge, loops once around a sufficiently small disk at z, and returns along the other side of the path. Outside the disk, crossings with other edges are added in pairs; at the disk each edge incident with z is crossed once. Thus among independent edge pairs exactly the coordinates in (1) involving this switch are toggled. A simple detour is possible since the complement of an embedded arc is path connected, using general position and two close parallel tracks, and switches can be repeated finitely many times, preserving a valid drawing with finite crossings. Adjacent crossings are permitted in iocr. Starting from the convex drawing and performing all prescribed switches realizes b. Schaefer–Štefankovič Theorem 1 gives the inequality. QED.

Conversely every binary edge–vertex switch assignment is obtainable by adding pairing shifts k_T=4 x_T: the inverse
\[
 u=(k_1+k_2)/2,\quad v=(k_1-k_3)/2,\quad w=(k_2-k_3)/2
\]
gives even integer comparison increments. Therefore the parity-even skew repair domain contains the entire affine binary switch code. This does not claim that a drawing parity vector has a unique switch representation.

## 2. Arbitrary odd-cocycle repairs; exact binary optimizer

Start with an abstract rotation system. Its ordinary adjusted signs are +/-1. Write p,e,o for planar, even nonplanar, and odd quartet counts. Let O(Q) be the odd indicator. As A80/A12 show, O is a 3-cocycle: its sum on the five quartets of every 5-set is zero mod2. Hence there exists a binary triple cochain t with delta t=O; for example, fix v, choose t_T=O(v union T) when v not in T and 0 otherwise. One may choose any representative, e.g. a sparse one minimizing its support.

For every triple T use the three pairing shifts
\[
 k_{T,j}=2t_T+4x_{T,j},\qquad x_{T,j}\in\{0,1\}. \tag{2}
\]
They have common residue modulo 4, so their inverse comparison increments are even integers. All final quartets are parity-even because their residue L mod4 is 2O and the correction adds 2 delta t. For each pairing coordinate j of Q its resulting parity is
\[
 b_{Q,j}=\left(L_{Q,j}+\sum_{T\subset Q}\sigma_{Q,T,j}\,2t_T\right)/4
            +\sum_{T\subset Q}x_{T,j(Q,T)}\pmod2, \tag{3}
\]
where the signed permutation sends the marked vertex of T paired with its outsider to coordinate j, and sigma is its sign (the integer numerator is divisible by 4). Thus **every** assignment in (2) is admissible, even with arbitrarily many edited rows and repeated core pairs. We can minimize the Hamming weight of (3) by exact binary linear-code optimization, optionally restricting x to selected triples for sparsity, or using all x for the full edge–vertex switch domain. The resulting weight always bounds H from above. No real linear ND condition is needed, and multiples of 8 in L are now free.

For example, consider the symmetric difference of a collection of full triple-stars: t_T=1 on chosen cores, 0 otherwise. If every even quartet containing selected cores contains exactly two, and their overlap graph is a forest, impose the three signed cancellation equalities at each overlap, choosing k_T components +/-2. Such a solution always exists by propagation along each tree, from three independent binary signs at a root. Every even quartet is unchanged, and each odd pairing has a uniform half chance of vanishing modulo 8: the number of incident selected cores is odd, and simultaneously reversing every selected shift toggles its final parity. Consequently H<=e+3o/2, with no bound on repeated-pair vertices and no geometry of row orders. Optimize among the overlap solutions to improve the bound. This extends the local admissibility hypotheses in [A90 correlated-star repair](correlated-stars-agent90.md) and [A118 forest ND](simultaneous-pair-rank-agent118.md); the cancellation count itself is not new for their earlier restricted classes.

For arbitrary overlap patterns, enforce preservation of all even coordinates by binary affine equations from (3). An even quartet with four selected cores only requires cancellation modulo 8, not exact cancellation over R. Thus even overlaps and signed cycles can be treated by ordinary XOR linear algebra; consistency is a genuine issue, not assumed. On an odd quartet, a parity-one coordinate corresponds to a nonzero generalized crossing, but a parity-zero coordinate may be an even nonzero crossing and is correctly free for iocr.

## 3. Even-preserving completion criterion, independent of t

For a fixed R, let b0 be the convex parity vector and D the binary switch matrix from (1), with three variables per triple. Test the linear system
\[
 (b^0+Dx)_{Q,j}=L_{Q,j}/4\bmod2 \quad\text{for every even }Q,j. \tag{4}
\]
This test does not require any choice of cocycle representative t. If consistent, then **H(n)<=e+3o/2**. Proof: choose a solution x. For any t with delta t=O, let y_{T,z}=t_T for all three marked vertices. Equation (1) gives (Dy)_{Q,j}=O(Q) for every j. Hence x and x+y preserve every even crossing, and their odd-coordinate bits are complementary. The smaller total weight on odd coordinates is at most 3o/2. Both are actual drawing parity vectors by the finger-move construction. More precisely, the exact optimum among solutions of (4) can be computed on its affine nullspace; if its odd-coordinate weight is <=o, the original conjecture follows for R. One may relax preservation of selected even coordinates as a trade-off in the same code optimization.

### An obstruction to automatic even preservation

For any drawing parity vector of form b=b0+Dx, let h_Q=sum_j b_{Q,j} mod2. Then
\[
 h_Q=1+\sum_{T\subset Q}y_T,\qquad y_T=\sum_{z\in T}x_{T,z}. \tag{5}
\]
Each triple contributes its three marked variables once to the three pairings. Therefore on any mod-2 3-cycle of quartets C (every triple contained an even number of times), sum_{Q in C} h_Q=|C| mod2. In particular, even-preserving completion requires the number of even nonplanar quartets on every all-even 3-cycle to have parity |C|.

The following explicit 8-vertex cyclic rows, in vertex order 0,...,7, violate this necessary condition:
    4 1 2 6 5 3 7
    7 5 4 6 2 0 3
    3 5 6 0 7 4 1
    1 0 2 5 4 6 7
    6 3 2 1 7 5 0
    3 4 0 6 1 2 7
    1 2 7 5 4 0 3
    1 0 4 2 5 6 3
The cycle consists of these 19 quartets, written as four-digit labels:
    0134 0135 0146 0156 0347 0356 0367 0456 0457 0567
    1235 1236 1256 1346 2357 2367 2567 3456 3457
Of their incident triples, 36 occur twice and one occurs four times. All 19 quartets are even; five planar (0135,0146,0156,0356,0567), fourteen nonplanar. Thus (5) demands odd parity but preservation gives even. This is an exact obstruction, not a conjectured failure. The [standard-library checker](../sims/arch_parity118.py) verifies the rows, full p/e/o=(12,24,34), the cycle and contradiction. The system has np=58>H(8)=18; it is NOT a counterexample to Archdeacon. It refutes the stronger intermediate proposal that every R can be completed while preserving all even crossing parities (indeed even preserving only their counts would fail on this cycle).

## 4. Remaining obligation

The independent odd crossing theorem removes the previous local ND bottleneck for integer parity corrections, but not the difficult global support optimization. A proof of Archdeacon would follow from constructing, for every R, a vector of form (1) with total weight <=e+o. The stronger pointwise proposal of at most one crossing per nonplanar quartet and none per planar quartet is a natural finite feasibility target; it does not follow from the even-preserving criterion. The 8-vertex obstruction shows why automatically extending even signs cannot be the whole solution.

A prospective path is to use the 3-cycle obstruction structure to quantify the cost of relaxing even preservation, and optimize jointly with odd-coordinate cancellation. Local inequalities for 5-sets and larger compatibility may also bound the cost of root-based parity completions. No unconditional coefficient improvement or original solution count is claimed at this checkpoint.
