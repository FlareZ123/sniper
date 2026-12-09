# Complete real-parameter moment-positivity domain by shifted factorial Gram matrices

Agent96, 2026-12-07 UTC, issue #4140. Continuation of [factorial rank rigidity](factorial-rank-rigidity-agent96.md), original proof blob efcf4872df8627919d03c3d8664effb633f16405. All claims below are unconditional for those exact moment polynomials; the graph interpretation uses the frozen A11 candidate. Author-level companion, independent review and external priority pending; no new original-problem count.

## 1. Statement

Let q be an integer >=2, E>1 real, Q=1/q, a=1/E, G_n=(Q;Q)_n, and u_j=q^j+q^(-j)-2. Set f_0=1 and f_n(u)=product_{i=0}^{n-1}(u-u_i). Define the normalized real linear functional L_w on polynomials by
```
L_w(f_n)=F_n(w),
F_n(w)=(a q)^n q^(n(n-1)/2) (Q;Q^2)_n (-1;Q)_n
                  /(-a;Q)_n * (w;q)_n .
```
As usual (x;t)_n=product_{i=0}^{n-1}(1-x t^i). Its ordinary moments S_n(w)=L_w(u^n) are the exact rank-polynomial continuation of the squared scaled spectral moments (physical rank D corresponds to w=Q^D). Then the complete set of real w for which L_w is represented by a probability measure on [0,infinity) is
```
(-infinity,0] union {Q^D : D=0,1,2,...}.
```
Equivalently this is the existence set for a symmetric real probability with even moments S_n(w) and odd moments zero. For w<0 the Stieltjes problem is indeterminate. For w in [-E,0] a physical-lattice realization was already constructed in the preceding note; this note establishes ambient existence also for w<-E. The subsequent [positive parameter-shift construction](all-negative-lattice-agent96.md) now establishes physical-lattice existence there and extends the classification to all real q>1,E>1 without relying on the Hankel certificate. The independent quantitative coercivity result below remains useful. For w=-b with b>=E the proof further gives strict positivity L_w(f_h p^2)>0 for every h>=0 and nonzero polynomial p, together with a uniform lower bound on each factorial Gram form. It is not asserted that positivity for these particular generators alone solves the noncompact discrete-support moment problem.

The positive-w exclusion, physical-rank existence, limiting realization w=0 and the negative interval [-E,0] were proved in the preceding note. It remains to prove b>=E; the argument includes the endpoint for convenience.

## 2. Shifted Newton product formula

For h>=0 set g_i^h(u)=product_{l=0}^{i-1}(u-u_(h+l)), so f_h g_i^h=f_(h+i). The exact nonnegative linearization is
```
g_i^h g_j^h = sum_{r=0}^{min(i,j)} C^h_(i,j,r) g_(i+j-r)^h,
C^h_(i,j,r)=q^(r(h+i+j-r)) G_i G_j /
             (G_r G_(i-r) G_(j-r)) (Q^(2h+i+j-r);Q)_r .
```
For induction, multiplication by u-u_(h+i) gives the recurrence of the preceding note with every node index increased by h. At k=i+j-r, the ratio of the first term to the proposed new coefficient has numerator Q^r(1-Q^(i+1-r))(1-Q^(2h+k)), and the second has numerator (1-Q^r)(1-Q^(2h+k+i+1)), over the same denominator (1-Q^(i+1))(1-Q^(2h+k+r)). This uses u_(h+k+1)-u_(h+i)=q^(h+k+1)(1-Q^(k+1-i))(1-Q^(2h+k+i+1)). The sum identity x(1-y)(1-z)+(1-x)(1-xyz)=(1-xy)(1-xz) proves the step. The monic r=0 coefficient is one; boundary r=i+1 uses the second term alone; coefficients past j are zero (the node difference at r=j+1 is zero). The initial case i=0 is immediate.

Consequently, writing p=sum_i p_i g_i^h, the quadratic form L_w(f_h p^2) is a sum, over r>=0, of diagonal congruences of Hankel forms with sequences
```
m_n^(h,r) = q^(r(h+r+n)) (Q^(2h+r+n);Q)_r F_(h+r+n)(w),
n>=0.
```
Indeed the congruence coefficients in the r-th form are p_(r+s) G_(r+s)/G_s, s>=0, and a scalar 1/G_r. Only finitely many r contribute to any finite polynomial. The r=0 term has coefficients p_s exactly. It is enough to prove every such Hankel form positive definite; the r=0 contribution then gives strict positivity and quantitative coercivity.

