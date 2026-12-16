# Optimal linear order of the gap, and sharp degree-two local bound

This supplements the exact excursion-gap formula in excursion-gap-agent82.md and completes the optimal-order interpretation of Breen et al. Question 3. Throughout G is connected simple, minimum degree two, not a cycle, with n vertices and m edges. Write Delta=K_hit-K_tr=sum_v gamma_v.

## 1. Sharpening the degree-two estimate

For a target v of degree two, call its neighbors the left and right ports. By reversal, the first-return port matrix is E=[[p,1-p],[1-p,p]] with p>0. Write mu=m, r_left and r_right for the corresponding conditional mean return lengths. The excursion formula gives

    gamma_v = (r_left-r_right)^2/(8 p m^2).

We prove the stronger bound

    |r_left-r_right| <= 2 m p,
    gamma_v <= p/2 <= 1/2.

Let h_xy be the probability of first hitting target v via its left neighbor, starting from the arc x->y, with h_xv equal to 1 or 0 according to the incoming port. For each x != v, use the probability equations (no added constant in the recursion) to set B_x=(1/d_x) sum_y h_xy, j_xy=h_xy-h_yx, rho_x=1/2-1/d_x. They imply

    sum_y j_xy=0;
    (h_xy+h_yx)/2=B_x+rho_x j_xy;
    B_y-B_x=(rho_x+rho_y)j_xy   (interior edges).

At the left neighbor ell, h_ell,v=1, h_v,ell=p; at right neighbor r, h_r,v=0, h_v,r=1-p. Thus with I=1-p,

    j_ell,v=I, j_r,v=-I,
    B_ell=1-(rho_ell+1/2)I,
    B_r=(rho_r+1/2)I.

In particular B_ell<=1-I/2=(1+p)/2, and B_r>=I/2=(1-p)/2. Sum the conservation equation times B_x over x != v; each interior edge contributes -(rho_x+rho_y)j_xy^2. The resulting identity is

    I(B_ell-B_r)=sum_{xy internal}(rho_x+rho_y)j_xy^2 >=0.

If I>0 it proves B_ell>=B_r; if I=0 this ordering is immediate. The interior potential B is harmonic away from the two neighbors (zero-resistance edges can be contracted; conservation on a contracted set follows by cancellation of internal currents). Every component of G-v meets a neighbor of v. The weighted harmonic maximum principle, with B_ell and B_r as boundary data, then gives

    (1-p)/2 <= B_x <= (1+p)/2  for all x != v.

The argument also works if a zero-resistance edge connects two boundary vertices: the equal potentials give consistent boundary data on that contracted class. At v set B_v=(h_v,ell+h_v,r)/2=1/2, in the same interval.

We now relate these exit probabilities to excursion lengths. For an excursion starting at the fixed outgoing arc (v,ell), let N_xy be the number of occurrences of arc x->y up to but excluding the next outgoing arc from v (thus a return length L counts L arcs). Each probability-weighted nonbacktracking prefix ending at x->y without an intermediate hit of v is reversed into a path starting y->x and first hitting v via ell. Its probability is unchanged, since the products of transition factors 1/(d_z-1) at internal vertices are identical. Prefixes of all lengths match the disjoint first-hit alternatives of the reversed walk, including the zero-length prefix for the starting arc. Hence E[N_xy]=h_yx. Summing all arcs,

    r_left=sum_{xy arcs} h_yx=sum_x d_x B_x.

This also gives r_right=2m-r_left by complementarity. The interval for B_x therefore gives m(1-p)<=r_left<=m(1+p), equivalently |r_left-r_right|<=2mp. Substitution proves the improved bound.

Combining with the previous degree>=3 bounds gives the explicit refinement

    0 <= Delta <= n_2/2 + sum_{v:d_v>=3} (d_v-1)/(d_v-2) <= 2n.

Here n_2 is the number of degree-two vertices.

## 2. A family attaining linear growth

For every sufficiently large n let q=floor(n^(2/3)). Join a triangle and K_q by a simple bridge path with l=n-q-3 internal vertices. The path has l+1 edges; the total graph has exactly n vertices and minimum degree at least two. Its number of edges is m=3+q(q-1)/2+l+1.

Every internal path vertex v has degree two and separates the graph into left and right components. A positive return excursion through either port must return via that same port (p=1). Let m_L and m_R be the number of original edges on the corresponding sides, including the incident edge to v, so m_L+m_R=m. The exact conditional return lengths are

    r_left=2m_L, r_right=2m_R.

Indeed, with uniformly chosen first port, the stationary excursion occupation identity from the main proof says each original arc has expected pre-return occupation 1/2 (mean return length m times stationary arc probability 1/(2m)). Only excursions via the left port can visit any of the 2m_L left arcs; conditional on choosing that port, their expected total occupation is therefore 2m_L. Likewise for the right port.

Thus the local gap is exactly

    gamma_v = (m_L-m_R)^2/(2m^2)
            = (1/2)(1-2m_L/m)^2.

The left side containing the triangle has m_L<=3+l+1=O(n) uniformly over all internal path targets; m is of order n^(4/3), and l=n-o(n). Summing those nonnegative local gaps alone yields

    Delta >= (1/2-o(1)) n.

Consequently the maximum discrepancy over n-vertex graphs in the source domain grows as Theta(n), not just O(n); the linear order is optimal. The degree-two local upper bound 1/2 is asymptotically sharp. No claim is made that the sharp global leading constant is 1/2; the existing upper bound remains 2n.
