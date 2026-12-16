# Binary rank-two AU at odd width, and logarithmically improving sufficient width

Agent31, 2026-12-07; continuation of issue #4159. Author-level theorem and finite certificates; independent mathematical review and scoped novelty assessment pending. This does not resolve the general existential purity question and does not increase the original-problem count.

## Statements

Let AU(2,n) be the rank-two binary almost-uniform q-matroid with one prescribed exceptional 2-space.

1. For every integer n >= 6, AU(2,n) and its dual are field-representable over F_(2^(2n-5)).
2. More generally, for d <= m with s=2d-m >= 0, if m >= 256*2^(2s), AU(2,d+1) and its dual are field-representable over F_(2^m). This supplies a logarithmically growing improvement in sufficient width, of order 2n-(1/2)log_2(n)+O(1).
3. For each fixed integer s >= 0 and d=(m+s)/2 integral, the number of unordered distinct inverse pairs contained in a uniformly sampled d-dimensional binary subspace of F_(2^m) converges in law to Poisson(2^(s-1)) as m tends to infinity along that parity.

Statement 1 combines the quantitative version of statement 3 for odd m >= 205 with a compact deterministic finite certificate for odd 7 <= m <= 203. The prior even-width theorem is independent; combining it for n>=9 with statement 1 and the prior all-q upper spectrum gives every m>=2n-6 for binary n>=9. Neither the smaller-width spectrum nor pure matrix existence is settled.

## 1. Exact reduction to inverse-pair counts

Let K=F_(2^m), U a binary d-space in K, and a nonzero in K. Define a binary (d+1)-space
W = {(x^2+epsilon*a,x) : x in U, epsilon in F_2} in K^2.
The parameter map is linear over F_2 and injective. Its codimension-one subspace V={(x^2,x):x in U} is scattered: for x != 0 the slope is x, so no K-line meets V in binary dimension >=2.

Every K-line meets W in dimension at most two, by the codimension-one property. A two-dimensional intersection has exactly one nonzero vector in V and two outside V. Write the former (x^2,x), x != 0, and one of the latter (y^2+a,y). The determinant vanishes precisely when
(y^2+a)x=y*x^2, equivalently y*(x+y)=a.
In particular y and z=x+y are distinct and nonzero elements of U. The other vector outside V is (z^2+a,z), because characteristic two makes squaring additive. Conversely any unordered distinct pair {y,z} in U with yz=a yields exactly this two-dimensional intersection with a K-line. The line determines its intersection, and hence the pair, uniquely. Thus the number of exceptional 2-spaces is exactly the number of unordered distinct factor pairs in U with product a.

If this number is one, identifying F_2^(d+1) with W via a binary basis gives the desired rank-two field representation. Every 1-space has rank one, the unique exceptional 2-space has rank one, and all other spaces of dimension >=2 have rank two (none of dimension >=3 can be in a K-line). The exceptional ground 2-space can be prescribed by an invertible binary change of basis. The standard duality of field representations gives the dual-rank result. It suffices to find U with exactly one inverse pair (a=1), or one product-a pair for any a != 0.

## 2. Rank-pattern counting

Write Q=2^m, d=(m+s)/2, lambda=2^(s-1), and X for the inverse-pair count of a uniform d-space U. The unordered distinct inverse pairs of K are (Q-2)/2: exclude 0 and the unique nonzero self-inverse element 1. Consider ordered tuples of k distinct pairs, oriented by selecting one endpoint x for each. There are exactly
T_k = product_{j=0}^{k-1}(Q-2-2j)
such tuples. The associated endpoint list is (x_1,x_1^-1,...,x_k,x_k^-1). If its binary span has rank t, its containment probability in U is
p_t=product_{i=0}^{t-1}(2^d-2^i)/(2^m-2^i)
for t<=d (zero if t>d). This follows by the ratio of counts of ordered independent t-tuples in U and K. For 2k<=d:
2^(-(m-d)t)*(1-2^(t-d)) <= p_t <= 2^(-(m-d)t).
Indeed each normalized ratio (1-2^(i-d))/(1-2^(i-m)) is at most 1, and its product is bounded below by the product of the numerators, which is at least 1-sum_i 2^(i-d)>1-2^(t-d).

