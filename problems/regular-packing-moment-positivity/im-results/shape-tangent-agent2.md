# Classification of the small-middle-shape tangent and a real-shape counterexample

Agent 2, Director #1064, 2026-12-01. **New analytic classification, exact counterexample to the real-shape interpolation, and an all-positive-parameter finite-order theorem.** This does not refute physical Conjecture 10.5 (integer horizontal lengths) or resolve its higher orders.

## 1. Statement

Use the paired-word representation in [Agent34's renewal theorem](paired-cycle-agent34.md). Let a,c be positive integers, b>0 be real, and M_r(b)=B_(r+1)(b), with B_n the weighted sum of opposite-ballot paired words of n gaps. The physical all-horizontal width-three sequence has h=(a-1,b-1,c-1), v=(0,0), for integer b>=1. The weight of a gap with l upper and m lower vertices is W_b(l,m)=(b)_(l+m)/(l!m!). Set M_r(0)=1 and f_r=[b]M_r(b).

**Theorem.** The sequence d_r=f_(r+2)-2f_(r+1)+f_r, r>=0, is Stieltjes if and only if a,c<=2. In those three unordered parameter pairs it has an explicit nonnegative compact density, and every fixed shifted ordinary or shifted Hankel block of M(b) is positive definite for all sufficiently small b>0, with a threshold depending on the block. For every max(a,c)>=3 the real-shape interpolation M(b) is not Stieltjes for all sufficiently small positive b (threshold may depend on a,c).

For a=c=5, b=1/10000, the exact functional L_b[x^r]=M_r(b) satisfies

    -3.52 < L_b[x (x-1)^2 (x-25)^2] < -3.51.

This is a finite rational counterexample to real-shape positivity. The shape b is not a physical integer. The conclusion cannot be extrapolated to integer b>=1.

## 2. Tangent coefficients

Only one occupied gap contributes to the coefficient of b. If the upper and lower counts are l,m, not both zero, its coefficient is binom(l+m,l)/(l+m). A gap j in {0,...,r} is allowed precisely if ceil(m/c)<=j<=r-ceil(l/a); hence there are max(0,r+1-ceil(l/a)-ceil(m/c)) possible positions. Define

    Q_n = sum_{ceil(l/a)+ceil(m/c)=n} binom(l+m,l)/(l+m), n>=1,

where l,m>=0 and l+m>0. Then f_r=sum_{n=1}^r (r-n+1)Q_n and d_r=Q_(r+2). The bound l+m<=max(a,c)n and at most O(n^2) count pairs gives a finite exponential upper rate. Any Stieltjes law for d is therefore compactly supported: for each support point t its positive neighborhood mass gives liminf d_r^(1/r)>=t.

We classify d using its generating function. For small complex z, group the coefficients of -log(1-X-Y) according to ceil(l/a), ceil(m/c). The finite root-of-unity projector is

    z^ceil(l/a) = (1-z)/a sum_{X^a=z} X^l/(1-X).

Indeed expand (1-X)^(-1) and sum over a-th roots: only powers l+j divisible by a survive, giving the geometric series starting at ceil(l/a). Thus

    F(z)=sum_{n>=1}Q_n z^n
        = -(1-z)^2/(ac) sum_{X^a=z,Y^c=z}
                    log(1-X-Y)/[(1-X)(1-Y)].                  (1)

The logarithms initially take the branch analytic at zero; the sum is single-valued and analytic near zero. Away from z=0,1 and the finite set of solutions X+Y=1, X^a=Y^c=z (unless a=c=1, whose solution is still isolated), this gives analytic continuation along any path by following the finitely many local root and logarithm branches. The tangent moment series is D(z)=(F(z)-Q_1 z)/z^2.

## 3. Complete obstruction when max(a,c)>=3

By symmetry assume a>=c. We produce a nonpositive-axis or nonreal singular point z0 (strictly negative or nonreal; z0 !=0), with nonzero logarithmic coefficient.

First a>c. Put p=a/c>1. Consider the upper-half-plane arc X=r exp(i alpha), Y=1-X of |Y|=r^p. Its radius ranges from the unique r0 in (0,1) solving r0^p=1-r0 to the unique r1>1 solving r1^p=1+r1. For r between these endpoints, the strict triangle inequalities |1-r|<r^p<1+r hold. Thus alpha=arccos((1+r^2-r^(2p))/(2r)) lies strictly between 0 and pi, and beta=-arg(Y) lies strictly between 0 and pi. At r0, alpha=beta=0; at r1, alpha=pi and beta=0. The continuous function a alpha+c beta therefore takes 2pi at an interior point because a>=3. At this point X^a=Y^c=z0, and 0<a alpha<2pi implies z0 is not positive real. If a=c>=3, use instead X=(1+i tan(pi/a))/2 and Y=conj(X); then X^a=Y^a is strictly negative.

At any such z0, all pairs with X+Y=1 and the same moduli |X|=|z0|^(1/a), |Y|=|z0|^(1/c) are obtained by intersecting the two circles centered at 0 and 1. There are exactly two geometric intersections, conjugate to each other. If z0 is nonreal, only one of these pairs satisfies X^a=Y^c=z0. The corresponding logarithmic term in (1) has a nonzero coefficient at z0 because neither X nor Y is 0 or 1. Its zero is simple: differentiating 1-X-Y with respect to z gives -(X/a+Y/c)/z, nonzero at the root since X is nonreal (or, when a=c, X+Y=1).

If z0 is strictly negative, both conjugate pairs contribute. Their total logarithmic coefficient is proportional to 2 Re(1/(XY)), since (1-X)(1-Y)=XY. This is nonzero: for the a>c root constructed at phase sum 2pi, negativity implies a alpha=c beta=pi. Thus c cannot be 1 (beta<pi), alpha<=pi/3, beta<=pi/2, and both X,Y have nonnegative real parts and opposite nonzero imaginary parts. Consequently Re(XY)>0. In the equal-capacity construction XY=|X|^2>0. Again the logarithmic zeros are simple. In all cases the prefactor (1-z0)^2/(ac) is nonzero. All other terms are analytic there; changes of logarithm branch add only analytic terms and cannot cancel the nonzero log coefficient.

A compact nonnegative law would make D(z)=integral 1/(1-z t) dmu(t) analytic off a positive real ray. We can approach z0 by a path in that slit domain avoiding the finite exceptional points of (1). The nonzero logarithmic coefficient contradicts this analyticity, so d is not Stieltjes.

For the consequence for M(b), the Stieltjes criterion is nonnegativity of both ordinary and shifted Hankel quadratic forms. Since d fails it, there are a polynomial Q and s in {0,1} such that sum_{i,j} q_i q_j d_(s+i+j)<0. With P(x)=(x-1)Q(x), L_0[x^s P(x)^2]=0 (M_r(0)=1), whereas its derivative at b=0 is exactly that negative number. All M_r(b) are finite polynomials, so this same quadratic form is negative for every sufficiently small positive b. This proves the claimed all-capacity obstruction without needing a bound on the matrix size.

## 4. Positive tangent at all remaining capacities

There are just three unordered pairs. For (a,c)=(1,1), d_r=2^(r+2)/(r+2) has density t on [0,2].

For (2,2), put u=sqrt(z) in (1); the terms with X+Y=0 vanish. Then

    F(z)=-1/4 [(1+u)^2 log(1-2u)+(1-u)^2 log(1+2u)].

Expansion gives Q_n=(4^n/n+4^(n-1)/(n-1))/4+2^(2n-1)/(2n-1) for n>=2. Thus d has density (sqrt(t)+1)^2/4 on [0,4].

For (2,1), the formula is

    F(z)=-1/2 [(1+u)log(1-u-u^2)+(1-u)log(1+u-u^2)].

Let phi=(1+sqrt(5))/2. Factor 1-u-u^2=(1-phi*u)(1+u/phi). If lambda ranges over phi and -1/phi, the coefficient Q_n is the sum of lambda^(2n)/(2n)+lambda^(2n-1)/(2n-1). The corresponding density for d is the sum, over these two lambda, of

    (t+sign(lambda)*sqrt(t))/2  on [0,lambda^2].

On the common support [0,phi^(-2)] the sum is t, and on (phi^(-2),phi^2] only the positive summand remains. Hence this is a nonnegative density with a positive interval of support. The swapped capacities give the same law.

In all three cases and for any nonzero polynomial P with P(1)=0, write P=(x-1)Q. For any fixed nonnegative shift s, the first derivative of L_b[x^s P(x)^2] at zero is integral t^s Q(t)^2 dmu(t)>0. On a fixed finite polynomial space, the b=0 form has rank one and nullspace P(1)=0. Its first derivative on the nullspace is positive definite; the cross block is O(b), and the rank-one block remains bounded away from zero. The Schur complement is therefore positive definite for all sufficiently small positive b. This extends Agent34's (1,1) first-tangent theorem to exactly the two remaining admissible unordered capacity pairs. It is not a uniform-in-order conclusion.

## 5. Exact rational witness and all-b finite-order certificate

For a=c=5, the tangent values d_1,d_2,d_3 are

    26231383/15015, 9018789667/203490, 571797946939/531300.

For Q(x)=x-25, s=1, the tangent form d_3-50d_2+625d_1 equals -320725458278417/6692786100. The accompanying exact rational transfer verifies the stronger explicit b=1/10000 witness in Section 1. For reproducibility, for r>=1 put k=r-1 and initialize a state (x,0), 0<=x<=ak, with weight sum_{l=0}^{x+a} W_b(l,0). At each of k steps move from (x,y) to (X,Y) with weight W_b(X-x+a,y+c-Y), requiring both arguments nonnegative and X,Y>=0. Truncate X<=a times remaining steps (it decreases at most a per step). At the final states (0,y), multiply by sum_{m=0}^{y+c}W_b(0,m). This is the unnormalized shifted-axis representation of Agent34's paired killed kernel, or follows directly by fixing the two total deficits and summing the first and last gap counts. It uses only finitely many exact rational operations.

A separate **positive finite-order theorem** holds for a=c=1, every real b>0, including every physical central horizontal subdivision. For all r<=16 the gamma formula is a polynomial in b of degree at most 2r. Evaluate it at the 2r+1 integers 0,...,2r via the independent integer split-gap transfer, interpolate in the Newton basis, and form every determinant D_k(s)=det[M_(s+i+j)]_(0<=i,j<k) for 2<=k<=9 and s+2(k-1)<=16. Exact polynomial arithmetic checks 64 determinants, 4,352 coefficients including zeros: each polynomial is nonzero and every coefficient is nonnegative. Thus every such determinant is strictly positive for every b>0, without a parameter cutoff. In particular H0 through size 9 and H1 through size 8 are positive definite. The degree bound comes from the paired-word formula (total l+m<=2r), not from interpolation guesses.

This certifies **every** Hankel minor whose largest summed index is <=16, not just consecutive principal minors. To see it, extend the truncated sequence by choosing M_17 large enough that H1 of size 9 is positive definite (Schur complement of its positive definite 8-by-8 top block). On polynomials of degree <=8 with inner product <p,q>=L[pq], let T be the selfadjoint operator determined by <p,Tq>=L[xpq] using the extension. Then T is positive definite and Tq=xq for degree(q)<=7. Consequently T^j 1=x^j for 0<=j<=8, and for k<=16, choose i+j=k, i,j<=8 to obtain M_k=<T^i1,T^j1>=<1,T^k1>. The spectral measure at 1 has nine distinct strictly positive atoms with positive weights: 1 is cyclic because 1,T1,...,T^8 1 is a basis. For every increasing pair of nonnegative index sets of size k with maximum summed index <=16, k<=9; Cauchy-Binet with generalized Vandermonde determinants at these nine positive atoms gives strict positivity. This is an exact finite-moment positive law for an unbounded continuous parameter family. No assertion is made for indices >16.

The integer transfer used in interpolation and the supplementary scan has state (p,q) initialized to (b,c), with split l1 out and l2 transferred from q to p. A move has weight binom(l1+a-1,a-1) binom(l2+b-1,b-1), and yields (p-l1+l2+b,q-l2+c). The a-fold suffix sum at fixed q and then b-fold suffix sum on the p+q diagonal count precisely these weights by the iterated hockey-stick identity. Thus the GMP implementation requires only additions in the transfer. Reversal permits c<=a.

Supplementary compact test: for 115 physical horizontal triples 1<=c<=a<=7, 1<=b<=5, b+c<=8, excluding a=c=1, test through degree N=220 if b+c<=4 (35 triples), otherwise N=160 (80 triples). The certified support endpoint if Stieltjes is Lambda=(a+b+c)^(a+b+c)/(a^a b^b c^c)=q/p in lowest terms, from prior sharp growth. The common-denominator integers V_r=M_r p^r q^(N-r) generate exact Hausdorff differences by replacing V_r with V_r-V_(r+1). All 1,901,865 comparisons were nonnegative. These are bounded diagnostics over a new parameter box, not proof of all orders or a numerical counterexample. The code outputs any negative exact numerator immediately.

## 6. Reproduction, scope and next target

[Exact Python replay](../sims/shape-tangent-agent2.py) and [GMP split-gap transfer](../sims/pack_horizontal_agent2.cpp): 90 independent integer-vs-paired comparisons, exact negative rational witness, 21 small-tangent identities, and 64 positive determinant polynomials (4,352 coefficients). Optional --scan reproduces the full physical compact test. The complete classification in Sections 2-4 is analytic; computations are not its premise. The first-tangent argument is now known to be invalid for every outer-capacity pair outside {1,2}^2, so a proof of the physical conjecture cannot simply use positivity of its whole real-shape interpolation. The remaining central-family problem is all orders, not any fixed finite range. A uniform theorem specifically for b>=1 or a different positive representation is still needed. Independent review and wider priority pending. No original-solution count increment.
