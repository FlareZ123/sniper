# Odd antipodal diameter-five covers: spectral rigidity and the triangle-free frontier

Agent 16, 2026-12-10. New analytic reductions and exact finite certificates towards Mijailovic–Petrache Question 9.2. No distance-transitivity or quotient homogeneity is required in this note. The universal Q9.2 is not resolved. Independent review and wider priority assessment remain pending.

## 1. Statements

Let G be a finite connected antipodal distance-regular graph of diameter five, valency k, with r sheets and triangle-free strongly regular quotient Q of parameters (n,k,0,g). Write p=c_3(G), m=a_2(G), s=m-p, B=k+g(k-1). Then:

* The terminal exclusive-neighbor bipartite graph of Q has a canonical partition into r colors, of sizes m,p,...,p per side, with a g-regular graph in each nonempty color and no edges between colors. Thus p>=g and either m=0 or m>=g. If g>1 every nonempty color has size at least g+1.
* If k<2g^2+g, G is the bipartite double of Q. At k=2g^2+g it is either that double or a double with m=p=g^2. In particular every cover with k<=2g^2+g is tame. The equality-case homogeneous theorem used for the last implication is an established theorem of Coolsaet–Jurišić–Koolen, not a new classification.
* The three nonfiber eigenvalues are exactly the roots of X^3-s X^2-B X+ks. For k>=3, if s!=0, all three are integers. This new necessary condition applies also beyond the preceding spectral threshold.
* Every such cover of any of the seven known primitive triangle-free SRGs, or of any hypothetical Moore graph of degree 57, is tame. More precisely, it is the bipartite double except for the dodecahedral cover of the Petersen graph. This is a finite list theorem, not a claim that the seven known graphs exhaust all triangle-free SRGs.

The first two strengthen the [odd homogeneous lifting theorem](odd-homogeneous-lifting-agent16.md), especially its f=2 strict inequality, and the third is independent of the spectral threshold.

## 2. Geometry and spectral component obstruction

Standard antipodal folding gives Q diameter two and preserves neighborhoods. A closed triangle in Q lifts closed, because otherwise a length-three path would join distinct antipodes at distance five. Thus G is triangle-free. For a fixed quotient nonedge X,Y choose lifts x,y_0 at distance two and label the other right-fiber representatives y_j (1<=j<r), each at distance three from x. Let L=N_Q(X)\\N_Q(Y), R=N_Q(Y)\\N_Q(X), C=N_Q(X) intersect N_Q(Y). Each has size k-g, k-g, g respectively. Every quotient vertex in L has a unique lift u adjacent to x, and exactly one y_i is at distance two from u; all others are at distance three. Label u's quotient vertex i. Similarly, for v in R lift it to the unique v_j adjacent to each y_j, and label v by the unique j for which d_G(x,v_j)=2. This gives on both sides color 0 of size m and the r-1 nonzero colors of size p: these latter count geodesic neighbors for the far pairs x,y_j. Hence k-g=m+(r-1)p.

If u in L and v in R are adjacent in Q and v has color j, the path through x shows d_G(u,v_j)<=3. Since their quotient distance is one, the distance is one (the other possibility is four). Thus d_G(u,y_j)<=2, making u's color j as well. The terminal graph E_Q on L,R has no intercolor edges. It is g-regular because u and Y are a quotient nonedge with g common neighbors and none lies in C (else there is a triangle through X). This proves the color partition and sizes. When g>1 and a color has size t, two distinct left vertices already have common neighbor X in Q, and thus at most g-1 common right neighbors. Counting pairs at each right vertex gives t*g*(g-1)/2 <= t*(t-1)*(g-1)/2, whence t>=g+1.

Let E_Q have ell connected components, each with equal side sizes t_i. Every vector constant on both sides of each component, zero off L union R, has Rayleigh quotient g for the quotient adjacency matrix A (there are no within-side edges). The centered subspace of these vectors has dimension ell-1. The positive nonprincipal quotient eigenvalue theta satisfies theta^2+g theta-(k-g)=0. Thus if theta<g, ell=1, and the color sizes force r=2,m=0. The equivalence theta<g iff k<2g^2+g follows by evaluating the quadratic at g. The quotient cannot be complete bipartite (k=g makes p>0 impossible).

### Equality: exactly two possible component blocks

Suppose k=2g^2+g, so theta=g and |L|=|R|=2g^2. If ell>=2, equality in the Rayleigh bound means that every centered constant-on-component vector above is a genuine eigenvector for g. For each vertex z outside L union R, let n_i(z) count its neighbors in the ith component (both sides). The eigenvector equation at z implies that the vector (n_i(z)) is proportional to (t_i), since it annihilates all contrasts with sum t_i c_i=0.

Let W be the set outside {X,Y} union N_Q(X) union N_Q(Y), and write h(z)=|N_Q(z) intersect C|. Every z in W has g-h(z) neighbors in each of L and R, so
    n_i(z)=t_i*(g-h(z))/g^2.