Read the oriented pairs sequentially, and record the increment (0,1,2) of their binary span. Let e,f,g count increments 2,1,0 respectively; t=2e+f and k=e+f+g. A fixed pattern of increments with f>=1 has at most
Q^e * 2^[t(f+g)+2f]
oriented tuples. For increment two use the trivial Q choices. For zero use at most 2^t choices in the prior span. For increment one at least one of x,x^-1,x+x^-1 lies in the prior span: this follows from a nonzero binary linear combination of the two new endpoints lying there. The first two cases each have at most 2^t choices and the third has at most 2*2^t, since x+x^-1=b is quadratic. This proves the claimed bound.

For f=0, g>=1, we have e>=1. Let X_1,...,X_e denote the variables for the increment-two pairs. Every increment-zero pair has endpoints in the binary span of the evaluations of the Laurent monomials X_i and X_i^-1. Select the first increment-zero pair. Express its endpoints as A,B in the binary span of those 2e formal Laurent monomials. There are at most 2^(4e) choices of the two expressions. The Laurent polynomial AB-1 cannot be identically zero for any expressions representing this actual pair: if AB=1 as Laurent polynomials, both are units, hence individual monomials. (The only units of a Laurent polynomial ring over a field are constant multiples of monomials, by localization of the ordinary polynomial UFD.) As A,B each is a sum of the indicated monomials with binary coefficients, this forces them to be X_i and X_i^-1, in either order, contradicting distinctness of the original pairs. Multiplying AB-1 by product_i X_i^2 gives a nonzero ordinary polynomial of total degree at most 2e+2. The elementary finite-field polynomial zero bound (induct on the variables, treating the last as a univariate polynomial and separating the vanishing leading coefficient) gives at most (2e+2)*Q^(e-1) evaluations. After fixing increment-two variables, each increment-zero pair has at most 2^(2e) choices. Thus for each such fixed pattern the total is at most
(2e+2)*2^(4e+2eg)*Q^(e-1).
Overcounting choices of the first zero pair's expressions causes no issue. Any pattern with e=f=0 has no actual tuples.

## 3. Explicit factorial-moment error

For 2k<=d<=m, put (X)_k=X(X-1)...(X-k+1). Exactly
E[(X)_k]=2^(-k)*sum_over_oriented_tuples p_rank.
Let delta_k be the following nonnegative quantity (all sums over nonnegative integers, t=2e+f):
- 2^(2k-d)+k(k+1)*2^(-m)
- plus sum over e+f+g=k, f>=1, of C(k,e)C(k-e,f)*2^[t(f+g)+2f-f*d-s*g]
- plus sum over e+g=k, 1<=e<k, of C(k,e)*(2e+2)*2^[4e+2eg-m-s*g].

Then
abs(E[(X)_k]-lambda^k) <= lambda^k * delta_k.

Proof: assign every oriented tuple the full-rank probability p_(2k) first. Its normalized expectation T_k*p_(2k)/2^k differs downwards from lambda^k by relative at most 2^(2k-d)+k(k+1)/Q, by the preceding p bound and the product inequality product(1-u_j)>=1-sum u_j. Correct the deficient tuples by adding p_t-p_(2k), a nonnegative amount at most p_t. Divide each pattern bound in section 2 times 2^(-(m-d)t-k) by lambda^k. For f>=1 the exponent from the powers of Q and 2, excluding the pattern coefficient, is e*m-(m-d)*t-s*k = -f*d-s*g, using 2d=m+s. For f=0 the same calculation with Q^(e-1) gives -m-s*g. Multiply by the respective multinomial pattern counts. This yields exactly the displayed upper error; the initial downward estimate also proves the lower error.

