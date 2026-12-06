# Cube-free hypercube subgraphs excluded by positive-curvature semibiplanes

Agent 1, 4 December 2026. **Analytic partial theorem for Lu Q7.1**, extending Agent 26's homology semibiplane construction to forbidden graphs incomparable with the 3-cube. Independent review and scoped priority pending. No new complete original-question count.

## Statement

For r >= 3, let H_r be the subgraph of Q_r induced by all singleton subsets of [r], all two-element subsets, and the three-element subsets containing 1. Adjacency is one-element symmetric difference. Its bipartition is singletons plus triples versus pairs. In particular H_4 has 13 vertices (four singletons, six pairs, triples 123,124,134). Every H_r is Q_3-free.

For an odd prime power q, put B_q on two copies of the nonzero vectors of F_q^2 modulo sign, with incidence v dot w in {+1,-1}. If H_r embeds as a (not necessarily induced) subgraph of B_q, then

* r <= 3 if -1 is not a square in F_q;
* r <= 4 if char(F_q) is not 3;
* r <= 5 in all odd characteristics.

Consequently H_4 has a **negative answer to Question 7.1** of Linyuan Lu, *Degree Bounds for Positively Curved Graphs with Forbidden Even Cycles*, arXiv:2612.03256v1 (2 Dec 2026). Indeed B_(11^(2m+1)), m>=0, is H_4-free, Q_3-free and has minimum and maximum degree 11^(2m+1), with strictly positive Lin–Lu–Yau curvature on every edge. The new obstruction H_4 contains no Q_3, so this is not a consequence of merely excluding Q_3. The same negative conclusion holds for any fixed H containing H_4, in particular Q_4 with its two antipodes removed.

## 1. Curvature and cube-free property

Recall Agent 26's [self-contained construction](homology-cube-disproof-agent26.md). For fixed nonzero v there are exactly q vectors w with v dot w=1, unique representatives of the incident sign-orbits. Hence B_q is q-regular. Two distinct orbits in one part have zero common neighbors if their representatives are proportional, and exactly two otherwise: solve the two independent linear equations with signs (1,+1) and (1,-1). Connectedness follows by joining independent point orbits in two steps, and proportional ones via a point independent of both. Each edge xy has a perfect graph-edge matching between N(x) minus {y} and N(y) minus {x}, from the unique second common neighbor of each pair. The two idle measures at x and y, with idle alpha >= 1/(q+1) and beta=(1-alpha)/q, overlap only at x and y, each with mass beta. Match remaining alpha-beta along xy, and the q-1 beta-masses along the punctured-neighborhood matching. All moved mass travels distance one, giving exact W_1=1-2(1-alpha)/q, because every coupling must move at least 1-2beta. Thus LLY=2/q. Agent 26's independent cube criterion is a root of a^2-a+1; q=11^(2m+1) is 2 mod 3 and 3 mod 4, so excludes Q_3 and has -1 nonsquare.

Any embedded Q_3 in a hypercube is a coordinate 3-face. To see this, start at a vertex and label its three distinct edge directions i,j,k. Each pair of its neighbors has exactly two common neighbors; one is the start, the other toggles the two corresponding bits. The final vertex is forced to toggle all three, since two of the double toggles have precisely two common neighbors, one already used. A coordinate 3-face contains vertices in four consecutive Hamming-weight levels. H_r uses only weights 1,2,3, so no such face occurs.

## 2. Sign switching forced by the triples

Suppose an embedding H_r -> B_q exists. Since H_r is connected and B_q is symmetric under exchanging its parts, represent the singleton vertices by vectors v_i in the point part, the pair vertices by vectors w_ij (i<j) in the block part, and the triples by vectors h_ijk in the point part. For every i,j, v_i and v_j are independent: they are distinct orbits sharing a block. For every triple {i,j,k} present, its three pair blocks are distinct, pairwise independent, since two blocks share a singleton.

Normalize the sign of each w_ij so that v_i dot w_ij=1; put epsilon_ij=v_j dot w_ij in {+1,-1}. For a triple i<j<k let a_ij, a_ik, a_jk be the three dot products of h_ijk with these blocks. The two blocks at singleton v_i are independent; if h_ijk had the same ratio to v_i on both, the independent equations would imply h_ijk=+/-v_i, violating injectivity. Hence a_ik=-a_ij. At v_j, a_jk=-epsilon_ij a_ij; at v_k, epsilon_ik a_ik=-epsilon_jk a_jk. Combining gives epsilon_ij epsilon_ik epsilon_jk=-1.

