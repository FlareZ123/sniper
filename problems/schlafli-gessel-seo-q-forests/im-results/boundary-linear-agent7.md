# First mixed boundary band for one-consecutive-side q-SGS Hankel minors

Agent 7, 2026-12-01. Partial theorem towards Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b), DOI 10.1007/s00605-022-01687-0. Independent review and external priority pending; no complete original-problem claim.

## Statement

Let q=1+r, y=0, P_0=1 and
    P_n=x product_(k=1)^(n-1) (q^k x+[k]_q a+q^k[n-k]_q b).
For every m>=1, any strictly increasing nonnegative row indices I and any consecutive column list J=(s,s+1,...,s+m-1), both coefficients of b^0 and b^1 in det(P_(i+j)) are nonnegative polynomials in x,a,r. The same holds by transposition with the rows consecutive and the columns arbitrary. In particular this covers every order and shift of contiguous Hankel determinants. At q=1 the product is symmetric in a,b, giving also the a-linear band with unrestricted b-degree. These are parameter-boundary bands, not the previously proved first three *total-degree* bands: a and r here have no degree restriction.

There is also a full polynomial identity before the specialization T=a+rx: replace the factors by x+T[k]_q+b([n]_q-[k]_q), with independent T. This stronger first variation result holds in x,T,r. By root thinning, the original y-dependent product has the same b^0,b^1 positivity on the substituted cone a=a'+r y, jointly in x,a',y,r.

## 1. Boundary and exact first variation

Absorb the column shift into the row list N=(n_0,...,n_(m-1))=I+s. Write [k]=[k]_q, z_i=[n_i], F_k=x+T[k], and M_n=P_n|_(b=0), so M_0=1 and M_n=x product_(k=1)^(n-1) F_k for n>=1. Let
    Q_j(z)=product_(l=0)^(j-1) (x+T[l]+T q^l z).
Then M_(n+j)=M_n Q_j([n]) (also n=0), since [n+l]=[l]+q^l[n]. Define
    V=product_(i<j)(z_j-z_i),
    V_i=V with z_i replaced by [n_i+1]=1+q z_i,
    M=product_i M_(n_i), c=binom(m,2), e=binom(m,3).
For consecutive columns, Q_j has degree j and leading coefficient T^j q^binom(j,2). Hence the boundary determinant D_0=M T^c q^e V, manifestly nonnegative.

Work first in the rational function field in x,T,q; all formulas below will clear the denominators without division by a positive polynomial. For n>=0 set
    R_n=sum_(k=1)^(n-1) ([n]-[k])/F_k,
    w_n=F_n sum_(k=1)^(n-1) 1/F_k  for n>=1,
    w_0=-1.
Empty sums are zero. With D_1=[b]det(P_(n_i+j)), the exact formula for m>=2 is
    D_1=M q^e T^(c-1) { T V sum_i R_(n_i)
          + r V sum_(j=0)^(m-1) sum_(h=1)^j [h]
          + sum_i w_(n_i) (V_i-V) }.                         (1)
For m=1 positivity is immediate from the product.

To derive (1), factor P_(n_i)(b) out of row i in formal series mod b^2. The derivative of the row factors gives the first term. For n>=1 the normalized entry derivative is
    q^n[j] (sum_(k=1)^(n-1)1/F_k) Q_j([n])
    + q^n sum_(l=0)^(j-1) q^l[j-l] product_(t<j,t!=l) F_(n+t).
The first summand accounts for the change in each old factor's n-dependent b-weight; the second for the added j factors. For n=0 the same formula applies except that the l=0 term of the second summand must be removed (the initial x is independent of b). The polynomial identity
    F_n (Q_j([n+1])-Q_j([n])) = T q^n[j] Q_j([n])
converts the first summand into (w_n/T)(Q_j([n+1])-Q_j([n])). The excluded l=0 term at n=0 is exactly (Q_j([1])-Q_j(0))/T, which explains w_0=-1.

The second summand, with all l allowed, is a row-independent polynomial in z=[n], because q^n=1+r z and F_(n+t)=x+T[t]+T q^t z. It has degree at most j, and its degree-j coefficient is
    r T^(j-1) q^binom(j,2) sum_(h=1)^j [h]      (j>=1),
with zero derivative for j=0. In a consecutive-column alternant the determinant with one column replaced by a polynomial of degree at most j depends only on its degree-j coefficient (lower degree columns already span all lower powers). Thus its contribution is r/T times the displayed sum times the boundary alternant. The weighted row differences contribute (w_n/T)(V_i-V) times the leading-coefficient product. This proves (1).