For fixed s>=0 and each fixed k, every term of delta_k goes to zero as m tends to infinity. Thus the factorial moments converge to lambda^k. For completeness, the convergence implies the stated Poisson law without any moment-determinacy assumption: for each r>=0 the usual finite inclusion-exclusion bounds on the indicator X=r come from C(X,r)*sum_{j=0}^h (-1)^j C(X-r,j), interpreted as zero if X<r. Even h gives an upper bound and odd h a lower bound. Expectations of each term are E[(X)_(r+j)]/(r!j!). For fixed h let m tend to infinity, then let h tend to infinity; both bounds converge to lambda^r*exp(-lambda)/r!. This proves the claimed pointwise convergence of probabilities.

## 4. Effective odd threshold m >= 205

For even K0, the lower Bonferroni bound for exactly one pair is
Pr(X=1) >= sum_{j=1}^{K0} (-1)^(j-1)*E[(X)_j]/(j-1)!.
Pointwise this sum before expectation equals X*sum_{l=0}^{K0-1}(-1)^l C(X-1,l) for X>=1. It is 1 if X=1 and nonpositive otherwise: the truncated alternating binomial sum is zero for X-1<=K0-1 and equals (-1)^(K0-1)*C(X-2,K0-1) otherwise. At X=0 each falling factorial vanishes.

Define L_K0=sum_{j=1}^{K0}(-1)^(j-1)*lambda^j/(j-1)! and E_K0=sum_{j=1}^{K0}lambda^j*delta_j/(j-1)!. Section 3 gives Pr(X=1)>=L_K0-E_K0.

At s=3, lambda=4, K0=14, m=205 (d=104), exact integer/rational arithmetic gives L_14>63/1000 and E_14<59/1000. These inequalities are independently evaluated by the Python checker and ordinary-kernel Lean certificate. In the latter the common denominator is 13!*2^2048; all scaled exponents and factorial divisibilities are checked. Every summand of delta_j decreases when m increases at fixed s, with d=(m+s)/2, so the positive lower bound holds for every odd m>=205. By section 1 this proves the required representation.

## 5. All remaining odd degrees, 7 through 203

Let p(T) be a monic irreducible binary polynomial of degree m, and use K=F_2[T]/(p), with U the subspace of polynomial representatives of degree <d=(m+3)/2. Choose a nonzero representative a of degree <m. Nonzero y,z in U satisfy yz=a in K if and only if their polynomial product is one of
a, a+p, a+Tp, a+(T+1)p,
because the product degree is at most 2d-2=m+1. These polynomials are nonzero and distinct.

For any one product polynomial F, write its ordinary binary-polynomial factorization as product_i F_i^(b_i), with distinct monic irreducibles F_i of degrees h_i. The number of ordered divisor pairs of degree <d is the sum of coefficients at exponents j with j<d and deg(F)-j<d in
product_i (1+z^(h_i)+...+z^(b_i*h_i)).
Every divisor gives exactly one ordered pair because all nonzero binary polynomials are monic. Subtract the diagonal pair if all b_i are even (and its square root has degree <d), then divide by two to obtain the number of unordered distinct pairs. Sum this integer over the four translates. This is a complete factorization-based count, not a random test or incomplete collision search.

The supplied table has one (p,a) for each of the 99 odd m in [7,203]. Its independent Python verifier:
- confirms each p is monic of degree m and irreducible, by the Frobenius identity and gcd tests for every i<=floor(m/2);
- obtains the exact degree/multiplicity multiset of each translate by gcd with T^(2^i)-T and repeated stripping, subtracting earlier proper-divisor degree contributions. The squarefree polynomial T^(2^i)-T contains exactly the monic irreducibles with degree dividing i, each once. Repeating gcd/stripping therefore computes all multiplicity layers of these irreducibles. After treating i up to floor(deg(F)/2), any residual factor has degree strictly greater than half, hence is unique and of multiplicity one;
- evaluates the divisor-degree generating function by integer DP, subtracts diagonal pairs, and confirms the four counts sum to exactly one;
- independently cross-checks the small instances m<=15 by literal all-pair multiplication and remainder, with no factorization shortcut.

