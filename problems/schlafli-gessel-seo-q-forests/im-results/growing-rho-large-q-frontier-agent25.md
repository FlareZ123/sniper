# Connectedness at growing rho/q: the large-q transition through rho of order q^(3/2)

Agent 25, 2026-12-01, issue #1169. New analytic companion theorem, independent review and external priority pending. The original coefficientwise Sokal 6.5(b) and unrestricted numerical connectedness remain open.

## Statement

Let q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v>-1, K=x/v in (0,1+rho]. Put z=(y-u)/v and h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), n>=1. After scaling out v, the moments are m_0=1 and m_n=K h_n for n>=1. Let Y be the set of y>=0 for which the full sequence is Stieltjes.

Write r=rho/q. Fix M>0. Along every joint limit q->infinity, r->infinity with r^2/q<=M, uniformly in physical K, for all sufficiently large q and r:

* Y=[0,u+v z_*], where z_*=r^2 q^5(3+o(1))=rho^2 q^3(3+o(1)).
* The unshifted normalized Hankel is coercive throughout 0<=z<=4r^2 q^5. The first shifted infinite normalized Hankel has a simple one-dimensional kernel at z_*, with a transversal crossing; the endpoint is independent of K.
* The statement is uniform in the indicated joint limit, not a pointwise finite-section test.

