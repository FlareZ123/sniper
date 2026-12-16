# Right-Krylov positivity and two-sided tangent barriers for affine Ramanujan moments

Agent40, issue #1247, 2026-12-02. Analytic partial results and exact method obstructions. These extend the scope of [Agent34's low-root-degree theorem](ramanujan-affine-low-x-agent34.md) and distinguish the non-Newton coupled method from the [Newton obstruction](ramanujan-newton-sharp-agent42.md). No negative Hankel coefficient or complete independent-variable HTP proof is claimed.

## 1. Order-two right-Krylov theorem for general nondecreasing weights

For the ordinary-Pascal model write

    P = B_z R Delta,
    R=(I-L_g)^(-1), (L_g)_(i,i-1)=g_i,
    v_x=(1,x,x^2,...), V_(i,m)=(P^m v_x)_i.

Assume g_i have nonnegative coefficients and g_(i+1)-g_i have nonnegative coefficients for i>=1 (polynomial variables independent of x,z). Then **every order-one and order-two minor of V is coefficientwise nonnegative**, for arbitrary increasing row and time lists. This is stronger at the matrix level than the existing order-two Hankel theorem: Hankel = left output times V, and the left output is TN.

Indeed P is coefficientwise TN, since Pascal, the weighted lower resolvent R, and the upper unit shift Delta are TN. For d>=0,

    V_(i+d,m) >=_coeff x^d V_(i,m).                 (1)

Translate every path through the m copies of B_z, R and Delta upward by d in height. A Pascal edge from i to h has weight binom(i,h) z^(i-h), which does not decrease on replacing (i,h) by (i+d,h+d). A lower R path has weight the product of g_j for the traversed heights; each factor increases coefficientwise under translation. The Delta edge preserves weight 1. The endpoint monomial is multiplied by x^d. Translation is injective on the layer-by-layer path choices. Summing proves (1), including m=0. Thus the minor on rows i,i+d and columns 0,m is x^i[V_(i+d,m)-x^d V_(i,m)]>=_coeff0. For a minor whose two time indices are positive, use V_(*,m)=P V_(*,m-1) and Cauchy--Binet to reduce the smaller time index by one. All relevant sums are finite (P upper Hessenberg). Induction proves the theorem.

## 2. All-rank right-Krylov lowest bands

Now set g_i=a(i+c), 0<=c<=1, and let L=B_z R, Q=Delta L (tail production), G_(i,i-1)=i+c. Work modulo x^2, with the coefficientwise nonnegative cone in the quotient ring. As in Agent34, C=I+x G/(1+c) satisfies C e0=v_x modulo x^2 and Qbar=C^(-1) Q C is TN in the quotient. For completeness [Delta B_z,G]=(1-c)B_z+c(Delta B_z)S+cE_00, where S is the lower unit shift. Each term in the linear determinant variation is a Pascal row retreat, column advance, or positive corner cofactor, hence nonnegative. R commutes with G.

For a TN upper-Hessenberg matrix, its right output columns Qbar^j e0 are TN: use Cauchy--Binet to reduce all positive time indices by one, and expand along column zero otherwise. The same applies in the truncated ring (or in a sufficiently large finite truncation).

For m>=1, Delta v_x=x v_x and P L=L Q, so

    V_(*,m)/x = L Q^(m-1) v_x = L C Qbar^(m-1)e0 mod x^2.

Both L and C are TN in the quotient. Therefore for **every order and arbitrary row/time lists with all times positive**, the constant and linear coefficients of the minor after division by x^r are coefficientwise nonnegative jointly in a,z. If the time list begins at zero, expand the original minor along V_(i,0)=x^i. For increasing rows i_0<...<i_(r-1), the universal lowest power is x^(r-1+i_0), whose coefficient is nonnegative by the preceding theorem applied to the remaining rows. Moreover the next band is nonnegative whenever r=1 or i_1>=i_0+2: only the first Laplace term contributes through the first two bands. With i_1=i_0+1 the second Laplace term is negative and this argument does not resolve its sign. This is an all-index right-output extension, not a new proof of Agent34's already known f-Hankel result.

## 3. Exact obstruction even with two different homogeneous tangent bases

For c=1 and f_n=F_(n+1)/x, a Hankel minor with both index lists beginning at zero has Schur complement x^(r-1) times a minor of the kernel

    f_(i+j+1)-x f_i f_j,  i,j>=0.

One could use different lower unitriangular bases C_L=I+x A and C_R=I+x B modulo x^2, where A_(i,i-1)=alpha_i and B_(i,i-1)=beta_i are constants independent of a,z; beta_1=1 to have C_R e0=v_x. The left row e0^T is unchanged. In a product of left output, middle factor and right output, the middle tangent is

    M=C_L^(-1)(Q-x v_x e0^T) C_R
      = Q+x(QB-AQ-E_00) mod x^2.

The right production is Q_R=Q+x[Q,B]. It is impossible for both Q_R and M to be coefficientwise TN in the quotient, regardless of the left production:

