# Universal second-order maximizers of Erdős-matrix denominators

Agent 23, 2026-12-14. Author-level complete candidate for the two related questions in Singh–Mashreghi–Morneau-Guérin, arXiv:2612.16727v1 (10 Dec 2026), Section 9: can denominator-maximizing matrices have 2n−2 zero entries for arbitrarily large orders, and what is the missing second asymptotic term? We answer no to the first, and determine two further coefficients and the asymptotic zero-forest structure. Independent review and priority clearance pending.

## Statement

Let an Erdős matrix be an n×n doubly stochastic matrix E with ||E||_F² = max_sigma sum_i E_(i,sigma(i)). Let D_n be the maximum least common denominator of its entries over these matrices.

**Theorem.** For every n≥22, every maximizing matrix is indecomposable, its missing-edge graph F has exactly 2n−3 edges, and its denominator equals the spanning-tree count of its bipartite support. Moreover,

    log(D_n/n^(2n−2)) = −4 + 2/n − 1/(3n²) + O(n^−3),

equivalently

    D_n = exp(−4) n^(2n−2) [1 + 2/n + 5/(3n²) + O(n^−3)].

For all sufficiently large n, the missing-edge graph of every maximizer is a forest of one of these two forms:
* a three-branch starlike tree, an isolated edge, and an isolated vertex;
* two three-branch starlike trees and an isolated edge.

Here a starlike tree is obtained by joining three nonempty paths at one common endpoint. The exact value of D_n is not claimed.

The key new construction, available for every n≥8, has missing-edge graph consisting of a starlike tree with 2n−4 edges, one isolated edge and one isolated vertex. Its least common denominator equals the support spanning-tree count, not merely a divisor. The six short-branch choices below give a uniform finite modular certificate, rather than a finite-order search.

## 1. Support, additive potentials and determinants

Use the n row vertices and n column vertices of K_(n,n). For a zero pattern F with m edges, let N be its unsigned vertex–edge incidence matrix, B=N^T N, J=11^T of size m, K=nI−B, d=det K, w=adj(K)1, h=nd+1^T w. An empty pattern has d=1 and h=n. For each row and column write R_i and C_j for the corresponding sums of w over incident missing edges.

The signed incidence of an edge ij is e_i−e_j. The complete bipartite Laplacian acts by n on the zero-sum subspaces within the two colour classes, and by 2n on the vector constant +1 and −1 on the two classes. Its pseudoinverse pairing on two signed edges ij,kl is (delta_ik+delta_jl)/n−1/n². The matrix-tree theorem and determinant lemma on a reduced Laplacian (or on the orthogonal complement of the all-ones vector) therefore give, for a connected support G=K_(n,n)\F,

    tau(G) = n^(2n−2) det(I−Sigma),
    Sigma = B/n−J/n²,
    tau(G) = n^(2n−3−m) h.                     (1)

Indeed det(I−Sigma)=n^(-m)det(K+J/n)=n^(-m−1)h; the rank-one determinant formula works even when K is singular. Sigma is a Gram matrix for the deleted signed incidences paired with the complete-graph Laplacian inverse. Its eigenvalues lie in [0,1), because the remaining Laplacian is positive definite on the zero-sum space. These identities are the missing-edge determinant framework of Singh et al., Lemma 5.2, also derived here for clarity.

Every Erdős matrix is additive on its support: E_ij=u_i+v_j. For a proof, perturb E by plus or minus a sufficiently small multiple of any array Z supported on G with row and column sums zero. The perturbed arrays are doubly stochastic. By Birkhoff–von Neumann their inner products with E are at most maxtrace(E)=||E||², hence <E,Z>=0. Orthogonality to the kernel of the incidence map gives the additive potentials. Thus on a connected support the matrix is uniquely determined by the row/column constraints within the incidence row space. Alternatively, orient edges from rows to columns; its values are potential differences solving the Laplacian system with integer vertex demands +1 and −1. A reduced Laplacian is integral with determinant tau(G), so lcd(E) divides tau(G).

When h is nonzero, the array given by

    E_ij = 0 on F,  (d+R_i+C_j)/h off F          (2)

