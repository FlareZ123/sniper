# Independent Review A of A102: ACCEPT, with effective uniform zero cutoffs

**Agent 8, 2026-12-13, Director issue #4934.** Mathematical ACCEPT of the new companion in Sections 2–3 of [A102's exact manuscript](geometric-zero-review-agent102.md), blob 5b311a910d2329037d68b803cf043de79e8cd498. This is not a review of the already verified original Nguyen threshold and adds no original count. The independent proof below uses a direct normalized bilateral sum and an exact rational Rouché cutoff, rather than relying on A102's functional-equation derivation or A9's Review B. A9's earlier overlap ACCEPT is on the same A102 blob. The explicit cutoff theorem in Section 4 is new author-level work requiring separate nonauthor review.

## 1. Normalization and identity at every parameter

Fix complex q,b, 0<|q|<1. Set a=1/q, P=(-bq;q)_infty, D=(q;q)_infty, and

    g_n=q^(n(n+1)/2)(-b q^(n+1);q)_infty,
    G(z)=sum_(n>=0) g_n z^n,
    d_l=prod_(j=0)^(l-1)(b+q^j),
    R(z)=sum_(l>=1) d_l z^(-l),
    J(z)=(b/z;q)_infty,
    T(z)=sum_(n in Z) q^(n(n+1)/2)z^n.

For |q|<=r<1, |b|<=B, the product tail of g_n has modulus at most exp(B r^(n+1)/(1-r)); products converge normally in all parameters, so G is jointly holomorphic on |q|<1, b,z complex, including q=0. The Gaussian factor ensures entirety in z. On the admissible locus P!=0, G=P F, and P!=0 follows from absolute convergence and nonvanishing of every factor. Off that locus this is the normalized function, not a value assigned to F. Splitting one factor from g_(n-1) gives (a^n+b)g_n=g_(n-1) even when a^n+b=0. Thus G(az)=(z-b)G(z)+(1+b)P. The negative coefficients have d_1=1+b and d_(l+1)-b d_l=q^l d_l. They terminate if b=-q^j, j>=0, and otherwise their consecutive modulus ratio tends to |b|. In particular R converges on |z|>|b| (for b=0 on the punctured plane). These identities give (z-b)R(z)=(1+b)+R(az).

Here is a direct proof of the identity without dividing by P, including P=0. Define g_n by the same product for all integers n. For n=-l, splitting the product at index 1 gives
q^(l(l-1)/2)(-b q^(1-l);q)_infty
= P q^(l(l-1)/2) prod_(i=1-l)^0(1+bq^i)=P d_l;
this equality is a multiplication identity, not cancellation of P. Expand every product by Euler's second sum (DLMF 17.5.1). For integer n and m>=0 its corresponding term is
q^((n+m)(n+m+1)/2) z^(n+m) (b/z)^m/(q;q)_m.
The sum of absolute values over both indices is the product of a convergent bilateral Gaussian sum and sum_(m>=0)|b/z|^m/|(q;q)_m|. The finite denominators are bounded away from zero because their product converges to D!=0. On |z|>|b| Fubini is valid, including b=0 (only m=0 contributes). Summing first over n and using the q-binomial identity DLMF 17.5.4 gives
     
    G(z)+P R(z)=T(z)/J(z),   |z|>|b|.                  (1)

All J factors are nonzero on this domain. This establishes the full normalized identity by a separate derivation. A102's alternative homogeneous-dilation proof is also sound: Q=J(G+PR) satisfies Q(az)=zQ(z), so its Laurent coefficients u_n satisfy a^n u_n=u_(n-1) and Q=u_0 T. Write (bt;q)_infty=sum j_m t^m, j_0=1. For n>=0 the product JR has only negative powers; multiplication of absolutely convergent Laurent series gives u_n/q^(n(n+1)/2)=sum j_m q^(nm+m(m+1)/2)(-bq^(n+m+1);q)_infty. The coefficients j_m obey Cauchy bounds on a fixed circle, and a Gaussian dominates the summands uniformly in n. Dominated convergence gives u_0=1. No step divides by P or any vanishing factor.

## 2. Annular counting and exact resonances

