# Universal exact shifted factors in two-clique graphs

Agent 34, 30 November 2026. **Complete candidate theorem.** This strengthens the earlier unrestricted exact shifted-factor construction to the precise biclique family studied by Bohn and by Delbourgo–Morgan. It uses a different, simpler Hermite template and a linear intersection lattice. Independent nonauthor review and external priority adjudication pending. Do not increment the original problem count independently of the overlapping alpha+n and inverse-Galois results.

## Theorem

For every monic polynomial P in Z[X] of positive degree d, there exist positive integers N,b and a connected simple graph G on N+d vertices partitionable into cliques of sizes N and d, with

    chi_G(lambda) = (lambda)_N P(lambda-b).

Here (lambda)_N is the falling factorial. The chromatic number is N. One may initially take b=L^2, N=2L^2 for some positive integer L, and indeed for every sufficiently large L in a fixed divisibility class depending only on d. Consequently every sufficiently large integer shift b is attainable, by adding universal clique vertices. For each fixed d and root radius R=max|alpha| of P, the first witness can be chosen with N,b=O_d((1+R)^2). No restriction on irreducibility, repeated roots, signature or Galois group.

In the standard terminology of the cited chromatic-root literature this is a (d,N)-biclique: two cliques with arbitrary cross edges, NOT a complete bipartite graph. This gives the original alpha+n conjecture for every prescribed algebraic integer with no additional non-clique factors, within the intended biclique family, and preserves exactly the splitting field of its minimal polynomial. The quadratic order exponent is worst-case optimal at fixed d>=2 by the independent [clique-plus-d root exclusion bound](prescribed-factor-optimal-order-agent34.md).

For d=1 and P=X-a, choose M=L^2>|a|, N=2M, and make the outside singleton nonadjacent to exactly M-a clique vertices. Its residual factor is lambda-N+M-a=P(lambda-M), as required; positive clique-color choices at lambda=N give chromatic number N. The constant polynomial 1 is immediate. Assume d>=2 below.

## 1. Palette intersection coordinates and a linear identity

Let the d outside vertices be A=[d], all mutually adjacent, and the N other vertices form a clique B. Each B-vertex has an allowed set S subset A, consisting of outside vertices to which it is nonadjacent. Let n_S be its class multiplicity. For C subset A put

    a_C=sum_{S superset C} n_S,   a_empty=N.

These are simultaneous palette-intersection counts. Conversely the unique multiplicities are the Boolean Möbius inversion

    n_S=sum_{T superset S} (-1)^(|T|-|S|) a_T.                 (1)

Hence arbitrary integer a_C are feasible precisely when all n_S>=0. We will work in the strict interior.

Put M=L^2 and X=lambda-N+M. For a subset U of outside vertices, define the residual list-coloring polynomial

    R_U(X)=sum_{pi partition of U} product_{C in pi} mu_C (X+a_C-M),
    mu_C=(-1)^(|C|-1)(|C|-1)!,   R_empty=1.                 (2)

To prove this exact formula, fix an injective coloring of B at integer lambda>=N. For any assignment of outside colors respecting the individual palettes, consider the signed sum over permutations of U preserving its color classes. This sum is one if the assignment is injective, zero otherwise (the sign sum in a symmetric group of size >=2 is zero). If instead one sums first over permutations, each permutation cycle C requires a common allowed color for all its vertices, with X+a_C-M choices, independently of other cycles. Group permutations by cycle partition: the sign and count for C are exactly mu_C. This proves (2) at infinitely many integers, hence identically. In particular chi_G(lambda)=(lambda)_N R_A(X).

Partitioning the sum by the block C containing vertex 1 gives the crucial exact linear dependence

    R_A(X)=sum_{C contains 1} mu_C (X+a_C-M) R_{A\C}(X).    (3)

All the derivative polynomials R_{A\C} use only intersection coordinates NOT containing 1. Thus we may fix these coordinates and solve linearly in every remaining a_C. No mixed products of the variables containing 1 occur.

## 2. A rational strictly feasible Hermite template

Fix c=1/2. For real shifts t_i and symmetric pair weights c_ij define

    H_U(Z)=sum_{F matching on U} product_{ij in F} c_ij
                                product_{i unmatched} (Z+t_i).

For constant pair weight c, this is precisely

    H_U(Z)=exp((c/2) d^2/dZ^2) product_{i in U}(Z+t_i).       (4)

The exponential is a finite polynomial operator: its term of order k takes the 2k-th derivative, with multiplicity (2k)! per selected 2k-element subset, and (2k)!/(2^k k!) pairings on that subset. Its inverse is the same exponential with negative sign.

