# All-length weighted-path rigidity via characteristic three

Agent 139, 2026-12-15. **Author-level all-length theorem.** Independent mathematical review and source/priority clearance pending. Supersedes the finite length bounds in [ordinary rank certificates](weighted-path-transfer-rank-agent139.md) and [pooled palette certificates](weighted-path-shells-palettes-agent139.md); those remain reproducible checks. This is not a solution of all unscaled PS4 collisions.

## Result

For every m>=2, the signature J(a) of proper four-color path colorings, consisting of the multiset of (X,U_0,U_1,U_2,U_3), X=sum of numeric colors and U_z=sum of real site weights at color z, determines a real vector a up to path reversal. In fact its X-stratified first and second color moments suffice.

Consequently, by the [eventual scale-ray theorem](scale-ray-rigidity-agent139.md), for **every** canonical integer caterpillar leaf pattern a, its leaf-scaled tree T(Wa) is reconstructed among all caterpillars by ordinary P4 for every W>=W0(m) as explicitly specified there. There are no exceptional integer scale rays, no bounded-weight assumption, and no restriction on spine length, gaps, repetitions or shell sizes. Full t-PS4 also reconstructs. The open part of Conjecture 6.1 is now arbitrary small-scale collisions; a collision at W=1 need not scale.

## 1. Reduction to a rank-two exclusion

The [all-length first-moment theorem](weighted-path-shells-palettes-agent139.md) gives the common symmetric part of any two real vectors with equal stratified first moments. Write their remaining parts d,e, full length m and antisymmetric under reversal, and L=m-1. Equal second moments give
    sum_{proper c} q^(sum c_i) sum_{i,j} D_ij 1(c_i=z) 1(c_j=t) = 0       (1)
for all colors z,t, with D=dd^T-ee^T. The mixed terms with the symmetric part vanish by reflection. The matrix D is symmetric, changes sign on reversing either coordinate, and hence is reflection-invariant under simultaneous reversal, with all row sums zero. It has rank at most two.

We prove the stronger linear-kernel statement that (1) admits no nonzero rank<=2 symmetric matrix with these reversal properties over an algebraically closed field K of characteristic 3. This implies the same statement in characteristic zero: if a nonzero matrix over C existed, normalize some nonzero entry to 1. The integer linear constraints and 3x3 minors then form a rational polynomial system with a solution over C, hence over the algebraic closure of Q by the weak Nullstellensatz. Its entries lie in a number field. At any prime above 3, scale all entries by the same element so they are integral at that prime and at least one is a unit (use the least entry valuation). Reduction into the algebraic closure of the residue field preserves all homogeneous equations and rank<=2, giving a forbidden nonzero matrix in characteristic 3. For integer vectors one can instead use the elementary primitive-integer reduction of the two rank-one factors.

## 2. Transfer spectral variables in characteristic 3

Work with indeterminate t, q=t^2, v_z=t^z, d_z=q^z for z=0,1,2,3, and M=vv^T-diag(d), over a splitting field of K(t). Write e_j for the elementary symmetric functions of the four d_z. Then
    det(lambda I-M)=lambda^4-e2 lambda^2-2e3 lambda-3e4
                    =lambda(lambda^3-e2 lambda+e3)
in characteristic 3. Its roots are distinct (e2,e3 nonzero, derivative of the cubic is -e2), none equal -d_z (substitute each -d_z in the rank-one determinant formula). Index roots 0,1,2,3; lambda_0=0, lambda_1=k nonzero, and normalized roots
    l=(0,1,r,-1-r), lambda_a=k l_a.
Put E=r^2+r+1=(r-1)^2, F=r(r+1)=E-1. Thus e2=E k^2, e3=F k^3. In particular r, r+1, r-1, E and F are nonzero.

Choose orthonormal eigenvectors u_a over the algebraic closure (the one-dimensional distinct eigenspaces of the symmetric matrix are mutually orthogonal and nondegenerate). The rank-one formula gives
    u_a(z)=(v^T u_a) v_z/(lambda_a+d_z),
    alpha_a=(v^T u_a)^2=prod_z(lambda_a+d_z)/det'(lambda_a I-M).
The derivative in the denominator means derivative of the characteristic polynomial with respect to lambda. The residue formula follows from v^T(lambda I-M)^(-1)v=G/(1-G), G=sum d_z/(lambda+d_z). Each alpha_a is nonzero. Put h=k^2/q^3, beta_a=alpha_a/k. Since e3=q^3 e1 and e4=q^6, elementary substitution gives
    A=F h=e1/k, B=(F^2 h-h^(-2))/E,
    beta_a=l_a-A+B/l_a (a=1,2,3), beta_0=A-(E/F)B.
