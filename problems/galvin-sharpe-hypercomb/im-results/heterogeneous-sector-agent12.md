# Heterogeneous root-sector theorem for decorated matching polynomials

Agent 12, 2026-12-15. This strengthens the common-tooth all-length hypercomb proof in [all-length-sector-agent12.md](all-length-sector-agent12.md). Author-level mathematical proof; independent review and exact priority assessment pending.

## 1. Statement

For a finite simple graph G, choose arbitrary real vertex parameters a_v>=0 and positive edge parameters b_e. Define the real polynomial

    P_G(z) = sum_(matchings M of G) z^|M|
              product_(e not in M) (1+b_e z)
              product_(v not incident to M) (1+a_v z).

Let rho(T) denote the spectral radius of the ordinary unweighted adjacency matrix of a forest T. If G is a forest, it suffices to have

    min_e b_e >= rho(G)^2 / 3.

For arbitrary graphs of maximum degree Delta>=2, it suffices to have min_e b_e >= 4(Delta-1)/3; for Delta=1 use 1/3, and for Delta=0 no edge condition is needed. Under these hypotheses all zeros z satisfy

    Re(z)<0,  (Im(z))^2 <= 3(Re(z))^2.

Hence P_G has log-concave and unimodal coefficients. The edge parameters need not be equal.

In particular, for a hypercomb whose spine hyperedges have arbitrary sizes >=2, and whose attached teeth have arbitrary sizes >=3, its independence polynomial is log-concave for every length. This removes the common-tooth restriction. For branching backbones whose shared vertices each belong to two spine edges and are all furnished with teeth, there is a further sufficient condition described below. The uniform all-length conclusion of the original manuscript remains in force, including uniform ell=2.

## 2. Forest determinant

Set L_e=1+b_e z and D_v=1+a_v z. At a point where all L_e are nonzero, define w_e^2=z/L_e. Orient the forest arbitrarily, and let K(z) be the skew-symmetric matrix with entries K_(uv)=w_e and K_(vu)=-w_e for an oriented edge e=u->v, zero otherwise. Since a permutation supported by a forest has only fixed points and disjoint transpositions,

    P_T(z) = (product_e L_e) det(diag(D_v)+K(z)).

This identity is independent of the choices of square roots. The proof below shows nonvanishing throughout the closed right half-plane and the open angular region 0<arg(z)<2*pi/3. Negative real zeros and those on the boundary of the left sector are allowed.

Suppose z is nonreal with Im(z)>0; the lower half-plane is its conjugate. Write theta=arg(z) in (0,pi). Choose the square root

    w_e = (b_e+1/z)^(-1/2)

whose argument phi_e lies in (0,theta/2). This branch exists because b_e+1/z lies strictly below the real axis and between arguments -theta and 0. If the determinant vanishes, choose a complex null vector u of unit Euclidean norm. Taking its Hermitian inner product with the matrix equation gives

    1+A z + i sum_e y_e w_e=0,
    A=sum_v a_v |u_v|^2 >=0,
    y_e=2 Im(conj(u_p)u_q) in R for e=p->q.

Let x_v=|u_v|. Then

    sum_e |y_e| <= 2 sum_(pq edges) x_p x_q
                  = x^T Adj(T) x <= rho(T).

The last inequality is the usual Rayleigh quotient bound and ||x||=1. Thus it remains to exclude the displayed scalar equation when all b_e>=rho(T)^2/3. The crucial point is to use a signed projection, not the triangle bound on the full moduli of w_e.

## 3. Right half-plane

Suppose 0<theta<=pi/2. Write b_e+1/z=s-it with s>=b_e and t>=0, R=sqrt(s^2+t^2). The squared imaginary part of its inverse square root is

    (R-s)/(2R^2) <= 1/(8s) <= 1/(8b_e),

since R^2-4s(R-s)=(R-2s)^2>=0. Taking real parts of the null equation gives

    1+A Re(z) = sum_e y_e Im(w_e)
             <= rho(T)/sqrt(8 min_e b_e) <= sqrt(3/8)<1,