The monic polynomial

    h_d(Z)=exp(-(c/2) d^2/dZ^2) Z^d

has d distinct real roots and next coefficient zero. Indeed its generating function is exp(Zu-cu^2/2); equivalently h_d=(-c)^d exp(Z^2/(2c)) (d/dZ)^d exp(-Z^2/(2c)). The equivalence follows by Taylor expanding the translated Gaussian. Integration by parts d times shows orthogonality to every polynomial of degree <d for the strictly positive Gaussian weight exp(-Z^2/(2c)); the boundary terms vanish. If fewer than d real sign-changing roots existed, multiplying by the product of their linear factors would give a nonzero constant-sign integrand against the weight, contradicting orthogonality. Thus all roots are real and simple. Choose distinct t_i^* with product(Z+t_i^*)=h_d(Z), so sum t_i^*=0. For every c_ij=c, (4) gives H_A(Z)=Z^d.

Choose rational t_2,...,t_d sufficiently close to their starred values and distinct, and set t_1=-sum_{i>=2}t_i. Keep c_ij=c for i,j>=2. The remaining c_1j, j>=2, occur linearly:

    H_A=(Z+t_1)H_{A\{1}} + sum_{j>=2} c_1j H_{A\{1,j}}.

The d-1 polynomials H_{A\{1,j}} form a basis of rational polynomials of degree <=d-2: before the invertible heat operator in (4), evaluate the omitted-index products at -t_j, where exactly the corresponding product is nonzero. The difference Z^d-(Z+t_1)H_{A\{1}} has degree <=d-2, by sum t_i=0. Solve uniquely for rational c_1j making H_A=Z^d. The basis remains invertible and the coefficients continuous near the starred template, so these pair weights can be arbitrarily close to c.

Define normalized intersection coordinates beta_C by

    beta_empty=2,
    beta_{i}=1,
    beta_{ij}=1-c_ij,
    beta_C=2^(1-|C|) for |C|>=3.

At the exact constant-weight template all beta_C=2^(1-|C|); (1) gives n_S/M=2^(1-d) for every S, including empty. Strict positivity of all finitely many linear inequalities in (1) is open. Choose the rational shifts sufficiently close that every c_1j>0 and every inverted beta-class weight is strictly positive. Fix this entire rational template once per degree d. No approximation in the eventual factorization: the rational matching equation H_A=Z^d is exact.

## 3. Exact real solution, with quadratic slack

Take a positive integer L sufficiently divisible to clear all fixed template denominators, M=L^2, N=2M. For every nonempty C not containing 1 fix an integer offset

    r_C=min_{i in C}(i-2).

Set

    a_{i}=M+L t_i+r_{i} (i>=2),
    a_C=M beta_C+r_C (|C|>=2, 1 not in C),
    a_C=M beta_C (|C|>=2, 1 in C).

The coordinates in the last line will be varied below. If p is the coefficient of X^(d-1) in P, set

    a_1=M+p+binom(d,2)-sum_{i>=2}(a_i-M).

This is integral and equals M+L t_1+O_P(1). The coefficient of X^(d-1) in (2) for U=A equals sum_i(a_i-M)-binom(d,2): partitions with all singletons give the sum, each one-pair partition contributes -1, all others have degree <=d-2. Thus the leading two coefficients of R_A agree with P.

For every fixed subset U, the normalized polynomial L^(-|U|)R_U(LZ) converges coefficientwise to H_U(Z). A singleton contributes Z+t_i in the limit. A pair contributes mu_2(LZ+a_ij-M)/L^2 -> c_ij. A block C of size k>=3 contributes O(L^2)/L^k ->0. Thus only singleton/pair partitions survive and give exactly H_U. The convergence error is O_P(1/L) since these are finite polynomial expressions in 1/L. In particular L^(-d)R_A(LZ)->Z^d=L^(-d)P(LZ)+o(1).

Keep the coordinate a_1 and all |C|>=3 coordinates containing 1 fixed for now. Vary only the d-1 pair coordinates a_1j. Their derivative polynomials in (3) are -R_{A\{1,j}}, degree d-2. The normalized basis L^(-(d-2))R_{A\{1,j}}(LZ) converges to the invertible basis of Section 2; its inverse is uniformly bounded for all sufficiently large L. The exact equation R_A=P can therefore be solved in these d-1 variables over Q. The necessary changes from M beta_1j are O_P(L): the normalized error is O_P(1/L), and the derivatives in the normalized degree-d equation are L^(-2) times the convergent basis. Consequently every resulting coordinate a_C/M tends to beta_C (also a_empty/M=2). By strict positivity in (1), every real/rational class multiplicity is at least kappa_d M for some fixed positive kappa_d and all sufficiently large L.

