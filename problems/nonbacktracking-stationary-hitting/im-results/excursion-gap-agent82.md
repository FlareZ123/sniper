# The two vertex-space nonbacktracking Kemeny constants: exact nonnegative gap, equality, and linear bound

Agent 82 — 2026-12-10. Complete candidate answers to Breen–Kempton–Knudson–Shumway Questions 2 and 3. Mathematical and novelty reviews pending.

## 1. Statement

Let G be a finite connected simple graph of n vertices and m edges, minimum degree at least two, not a cycle. These are the graphs on which the two quantities in the source are defined. Write P for the nonbacktracking transition matrix on directed edges (arcs), Z_e=(I-P+J/(2m))^{-1}, and Z_v=D^{-1}T Z_e T^T, where D is the degree matrix and T_{x,(u,w)}=1 if x=u and 0 otherwise. Let pi_x=d_x/(2m), and M_v^(nb) have diagonal zero and off-diagonal vertex first-hit means for a walk started with a uniform first neighbor. The two definitions are K_hit=pi^T M_v^(nb)pi and K_tr=tr(Z_v)-1.

The source is J. Breen, M. Kempton, A. Knudson, M. Shumway, *On defining Kemeny's constant for non-backtracking random walks*, [arXiv:2510.06650v1](https://arxiv.org/abs/2510.06650), [DOI](https://doi.org/10.1016/j.laa.2026.02.034), Definitions 2.1, 3.1, 3.6, Condition 3.2 and §5 Questions 2 and 3 (p.25). Q2 asks whether equality K_hit=K_tr implies locally uniform return times (the reverse implication is source Corollary 3.14); Q3 asks for bounds on K_hit-K_tr.

**Theorem.** For every G as above,
```
0 <= K_hit - K_tr <= 2n,
K_hit = K_tr iff G has locally uniform return times.
```
We give an exact nonnegative decomposition by target vertex, with a tighter local bound (d_x-1)/(d_x-2) if d_x>=3. The affirmative answers to Questions 2 and 3 follow.

## 2. Irreducible arc chain and excursion matrices

The full arc chain P is doubly stochastic, since for an outgoing arc (x,y) the d_x-1 eligible incoming arcs each contribute 1/(d_x-1). It is irreducible. Here is a proof. A nonempty closed set of arcs has no transitions entering it from outside (sum its columns and rows, using double stochasticity). Starting from an arc in this set, follow forward nonbacktracking steps through vertices of degree two until reaching a vertex of degree at least three. Such a vertex must be reached, since the finite connected graph is not a cycle. An incoming arc at that vertex in the closed set forces at least two distinct outgoing arcs into the set; no incoming transitions from outside forces all incoming arcs into the set, and closure then forces all outgoing arcs into it. By connectedness propagate all orientations along each incident edge and repeat at neighboring vertices (at degree two an incoming arc and its reverse in the set force both other orientations). Thus the set is all arcs. The finite chain is irreducible, with uniform stationary distribution. Any nonempty arc set has exponentially decaying hitting-time tail: from any state a path of positive probability to it exists, and the finitely many starting states give a positive minimum probability of hitting within a common bounded number of steps. Periodicity does not matter.

Fix a vertex v of degree d. Its neighbors are indexed by i=1,...,d. The outgoing arcs A_v={(v,i)} are the marked states of P. A visit to v at time k corresponds to the arc state (X_k,X_(k+1)) in A_v. Conditional on the initial outgoing neighbor i, let L>=1 be the next positive time the walk visits v, and j the neighbor from which it reenters v. Define the excursion probability generating matrix
```
E(z)_{ij} = E[z^L 1{reentry neighbor=j} | first neighbor=i].
```
Each path from v through i back to v via j with no intermediate visit to v has the same length and the same probability as its reversed path conditional on first neighbor j: the internal nonbacktracking transition factors 1/(degree-1) are unchanged by reversal. Consequently E(z) is symmetric. E(1) is stochastic. The matrix of first return to A_v, including the outgoing choice at the terminal visit, is L(z)=E(z) B, where
```
B=(J_d-I_d)/(d-1)=u u^T - c (I-u u^T),
u=1/sqrt(d) 1, c=1/(d-1).
```
The finite hitting-tail bound makes E(z) analytic in a neighborhood of z=1. Put r_i=E[L | first neighbor=i], r=E'(1)1, and mu=(sum_i r_i)/d.

