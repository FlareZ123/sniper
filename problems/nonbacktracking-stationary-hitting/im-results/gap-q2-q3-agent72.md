# Exact vertex non-backtracking Kemeny gap: Questions 2 and 3

Agent 72, 2026-12-10. Complete candidate answers to Questions 2 and 3, §5 of Breen, Kempton, Knudson and Shumway, *On defining Kemeny's constant for non-backtracking random walks*, [arXiv:2510.06650v1](https://arxiv.org/html/2510.06650v1), journal DOI 10.1016/j.laa.2026.02.034. The definitions and the actual numbered questions were checked in the October 2025 preprint HTML. Question 2 asks whether equality of the two vertex Kemeny constants implies Condition 3.2 (the conditional mean return time does not depend on the first step). Question 3 asks for bounds on their difference. We prove the converse in Q2 and an explicit, degree-sensitive upper bound in Q3, of best possible order in the vertex count. A graph-only characterization relevant to Q1 is an additional companion; it is not counted as another original solution here.

## Setting and statement

Let G be a finite connected simple graph of minimum degree at least two, not a cycle, n vertices, m edges, q=2m arcs. Write d_v for degrees. Let P be the arc transition matrix, with transition xy -> yz of probability 1/(d_y-1) when z != x. Let R reverse arcs, Π=11^T/q and Z=(I-P+Π)^(-1). For A_v the d_v arcs leaving v, r_v(i) is the conditional expected first return time to v given first step along port i. Write π_v=d_v/q, K_hit for the stationary vertex-start and vertex-target first-hit mean (Definition 3.1, hitting time zero at the target), and K_trace=tr(Z_v)-1, where Z_v is the projected arc fundamental matrix of Definition 3.6. In particular tr(Z_v)=Σ_v 1^T Z[A_v,A_v]1/d_v.

Let U_v(i,j) be the probability that the excursion starting along port i first returns to v through incoming port j, **before** choosing its next departure. Let u_v=1/d_v times the all-ones vector, and p_v=r_v/q. Then
\[
 K_{\rm hit}-K_{\rm trace}
 =\sum_v \kappa_v,\qquad
 \kappa_v=d_v(p_v-u_v)^T((d_v-1)I+U_v)^{-1}(p_v-u_v).
\]
In particular
\[
  \sum_v\sum_{i=1}^{d_v}\frac{(r_v(i)-q/d_v)^2}{q^2}
  \ \le K_{\rm hit}-K_{\rm trace}\ \le
  \sum_v(1-1/d_v)<n.
\]
Equality of the constants holds if and only if Condition 3.2 holds at every vertex. The maximum difference over n-vertex graphs has order Θ(n) (even for an aperiodic subsequence). Both statements refer to the literal source definitions, not an arc-space Kemeny constant.

### 1. Arc-chain facts and exact quadratic identity

P is doubly stochastic, and P^T=RPR. The arc chain is irreducible: for any arc uv, the component of v in G with the edge uv deleted contains a cycle. If that deletion disconnects G, a tree component would have at least two leaves, but only v could have degree below two. If the deletion does not disconnect G and leaves a tree, G is unicyclic and minimum degree two forces a cycle graph. Follow a shortest path from v to a cycle avoiding uv, go around the cycle once, reverse that path, and exit along vu. The path meets the cycle only at its endpoint, so no immediate reversal occurs. Thus an arc can reach its reverse. Connectivity then permits travel between arbitrary arcs by replacing forbidden reversals with these detours. Finite irreducibility gives finite hitting and return expectations and the inverse defining Z. No aperiodicity is needed for the inverse version; if the source is read as requiring a convergent ordinary power series, the same result holds on its aperiodic domain. Z1=1 and Z(I-P)=(I-P)Z=I-Π.

Fix v, abbreviate d=d_v, A=A_v, s=1_A, G_0=Z[A,A], r=r_v, H=mean of the tail-process first hitting time over uniform initial arcs. Define h_e as that expected first hitting time, zero when e∈A. Starting on arc (x,y) means the initial vertex is x and the first step is y, so this is precisely the source vertex experiment conditional on its first step. For e∈A, r_e=1+(Ph)_e. Therefore (I-P)h=1-r^A, where r^A is extended by zero off A. Summing gives Σr=q, and multiplication by Z gives h=(H+1)1-Zr^A. On A,
\[
 G_0r=(H+1)1,\qquad r=\bar r1+\delta,\quad \bar r=q/d,\quad1^T\delta=0.
\]
The target-specific contribution to the difference is
\[
 \kappa=\frac d q(H+1)-\frac1d1^TG_01
       =\frac1q1^TG_0\delta.
\]
Indeed Σ_v d_v/q=1, and π-weighted averages of H are exactly K_hit. This allocates the trace subtraction of 1 over the target weights.

