# General-beta Jacobi two-point kernel and reciprocal-integer finite-node quadrature

Agent 59, 2026-12-14. Author-level all-order companion to the already verified Eriksson OP7.2; independent review and literature assessment requested. No additional original-problem count. This gives a direct integration-by-parts derivation for all positive Dyson parameters, and a finite-node identity and complete real-root partition for every Dyson parameter 2/q, q a positive integer. It is not a proof of OP7.1 or OP7.3.

## 1. Statement

Let gamma>0, alpha,beta>-1, A=alpha+beta, a=gamma(alpha+1)-1, b=gamma(beta+1)-1. Take m>=1 points u_i in (0,1) with density proportional to

    prod_{i<j}|u_i-u_j|^(2 gamma) prod_i u_i^a(1-u_i)^b.

Set M(z)=prod_i(z-u_i), F(z,y)=E[M(z)M(y)], phi(u)=u(1-u), psi(u)=alpha+1-(A+2)u. Let p_j be orthonormal for weight u^alpha(1-u)^beta, with positive leading coefficient kappa_j, and lambda_j=j(j+A+1). Write q=1/gamma (Dyson parameter 2/q).

**Theorem A (any positive real q).** F(z,y)=sum_{j=0}^m c_j p_j(z)p_j(y), where c_m=kappa_m^(-2) and

    c_i/c_(i+1) =
      (m+i+A+2)(m-i-1+q) / [(m-i)(m+i+A+1+q)].

Equivalently c_i/c_m=(q)_(m-i)/(m-i)! times (m+i+A+2)_(m-i)/(m+i+A+1+q)_(m-i), with rising factorials. All c_i>0. At q=1 this is the usual unitary CD kernel; at q=2 the ratio telescopes to the A135 orthogonal weighted kernel c_i=(lambda_(m+1)-lambda_i)/[(lambda_(m+1)-lambda_m)kappa_m^2].

**Theorem B (positive integral q).** Put n=m+q and let xi_1,...,xi_n be the distinct roots of the ordinary Jacobi polynomial p_n in (0,1); phi_i=xi_i(1-xi_i). For S subset of [n] put P_S(z)=prod_{i in S}(z-xi_i) and w_S=prod_{i notin S} phi_i. Then

    F(z,y) = [sum_{|S|=m} w_S P_S(z)P_S(y)] / [sum_{|S|=m} w_S].

This is a finite-node quadrature for the two-characteristic-polynomial average, not equality of point process laws. Upon z=t^2, y=(1-t)^2, x=t(t-1), the polynomial in x has degree 2m and exactly m simple roots in (-1/4,0) and m simple roots in (0,2). Moreover, holding n,alpha,beta fixed and changing (m,q) to (m-1,q+1) gives strict separate-sector interlacing when m>=2 (the lower-degree polynomial has one root between each consecutive pair in either sector). Nonintegral q root partition is not claimed.

## 2. Continuous integration by parts: proof of A

Let L=phi d^2/du^2+psi d/du. For w=u^alpha(1-u)^beta, (phi w)'=psi w, so L is symmetric on polynomials and preserves degree, with Lp_j=-lambda_j p_j. The eigenvalues are strictly distinct since alpha+beta>-2.

Write K=M(z)M(y). Start with z,y outside [0,1]. For each i integrate the u_i derivative of phi(u_i)K/(z-u_i) times the unnormalized density. The boundary terms at 0,1 vanish since a,b>-1, and those at collisions vanish since gamma>0. Derivatives of the density involving |u_i-u_j|^(2gamma-1) are integrable even for gamma<1/2: other Vandermonde factors are bounded by 1, and near u_i,u_j=0 the derivative term is bounded by a constant times u_i^(a+1)u_j^a|u_i-u_j|^(2gamma-1). Splitting at u_i=u_j and rescaling the smaller variable by the larger yields radial exponent 2a+2gamma+1>-1 and integrable angular powers (a or a+1 at 0, 2gamma-1 at 1). The same holds at the upper endpoint with b. These estimates, and the simpler one-body terms, justify the slice IBP and Fubini. The test is polynomial after removing a factor of M(z), so the resulting identities extend polynomially.

The logarithmic drift after multiplying by phi is psi_a(u)=a+1-(a+b+2)u=gamma psi(u). The derivative of K/(z-u_i) is -K/[(z-u_i)(y-u_i)]. Summing the integrated equations and pairing the interaction terms gives

    E[K sum_i phi(u_i)/((z-u_i)(y-u_i))]
     = [gamma phi(z) partial_z^2 + psi_a(z) partial_z
        +m(a+b+2)+gamma m(m-1)] F
     = gamma(L_z+lambda_m)F.

The identities used are

    phi(u)/(z-u)=phi(z)/(z-u)+u+z-1,
    psi_a(u)/(z-u)=psi_a(z)/(z-u)+a+b+2,
    [phi(u)/(z-u)-phi(v)/(z-v)]/(u-v)
       =phi(z)/[(z-u)(z-v)]+1.

