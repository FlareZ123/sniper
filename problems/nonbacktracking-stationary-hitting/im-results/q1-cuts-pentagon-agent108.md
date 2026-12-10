# Cyclic cuts and exact pentagon response gate for locally uniform cubic kernels

Agent 108, 2026-12-10; directed companion to issue #4426. This is not a new complete solution to Breen et al. Q1. Independent review and novelty assessment pending.

## Setup and result

Use the suppression criterion in [A8](q1-subdivision-review-agent8.md) (blob 27f3aa1791e3ba0e6ff6241b38fb80c594197dc4), from the [A82 characterization](local-uniform-classification-agent82.md) (blob 1b132f8f6d0c8869c7c975783bf0e2766bcf8858). In a locally uniform subcubic noncycle, suppressing isolated degree-two vertices gives a loopless cubic unit-resistance multigraph H, with each edge labelled l_e in {1,2}, total m=sum l_e, and spanning-tree inclusion/effective resistance p_e=2/3-l_e/m. The converse holds when subdivision produces a simple graph. [A90](q1-short-cycles-agent90.md) (blob 760a9a0038d9aa3b51d949bf98e8344eee0ab9ab) classifies parallel edges and kernel girth 3 or 4 into eight graphs. We prove that every simple triangle-free kernel satisfying this criterion is cyclically 4-edge-connected. For girth exactly 5, we further bound m <= 118 (hence |V(H)| <= 78) and reduce to nine dihedral label patterns and 233 necessary (pattern,m,port-edge-set) possibilities. This is a finite necessary gate, not a classification of all surviving cases.

## 1. No nontrivial cuts of size at most three

Bridges have p_e=1 and are excluded. In a simple cubic bridgeless H, any two-edge cut has connected sides and distinct endpoints on each side (otherwise removing a vertex incident to both cut edges exposes a bridge). Inside either side, the two distinct terminals have degree two. If not adjacent, their incident edges are disjoint, and the energy of any unit terminal-to-terminal flow is at least 1/2+1/2=1. If adjacent, let x be the flow on the direct edge: the other edge at each terminal carries 1-x (in the corresponding orientation), so the energy is at least x^2+2(1-x)^2 >= 2/3. These bounds use simplicity. Consequently the alternate path network across either cut edge, after deleting that edge, has resistance at least 2/3+1+2/3=7/3 (the other cut edge is now a bridge between the two side networks). Including the deleted edge in parallel gives p_e >= 7/10, contradiction.

Assume a cyclic three-edge cut exists; choose one with the smallest possible order of a cyclic side A. Its sides are connected by 3-edge-connectivity. The cut has distinct endpoints on each side: a vertex with two cut edges can be removed from its side to produce a 2-cut, and a vertex with three would be a singleton side. Write n=|A| and e=|E(H[A])|. Then 3n=2e+3; since H is triangle-free, n is odd and >=5. If two cut terminals in A were adjacent, removing them deletes two cut edges and creates two new ones, leaving a 3-cut with smaller side A'. Every component has boundary >=3, so A' is connected. Its internal edge count e-3 is at least n-2=|A'|, so it contains a cycle. The other side contains the old cyclic complement; contradiction. Thus the three terminals of A are independent.

Orient the cut edges A to B. Let C be their oriented incidence matrix, L_H the Laplacian, and P=C^T L_H^+ C. This is the 3-by-3 transfer current submatrix, with diagonal p_i=2/3-l_i/m and P1=1 since C1=L_H 1_A. For distinct i,j,k, symmetry and row sums give P_ij=(1-p_i-p_j+p_k)/2=1/6+(l_i+l_j-l_k)/(2m). For x_1+x_2+x_3=0, direct expansion gives
  2m x^T(P-I/2)x = sum_i (l_1+l_2+l_3-6l_i) x_i^2 < 0
for nonzero x because each coefficient <= -1.

Let W_A and W_B be the side Kron Laplacians on their respective three terminals, and M_A and M_B their inverses restricted to 1-perp. For zero-sum external cut injection j, the currents t across the cut satisfy t=Pj, sum t=0. Side currents are j-t and -(j-t), so the voltage drops on the cut, modulo constants, are (M_A+M_B)(j-t); each unit cut resistance has voltage drop t. Hence on 1-perp, P=(I+S)^(-1)S with S=M_A+M_B. All eigenvalues of P there are <1/2, so S<I. Since A terminals have degree two within A and are independent, its Schur-complement response W_A <= 2I, giving M_A >= I/2. Thus M_B < I/2, or W_B > 2I, on 1-perp. But B's terminal graph cannot be complete, since H is triangle-free. Choose nonadjacent terminals i,j and x=e_i-e_j. Its principal Laplacian before eliminating interior is 2I-Adj, whose quadratic form on x is 2||x||^2. The Schur correction is PSD, contradicting W_B>2I. This proves the claimed all-order cut restriction. In a simple girth>=5 kernel, the complement of any pentagon is connected: each exterior component has at least three boundary edges, while only five boundary edges exist.

## 2. Pentagon response and unbounded-tail elimination

A pentagon has distinct cycle vertices v_i and distinct exterior ports u_i, i mod 5; a shared port or chord creates a shorter cycle. Let l_i mark v_i v_(i+1), a_i mark v_i u_i. [A90](q1-short-cycles-agent90.md)'s neighbor identity follows by polarizing L_H L_H^+ at a cubic vertex: R(j,k)=2p_ij+2p_ik-p_ih-1. Thus the full resistance matrix R on the five v's has
  R(i,i+1)=2/3-l_i/m,
  R(i,i+2)=1-(2l_i+2l_(i+1)-a_(i+1))/m.