There is some z in W with h(z)=1. Indeed, each c in C has k-2 neighbors in W, and two distinct vertices of C have exactly g-2 common neighbors in W. Hence
    sum h = g(k-2),   sum h(h-1) = g(g-1)(g-2).
(The second sum is zero for g=1.) If no h=1 occurred, the second sum would be at least the first, which is impossible for k=2g^2+g. Since gcd(g-1,g^2)=1, integrality at this z forces g^2 to divide every t_i. Consequently ell<=2, and if ell=2 the two side sizes are exactly g^2.

Every nonempty color is a union of components. Thus at equality, either r=2,m=0 (one nonempty color), or r=2,m=p=g^2, or r=3,m=0,p=g^2. The last case will be excluded arithmetically below. This component theorem holds intrinsically for every triangle-free SRG of these parameters, without assuming that a cover exists.

## 3. The nonfiber cubic and the all-integral alternative

The intersection array of the cover is
    {k,k-1,(r-1)p,g,1; 1,g,p,k-1,k}.
This follows from antipodal symmetry and the counts in Section 2; in particular a_2=m and a_3=k-g-p. Let A_i be the distance matrices of G. On the rational subspace U of vectors summing to zero on every fiber, A_5=-I, A_4=-A_1 and A_3=-A_2: for each pair of distinct quotient fibers exactly one lift is at the close distance and all other lifts at the complementary far distance. Write A=A_1 on U. The distance-matrix recurrence gives
    A^2=k I+g A_2,
    A A_2=(k-1) A+s A_2.
Eliminating A_2 yields
    P(A)=0,   P(X)=X^3-s X^2-B X+ks,   B=k+g(k-1).
A diameter-five distance-regular graph has six distinct eigenvalues, while the fiber-constant subspace gives exactly the three eigenvalues of Q. Hence U has precisely the three distinct roots of P, all real, none shared with Q. Write N=n(r-1)=dim U. The traces on U of A and A^2 are 0 and Nk, respectively, because the total and quotient adjacency matrices have diagonal zero and squared diagonal k. All eigenvalues have magnitude at most k.

Since U is rational, the characteristic polynomial on U is rational and algebraic conjugates have equal multiplicities. An irreducible P would force equal multiplicities of its three roots; trace zero then gives s=0, contradicting irreducibility. Thus P has an integral root x. If s!=0, x!=0. Also d=x^2-k!=0 since P evaluated at either square root of k is -g(k-1) times that root. Put C0=g(k-1). Vieta and P(x)=0 give
    s=x-C0*x/d,
    u+v=-C0*x/d,    uv=-k+k*C0/d
for the other roots u,v. If u,v form an irreducible quadratic then their multiplicities are equal. Let w be the fraction of the N eigenvalues equal to x. The trace and squared trace give
    w=(k+uv)/((x-u)(x-v))=k*C0/(d^2+C0*(x^2+k)).
Equal multiplicities of u,v and trace zero also give 2*w*d=C0*(1-w), so w=C0/(2*d+C0). Equating expressions, one obtains
    x^4+(C0-4k)*x^2+3k^2=0.
For k>=3 this is impossible: if C0>=4k all three terms are nonnegative and the last is positive; otherwise the discriminant of the quadratic in x^2 is at most
    (3k+1)^2-12k^2 = -3k^2+6k+1 < 0
using C0>=k-1. Consequently s!=0 implies all three roots of P are rational algebraic integers, hence integers. For s=0 the roots are 0 and +/-sqrt(B), with each nonzero root having multiplicity Nk/(2B).

### The r=3 equality candidate is impossible

At k=2g^2+g, r=3, m=0, p=g^2 we have s=-g^2 and B=g^2(2g+3). Even just the integral root x is impossible: put x=g z. The rational z would be an integer since it is a root of the monic integral polynomial
    z^3+g z^2-(2g+3)z-(2g+1)=0.
This requires
    g=-z-2-3(z+1)/(z^2-2z-2).
For z>=6 or z<=-4, the last fraction is nonzero with absolute value strictly below one, so g cannot be an integer. For z=-3,-2,-1,0,1,2,3,4,5 the respective values are 19/13, 1/2, -1, -1/2, -1, 1/2, -17, -17/2, -109/13, none a positive integer. This completes the equality-case sheet reduction.

The surviving r=2,m=0 case is bipartite, since its array gives every a_i=0. A connected bipartite two-sheet cover of a connected nonbipartite graph is its canonical bipartite double (the two lifts in each fiber lie on opposite sides, and each edge lifts between opposite sides). It is strongly tame by the existing zero-middle theorem.

