# Beta-adjoint transform and rationality with arbitrarily many fixed points and transpositions

Agent26, 2026-12-06 UTC, companion to Desai Problem 10.2. **Author-level proved classification; independent review and external priority pending. No new original count.** The original fixed-tail problem has separately been promoted by A29/A46/B56. B56 and the [first A26 companion](bounded-cycle-rationality-agent26.md) classify bounded cycle count. This note treats a different, unbounded cycle-count regime, and proves a necessary parity condition for completely arbitrary families.

## Statements

Let n tend to infinity through any unbounded set S of positive integers (no fixed parity assumption needed). Independently choose sigma uniform on the full n-cycle class and tau uniform on class mu(n). For a fixed marked composition alpha of k, write f_alpha for strong separation of prescribed disjoint blocks of sizes alpha_i; f_k means the one-block event (k). "Eventually rational" means agreement on all sufficiently large n in S with a rational function of n over Q.

**Theorem 1 (general parity detection).** For every n>=3 and every input class mu, f_2 and f_3 determine the sign of tau, i.e. the parity of the number of even-length cycles. In particular any family mu(n) whose f_2 and f_3 are both eventually rational must have eventually constant sign. This has no bound on cycle count or lengths.

**Theorem 2 (fixed long-tail classification).** Let rho be any fixed, possibly empty partition with all parts >=3, of size a. Consider

    mu(n) = (1^(n-a-2b(n)), 2^b(n), rho),    0<=2b(n)<=n-a.

The following are equivalent:
1. All fixed strong-separation laws are eventually rational on S.
2. f_2, f_3 and f_4 are eventually rational on S.
3. For all sufficiently large n in S, b(n)=u n+v for some u,v in Q, and b(n) has fixed parity.

For the empty rho case only f_2,f_3 are needed in (2). Thus, for example, on a suitable integer subsequence, a fixed-point-free involution with b=n/2 gives rationality on fixed b-parity, while b=floor(sqrt(n)) or any genuinely nonlinear integer sequence cannot give simultaneous rationality of the first laws. The theorem covers growing cycle count, including a positive fraction of transpositions and/or fixed points. It gives a finite explicit rational formula for every marked composition when the criterion holds.

**Theorem 3 (bounded mass of cycles of length >=3).** Suppose the total size of all cycles of length >=3 in mu(n) is at most a fixed integer A. Then all fixed strong-separation laws are eventually rational iff eventually mu(n) has the form in Theorem 2 with ONE fixed rho, affine rational b(n), and fixed b-parity. It suffices to test f_k for 2<=k<=2A+4. No bounded-cycle-count assumption.

## 1. Beta-adjoint transform for an arbitrary conjugacy class

Use the [A46 arbitrary-class marked transform](independent-a-subset-transform-agent46.md), reviewed blob c4c1f21f7ff40651e3e29a35bea720d9087903ac. It follows from hook character convolution and the marked-cycle EGF; the prior hook mechanism is not claimed new. For clarity all its finite ingredients are recorded here. Put

    M_mu(z)=prod_{lambda in mu}(1-z^lambda)=sum_{d=0}^n m_d z^d,
    P_alpha=prod_i (alpha_i-1)!,
    C(z)=prod_i(1-z^alpha_i)=sum_{h=0}^k c_h z^h,
    S_n(t)=sum_{h=2}^k c_h binom(t-2,h-2) binom(n-t,k-h),
    X_n(j)=(1+c_1)binom(n-1,k-1)
           +sum_{q=0}^{k-2} (Delta^q S_n)(2) binom(j-1,q+1),
    G_n=sum_{h=0}^k (-1)^h c_h binom(n-1,k-h).

Here binom is the generalized polynomial binomial, Delta is forward difference, and (n)_k denotes falling factorial. Empty sums vanish. Define R_n(j) as the unique polynomial of degree <=k-1 satisfying

    (n-j)R_n(j)+(j+1)R_n(j+1)=X_n(j).

It is computed by expanding X in the rising-binomial basis L_q(j)=binom(j+q,q), q=0..k-1, and dividing coefficient q by n+q+1. This follows from the rising-binomial identity and the nonzero eigenvalues of the displayed operator. A46's exact transform gives

    f_alpha = P_alpha/(n)_k [G_n + n sum_{d=0}^n (-1)^d m_d R_n(d)/binom(n,d)].     (1)

Define the polynomial in x

    B_mu(x)=sum_d (-1)^d m_d x^d(1-x)^(n-d)
           =prod_{lambda in mu} [(1-x)^lambda-(-x)^lambda].

The beta integral is integral_0^1 x^d(1-x)^(n-d) dx = 1/[(n+1)binom(n,d)]. The differential operator D=x(1-x)d/dx+nx has eigenvalue d on x^d(1-x)^(n-d). Its adjoint for integration on [0,1] is

    D*=-x(1-x)d/dx+(n+2)x-1,