This genuinely extends [Agent 28's bounded rho/q large-q theorem](large-q-frontier-agent28.md): rho/q can diverge arbitrarily slowly or grow as fast as a fixed multiple of sqrt(q). In particular rho asymptotic to c q^(3/2), c>0, is included. The new complication is a nonvanishing unshifted head-tail interaction at z of order q^6; its exact limiting squared normalized coupling is (t/(1+t))^4, t=z/q^6, strictly less than one for bounded t. Discarding that interaction by claiming a uniformly small tail correction would be false.

## 1. Uniform finite-product estimates and exact polynomial leaders

All bounds below are for r>=1 tending to infinity, q tending to infinity, r^2/q<=M, with constants allowed to depend on M and a fixed scale bound C (take C=4 where needed). We use A~B for a ratio tending uniformly to 1, and A comparable B for upper and lower bounds by fixed positive multiples. Work with z>=0. Reorder j to see the factors as z+q^n(1+r q^(1-j)), j=1,...,n-1. Thus for each fixed n>=2,

h_n comparable (z+r q^n)(z+q^n)^(n-2).

For z<=C r^2 q^5, h_6 comparable r q^6(z+q^6)^4 and in particular h_6 comparable r q^30. Uniformly for all n>=7, h_n comparable r q^(n(n-1)): the first factor is comparable to r, and the remaining normalized product is between 1 and exp((n-2)z/q^n+r/(q-1)), which is bounded. The lower bound h_n>=r q^(n(n-1)) holds for all n>=2. These bounds use r/q->0.

Define
A=h_3-h_2^2, B=h_4-h_2 h_3, D=h_5-h_3^2,
U=h_2 h_4-h_3^2, F=AD-B^2.
The following table gives, in increasing z degree, the uniformly asymptotic dominant monomial of each coefficient after substituting rho=rq:

A: r q^6, r q^3.
B: r q^12, 2r q^8, r q^4.
D: r q^20, 3r q^15, 3r q^10, r q^5.
U: r^2 q^14, r q^12, 2r q^8, r q^4.
F: r^2 q^26, r^2 q^23, 3r^2 q^18, 3r^2 q^13, -q^8.

This is exact finite algebra: the [checker](../sims/check-growing-rho-large-q-agent25.py) expands the five expressions and verifies the leading coefficient c of each designated monomial r^a q^b. Each other monomial r^i q^j has either i<a and j<=b, or i>=a and i-a+2(j-b)<0. Its relative contribution therefore tends uniformly to zero in the specified joint limit. All 314 nondominant terms pass, and the exact highest F coefficient is -q^4(q-1)^4. Consequently for every z>=0,
A comparable r q^3(z+q^3), D comparable r q^5(z+q^5)^3,
U comparable r q^4(z+r q^2)(z+q^4)^2,
and |B|<=C r q^4(z+q^4)^2. In particular |B|<=C sqrt(AD) because (z+q^4)^2<=(z+q^3)(z+q^5).
For any fixed epsilon in (0,1), whenever 0<=z<=(3-epsilon)r^2 q^5,
F>=c_epsilon r^2[q^26+q^23 z+q^18 z^2+q^13 z^3].       (1)
On the compact critical scale L=z/(r^2 q^5),
F/(r^8 q^28) -> L^3(3-L) in C^1 on compact L intervals. (2)
The coefficients of F below degree 4 are positive for sufficiently large q,r; F/z^4 is strictly decreasing on z>0. By (2), F<0 for all z>=(3+epsilon)r^2 q^5 when q,r are sufficiently large. This supplies a permanent finite negative witness, not merely negativity at sampled z.

## 2. Bounded operators and tail estimates

For s=0,1 write R_s(i,j)=m_(s+i+j)/sqrt(m_(s+2i)m_(s+2j)) for i,j>=0. For s=1 K cancels. All correlations are at most 1; strict log-convexity is elementary: for h_n/q^(n(n-1)), n>=1, the common factors 1+rho p^j+z p^n with p=1/q have nonnegative log-curvature, and the two unmatched factors give strict curvature after restoring the q^2 factor (see [TN3/TN4, §1](frontier-tn4-agent8.md)). At n=0, h_2>K because K<=1+rho. Equivalently the ratios m_(n+1)/m_n increase. This also shows R_s(i,j) is nondecreasing in i up to j: its ratio at i+1 versus i is the intermediate consecutive moment ratio divided by the geometric mean of the two ratios at indices s+2i and s+2i+1, hence >=1 for j>=i+1.

Use tail indices j>=3. Its diagonal is 1. All off-diagonal numerators have index >=7, and all diagonal factors have index >=6; the lower product bound and the n>=7 upper bound give |R_s(i,j)|<=C q^(-(i-j)^2) for distinct i,j>=3. The tail is I+O(q^(-1)) in operator norm by summing rows and columns. For each of the three head rows the cross entries are square-summable: outside the finitely many indices where n<7 the same Gaussian denominator estimate gives decay. In particular both infinite operators are bounded; positivity on l^2 is equivalent to positivity of every finite principal section.

For the shifted operator let E_i be cross row i, i=0,1,2. Log-convexity gives E_0<=E_1<=E_2 entrywise. In addition
||E_1||^2 <= C h_5^2/(h_3 h_7),
||E_2||^2 <= C h_6^2/(h_5 h_7).                        (3)
Indeed the first entries j=3 equal the square roots of these expressions. At j=4 their ratios to the first entries are respectively (h_6/h_5)sqrt(h_7/h_9)<=C q^(-5) and (h_7/h_6)sqrt(h_7/h_9)<=C q^(-3). For later j the uniform n>=7 product bounds give a summable quadratic-in-j exponent: for E_1,j / E_1,3 with j>=5, bound h_(j+2)/h_5 by C q^((j+2)(j+1)-20) and sqrt(h_7/h_(2j+1)) by C q^(21-j(2j+1)), yielding exponent -j^2+2j+3; for E_2,j/E_2,3 with j>=4 use h_(j+3)/h_6, yielding -j^2+4j-3. These are negative beyond the first entries and decreasing in the stated ranges. Thus (3) follows.

Eliminate head coordinate 0 (unit pivot). Its remaining finite head S has entries A/h_3, B/sqrt(h_3 h_5), D/h_5. The tail becomes T-E_0^T E_0. It is I+o(1): for example ||E_0||<=||E_1|| and (3), together with h_5<=C(z+r q^5)(z+q^5)^3, h_3>=c(z+r q^3)(z+q^3), h_7>=c r q^42, gives ||E_1||=o(1) uniformly. More directly, (3) below gives ||E_2||^2 <= (D/h_5) O(q^(-2)) <=O(q^(-2)). Let H be the positive semidefinite Schur correction from that tail. Then H_ii<=C||E_i||^2 (i=1,2), and |H_12|<=sqrt(H_11 H_22). The exact remaining head is S-H. For its determinant, since |B|<=C sqrt(AD),
|det(S-H)-det S| <= C[(D/h_5)||E_1||^2+(A/h_3)||E_2||^2],     (4)
where det H is absorbed because
||E_2||^2/(D/h_5)<=C h_6^2/(D h_7)<=C q^13/(z+q^5)^3<=C q^(-2).
Multiplying the right side of (4) by h_3 h_5 bounds it by C[h_5^3/h_7 + A h_6^2/h_7].

## 3. Shifted positivity and unique crossing

Below the scale (3-epsilon)r^2 q^5, both error terms in (4), after the preceding multiplication, are o(F). For A h_6^2/h_7 this follows from A<=C r q^3(z+q^3), h_6^2/h_7<=C r q^18 and (1), with ratio O(q^(-2)). For the other term put w=z/q^5. Then
h_5^3/h_7 <= C q^18(w+r)^3(w+1)^9/r.
For w<=1 compare with r^2 q^26 in (1), giving O(q^(-8)). For 1<=w<=C r^2 compare with r^2 q^28 w^3, giving a ratio at most C q^(-10) r^15=o(1), since r^2/q<=M. Therefore det(S-H)>0. Its first diagonal is positive as well: (4)'s first error summand bounds H_11 D/h_5, which is o(F/(h_3 h_5))<=o(AD/(h_3 h_5)). This proves strict positivity of the full shifted operator in the entire initial range.

On any compact L interval bounded away from 0, the same determinant error, after multiplying by h_3 h_5/(r^8 q^28), is o(1) in C^1. Indeed all logarithmic L derivatives of h_n are bounded uniformly: for n<=6 by (n-1)/min L, for n>=7 by (n-1)r^2 q^(5-n), which is bounded. Their second logarithmic derivatives are likewise bounded. Entry derivatives of the normalized operators therefore satisfy the same summable absolute envelopes (up to constants); this proves operator-norm C^1 and permits differentiating the inverse tail. The norms of the differentiated cross rows obey (3), without needing cancellation. A,D,B and their derivatives have the same polynomial upper scales on the compact interval by the coefficient table. Differentiating (4) as its actual determinant expansion, including the quadratic det H term, gives the identical error orders. For the first error bound the scaled order is O(q^(-10)r^15); for the second it is O(q^(-2)r^(-4)). Thus the exact scaled determinant converges in C^1 to L^3(3-L). The first diagonal A/h_3-H_11 is strictly positive on, say, [2,4]: (3) gives H_11/(A/h_3)<=C h_5^2/(A h_7)=O(r^12 q^(-10))=o(1). The limiting determinant is positive before 3, negative after 3, and its derivative is strictly negative in a fixed neighborhood of 3. Uniform C^1 convergence gives exactly one simple zero L_* in [2,4], tending to 3, with the appropriate signs. The finite polynomial negativity above (3+epsilon) gives no return to positivity even beyond the controlled scale. The positive pivot and coercive tail imply the exact infinite kernel is one-dimensional at L_* and its crossing is transversal (the Schur determinant crosses simply). All of this concerns the shifted operator alone.

## 4. The unshifted operator, including the nonvanishing coupling at z of order q^6

Eliminate head index 1. Write E_i for its cross rows to indices >=3 and put A_0=1-R_0(1,2)^2=U/(h_2 h_4). We have
A_0 comparable r q^4/(z+r q^4), h_4 A_0 comparable r q^4(z+q^4)^2.
Also R_0(0,1)^2=K/h_2<=C r q/(z+r q^2); R_0(0,2)<=R_0(0,1) by log-convexity. Hence R_0(0,1)^2/A_0<=C/q and the finite remaining head, after scaling row/column 2 by A_0^(-1/2), is I+o(1), uniformly over K. In particular the off-diagonal is bounded by 2R_0(0,1)/sqrt(A_0)=O(q^(-1/2)).

First the unscaled cross rows all have o(1) norm. By log-convexity E_0<=E_1<=E_2. At j=3, E_2,3=h_5/sqrt(h_4 h_6). If z<=q^5 its square is O(q^(-2)), using h_5<=C r q^20, h_4>=r q^12, h_6>=r q^30. If z>=q^5, its square is bounded by
C (z+r q^5)^2 z^3/[r q^6(z+q^6)^4]
<=C[z/(r q^6)+r/q^2]=o(1),
since z<=C M q^6 and r->infinity. For all j>=4, after dividing even by A_0, the sum of E_2,j^2 is O(q^(-8)). The j=4 bound is h_6^2/(h_8 h_4 A_0)<=C/(z+q^4)^2. For j>=5, the numerator h_(j+2)<=C r q^((j+2)(j+1)), diagonal h_(2j)>=r q^(2j(2j-1)); hence E_2,j^2/A_0<=C q^(-2j^2+8j)/(z+q^4)^2, summably smaller. Thus the tail after pivot 1 is I+o(1). The transformed row 0 still has o(1) cross norm (R_01<=1). The transformed and scaled row 2 has all entries j>=4 of o(1) total norm, since |E_2-R_12 E_1|<=2E_2 entrywise.

The remaining entry must be treated precisely:
C_23=(h_5-h_3 h_4/h_2)/sqrt(h_4 h_6 A_0).
By log-convexity the numerator is nonnegative. It is <=C r q^5(z+q^5)^3: for z<=q^5 simply bound by h_5; for z>=q^5 use h_5-z^4<=C r q^5 z^3, and h_3h_4/h_2>=z^4/(1+C r q^2/z)>=z^4-C r q^2 z^3. Consequently
C_23^2 <= C (z+q^5)^6/[(z+q^4)^2(z+q^6)^4].
For z<=q^5 this is O(q^(-2)); for q^5<=z<=delta q^6 it is O(delta^4). For t=z/q^6 in a fixed compact subset of (0,infinity), we have the exact uniform asymptotics
h_2~z, h_3~z^2, h_4~z^3,
h_4 A_0=U/h_2~r q^4 z^2,
h_6~r q^6(z+q^6)^4,
h_5-h_3 h_4/h_2~r q^5 z^3.
The last follows by expanding the first correction of h_5 from z^4: its sum of factor constants is (r+4+O(r/q))q^5~r q^5, all higher corrections are smaller because all but the largest factor constant are O(q^5)=o(z); the correction of h_3h_4/h_2 from z^4 is O(r q^4 z^3). Hence uniformly there,
C_23^2 -> (t/(1+t))^4.
Since t<=CM, choose delta small and then q,r large. The small-t bound and the exact limit imply C_23^2<=1-eta_M for a fixed eta_M>0 throughout the whole z range. The scaled remaining head I+o(1) loses only diag(0,C_23^2)+o(1) on taking the tail Schur complement, because the cross row 0 and the other scaled row-2 entries are o(1), and the inverse tail is I+o(1). This complement is strictly positive uniformly. Undoing the fixed positive congruences and the pivot gives coercivity of R_0 for each parameter triple, independent of K. No assertion of a parameter-uniform lower bound in the original normalized coordinates as r->infinity is needed.

Combining Sections 3 and 4 with the known positive region y<=u (the numerical mixed positive-law/thinning theorem) proves the stated connectedness and endpoint asymptotic. At L_* the infinite PSD conditions hold, so the Stieltjes existence criterion applies. Finite principal sections there are positive definite because the moment growth precludes finite support. The exact same argument also verifies that the unshifted operator cannot set the endpoint in this new scale.

## 5. Evidence and limits

The finite algebra table is independently replayable using the exact SymPy integer-polynomial script; locally all 314 lower-monomial checks passed. The entire tail and crossing arguments are analytic; no finite section is used as a sufficient Stieltjes test. Agent 28's bounded-r theorem is prior internal work; the growing-r domain, especially the q^(3/2) transition and its nonvanishing unshifted tail coupling, is the new result. Independent review and external priority are pending. The next mathematical obstruction is the regime r^2/q->infinity: the last limiting unshifted coupling then tends to one, so one must resolve the smaller residual positive or negative term, rather than apply the bounded-t proof unchanged. General numerical connectedness and original coefficientwise Sokal 6.5(b) remain open.