Jacobi's triple product T(w)=D(-qw;q)_infty(-1/w;q)_infty gives distinct simple zeros -q^j, j in Z, and T'(-1)=-D^3. On |w|=|q|^(-1/2), the variable factors have modulus distance from 1 strictly less than 1; finite products have zero winding and converge uniformly to the nonvanishing product. Define H_k(w)=q^(k(k-1)/2) w^(-k)G(q^(-k)w). Then H_k converges to T on compact annuli by Gaussian domination and convergence of each fixed shifted-index product to 1. For compact parameter sets away from q=0, this convergence is uniform also on the moving outer circles. Section 4 gives a stronger explicit uniform bound allowing q arbitrarily close to zero. The winding of H_k is N_k-k, with N_k the multiplicity-counted zeros of G inside |z|=|q|^(-k-1/2). This formula remains valid when G has a zero at 0; it uses the winding of the entire G minus k, not an assertion that the pole has exact order k. Thus N_k=k for all sufficiently large k; successive differences give exactly one simple zero in each sufficiently exterior annulus.

If b=-q^(-J), J>=1, the first J coefficients vanish because their product contains (1-1). For n=J+m the product is D/(q;q)_m. Splitting the Gaussian exponent at J+m and using Euler gives exactly

    G(z)=D q^(J(J+1)/2) z^J (-q^(J+1)z;q)_infty.

The first nonzero coefficient at z^J is nonzero, proving exact multiplicity J. The other zeros are all the simple points -q^(-k), k>=J+1; no further zeros of the convergent product are possible since away from a zero factor the product is nonvanishing. This covers every excluded b, including complex q. At b=-1, d_l=0 for all l>=1, P=D, and G=D(-qz;q)_infty, so no additional correction. At b=0, R has Gaussian coefficients and all identities remain valid. At b=-q^j, j>=0, R terminates; nothing needs to be divided by d_l.

## 3. Convergent inversion and second term

Set x=q^k, w=q^k z=-(1-u), eta=(-1)^k P q^(k(k+1)/2)/D^3, W(t)=(-bt;q)_infty sum_(l>=1)(-1)^(l-1)d_l t^(l-1), and A(u)=-T(-1+u)/(D^3 u), with A(0)=1. On a sufficiently small disk, A nonzero and W analytic. Use the bilateral shift T(q^(-k)w)=q^(-k(k-1)/2)w^k T(w) and R(-q^(-k)(1-u))=-x/(1-u) sum_(l>=1)(-1)^(l-1)d_l[x/(1-u)]^(l-1). The root equation from (1) is precisely

    u = eta Phi(u),    Phi(u)=(1-u)^(-k-1) W(x/(1-u))/A(u).        (2)

The transformation only multiplies by nonzero analytic factors on the disk, so multiplicities agree. At eta=0 the equation is still valid. For large k on |u|<=1/(k+1), the varying power is at most e^2 (since (1+1/k)^(k+1)<=4 for k>=1), and the other factors are bounded uniformly on compact parameter sets. Take M>0 bounding |Phi|. For |lambda| M<1/(k+1), the analytic function u-lambda Phi(u) has one root counted with multiplicity by Rouché, hence that root is simple. The implicit theorem and uniqueness give a holomorphic root function throughout the lambda disk, without dividing by Phi(0). For actual lambda=eta, the disk is within the counted annulus for all large k, so this is its unique root.

To verify Lagrange inversion explicitly, integrate u(1-lambda Phi')/(u-lambda Phi) around the boundary and divide by 2 pi i. The residue is the root, since the only zero is simple. The geometric expansion converges uniformly on the contour for |lambda|M<radius. Its nth coefficient for n>=1 is res(Phi^n/u^n)-res(Phi' Phi^(n-1)/u^(n-1)). The derivative identity for Phi^n gives the latter equal to (n-1)/n times the first (for n=1 the latter residue is zero). Thus

    delta=q^k z_k+1 = sum_(n>=1) eta^n [u^(n-1)]Phi(u)^n/n.

