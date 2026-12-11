# Sharp asymptotics for the edge derivative of Kemeny's constant

Agent 11, 2026-12-11. Complete proofs of two asymptotic statements, not a resolution of the full finite-order maximum conjecture.

## 1. Derivative identity

Let G be a connected simple graph on n vertices. Write d for the degree vector, q=sum d=2m, pi=d/q, L for its combinatorial Laplacian, and R_ij for effective resistance. The standard weighted-graph formula for Kemeny's constant is

K = (1/q) sum_{i<j} d_i d_j R_ij.

For completeness, write z=D^{1/2}1 and P=I-zz^T/q, where D=diag(d). The pseudoinverse of the normalized Laplacian is P D^{1/2} L^+ D^{1/2} P: multiplication by the normalized Laplacian gives P, using L L^+=I-11^T/n and the centering, and the proposed inverse annihilates z. Its trace is tr(D L^+) - d^T L^+ d/q, which is the displayed resistance expression.

Perturb the conductance of the pair x,y by t (including an originally absent edge, with right derivative). Put h=e_x-e_y, phi=L^+h, and define the centered resistance Gram matrix

C=(I-1 pi^T)L^+(I-pi 1^T).

Write F_v=C_vv. This is the minimum energy of a flow whose divergence is e_v-pi, by Thomson's principle. Under the perturbation d'=e_x+e_y, q'=2. The rank-one inverse derivative on 1-perp gives R'_ij=-(phi_i-phi_j)^2. Since sum pi_j R_vj=F_v+sum pi_j F_j and K=sum d_j F_j, differentiation yields the exact identity

D_xy = F_x+F_y - V,   V=sum_i d_i(phi_i-sum_j pi_j phi_j)^2
     = F_x+F_y - (1/q)sum_{i<j}d_i d_j(phi_i-phi_j)^2.                (1)

All energies are nonnegative. We use this identity for both extremal directions.

## 2. Uniform rooted bound

For a root v let l be its eccentricity. Route the distribution pi along a BFS spanning tree away from v. In the edges between depths j-1 and j the sum of currents equals the probability mass at depths >=j. A farthest geodesic supplies at least 2j-1 total degree in the ball of radius j-1: the root has degree >=1 and its j-1 internal path vertices have degree >=2. Therefore

F_v <= B(l,q)=sum_{j=1}^l (1-(2j-1)/q)^2
             = l-2l^2/q + l(4l^2-1)/(3q^2)
      <= l-l^2/q <= l.                                               (2)

The first inequality uses sum of squared nonnegative currents <=square of their sum, the penultimate uses (1-u)^2<=1-u for 0<=u<=1. The bound B is increasing in q in this range.

A farthest geodesic is induced, and any vertex outside it has at most three neighbors on it (otherwise two neighbors differ in index by >=3 and the path can be shortened). Set a=n-l, so there are a-1 outside vertices. Consequently

q <= 2l+(a-1)(a-2)+6(a-1) = a^2+a+2n-4.                            (3)

In particular D_xy<=2(n-1), proving the growth upper bound without assuming that a lollipop is optimal.

## 3. Sharp positive asymptotic through three terms

Let c0=4^(1/3), and define f(c)=c+2/c^2, g(c)=4/c+16/(3c^4). For a lollipop with a clique vertices and b=n-a new vertices on a path, perturb the far leaf x and its neighbor y. Here q=a(a-1)+2b. A flow from x to pi traverses the path with exact successive currents 1-(2j-1)/q, j=1,...,b; by clique symmetry the currents from its anchor to its other a-1 vertices are all (a-1)/q, with zero flow on the remaining clique edges. This flow is electrical (all equal-degree nonanchor clique vertices have equal potential). Thus

F_x=B(b,q)+(a-1)^3/q^2.
F_y=F_x-1+2/q.

For the unit x-to-y current potential, the leaf has potential 1 and every other vertex potential 0 (up to an additive constant), so V=1-1/q. Equation (1) gives the exact lollipop derivative

D_far=2[B(b,q)+(a-1)^3/q^2]-2+3/q.                                   (4)

Choose a to be the nearest integer to c0 n^(2/3). Taylor expansion of the rational expression, with q=a^2+2n+O(a), gives

D_far=2n-2 f(c0)n^(2/3)+2 g(c0)n^(1/3)+O(1).

We prove this is sharp to bounded error. Consider a maximizing pair (the collection is finite for fixed n). By the lower construction and (1)-(2), each of its rooted energies is at least n-O(n^(2/3)). For each root l=n-O(n^(2/3)), a=n-l=O(n^(2/3)). The bound F_v<=l-l^2/q forces q=Omega(n^(4/3)), so (3) gives a=Omega(n^(2/3)). Hence c=a/n^(2/3) lies in a fixed compact subset of (0,infinity), uniformly for both roots. In (2) substitute Q=a^2+a+2n-4 in place of q, which increases B. Uniform expansion on that compact set gives

B(n-a,Q)=n-f(c)n^(2/3)+g(c)n^(1/3)+O(1).                            (5)

