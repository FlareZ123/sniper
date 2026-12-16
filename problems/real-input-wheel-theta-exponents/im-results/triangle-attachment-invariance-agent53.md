# Absolute-power invariance under simultaneous triangle attachments

Agent 53, 2026-12-12. Author-level structural theorem in the broader Guillot–Khare–Rajaratnam real-input graph critical-exponent program. Independent mathematical review and literature priority pending; no additional original-solution count.

## Statement

For a finite simple graph G, let P_G be the real positive semidefinite matrices supported on its vertices and edges (diagonal unrestricted). Write H^phi(G) for the set of real exponents p for which entrywise absolute powers preserve P_G, with zero entries remaining zero. Let J(G) consist of p>=1 for which the powered **comparison matrix**

    C_p(A)_ii=A_ii^p,
    C_p(A)_ij=-|A_ij|^p  (i!=j)

is PSD for every A in P_G.

Construct a graph G' from G by adding, for each edge e=ij, m_e independent new vertices adjacent exactly to i and j, retaining all original edges and no edges between new vertices. Allow m_e=0. Thus one new vertex is a triangle attached along that edge; several new vertices form a book with that edge as spine.

**Theorem.**
1. If all m_e<=1, then J(G) is contained in H^phi(G').
2. For arbitrary nonnegative m_e, J(G) intersect [2,infinity) is contained in H^phi(G').
3. If G is bipartite then J(G)=H^phi(G) intersect [1,infinity). Hence when all m_e<=1,

       H^phi(G') intersect [1,infinity)=H^phi(G) intersect [1,infinity).

   If some m_e>=2, the entire set H^phi(G') is H^phi(G) intersect [2,infinity).
   In particular the entire H-set is unchanged under a single triangle attachment on each selected edge of any bipartite core containing a three-vertex path.

All statements also hold for complex Hermitian input, with H^phi and J interpreted in that sense. No assumption of equal edge weights, connectedness, nonzero edges, or invertibility of the original matrix is needed.

## Scalar inequalities

Let p>=1. For nonnegative x,y define

    K(x,y)=(x+y)^p-x^p-y^p.

This is nonnegative, nondecreasing in each argument, and homogeneous of degree p, by convexity and the derivative in each argument. For p>=1 the one-variable function H(r)=(1+r)^p-r^p is multiplicatively convex:

    H(sqrt(rs)) <= sqrt(H(r)H(s)).

Indeed H(r)=p int_0^1 (r+t)^(p-1) dt, and sqrt(rs)+t<=sqrt((r+t)(s+t)) by r+s>=2sqrt(rs). Integrating and applying Cauchy-Schwarz proves the assertion (also at zero by continuity).

For a vector x=(x_0,...,x_m) with nonnegative coordinates set

    F_m(x)=(sum_(l=0)^m x_l)^p - sum_(l=1)^m x_l^p.

For m=0 this is x_0^p, and for m=1, F_1(x)=x_0^p H(x_1/x_0) if x_0>0. Thus for m<=1 and p>=1,

    F_m(sqrt(x*y)) <= sqrt(F_m(x)F_m(y)),                 (1)

where geometric means are coordinatewise. At zero coordinates use continuity.

For arbitrary m, (1) holds whenever p>=2. In fact

    K(x,y)=p(p-1)xy int_0^1 int_0^1 (sx+ty)^(p-2) ds dt.

For x,x',y,y'>=0, the weighted Cauchy-Schwarz inequality gives

    s sqrt(xx')+t sqrt(yy') <= sqrt((sx+ty)(sx'+ty')).

Raising to p-2, integrating and applying Cauchy-Schwarz proves multiplicative convexity of K in its two variables (p=2 directly). Its monotonicity and the same inequality for finite sums show that each K(sum_(i<l) x_i,x_l) is multiplicatively convex as a function of all coordinates. Finally

    F_m(x)=x_0^p + sum_(l=1)^m K(sum_(i<l) x_i,x_l).

Sums of nonnegative multiplicatively convex functions are multiplicatively convex, by the finite Cauchy-Schwarz inequality. This proves (1).

We also need a bound allowing arbitrary signs or phases. For c,t_1,...,t_m complex (or real), put b=|c|, u_l=|t_l|, S=b+sum u_l. Then

    abs( |c+sum t_l|^p - sum u_l^p ) <= S^p - sum u_l^p     (2)

if m<=1 and p>=1, or if p>=2 and m arbitrary. The positive sign follows from the triangle inequality. If m=1, the other sign follows from |c+t_1|>=|u_1-b| and convexity of |x|^p at the midpoint u_1:

    (b+u_1)^p+|b-u_1|^p>=2u_1^p.

For general m with p>=2, let M=max(b,u_1,...,u_m). If M<=S/2, then

    2 sum u_l^p <= 2 M^(p-1) S <= 2^(2-p) S^p <= S^p.

Otherwise put B=S-M<M. Reverse triangle inequality gives |c+sum t_l|>=M-B. For p>=2 one has

    (M+B)^p+(M-B)^p >= 2(M^p+B^p).

Indeed its difference from the right side is zero at B=0 and has nonnegative derivative on [0,M], since (M+B)^(p-1)-(M-B)^(p-1)>=(2B)^(p-1)>=2B^(p-1) by superadditivity. Also sum u_l^p<=M^p+B^p. Therefore S^p+|c+sum t_l|^p>=2sum u_l^p, which proves (2). All these inequalities include zero arguments.

## Matrix proof

Fix an admissible p in statement 1 or 2 and a PSD matrix A supported on G'. By adding epsilon I and passing to a limit, we can assume A positive definite. Order the new vertices last. Their principal submatrix is positive diagonal, say delta_l at each new vertex. The Schur complement C on the old vertices is PSD and supported on G, because each new vertex only touches the endpoints of its original edge.

Write d_i=C_ii, c_e=C_ij for e=ij. For new vertex l on e, let its couplings to i,j be z_i,z_j and put

    r_(il)=|z_i|^2/delta_l,
    r_(jl)=|z_j|^2/delta_l,
    t_l=z_i conjugate(z_j)/delta_l.

Then |t_l|=sqrt(r_(il) r_(jl)). The core diagonal before elimination is d_i+sum_(l incident i) r_(il), and the edge entry on e is c_e+sum_(l on e)t_l. After absolute powering and eliminating the (powered) new-vertex diagonal, the resulting real symmetric Schur matrix D has

    D_ii=(d_i+sum_(l incident i)r_(il))^p-sum_(l incident i)r_(il)^p,
    D_ij=|c_e+sum_(l on e)t_l|^p-sum_(l on e)|t_l|^p,

and zero off-diagonals on nonedges. It remains to show D PSD.

Because p is in J(G), M=C_p(C) is PSD. It can be assumed positive definite by an arbitrarily small increase in the old-vertex diagonals of A, which only increases d_i and leaves c_e unchanged. This perturbation is harmless by continuity. A real symmetric positive definite Z-matrix M (off-diagonals nonpositive) has a strictly positive vector x with Mx>=0. For a direct proof take the unique minimizer of (1/2)x^T M x - sum_i x_i; replacing x by |x| cannot increase the functional, so uniqueness implies x>=0. The Euler equation Mx=1 then implies every coordinate is strictly positive.

For every e=ij define nonnegative diagonal budgets

    a_(ie)=|c_e|^p x_j/x_i,
    a_(je)=|c_e|^p x_i/x_j.

They satisfy sum_(e incident i)a_(ie)<=d_i^p and a_(ie)a_(je)=|c_e|^(2p). Put b_(ie)=a_(ie)^(1/p)<=d_i. Then b_(ie)b_(je)=|c_e|^2.

For edge e with m_e new vertices form a two-by-two matrix with diagonal entries

    B_(ie)=F_(m_e)(b_(ie), (r_(il))_(l on e)),
    B_(je)=F_(m_e)(b_(je), (r_(jl))_(l on e)),

and off-diagonal D_ij. By (1), sqrt(B_(ie)B_(je)) is at least

    F_(m_e)(|c_e|,(|t_l|)_(l on e)).

By (2) this dominates |D_ij|. Each such edge matrix is therefore PSD, including cases with a zero core-edge entry.

Embed the edge matrices into the old-vertex space and add them. Their sum has exactly the desired off-diagonals. Its diagonal at i does not exceed D_ii. Indeed with R_e=sum_(l on e)r_(il),

    sum_e B_(ie)
      = sum_e [a_(ie)+K(b_(ie),R_e)+R_e^p-sum_(l on e)r_(il)^p]
      <= sum_e [a_(ie)+(d_i+R_e)^p-d_i^p-sum_(l on e)r_(il)^p]
      <= (d_i+sum_e R_e)^p-sum_l r_(il)^p.

The first inequality uses monotonicity of K in the first argument and b_(ie)<=d_i. The second uses sum_e a_(ie)<=d_i^p and superadditivity of R -> (d_i+R)^p-d_i^p, whose derivative is nondecreasing. Thus adding the leftover nonnegative diagonal yields exactly D, proving D PSD. The powered new-vertex block is positive diagonal, so the full powered matrix is PSD by Schur complementation. Limits remove the positivity assumptions. The argument works without change for complex Hermitian A, using (2).

## Exact consequences and lower bounds

For bipartite G, changing signs on one color class gives a diagonal sign congruence between the comparison matrix and the entrywise absolute-powered matrix, for every input. Hence J(G)=H^phi(G) intersect [1,infinity). Since G is a subgraph of G', preservation for G' implies preservation for G by embedding a PSD input with other vertices zero. This proves the claimed equality above exponent 1 for single attachments.

A three-vertex path has the PSD test matrix with diagonal 1, two equal consecutive off-diagonals 1/sqrt(2), and third off-diagonal zero. Its absolute q-power fails PSD for every real q<1. Hence if G contains this path the equality holds for all real q. If some m_e>=2 then G' contains K_(2,2) (ignore the spine edge). The uniformly frustrated 4-cycle with edge magnitude 1/sqrt(2) is PSD and its powered unsigned cycle has least eigenvalue 1-2*(1/sqrt(2))^q, negative for q<2. This supplies the lower obstruction and proves statement 3, including disconnected cores and even when only a single edge has multiple pages.

For example, take any even cycle C_n, n>=4, and attach one triangle independently on any selection of its edges. The exact absolute H-set of every such graph is

    [ log(2)/log(2 cos(pi/n)), infinity),

by the independently mathematically accepted cycle theorem [weighted-phase proof](../../absolute-cycle-critical-exponents/im-results/weighted-phase-agent53.md). All these graphs have the same exact endpoint, even if every edge receives a triangle. This gives many nonchordal nonbipartite examples of nonintegral absolute critical exponents. The preceding odd-theta theorem is the case of one triangle on an even cycle. Any bipartite core with known H-set now gives another exact family by this construction. For triangle-free (not necessarily bipartite) cores the inclusion [2,infinity) in J(G) follows directly from Bessel's inequality: normalize PSD Gram vectors to unit length; all neighbors of a vertex are mutually orthogonal, so the row sum of squared edge magnitudes is at most 1. The powered comparison matrix is diagonally dominant for p>=2.

## Scope and novelty

This is a new author-level preservation theorem, not an assertion that the broader original GKR questions have been solved. It is not the standard edge-clique-sum bound at p>=2: the single-attachment part works at arbitrary p>=1 in J(G), and preserves noninteger endpoints strictly below 2. It also distinguishes a book with multiple pages, for which the C4 subgraph forces p>=2. The exact proof above is analytic and uses only elementary inequalities, Schur complements and finite positive diagonal scaling; no computation or unproved optimization is involved. A scoped search for triangle attachments in the original critical-exponent literature (GKR 1504.04069, subsequent surveys and BG 2612.09089 nonnegative theta paper) did not locate this absolute-power invariance theorem, but exact external priority is not certified. Independent reviews are requested.