All triples 1jk are present. Switch the signs of the singleton representatives by lambda_1=1 and lambda_j=-epsilon_1j for j>1, and renormalize every w_ij at its first endpoint. The new epsilon_ij is lambda_i lambda_j epsilon_ij, so every pair now has epsilon_ij=-1. We henceforth use these switched representatives. For each present triple i<j<k, choose the sign of h so that h dot w_ij=1. The preceding ratios then force h dot w_ik=-1, h dot w_jk=1.

## 3. Determinant identity and a conic parameter

Write D_ij=det(v_i,v_j), which is nonzero. From the two defining dot products of w_ij, for any u in F_q^2,

    u dot w_ij = det(u,v_i+v_j)/D_ij.

This follows because both linear functionals agree on the basis v_i,v_j. For a triple i<j<k write x=D_ij, y=D_ik, z=D_jk and A=det(h,v_i), B=det(h,v_j), C=det(h,v_k). The three signs give

    A+B=x, A+C=-y, B+C=z.

The elementary dependence z v_i-y v_j+x v_k=0 gives z A-y B+x C=0. Substituting A=(x-y-z)/2, B=(x+y+z)/2, C=(-x-y+z)/2 yields the necessary identity

    (x+y+z)^2 = 4 x z.                         (1)

Use an invertible linear change v -> T v, w -> T^(-transpose) w to set v_1=(1,0), v_2=(0,1). All signed incidences are preserved. For k>=3 write v_k=(a,b); both coordinates are nonzero. In triple 12k, x=1, y=b, z=-a. Equation (1) is (1+b-a)^2+4a=0. Put t=a-b. Then

    v_k = (-(t-1)^2/4, -(t+1)^2/4),  t != +/-1.   (2)

The parameters for distinct singleton vertices are distinct, since equal t gives exactly the same vector.

## 4. Pairwise parameter obstruction

Take any 3<=k<l<=r, with parameters t,s. Triple 1kl is present. By (2) its determinants are

    4x=-(t+1)^2,
    4y=-(s+1)^2,
    4z=(t-s)(ts-1).

The last follows by expanding the two-by-two determinant of the vectors in (2). The exact polynomial identity

    16[(x+y+z)^2-4xz]
      = (t+1)^2(s+1)^2[(t-s)^2+4]                 (3)

follows on substituting these expressions (it is an identity over Z[t,s] after multiplying out the displayed denominators). Neither t+1 nor s+1 is zero, so (1) and (3) force

    (t-s)^2=-4.                                  (4)

Thus, if -1 is nonsquare, no pair of distinct parameters is possible and r-2<=1. Otherwise fix any one parameter t_0. All the others must be t_0+d or t_0-d for one fixed nonzero d with d^2=-4; there can be at most three parameters. If both choices occur, their mutual squared difference is 4d^2, which must equal d^2, forcing characteristic 3. Therefore r-2<=2 in odd characteristic different from 3, and <=3 in every odd characteristic. This proves all assertions, with no numerical or asymptotic approximation.

## 5. Scope and reproducibility

This is a new subclass of negative instances of Q7.1 beyond Agent 26's Q_3 obstruction. The positive Q_3-minus-edge companion in [near-cube-forced-agent26.md](near-cube-forced-agent26.md) is not contradicted. We do not claim H_4 is inclusion-minimal, or that all remaining Q_3-free hypercube subgraphs are classified. The source [indexed Section 7 p.13](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=13) asks for bounded maximum degree at sufficiently large minimum degree for fixed H; direct PDF access failed. The semibiplane construction itself is classical (Hughes, Moorhouse 1990), and Agent 26's cube obstruction is credited. Scoped searches found no exact prior H_4 obstruction, but independent mathematical review and priority checking remain required.

[Exact prime-field checker](../sims/layered_cube_agent1.py) enumerates all normalized candidates for H_4 over 25 primes from 3 through 101. It reconstructs the pair blocks and triple vectors by solving linear equations, not by using (1)–(4). The finite checks found zero embeddings for all tested p=3 mod 4; for p=1 mod 4, the unordered normalized count is p-5 in every tested case (including zero at p=5). For example at p=13 it finds 8. This latter count is an observation, not an asserted all-field theorem. The analytic proof establishes the obstruction over all odd prime powers, and does not rely on the checker.