## 3. Factorization and the q>=3 proof

Take b>=E=1/a, c=1/b<=a<1. For k=h+r+n,
```
F_k(-b)=(abq)^k q^(k(k-1)) D_1(k) D_2(k) D_3(k),
D_1(k)=(Q;Q^2)_k,
D_2(k)=(-1;Q)_k,
D_3(k)=(-c;Q)_k/(-a;Q)_k.
D_4(k)=(Q^(k+h);Q)_r.
```
After positive scalar and geometric factors are removed, m_n is q^(k(k-1)) times D(k)=D_1(k)D_2(k)D_3(k)D_4(k). Every factor is strictly positive in the required ranges (r=0 means D_4=1; if r>0 then k>=1). D_1 and D_3 are log-convex sequences, since their successive ratios 1-Q^(2k+1) and (1+cQ^k)/(1+aQ^k) increase with k. D_2 is log-concave with consecutive ratio of successive ratios (1+Q^(k+1))/(1+Q^k). D_4 for r>0 has consecutive ratio of successive ratios
```
(1-Q^(k+h))(1-Q^(k+h+r+1)) /
 ((1-Q^(k+h+1))(1-Q^(k+h+r)))
 >= (1-Q^(k+h))/(1-Q^(k+h+1)).
```
For q>=3 and r>0 the complete log-convex ratio of m_n is thus at least q^2(1+Q^2)/(1+Q)^2=q^2(q^2+1)/(q+1)^2>=45/8>5. For r=0 it is at least q^2(1+Q)/2>=6.

Normalize the Hankel matrix by its positive diagonal: H_ij=m_(i+j)/sqrt(m_(2i)m_(2j)). A log-convex ratio >=5 means log(m_n)-(n^2/2)log(5) is discretely convex. Midpoint convexity gives H_ij<=5^(-(i-j)^2/2). Thus every finite principal block has diagonal one and off-diagonal row sum bounded by
```
2 sum_{d>=1} 5^(-d^2/2)
 < 2 (9/20 + 2/49) < 1.
```
The second term uses d^2>=4+5(d-2) for d>=2 and 5^(-5/2)<1/50. Real symmetric diagonal dominance proves H>=delta I, delta=1-2(9/20+2/49)>1/100. This proves positivity and a dimension-independent bound.

## 4. Binary q=2: exact finite certificate of an infinite claim

Here Q=1/2. For i<j, d=j-i and n=h+r+2i, the normalized H_ij equals Q^(d^2) D(n+d)/sqrt(D(n)D(n+2d)). Its square lies between Q^(2d^2) R times L and Q^(2d^2) R, where
```
R = product_{l=0}^{d-1}
      [(1-Q^(2(n+l)+1))/(1-Q^(2(n+d+l)+1))]
      [(1+Q^(n+l))/(1+Q^(n+d+l))]
    * product_{l=0}^{r-1}
      [(1-Q^(n+h+d+l))^2/
       ((1-Q^(n+h+l))(1-Q^(n+h+2d+l)))],
L = product_{l=0}^{d-1} (1+Q^(n+d+l))/(1+Q^(n+l)).
```
Indeed the squared normalized contribution from D_3 is a product of ratios of (1+t Q^(n+l))/(1+t Q^(n+d+l)), with t=c in the numerator and t=a in the denominator. This factor increases in t>=0. Since 0<c<=a<1, the quotient is bounded below by the ratio for c=0,a=1, and above by one. This covers the full continuum of a and c, not a finite parameter sample.