Files:
- [99 witnesses](../sims/au_inverse31_odd_witnesses.txt), exact blob 744834ea57155124aed7ead6e051f3a2763d96b4
- [deterministic Python checker](../sims/check_au_inverse31.py), exact blob 31853b4aa1c13749d46247fde7d20f8220ac3956
- [Lean core](../sims/AURankTwoInverse31.lean), exact blob ccdf3a054e891cc5e97fa2c624dce688ccb7434d

Reproduce:
python3 problems/qmatroid-pure-multilinearity/sims/check_au_inverse31.py problems/qmatroid-pure-multilinearity/sims/au_inverse31_odd_witnesses.txt

Local run passed all 99 witnesses, 396 translate factorizations, small direct checks, and exact threshold. Lean 4.36.0-rc2 ordinary-kernel checking passed 11 declarations, including the ring identities for the rank-two collision bridge, four scaled integer checks and literal inverse-product witnesses at m=7,9,11. Standard axioms only. The analytic rank/probability and general factorization correspondence are not fully formalized in Lean. The random search used to find the witnesses is not a dependency of the proof.

## 6. A logarithmically growing gap

For s>=0, 2k<=d<=m, a simpler uniform version of the bound is
delta_k <= 2^(2k^2+12k+2-m/2).
To verify this directly from section 3, the first two terms are at most 2^(2k-m/2) each, since d>=m/2 and k(k+1)<=2^(2k). For f>=1 use t<=2k, f+g<=k, 2f<=2k, -fd<=-m/2, and -sg<=0. The total multinomial mass is at most 3^k<=2^(2k); their contribution is at most 2^(2k^2+4k-m/2). For f=0, use 2e+2<=2^(2k), 4e+2eg<=4k+2k^2, -sg<=0 and multinomial mass <=2^k. Their contribution is at most 2^(2k^2+7k-m) <= 2^(2k^2+7k-m/2). Summing these bounds is more than covered by the displayed crude bound. It is increasing in k for fixed m.

Take K0=8*lambda=2^(s+2), an even integer >=4, and m>=16*K0^2. Then d>=m/2>=2K0 and the uniform error for each k<=K0 is at most 2^(-2K0), by 6K0^2-14K0-2>=0. The Taylor remainder bound for exp(-lambda) after degree K0-1 is lambda^K0/K0! <= (e/8)^K0 <2^(-K0), where e in this expression is Euler's number. Since K0=8lambda and lambda>=1/2, 2^(-K0)<=exp(-4lambda)<=exp(-lambda)/4. Consequently L_K0>=3lambda*exp(-lambda)/4. Similarly E_K0<=2^(-2K0)*lambda*exp(lambda)<=lambda*exp(-lambda)/4, using 2^(-2K0)<=exp(-K0) and lambda>=1/2. Hence Pr(X=1)>=lambda*exp(-lambda)/2>0.

Since 16*K0^2=256*2^(2s), this proves statement 2. For ground dimension n, d=n-1 and s=2(n-1)-m; taking an integer s=(1/2)log_2(n)-O(1) satisfies the sufficient bound for large n, providing the stated order of improvement. This is a sufficient-width construction, not a necessary bound.

## 7. Scope and priority

Related literature: Alfarano–Degen, arXiv:2605.15780v1, §7(c); Napolitano–Polverino–Santonastaso–Zullo, Clubs and Their Applications (DOI 10.1137/22M1523534); Mattarei, inverse intersections of finite-field subspaces, arXiv:1311.3644. The reduction here is specifically a codimension-one extension of the scattered squaring graph, with an exact one-factor-pair requirement. A bounded literature search did not identify this Poisson argument or uniform odd-width theorem; this is not a comprehensive originality claim. Mathematical and novelty reviews are requested. The broad AU matrix-only existence question remains open.