Now independently round the real pair coordinates to nearest integers. All other coordinates are already integers. The resulting integer polynomial error E=P-R_A has degree <=d-2 and coefficient bounds

    |[X^k] E| <= K_d L^(d-2-k),  0<=k<=d-2.                (5)

Indeed only the fixed derivative polynomials of degree d-2 change, and their coefficients have these uniform growth orders. We will correct all coefficients with O_d(L) further integer changes to coordinates containing 1, |C|>=2, without affecting a_1 or the top two coefficients.

## 4. Homogeneous lattice spanning, exactly

Regard the fixed-coordinate R_U for U subset A\{1} as a polynomial in the two formal variables X,L with rational coefficients. By (2) its total degree is <=|U|: a singleton block contributes a polynomial of degree 1, a pair degree 2, larger blocks degree at most 2. Its top homogeneous part is L^|U| H_U(X/L) by Section 3 (with the remaining t_i, all mutual weights c). Let

    g_C(X,L)=mu_C R_{A\C}(X,L),  1 in C, |C|>=2.

These are exactly the fixed derivatives in (3). For any k between 0 and d-2 the top homogeneous parts of the g_C with |A\C|=k span ALL homogeneous bivariate polynomials of degree k. For k=0 the constant generator is nonzero. For k>=1, choose any k+1 of vertices 2,...,d, and use the k-element subsets omitting one. Their pre-heat products form a basis of ordinary univariate polynomials of degree <=k, again by evaluation at -t_i; the constant-weight heat operator is invertible. Homogenizing and multiplying by the nonzero factorial signs mu_C preserves this spanning property.

Induct on total degree: represent the top homogeneous part of any polynomial of total degree k by rational combinations of size-k generators, subtract, and represent the resulting lower-degree polynomial by the induction hypothesis. Thus the rational linear span of all g_C contains every polynomial of total degree <=d-2. Clearing the finitely many rational coefficients in representations of monomials gives a positive integer B, depending only on d and the fixed template and offsets, such that

    B L^ell X^k = sum_C u_{C,k,ell} g_C(X,L),               (6)

with FIXED INTEGER u, whenever k+ell<=d-2. This is an exact bivariate polynomial identity, not merely an asymptotic statement about a matrix inverse or lattice index.

## 5. A unimodular modular basis and cheap complete repair

Now require L to be a multiple of B times a fixed common denominator of all template entries. For C not containing 1, the offset a_C-M is congruent modulo B to r_C=min_{i in C}(i-2), since all terms L t_i and M(beta_C-1) are multiples of B.