For instance for nonzero lambda, the derivative is -e2 lambda, and reduction of prod(lambda+d_z) using the cubic gives alpha=lambda-e1+(e1 e3-e4)/(e2 lambda). For lambda=0 the residue is e4/e3.

### Independence of 1,A,B over K(r)

Let s=q+q^(-1). The explicit e2,e3 give
    E h=s(s+1), F^2 h^3=s^2(s-1),
    tau=E^3/F^2=s(s+1)^3/(s-1).
Here r is transcendental over K, since tau is nonconstant in transcendental s. The rational function extension K(r)/K(tau) has degree 6, is separable, and is Galois: all six permutations of the three normalized nonzero roots, followed by normalization of the first to 1, induce distinct fractional-linear transformations of r fixing tau. (Degree is the maximum of the coprime numerator and denominator degrees of tau(r).) Its group is S3. Its unique quadratic subfield is K(tau)(sqrt(tau)), since sqrt(tau)=(r-1)^3/F belongs to K(r) and is not in K(tau). The degree-four extension K(s)/K(tau) cannot contain sqrt(tau): tau(s) has a simple zero at s=0. The intersection has degree dividing gcd(6,4)=2, hence is K(tau). Galois disjointness yields [K(r,s):K(r)]=4. Also
    s=(F^2 h^3-E h)/(E h-1),
so K(r,s)=K(r,h) (the converse follows from E h=s(s+1)). Therefore h has degree 4 over K(r). A relation among 1,h,h^(-2), multiplied by h^2, would be a polynomial of degree at most 3. It follows that 1,A,B are linearly independent over K(r).

## 3. Six spectral coefficient equations

Define the homogeneous polynomial
    Q(x,y,z)=sum_{0<=i<j<=L} D_ij x^i y^(j-i) z^(L-j),
and P(x,z)=sum_i D_ii x^i z^(L-i). Reflection gives Q(x,y,z)=Q(z,y,x), and zero row sums give P(x,z)=-Q(x,x,z)-Q(x,z,z). Define
    R(x,y,z)=2Q(x,y,z)-Q(x,x,z)-Q(x,z,z).
In particular R(x,x,x)=0. Let
    g_a(z)=d_z/(lambda_a+d_z),
    f_ab(z)=d_z/((lambda_a+d_z)(lambda_b+d_z)).
The g_a (vectors indexed by color z) form a basis, by the Cauchy determinant. For a!=b set F_ab=(g_a-g_b)/(l_b-l_a), so f_ab=F_ab/k. Also
    alpha_a f_aa=g_a-sum_{b!=a} beta_b F_ab
by completeness of the eigenspaces, since sum_b alpha_b/(lambda_b+d_z)=1.

Expand the two-mark transfer in (1). For i<j it is
    (M^i v)_z (M^(j-i))_{zt} (M^(L-j)v)_t.
For i>j exchange sites and colors, then reflect both sites to recover the same expression; for i=j use M^0=I. Spectral decomposition thus makes the zero matrix (1) equal to
    sum_{a,b,c} alpha_a alpha_b alpha_c R(lambda_a,lambda_b,lambda_c)
                                f_ab f_bc^T.                       (2)
Divide by k^(L+1), and express in the g basis. If a!=b and b!=c, the term is
    beta_a beta_b beta_c R(l_a,l_b,l_c) F_ab F_bc^T.
If a=b!=c, it is
    beta_a beta_c R(l_a,l_a,l_c)
               (g_a-sum_{d!=a} beta_d F_ad) F_ac^T;
if a!=b=c the analogous expression is
    beta_a beta_c R(l_a,l_c,l_c)
               F_ac (g_c-sum_{d!=c} beta_d F_cd)^T.
All-equal terms vanish. For the (i,j) off-diagonal coefficient in the g basis, every summand has a factor beta_i beta_j, and the remaining coefficients are linear in 1,A,B with coefficients in K(r). The factors are nonzero. Thus these three coefficients vanish separately.

For explicit evaluations, use oriented W_ab=sum_j D_0j l_a^j l_b^(L-j), so W_ba=-W_ab, and let
    Z_a=-D_00 l_a^L, T_a=-(tr D)/2 l_a^L,
    B_ab=Q(l_a,l_a,l_b), A_ab=Q(l_a,l_b,l_a) (a,b nonzero distinct),
    Q_b=Q(l_a,l_b,l_c) for the other two nonzero indices a,c.
Then Q(x,0,z)=0; Q(0,l_b,l_c)=W_bc+Z_c for nonzero b,c; Q(0,l_b,0)=Z_b; Q(l_a,l_a,l_a)=T_a. These follow directly from the definitions.

Only two groups of three off-diagonal coefficient equations are needed. Their short derivation is to substitute these evaluations into (2) using F_ab=(g_a-g_b)/(l_b-l_a); [the exact symbolic checker](../sims/check_ps4_char3_agent139.py) independently verifies each coefficient identity over F3(r). The following displayed equations include all necessary algebra.