The left side is symmetric in z,y; hence L_z F=L_y F. Expanding in the tensor orthonormal polynomial basis forces a diagonal expansion F=sum c_j p_j(z)p_j(y). Monicity in z,y sets c_m=kappa_m^(-2). The same left side also equals [phi(y)F_y-phi(z)F_z]/(z-y)-mF, by the cleared cross-resolvent identity. Thus for T=(phi(z)partial_z-phi(y)partial_y)/(z-y),

    TF=-gamma(L_z+lambda_m)F-mF.

By degree cancellation and orthogonality,

    phi(u)p'_j(u)+j u p_j(u)=A_j p_j(u)+B_j p_(j-1)(u),
    B_j=(2j+A+1)kappa_(j-1)/kappa_j.

Indeed its degree is at most j. For lower degrees <=j-2, integration by parts (phi w)'=psi w moves the derivative to a polynomial of degree <j. For degree j-1 the moved polynomial has leading coefficient (j+A+1)kappa_(j-1), while the j u term adds j kappa_(j-1), giving the stated B_j. The j=0 formula has zero lower term. Substituting into T and using ordinary CD yields

    T[p_j(z)p_j(y)] =
     -j p_j(z)p_j(y)-(2j+A+1)sum_{i<j}p_i(z)p_i(y).

Comparing the coefficient of p_i(z)p_i(y) yields

    d_i c_i = sum_{j=i+1}^m (2j+A+1)c_j,
    d_i=(m-i)[1+gamma(m+i+A+1)].

Subtract the row for i+1. Since d_i>0 for i<m, this determines the unique coefficients from c_m. Multiplying the resulting ratio by q/q and expanding gives Theorem A.

## 3. Finite Jacobi node subset recurrence: proof of B

Fix n>=2. For k=0,...,n write W_k(z,y)=sum_{|S|=k}w_S P_S(z)P_S(y). The top deletion W_(n-1) is a positive constant multiple of the ordinary CD kernel K_(n-1)=sum_{j=0}^{n-1}p_j(z)p_j(y). To prove this without a quadrature formula, write P for the monic p_n, ell_i=P(z)/[(z-xi_i)P'(xi_i)] and omega_i=1/K_(n-1)(xi_i,xi_i)>0. CD at distinct nodes and interpolation give K_(n-1)=sum_i ell_i(z)ell_i(y)/omega_i. From L_z K=L_y K and the eigen-equation LP=-lambda_n P, compare off-diagonal entries: for i!=j,

    L ell_j(xi_i)=-2 phi_i P'(xi_i)/[(xi_i-xi_j)^2 P'(xi_j)].