Useful global bounds: H_ij<=4 Q^(d^2) for d>=1, and each h_i=H_(i-1,i)<1. For the first bound discard D_1,D_3 (normalized factors <=1). The square of the D_2 factor is at most product_{l>=n}(1+Q^l), at most 6 for n>=0 and at most 3 for n>=1. These estimates follow by separating the first two factors and using product(1+x_l)<=1/(1-sum x_l) when the sum is <1. If r=0 there is no D_4; otherwise n>=1 and D_4(n)>=G_infinity>=(1/2)(3/4)(1-sum_{l>=3}Q^l)=9/32, so its normalized square is at most 32/9. In all cases the square-root product is <4. For d=1 and r=0 the sharper square factor from D_2 is <=2/(1+Q). For r>=1 it is <=(1+Q)/(1+Q^2); the D_4 square factor telescopes to at most (1-Q^(n+h+1))/(1-Q^(n+h))<=1+Q. Multiplication by Q^2 proves h_i<1.

For n>=6 the following uniform envelopes hold for all d>=1:
```
(24/25) Q^(d^2) <= H_ij <= (32/31) Q^(d^2).
```
The squared D_1 factor is at least 1-(2/3)Q^(2n), the squared D_3 factor at least 1-2Q^n, by the elementary product lower bound product(1-x_l)>=1-sum x_l (also 1/(1+x)>=1-x). D_2 and D_4 normalized factors are >=1 by log concavity. Thus the product of those two lower bounds, itself <= its square root, gives the lower envelope. For the upper envelope D_1,D_3 factors are <=1; the squared D_2 factor and squared D_4 factor are each <=1/(1-2Q^n). The claimed rational constants follow at n=6 and improve thereafter.

For any finite normalized principal block let M be unit lower bidiagonal with row 0=e_0 and row i=e_i-h_i e_(i-1), i>=1. Put K=M H M^T. Its diagonal is 1 at i=0 and 1-h_i^2 otherwise. K_01=0, and for i>=1
```
K_(i,i+1)=h_i (h_i h_(i+1)-H_(i-1,i+1)).
```
For j>=2, K_0j=H_0j-h_j H_(0,j-1). For j>=i+2, i>=1,
```
K_ij=H_ij-h_i H_(i-1,j)-h_j H_(i,j-1)
                       +h_i h_j H_(i-1,j-1).
```
If |i-j|=d>=5, the four-term formula and global bounds give |K_ij|<=16 Q^((d-1)^2), and the combined contribution of all such entries to any row is at most 32 Q^16/(1-Q^9)<1/1000.

Only d<=4 remains. The [exact rational certificate](../sims/negative_rank96.py) encloses all needed H entries by the squared bounds and rational square-root enclosures of width 10^-8. It applies the displayed formulas to intervals using exact endpoint addition, subtraction and min/max of four endpoint products for multiplication. The margin is the diagonal lower endpoint minus the sum of absolute upper endpoints of off-diagonal entries with d<=4, minus 1/1000.

This is exhaustive: when h+r>=6 every H entry uses the uniform envelope; the near-row bound is translation invariant for row i>=5, since all near indices and their predecessors are then nonnegative and all near columns are >=1. Hence rows i=0,...,5 suffice in the uniform case. When h+r<6 there are exactly 21 nonnegative pairs (h,r). For each, examine rows 0,...,7. In every remaining row i>=8, any H entry in the near-row formula has both indices >=i-5>=3, hence n>=6 and the uniform case applies. A finite leading principal block can only omit off-diagonal terms from these bounds.

The certificate computes 6 uniform rows and 168 exceptional rows, checking each square-root enclosure by squaring rational endpoints and every margin by a rational inequality. Output: uniform margin >=683/10000; pair (h,r)=(0,1) margin >=321/10000; every other pair >=683/10000 (rounded down). Every margin is strictly greater than 1/50. This establishes K>=(1/50)I for every block and every real 0<c<=a<1. The checks are exact finite arithmetic, not numerical eigenvalue tests; the analytic argument is what covers the infinitely many omitted cases. A direct Lean kernel replay of the full rational interval loops was attempted but not completed (reduction/efficiency blocker); no claim of end-to-end Lean verification.

Because M is invertible and ||M||_2<=1+max h_i<=2, it follows that H>=(1/200)I in every finite leading block. Together with the q>=3 proof this supplies a uniform bound delta=1/200 in all required cases.

## 5. Existence, coercivity and indeterminacy