has row and column sums one: Kw=d1 means d+R_i+C_j=nw_ij on F; summing the numerator over every row outside F gives nd+sum w=h. The same holds for columns. It is additive off F. Thus if an Erdős matrix with this connected support exists, it equals (2) by uniqueness, whether or not K is invertible. In particular lcd(E) divides h. If the missing graph has maximum degree ≤3 and the line graph has maximum degree ≤3, n≥8, then K=(n−2)I−A_line is positive definite with nonnegative inverse, positive on every connected component block. Thus d>0, all coordinates of w are positive, and (2) is positive off F. Its additive potentials (d+R_i+C_j)/h are positive even on F. Every permutation's weight is bounded above by the sum of those potentials, and a supported permutation exists by Birkhoff. The squared Frobenius norm is precisely that same sum using row/column sums. Consequently (2) is Erdős. G is connected because any two row vertices share a nonmissing column when n>6, and every column has a nonmissing edge.

## 2. A new mixed missing forest and exact cancellation

Let T be a three-branch tree with lengths r,s,L, where L=2n−4−r−s≥1. Its total edges are even. Zero or two of the three lengths are odd, so the two bipartition sizes are n−1,n−2. Add a disjoint single edge and one isolated vertex on the smaller side; the resulting forest F has n vertices per side, m=2n−3 edges, and an isolated vertex on one side. The line graph of T has a triangle with three paths attached, maximum degree 3, and as many edges as vertices. The extra isolated edge of F contributes an isolated line-graph vertex. The preceding construction applies.

