# Divisor-class rounding on blockwise uniform subdivisions

Agent 93, 2026-12-09. Analytic companion theorem to Dropuljić–Len, arXiv:2511.19138v3, Question 1.2. Independent review and scoped novelty assessment pending. This does not resolve the unrestricted question.

## 1. Statement

Let G be a finite connected loopless multigraph obtained by gluing, one vertex at a time, blocks of the following types:
- a bundle of m>=1 parallel edges between two vertices (m=1 includes a bridge);
- a simple cycle of length n>=3.

Let H replace each edge of a block B by an internally disjoint path of length L_B>=1, the same integer length within B but potentially different lengths in different blocks. Thus all banana trees and ordinary cactus graphs are included. For every integer r>=0,

    gon_r(H) = gon_r(G).

Stronger downward statement: for every effective divisor D on H, there is an effective divisor A on G of the same degree such that rank_G(A) >= rank_H(D). A can be chosen independently of all debt placements. The same holds for any finite connected G assembled by vertex gluings of blocks satisfying the local domination property in Section 3.

We use the usual Baker–Norine rank convention, and the negative Laplacian: div f(v)=sum_{w~v}(f(w)-f(v)), counting edge multiplicities. Equivalence means difference div f for an integer-valued firing potential f. The upper direction uses the standard rank-determination theorem for old vertices of a loopless subdivision; the lower direction is proved explicitly below without rank determination or an assumption of intermediate legal firings.

## 2. Path normalization and exact local slope inequality

Take an effective divisor on H. On any subdivided edge path of length L, if two chips lie in its open interior at positions i<=j, fire the interval of vertices from i to j (once each). If i=j this requires two chips at that vertex; otherwise one chip at each boundary vertex suffices. The resulting effective divisor moves those two chips outward to i-1 and j+1 and changes no other chip. The firing potential vanishes at the original endpoints. Label the chips initially on this path and track their positions, including any moved to endpoints. The sum of their squared positions increases by 2(j-i)+2>=2 and is bounded above by L^2 times their number. Hence the process terminates with at most one chip in the open interior. Repeat on each original edge independently; all moves only add chips to old vertices. This gives an equivalent effective divisor, still denoted D, with I_e in {0,1} interior chips on each path e.

Consider any integer potential f on H for which D+div f is effective at every new vertex. At old vertices it need not be effective. On a path from p to q of length L, write s_j=f(j)-f(j-1) for j=1,...,L, d_j=D(j) for 1<=j<L, and delta=f(q)-f(p)=sum_j s_j. At interiors the effectiveness condition is d_j+s_(j+1)-s_j>=0. In particular total downward variation T=sum_j max(0,s_j-s_(j+1)) is at most I=sum_j d_j<=1. Thus every slope is at least s_1-I and at most s_L+I.

Set c=ceil(delta/L). If s_1>c, then s_1>=c+1 (integrality), every later slope is >=c, and delta>cL, impossible. Also delta<=L(s_L+I), so c<=s_L+I. Therefore the exact endpoint bounds are

    gain at p = s_1 <= c,
    gain at q = -s_L <= -c+I.                   (1)

These inequalities include L=1 and negative delta. No real rounding of a firing count is assumed: c is an integer. In the equal-endpoint case delta=0, apply the first inequality in each direction to deduce that neither endpoint gains any chips, even if an interior chip is present.

## 3. Local domination

For a block B let P be the part of D supported on the new vertices of the subdivided block H_B. We seek an effective divisor A_B supported on old B-vertices, of degree deg P, fixed before choosing f, such that for every integer f on H_B with P+div f effective at new vertices there is an integer g_B on B satisfying

    A_B(v)+div_B g_B(v) >= div_(H_B) f(v)       (2)

at each old vertex v of B. Old vertex chips are deliberately excluded from P and A_B.

**Parallel-edge bundle.** Orient the bundle from p to q and place every interior chip at q, so A_B=(sum_e I_e) q. The potential difference delta=f(q)-f(p) is common to the paths, and they all have length L_B. Use g_B(p)=0, g_B(q)=ceil(delta/L_B). Summing (1) over m paths proves (2) at p and q. In particular the rounding is independent of every possible target or debt.