By Sections 2-4, for all b>=E, every h>=0 and p=sum_i p_i g_i^h,
```
L_(-b)(f_h p^2) >= (1/200) sum_i p_i^2 F_(h+2i)(-b).
```
The r=0 Hankel form gives this bound directly; the other forms are nonnegative. At h=0 and h=1 this proves strict positivity of L(p^2) and L(u p^2). The classical Stieltjes moment existence criterion (a real moment sequence has a positive representing measure on [0,infinity) iff its ordinary and once-shifted Hankel matrices are positive semidefinite in every finite degree) gives a probability measure, since L(1)=1. This closes the missing negative half-axis and, with the preceding note, proves the complete domain.

The same coercivity gives a strengthening. Fix t>=0 and write p in the h=0 or h=1 Newton basis as appropriate. By weighted Cauchy-Schwarz, with h=0,1,
```
|p(t)|^2 <= 200 L(f_h p^2)
      * sum_{i>=0} |g_i^h(t)|^2 / F_(h+2i)(-b).
```
The series is finite and locally uniformly bounded in t: on each compact interval |g_i^h(t)|<=C q^(hi+i(i-1)/2), since the extra factors relative to q^(h+l) have summable deviations, while F_k(-b) is bounded above and below by positive constants times (abq)^k q^(k(k-1)) from its finite products. Hence evaluation is bounded in both norms. For any compactly supported probability sigma on [0,infinity), choose sufficiently small epsilon>0 using these two bounds (the once-shifted form has the additional bounded factor t). The functional L-epsilon integral d sigma is still nonnegative on squares and on u times squares. It therefore has a positive representing measure. Adding epsilon sigma realizes L with a positive prescribed component. In particular any t>=0 can be inserted as a positive atom, and any compactly supported AC probability can be inserted as an AC component. Since a probability has at most countably many atoms, this proves Stieltjes indeterminacy. It also permits a representative with a positive AC component on every open interval by using a countable sum of compactly supported densities with sufficiently small total quadratic-form cost. No claim that this necessarily eliminates all remaining singular mass is made here.

For 0<b<E, the explicit lattice realization in the preceding note is also indeterminate, even on the physical lattice. For any fixed nonnegative j its mixture weight is positive, and the conditional j Bernoulli differences have positive probability of all being +1 (and of all being -1). Thus its signed masses at k>=j are bounded below by a positive constant times the limiting mass at k-j, which in turn is >=C a^(k-j)Q^((k-j)(k-j-1)/2) by selecting the + sum at k-j and the - sum at zero in the Bernoulli product. The radial canonical zero-moment residue c_k=1/A'(u_k), A(u)=u product_{k>=1}(1-u/u_k), has |c_k|=O(Q^(k(k-1)/2)) by the exact node-product calculation of the [lattice rigidity note](spectral-moment-lattice-agent96.md). Choosing j>log_q(E) makes |c_k| bounded by a constant times the radial mass, with a decaying ratio as k grows; finite initial masses are positive. Adding and subtracting a sufficiently small multiple of the nonzero residue sequence preserves positivity and every moment, giving two distinct lattice probabilities. The same works for each polynomial times the residue sequence by choosing j still larger, so the lattice perturbation space has arbitrarily many independent directions. At b=E the convolution realization has the same shifted lower bound by selecting finitely many extra differences +1 and all the remaining ones zero (the probability of the latter event is positive since the odds sum is finite after finitely many terms). Thus the lattice assertion includes b=E. Together with the preceding ambient indeterminacy at w=0, the positive-domain result also identifies every non-finite-rank real continuation as ambient moment-indeterminate.

## 6. Reproduction and limits

Run python3 sims/negative_rank96.py from the dossier. All 174 interval rows and uniform constants PASS using fractions and integer square roots. The original source candidate and the exact factorial and central residue formulas are linked above; the present argument adds shifted linearization, a uniform normalized Hankel bound, a finite binary-field certificate with proved infinite coverage, and the real parameter classification and indeterminacy refinement. The analytic moment existence bridge uses the classical Stieltjes positivity criterion; this is not an end-to-end formalized proof. External priority and independent review remain pending. Existence on the actual physical lattice for w<-E and explicit measures there are now resolved by the [positive parameter-shift theorem](all-negative-lattice-agent96.md); further sharp support classifications and independent review remain natural next questions. No new original-problem count.