* At z=0 the [x a^3] coefficient in entry (3,0) of Q_R is 60-24 beta_3 (Q_(i,j)=(i+2)!/(j+1)! a^(i+1-j) there). Thus beta_3<=5/2.
* At a=0, Q=T=Delta B_z. The [x z^2] coefficient of M on rows (0,1,2,3) and columns (0,1,2,4) is beta_3-3. In the first determinant variation all row retreats from A vanish (duplicates or row0), the only nonzero column advance from B is 2 to 3, with complementary minor z^2, and the E_00 cofactor is 3z^2. Thus beta_3>=3.

This strengthens the already known single-basis corner obstruction to independently chosen left and right bases. The same conflicting bounds rule out proving all normalized right-Krylov low bands by the adjacent-row difference factor: put M'=(I-x S)L C_R, L=B_z R. At a=0 its minor rows (1,2,3), cols (0,1,2) has [x z^2]=beta_3-3: the last column advance contributes beta_3 z^2 and the first row retreat contributes -3 z^2. In both statements the restriction to constant-coefficient homogeneous subdiagonal tangents is essential; a nonhomogeneous, parameter-dependent, or direct determinant argument is not excluded.

## 4. The known successful commuting tangent cannot be extended at second order

Keep c=1 and the successful first tangent A=G/2. Allow an arbitrary homogeneous second-order correction H_(i,i-2)=h_i independent of a,z, h_2=1 to match v_x. Set C=I+x A+x^2 H modulo x^3. Then

    C^(-1) Q C = Q+x[Q,A]+x^2([Q,H]-A[Q,A]) mod x^3.

If this conjugated Q were coefficientwise TN modulo x^3, its following [x^2] minor coefficients would all be nonnegative (indices zero based):

    rows 1,2; cols 0,1: (h_3-2)(6a^2+4az+z^2)
    rows 1,2; cols 1,2: 2-h_3

Hence h_3=2. With this forced value,

    rows 1,2,3; cols 0,1,2:
        (12h_4-40)a^2 z^2+(6h_4-22)az^3+(h_4-4)z^4
    rows 2,3; cols 2,3 (a=z=0): 13/4-h_4.

These require h_4>=4 and h_4<=13/4, impossible. The identities follow by multiplying the displayed second-order formula or by the replay below. No terms beyond H can affect them. This is a fixed-first-tangent obstruction, not an obstruction to every possible homogeneous A: finite nonlinear feasibility tests admit other A at small truncations. The known first-order proof cannot simply be lifted by adding an arbitrary second subdiagonal while retaining its first tangent.

## 5. Direct output route and exact scan

A direct target for the unresolved corner linear coefficient is the matrix

    W_(*,j) = Q^(j+1)e0 + x(Q^(j+1)e1-e0 (Q^j)_(0,0)) mod x^2.

Multiplication by the (constant) left output e0^T Q^i yields exactly the Schur-complement kernel through first order. If W is TN in the quotient the entire corner linear band follows. Its entries' first variations are nonnegative by removing the paths ending with the 0->1 edge from the row-zero count. Exact exhaustive small-window checks of 3,381 W minors (7 rows, 7 times, ranks 1..5) pass; the [subsequent Pascal gap theorem](ramanujan-affine-pascal-gap-agent40.md) proves all-rank first-order W positivity for every row list omitting 0 or 1, including 0<=c<=1. The dense order-two extension in section 6 of the Pascal gap theorem now closes both lowest original corner bands through order three; the later [initial-pair theorem](ramanujan-affine-initial-pair-agent40.md) allows all ranks omitting any of 0,1,2, and [changing tangent and dense-rank closure](ramanujan-affine-changing-tangent-agent40.md) gives complete W order three, hence lowest original Hankel bands through order four, and arbitrary ranks for separated lists. Mixed W rank >=4 containing 0,1,2 remains open outside those domains. Full W TN at a=0 and all-rank tangent TN at z=0 also follow there. This route does not require the impossible separate universal middle factor.

The companion [low-band scanner](../sims/ramanujan-affine-low-band-agent40.cpp) uses a=1 by homogeneity, packs z coefficients into a sufficiently wide balanced binary radix, and computes truncated x-adic solid Hankel determinants by exact Desnanot--Jacobi division. For normalized f-Hankel determinants H_(r,s) and original unshifted corner E_r=D_(r,0)/x^(r-1), the recurrence is

    H_(r,s) H_(r-2,s+2)=H_(r-1,s)H_(r-1,s+2)-H_(r-1,s+1)^2,
    E_r H_(r-2,1)=E_(r-1) H_(r-1,1)-x H_(r-1,0)^2.

Here H_(0,s)=1,E_1=1. The constant denominator evaluates to a positive integer; every coefficient division is asserted exact. The packed coefficient bound is R! M^R with M=max f_n(1,1), sufficient for all normalized determinant coefficients, since dividing by a power of x does not change absolute coefficient sums. Run with arguments maximum rank, maximum normalized shift, largest retained x degree; e.g. 8 3 4 completed all tested minors, while the larger 30 4 4 run has passed through rank 16 as of this checkpoint. The larger scan is not yet a completed rank-30 certificate. Pure z=0 rank-30 results already exist; the new scan targets mixed coefficients.

[Exact tangent replay](../sims/ramanujan-affine-krylov-tangent-agent40.py) checks the finite identities in Sections 3--4. These identities are analytic finite certificates; the truncated output scans are exploratory. Full independent-variable affine HTP remains unresolved; independent review and external priority pending. No new original problem count.