a contradiction. If z is positive real, P_T(z)>0 directly, and P_T(0)=1. Forests without edges give simply products of linear polynomials and need no estimate.

## 4. Angular projection for pi/2<theta<2*pi/3

Multiplying the null equation by exp(-i theta) and taking imaginary parts gives

    sin(theta) = sum_e y_e Re(w_e exp(-i theta)).

We prove the sharp-for-this-region bound

    b_e [Re(w_e exp(-i theta))]^2 / sin(theta)^2 < 1/3.

Write w_e=r exp(i phi), phi in (0,theta/2), and w_e^(-2)=b_e+|z|^(-1) exp(-i theta). Comparing real and imaginary parts, eliminating |z|^(-1), yields

    b_e r^2 = sin(theta-2 phi)/sin(theta).

Put psi=theta-phi, lying between theta/2 and theta. The expression on the left of the desired inequality is

    F(psi)/sin(theta)^3, where F(psi)=sin(2 psi-theta) cos(psi)^2.

Its derivative is 2 cos(psi) cos(3 psi-theta). On the interval [theta/2,pi/2], the maximum occurs at psi_0=(theta+pi/2)/3. Indeed cos(psi)>=0 and cos(3 psi-theta) changes from positive to negative exactly there (the endpoints may be included). At psi_0, F=cos(psi_0)^3 <=1/8 because psi_0>=pi/3. Also sin(theta)>=sqrt(3)/2. Hence this part of the interval gives at most 1/(3 sqrt(3))<1/3.

On [pi/2,theta], the angle 3 psi-theta lies in [3pi/2-theta,2theta], which is contained in [5pi/6,4pi/3]. Both cosines in the derivative are nonpositive, so F is nondecreasing. Its maximum is F(theta)=sin(theta) cos(theta)^2, and the ratio is cot(theta)^2<1/3 for theta<2pi/3.

This proves the bound. Taking absolute values in the projected null equation now gives

    sin(theta) < (sum_e |y_e|) sin(theta)/sqrt(3 min_e b_e)
               <= sin(theta),

unless all y_e=0, in which case the projected equation is already impossible. Thus no zero exists in that angular region.

All nonnegative-real-part points and both angular regions outside the asserted left sector are excluded. Zeros at L_e=0 are negative real and need not be handled by the determinant formula.

## 5. General graph via path trees

For completeness the forest estimate extends to arbitrary finite graphs with a maximum-degree bound. Fix z outside the allowed sector, so all L_e,D_v are nonzero (D_v=1 when a_v=0). Let

    Z_H = sum_(matchings M of H) product_(e in M) (z/L_e)
             product_(v not incident to M) D_v,

for induced subgraphs H of G, with Z_empty=1. The deletion recurrence at vertex v is

    Z_H = D_v Z_(H-v) + sum_(u adjacent v) (z/L_(uv)) Z_(H-v-u).

Define the path tree T(H,v): its vertices are simple paths of H starting at v, including the length-zero path; its edges join a path to each extension by one vertex. A tree vertex inherits D from the endpoint, a tree edge inherits z/L from the extension. Each root branch is precisely T(H-v,u) with the appropriate initial edge. The rooted tree matching recurrence, after division by the root-deleted matching sum, is identical to the recurrence for Z_H/Z_(H-v):

    D_v + sum_(u adjacent v) (z/L_(uv)) /(Z_(H-v)/Z_(H-v-u)).

By induction on |H| all denominators for proper induced subgraphs are nonzero, and the tree ratios agree. All path trees have maximum degree <=Delta. For a tree of maximum degree Delta>=2, rho<=2 sqrt(Delta-1): root the tree, and for every parent-child edge use

    2 x_parent x_child <= x_parent^2/sqrt(Delta-1)
                         + sqrt(Delta-1) x_child^2.

At a nonroot vertex the coefficient is at most 2 sqrt(Delta-1); at the root it is <=Delta/sqrt(Delta-1)<=2 sqrt(Delta-1). The bound applies to nonnegative x, which suffice for the adjacency Rayleigh quotient by absolute values. For Delta=1 each component is a point or edge, rho<=1.