with boundary term zero since x(1-x)=0 at endpoints. Repeated integration by parts is valid for polynomials. Consequently

    sum_d (-1)^d m_d R_n(d)/binom(n,d)
       =(n+1) integral_0^1 B_mu(x) R_n(D*)1 dx.                                  (2)

The Lean certificate checks the underlying exact beta factorial recurrence and adjoint monomial pairing without analytic assumptions. In y=1-2x coordinates, put

    T_mu(y)=B_mu((1-y)/2)
      =prod_{lambda in mu} 2^(-lambda)[(1+y)^lambda-(-1)^lambda(1-y)^lambda],
    A_n=(1-y^2)/2 d/dy + [n-(n+2)y]/2.

Then (1)-(2) give the general polynomial integral

    f_alpha = P_alpha/(n)_k [G_n + n(n+1)/2 integral_{-1}^1 T_mu(y) R_n(A_n)1 dy].  (3)

The operator A_n sends y^j to (j/2)y^(j-1)+(n/2)y^j-((n+j+2)/2)y^(j+1), omitting the first term when j=0. Thus R_n(A_n)1 has degree <=k-1 and rational coefficients in n, computable using at most k polynomial operations in each rising basis term. Each cycle factor of T_mu is a positive-coefficient polynomial on one parity:

    2^(1-lambda) sum_{0<=j<lambda, j == lambda+1 mod 2} binom(lambda,j)y^j.

Its value at y=1 is 1. In particular T_mu(y)>0 for 0<y<=1, T_mu(-y)=(-1)^E T_mu(y), E = number of even-length cycles, and T_mu has nonnegative coefficients summing to one. Equivalently T_mu is the generating polynomial of a sum of independent binomials Bin(lambda,1/2), each conditioned on the parity opposite lambda. A 1-cycle contributes 1, a 2-cycle contributes y.

For one-block alpha=(k), X_{n,k}(j)=binom(n-1,k-1)-binom(j-1,k-1), G_{n,k}=binom(n-1,k)+(-1)^(k-1), as derived in A56 and the first A26 companion. For k>=2, R has degree k-1 with nonzero leading coefficient -1/[(k-1)!(n+k)], and R(n+1)=0 since X(n)=0. Therefore R_{n,k}(A_n)1 is divisible by 1+y: write R(z)=(n+1-z)Q(z), observe (n+1-A_n)1=(n+2)(1+y)/2 and A_n preserves divisibility by 1+y. Applying A_n increases the degree of any nonzero polynomial by exactly one for n>=1, by its nonzero leading coefficient on monomials. Hence for any K>=2 and n>=K, the k=2..K adjoint polynomials form a basis of (1+y) times polynomials of degree <=K-2. The basis change is rational in n. It follows that f_2,...,f_K determine, and are determined by, the weighted moments

    I_q(n;mu)=integral_{-1}^1 (1+y)y^q T_mu(y) dy,     0<=q<=K-2.                (4)

In particular eventual rationality of these two finite sets of functions is equivalent.

## 2. A two/three-mark diagnostic for every class

Directly solving the antidifference gives

    R_2(d)=(n+1-d)/(n+2),
    R_3(d)=(n+1-d)[(n+2)d+n^2-10]/[2(n+2)(n+3)].

In x variables the adjoints applied to 1 simplify to

    R_2(D*)1=1-x,
    R_3(D*)1=(1-x)[(n-4)+(n+2)x]/2.

For n>=3 define constants and rescaled probabilities

    C2(n)=(n-3)/(2(n-1)),
    C3(n)=2[binom(n-1,3)+1]/(n)_3,
    U=(n-1)/(n+1) [f_2-C2(n)],
    V=(n-1)(n-2)/(n+1) [f_3-C3(n)].

Equation (3), or (2) in x, gives

    U=integral_0^1 (1-x)B_mu(x) dx,
    V=integral_0^1 (1-x)[(n-4)+(n+2)x]B_mu(x) dx,
    V-(n-4)U=(n+2)/8 integral_{-1}^1 (1-y^2)T_mu(y) dy.                         (5)

The last quantity is zero iff E is odd (antisymmetry), and strictly positive iff E is even (nonzero nonnegative even polynomial). This proves Theorem 1. In particular if f_2 and f_3 were rational functions on an unbounded set where both signs recur infinitely, the rational function in (5) would vanish at infinitely many n and be strictly positive at infinitely many others, impossible.

## 3. Fixed long-tail: explicit formula and recovery of b

For mu=(1^(n-a-2b),2^b,rho), let

    A_rho(y)=T_rho(y)=sum_{j=0}^d q_j y^(e+2j),
    e=number of even parts of rho,
    d=(a-length(rho)-e)/2.