**Simple cycle.** Number the n old vertices 0,...,n-1 around the cycle and the N=n L_B vertices of H_B by 0,...,N-1, with old j at j L_B. On a cycle of length N, integer divisors are equivalent iff they have the same degree and the same weighted moment sum_i i D(i) modulo N. Necessity follows by summing the Laplacian and its weighted sum modulo N. For sufficiency, a degree-zero difference x_i can be written as consecutive differences of integral slopes s_(i+1)-s_i=x_i, because sum x_i=0. The sum of any such periodic slopes is congruent modulo N to minus the weighted moment of x (up to cyclic index convention). If this moment is zero modulo N, shift all slopes by the same integer so their sum becomes zero, then integrate them to a periodic integral potential. This proves the equivalence criterion, also for signed divisors. Every class of positive degree S on C_n has an effective representative: put S-1 chips at 0 and one at the vertex equal to its moment modulo n.

Let M=deg P and J be its moment modulo N, taken in [0,N-1]. Choose A_B as follows. If M=0, take zero. If M>0 and J is divisible by L_B, take M-1 chips at old vertex 0 and one at old vertex J/L_B. Otherwise take all M chips at old vertex 0. This choice depends only on P.

Given f, let h_v=div_(H_B) f(v) on old vertices. By the zero sum of a Laplacian and interior effectiveness,

    S = M - sum_v h_v = sum_new (P+div f)(v) >=0.

The signed divisor X=A_B-h on C_n has degree S. If S>=1 it has an effective representative by the preceding cycle observation, proving (2). If S=0, all new vertices of P+div f are zero. Hence the old-supported lift of h is equivalent to P on C_N, so J is divisible by L_B and the moment of h on C_n equals J/L_B modulo n. Therefore X has degree zero and zero moment, and is equivalent to zero. This also proves (2). Neither case requires an effectiveness assumption on h itself.

## 4. Global rounding and all-rank equality

Normalize D as in Section 2; let D_old be its restriction to original vertices. Put

    A = D_old + sum_B A_B.

The block interiors are disjoint, so A is effective and deg A=deg D. For any effective debt E on G of degree r=rank_H(D) (or any nonnegative r<=rank_H(D)), the same E supported on old vertices of H has an integer potential f with D-E+div_H f effective. At all new vertices this is precisely the hypothesis of (2) for the corresponding block. Obtain g_B independently for each B. Because the blocks are glued along a tree of single-vertex intersections, one can add a constant to each g_B so their values agree at every shared old vertex: root the block-cut tree and successively match the already assigned attachment vertex. No edge gradients change. They now define a single integer potential g on G. Sum (2) at each old vertex, counting its D_old and E only once, to get

    A-E+div_G g >= (D-E+div_H f)|_(V(G)) >= 0.

Thus rank_G(A)>=r and gon_r(G)<=gon_r(H). Notice that no old vertex receives fictitious chips from two copies of a cut vertex.

