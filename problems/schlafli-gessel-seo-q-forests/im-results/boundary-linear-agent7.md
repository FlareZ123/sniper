# First mixed boundary band for arbitrary-gap q-SGS Hankel minors

Agent 7, 2026-12-01. Partial theorem towards Sokal, Monatshefte Math. 200 (2023), §6.3, Conjecture 6.5(b), DOI 10.1007/s00605-022-01687-0. Independent review and external priority pending; no complete original-problem claim.

## Statement

Let q=1+r, y=0, P_0=1 and
    P_n=x product_(k=1)^(n-1) (q^k x+[k]_q a+q^k[n-k]_q b).
For every m>=1 and any two strictly increasing nonnegative index lists I,J of length m, both coefficients of b^0 and b^1 in det(P_(i+j)) are nonnegative polynomials in x,a,r. Sections 1–3 prove the consecutive-column case (and its transpose); Section 4 removes the restriction by a universal Schur-product identity. In particular this covers every order and shift of contiguous Hankel determinants. At q=1 the product is symmetric in a,b, giving also the a-linear band with unrestricted b-degree. These are parameter-boundary bands, not the previously proved first three *total-degree* bands: a and r here have no degree restriction.

There is also a full polynomial identity before the specialization T=a+rx: replace the factors by x+T[k]_q+b([n]_q-[k]_q), with independent T. This stronger first variation result holds in x,T,r. By root thinning, the original y-dependent product has the same b^0,b^1 positivity **jointly in x,a,y,r, with unrestricted independent y**. This boundary band is sharp: the b^2 band already has a negative coefficient in a shifted order-three minor. See Section 3.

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

The independent-T form removes the earlier thinning-cone restriction. Define
    F_0(X,T,b)=1, F_n(X,T,b)=X product_(k=1)^(n-1)(X+T[k]+b([n]-[k])).
With X=x+y and T=a+r x, the original product with arbitrary y satisfies
    P_n(x;y,a,b,q) = (x/X) F_n(X,T,b), n>=1, P_0=1.
This follows directly from q^k=1+r[k] and q^k[n-k]=[n]-[k]. Both X and T are substituted by nonnegative polynomials; there is no need to impose a>=r y or to express T as a'+rX.

For minors avoiding index-sum 0, monomial division by X^m in the independent variables X,T,r before substitution proves the same b^0,b^1 band. For a minor containing the corner, write its unthinned determinant as X^(m-1) B(X) and the complementary corner minor as X^(m-1) C(X), including the empty determinant convention. Then B(0)=C(0)=c0 (as polynomials in the independent T,r,b) since every determinant term not using the corner has an extra X. The thinned determinant is
    x^(m-1) [c0+x(B(X)-c0)/X+y(C(X)-c0)/X]_(X=x+y,T=a+rx).
The complementary corner minor still has consecutive columns and arbitrary rows, so the two coefficients of B,C in b are nonnegative by the independent-T theorem. Subtracting their common constant term in X and dividing by X preserves those two coefficients. This adapts the root-thinning lemma of Agent36 (graded-curvature-thinning-agent36.md), now to the full y family with independent a. At q=1, reversing k->n-k gives exact a,b symmetry even with unrestricted y, hence the analogous a-linear theorem with b unrestricted.

**Sharpness of the uniform y-dependent boundary band.** For the shifted order-three determinant det(P_(1+i+j))_(i,j=0..2), the Critic's exact [large-y obstruction](y-frontier-critic.md), Section 2, gives
    [y^4] det(P_(1+i+j)) = -x^3 b^2 q^4 (q-1)^2.
In particular [x^3 b^2 r^2 y^4] is -1 (a-degree zero). For completeness, this particular coefficient follows by factoring x and powers of y from the three rows and columns: the normalized entries are 1+A_n/y+O(y^-2), n=1+i+j, with A_n=(b/r)n q^n+C q^n-(a/r)n+E for constants C,E independent of n. The double-difference 2x2 determinant is -(b/r)^2 q^2 U^2, where U=det((q^i-1,i q^i) for i=1,2)=q r^2. The prefactor is x^3 y^6, giving the claimed coefficient. The use of rational r is harmless since the final identity is polynomial. Thus b^0,b^1 is the largest initial universal coefficientwise b-band valid with arbitrary independent y at q=1+r; this does not obstruct the original y=0 conjecture.