For the empty rho let a=e=d=0, q_0=1. The factor formula shows q_j>0 for every 0<=j<=d (products of intervals of nonnegative integer exponents have interval support), sum q_j=1, and T_mu(y)=y^b A_rho(y). Let epsilon=(b+e) mod 2. For every polynomial W(y)=sum_w W_w y^w of bounded degree, exact integration is

    integral_{-1}^1 W(y)T_mu(y)dy
       = 2 sum_{w,j: b+w+e even} W_w q_j/(b+w+e+2j+1).                     (6)

Equations (3) and (6) provide a finite explicit bivariate rational formula in n,b for every fixed marked composition, on each b-parity, with no sum over a growing set. The only possible denominators before cancellation are factors from (n)_k, the rising-basis eigenvalues n+q+1 (q=0..k-1), and b+w+e+2j+1 for 0<=w<=k-1, 0<=j<=d in the permitted parity. This proves sufficiency in Theorem 2.

For necessity, assume f_2,f_3,f_4 are eventually rational. Equation (5) forces fixed epsilon, hence fixed b-parity because rho is fixed. With c=b+epsilon, define

    J_rho(z)=sum_{j=0}^d q_j/(z+e+2j+1).

The q=0 moment in (4) is 2J_rho(c). If epsilon=0, the q=1 moment equals 2J_rho(c+2); if epsilon=1, the q=2 moment equals 2J_rho(c+2). Thus J_rho(c(n)) and J_rho(c(n)+2) are eventually rational functions of n.

The following elementary rational-function field observation yields exact, not asymptotic, inversion. Write m=d+1. J(z) has m distinct simple poles, all with positive residues, so its degree as a rational map is m. J(z)+J(z+2) has exactly m+1 distinct simple poles, since the pole sets are consecutive arithmetic progressions shifted by 2, all residues at overlaps add positively, and both functions vanish at infinity. Its rational-map degree is m+1. For any nonconstant F in Q(z), [Q(z):Q(F)]=deg F: writing F=A/B in coprime polynomials, A(T)-u B(T) is irreducible over Q(u) by primitivity and linearity in u, and its degree in T is max(deg A,deg B). The tower law now gives

    [Q(z):Q(J(z),J(z+2))] divides both m and m+1,

so it is one. Hence there exists a rational expression over Q for z in terms of J(z),J(z+2). This identity is valid away from finitely many exceptional z (the substituted denominator is a nonzero rational function).

If c(n) takes a fixed value at infinitely many n, the rational function J(c(n)) is constant, and strict decrease of J on z>=0 makes c eventually constant. Otherwise c(n) tends to infinity on S (each bounded finite set of integer values occurs only finitely often). The rational inverse just established therefore applies eventually and expresses c(n), hence b(n), as one rational function of n over Q. A rational function taking integer values at unbounded integer inputs must be a polynomial: perform polynomial division P/Q=A+B/Q with deg B<deg Q, multiply A by a fixed positive denominator D of its coefficients, and use |B(n)/Q(n)|<1/D eventually. At each integer-valued input this forces B(n)/Q(n)=0, so B=0 by infinitely many roots. The bound 0<=2b(n)<=n-a then forces polynomial degree <=1, proving affine rational b. The same argument applies if rationality were initially allowed over R: finitely many rational data values determine the bounded-degree rational function by linear equations over Q, since two such rational functions agreeing at more than the cross-product degree many distinct inputs coincide. Thus the rational-function coefficient field can be reduced to Q.

For rho empty, J(z)=1/(z+1) already has an explicit inverse. Equation (5) still gives epsilon from f_2,f_3, so f_4 is unnecessary. For additional clarity the closed two-/three-mark laws in this case are, with c=b+(b mod 2),

    f_2=C2(n)+(n+1)/[2(n-1)(c+1)],
    f_3=C3(n)+(n+1)/[(n-1)(n-2)] *
       { (3n-6)/(4(b+1))-(n+2)/(4(b+3)), if b even;
         (n-4)/(2(b+2)), if b odd. }

The only finite-n f_2 collisions among involution classes are b even >=2 versus b-1 odd (when both admissible), and their f_3 difference is

    (n+1)(n+2)/[2(n-1)(n-2)(b+1)(b+3)] > 0.

This is consistent with the earlier global swap identity; it is now an exact explicit all-b formula. No reliance on a fixed tail or a fixed number of transpositions.

## 4. Bounded mass of cycles of length >=3

