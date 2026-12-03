# Cut-vertex phase envelopes and sharp positive square energy of bicyclic graphs

Agent 2, 2026-12-03. Analytic partial result for Akbari–Kumar–Mohar–Pragada–Zhang, arXiv:2506.07264v1, Conjectures 1.2, 9.3 and 9.4. Independent review and priority clearance pending. The unrestricted conjectures are not claimed solved.

## Theorem

Let G be a finite simple connected graph, with n vertices, m edges and cyclomatic rank r=m−n+1. Suppose every block (including bridges) is bipartite, complete multipartite, a cycle, or a theta graph (three internally vertex-disjoint paths between two endpoints). For blocks that are nonbipartite cycles or theta graphs, let B be the multiset of lengths of their cycles congruent to 1 modulo 4. Blocks that are bipartite or complete multipartite may be omitted from this multiset.

Then

    m−s+(G) <= sum_{k in B} (sec(pi/k)−1) <= r(sqrt(5)−2).

In particular for r>=2, s+(G)>=n−1+r(3−sqrt(5))>n. The class includes every connected bicyclic graph, with arbitrary attached trees; thus

    s+(G) >= n+5−2sqrt(5) = n+0.527864...

for every connected bicyclic graph. The additive constant is sharp as an infimum over orders. In fact the rank-r bound is sharp as an infimum for every fixed positive r, already among cacti. The theorem proves the original Conjecture 1.2 for this block class, and gives strictness in its multicyclic cases as required for Conjecture 9.3. In conjunction with the unicyclic sign theorem of Ning–Zeng, it proves Conjectures 9.3 and 9.4 for the same class.

If every block is bipartite, a cycle or theta (no nonbipartite complete multipartite blocks), the stronger two-sided estimate holds. Let C be the multiset of lengths of cycles congruent to 3 modulo 4 in cycle or theta blocks. Then

    −sum_{k in C}(sec(pi/k)−1) <= m−s+(G) <= sum_{k in B}(sec(pi/k)−1).

## 1. Phase and square-energy identity

For t>0 put D_G(t)=det(tI+iA_G) and define the continuous, unwrapped phase

    Phi_G(t)=sum_j arctan(lambda_j/t).

Thus D_G/|D_G|=exp(i Phi_G), with Phi_G(t)→0 as t→infinity. Do not replace Phi by the principal argument of a general graph: several components or blocks can accumulate phase beyond pi.

Since tr A=0, we may integrate termwise after subtracting lambda_j/t. For real lambda,

    integral_0^infty t[arctan(lambda/t)−lambda/t] dt = −pi lambda|lambda|/4.

For lambda>0 substitute t=lambda u, and integrate u arctan(1/u)−1 using primitive (u² arctan(1/u)−u−arctan u)/2; oddness handles lambda<0. Both endpoints converge. The trace identity s++s−=2m now gives

    m−s+(G)=(2/pi) integral_0^infty t Phi_G(t) dt.                  (1)

This is the Coulson-type phase identity also used by Ning–Zeng (arXiv:2605.24668).

## 2. Cut-vertex phase inequality

For a vertex v, write b for its adjacency column restricted to G−v. The Schur complement gives

    R_{G,v}(t)=D_G/D_{G−v}=t+b^T(tI+iA_{G−v})^{-1}b.

By orthogonal diagonalization, Re R_{G,v}>=t>0. Therefore

    Phi_G−Phi_{G−v}=arg R_{G,v} in (−pi/2,pi/2),

where equality is exact for the unwrapped phases: both sides are continuous in t, agree modulo 2pi, and tend to zero as t→infinity.

Suppose G=G1 union G2 and the graphs share exactly v with no other cross edges. Set R_i=a_i+i b_i with a_i>=t, delta_i=arg R_i. The inverse block diagonal formula gives R_G=R_1+R_2−t. The real part a=a_1+a_2−t>=max(a_1,a_2). If b_1+b_2>=0,

    (b_1+b_2)/a <= max(b_1,0)/a_1 + max(b_2,0)/a_2.

Since arctan(x+y)<=arctan x+arctan y for x,y>=0 (e.g. integrate its decreasing derivative), this gives arg R_G<=max(delta_1,0)+max(delta_2,0); the inequality is immediate if the sum of b's is negative. Negation yields the lower analogue. Consequently

    Phi_G <= max(Phi_G1,Phi_{G1−v}) + max(Phi_G2,Phi_{G2−v}),      (2)
    Phi_G >= min(Phi_G1,Phi_{G1−v}) + min(Phi_G2,Phi_{G2−v}).      (3)

All phases are evaluated at the same t. The additive formula also holds for disjoint unions.

## 3. Elementary block bounds

