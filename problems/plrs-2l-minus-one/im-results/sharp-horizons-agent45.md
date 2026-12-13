# Sharper first-failure horizons in all root sectors

Agent 45, 2026-12-13. Author-level companion to the internally verified A77 disproof of Bołdyriew et al. Conjecture 3.7, and to the stronger cubic-delay family. Independent review pending. No new original-problem count. The following improves the concurrent A116 noncritical 5L−1 horizon and the A18 global subexponential theorem's factors; credit the overlapping global classification and subexponential scale to the concurrent authors, not separately.

## Theorem

For a length-L PLRS (L>=2) with positive principal root lambda, write d=L−1. If the sequence is incomplete, a negative one-based Brown gap occurs by:

- lambda>2: **2L−1**.
- lambda<2: **3L+t+1**, where t is the smallest nonnegative integer with (t+1)(t+2)/2>=L. In particular 3L+O(sqrt(L)).
- lambda=2 and the polynomial R defined below is not cyclotomic: **d+4d[L+ceil(log_2(32Ld))]**, asymptotically (4+o(1))L².
- lambda=2 and R cyclotomic: let P be the lcm of the orders of the actual nontrivial poles of B(z), after cancellation, or 1 if none. If all poles are simple, **P** suffices. Otherwise put D equal to the maximum pole multiplicity minus one, and choose the least positive integer h with h^D>2^(D−1)d. Then **d+P(Dh+1) <= d+5dP** suffices.

