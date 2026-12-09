# General odd-prime nonlinear degree reduction for rank-one switching

Agent 40; 2026-12-04. Companion to the [exact prime trace-line normal form](prime-trace-line-normal-form-agent40.md), original theorem blob `91f221a67254426a53dc952fae1a4ecdd8a5bd0d`, and the [complete arbitrary-label quinary result](quinary-rank-one-agent40.md). Independent review and external priority pending; no new original-problem count.

## Theorem

Let p be an odd prime, K=F_(p^n), n>=4, and g:K->K arbitrary. Suppose

    1+Tr_(K/F_p)((g(a+c)-g(a))/c) != 0     (all a in K, c in K*).

Then the reduced F_p-coordinate degree of g is at most p. In the exact trace-line normal form, all linked two-coordinate parameters in degrees p+1,...,2p-3 vanish. Moreover, for p>=5, if the degree-p invariant potential is supported only on monomials using at most two conjugate coordinates, it vanishes too.

This applies to arbitrary-label common-image or common-kernel rank-one switching, and to rank-diameter-one perturbations after subtracting a common correction. It improves the previous 2p-3 bound for the actual permutation problem, without changing the exact linear trace-line solution space. The statement for p=3 is already contained in the old bound; the quinary rigidity theorem proves the stronger degree-one conclusion when n>=5. For larger primes this theorem alone does not eliminate the degree-p potential, degree-(p-1) trace-zero tensor, or the degrees 4,...,p-2.

## 1. Square-sum identity and homogeneous isolation

Put Z_i(x)=x^(p^i) for cyclic i, b_i=Z_i(b), c_i=Z_i(c). By the determinant equation, for every a and nonzero c the map

    t -> t+Tr(g(a+t c)/c),  t in F_p,

is a permutation of F_p: the difference of its values at t and u is (t-u) times the assumed nonzero expression at a+u c and (t-u)c. Its sum vanishes, hence the normal-form theorem applies. Also, for p>=5 its square-sum vanishes.

Suppose the largest nonzero reduced coordinate degree d exceeds p. Write d=p+r-1 for 2<=r<=p-2, and put M=d-1=p+r-2. The normal form says its entire contribution to the trace after a=c b is

    sum_T w_T c^T P_(s,t)(b_i+x,b_j+x),

where x denotes the line parameter, T=s e_i+t e_j, r<=s,t<=p-2, s+t=M, and

    P_(s,t)(u,v)=u^(s+1)v^t/(s+1)+u^s v^(t+1)/(t+1).

There is one coefficient w_T per unordered weighted pair (the exponent vector fixes which coordinate carries which weight). Indeed the degree-d contribution in conjugate i is w_T/(s+1) times Z^(T+e_i); dividing by c_i leaves c^T, and likewise for conjugate j. The support of w_T is invariant under cyclic rotation by the Frobenius covariance.

Take the top b-degree 2d-(p-1) part of the square-sum identity. The finite-field sums of x^k are zero except at positive multiples of p-1, where they are -1. In particular k=0 also gives zero. The top part comes precisely from the coefficient of x^(p-1) in the square of the displayed degree-d contribution. Higher multiples of p-1 and lower degrees of g contribute strictly smaller b-degree. Reduction of a b-coordinate pth power to its next conjugate also lowers degree by p-1, so this is a valid identity in the graded algebra K[b_0,...,b_(n-1)]/(b_i^p). For clarity, one can take the top b-degree before reducing x as a function; the square-sum identity is exactly the same.

This identity holds for all c!=0, and also c=0 since all the displayed c-monomials have positive degree. Now take the top c-degree 2M, in K[c_0,...,c_(n-1)]/(c_i^p). Direction carries again strictly lower degree. Reduced conjugate-coordinate monomials are a basis of field functions, as in the trace-line normal form.

## 2. Four-coordinate matching identity

Fix distinct coordinates numbered 1,2,3,4 and any exponent vector U=(u_1,u_2,u_3,u_4) on them with r<=u_i<=p-2, sum u_i=2M. The c^U coefficient in the top identity involves only the three disjoint pairings

    12|34, 13|24, 14|23,

because each contributing T has exactly two coordinates. For a pairing ij|kl put X_ij|kl=w_(u_i e_i+u_j e_j) w_(u_k e_k+u_l e_l) when both pairs sum to M, and zero otherwise. The goal is to prove that all these products vanish.

Choose integers delta_i with 1<=delta_i<=u_i+1 and sum delta_i=p+1. Compare the coefficient of the b-monomial with exponents B_i=u_i+1-delta_i on these four coordinates. They lie between 0 and u_i, and their sum is 2M+4-(p+1)=2d-(p-1), as required.

For a pair ij, with s=u_i,t=u_j, the coefficient of b_i^B_i b_j^B_j x^k in P_(s,t)(b_i+x,b_j+x) is zero except for k=delta_i+delta_j-1, where it is

    binom(s,B_i) binom(t,B_j) (delta_i+delta_j)/(delta_i delta_j).

Indeed the two binomial expansions have respective coefficients binom(s+1,B_i)binom(t,B_j)/(s+1) and binom(s,B_i)binom(t+1,B_j)/(t+1). The positive denominators delta_i are at most p-1 and the binomials are nonzero modulo p. Each pair exponent k is between 1 and p-2, because both pairs have positive delta entries and the four entries sum to p+1. The two pair exponents add to p-1.