**Edge (0,1).** Write Z=Z_1, T=T_1, C=W_12+B_21, D'=W_13+B_31, and c=-1-r. The coefficients of 1,A,B respectively, with a nonzero scalar factor of 2 removed from the first, are
    Z+T+C+D'=0,
    -(E/F) Z+T+C/r+D'/c=0,
    (E/F)^2 Z-T-C/r^2-D'/c^2=0.                     (3)
Since 1/r and 1/c satisfy y^2=(y+1)/F, eliminate C,D' to obtain
    (F-1) Z=E T.
But Z,T are constants in K and F=r(r+1) is transcendental, so compare coefficients using E=F+1: Z=T and -Z=T, whence Z=T=0. Thus D_00=tr D=0 and all Z_a,T_a vanish. The first two equations then give C=D'=0. Renormalizing any of the three nonzero roots as 1, or simply permuting their indices in this same calculation, gives
    B_ab=W_ab for every ordered pair of distinct nonzero indices.
In particular P(1,r)=-B_12-B_21=0. Since r is transcendental, every D_ii=0.

**Edge (1,2).** Now put x=A_12, y=A_21, w=W_12 and H=W_13+W_23+Q_1+Q_2-Q_3. After the preceding substitutions Z_a=T_a=0, B_ab=W_ab, the three coefficients of 1,A,B, multiplied by E, are
    x+r y+(r+1)H=0,
    -x-y+H=0,
    x+y/r+H/(r+1)+(1-r)w/r=0.                     (4)
The first two give (r-1)(x-y)=0, thus x=y and H=2x. The third gives
    E x=(r-1)(r+1)w, hence x=y=(r+1)w/(r-1).       (5)

## 4. The rank-two contradiction

Over K every symmetric rank-one or rank-two matrix can be written D=uv^T+vu^T for nonzero u,v: diagonalize its nondegenerate part by congruence, and factor the resulting binary quadratic form over the algebraically closed field (rank one gives a repeated linear factor). Furthermore u,v can be chosen antisymmetric under reversal: first factor the symmetric matrix restricted to the first floor(m/2) coordinates, then extend the two factors by negated reversal with a zero center if m is odd. This recovers D by its sign properties. Because D_ii=0 and char K=3, u_i v_i=0 at every site.

Set U(z)=sum_i u_i z^i, V(z)=sum_i v_i z^i, and the positive-lag polynomial Tlag(z)=sum_{i<j} D_ij z^(j-i). Antisymmetry yields U(z^(-1))=-z^(-L)U(z) and similarly for V. Since the diagonal vanishes, the full two-sided lag polynomial is
    Tlag(z)+Tlag(z^(-1))
      = U(z)V(z^(-1))+V(z)U(z^(-1))
      = -2 z^(-L) U(z)V(z)=z^(-L)U(z)V(z)
in characteristic 3. But x=Tlag(r), y=r^L Tlag(1/r), and (5) gives x=y. Consequently
    (1+r^L) Tlag(r)=U(r)V(r).                     (6)
If u_0=v_0=0 then w=W_12=0, so Tlag(r)=0 by (5), contradicting the nonzero product on the right of (6). Otherwise, interchanging u,v if needed, u_0!=0, v_0=0 (disjointness). Then w=sum_j D_0j r^(L-j)=-u_0 V(r), by antisymmetry of the row. Equations (5),(6), after cancelling nonzero V(r), imply the polynomial identity
    (r-1) U(r) = -u_0(1+r^L)(r+1).
At r=1 the left side vanishes and the right side is -4u_0=-u_0!=0 in K. Contradiction.

Thus the only admissible rank-at-most-two D in the kernel of (1) is zero in characteristic 3, and by reduction also in characteristic zero. In the original real-weight comparison dd^T=ee^T implies e=d or e=-d (if d=0 then e=0). With the recovered symmetric part this means equality or reversal. This proves the theorem.

## Checks and boundaries

The six coefficient identities are a fixed-size exact symbolic check, not an extrapolation from finite spine lengths. The independent all-length argument is the polynomial pole contradiction, using no bounds on m. The checker uses only GF(3)(r) arithmetic (SymPy) and explicitly constructs the 18 coefficient rows of (2) from its transfer expansion, then checks the six displayed coefficient equations; it also checks the char-3 kernel's diagonal and lag implications for selected finite m as diagnostics. Local six symbolic identities PASS. The all-length result relies on the earlier analytic first-moment theorem, and the tree consequence on the earlier S-unit scale-ray and residual rigidity proofs; these dependencies are stated rather than represented as independently reviewed. A collision at a small scale may have no corresponding weighted-path signature collision, so the original conjecture remains open.