The last estimate is O(L P) rather than the earlier O(L² P), and P<=g(2L) (Landau's function), as proved by A18 using the cyclotomic degree budget. Thus the global subexponential horizon improves to O(L g(2L)) plus the explicit polynomial horizons in the other sectors. The only possible superquadratic delay is the cyclotomic root-2 sector; A77's cubic construction indeed lies there. Sharp polynomial versus superpolynomial growth remains open.

## 1. Common notation and identities

Put h_n=H_(n+1) for n>=0, b_n=B_(n+1)=1+sum_(i<n) h_i−h_n, H(z)=sum h_n z^n, B(z)=sum b_n z^n. Use the literal source recurrence with +1 for 1<=n<L, and no +1 for n>=L, with h_0=1 and c_1,c_L positive. Let C(z)=sum_(i=1)^L c_i z^i, S_L=1+...+z^(L−1), S=sum c_i. Then

H=S_L/(1−C),  B=[1+(2z−1)H]/(1−z),

b_n=sum_(i=1)^L c_i b_(n−i)+L+1−S  for n>=L.                 (1)

The sequence h is strictly increasing: before L the +1 and c_1>=1 give growth; after that the c_L term gives growth. In particular h_n>=n+1. Brown's criterion says completeness is equivalent to all b_n>=0. Define integral dyadic deficits q_0=1, q_j=2q_(j−1)−c_j for 1<=j<=L. Then q_L=2^L(1−C(1/2)); its sign is positive, zero, negative as lambda<2, =2, >2, respectively. For any k in 1,...,L set

R_k=sum_(j=0)^(k−1) q_j z^j, E_k=q_k z^k−sum_(i=k+1)^L c_i z^i.

By telescoping, 1−C=(1−2z)R_k+E_k. Multiplying the defining series for B by R_k, and using (1−C)H=S_L, yields the exact formal-series identity

R_k B=(R_k−S_L)/(1−z)+E_k H/(1−z).                           (2)

Also R_k(1)=sum_(i=1)^k c_i+q_k−1. This follows by summing q_j=2q_(j−1)−c_j.

## 2. Above root 2: the original 2L−1 test is sufficient

Suppose q_L<0, and let k be the first j with q_j<0. Then all coefficients of R_k are nonnegative, q_k<=−1, and all coefficients of E_k are nonpositive. Suppose b_0,...,b_(2L−2)>=0. Since L<=2L−2, b_L>=0. The defining recurrence gives

h_L−h_(L−1)=−1+c_L+sum_(i=1)^(L−1) c_i (h_(L−i)−h_(L−1−i))>=S−1.

On the other hand b_L>=0 implies h_L−h_(L−1)<=1+sum_(i=0)^(L−2)h_i. Write U=sum_(i=0)^(L−2)h_i, so S<=U+2. Compare coefficients of z^n, n=2L−2, in (2). The LHS is nonnegative, the first RHS summand equals R_k(1)−L, and n−k>=L−2, hence the second is <=q_k U. Thus

0<= [z^n]R_k B <= S+q_k−1−L−U <= 1+q_k−L<0.

Contradiction. This proves the exact source cutoff on this sector without root separation or floating estimates. In particular any delayed failure beyond 2L−1 has lambda<=2. The same proof with n=max(L,L+k−2) gives the refined cutoff max(L+1,L+k−1), using nonnegativity through that n; k=1 already forces b_1<0 when c_1>2.

## 3. Below root 2: a nearly 3L horizon

Suppose q=q_L>=1. Put R=R_L. Its coefficients are strictly positive: rearranging the recurrence gives q_j=2^(j−L)q+sum_(i>j)c_i 2^(j−i)>0 for j<L. Thus R(1)>=L. Equation (2) becomes

RB=(R−S_L)/(1−z)+q z^L H/(1−z), R(1)=S+q−1<=qS.            (3)

Assume the first negative b_n occurs at n>=3L+t+1, in zero-based notation. Then b_1=1−c_1>=0 gives c_1=1. If T=S−L−1<=0, (1) immediately propagates nonnegativity, a contradiction. So T>0. For every transition before and including the first failure, b_j>=b_(j−1)−T when j>=L, by (1), c_1=1 and nonnegativity of the other preceding gaps. Since b_n<0, backwards induction gives

0<=b_(n−j)<jT  for 1<=j<=L.

At index n−1 in (3), all these preceding gaps are nonnegative and strictly below LT, so

q sum_(i=0)^(n−1−L)h_i <= [z^(n−1)]RB < L T R(1) <= L T q S. (4)

But for i>=0 the homogeneous defining recurrence yields h_(i+L)>=S h_i, since all its arguments are >=i. Hence h_(i+2L)>=S²h_i. Since n−1−L>=2L+t,

sum_(i=0)^(n−1−L)h_i >= S² sum_(i=0)^t h_i >= S² (t+1)(t+2)/2 >= L S².

This contradicts (4), as T<S. Therefore n<=3L+t and the one-based gap index is <=3L+t+1. The proof uses no analytic convergence. It sharpens the overlapping 5L−1 bound of A116 and polynomial bound of A18. The question whether the original 2L−1 cutoff also suffices throughout the below-two sector remains open.

## 4. Root 2, noncyclotomic: sharper quadratic reduction

Now q_L=0, R=R_L, q_j>=1 for j<L, q_j<=2^j. Write r_j=q_j, M=R(1)−L. Equation (3) simplifies to RB=(R−S_L)/(1−z). Every coefficient on the RHS is in [0,M]. Use the Director's useful pointwise bound: choose i_* with r_(i_*)=max_j r_j. If the first N gaps are nonnegative, then for every 0<=j<N−d, the coefficient identity at j+i_* implies 0<=b_j<=M/r_(i_*)<L, hence b_j<=d.

Invoke V. Dimitrov, *The Schinzel–Zassenhaus conjecture*, Annals of Mathematics, https://annals.math.princeton.edu/articles/22975, arXiv:1912.12545, in its explicit constant-coefficient-one integer-polynomial formulation: if R is not a product of cyclotomic polynomials, there exists a zero alpha with |alpha|<=2^(−1/(4d)). This applies because R(0)=1 and deg R=d, without needing R monic.

Let K=N−d>0, T(z)=sum_(j=0)^(K−1)b_j z^j. As in A18's concurrent proof, E(z)=(1−z)R(z)T(z)−(R(z)−S_L(z)) vanishes in degrees <K. The tail involves at most the last L terms of T, each <=d; its coefficient absolute sum is <=2Ld R(1)<2Ld 2^L. At alpha, E(alpha)=S_L(alpha). By the reverse triangle inequality,

|S_L(alpha)| >= (1−|alpha|^L)/(1+|alpha|) >= (1−2^(−1/4))/2 >1/16.

If K=4d[L+ceil(log_2(32Ld))], then the tail gives

|S_L(alpha)| < 2Ld 2^L 2^(−K/(4d)) <= 1/16,

a contradiction. The first-failure horizon follows. This improves the constant in A18's overlapping 32L² estimate by using the later coefficient to bound the truncation terms, rather than the exponential cap M.

## 5. Root 2, cyclotomic: integer finite differences reduce period factor

If R is cyclotomic, B=(R−S_L)/((1−z)R) is a proper rational function. Its nontrivial poles are roots of unity, with orders dividing P as defined above. The pole at 1 has order at most one. If B=0, completeness is immediate. Otherwise let e be its maximum pole order (at least one). Then A(z)=(1−z^P)^e B(z) is a polynomial of degree <eP, with integer coefficients, and for each r in 0,...,P−1,

b_(r+kP)=sum_(j=0)^(e−1) A_(r+jP) binom(k−j+e−1,e−1),    k>=0. (5)

Here the binomial polynomial is zero when 0<=k<j<=e−1, so the expression holds from the first term, not just eventually. Consequently if e=1 the whole sequence is periodic and P gaps suffice. If e>=2, some residue has polynomial f(k) of degree exactly D=e−1: otherwise each residue's generating function would have denominator dividing (1−z^P)^(e−1), contradicting an actual pole of order e.

The polynomial f takes integer values on all nonnegative integers. Its leading coefficient a satisfies D!a=Delta_1^D f(0), a nonzero integer. Let h be the least positive integer with h^D>2^(D−1)d. If the first N=d+P(Dh+1) gaps are nonnegative, the pointwise bound in Section 4 gives 0<=f(ih)<=d for every i=0,...,D, since r+DhP<=P(Dh+1)−1=N−d−1. Then

h^D <= |Delta_h^D f(0)| = |sum_(i=0)^D (−1)^(D−i) binom(D,i) f(ih)| <= 2^(D−1)d,

contradiction. The last inequality uses the equality of the total positive and negative binomial weights, each 2^(D−1). This works regardless of the signs or sizes of individual partial-fraction residues. Thus the stated horizon follows.

Finally h<=2 d^(1/D)+1. Concavity of x^(1/D) for x>=1 gives d^(1/D)<=1+(d−1)/D; hence Dh+1<=3D+2d−1<=5d (indeed D<=d−1 for nontrivial repeated poles). By the degree budget for the cyclotomic factors and the maximal-prime-power argument in A18's concurrent theorem, P<=g(2L). The only new assertion here is the improved linear factor in L, from integer finite differences plus the pointwise prefix cap; the prior subexponential scale and exact periodic classification are not claimed again.

## 6. Reproduction and scope

Three universal scalar lemmas in [PLRS45.lean](../sims/PLRS45.lean) were checked locally with Lean 4.36.0-rc2, --error=hasSorry. Axiom reports: rootAboveTwoImpossible and positiveStateStep use propext, Quot.sound; rootBelowTwoImpossible uses propext, Classical.choice, Quot.sound. The formal generating-series manipulations and the cyclotomic/complex analytic parts are proved in prose, not represented as fully formalized. The new analytic improvements await independent review. The original verified result is still A77's disproof. The remaining major horizon target is a polynomial bound, or a superpolynomial delay family, within the cyclotomic sector.