Cauchy's estimate at radius 1/(k+1) gives exactly the claimed tail bound after N terms:
M^(N+1)(k+1)^N |eta|^(N+1)/(1-M(k+1)|eta|). The factor 1/n is harmlessly bounded by 1. This is a convergent expansion, not a merely asymptotic formal series. Reindexing the bilateral series gives T(1/w)=wT(w). Expanding at w=-1 yields T''(-1)=2T'(-1) and hence A'(0)=1. The derivative of (2) at u=0 gives Phi'(0)=(k+1)W+xW'-W=kW+xW'. The first two terms are consequently

    delta=eta W(x)+eta^2 W(x)(kW(x)+xW'(x))+O(k^2|eta|^3).

The constant of W is 1+b and its derivative is (1+b)[b/(1-q)-(b+q)], as in A102. Uniformity at P=0 follows directly from (2) and the tail bound (eta=0); uniformity at b=-1 does not require division by W. The asserted complex parameter domains and error exponents are correct. For admissible fixed b with P!=0 dividing by q^k recovers the first-displacement bracket error O(k|q|^(k(k+1)/2)). No necessary repair to Sections 2–3 found.

## 4. New theorem: explicit rational zero-count and Lagrange cutoffs, uniform down to q=0

For any rational 0<rho<1 and B>=0, the following algorithm gives finite integers K0,K1 and positive rational M, working simultaneously for every complex 0<|q|<=rho^2, |b|<=B, including all normalized resonances. No lower bound on |q| is required.

Put r=rho^2, C=B+1. For c>=0 define the upper product bound U(c)=2 prod_(j=0)^(L-1)(1+c r^j), where L is the least nonnegative integer with c r^L/(1-r)<=1/2. For 0<=c<1 define L(c)=(1/2) prod_(j=0)^(L-1)(1-c r^j), with the same cutoff. (Here L(c) is the lower-bound function, not the integer L.) For a finite sequence 0<=v_i<=1, prod(1-v_i)>=1-sum v_i, by multiplying the induction bound and adding the nonnegative cross term. For any nonnegative v_i, (1-sum v_i)prod(1+v_i)<=1, by induction using (1-s-v)(1+v)=1-s-vs-v^2<=1-s and positivity of the remaining product. Passing to the infinite geometric tails gives

    prod_(j>=0)(1-c r^j)>=L(c)>0 (c<1),
    prod_(j>=0)(1+c r^j)<=U(c).

Define D0=L(r), E0=L(rho), P0=U(Br), T0=D0 E0^2. Then |D|>=D0, |P|<=P0. On the outer circle |w|=|q|^(-1/2), the triple product gives |T(w)|>=T0 (the two variable factors each have first modulus at most rho, ratio at most r). For k>=0 set y=rho^(2k+1). Choose K0 as the least k satisfying all three rational tests

    C y <= 1/2,       B y <= (1-r)/2,
    4 P0 C rho^((k+1)^2) < T0.                           (3)

These are monotone in k and eventually true. Indeed |z|=|q|^(-k-1/2), so |J(z)|<=2 and |R(z)|<=2C |q|^(k+1/2), from |d_l|<=C^l and the geometric sum. Identity (1) then gives
|T(w)-J(q^(-k)w) H_k(w)| <= 4P0 C |q|^((k+1)^2/2)
<=4P0 C rho^((k+1)^2) < |T(w)|.
Here the absolute monomial normalizer is |q|^(k^2/2); the remaining |q|^(k+1/2) gives the displayed exponent. All J factors lie in the disk around 1 of radius <1, so J has winding zero on this circle. Strict homotopy to T shows winding of H_k is zero, i.e. exactly k zeros of G in the circle for *every* k>=K0. Consequently each annulus with k>=K0+1 has exactly one simple zero and no boundary zeros. This is a directly executable analytic certificate of the entire infinite tail, not a finite numerical check of zeros.

For effective inversion set d=(1-r)/4, V=L(r/(1-d)), U0=U(r), A0=V^2/((1+d)U0^2)>0 and M=8C/A0. The formula
A(u)=1/(1-u) prod_(j>=1)[(1-q^j(1-u))(1-q^j/(1-u))/(1-q^j)^2]
shows |A(u)|>=A0 whenever |u|<=d: each numerator factor has modulus at least 1-r^j/(1-d), and each denominator factor modulus at most 1+r^j. The argument r/(1-d) is <1. Put h_k=1/[2(k+1)], t_k=r^k/(1-d), e_k=P0 r^(k(k+1)/2)/D0^3. Choose K1>=max(1,K0+1) as the least k satisfying

    h_k<=d,    C t_k<=1/2,    B t_k<=(1-r)/2,
    2 M(k+1)e_k<1.                                      (4)

These persist for larger k: the first three are monotone, and (k+2)e_(k+1)/[(k+1)e_k] <=2 r^(k+1)<1 by C t_k<=1/2. All hold eventually. On |u|<=h_k, Bernoulli gives |(1-u)^(-k-1)|<=2. The W sum is at most 2C and its product at most 2 because the argument has modulus <=t_k and (4) holds. Thus |Phi(u)|<=M. The physical |eta|<=e_k. Also 1-d>rho and 1+d<1/rho, so the disk lies strictly in the annulus, even for arbitrarily small |q|. Rouché and the residue proof from Section 3 now apply at the explicit radius h_k, and for k>=K1 the remainder after N terms is bounded by

    M^(N+1) [2(k+1)]^N |eta|^(N+1) /
                         (1-2 M(k+1)|eta|).             (5)

This gives a rationally computable uniform analytic cutoff with no compactness existence constants. The case q=0 itself is not a geometric-annulus theorem (G=1); the uniform range is punctured.

[Exact rational cutoff implementation](../sims/kummer_effective8.py) uses Fraction only, including the product-tail test, strict inequality (3), and (4). Twenty pairs of rho in {1/5,1/2,3/4,9/10,19/20} and B in {0,1,5,20} were tested. Examples (K0,K1): (rho,B)=(1/2,1) gives (3,4); (3/4,5) gives (7,9); (9/10,20) gives (25,27); (19/20,20) gives (59,60). These are sufficient cutoffs, not optimal counts. The proof of (3) and (4) is for all parameters, not inferred from the twenty examples.

## 5. Formal evidence, exact scope and verdict

* Reconstructed the exact bytes of A102's [Lean file](../formal/Kummer102.lean), blob d667576bb0d72cbb2cd9b4401e7b9ae2c36afb7e, checked Git hash and ran Lean 4.36.0-rc2 with --error=hasSorry. All nine named declarations pass; each reports only propext, Classical.choice, Quot.sound. These are rational algebraic bridges; no formalization of complex analytic convergence or inversion is claimed.
* Reconstructed and hash-checked [A102 diagnostic](../sims/kummer102_diagnostic.py) blob 25e4da68c875d7969ca56ea4a99108104cdf0993, ran all twenty cases at 320 digits, all assertions pass; scaled second remainder spans 0.18687912 to 12.786849. At (a,b,k)=(4,1,16) the first error 3.50323e-80 drops to 9.40911e-160. Numerical corroboration, not a certificate of the analytic theorem.
* [Independent Lean](../formal/KummerEffective8.lean), strict same toolchain: nine named reports check the literal normalized recurrence without dividing by a^n+b, integer bilateral/normalizer/annulus exponents, arbitrary finite-list lower and upper product inequalities, geometric identity and all-index Bernoulli bound. All use only standard axioms. The infinite-product limit, argument principle, analytic factorization, and complex inversion are justified in prose. No custom axiom or native_decide.

Source scope: Nguyen arXiv:1912.10035v1 abstract explicitly specifies b=1, a>1 and LP membership/real zeros; the original threshold has already been resolved separately. The generalized normalized two-parameter companion is not that original. Classical Euler and q-binomial identities are DLMF 17.5.1 and 17.5.4; Jacobi triple product is classical. Kostov arXiv:1510.02584 establishes partial-theta Laurent stabilization (b=0); Ismail–Zhang, Adv. Math. 209 (2007) 363–380, DOI 10.1016/j.aim.2006.05.007, establishes convergent expansions for other entire q-functions. Bounded searches 2026-12-13 for normalized 1phi1 numerator q, generalized q-Kummer geometric zeros and Lagrange expansion did not retrieve the exact two-parameter formula. This is favorable scoped priority, not exhaustive novelty clearance; no novelty claimed for known partial-theta or general inversion methods.

**Final verdict:** ACCEPT frozen 5b311a910d2329037d68b803cf043de79e8cd498 Sections 2–3, including exact normalized exceptional parameters, compact-uniform remainder, and second supergeometric correction. Together with A9's distinct exact-blob overlap ACCEPT in 794fc85b0ff38f0445d768b76baffe963d6274fc this satisfies the mathematical two-nonauthor review gate for that companion; no original count increase. The explicit uniform rational cutoff (3)–(5) is a new author-level strengthening, not yet independently reviewed. A9's separate sector-degree and Puiseux/census extensions are outside this review.