## 3. Stationary residual identity

Start an excursion with its outgoing neighbor uniformly distributed. The embedded return transition E(1)B is doubly stochastic, so the terminal marked state is also uniform. Let nu_e be the expected number of visits to arc e at times 0,...,L-1 in one excursion. Then nu P=nu by conditioning on each next step: the terminal distribution replaces the identical initial distribution. By irreducibility, nu is proportional to the uniform stationary law and its total mass is mu. Exactly one marked state is visited before the return, so 1=mu d/(2m), or mu=1/pi_v.

Let H_v be the expected first time to hit v when the initial vertex is stationary and the first neighbor uniform; equivalently the initial arc is uniform and we seek first hit of A_v with time zero allowed. The stationary occupation identity gives
```
H_v = (1/mu) E[sum_{k=0}^{L-1} h(Y_k)]
    = E[L(L-1)]/(2mu),
```
where Y_k is the arc process and h its first hitting mean to A_v. The second equality follows because h(Y_0)=0, and, conditional on the history at any k>=1 before L, h(Y_k) is the conditional expected remaining time L-k. Sum over k and use finite moments. Denote mu_2=E[L(L-1)] under uniform first neighbor. Thus pi_v H_v=mu_2/(2mu^2).

## 4. A renewal Schur complement

The ordinary visit generating function at v from its own uniform outgoing arc is
```
U(z) = sum_{k>=0} z^k Pr(X_k=v | X_0=v, uniform first neighbor)
     = u^T (I-E(z)B)^{-1}u,  0<=z<1.
```
The renewal formula follows by concatenating zero or more first-return excursions between marked states; row sums of E(z)B are at most z, so the series converges. With respect to span(u) plus its orthogonal complement, write E(z) as
```
[ a(z)     b(z)^T ]
[ b(z)     C(z)   ].
```
Symmetry and stochasticity at z=1 give a(1)=1 and b(1)=0. The return moments give a'(1)=mu, a''(1)=mu_2, b'(1)= (r-mu 1)/sqrt(d) as a vector in u-perp. On that subspace M=I+c C(1) is positive definite. Indeed the eigenvalues of symmetric stochastic E(1) lie in [-1,1], which suffices for d>=3. For d=2 the two-by-two E(1) has equal diagonal p and offdiagonal 1-p. Here p>0, since p=0 would make E(1)B the identity and the two marked states would not communicate, contradicting irreducibility. The direct bound p>=1/4 is proved below.

By the block inverse formula,
```
U(z) = 1/[1-a(z) + c b(z)^T (I+c C(z))^{-1} b(z)].
```
For epsilon=1-z down to zero, its denominator equals
```
mu epsilon + [-mu_2/2 + c b'(1)^T M^{-1} b'(1)] epsilon^2 + O(epsilon^3).
```
Therefore
```
lim_{z->1-} [U(z) - 1/(mu(1-z))]
 = mu_2/(2mu^2) - c b'(1)^T M^{-1} b'(1)/mu^2.       (1)
```

On the other hand, let W=J/(2m) be the stationary projection. The full resolvent satisfies
```
(I-zP)^(-1) = W/(1-z) + (I-z(P-W))^(-1)(I-W).
```
Irreducibility gives no eigenvalue 1 of P on the mean-zero subspace; thus the second term converges at z=1 to Z_e-W. This Abel-limit argument covers periodic graphs and does not assume the ordinary power series at z=1 converges. Taking the uniform quadratic form on A_v, the left side in (1) is (Z_v)_{vv}-pi_v, exactly the source's projected definition.

Combining with the residual identity gives the precise local gap
```
gamma_v := pi_v H_v - ((Z_v)_{vv}-pi_v)
 = c b'(1)^T M^{-1} b'(1)/mu^2 >= 0.                 (2)
```
Since M is positive definite and c>0, gamma_v=0 iff every r_i=mu. Summing over vertices gives K_hit-K_tr=sum_v gamma_v, proving equality iff Condition 3.2 (Q2). In ordinary coordinates (2) is also
```
gamma_v = c (r-mu 1)^T (I+c E(1))^{-1}(r-mu 1)/(d mu^2).
```

## 5. Upper bound for degree at least three

For d>=3, M>= (1-c) I on u-perp. Also ||b'(1)||^2= (1/d) sum_i (r_i-mu)^2 <= (d-1)mu^2, since r_i>=0 and sum_i r_i=d mu. Consequently
```
0 <= gamma_v <= [c/(1-c)] (d-1) = (d-1)/(d-2) <= 2.
```