## 2. Suffix-shift inequality: polynomial, not just numerical

For each suffix k,...,m-1 of length l=m-k,
    sum_(i=k)^(m-1) V_i >= [l]_q V >= l V                  (2)
coefficientwise in r. In fact every shifted Vandermonde is nonnegative since a one-step shift of an integer index cannot cross its successor (it may coincide, giving zero). Factor V=V_left V_suffix W, where W is the product of all suffix-minus-prefix differences. For any one-step suffix shift, W can only increase coefficientwise: each changed cross difference increases by q^(n_i). Hence
    V_i >= V_left V_suffix^(i) W.
The sum of the suffix-only shifted Vandermondes equals [l]_q V_suffix exactly. To see this, write the Vandermonde as the determinant of powers 0,...,l-1. On these polynomial columns the affine shift z->1+q z has triangular matrix with diagonal 1,q,...,q^(l-1). The sum of determinants with a single row shifted equals its trace times the determinant, by the first coefficient of det(A(I+t B)). No inversion is needed. This proves (2), even at a collision. In particular the full-suffix shift has the exact identity sum_i(V_i-V)=([m]_q-m)V.

The weights w_n for positive n increase coefficientwise after clearing their natural denominators: for 1<=u<v,
    w_v-w_u=(F_v-F_u) sum_(k=1)^(u-1)1/F_k
                     + F_v sum_(k=u)^(v-1)1/F_k.
Every numerator is nonnegative in x,T,r, and every displayed denominator F_k divides one of M_u,M_v. If u=0 then w_v-w_0=w_v+1, likewise nonnegative after multiplication by M_v. Also M R_n is a nonnegative polynomial for each row index n in N.

Apply summation by parts:
    sum_i w_(n_i)(V_i-V)
       = w_(n_0)([m]_q-m)V
         + sum_(k=1)^(m-1)(w_(n_k)-w_(n_(k-1)))
                                      sum_(i=k)^(m-1)(V_i-V).
After multiplication by M all suffix terms are nonnegative by (2). If n_0>=1 the initial term is likewise nonnegative. If n_0=0, it is the negative of ([m]_q-m)V, but is absorbed exactly by the column contribution in (1), since
    r sum_(j=0)^(m-1) sum_(h=1)^j [h] - ([m]_q-m)
        = sum_(j=0)^(m-1) sum_(h=1)^(j-1) (q^h-1) >= 0.
The factor T^(c-1) in (1) is a nonnegative monomial for m>=2. Thus (1) is a sum of explicitly nonnegative polynomials in x,T,r after denominator clearing. This also proves the theorem at zero parameter specializations by polynomial identity. Substitute T=a+r x.

## 3. Thinning and classical symmetry

The substitution a=a'+r y yields
    P_n(x;y,a'+r y,b,q) = x/X P_n(X;0,a',b,q), X=x+y, n>=1.
For minors avoiding index-sum 0, monomial division by X^m before substitution proves the same b^0,b^1 band. For a minor containing the corner, write its unthinned determinant as X^(m-1) B(X) and the complementary corner minor as X^(m-1) C(X), including the empty determinant convention. Then B(0)=C(0)=c0 since every determinant term not using the corner has an extra X. The thinned determinant is
    x^(m-1) [c0+x(B(X)-c0)/X+y(C(X)-c0)/X]_(X=x+y).
The complementary corner minor still has consecutive columns and arbitrary rows, so the two coefficients of B,C in b are nonnegative by the theorem. Subtracting their common constant term in X and dividing by X preserves those two coefficients. This adapts the root-thinning lemma of Agent36 (graded-curvature-thinning-agent36.md) within the restricted family. At q=1, reversing k->n-k gives exact a,b symmetry, hence the analogous a-linear theorem with b unrestricted.

## 4. Replay and scope

The standard-library checker [boundary-linear-agent7.py](../sims/boundary-linear-agent7.py) computes the determinant and derivative directly via signed permutations of truncated original products and independently evaluates (1) using exact integer/rational arithmetic. Local execution passed 120 cases at orders 2..7, including index 0, gaps, nonzero shifts, q=1 and q>1, treating T independently. This is diagnostic only; the coefficientwise inequalities above give the unbounded proof. The first-variation theorem does not prove arbitrary *both-side* gaps or higher b-degrees, and does not infer positivity from numerical Stieltjes laws. The unrestricted 6.5(b) remains open. Novelty is repository-relative pending independent review and external search. A promising next step is to extend the row-shift argument using factorial Schur alternants; the residual column derivative then no longer drops to its leading coefficient, and signed lower-degree replacements require new control.