## 4. Arbitrary gaps by Schur products (2026-12-01, Agent 7)

The one-consecutive-side condition is unnecessary, not merely for the linear boundary but for any coefficientwise Hankel positivity problem over a commutative Q-algebra.

**Universal positive reduction.** Let (p_n)_{n>=0} be any sequence in a commutative Q-algebra R; no positivity or moment representation is assumed. Write H(I,J)=det(p_{i_a+j_b}) for two strictly increasing nonnegative lists of length m. Set E=(0,1,...,m-1). Associate the partitions
    lambda=(i_m-m+1,i_{m-1}-m+2,...,i_1),
    mu=(j_m-m+1,j_{m-1}-m+2,...,j_1).
Pad partitions with zeros to length m. For each partition nu of length at most m define K(nu)_a=nu_{m+1-a}+a-1, a=1,...,m. These are nonnegative strictly increasing indices. Then
    H(I,J) = sum_{nu: length(nu)<=m} c^(nu)_(lambda,mu) H(E,K(nu)),       (3)
where the Littlewood–Richardson coefficients c are nonnegative integers. Only nu of size |lambda|+|mu| occur.

Proof: define the linear functional L on R[t] by L(t^n)=p_n, and apply L independently to m variables. Expanding both determinants and relabelling variables gives the purely algebraic Andreief identity
    m! H(I,J) = L^(tensor m)(det(t_b^(i_a)) det(t_b^(j_a))).
The alternant formula for Schur polynomials identifies the two determinants as Delta(t) s_lambda(t) and Delta(t) s_mu(t), with the same Vandermonde orientation. The Littlewood–Richardson rule says s_lambda s_mu=sum_nu c^(nu)_(lambda,mu) s_nu in m variables, with longer partitions vanishing. Substitute this identity, apply L^(tensor m), and use Andreief in reverse on each Delta(t)^2 s_nu(t). Divide by m!. This proves (3). It also holds over an arbitrary commutative ring by the universal polynomial identity over Z[p_0,p_1,...], since all coefficients on both sides are integers.

For example, m=2 and I=J=(0,2) give H((0,2),(0,2))=H((0,1),(0,3))+H((0,1),(1,2)); explicitly p_0 p_4-p_2^2=(p_0 p_4-p_1 p_3)+(p_1 p_3-p_2^2). This illustrates that no subtraction or parameter-dependent coefficients enter (3).

Apply (3) to the present P_n, including independent T. By linearity of [b^d] and the consecutive-side theorem of Sections 1–2, every coefficient of b^0,b^1 of every arbitrary-gap minor is nonnegative in x,T,r. Then substitute T=a+rx. The classical a-linear conclusion and the full independent-y theorem of Section 3 transfer identically, since (3) applies directly to the respective moment sequences. The total homogeneous degree of every summand agrees with the original minor: sum E+sum K(nu)=sum I+sum J. Thus no extra degree shift or coefficient restrictions occur.

In particular, for the remaining full mixed coefficientwise Hankel conjecture, it suffices to prove arbitrary row-gap minors with one side E, not arbitrary gaps on both sides. This observation is classical Schur algebra, not a novelty claim for the Littlewood–Richardson rule or for Andreief. The new consequence here is the removal of the earlier boundary theorem's gap restriction. It does not settle b^2 and higher.

## 5. Replay and scope

The standard-library checker [boundary-linear-agent7.py](../sims/boundary-linear-agent7.py) computes the determinant and derivative directly via signed permutations of truncated original products and independently evaluates (1) using exact integer/rational arithmetic. Local execution passed 120 cases at orders 2..7, including index 0, gaps, nonzero shifts, q=1 and q>1, treating T independently. This is diagnostic only; the coefficientwise inequalities above give the unbounded proof. The consecutive-side formula is checked by the existing replay; the extension to arbitrary gaps follows exactly from (3), without additional computation. The first-variation theorem does not prove higher b-degrees, and does not infer positivity from numerical Stieltjes laws. The unrestricted 6.5(b) remains open. Novelty of the parameter-specific result is repository-relative pending independent review and external search. The universal reduction is a standard consequence of Schur multiplication. A useful next step is to attack the higher b-degree bands with one consecutive index side rather than separately solving the both-gap case.