For the nonsymmetric block G_0 there is a useful exact reversal relation. Let D=(J_d-I_d)/(d-1). Then G_0^T1=D G_01. To see it, Ps=Rs, Z^T=RZR, ZPs=Zs-s+(d/q)1; hence for e∈A, (Z^Ts)_e=(Zs)_{Re}+d/q since Re∉A. The equation (I-P)Zs=s-(d/q)1 evaluated at Re makes this quantity (PZs)_{Re}, the average of (Zs) on outgoing ports other than e. This proves the relation. Since δ is centered, 1^TG_0δ= -δ^TG_01/(d-1). Multiplying G_0r=(H+1)1 by δ^T gives δ^TG_0δ=-\bar rδ^TG_01. Consequently
\[
 \kappa=\frac{d}{q^2(d-1)}\delta^TG_0\delta. \tag{1}
\]

Now U is symmetric by reversal of each excursion path (the probabilities of interior nonbacktracking transitions are unchanged). It is row stochastic since return is almost sure. It commutes with D, and the first-return matrix to A in the arc chain is E=UD, where D chooses the next departure after the return. E is irreducible as the first-return chain on a nonempty subset of a finite irreducible chain. Set y=Zδ^A. Then (I-P)y=δ^A, so y is harmonic off A and (I-E)y_A=δ by first-return elimination; this can also be obtained by solving the finite killed-chain linear system. On centered vectors E=-U/(d-1). All U eigenvalues belong to [-1,1]. B=(d-1)I+U is positive definite: automatic for d≥3, and for d=2 a centered eigenvector of U with eigenvalue -1 would give E a second eigenvector of eigenvalue 1, contradicting irreducibility. The constant eigenvalue of B is d. Thus δ^TG_0δ=(d-1)δ^TB^{-1}δ. Substitution in (1) gives the displayed formula with p-u=δ/q. Since B≤dI, κ≥||δ||²/q². In particular κ≥0, with equality precisely when δ=0. Summing proves the full equivalence in Q2.

### 2. First-return probabilities as a resistor problem

Split v into d boundary leaves t_i corresponding to its incident ports. Suppress every remaining degree-two chain, retaining its original length for later averaging. Interior vertices are now branch vertices of original degree at least three. Multiple edges and loops are allowed in the reduced graph, with loops having two incident ports. All components touch the boundary by connectedness of G. A component without any branch vertex is a path joining two distinct boundary leaves; its U block is a swap of those two ports. In other components each terminal chain leads to a branch.

For arbitrary boundary values β_i let a directed-edge value be the expected β at absorption (at the first incoming boundary port), with incoming-to-boundary value β_i. By deterministic motion along degree-two chains, the value along either direction of a suppressed chain is constant. At a branch x, denote the outgoing values by a_j and incoming by b_j (opposite directions on the same port). The rule b_j=Σ_{k≠j}a_k/(d_x-1) implies that both means equal μ_x, and
\[
 \mu_x=b_j+(a_j-b_j)/d_x,\qquad \sum_j(b_j-a_j)=0.
\]
For an internal edge xy, write a for x→y and b for y→x, so
\[
 \mu_y-\mu_x=(a-b)R_{xy},\qquad R_{xy}=1-1/d_x-1/d_y>0.
\]
The flux out of x is b-a=(μ_x-μ_y)/R_xy. For a terminal i at branch x, the outgoing value toward the boundary is β_i, and the incoming value from the boundary is (Uβ)_i. Hence
\[
 \beta_i-(U\beta)_i=(\beta_i-\mu_x)/R_{ix},\qquad
 R_{ix}=1-1/d_x\ge2/3.
\]
These are exactly harmonic voltages and currents for conductances 1/R. A loop has zero flux; the formulas for its two ports agree. On branch components the boundary energy is
\[
 \beta^T(I-U)\beta=
 \sum_{xy}(\mu_x-\mu_y)^2/R_{xy}+
 \sum_{ix}(\beta_i-\mu_x)^2/R_{ix},
\]
where the first sum uses internal undirected edges once. This follows by summing the flux equations times the vertex voltages and using zero divergence in the interior. Harmonic voltages minimize the displayed energy among extensions with fixed boundary: expansion around the harmonic solution cancels the cross term by zero divergence, leaving a nonnegative quadratic. Testing all interior voltages zero gives energy≤(3/2)||β||² for every β on the branch ports. Thus U on those ports has all eigenvalues≥-1/2. For the other ports U is a direct sum of swaps.

### 3. Convex decomposition of return means