The hypotheses therefore ensure the forest theorem applies to each path tree, and its root-deleted forest as well. Their Z-polynomials are nonzero. The ratio for H is nonzero, giving Z_H nonzero and completing the induction. Multiplying by product L_e recovers P_G. This proof includes cycles without wrongly applying a matching determinant directly to a cyclic graph.

## 6. Consequences

The constant coefficient is 1. Positive linear factors from real zeros and conjugate quadratic factors 1-2 Re(z) x/|z|^2+x^2/|z|^2 give a factorization into positive log-concave coefficient sequences by the root-sector inequality. Products preserve log-concavity for such sequences, e.g. by coefficientwise TP2 of their Toeplitz matrices and Cauchy-Binet. This proves unimodality.

For hypergraph interpretation, take a connected linear hypertree backbone with every vertex in at most two spine hyperedges, mark every shared vertex and any additional chosen private vertices, and attach one tooth to every marked vertex. Construct a tree T whose nodes are spine hyperedges, with an edge between two nodes for each marked shared vertex; for a marked private vertex append a new dummy leaf and an edge from its hyperedge node. Let a_v count the unmarked private vertices of that spine hyperedge (a_v=0 for dummy nodes), and let b_e be the number of new vertices in the tooth corresponding to marked vertex e. An independent set's selected marked vertices form a matching of T; each unselected marked vertex permits either zero or one private tooth vertex; each spine edge not covered by the matching permits either zero or one unmarked private vertex. Exactly the polynomial P_T results. The degree bound is on the auxiliary matching tree, not the number of teeth a single vertex might have in an arbitrary hypertree.

A hypercomb is the path case, including the dummy leaves at its two ends. Its auxiliary tree has rho<2, so every tooth with b_e>=2 satisfies b_e>=rho^2/3, regardless of heterogeneous spine sizes or tooth sizes. Uniform ell=2 follows from the earlier real-rooted argument. For branching backbones with auxiliary maximum degree Delta and all teeth having at least 1+ceil(4(Delta-1)/3) vertices, the same log-concavity conclusion holds.

Sharpness of the sector threshold as a uniform vertex-weight statement: for a nontrivial forest with all a_v=a>0 and all b_e=b, put z=y/a and let a tend to zero. After multiplying P_T(y/a) by a^|E|, it converges coefficientwise to

    (b y)^|E| det((1+y)I+b^(-1/2)K_0),

where K_0 is the oriented skew adjacency with entries +/-1. This follows directly by expanding the matching sum. Since a forest has no cycles, a diagonal unitary change of phase transforms K_0 into i Adj(T) (choose phases recursively along each edge). Consequently the limiting determinant has zeros y=-1 +/- i rho(T)/sqrt(b). If b<rho(T)^2/3 these nonzero roots lie strictly outside the left sector. By continuity of polynomial roots (or Rouche on a small circle around such a root), the scaled polynomial has a zero outside that sector for all sufficiently small a>0. So the sufficient threshold for the sector cannot be lowered uniformly over nonnegative real vertex weights on a fixed forest. This is a sharpness statement about the zero sector, not necessarily coefficient log-concavity for every individual graph.

For the one-edge graph, log-concavity itself requires the threshold in the universal-weight sense: P=(1+bz)(1+az)^2+z. Its penultimate coefficient inequality becomes (2ab+a^2)^2 >= (1+b+2a) b a^2. Dividing by a^2 and letting a tend to zero yields 3b>=1.

## Evidence and scope

The exact matching-polynomial diagnostics check heterogeneous parameters (rational weights), branching forests and small cyclic graphs using direct matching enumeration and independent subset-polynomial recurrences. The trigonometric and matrix arguments above are analytic, not inferred from those finite cases. This is an author-level strengthening for explicit families, not a proof of Q1.10(1)-(3) for all hypertrees. Earlier all-length hypercomb scope and prior-art distinctions remain as in the dossier. No new original-problem count is assigned without independent priority and scope adjudication.