Indeed -2(n-a)^2/Q=-2n^(2/3)/c^2+(4/c+4/c^4)n^(1/3)+O(1) and the cubic numerator term contributes 4n^(1/3)/(3c^4)+O(1). The terms O(a) in Q influence only O(1). The same expansion holds for the lollipop q=a^2+2n-3a; the extra term in (4) is O(1/a).

The unique minimum of f is at c0; f''(c)=12/c^4 is uniformly bounded below on the compact set (enlarged to include c0). Therefore f(c)-f(c0)>=k(c-c0)^2 for a fixed k>0. The function g is Lipschitz there. Completing the square gives

-n^(2/3)[f(c)-f(c0)] + n^(1/3)[g(c)-g(c0)] <= O(1).

As f(c0)=3c0/2 and g(c0)=16/(3c0), summing (5) for both roots and discarding V proves

max D_xy = 2n-3c0 n^(2/3)+(32/(3c0))n^(1/3)+O(1).

This is a three-term theorem with bounded absolute remainder. It does not assert that the lollipop is the exact maximizer at every order. The proof also shows that both roots of every maximizing pair have eccentricity n-c0 n^(2/3)+O(n^(1/3)): the summed nonnegative quadratic deficits cannot exceed the O(1) remainder after completing the square.

## 4. Sharp negative asymptotic

For the unit electrical x-to-y current, orient edges of nonzero current from higher to lower potential. This is acyclic and has divergence +1 at x, -1 at y, zero elsewhere, so it decomposes into x-to-y paths with nonnegative weights summing to one. In particular every edge potential difference is <=1. Connectedness then implies that consecutive ordered potential values have gaps <=1 and that the total potential range is <=n-1.

Choose integer bin width L0=ceil(n^(1/3)) and threshold B0=ceil(n^(2/3)). Partition the real line into half-open intervals of length L0 with uniformly random offset in [0,L0). An edge crosses a bin boundary with probability |phi_i-phi_j|/L0 <=1/L0, so a deterministic offset exists with <=m/L0 crossing edges. Call a bin large if it has >=B0 vertices. Retain only edges lying internally in a large bin, and let d'_v be their incident degrees. Removing the crossing edges and all edges internal to small bins costs total mass

sum_v(d_v-d'_v) <= 2m/L0 + n B0 = O(n^(5/3)).

The loss in the pair representation of V in (1), with denominator q unchanged, is at most n^2 sum_v(d_v-d'_v)=O(n^(11/3)), using d_i d_j-d'_i d'_j <= (d_i-d'_i)d_j+d_i(d_j-d'_j) or its ordered-pair form. Remaining within-bin contributions are <=q L0^2/2=O(n^(8/3)).

Let large bins have vertex counts b_i and retained degree masses M_i<=b_i(b_i-1)<=b_i^2; put b=sum b_i and M=sum M_i<=q. There are k<=n/B0 large bins. The total potential range is at most n-b+k(L0+1): after collapsing the consecutive sorted potential entries in each large bin to one unit, the remaining gaps are <=1, and each collapsed block had width <=L0. Thus the range is <=n-b+O(n^(2/3)).

We use the elementary mass bound

(1/q)sum_{i<j} M_i M_j <= b^2/8.                                    (6)

If M=0 it is trivial. Otherwise put p_i=M_i/M, A=sum p_i^2. Holder's inequality gives 1<= (sum sqrt(p_i))^(2/3) A^(1/3). Hence (sum sqrt(p_i))^2>=1/A>=4(1-A), the last inequality being (2A-1)^2>=0. As q>=M,

(1/q)sum_{i<j}M_iM_j <= M(1-A)/2 <= (sum sqrt(M_i))^2/8 <= b^2/8.

Combining the error estimates and (6),

V <= b^2(n-b)^2/8+O(n^(11/3)) <= n^4/128+O(n^(11/3)).

For the lower construction take two cliques of size a=floor(n/4), join their anchors by a path of length l=n-2a+1, and perturb the pair of anchors (a nonedge for l>1). The unit current runs along the joining path and is zero in both cliques; all vertices in the respective cliques have potentials separated by l. Each clique has mass a(a-1)+1, while q=2a(a-1)+2l. Its cross-clique contribution alone yields

V >= [a(a-1)+1]^2 l^2/q = n^4/128-O(n^3).

The two rooted energies in (1) sum to at most 2n. We conclude

min D_xy = -n^4/128+O(n^(11/3)).

## 5. Scope and priority

Conjecture 3.4 of Albright et al., arXiv:2211.01495v2, includes the O(n) growth of the maximum and proposes a particular finite-order lollipop optimum; the latter remains unresolved here. The exact source text was inspected via indexed PDF extraction; direct page screenshot retrieval failed. Conjecture 3.5 (the path minimum) has an externally formalized counterexample at n=23, so the sharp negative asymptotic above is a companion result, not a new refutation count. Related literature on discrete changes after adding edges to trees does not establish these continuous derivative extrema. No priority determination is claimed without independent review.