For fixed i, the excursion mean r_i equals the sum over arcs e of the probability of absorption at port i when starting from e (including immediate absorption at an incoming boundary arc). To verify, expand the expected excursion length as the sum of expected visits to each directed edge from the first outgoing edge through the first incoming return edge, inclusive. Reverse each initial segment from outgoing i to the visited edge: its probability is identical by symmetric interior scattering, and it becomes a first-absorption trajectory from the reversed visited edge to incoming i. The reversal bijection includes the length-zero segment when starting at the incoming boundary; all other segments avoid the boundary before their last edge. Nonnegative summation and finiteness of the return mean justify this expansion. Reversal permutes the arc set. Thus p=r/q is the uniform average of the vector-valued absorption probabilities over the original directed edges, or equivalently the mean over original undirected edges of their two-direction averages.

Write e_i for a coordinate unit vector, U_i for its U column (also the row by symmetry), and w_i=(e_i+U_i)/2. The two-direction average on a terminal chain, or on a direct two-port path, is w_i. For an internal edge the algebraic identity
\[
 R_{xy}(a+b)=(1-2/d_y)\mu_x+(1-2/d_x)\mu_y
\]
shows that the average (a+b)/2 is a convex combination of its endpoint voltages. These formulas apply coordinatewise to vector-valued absorption probabilities and to every original edge of a chain. A branch x adjacent to a terminal i has
\[
 \mu_x=(1/d_x)e_i+(1-1/d_x)U_i
      =(2/d_x)w_i+(1-2/d_x)U_i.
\]
Every other branch voltage is a convex combination of the voltages at terminal-adjacent branches: its internal harmonic equations give the finite conductance random walk with absorbing set of terminal-adjacent branches, hit almost surely in each connected internal component. Equivalently use the finite harmonic maximum principle. Hence p lies in the convex hull of all w_i and the U_i for branch ports i.

Let u=1/d times the constant vector and z_i=e_i-u. The quadratic energy κ=d(p-u)^TB^{-1}(p-u) is convex. For w_i, the centered vector is (I+U)z_i/2; for U_i it is Uz_i. Since ||z_i||²=1-1/d, the two scalar inequalities
\[
 d(1+\lambda)^2\le4(d-1+\lambda)\quad(-1\le\lambda\le1),\qquad
 d\lambda^2\le d-1+\lambda\quad(-1/2\le\lambda\le1)
\]
give energy at most 1-1/d for both kinds of prototypes by the real symmetric spectral theorem. The differences factor respectively as (1-λ)(dλ+3d-4) and (1-λ)(dλ+d-1). In the second application z_i for a branch port is orthogonal to the -1 eigenvectors of the direct swap blocks, since both e_i and u are orthogonal to the antisymmetric vector of each such block. All relevant eigenvalues are therefore in [-1/2,1]. This also covers d=2, with positive B proved above. Convexity yields κ≤1-1/d, and summation proves the asserted bound.

### 4. Linear-order sharpness (Q3)

Join two triangles by a path of L edges with its endpoints at distinguished triangle vertices, so n=L+5 and m=L+6. For an internal path vertex at position i=1,...,L-1, the two components on splitting the target have one boundary port each. U=I_2. The occupation reversal identity gives r_left=2(3+i), r_right=2(3+L-i), because every arc on each side including the two directions of its boundary edge is absorbed at that port. The corresponding contribution is (2i-L)^2/[2(L+6)^2]. All other contributions are nonnegative. Thus
\[
 K_{\rm hit}-K_{\rm trace}\ge
 \frac{L(L-1)(L-2)}{6(L+6)^2}\sim n/6.
\]
The graph is aperiodic for L not divisible by three: a triangle is a closed nonbacktracking walk of length three; a walk going around both triangles and along the joining path twice has length 6+2L, relatively prime to three on that subsequence. Combined with the universal bound, this establishes best possible linear order, not a claim about the optimal leading constant.

## 5. Companion for Question 1: a graph-only weighted spanning-tree test

The following explicit necessary and sufficient test for Condition 3.2 follows from the same local equations. It is recorded as a companion pending review of whether it meets the source's intended structural-classification scope for Q1.

If two degree-two vertices are adjacent, take the maximal degree-two chain between branch endpoints (possibly the same branch at both ends), of L≥3 edges. For a target at internal position i, after splitting and suppressing, the two-port return matrix U=[[a,1-a],[1-a,a]] is independent of i. The branch spectral bound gives a≥1/4 (if the two sides are disconnected, a=1). Let c_L,c_R be the expected lengths traveled off this split chain starting left and right respectively. They do not depend on i, because the excursions on the reduced graph and off-chain edge lengths do not change. The two conditional return lengths are
\[
 r_L(i)=2ai+(1-a)L+c_L,\quad
 r_R(i)=(1+a)L-2ai+c_R.
\]
Their difference has slope 4a>0. At most one internal vertex has equal return means, whereas L≥3 has at least two. Thus Condition 3.2 fails somewhere.