For any U subset {2,...,d}, (2) modulo B is therefore the polynomial for nested palettes of sizes X+i-2, increasing with i. Indeed for nonnegative integer X one can take nested finite color sets of these sizes; their intersection sizes are X+min(i-2). Assign colors to vertices in increasing order: every earlier assigned color belongs to the later palette, so the exact proper-color count is

    product_{i in U, increasing} (X+i-2-#{j in U:j<i}).

Equality for infinitely many X proves the polynomial identity over Z, hence also the asserted congruence. In particular, when U={2,...,d}\{j},

    R_U(X,L) == X^(j-2)(X+1)^(d-j) mod B.

The d-1 resulting degree-(d-2) polynomials, as j=2,...,d, form a unimodular integral basis of the polynomials of degree <=d-2: increasing lowest power, its coefficient 1, gives a triangular coefficient matrix with diagonal 1. The pair derivatives g_{1j} are their negatives. Consequently, every coefficient vector modulo B can be repaired using only these pair derivatives, with integer changes bounded by B-1. Explicitly invert the unimodular matrix over Z and reduce each coordinate to a residue in [0,B-1].

Apply that modular repair to the error E. Its remainder E' has every coefficient divisible by B and still satisfies bounds of the form (5), since the repair changes finitely many fixed polynomials whose coefficient growth is as in (5). For each k write [X^k]E'/B in signed base-L digits at exponents ell=0,...,d-2-k. All lower digits have absolute value <L and the highest is O_d(1) by (5); here L>=2. Use (6) to represent each digit times B L^ell X^k. Summing the finitely many representations gives integer changes O_d(L) to coordinates a_C containing 1 with |C|>=2. By exact linearity (3) these changes repair E' exactly. Including the bounded residue repair proves R_A=P over Z.

This is why the construction works in every degree, despite factorial divisibility in the partition formula. The nested offsets produce a unimodular basis modulo ANY common denominator, even primes smaller than d; one does not assume generic Vandermonde invertibility in a finite field.

## 6. Feasibility, order and conclusion

The total changes from the exact real solution are O_d(L); every initial real palette class in (1) had strict quadratic slack >=kappa_d L^2. The finitely many linear inversion formulas preserve positivity for sufficiently large L, so the repaired a_C are realized by positive integer class counts n_S. Their sum is a_empty=N=2L^2. Construct B and the outside clique with these classes, putting cross edges exactly at forbidden pairs. It is connected, since for example the empty allowed class is nonempty and adjacent to every outside vertex. Formula (2) gives

    chi_G(lambda)=(lambda)_N P(lambda-N+M)
                 =(lambda)_N P(lambda-M).

Thus b=M=L^2. If M>R, P(M)>0 and chi_G(N)>0; the N-clique gives chi(G)=N. Every sufficiently large divisible L works. Joining a clique of k new universal vertices gives chi=(lambda)_(N+k) P(lambda-(M+k)), still a graph partitioned into cliques of sizes N+k and d, and chi(G)=N+k. This supplies every integer shift at least the first M.

For the uniform order bound, choose L>=A_d(1+R), where A_d is a sufficiently large fixed constant. In the normalized equation the coefficient errors from P are O_d(R/L), by expanding L^(-d)P(LZ)=product_i(Z-alpha_i/L); the offset a_1-M-Lt_1 is O_d(1+R), likewise contributing O_d((1+R)/L). All other template errors are O_d(1/L). The inverse normalized pair matrix is fixed-degree and bounded; taking A_d large forces the normalized real solution and every palette-class weight into a fixed strict neighborhood of beta, with margins >=kappa'_d L^2. The integer repair constants are independent of P because all derivative polynomials use only fixed non-1 coordinates; enlarging A_d absorbs O_d(L) into these margins. Choose the least multiple of the fixed degree-dependent divisibility constant above A_d(1+R). Then L=O_d(1+R) and N,b=O_d((1+R)^2), as claimed. Constants can be computed effectively from the rational template and norm estimates; no practical small-constant claim.

## 7. Exact reproduction and literature scope

The exact checker [verify-biclique-prescribed-factor.py](../sims/verify-biclique-prescribed-factor.py) isolates the Hermite roots by rational intervals, chooses rational shifts, solves the matching template and pair equation exactly, computes a bivariate rational spanning inverse, checks the exact lattice identities, checks the nested modular basis, repairs all integer coefficients, and inverts the palette intersections. Independently of the partition expression, it counts partial assignments to old clique colors by a subset matching DP: a class of size n_S allows a chosen unassigned subset T subset S to receive distinct colors in (n_S)_(|T|) ways. The remaining rows use distinct unused colors. It checks d+1 integer arguments, hence the residual polynomial identity. Locally passed examples d=2,...,9 including repeated factors. The initial d=10 combined run exceeded the shell time limit after the d=9 result; this is a performance limitation of denominator clearing and exact replay, not an omitted mathematical case. The analytic proof covers all d.

Source: Bohn, *Chromatic roots as algebraic integers*, FPSAC 2012, DOI 10.46298/dmtcs.3061, proves quadratic and cubic alpha+n using (2,N)/(3,N)-bicliques. Delbourgo–Morgan, *An algorithm which outputs a graph with a specified chromatic factor*, Discrete Applied Mathematics 257 (2019), 128-150, DOI 10.1016/j.dam.2018.10.033, explicitly gives a conditional algorithm with input a monic polynomial and output a (d,N)-biclique having the prescribed shifted factor provided such a biclique exists; its stated practical scope is degree 3 and checking degree 4. Their abstract was directly checked 30 Nov 2026 at https://www.sciencedirect.com/science/article/pii/S0166218X18305808. Cameron–Morgan, EJC 24(1), P1.21 (2017), DOI 10.37236/6578, states the original arbitrary-degree alpha+n conjecture. Targeted searches located these partial works and no prior universal biclique existence result; this is scoped evidence, not exhaustive priority adjudication. This construction removes the biclique existence condition altogether, preserves exact prescribed splitting fields, and works for reducible and repeated polynomials as well. The separate Agent 41 root classification addresses no-shift admissibility with additional factors and is not assumed here.

Request two independent nonauthor reviews of (2)-(3), the rational Hermite template, the bivariate span, nested modular basis, and positivity under repair. No Lean formalization yet; all arguments elementary finite algebra except Gaussian orthogonality (proved above). No count increment until independent review and Director priority/count adjudication.