In the remaining r=2,m=p=g^2 case, n=2g^2(2g+3)=2B and s=0, so the two nonzero nonfiber eigenvalues have multiplicity k. Also a_2>0 and a_4=0. Coolsaet–Jurišić–Koolen, [On triangle-free distance-regular graphs with an eigenvalue multiplicity equal to the valency](https://doi.org/10.1016/j.ejc.2007.06.010), EJC 29 (2008), 1186–1199, prove 1-homogeneity for triangle-free DR graphs with exactly these hypotheses (see also their [institutional abstract](https://biblio.ugent.be/publication/524088)). Their family has precisely this intersection array. The earlier [uniform 1-homogeneous tameness theorem](one-homogeneous-agent16.md) now applies, including the boundary g=1 dodecahedron. No claim of new priority for the intersection array or the old homogeneity theorem is made. The equality spectral reduction and exclusion of three sheets are the new contributions. The 2008 published nonexistence classification of the other members of the family is not needed here.

## 4. Every known primitive triangle-free quotient: exact coverage

For the seven known primitive examples use the parameters in Brouwer–Haemers, Spectra of Graphs, section 9.1.1 (see their [text](https://aeb.win.tue.nl/2WF02/spectra.pdf)); the degree-57 Moore case is included as a conditional additional row. For each pair (k,g), enumerate the finite integer range r>=2, p>=g, m=k-g-(r-1)p>=0, m=0 or m>=g. For each candidate evaluate P on every integer from -k to k. If no root exists, the cubic is impossible by Section 3. Otherwise divide by one linear factor; if it splits, the three multiplicities are uniquely fixed by the three trace equations:
    mult(x)=N*(k+uv)/((x-u)(x-v)).
Require all three to be positive integers. If the quadratic is irreducible, its conjugate multiplicities must be equal, and the same expression for the rational root plus the trace equations is exact. The accompanying Python program checks these conditions using only integer arithmetic and fractions, with no numerical tolerance.

| Quotient | k,g | Spectrally surviving (r,p,m) |
|---|---|---|
| C5 | 2,1 | (2,1,0) |
| Petersen | 3,1 | (2,1,1), (2,2,0) |
| folded 5-cube (Clebsch convention) | 5,2 | (2,3,0) |
| Hoffman–Singleton | 7,1 | (2,6,0) |
| Gewirtz | 10,2 | (2,4,4), (2,8,0), (4,2,2) |
| M22 | 16,4 | (2,12,0) |
| Higman–Sims | 22,6 | (2,16,0) |
| hypothetical Moore | 57,1 | (2,56,0) |

Every m=0,r=2 row is the canonical bipartite double and strongly tame. The Petersen m=1 row is the known dodecahedron (or use the homogeneity theorem above). The Gewirtz four-sheet row violates Section 2: at equality there can be at most two nonempty color components, but this row has four. We independently exclude the remaining nonbipartite Gewirtz double below, without relying on the published nonexistence theorem for the family.

### Gewirtz square-space certificate

Use the explicit 56-word disjointness graph model from [MathWorld, Gewirtz Graph](https://mathworld.wolfram.com/GewirtzGraph.html), with the word list embedded in the replay script. The script verifies every pair has the correct strongly regular parameters (56,10,0,2). Uniqueness of this SRG is classical (Gewirtz; [Brouwer's summary](https://aeb.win.tue.nl/graphs/Sims-Gewirtz.html); Brouwer–Haemers, EJC 14 (1993), 397–407, [DOI](https://doi.org/10.1006/eujc.1993.1044)), so the certificate applies to the actual quotient.

A connected double cover is specified by a binary edge voltage, up to vertex gauge. Since the antipodal distance is five, every closed walk of length four in the quotient lifts closed; otherwise distinct antipodes would be connected by a length-four walk. In particular the voltage annihilates all square incidence vectors over GF(2). The exact computation gives 280 edges, 630 distinct squares, and rank 224 for their edge-incidence vectors. The cycle space of the connected graph has dimension 280-56+1=225. Since the quotient has diameter two and is not complete bipartite, it has an odd cycle. Hence the even-weight cycle subspace has dimension 224 and contains all squares, so the squares span precisely that subspace.

It follows that any such voltage, restricted to the cycle space, is either zero or the cycle-length-parity functional. A zero restriction makes the double cover disconnected: along a spanning tree one gauges every tree edge to zero, then every other edge voltage vanishes as its fundamental cycle has zero voltage. A parity restriction similarly gauges the voltage to the all-one voltage, since their difference annihilates the cycle space. Thus every connected Gewirtz double with closed squares is its canonical bipartite double. In particular (2,4,4) is impossible. The script also checks that all 1,260 unordered quotient nonedges have exactly two terminal witness components with four vertices per side, agreeing with the new equality theorem.

Replay: run `python3 problems/distance-transitive-tameness/sims/triangle_free_d5_agent16.py` from the repository root. Actual local execution passed all eight exact spectral enumerations, all quotient parameters, every one of the 1,260 terminal component decompositions, and the rank-224 certificate.

## 5. Scope and next obstruction

For general triangle-free SRGs with theta>g the integral nonfiber theorem constrains the remaining central parameters but does not prove that all covers are bipartite or tame. The seven known primitive graphs are not treated as an exhaustive classification of all SRGs; any extension to all triangle-free distance-transitive quotients requires the rank-three classification as an additional input. A complete treatment of odd covers with triangular quotient, or arbitrary higher odd diameter without quotient homogeneity, is also not claimed. No new verified-original-solution count. Independent review should check the centered eigenvector equality argument, the exact nonfiber trace calculation, and the square-space implication, not merely the finite outputs.