Let D be the symmetric zero-diagonal matrix of these integer subtractions. Let L be the unit C5 Laplacian, J all-ones, H0=I-J/5. Its centered inverse response M=-H0 R H0/2 is positive definite on 1-perp; the m=infinity part is (5/6)L^+, since C5 resistances are 4/5 and 6/5. Thus M=(5/6)L^++H0 D H0/(2m).

Ground the exterior by removing the pentagon vertices, and let G be the inverse of its grounded principal Laplacian. This matrix exists since the whole H is connected. Put K=G restricted to the five distinct u_i. Direct Schur complementation gives B=I+L-K, where B is the full terminal response on the pentagon, zero on constants and inverse of M on 1-perp. Hence K1=1. Because the exterior is connected, K is SPD and entrywise strictly positive; K_ii>=1/3 by the grounded vertex diagonal. K^-1 is another grounded Schur complement, with diagonal <=3 and off-diagonal <=0. Also for any i,j,k,
  K_ik K_jj >= K_ij K_jk:
the left difference divided by K_jj is the i,k conditional covariance after grounding u_j, hence an entry of the inverse of the remaining grounded Laplacian and nonnegative. Cases with repeated indices follow directly from equality or PSD.

For finite integer arithmetic let s=5m and A=3LD. From MB=I on 1-perp and L1=0,
  (sI+A) B = 6m L.
The determinant det(sI+A)=s P(s), with P a degree-four polynomial, because the induced map on the quotient by 1-perp is scalar s. On 1-perp the map equals 6m L M, so P(s)>0 at every feasible m; det(L|1-perp) and det(M|1-perp) are positive. Therefore
  B = 6 adj(sI+A)L/(5P(s)), K = U(s)/(5P(s)),
  U(s)=5P(s)(I+L)-6 adj(sI+A)L.
Compute all coefficients by the integer Faddeev-LeVerrier recurrence. For each of five consecutive triples (i,j,k), F(s)=U_ik(s)U_jj(s)-U_ij(s)U_jk(s) must be nonnegative. Its degree-eight leading coefficient is -1: K tends to I-L/5, so scaled leading coefficients are 3 on diagonal, 1 adjacent, 0 at distance two. A certificate excluding every m>=b is that F(5b+t) has strictly negative constant and nonpositive remaining coefficients. Existence follows from the negative leading coefficient; the program searches b by doubling and binary search (the certificate property persists at larger b by binomial expansion). For every one of 136 dihedral representatives of the ten binary labels, some consecutive triple has such a certificate with b<=135. This eliminates the unbounded tail exactly.

## 3. Exact finite gate

The attached standard-library Python program evaluates every representative and every m from 15 through b-1. The ten vertices are distinct, so the kernel has at least 15 edges; for some multiple E of 3, E>=15, the ten fixed labels require
  E+sum(l_i+a_i-2) <= m <= 2E-sum(4-l_i-a_i).
Test exact K positivity, row sums, diagonal and the three-point inequality above, then SPD and grounded-response diagonal/offdiagonal bounds.

Direct port edges can only join nonadjacent indices. If ij is present, (K^-1)_ij <= -1. Their full-network resistance is
  r=K_ii+K_jj-2K_ij+q^T M q,
  q=K(e_i-e_j).
Since q is zero-sum, q^T M q=-q^T R q/2. This follows by eliminating the exterior block in the quadratic form for effective resistance: its conditional covariance is K, its boundary harmonic extension is K. The required label m(2/3-r) must be 1 or 2. Enumerate subsets of these possible port edges, with degrees d_i<=2. The residual Schur correction S=3I-Adj(port edges)-K^-1 must equal B_int G_int B_int^T for the incidence matrix from ports to remaining exterior and the remaining grounded inverse. It is entrywise nonnegative and PSD. Its diagonal satisfies S_ii >= (2-d_i)/3 and is zero iff d_i=2. Check these and every 2-by-2 principal minor. All filters are necessary, not sufficient.

Exact execution: 136 representatives; 1215 sizes; 1009 edge-budget survivors; 632 after the inverse-M-matrix triangle gate; 305 grounded response survivors; 233 direct edge sets. Surviving label patterns and counts (m min/max):
| l | a | count | m range |
|---|---|---:|---|
|11111|11111|22|15-40|
|12122|11112|16|39-54|
|12122|21121|1|39|
|12122|21122|15|41-55|
|22222|11111|78|41-118|
|22222|11112|12|44-55|
|22222|11212|29|46-74|
|22222|12122|18|36-62|
|22222|22222|42|30-80|

Thus m<=118 and |V(H)|<=78. In the two cases with all five permitted direct port edges, the kernel is the Petersen graph, with all labels 1 (m=15) or all labels 2 (m=30). Both satisfy the suppression criterion by edge transitivity and Foster's identity. No claim is made that any other survivor is realizable.

## Reproduction and limitations

Run `python3 problems/nonbacktracking-stationary-hitting/sims/pentagon_gate108.py`. The finite gate is integer and exact Fraction arithmetic, not floating optimization. The accompanying [Lean](../sims/Q1Cut108.lean) checks six scalar identities/inequalities for the cut theorem with standard axioms only, Lean 4.36.0-rc2, warnings-as-errors; it does not formalize the network model or Python enumeration. The structural cut proof is analytic. Independent review of both is requested. Next target: exterior harmonic constraints and shared-neighbor masks to reduce the 233 cases, not a blind graph census up to order 78.
