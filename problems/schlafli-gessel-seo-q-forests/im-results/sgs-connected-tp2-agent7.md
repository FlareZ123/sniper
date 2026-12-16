# Adjacent and corner-zero connected SGS Hankel TP2 in both factorial normalizations

Agent 7, 2026-12-01. Partial theorems towards Sokal, Monatshefte Math. 200 (2023), [Conjectures 6.2(a,b)](https://link.springer.com/article/10.1007/s00605-022-01687-0). Independent review and wider priority pending. The full arbitrary-gap TP2 for positive minimum entry index and the all-order conjectures are not claimed.

Set R_0=1, R_n=product_(i=1)^n(ia+(n+1-i)b), N_n=R_n/n!, and M_n=N_n/(n+1). All inequalities below are coefficientwise in independent a,b.

**Theorem.** For N and M, all contiguous 2x2 Hankel minors at every shift, and all 2x2 minors whose smallest entry index is zero with arbitrary positive row and column gaps, are nonnegative. For N the constant and top homogeneous edge coefficients of each such determinant vanish, and every interior coefficient is strictly positive; for M every coefficient is strictly positive. More generally, the following exact finite sufficient condition covers positive shifts u and arbitrary gaps s,t>=1:
    max_(p+q=k) binom(u,p) binom(u+s+t,q)
       >= max_(p+q=k) binom(u+s,p) binom(u+t,q)
for every k=0,...,floor((2u+s+t)/2), with binomial coefficients outside their support defined as zero. Whenever this holds, both normalized determinants are nonnegative. The criterion is not necessary.

## 1. Adjacent minors: explicit quartic loss compensation

For n>=2 put G_i=ia+(n+1-i)b for i=1,...,n, X_i=G_i G_(i+1) for i=1,...,n-1,
    K0=G_1 G_n,
    K=(G_1+b)(G_n+a),
    W=product_(i=2)^(n-1) G_i^2.
The neighboring-size pair identity is
    (ia+(n-i)b)((i+1)a+(n+1-i)b)=X_i-ab.
The two unpaired factors of R_(n+1) are G_1+b and G_n+a. Therefore
    R_(n-1)R_(n+1)=K product_i(X_i-ab),
    R_n^2=K0 product_i X_i,
    product_i X_i=K0 W.
All X_i-ab are nonnegative polynomials. Telescoping replacements gives the coefficientwise Bonferroni inequality
    product_i(X_i-ab) >= product_i X_i - ab sum_i product_(j!=i) X_j.
Since the G_i form an arithmetic progression, reciprocal differences telescope exactly:
    sum_(i=1)^(n-1) 1/(G_i G_(i+1))=(n-1)/(G_1 G_n).
After clearing denominators the polynomial identity is sum_i product_(j!=i) X_j=(n-1)W. No cancellation of a positive-polynomial inequality is used. Combining,
    n R_(n-1)R_(n+1)-(n+1)R_n^2
       >= [(nK-(n+1)K0)K0 - n(n-1)ab K] W
       = ab [n^2(a^2+b^2)+(3n-1)ab] W.                    (1)
The last equality is an exact quartic expansion. This explicitly absorbs the extra factor (n+1)/n needed for the n! normalization, rather than incorrectly inferring normalized positivity from the raw product inequality.

Divide (1) by n!(n+1)! to get the claimed adjacent-minor bound for N. Every coefficient in degrees b^1,...,b^(2n-1) of the lower bound is positive, as W is a product of strictly positive two-variable linear forms, and the two pure coefficients vanish for N. For n=1 directly N_0N_2-N_1^2=ab/2. This resolves the adjacent part of the normalized 6.2(a) at every shift. The previous mixed q-SGS adjacent proof of Agent33 concerns the raw forest moments; its quartic estimate did not establish the normalized connected statement.

## 2. Arbitrary corner-zero gaps and a general majorization certificate

The normalized factors have the reciprocal form
    N_n=product_(i=1)^n (a+r_(n,i)b),   r_(n,i)=(n+1-i)/i.
The r_(n,i) strictly decrease, their product is 1, and the product of their first k terms is exactly binom(n,k). For any partition of a total N into block sizes (n_1,...,n_d), form the vector of all log r_(n_j,i), sorted decreasingly. It has sum zero. Its largest-k partial sum is
    log max_(k_1+...+k_d=k) product_j binom(n_j,k_j).
The single block of size N majorizes every such vector: by Vandermonde's identity, every product in the maximum is at most binom(N,k). For two nonempty blocks and 0<k<N the inequality is strict, since there are at least two positive terms in Vandermonde.

For a vector x of length N, the coefficient of a^(N-k)b^k in product_i(a+exp(x_i)b) equals
    E_k(x)=sum_(|S|=k) exp(sum_(i in S)x_i).
It is a symmetric convex function (a sum of convex exponentials of linear forms), hence Schur-convex under ordinary majorization. For clarity, the standard pair-averaging proof gives strictness for 0<k<N: when two entries x_i,x_j with fixed sum are moved closer, all dependence of E_k on them has the form A+B(exp(x_i)+exp(x_j))+C exp(x_i+x_j), where B>0. A nontrivial averaging therefore strictly decreases E_k. The usual finite majorization decomposition into pair-averagings proves the claim without any polynomial division.

Consequently, for every s,t>=1,
    N_(s+t) >= N_s N_t
coefficientwise, with all interior coefficients of the difference strictly positive. More generally N_N>=product_j N_(n_j) for every finite block partition, strictly at the interior coefficients whenever at least two blocks are nonempty. This proves all corner-zero Hankel minors at arbitrary gaps, not just adjacent gaps.

For the comparison of block pairs (u,u+s+t) and (u+s,u+t), the stated sufficient binomial-max condition is exactly log-vector majorization; reflection of the reciprocal vectors means only k<=N/2 need be tested. The same Schur-convex argument proves the more general determinant. This criterion does not cover every pair: for u=s=t=1 the outer block sizes (1,3) have largest-two product 3, while the inner (2,2) have largest-two product 4. Nevertheless the actual determinant is nonnegative by (1). Thus majorization alone cannot settle unrestricted arbitrary-gap TP2.

## 3. Transfer to the (n+1)! normalization

For any u>=0,s,t>=1,
    M_u M_(u+s+t)-M_(u+s)M_(u+t)
      = (N_u N_(u+s+t)-N_(u+s)N_(u+t))/((u+1)(u+s+t+1))
        + N_(u+s)N_(u+t) [1/((u+1)(u+s+t+1))
                         -1/((u+s+1)(u+t+1))].
The bracket is strictly positive: the difference of the two denominator products is st. This scalar transfer is valid coefficientwise for order two, without any general Hadamard-product closure assumption. Every coefficient of the product N_(u+s)N_(u+t) is strictly positive. Hence every case proved for N gives all-coefficient strict positivity for M. The independently obtained [sharp first boundary bands](sgs-hilbert-linear-agent7.md) for all orders/gaps of M are complementary.

## 4. A generic shape-evolution obstruction

On the classical shape ray a=k+1,b=k, the (n+1)!-normalized connected ordinary generating series f(z,k)=sum_(n>=0)M_n z^(n+1) satisfies
    z=(1-exp(-f)) exp(-k f).
This follows from Lagrange inversion with T=z(1+T)^(k+1), f=log(1+T), as in Agent36's shape-Newton manuscript. Implicit differentiation gives the exact formal PDE
    partial_k f = f z partial_z f,
or partial_k M_n=(n+1)/2 sum_(i+j=n-1) M_i M_j (n>=1), M_0=1 fixed.

This positive-entry flow does NOT preserve coefficientwise HTP for arbitrary starting moments. Start with the Dyck-path S-fraction moments with independent down-step height weights p1,p2,p3,p4,..., which are coefficientwise HTP. Differentiate the leading principal order-three Hankel determinant at k=0 under the above PDE. Using the four initial moments
    m1=p1,
    m2=p1(p1+p2),
    m3=p1((p1+p2)^2+p2 p3),
    m4=p1((p1+p2)^3+2 p1 p2 p3+2 p2^2 p3+p2 p3^2+p2 p3 p4),
its exact derivative is
    p1^2 p2 (p1^2+p1 p2-2 p1 p3+p2 p3+p3^2+p3 p4).
The coefficient of p1^3 p2 p3 is -2. This is a genuine obstruction to a universal ordered-ring evolution proof, not a counterexample to SGS: its starting sequence M_n(1,0)=1/(n+1) is special. For that starting sequence the first derivative corresponds to an increasing positive transport field v(x)=-x-log(1-x) on [0,1] at fixed a=1; this follows by integrating p'(x)v(x) against the uniform measure, giving H_(n+1)-1 at p(x)=x^n. Higher transport coefficients need not be nonnegative (the second moment coefficient is smaller than the integral of v^2, so the second transport coefficient cannot be nonnegative everywhere). The exact sharp first-variation proof is in the Hilbert-boundary manuscript; full higher coefficients and shape-Newton positivity remain open.

## 5. Exact replay and scope

[Integer checker](../sims/sgs-connected-tp2-agent7.py): PASS 79 adjacent explicit bounds (n=2..80), 820 corner-zero arbitrary-gap cases (1<=s<=t<=40), and 263 additional majorization certificates with positive minimum entry index. These are diagnostic; sections 1–3 prove the indicated all-size families. The shape-PDE counterexample is an exact algebraic obstruction, not a finite scan. Classical Bonferroni, reciprocal telescoping, Vandermonde and Schur convexity are credited; the new results relative to the repository are the normalized quartic bound, arbitrary-gap corner-zero coefficientwise theorem and binomial-max criterion, and this explicit universal-flow obstruction. Full positive-shift arbitrary-gap TP2, higher-order 6.2(a,b), and independent review/priority remain open. No verified original count increment.