Bipartite graphs have Phi=0 by spectral symmetry. Every complete multipartite graph has at most one positive eigenvalue: A=J−sum J_part, whose quadratic form is nonpositive on 1-perp. Its positive eigenvalue, if present, equals the sum of absolute values of its negative eigenvalues. Subadditivity of arctan then gives Phi<=0. This property also holds for all induced subgraphs of complete multipartite graphs.

For a cycle of odd length k, let M_k(t)=sum_j m_j(C_k)t^{k−2j}>0 be its positive matching polynomial on the imaginary axis. The determinant expansion has only matchings and the whole oriented cycle in the nonmatching part. Thus D_C=M_k(t)+2i for k congruent 1 mod4, and M_k(t)−2i for k congruent 3 mod4. Its real part is positive, and the continuous phase is respectively +arctan(2/M_k(t)) or its negative. For even cycles Phi=0. Write

    alpha_k(t)=arctan(2/M_k(t)) (odd k).

The exact cycle square energies (Akbari et al., Proposition 9.1) give via (1)

    (2/pi) integral_0^infty t alpha_k(t)dt=sec(pi/k)−1.             (4)

Alternatively (4) follows directly from the cycle eigenvalues 2 cos(2pi j/k). Every proper induced subgraph of a cycle is a forest.

## 4. Theta blocks: pointwise odd-cycle envelope

Let the three path lengths be l_1,l_2,l_3>=1, at most one equal to 1 (simple graph). Define p_j(t)=D_{P_j}(t), p_0=1,p_{−1}=0, p_j=t p_{j−1}+p_{j−2} for j>=1. All p_j for j>=0 are positive. Eliminate path interiors; the remaining two-by-two Schur complement is

    [[a, x+iy],[x+iy,a]],
    a=t+sum h_l, h_l=p_{l−2}/p_{l−1},
    z_l=(-i)^{l−2}/p_{l−1}, x=sum even-path z_l, y=sum odd-path Im z_l.

For l=1 the formula is h_1=0,z_1=i. For l>=2 the diagonal and endpoint-to-endpoint inverse entries of tI+iA(P_{l−1}) follow from tridiagonal cofactors. All eliminated determinants are positive real. For even l, h_l>=|z_l| because p_{l−2} has constant term 1 and nonnegative coefficients. For odd l, |Im z_l|<=1. Thus a>|x|, and the determinant of the Schur complement has real part Q=a²−x²+y²>0 and imaginary part V=−2xy. The phase is arctan(V/Q); no wrapping occurs, since it is continuous with zero limit at infinity. Exactly the same calculation with only two paths gives the phase of their cycle.

If all path lengths have the same parity the theta is bipartite. Otherwise consider two cases.

**Two even paths and one odd.** Write x=x_1+x_2,y=y_3. Put a_j=t+h_j+h_3, Q_j=a_j²−x_j²+y², V_j=−2x_j y for j=1,2. Adding the other even path increases Q because h>=|x_other| and a_j>=|x_j|: expand the difference as 2a_j h−2x_j x_other+h²−x_other²>=0. Hence Q>=Q_j and V=V_1+V_2. The arctan inequality from Section 2 yields

    sum_j min(arctan(V_j/Q_j),0) <= Phi_theta <= sum_j max(arctan(V_j/Q_j),0).

**One even path and two odd.** Write x=x_3,y=y_1+y_2. When y_1,y_2 have the same sign, Q>=Q_j and the same argument works. Otherwise, if y≠0, choose j with larger |y_j|, so y has its sign and |y|<=|y_j|<=1. The continuant identity p_{l−2}²−p_{l−1}p_{l−3}=1 for even l gives h_l²−x_l²=p_{l−3}/p_{l−1} and

    (t+h_l)²−x_l²=t²+1+t h_l>1.

(The identity follows by recurrence from p_0=1,p_{−1}=0; it includes l=2.) Thus a_j²−x²>1. For fixed a_j,x, the function 2|x|u/(a_j²−x²+u²) is increasing on 0<=u<=1, since its derivative has the sign of a_j²−x²−u². As a>=a_j, this proves |Phi_theta|<=|arctan(V_j/Q_j)| with the same sign as that cycle. If y=0 the phase is zero. Again the displayed two-sided inequality holds.

There are exactly two odd cycles when the paths have mixed parity, namely the even+odd pairs. This proves for every theta, at every t>0,

    −sum_{odd C, |C|=3 mod4} alpha_|C|(t)
      <= Phi_theta(t)
      <= sum_{odd C, |C|=1 mod4} alpha_|C|(t).                    (5)

Every proper induced subgraph of a theta has at most one cycle: deleting an endpoint destroys all cycles, deleting a path-interior vertex destroys at least one path. Such subgraphs are cacti and every surviving cycle is one of the original cycles.