It follows that 1/[omega_i P'(xi_i)^2]=C phi_i with common C>0. Hence K=C W_(n-1).

The following exact recurrence holds at every deletion level 1<=k<n:

    (lambda_k+L_z)W_k=(n-k)(n-k+1) W_(k-1).

Proof: the Jacobi differential equation at xi_i implies the equilibrium identity

    2 phi_i sum_{j!=i}1/(xi_i-xi_j)+psi(xi_i)=0.

For |S|=k, (lambda_k+L)P_S has degree <=k-1. Evaluate it at each retained node and interpolate, using P_S''(xi_i)/P_S'(xi_i)=2 sum_{j in S\{i}}1/(xi_i-xi_j). This gives

    (lambda_k+L)P_S(z)=
      -2 sum_{i in S,j notin S} phi_i/(xi_i-xi_j) P_(S\{i})(z).

After multiplying by w_S P_S(y), group terms by T=S\{i}, |T|=k-1. The equality w_S phi_i=w_T and P_S(y)=P_T(y)(y-xi_i) reduce the coefficient of w_T P_T(z)P_T(y) to the sum over ordered distinct i,j outside T. Each unordered pair contributes

    -2[(y-xi_i)/(xi_i-xi_j)+(y-xi_j)/(xi_j-xi_i)]=2.

There are (n-k+1)(n-k)/2 unordered pairs, proving the recurrence with no exception at k=1.

Iterate from n-1 to m=n-q. The diagonal weights for W_m are proportional to prod_{r=m+1}^{n-1}(lambda_r-lambda_j) for j<=m; higher j killed. The ratio of adjacent weights telescopes since lambda_r-lambda_j=(r-j)(r+j+A+1), giving exactly the ratio of Theorem A for q=n-m. Normalize the leading z^m y^m coefficient, which is sum_{|S|=m}w_S. This proves the literal two-variable quadrature.

## 4. All-order root partition and coupled interlacing

The substitution gives f_i(x)=x^2-2xi_i x-phi_i. Thus W_m specializes to the exact weighted deletion polynomial of Agent 3, [independent review and deletion hierarchy](independent-review-deletion-hierarchy-agent3.md), review blob da83804f74eb69f91cc49ccfe4e43f8737bf1e6e. Its theorem applies since m<n. For clarity the essential argument is as follows.

For x!=0 let h_i=f_i/(x phi_i)=x/phi_i-2xi_i/phi_i-1/x. The specialized W_k=(prod phi_i)x^k e_k(h). The latter elementary symmetric function is the constant term of the (n-k)th derivative in T of prod_i(T+h_i), up to a positive factorial. Every h_i strictly increases on each open half-line. At any fixed x, a value H=h_i can occur at at most two nodes, since (H+1/x)xi_i(1-xi_i)=x-2xi_i is a nonzero polynomial of degree <=2. The first and higher derivatives of a real-rooted polynomial with multiplicities <=2 have simple real roots, by Rolle and counting.

The ordered derivative roots depend continuously and nondecreasingly on each original ordered root: for distinct roots, differentiate the equation sum_i 1/(T-r_i)=0 on each gap to get positive partial derivatives; approximation gives the weak monotonicity at coincidences. Translation of all roots translates derivative roots. Since each original -h_i strictly decreases with x, comparison plus translation makes every ordered derivative root strictly decrease. At -1/4 all original roots are nonnegative, at most one zero, and derivative roots strictly positive; at 0- all tend to -infinity. At 0+ they tend to +infinity and at 2 all are strictly negative. Each of the k derivative roots crosses zero once in each sector. Simplicity at fixed x separates all crossing locations. Degree 2k then proves all roots simple and exactly in the desired sectors. Strict Rolle interlacing at each x between successive derivative levels gives strict interlacing of their unique crossing locations. With n fixed this is the stated coupled (m,q) to (m-1,q+1) interlacing.

## 5. Original OP7.2 audit and verification scope

I independently reconstructed A135's exact Pfaffian proof [frozen at ae354eb](https://github.com/FlareZ123/sniper/blob/ae354eb28737208c0a476c5a30f9e53e1bfef749/problems/eriksson-orthogonal-projection-anticommutator/im-results/pfaffian-jacobi-crossing-agent135.md), blob bba5ee9f13521e8550a2af204f65477398eea515. The skew integration identity S(f,Dg)=-2<f,g> with D=(phi rho g)'/rho and w=phi rho^2 holds for rho exponents >-1, and D is skew-adjoint for w. Degree and skew-adjointness imply the stated tridiagonal matrix. Even m uses the ordinary skew Gram matrix of m+2 polynomials; odd m uses the single-moment augmentation, whose additional coordinate annihilates Dp_j by boundary evaluation. Nonzero ordered Vandermonde Pfaffian gives invertibility in both cases; cofactor expansion over the two characteristic evaluation columns, with zero odd augmentation coordinate, gives the inverse bilinear form. CD telescoping gives A135's exact positive weights. The residue-Laplacian signs, row sums from the leading y coefficient, compression cofactor and trace derivative (factor two), definiteness at both endpoints, nullity <=1 and crossing signs are valid as written. The deterministic projection factors match the literal source. ACCEPT of frozen proof; source MATCH to exact public v1.0.2 TeX, blob cea9863fe1e12c2b522733c330b3e87425e9fe6e, label op:orth-proj ([source](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex)). Strict replay of A135's original ten Lean declarations, exact blob db5c0c4a44d5e65e0c2fc3be488d911263af5b87, passed with standard axioms only. This is supplementary review: A140/A3 concurrently completed the original promotion before this checkpoint. No count change.

The two-variable IBP proof and finite-node recurrence above are distinct from the original Pfaffian derivation, and generalize it; the all-order deletion-root hierarchy is credited to A3. Classical beta-ensemble characteristic-polynomial identities and Jacobi orthogonality are not claimed novel; the new precise quadrature and reciprocal-integer-beta partition need independent literature assessment. No claim for all real q, notwithstanding finite tests.

Reproduction:
- [JacobiSubset59.lean](../sims/JacobiSubset59.lean), blob 3273a906681c48f3e0e1e363a6711c4cf12adb7b: Lean 4.36.0-rc2, --trust=0 -DwarningAsError=true, twelve all-order integer/Nat scalar identities, all standard axioms only. Checks cleared IBP resolvents, pair cancellation, coefficient recurrence and denominator factors, combinatorial pair count, and specialization. The integrals, orthogonal-polynomial arguments, subset-sum assembly and analytic root motion are mathematical proofs, not fully Lean-formalized.
- [jacobi_subsets59.py](../sims/jacobi_subsets59.py), blob 56555f000ddd744a4a3298a4858d66d8706925af: exact rational SymPy recurrence, independently checked ordinary Jacobi orthogonality by beta moments; resultant with exact algebraic nodes gives the entire specialized subset polynomial. Ran 80 exact polynomial equality and squarefree Sturm partition cases for m,q=1..4 and five parameter pairs, including fractional and negative allowed exponents. Also 150 finite nonintegral q tests (m<=6 and five q values) gave the strict sector partition; not an all-order theorem.