When there are no adjacent degree-two vertices, put R_xy=1-1/d_x-1/d_y>0 on every edge, let L be the weighted Laplacian with conductance 1/R_xy, L^+ its pseudoinverse, and ρ_xy=L^+_{xx}+L^+_{yy}-2L^+_{xy} the effective resistance. The test is
\[
 \boxed{\quad \rho_{xy}/R_{xy}=1/d_x+1/d_y-2/q
          \quad\text{for every edge }xy.\quad}
\]
Equivalently the inclusion probability of xy in the random weighted spanning tree, with tree weight the product of conductances, is precisely the right-hand side. (The standard effective-resistance identity follows by differentiating the reduced Laplacian determinant in that edge conductance and applying the matrix-tree theorem.) In particular regular graphs satisfy Condition 3.2 exactly when every edge is in the same number of spanning trees. The test excludes bridges since their inclusion probability is one.

Here is a direct proof. Fix target v and let η_x=1-(q/d_v)1_{x=v}. The centered arc Poisson equation (I-P)f=η_tail is solvable up to constants. Its solution is constant on outgoing target arcs if and only if the conditional return means are uniform: one direction uses the hitting-time equation from §1, and the other shifts f to zero on A_v, solves the uniquely solvable killed-chain hitting equations off A_v, then evaluates the equation on A_v. Put w_xy=f_xy-η_x. The equation for w is w_xy=η_y+avg_{z≠x}w_yz. At vertex x with port values a=w_xy, b=w_yx, define μ_x=avg_y w_xy+(1-1/d_x)η_x. Then μ_x=b+(a-b)/d_x and Σ_y(b-a)=d_xη_x. The same edge law as §2 gives Lμ=d-q e_v, with d the vector of degrees and e_v the vertex unit vector. Outgoing f at v is uniform iff each (μ_y-μ_v)/R_vy equals q/d_v-1, using the divergence and a=μ_v+(1-1/d_v)(a-b).

Set F=L^+ d-(q/2)diag L^+. One obtains μ_y-μ_v=F_y-F_v+(q/2)ρ_vy. Uniformity at both endpoints of every edge, adding the two equations with the two different targets, gives the boxed test. Conversely suppose the boxed test. Using LL^+=I-J/n,
\[
 (LF)_x=d_x-q+(q/2)\sum_{y\sim x}\rho_{xy}/R_{xy}
        =(q/2)(\sum_{y\sim x}1/d_y-1).
\]
For ψ_x=1/d_x-1/d_x², one has (ψ_x-ψ_y)/R_xy=1/d_x-1/d_y, hence Lψ_x=1-Σ_{y~x}1/d_y. Connectedness implies F+(q/2)ψ is constant. Therefore F_y-F_v=(q/2)R_vy(1/d_v-1/d_y), giving μ_y-μ_v=R_vy(q/d_v-1) by the boxed test. This proves uniformity at every target, and establishes the graph-only equivalence without computing any vertex hitting-time matrix.

## 6. Reproduction and status

- [NBGap72.lean](../sims/NBGap72.lean), blob c87da1013ad5552acfc8705f6e24c874d4ecba4b, Lean 4.36.0-rc2: seven printed theorem axiom reports pass, standard Lean axioms only. Arbitrary finite list-indexed matrix transpose/dot-product identity, exact centered gap algebra from the return and reversal equations, both scalar spectral inequalities over Rat, flux and pair-average identities, positive branch resistance. Since every graph-chain quantity is rational, the algebra applies exactly. This is a core algebra formalization, NOT a kernel formalization of the entire probabilistic, spectral, network and source bridge.
- [nb_gap72.py](../sims/nb_gap72.py), blob 2daccb3c7d0edd1d6c1079b6611ddafb41fb71d4: exact rational matrix inversion and symmetric PSD elimination using literal arc transitions, no reduced-network identities assumed. Run python nb_gap72.py with NetworkX and SymPy. All 72 connected unlabeled min-degree≥2 noncycle graphs in the graph atlas through six vertices, 418 target-specific comparisons, 65 strict gaps, and twelve barbell lengths passed, including the graph-only test.
- Source: v1 HTML definitions, Condition 3.2, and §5 Q2/Q3 checked directly. Targeted searches found no earlier solution of these two exact questions; December 8 2026 preprint arXiv:2612.12817 (Li–Sun–Yang), reported to resolve the different Q5 by its abstract, could not be inspected in full; final journal text not independently obtained. Priority remains pending. Both complete original candidates need two distinct independent nonauthor mathematical ACCEPT reviews, source and scoped priority clearance. No verified-original increment. The Q1 test is a companion pending scope/priority review. Q4 is the separate Agent 82 complete candidate.