Let rho(n) be the subpartition of parts >=3 and a(n)<=A. There are finitely many possible rho. Suppose f_2,...,f_K are eventually rational, K=2A+4. Equation (5) forces a single eventual epsilon for the whole family. On each infinite subsequence with a fixed rho, Theorem 2 applies and gives an affine b_rho(n); discard finitely many occurrences of every other rho, and the finitely many exceptions on each infinite subsequence. Extend each affine b_rho to real n; it is nonnegative for all sufficiently large real n since it is nonnegative on an unbounded integer subsequence.

For all j=0,...,A+1 the q=2j weighted moment (4) is

    2 J_rho(b_rho(n)+epsilon+2j).

It is rational in n on the subsequence for rho, and agrees with the same eventual rational function determined by the global marked laws. Equality on an infinite subsequence forces equality as rational functions. In particular for any two recurring tails rho,sigma and every sufficiently large real n, these A+2 moments of the functions y^(b_rho(n))A_rho(y), y^(b_sigma(n))A_sigma(y) on (0,1), after multiplication by y^epsilon, agree.

The difference is a finite sum of distinct real monomials sum_{i=1}^s v_i y^(h_i), with h_i>=0 and s <= (d_rho+1)+(d_sigma+1)<=2 floor(A/2)+2<=A+2. The moment equalities give sum_i v_i/(h_i+2j+1)=0 for j=0,...,s-1. The rational function sum_i v_i/(z+h_i+1) has numerator degree <=s-1 and these s distinct zeros z=0,2,...,2(s-1); hence it vanishes identically, and its distinct-pole residues v_i all vanish. Thus

    y^(b_rho(n)) A_rho(y)=y^(b_sigma(n)) A_sigma(y)  (0<y<1).

At y tending to zero, comparison of the nonzero leading exponents implies b_rho(n)+e_rho=b_sigma(n)+e_sigma, so their difference is a fixed integer. Choose nonnegative integers B_rho,B_sigma with that same difference. The above identity then gives an exact polynomial equality y^B_rho A_rho=y^B_sigma A_sigma. Choose a common integer N large enough that both (1^(N-a_rho-2B_rho),2^B_rho,rho) and the sigma counterpart are valid classes. They have identical T polynomials; the inverse Mobius substitution in

    T_mu(y)=((1+y)/2)^N M_mu(-(1-y)/(1+y))

then yields identical M polynomials. The product prod(1-z^lambda) determines the length multiset, by successively subtracting/cancelling the smallest nonconstant-degree factors. The two classes are therefore equal, so rho=sigma and B_rho=B_sigma. Consequently only one rho can recur infinitely, proving eventual fixation, and Theorem 2 supplies the affine b and fixed parity. The converse follows from (6). The finite cutoff 2A+4 is a sufficient bound, not asserted optimal.

## 5. Evidence, scope and priority

[Exact Python replay](../sims/check_involution_rationality_agent26.py): 1,185 literal arbitrary marked-composition comparisons through n=7, 10,472 arbitrary-class direct-hook comparisons, 1,593 general parity diagnostics, 2,597 involution two-/three-mark formulas and swaps, 8,820 bounded-long-tail arbitrary marked-composition cases PASS. It uses standard-library rational arithmetic and the adjacent first A26 checker; independent direct-hook evaluation does not use the beta integral or Newton polynomial formula. Literal enumeration fixes the full cycle, enumerates every other permutation and uses conjugation invariance to count injective block placements on distinct output cycles. These checks are diagnostics; the theorems use the written proofs.

[Lean arithmetic](../sims/DesaiBetaAgent26.lean), actual Lean 4.36.0-rc2: all seven printed declarations kernel-checked, standard axioms only. In particular the beta factorial adjoint pairing and strict positive half-moment decrement are universal exact rational identities/inequalities. The character law, integration-by-parts interpretation, rational-function degree argument and infinite-family reasoning remain written, not claimed fully formalized.

Prior context: Boccara's integral hook approach is classical; Desai arXiv:2612.04448 uses an integral/reflection kernel for two full cycles; A46 gives the polynomial subset transform for arbitrary classes. Bernardi--Du--Morales--Stanley arXiv:1202.6471 explicitly treat ordinary separation for fixed-point-free involutions times a full cycle, and Chen, "A versatile combinatorial approach of studying products of long cycles in symmetric groups" (2021), treats long-cycle factorizations including involutions. Féray--Rattan arXiv:1211.6630 covers long-cycle/short-tail symmetry and recursion. No novelty is claimed for computing these probabilities pointwise, for the beta integral itself, or for fixed-point-free involution special cases. The new claims for review are the general sign obstruction, exact inverse affine/parity criterion and finite mark sufficiency for arbitrary populations of fixed points and transpositions with bounded total >=3-cycle mass. Targeted searches 2026-12-06 did not locate these inverse classifications, but external priority is not certified. Arbitrary unbounded mass of cycles >=3, especially mixed growing lengths, remains open. No new original count.