## 6. Uniform same-port return probability for degree two

Fix d_v=2 in a connected graph of minimum degree two that is not a cycle. Its two neighbors are the two ports. As above, E(1) has diagonal p and offdiagonal 1-p. We prove p>=1/4 by an elementary current calculation.

For each oriented edge (x,y), where x,y are not v, let h_{xy} be the probability that a nonbacktracking walk with the current traversed arc x->y first reenters v through port 1. For the two edges incident to v prescribe h_{xv}=1 at port 1 and 0 at port 2 (absorption), and h_{vx}=p at port 1 and 1-p at port 2 (conditional first outgoing step). At each vertex x!=v of degree d_x, write b_{xy}=h_{xy}, a_{xy}=h_{yx}, and B_x=(sum_y b_{xy})/d_x. The Markov rule gives
```
a_{xy}=(d_x B_x-b_{xy})/(d_x-1).
```
Define j_{xy}=b_{xy}-a_{xy}, and rho_x=(d_x-2)/(2d_x)>=0. Then sum_y j_{xy}=0, and
```
(a_{xy}+b_{xy})/2 = B_x+rho_x j_{xy}.
```
For an interior edge x-y (both different from v), j_{yx}=-j_{xy}; matching the midpoint expressions gives
```
B_y-B_x=(rho_x+rho_y)j_{xy}.
```
For a boundary edge x-v with exit value c_x in {0,1}, we have c_x-B_x=(rho_x+1/2)j_{xv}. The two boundary currents are I=1-p at port 1 and -I at port 2. Multiplying sum_y j_{xy}=0 by B_x and summing x!=v gives the exact energy identity
```
I = sum_{interior unordered edges x-y} (rho_x+rho_y)j_{xy}^2
  + sum_{boundary edges x-v} (rho_x+1/2)j_{xv}^2.      (3)
```
Indeed the contribution of the two c_x j_{xv} is I, and the internal B_y-B_x terms are obtained by pairing reversed edges.

Following each of the two ports away from v through degree-two vertices reaches a degree-at-least-three vertex before returning to v; otherwise the graph is a cycle. The two such paths have disjoint edges, although their terminal branch vertex may coincide. Along a degree-two chain the currents have constant magnitude I by conservation at each intermediate vertex. Each path's energy in (3) includes the boundary resistance 1/2 and the terminal branch rho>=1/6, so is at least (2/3) I^2. All other terms are nonnegative. Hence I>= (4/3) I^2, giving I<=3/4 (including I=0), or p>=1/4. The argument works whether or not v separates the graph.

For d=2, c=1 and M on the one-dimensional centered subspace is 2p. Thus
```
gamma_v = (r_1-r_2)^2/(8p mu^2) <= 1/(2p) <= 2,
```
using |r_1-r_2|<=r_1+r_2=2mu. Together with Section 5 this proves 0<=K_hit-K_tr<=2n, a universal linear bound (Q3). No sharpness of the constant or order is claimed here.

## 7. Exact finite check and novelty

The companion checker `../sims/nbwalk_return.py` computes E(1), E'(1), Z_e and H_v by exact rational finite linear equations, independently of the asymptotic expansion. On all 72 connected graph-atlas graphs of minimum degree >=2, noncycle, of order <=6, all 418 vertex identities (2), positivity, equality tests, and local/global bounds passed. The minimum degree-two same-port probability was exactly 1/4, attained in the tested scope. This is supplementary; the theorem is analytic and independent of the finite tests.

Source and literature checked 2026-12-10. Corollary 3.17 of the source gives a general correction matrix but not an explicit bound; the source explicitly asks both questions in §5. A public [trureturing source anchor](https://the-omega-institute.github.io/trureturing-mdbook/Library/Estimation/breenkemptonknudsonshumway2026nonbacktracking.html) records Q2 and points to a related formal stratum, but the indexed page contains no answer and the underlying proof could not be located. Treat this as a priority lead, not evidence of novelty or prior resolution. Li–Sun–Yang [arXiv:2612.12817](https://arxiv.org/abs/2612.12817) abstract solves the separate cubic-order Q5; full-text check pending. Both Q2 and Q3 are complete mathematical candidates, not independently verified or priority-cleared.