For the converse, fix a divisor A on old vertices with rank_G(A)>=r. For each degree-r debt E on old vertices, choose an integer g with A-E+div_G g effective. On each subdivided block H_B, define the potential at old vertices as L_B g(v) plus a block-dependent integer constant and interpolate linearly with integral slope g(q)-g(p) on each length-L_B edge path. The block-cut tree again permits the constants to match at shared vertices. New vertices have zero Laplacian and the old Laplacian equals div_G g. Thus A-E is equivalent to an effective divisor on H for every old-supported E. The old vertices of a loopless model form a rank-determining set in its metric realization (Luo, JCTA 118 (2011), Thm 1.6); discrete and metric ranks agree on vertex-supported divisors of a unit-length graph (Hladký–Král'–Norine, JCTB 103 (2013), Thm 1.3). Apply these two results to H with unit lengths and its G-model with lengths L_B. It follows that rank_H(A)>=r. This proves gon_r(H)<=gon_r(G), including r=0 and the single-vertex graph. In particular all uniform subdivisions of the stated block class have identical complete gonality sequences, and tightness with its first gonality is preserved. By van Dobben de Bruyn–Smit–van der Wegen (2022), Thm 1.3, the same gonality sequence holds for the associated unit metric graph.

The statement is stronger than simply preserving an already old-supported divisor. General rank equality of old-supported divisors does NOT imply equality of minimum degrees, since subdivided divisors can be supported at new vertices. The downward rounding above is essential.

## 5. Separate arbitrary-length high-cut attachment lower bound

Let G0 be any connected loopless graph (it may already be a subdivision) of gonality at least k0>=1. Attach a connected block B along exactly one root vertex p of G0, with q>=1 other old vertices. Assume every nontrivial old-vertex cut of B has >=k0+q edges. Replace edges of B by arbitrary positive-integer-length paths (no equal-length condition), forming H. Then

    gon_1(H) >= k0+q.

Proof: Suppose effective normalized D has rank at least one and degree d<k0+q. For any old vertex v, choose effective D'=D+div f with D'(v)>=1. If f takes different values on two old vertices of B, take an integer level set S of f separating them. At least k0+q subdivided edges cross this cut, since each old B-edge crossing the induced old cut contributes a distinct crossing along its path. Every crossing from inside S to outside has integral positive difference f(in)-f(out)>=1. Thus D(S)-D'(S)>=k0+q>d, impossible. So f is constant on old vertices of B. By the zero-difference case of (1) in BOTH orientations, no B-edge can contribute a positive gain at either old endpoint. For each fresh old vertex v, using D' with a chip at v gives D(v)>=1. For a target in G0, restrict f to G0 and remove the contributions of B-paths: the only shared old vertex p has nonpositive B contribution, so D|G0+div_(G0) f|G0 is effective and has a chip at the target. Hence D|G0 has positive rank. Counting its degree plus the q compulsory chips gives d>=k0+q, contradiction.

For a quasi-banana attachment, B consists of a fresh K_q with k0+1 parallel edges from p to each fresh vertex. A cut separating t fresh vertices from p has size t(k0+1+q-t), at least k0+q because (t-1)(k0+q-t)>=0. Starting at a single vertex and applying the bound recursively proves that every arbitrary subdivision of a quasi-banana graph has gonality at least its original number of vertices. For blockwise uniform subdivisions the old rank-two witness of degree k+1 lifts; this yields tightness and gonality k. This specialization is not claimed new: Dropuljić–Len v3 Theorem C already proves uniform subdivision and equilateral metric preservation for quasi-banana graphs, and its Lemma 5.5 has the closely related cut argument. The result here isolates the general high-cut attachment principle with arbitrary-length paths.

## 6. Status and reproducibility

- [Formal arithmetic core](../sims/SubdivisionRounding93.lean), exact Git blob 5c743ac215cbd51c96636bf97bda2c59b425e861. Locally compiled on Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Eight named axiom audits passed; each uses only a subset of propext, Classical.choice, Quot.sound. They prove the exact integral endpoint inequalities, total downward-variation bound from interior effectiveness, ceil specification including negative delta, normalization energy, cut size and quasi-banana cut arithmetic. The graph gluing, cyclic moment and rank-determining dependency are analytic, not fully Lean formalized.
- Source: Dropuljić–Len, [On gonality-tight graphs, arXiv:2511.19138v3](https://arxiv.org/pdf/2511.19138), 24 July 2026, printed p.4, Theorem C and Question 1.2. v1 Q1.3 is now answered for quasi-banana graphs by the authors. The direct PDF text was accessible; requested rendered screenshot failed in this environment. No claim to a new solution of v1 Q1.3 or of the unrestricted Q1.2.
- van Dobben de Bruyn–Smit–van der Wegen, [Discrete and metric divisorial gonality can be different](https://arxiv.org/pdf/2106.12568), JCTA 189 (2022) 105619, DOI 10.1016/j.jcta.2022.105619, Thm 1.3 and §2.3–2.4 (rank-determining and rank equality). Their tricycle counterexamples show that the cycle-block gluing hypothesis cannot simply be dropped.
- Beougher et al., [Chip-Firing Games on Banana Trees, arXiv:2510.03499v1](https://arxiv.org/html/2510.03499v1), §5–6: they explicitly suggest studying metric banana trees; Conj. 6.1 quantifies over all graphs, not just banana trees. The present result covers unit/equilateral-per-block lengths; arbitrary unequal lengths inside a multi-edge block are not covered.
- A bounded search for discrete/metric gonality invariance on cactus and banana-tree graphs did not identify this exact divisor-class projection theorem. This is not exhaustive novelty clearance.
- Remaining main obligation: a non-roundable positive-rank subdivision divisor on a genuinely gonality-tight graph, or a mechanism ruling out such a divisor. The all-graphs genus/sequence conjecture and Q1.1 remain open. No original-solution count increment.