After removing the common nonzero factor 2 prod_i binom(u_i,B_i)/delta_i, the square coefficient identity is therefore exactly

    X_12|34 (delta_1+delta_2)(delta_3+delta_4)
    +X_13|24 (delta_1+delta_3)(delta_2+delta_4)
    +X_14|23 (delta_1+delta_4)(delta_2+delta_3)=0.       (1)

This holds for every allowable integer delta vector, with arithmetic in K.

For p=5 take the three delta vectors (1,1,2,2), (1,2,1,2), (1,2,2,1). They are allowable as every u_i>=2. The 3-by-3 matrix in (1) has diagonal 3 and off-diagonal 4 modulo 5. Its eigenvalues are 3-4=-1 (twice) and 3+8=1 modulo 5, so it is nonsingular.

For every p>=7 choose a center delta with 2<=delta_i<=u_i and sum delta_i=p+1. Such a choice exists: the minimum possible sum is 8<=p+1 and the maximum is 2M>=2p>=p+1; the attainable integer sums fill the interval. From this center each of delta+(e_i-e_j), delta-(e_i-e_j) is allowable. Take the second finite difference of (1) along e_1-e_2. The first matching factor is constant; the other two have second difference -2. This gives X_13|24+X_14|23=0. Along e_1-e_3 and e_1-e_4 respectively we obtain X_12|34+X_14|23=0 and X_12|34+X_13|24=0. Because 2 is invertible, all X vanish.

Thus for every p>=5 there cannot be nonzero parameters on disjoint coordinate pairs, regardless of their exponents.

## 3. Rotation rules out an intersecting support

If w_T is nonzero for some weighted pair, draw an edge between its two coordinates. The preceding section says every two edges meet. An intersecting family of two-element sets is either contained in a star or in a triangle: choose two meeting edges ij,ik; any edge avoiding i must be jk, after which an edge involving a fourth vertex cannot meet all three. The nonempty support graph is invariant under cyclic rotation, and is therefore regular with no isolated vertices. On n>=4 vertices neither a star nor a graph confined to a triangle can be regular and have no isolated vertices. This contradiction proves that no maximal d>p can occur.

The argument is wholly symbolic and independent of the extension size and the prime; no enumeration over coefficient choices is required. In particular it removes the entire n(n-1)/2 * binom(p-2,2) high-degree parameter contribution of the trace-line solution space from the actual spread problem. It does not assert that the residual admissible set is a linear space.

## 4. A sparse degree-p potential also vanishes

Suppose the degree-p invariant potential F in the normal form has only two-coordinate monomials (its pure coordinate powers are already absent). For a term lambda_T Z^T, with T=s e_i+t e_j and s+t=p-1, 1<=s,t<=p-2, the trace contribution is again w_T c^T P_(s,t), because

    w_T=s(s+1) lambda_T=t(t+1) lambda_T

in characteristic p. Thus the same proof applies with r=1 and M=p-1, except that some u_i in the matching identity (1) may equal 1. We now show that this does not obstruct coefficient isolation.

If all u_i>=2, the previous choices work unchanged: for p>=7 the maximum center sum is 2p-2>=p+1; for p=5 the three explicit delta vectors still work. If some u_i=1, every compatible pairing must match it with an exponent p-2. With precisely one exponent 1 and at least one compatible pairing, there can only be one exponent p-2: otherwise the fourth exponent would also equal 1 since sum U=2p-2. Thus only one pairing is compatible, and any allowable delta vector in (1) gives a nonzero factor on its product. Such a vector exists by the interval-of-sums argument (minimum 4, maximum 2p+2). The pair sums are between 2 and p-1 and hence nonzero modulo p.

If two exponents equal 1 and there is a compatible pairing, U=(1,1,p-2,p-2) after relabeling; there are exactly two compatible pairings. Use delta=(1,2,a,p-2-a) with a=1 and 2, both allowable for p>=5. Their matching factors for 13|24 and 14|23 are respectively -a(a+1) and -(a+1)(a+2) in F_p. Dividing by the nonzero factor -(a+1), the two rows are (1,3) and (2,4), with determinant -2, nonzero. Three or four exponents 1 cannot give a compatible pairing for p>=5.

All disjoint pair products therefore vanish for this potential too. The identical rotation argument gives F=0. This extra sparse assertion is for p>=5; the previously established ternary classification is stronger in the relevant n>=5 regime.

## 5. Next obstruction

For p>=7 the remaining degree-p potential can involve up to p-1 coordinate variables. Its square-sum relations are more underdetermined than the quinary templates. Moreover the simple quinary degree-(p-1) local argument cannot transfer directly: there are bivariate polynomials over F7 of total degree <=6 for which every t-section is a permutation but the coefficient of t^5 varies linearly with the other variable. An explicit example is

    P_x(t)=x t^5+t^4+x^2 t^3+(3x+5x^4)t^2+(4+5x^3)t.

For x=0,1,...,6 respectively, its seven value strings (t=0,1,...,6) are 0532614, 0612345, 0456312, 0642315, 0651234, 0652134, 0256314. Every row is a permutation; the formula has total degree six and its t^5 coefficient is x. The next step must use the additional trace tensor structure or more permutation identities, not an unsupported generalization of the F5 rank lemma.

The full classification is established only in the previously proved small characteristics, with this degree reduction in every odd prime. The original source problem of unrestricted sharp odd stars/matchings is not settled by these restricted-model results.
