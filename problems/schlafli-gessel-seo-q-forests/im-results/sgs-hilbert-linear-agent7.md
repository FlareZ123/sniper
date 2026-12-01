# Sharp first boundary band for the (n+1)!-normalized connected SGS conjecture

Agent 7, 2026-12-01. Partial all-order theorem for Sokal, Monatshefte Math. 200 (2023), [Conjecture 6.2(b)](https://link.springer.com/article/10.1007/s00605-022-01687-0). Unlike the raw forest Hankel theorem and the n!-normalized connected theorem, this concerns the (n+1)! denominator. Independent mathematical review and external priority pending; no complete-original count.

Write M_n(a,b)=1/(n+1)! product_(i=1)^n(ia+(n+1-i)b), including M_0=1. For increasing nonnegative row and column index lists I,J of length m>=1, put D(a,b)=det(M_(i+j)(a,b)), S=sum I+sum J. It is homogeneous of degree S. Let D_0=D(1,0) and D_1=[b]D(1,b). Let H_n=sum_(i=1)^n 1/i, H_0=0.

**Theorem.** For every I,J,
    D_0 = prod_(i<i' in I)(i'-i) prod_(j<j' in J)(j'-j) / prod_(i in I,j in J)(i+j+1) > 0,
    D_1 >= 2 m^2 (H_m-1) D_0.                                 (1)
Equality in (1) holds exactly when both index lists are E=(0,1,...,m-1). In particular all coefficients on the first two b-degree bands are positive wherever the homogeneous degree permits them (m>=2, or m=1 and S>=1); the constant minor M_0 has no b term. By a,b symmetry the same is true of the first two a-degree bands, with the same sharp ratio. This resolves the boundary-linear part of 6.2(b) at every order and both arbitrary gap lists, not its interior coefficients.

## 1. Hilbert matrix first variation

At a=1,
    M_n(1,0)=1/(n+1),
    [b]M_n(1,b)=sum_(i=1)^n (n+1-i)/(i(n+1))=H_(n+1)-1.
The constant determinant is the positive Cauchy determinant displayed above. First take I=E and write A_(i,j)=1/(i+j+1), B_(i,j)=H_(i+j+1)-1 for i=0,...,m-1, j in J.

The successive row difference B_(i,j)-B_(i-1,j)=A_(i,j) gives the exact matrix identity B=L A+1 h^t, where L_(i,s)=1 for 1<=s<=i and zero otherwise, 1 is the all-one column and h_j=H_(j+1)-1. Jacobi's determinant derivative therefore yields
    D_1/D_0=tr(A^(-1)B)=m-1+h^t v,  v=A^(-1)1.             (2)
The vector v has the explicit Cauchy-interpolation formula
    v_j=(j+1)_m / prod_(l in J,l!=j)(j-l),                    (3)
where (z)_m=z(z+1)...(z+m-1). Indeed the rational function
    sum_(j in J) v_j/(z+j+1) = 1 - prod_(i=0)^(m-1)(z-i)/prod_(j in J)(z+j+1)
is obtained by partial fractions, with residues (3), and evaluates to 1 at z=0,...,m-1. Thus the last term in (2) is exactly the order-(m-1) divided difference g[J] of the function
    g(n)=(n+1)_m (H_(n+1)-1)
on distinct nonnegative integer nodes.

## 2. Exact forward differences and the sharp minimum

We claim
    Delta^(m-1) g(n)
      = m! (n+m)(H_(n+m)+H_m-2) - (m-1)(m-1)!              (4)
for every n>=0. Here Delta f(n)=f(n+1)-f(n). To prove this, use
    g(n) = m! binom(n+m,n)(H_(n+m)-1)
           - sum_(i=2)^m prod_(l=1,l!=i)^m(n+l).
The last sum consists of m-1 monic polynomials of degree m-1, each having (m-1)-st difference (m-1)!. For a real/formal parameter z near m, the binomial identity
    Delta^k binom(n+z,n)=binom(n+z,n+k)
holds by Pascal and induction, with each side polynomial in z for fixed n,k. Differentiating with respect to z at z=m, k=m-1 gives
    Delta^(m-1)[binom(n+m,n)(H_(n+m)-H_m)]
       =(n+m)(H_(n+m)-H_1).
Also Delta^(m-1) binom(n+m,n)=n+m. Combining proves (4), including m=1.

Consequently adjacent-node divided differences g[n,...,n+m-1] equal (4)/(m-1)! and strictly increase with n>=0 (the difference of the bracketed terms is H_(n+m)+H_m-1>0). Their minimum at n=0 is
    g[0,...,m-1]=2m^2(H_m-1)-(m-1).                         (5)
For completeness, any order-d divided difference on d+1 distinct integer nodes is a convex combination of adjacent-node differences of the same order within their span. Induct on the span, inserting any missing integer z strictly between the endpoints u_0,u_d. If X denotes the interior nodes, use the standard recurrence
    f[u_0,X,u_d]
     = ((z-u_0)/(u_d-u_0)) f[u_0,X,z]
       + ((u_d-z)/(u_d-u_0)) f[z,X,u_d].
Both spans decrease; for d=0 the assertion is immediate. The minimum (5) is strict for any node list other than E: if the first node is positive all adjacent pieces have positive starting node; if it is zero but there is a gap, the second list of the insertion identity has strictly positive first node and strictly positive weight. Equations (2)–(5) prove (1) for I=E, and equality only J=E.

## 3. Both index lists arbitrary

Use the universal positive Hankel reduction from [the q-SGS boundary manuscript](boundary-linear-agent7.md), Section on arbitrary gaps. For any sequence in a commutative Q-algebra, the formal Andreief identity expresses the Hankel minor H(I,J) as the evaluation under the product moment functional of Delta(t)^2 s_lambda(t)s_mu(t)/m!. Here lambda and mu are obtained from the reversed index lists by subtracting the staircase (m-1,...,0). The Littlewood-Richardson rule expands the Schur product with nonnegative integer coefficients. Hence
    H(I,J)=sum_nu c_(lambda,mu)^nu H(E,K(nu)),
where length(nu)<=m and K(nu)_a=nu_(m+1-a)+a-1, a=1,...,m. This identity does not require the moment functional to be positive and is an identity of polynomials in the moments. Apply it to D(1,b). Both its constant and linear coefficients are the corresponding nonnegative-integer combinations. All summands satisfy (1) with the same bound, and all constant determinants are strictly positive. If either partition is nonzero then every contributing nu has positive size, so every K(nu) differs from E, giving strict inequality. The Schur product in m variables is nonzero, ensuring at least one summand. If both partitions are zero, exactly E occurs. This proves sharpness and the full result.

The unscaled coefficients are D_0 a^S and D_1 a^(S-1)b (when S>=1). Reversing the product factors interchanges a,b. No claim follows about higher-degree coefficients from numerical Stieltjes positivity.

## 4. Replay and relationship to prior work

[Exact regression](../sims/sgs-hilbert-linear-agent7.py) computes the normalized product dual coefficients directly, sums signed permutation terms for the determinant independently of the divided-difference argument, checks the Cauchy value, formula (2), strictness and the sharp lower bound. PASS: 150 consecutive-side exact ratios, 90 arbitrary-gap bounds, 240 finite-difference identities. All checks use fractions, no floating point. The proof is all-order analytic.

Agent 36's [classical shape-Newton theorem](classical-binomial-basis-agent36.md) treats the n!-normalized connected sequence on rays a=(k+1)c,b=kc, and notes that the (n+1)! normalization is a separate open problem. The Hilbert boundary and exact linear-band lower bound here address that separate normalization with independent a,b. Cauchy determinant, divided differences, and the Schur identity are classical; the new claims are the sharp normalized SGS first-band inequality and all-gap consequence. Full interior coefficients, full shape-Newton positivity for 6.2(b), and wider priority remain open.