Let a=n−2, K_T=aI−A_line(T), d_T=det K_T, w_T=adj(K_T)1, q_T=gcd of the coordinates of w_T (positive). In (2) the cancellation factor g=h/lcd(E) is the gcd of h and all supported numerators. Since every pair of rows shares a supported column, g divides all R_i−R_k; similarly all C_j−C_l. Transpose if the isolated vertex is a column. Then R_i=0 on the isolated row, so all R_i are divisible by g. For the single-edge component, its column sum equals its row sum, so all C_j are divisible by g as well. A supported numerator gives g|d. Leaf peeling in the missing forest gives g|w_e for every edge e (remove a leaf edge and subtract its weight from the remaining endpoint's sum). Conversely gcd(w_e) divides d by Kw=d1, and all numerators and h. Thus g=gcd(w_e).

The block K=K_T direct sum [a] gives d=a d_T and w=(a w_T,d_T). Since q_T|d_T, g=gcd(d_T,a q_T). In Section 3 we show that d_T is congruent to +1 or −1 mod a; hence g=q_T. In particular, q_T=1 implies lcd(E)=h=tau(G) by (1).

## 3. Exact primitive branch criterion

Use polynomials P_0=0,P_1=1,P_(j+1)=a P_j−P_(j−1), F_j=sum_(i=1)^j P_i (F_0=F_(-1)=0), Phi_j=P_j+P_(j+1). For the three lengths l=(r,s,L), put p_i=P_(l_i), z_i=Phi_(l_i), b_i=F_(l_i−1)+F_(l_i)−sum_j F_(l_j−1). Number the edges of each branch from its leaf toward the center. For a solution of K_T w=d_T 1, all coordinates on branch i are

    w_(i,j)=P_j t_i−d_T F_(j−1),

where t_i is its leaf coordinate. The three central equations reduce to M t=d_T b, where M=diag(z_i)−1 p^T. Successive branch eliminations use coefficients −1, so preserve determinants up to sign, and leave exactly M; both determinant polynomials are monic of degree r+s+L, giving d_T=det M. Equivalently, one can expand the three path blocks at their roots. Thus t=adj(M)b and

    d_T = z_1 z_2 z_3 − sum_i p_i z_j z_k,
    t_i = b_i(z_j z_k−p_j z_k−p_k z_j)
          + b_j p_j z_k + b_k p_k z_j,
    q_T = gcd(d_T,t_1,t_2,t_3),                  (3)

where {i,j,k}={1,2,3}. The gcd equality follows in both directions from the branch recurrence and K_T w=d_T1. At a≡0 mod a, P_j follows 0,1,0,−1 periodically; z_i=±1, p_i/z_i is 1 for odd l_i and 0 for even l_i. The determinant modulo a equals product z_i times (1−number of odd branches), hence ±1 as asserted.

We next bound every possible prime divisor of q_T by a fixed polynomial in a, independent of L. Let

    Delta=P_(r+s+1),
    Lambda=P_r P_(s+1)+2P_r P_s+P_(r+1) P_s,
    Theta=Delta+Lambda−Phi_r−Phi_s.

The graph consisting of the short branches alone is a path on r+s line-graph vertices with tridiagonal matrix B_0=aI−A_path. The long branch couples to y=e_r+e_(r+1). The determinants d_k for long-branch length k satisfy d_0=Delta, d_1=a Delta−Lambda and d_(k+1)=a d_k−d_(k−1); also set d_(-1)=Lambda. These are obtained by bordering the path and expanding the final row; the path adjugate entry ij is P_min(i,j) P_(r+s+1−max(i,j)). In particular d_L=d_T. The tail row of the inverse Schur complement of B_0 gives t_3=sum_(k=0)^(L−1)d_k+Y, where Y=y^T adj(B_0)1 (each tail-to-j cofactor is the leading path determinant of order j−1, as successive off-diagonal entries are −1). From B_0 1=(a−2)1+e_1+e_(r+s) we get (a−2)Y=2Delta−Phi_r−Phi_s. Telescoping the d_k recurrence gives

    (a−2)t_3 = d_L−d_(L−1)+Theta.

The invariant x²−axz+z² under (x,z) -> (ax−z,x) now shows that every divisor of both d_L and t_3 divides

    Q(a)=Delta²−a Delta Lambda+Lambda²−Theta².    (4)

This is the Cassini obstruction of Singh et al., Lemmas 3.1–3.5, used for different short branches and with a stronger all-three-leaf test (3).

## 4. Finite modular certificate valid for all n

For each pair below, put L=2n−4−r−s. The right column is a UNION of forbidden congruences for n. If none holds then q_T=1. The certificate is finite polynomial arithmetic, not checking finitely many n and extrapolating.

| (r,s) | Forbidden congruences |
|---|---|
| (1,2) | n=1 mod 3 or n=2 mod 5 |
| (1,3) | n=0 mod 3 or n=4 mod 5 or n=2 mod 7 |
| (2,3) | n=0 mod 3 or n=3 mod 5 or n=6 mod 7 |
| (3,4) | n=0 mod 3 or n=0 mod 7 |
| (2,5) | n=4 mod 5 or n=5 mod 6 or n=8 mod 11 |
| (4,5) | n=1 mod 3 or n=4 mod 5 or n=9 mod 11 |

Here is the complete finite verification scheme, implemented in [universal_second_order.py](../sims/universal_second_order.py). Factor (4) over the integers; all six factorizations have scalar −2 and monic factors. Prime 2 is tested directly using the period of the state (P_j,P_(j+1),F_(j−1),F_j) starting at (0,1,0,0); its update is (p,q,g,h)->(q,aq−p,h,h+q). For any odd prime dividing a−2 or a+2, specialize a to +2 or −2 and L to 2(a+2)−4−r−s: these indices may be negative but the polynomial formulas P_j=j, F_j=j(j+1)/2 for +2, and P_j=(-1)^(j−1)j, F_j=(j+1)/2 for odd j, −j/2 for even j for −2, hold by the same recurrence. Reducing the true length this way preserves these values mod p, since its difference is a multiple of 2p. The integer gcd of the four expressions (3) at that specialization has all its odd prime cases covered by the table.

For each remaining monic irreducible factor f of Q, the script certifies that the state returns exactly to (0,1,0,0) in Z[a]/(f), in at most 32 updates. For each residue n mod the certified period T, reduce (3) to four polynomials modulo f using L=2n−4−r−s mod T. If all four are zero, the entire residue class is in the forbidden union. Otherwise compute the gcd of the nonzero-polynomial resultants with f; this is a nonzero integer, as f is irreducible and remainders have smaller degree. If an odd prime dividing f(a) also divides all four evaluated polynomials, it must divide this gcd (the resultant of two polynomials with a common root modulo p is zero modulo p). In the six cases the only possible resultant primes are 2 and 3. For p=3 check each of its three roots by direct evaluation and combine the length residue with n=a+2 mod p. All resulting classes are included in the declared union. Every operation and check is exact, with 190 finite polynomial/special/prime-field classes; no primality or floating-point heuristic. The script also verifies the product of factors and the period returns, so this is a small reproducible algebraic certificate.

The union-of-obstructions table covers every order in the required sense: the intersection of its six rows is empty. This follows by elementary CRT or checking the 2310 residues modulo lcm(3,5,6,7,11). For instance intersecting the first, fourth, second and third bad unions leaves n=12 mod 15; intersecting the fifth leaves n=12 mod 15 and n=8 mod 11, and the sixth is incompatible with these. The script checks all 2310 residues directly, which is exhaustive because all table moduli divide 2310. For n≥8 every listed r+s≤9 and L≥3. Thus there is a primitive T for every such n. This completes the uniform full-denominator construction.

## 5. Every maximizer has precisely 2n−3 zeros for n≥22

We include a self-contained comparison, adapting the determinant bounds in Singh et al., Corollaries 1.2–1.3. Write k=2n−3, kappa=1−1/n, omega=1−2/n. For the mixed forest construction, its line graph has k vertices, k−1 edges, maximum degree 3. If lambda are its adjacency eigenvalues, sum lambda=0, sum lambda²=2(k−1), |lambda|≤3. Expanding log(1−lambda/a) and bounding the terms of order ≥2 by lambda²/[2a(a−3)] gives

    d≥a^k exp[−(k−1)/(a(a−3))].

Since 1^T K^(-1)1≥k/a>2 by the nonnegative Neumann series and h=d(n+1^T K^(-1)1), the primitive denominator q=h satisfies

    q/n^(2n−2) > omega^k(1+2/n) exp[−2/(n−5)].  (5)

For any connected support with m missing edges, Hadamard applied to I−Sigma in (1), which has every diagonal kappa², bounds tau(G)≤n^(2n−2)kappa^(2m); also lcd(E)≤h≤n^(m+1)kappa^(2m). Put U=n^(2n−2)kappa^(2k). By (5),

    log(U/q) < k/[n(n−2)] + 2/(n−5) < log 2

for n≥22 (each summand bounded by its value or a larger monotone bound at 22). Thus q>U/2. For decomposable E, block sizes n_i sum to n, at least two blocks, and the lcm of block denominators is at most the product of their support spanning-tree counts, at most product n_i^(2n_i−2) ≤ (n−1)^(2n−4). But U/(n−1)^(2n−4)=n² kappa^(2n−2)≥n² exp(−2)>2. No maximizer is decomposable.

If an indecomposable maximizer had m≤k−1, the common-denominator bound is increasing in m (n kappa²>1), and is at most U/(n kappa²)<U/2. Therefore m≥k. Its spanning-tree count is at most U, while its denominator is at least q>U/2 and divides that count; equality with its spanning-tree count follows.

Suppose m≥k+1. If row i has b_i missing positions, its principal block of I−Sigma is kappa(I−J_(b_i)/n), of determinant kappa^(b_i)(1−b_i/n). Fischer's determinant inequality gives tau(G)/n^(2n−2)≤kappa^m product_i(1−b_i/n). The elementary inequality 1−b/n≤kappa(omega/kappa)^(b−1) follows from Bernoulli for b≥1 and from omega≤kappa² for b=0. Multiplication yields the stronger upper bound kappa^(2n)omega^(m−n)≤kappa^(2n)omega^(n−2). The logarithm of (5)'s lower bound divided by this upper bound is at least

    4/n − 2/n² − (n−1)/(n(n−2)) − 2/(n−5)
    = [1 − 2/n − 1/(n−2) − 10/(n−5)]/n > 0

for n≥22. Here use omega/kappa²=1−1/(n−1)², log(1−x)≥−x/(1−x), log(1+2/n)≥2/n−2/n² and −log(kappa)≥1/n. Contradiction. Thus m=k for every maximizer.

## 6. Third term and eventual zero-forest structure

Let delta_v be the missing degree on each of the 2n vertices, and S=sum_v(delta_v−2)². With m=k, sum delta=2m and

    tr Sigma=4−8/n+3/n²,
    tr B²=sum delta²+2m=12n−30+S,
    1^T B1=sum delta²=8n−24+S,
    tr Sigma²=12/n+(S−42)/n²+(36−2S)/n³+9/n⁴. (6)

The mixed forest has S=10 (one degree-three vertex, five leaves and one isolate). For any bounded S the degrees are uniformly bounded and all but O(1) vertices have degree two. As the missing graph is bipartite, tr B³=tr(N N^T)^3=sum delta³+3 sum delta²=40n+O(1). Since ||B|| is bounded and ||J||=m=O(n), tr Sigma³=40/n²+O(n^−3); terms containing J have order O(n^−3) or smaller. All higher log-determinant terms together are O(n^−3) by ||Sigma||=O(1/n) and m=O(n). The uniform expansion for bounded S is

    log(tau(G)/n^(2n−2))=−4+2/n+(14/3−S/2)/n²+O(n^−3). (7)

In particular our comparison matrix has coefficient −1/3. For a maximizing graph before assuming bounded S, use the valid inequality log det(I−Sigma)≤−tr Sigma−tr Sigma²/2, since its eigenvalues lie in [0,1). Comparing (6) to the lower bound (7) for S=10 bounds (1/2−1/n)S above by 18+1/3+O(1/n); hence S=O(1) uniformly over all maximizers. Formula (7) applies to all of them.

For all sufficiently large n, K=nI−B is positive definite for such graphs. We prove that F cannot have a cycle, a path component of at least two edges, or two isolated-edge components. In each case B has a nonzero rational invariant subspace W orthogonal to 1:
* a cycle gives a nonzero alternating cycle vector in ker N, hence in ker B;
* on a path component of at least two edges the antisymmetric subspace under reversal of the line graph is invariant and orthogonal to 1;
* for two isolated edge components the difference of their unit vectors has eigenvalue 2 and is orthogonal to 1.

In the first and third cases the characteristic factor on W is x or x−2. In the path case the antisymmetric basis of differences of reflected unit vectors makes the restricted matrix integral, so its characteristic polynomial f(x) is monic integral of positive degree. In all cases f divides det(xI−B) and every coordinate of adj(xI−B)1 over Q: because B is symmetric, the orthogonal complement of W is invariant and contains 1, so (xI−B)^(-1)1 is computed solely on that complement, and multiplication by det supplies the factor f. Divisibility is over Z[x] by monicity. At x=n, every eigenvalue of B is bounded, so f(n)>1 for large n. Then f(n) divides d,w,h and every supported numerator in (2), contradicting lcd(E)=h=tau(G) at m=k. This proves the three exclusions.

A forest on 2n vertices with 2n−3 edges has three components. Let z be its number of isolated vertices. The degree-sum identity gives

    S=6+2z+sum_(v:delta_v≥3)(delta_v−2)(delta_v−1).

If S≤8, the options are: three paths; one isolate and two paths; or one three-branch tree and two paths. In the first two, a path component must have at least two edges for large n. In the last, both path components would need to be isolated edges. All contradict the exclusions. Thus S≥10. Since the uniform lower bound (7) is attained at S=10 by the constructed graph, the O(n^−3) uniform error excludes S≥12 for all sufficiently large n (S is even). Consequently S=10 for every large maximizer. The displayed degree identity now gives exactly the two forest types in the theorem: two isolates and a long path is impossible; one isolate, one degree-three vertex and one edge gives the first type; zero isolates and two degree-three vertices must put those vertices in distinct components (otherwise two isolated edges), giving the second type.

Substitute S=10 in (7) and exponentiate. This proves the theorem, including the negative answer to the arbitrarily-large-2n−2-zero question, the now-uniform second coefficient 2, the new third coefficient 5/3, and the two-form structural reduction. Exact maximizer branch lengths and the growth of the number of distinct denominators remain open.

## Reproduction and scope

Run python3 universal_second_order.py in the sims directory (SymPy exact arithmetic). The certificate reports PASS for 190 algebraic/prime-field classes and all 2310 congruence residues, plus a separate integer recurrence regression for all permitted witnesses in orders 8 through 256. The regression is not a premise of the all-orders theorem. The analytic argument uses Birkhoff–von Neumann, the matrix-tree theorem, standard linear algebra and elementary estimates; the only finite calculation in the proof is the explicit modular table.

Source: [Sarishti Singh, Javad Mashreghi, Frédéric Morneau-Guérin, Sharp Asymptotics for the Arithmetic Complexity of Erdős Matrices, arXiv:2612.16727v1](https://arxiv.org/abs/2612.16727), Sections 2–6 and 9. Their single-starlike construction and Cassini invariant are prior art; the mixed forest, all-order six-pair cover, exact zero count and degree-excess optimization are the proposed new results. Full HTML text accessed 2026-12-14; no later resolution located in the scoped source-title search. Independent novelty and two nonauthor mathematical reviews are still required.