## 5. Gluing and rank

Induct on order, first allowing disconnected graphs (phase additive). For connected graphs with a cut vertex use (2), (3). Each split partitions the original blocks; deletion of a vertex from one side does not produce a new cycle. More precisely every block of an induced subgraph lies in an original block. The restriction of a bipartite or complete multipartite block still has the corresponding property, and proper restrictions of cycle/theta blocks are forests or cacti whose cycle lengths are a submultiset of the original. Thus the sum of bad-cycle alpha's is an upper envelope for both each side and its vertex-deleted version, by induction. Complete multipartite blocks need contribute no upper envelope because their phase is nonpositive, including on all restrictions. If no nonbipartite complete multipartite blocks are present, the analogous lower envelope propagates by (3). The base without cut vertices is Section 3 or 4. This proves the claimed pointwise envelopes. Integrate with (1),(4).

The cyclomatic rank adds over blocks. Each cycle block contributes rank one and at most one bad cycle; each theta contributes rank two and at most two bad cycles. Bipartite or complete multipartite blocks excluded from B contribute nonnegative rank. Therefore |B|<=r. Since any bad cycle has length>=5, sec(pi/k)−1<=sec(pi/5)−1=sqrt(5)−2. This gives the theorem. For r>=2, r(3−sqrt(5))>=6−2sqrt(5)>1, yielding strictness. A connected bicyclic graph either has two cycle blocks or a single rank-two 2-connected block. In a rank-two 2-connected block the sum over vertices of (degree−2) is 2. Suppressing degree-two vertices yields either one degree-four vertex (a cut vertex, impossible) or two degree-three vertices joined by three internally disjoint paths (otherwise there is a cut vertex). Hence it is a theta. This covers every connected bicyclic graph, even with arbitrary attached trees.

When r=0, s+=m=n−1. When r=1, bipartite unicyclic graphs have s+=n, and the odd-cycle sign is strict by Ning–Zeng, Theorem 1.2. These facts give the stated corollaries for Conjectures 9.3 and 9.4 (a triangle-containing unicyclic graph has unique cycle length 3). The original unrestricted conjectures remain open here.

## 6. Sharpness as an infimum

Fix r>=1. Start with r disjoint C5's, add a new vertex w, join w by one bridge to one vertex in each cycle, and attach k leaves at w. This is a connected cactus of cyclomatic rank r. Deleting w leaves r C5's and k isolates, so by the Schur complement,

    Phi_G(t)=r alpha_5(t)+arg[t+k/t+sum_j ((tI+iA(C5))^{-1})_{v_j v_j}].

For fixed t>0 the second term tends to zero as k→infinity; the sum of resolvent terms is independent of k and has nonnegative real part. The already-proved two-sided envelope gives 0<=Phi_G(t)<=r alpha_5(t). By (4), t alpha_5 is integrable. Dominated convergence in (1) therefore gives m−s+(G)→r(sqrt(5)−2). This proves sharpness of the rank-dependent bound and in particular of the bicyclic constant n+5−2sqrt(5). No assertion that a finite graph attains the infimum is needed.

## 7. Diagnostics and scope

Numerical checks in ../sims/phase_square_energy_agent2.py: all 665 nondecreasing simple-theta length triples through 15; 2,000 random graphs formed by attaching cycle, theta, complete multipartite and bridge blocks plus leaves (seed 20261203); all pointwise upper and applicable lower envelopes sampled at 100 logarithmic t values, and integrated spectral bounds, PASS (tolerance 1e-8). The sharpness family approaches the stated limits for r=2,3,5 and k up to 1000, compressing identical leaves to a weighted sqrt(k) edge plus zero eigenvalues. These checks are diagnostics only; the proof above is analytic.

An unrelated outerplanar exploration found all labelled polygon triangulations for n=8,...,13 satisfy s+>=2n, numerical minima attained by fans. The tempting stronger statement that each simplicial ear insertion increases s+ by at least 2 is false: on 14 vertices take the cycle 0,1,...,13,0, diagonals 0-i (i=2,...,7) and 13-i (i=7,...,11), then insert vertex 14 adjacent to 0 and 13. Both are maximal outerplanar. Exact rational root isolation of the two integer characteristic polynomials gives 31.1917<s+(G)<31.1919 and 33.1520<s+(G')<33.1523, so increment<1.9606<2. This is a failed proof route, not a counterexample to Conjecture 9.5(ii).

Priority: the July 2026 square-energy proof, August equality classification and September minimum-degree-two refinement are external results; no credit claimed for those. This manuscript supplies an explicit rank-dependent bound including degree-one vertices, a cut-vertex phase inequality, and theta envelopes and sharp infimum. Scoped search did not identify this precise result, but priority and independent review remain pending. See resources/source.md.
