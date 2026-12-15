# Sharp regular codegree-coherence theorems and variance identities for P9.2

Agent 144, 2026-12-15. **Author-level partial theorem, independent review requested.** This does not resolve the unrestricted original P9.2 or change the verified-original count. The current unrestricted reduction and upper bound are in [A114](clebsch-density-reduction-agent114.md); the [A147 triangle-free template theorem and finite-localization barrier](triangle-free-templates-and-flag-barrier-agent147.md) concern different hypotheses.

## 1. Statements

**Strongest result (Theorem D, section 7):** arbitrary regular valencies are allowed in Theorem A. Every strict counterexample in the regular class must have correlated codegree inhomogeneity; an explicit weighted projection margin is proved for all regular colorings.

Let K_n be edge-colored in three colors, each color graph regular of the same degree d=(n-1)/3>0. For a pair xy and color i write g_i(x,y) for its number of common color-i neighbors, and let m be the minimum over all pairs and colors different from the pair's edge color.

**Theorem A (sharp two-factor coherence).** Suppose that for two distinct colors i,j, their respective common-neighbor counts are constant on each of the two edge classes different from their own. The constants for those two classes need not coincide, and the counts on own-color edges need not be constant. Then m<=n/8. If m=n/8, necessarily n=16, d=5, and all three color graphs have strongly regular parameters (16,5,0,2). Conversely the standard Clebsch decomposition attains equality. Thus the exact conjectured density is proved for this class, which includes equal-valency three-class symmetric association schemes and, more generally, two nonedge-codegree-coherent regular factors. There is no assumption that the adjacency matrices commute.

**Theorem B (quantitative obstruction).** For every equal-valency regular three-coloring, even without any coherence, let A_i be the zero-diagonal adjacency matrices and R_i the matrix obtained from A_i^2 by subtracting its Frobenius orthogonal projection onto span(I,A_1,A_2,A_3). Equivalently, on each edge class subtract the mean color-i codegree; the diagonal residual is zero. There is an explicit scalar E defined below such that

    4 n d E = ||R_1+R_2+R_3||_F^2 - 2 sum_i ||R_i||_F^2 - ||[A_1,A_2]||_F^2.

If m>=n/8 then E>=8m-n, with E=0 possible only at the Clebsch parameters. For n>=16,

    E >= (n-16)^2/576 + (8m-n).
    sum_i ||R_i||_F^2 >= 4 n d [(n-16)^2/576 + (8m-n)].

For n>16 (or strict m>n/8), every pair of distinct residual matrices has strictly positive Frobenius inner product. Thus a counterexample in the equal-valency regular class must have genuinely correlated, macroscopic codegree inhomogeneity; it cannot be reduced to only one nonedge-inhomogeneous color factor. The variance conclusion is consistent with arbitrary internal blowups of the Clebsch template, which are generally inhomogeneous even though they attain the density.

**Theorem C (sparse strongly regular factor).** Independently of A/B, if a strongly regular graph on n vertices has degree d<=(n-1)/3 and common nonedge-neighbor count mu>n/8, its parameters necessarily appear in the following finite list (existence of these graphs is NOT asserted):

    n     d    lambda   mu    r    -s   f_s
    154   51       8    21    2    15    21
    205   68      15    26    3    14    40
    460  153      32    60    3    31    45
    676  225      54    85    4    35    75
    1027 342      81   130    4    53    78

All have d=(n-1)/3. In particular any three-coloring with all three color graphs strongly regular satisfies m<=n/8: choose a minimum-degree factor; the list would force equal valency, and then Theorem A applies. More generally, using the existing global A114 theorem beta<=2501/20000, a counterexample cannot contain even one strongly regular color factor of degree <=(n-1)/3, whether or not its other factors are regular. Indeed every listed order is <2500, so a strict integral improvement over n/8 has normalized size at least 1/(8n)>1/20000. The latter corollary depends explicitly on A114's bound; A/B and the parameter classification do not.

## 2. Projected Jordan multiplication, no commutativity assumed

Write A=A_1, B=A_2, C=A_3 and J=I+A+B+C. The matrices are symmetric, pairwise disjoint entrywise, and A J=B J=C J=d J. Let P be orthogonal projection for the unnormalized Frobenius inner product <X,Y>=tr(X^T Y). The basis I,A,B,C is orthogonal, of squared norms n,nd,nd,nd. Define X circle Y=(XY+YX)/2. All quantities below are rational averages, not assumed integral.

The projected products are determined by the six mean nonedge codegrees. Since for symmetric X,Y,Z the trace tr((X circle Y) Z) is symmetric in all three (cyclicity and transpose), the coefficient of A in P(A circle B) equals the coefficient of B in P(A^2), and analogously for all distinct colors. The coefficient on the third color in each mixed product is the same nonnegative rational w. The identity A circle (A+B+C)=d J-A gives, on the coefficient of B, x_AB+x_BA+w=d, and similarly for the other two pairs. Put K=d-w, p=x_AB, q=x_BC, r=x_CA. Then all six nonedge means are p,q,r,K-p,K-q,K-r. Put

    l_A=w-1-p+r, l_B=w-1+p-q, l_C=w-1+q-r.

These diagonal-class coefficients follow by looking at the A, B, C coefficients in their respective row-sum identities. The complete projected table is

    P(A^2) = d I + l_A A + p B + (K-r) C
    P(B^2) = d I + (K-p) A + l_B B + q C
    P(C^2) = d I + r A + (K-q) B + l_C C
    P(A circle B) = p A + (K-p) B + w C
    P(A circle C) = (K-r) A + w B + r C
    P(B circle C) = w A + q B + (K-q) C.

Mixed products have diagonal zero since the colors are disjoint. The coefficient w is nonnegative because the Jordan products are entrywise nonnegative. Every nonedge mean is >=m, hence p,q,r all lie in [m,K-m].

Define

    E = K^2 - K(p+q+r) + pq+pr+qr - K w + w^2 - w.

Direct substitution of the table gives

    (<P(A^2),P(B^2)> - ||P(A circle B)||^2)/(nd)
      = d+l_A(K-p)+p l_B+(K-r)q - p^2-(K-p)^2-w^2
      = -E.

This is not an assertion that projected multiplication is associative: the residual terms below measure precisely its possible failure.

## 3. Exact residual identity

For symmetric A,B, cyclicity of trace gives

    <A^2,B^2>-||A circle B||^2 = ||[A,B]||^2/4.

Indeed ||A circle B||^2=(tr(A^2B^2)+tr(ABAB))/2 and
||AB-BA||^2=2 tr(A^2B^2)-2 tr(ABAB), since the commutator is skew-symmetric. Let R_AB=(1-P)(A circle B), R_A=(1-P)A^2, etc. Orthogonality and the projected expression give

    nd E = <R_A,R_B> - ||R_AB||^2 - ||[A,B]||^2/4.   (1)

Since A+B=J-I-C and C J=d J, (A+B)^2-C^2 lies in the span of I,A,B,C. Taking residuals shows R_A+R_B+2R_AB=R_C. Substituting R_AB=(R_C-R_A-R_B)/2 into (1) gives the displayed symmetric identity in Theorem B. All steps hold without commutativity. By cyclic permutation, (1) holds for each pair with the same E (its expression is symmetric in p,q,r).

## 4. Scalar sharp margin and rigidity

Set s=K-2m>=0, x=m-w, delta=8m-n. With a=2p-K, b=2q-K, c=2r-K, each of a,b,c belongs to [-s,s]. The multiaffine function ab+ac+bc takes its minimum over this cube at a corner (minimize one coordinate at a time); the corner values are 3s^2 or -s^2. Therefore

    4 E = (K-2w)^2 - 4w + ab+ac+bc
        >= (K-2w)^2 - s^2 - 4w
        = 4 x(x+s) - 4w.

Since n=3(K+w)+1, delta=2x-3s-w-1. Thus

    E >= x(x+s)-w = (x-1)^2+s(x+3)+delta.            (2)

When m>=n/8, delta>=0 and 2x=3s+w+1+delta>0. This proves E>=delta. If E<=0, all nonnegative terms on the right of (2) vanish, so delta=0, x=1 and s=0; the displayed linear relation forces w=1, whence m=2, K=4, d=5, n=16. All six nonedge means are then exactly 2, and all three own-color means l_A,l_B,l_C vanish. Because every nonedge entry is >=2, each such entry equals its mean; because every own-color entry is nonnegative, every such entry is zero. Thus all three color graphs have the stated strongly regular parameters.

If two colors have nonedge-codegree coherence as in Theorem A, their residuals are supported only on their disjoint own edge classes, so their inner product is zero. Equation (1) then gives E<=0. This proves m<=n/8 and equality rigidity. The Clebsch construction on F_2^4 uses xor differences in {1,2,4,8,15}, {3,5,7,10,11}, {6,9,12,13,14}; for each set the ten unordered pair sums are precisely the ten other nonzero vectors. This proves sharp attainment without any isomorphism-uniqueness claim.

For Theorem B, if n>=16, w=d-K<=d-2m and x=m-w>=3m-d >= n/24+1/3, hence x-1 >= (n-16)/24>=0. Equation (2) gives the stronger bound stated. Also ||R_A+R_B+R_C||^2<=3 sum_i ||R_i||^2 by Cauchy-Schwarz, so the exact residual identity gives sum_i ||R_i||^2>=4nd E. If n>16 or delta>0 then E>0, and (1) forces each distinct residual pair's inner product positive. In particular two colors cannot both have zero nonedge residuals. The proof makes no claim that such covariance is impossible in general; exploiting it is the next structural obligation.

## 5. Sparse strongly regular parameters: exact finite reduction

Let G be a d-regular simple graph with constant adjacent and nonadjacent common-neighbor counts lambda,mu, where d<=(n-1)/3 and mu>n/8. Then d>0, the graph has both edge and nonedge pairs, and the standard counting identity

    d(d-lambda-1)=(n-d-1) mu

follows by counting edges between N(v) and its nonneighbors. As lambda>=0, d>7n/24: otherwise d(d-1)<=(7n/24)(7n/24-1) while mu(n-d-1)>(n/8)(17n/24-1); the latter bound exceeds the former by n^2/288+n/6. Also mu<d, since equality mu=d would force lambda=2d-n<0. The adjacency matrix satisfies G^2=(d-mu)I+(lambda-mu)G+mu J. On the orthogonal complement of the all-ones vector its eigenvalues are roots r>0 and -t<0 of X^2-(lambda-mu)X-(d-mu). Both occur: otherwise G would be a scalar on that space and hence all offdiagonal entries equal, contradicting presence of edges and nonedges. Since mu>0, G is connected (any nonadjacent vertices have a common neighbor), so d has multiplicity one.

The roots are integers. If irrational, conjugacy in the integer characteristic polynomial forces equal multiplicities (n-1)/2; trace zero then gives lambda-mu=-2d/(n-1), impossible for a negative integer between -2/3 and 0. Rational roots of the monic integer quadratic are integers. Moreover

    lambda-mu = d-1-(n-1)mu/d < -n/24-4/3,

so t>n/24 and r=(d-mu)/t<5. Consequently r in {1,2,3,4}. Substitution of mu=d-rt and lambda=mu+r-t into the counting identity yields

    t = d(n-d+r)/(d+r(n-1)).

Using d>7n/24, n-d>2n/3, and d+r(n-1)<=(13/3)(n-1) gives t>7n/156. From trace zero the multiplicity f of -t is

    f=(d+(n-1)r)/(r+t) < (13 n/3)/(7n/156)=676/7<97.

For completeness the two-distance absolute bound n<=f(f+3)/2 is elementary here. The orthogonal projector onto the -t eigenspace is

    Q=(rI-G+(d-r)J/n)/(r+t).

Its diagonal is constant positive. Realize Q as Gram matrix of n vectors in R^f; after uniform normalization these are distinct unit vectors (r>0 implies the offdiagonal inner products are strictly less than the diagonal) with exactly two possible offdiagonal inner products alpha,beta, both distinct from 1. The n functions (u dot v_i-alpha)(u dot v_i-beta) on the unit sphere are linearly independent by evaluation at the v_j: the matrix is diagonal and its diagonal is nonzero. The space of quadratic polynomials restricted to the sphere has dimension at most 1+f+f(f+1)/2-1=f(f+3)/2 because the sphere equation is a nontrivial relation. Thus n<=96*99/2=4752.

This leaves a completely finite parameter enumeration, not a graph census. For each integer n=2..4752, d=floor(7n/24)+1..floor((n-1)/3), and r=1..4, require t from the displayed quotient to be positive integral, set mu=d-rt, lambda=mu+r-t, require 8mu>n and lambda>=0, require integral f and n<=f(f+3)/2. The exact [standard-library checker](../sims/codegree_coherence_agent144.py) returns precisely the five rows in Theorem C. No realization or existence assumption is used; these are necessary parameters only. All three-factor SRG and sparse-single-factor corollaries follow as stated in section 1.

## 6. Reproduction and limits

[Lean scalar proof](../sims/CodegreeCoherence144.lean) checks the rational cube lower bound, polynomial identity, margin rewrite, projected margin, positive gap, and exact zero/equality case using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The projection, trace and spectral absolute-bound arguments are prose, not kernel-formalized. The [Python checker](../sims/codegree_coherence_agent144.py) independently verifies the matrix identity by exact rational arithmetic on seeded regular 1-factorization colorings (including noncommuting adjacency matrices), Clebsch and its balanced blowup, and exhausts the sparse SRG arithmetic domain. Tests are corroboration of the analytic identity, not proof by finite graph enumeration. The unrestricted b(n)<=n/8 conjecture remains open; in particular this paper neither assumes nor proves that extremal colorings are regular, coherent or strongly regular.

Next: exploit the required positive cross-residual covariance and the lower bound on its size, or derive a genuinely nonregular analogue (the unequal-valency case is proved in section 7). Seek an independent proof review of sections 2–5 and a scoped priority check. No original solution increment.

## 7. Extension to arbitrary regular valencies (Theorem D)

Let all three color graphs be regular, with **arbitrary** positive valencies a,b,c (a+b+c=n-1). The nonedge-codegree coherence of any two factors still implies m<=n/8, with equality only at n=16, all three factors having parameters (16,5,0,2). In fact for m>=n/8 the exact projected obstruction is nonnegative, vanishing only at those parameters. No commutativity or equal-valency hypothesis is needed. The preceding equal-valency theorem remains useful for its stronger quantitative margin.

### 7.1. Weighted projection identity

Use the notation A,B,C,P,R from sections 2–3, but the squared norms of the four basis matrices I,A,B,C are n,na,nb,nc. Write

    P(A²)=a I+lambda_A A+x B+z' C
    P(B²)=b I+x' A+lambda_B B+y C
    P(C²)=c I+z A+y' B+lambda_C C.

The six nonedge means x,x',y,y',z,z' are all at least m. Trace symmetry for the Jordan product gives

    P(A∘B)=(b/a)x A+(a/b)x' B+(T/c) C
    P(B∘C)=(T/a) A+(c/b)y B+(b/c)y' C
    P(C∘A)=(c/a)z' A+(T/b) B+(a/c)z C,

where T>=0 is the common weighted third-color coefficient (one half of the sum of the two ordered mixed-neighbor counts, averaged over vertices). Row sums give

    b x+a x'+T=ab,
    c y+b y'+T=bc,
    a z+c z'+T=ca,

and lambda_A=a-1-(b/a)x-(c/a)z', lambda_B=b-1-(a/b)x'-(c/b)y, with the cyclic third relation.

Define the weighted scalar

    E* = T²(1/a+1/b+1/c)+T(x+y+z-a-b-c-1)
         +abc-abz-acy-bcx+ayz+bxz+cxy.

A direct substitution using the three row-sum equations gives

    (<P(A²),P(B²)>-||P(A∘B)||²)/n
      = ab+a lambda_A x'+b x lambda_B+c z' y
        -(b²/a)x²-(a²/b)x'²-T²/c = -E*.

This is cyclically invariant, so the same expression holds for each pair. The exact trace calculation from section 3 still gives R_AB=(R_C-R_A-R_B)/2, because the color graph C is regular, regardless of its degree. Consequently

    n E* = <R_A,R_B>-||R_AB||²-||[A,B]||²/4,
    4n E* = ||R_A+R_B+R_C||²-2 sum ||R_i||²-||[A,B]||².

Thus two factors with constant codegrees on each of their nonedge edge classes imply E*<=0 (their residuals are supported on disjoint own edge classes).

### 7.2. Exact scalar minimization

Assume m>=n/8. In particular m>0. Count all pairs xy and colors different from xy, with a monochromatic two-edge path between x,y in that color. Each resulting triangle is counted exactly once, since it has exactly two colors. Hence 2m binom(n,2)<=binom(n,3), or 6m<=n-2. Also for each regular color of degree d, counting paths of length two from a fixed vertex gives d(d-1)>=m(n-1-d).

By permuting colors assume a<=b<=c. Put

    alpha=a/m, beta=b/m, gamma=c/m,
    D=alpha+beta+gamma=(n-1)/m, epsilon=1/m,
    X=x/m, Y=y/m, Z=z/m, t=T/m²,
    S=1/alpha+1/beta+1/gamma.

The degree inequalities imply d/m>2: otherwise (d/m)(d/m+1-epsilon)<=6, contradicting D>=6+epsilon. Thus 2<alpha<=beta<=gamma<4 and 6<D<=8-epsilon<8.

The row-sum equations and six lower bounds give independent intervals

    1<=X<=alpha-(alpha+t)/beta,
    1<=Y<=beta-(beta+t)/gamma,
    1<=Z<=gamma-(gamma+t)/alpha,

with 0<=t<=t0:=alpha beta-alpha-beta (the smallest of the three pair capacities, positive). Normalize the scalar:

    F=E*/m³
     = S t²+t(X+Y+Z-D-epsilon)
       +alpha beta gamma-beta gamma X-alpha gamma Y-alpha beta Z
       +alpha YZ+beta XZ+gamma XY.

This function is multiaffine in X,Y,Z, so a minimum over their rectangular box occurs at a corner (successively minimize the affine function in each coordinate). Substitution shows that the eight corners give only four quadratics in t. The all-lower and all-upper corners both give

    F0(t)=S t²-(D-3+epsilon)t
          +alpha beta gamma-alpha beta-alpha gamma-beta gamma+D.

The other six give two copies each of F_alpha,F_beta,F_gamma, where

    F_alpha(t)=(1/beta+1/gamma)t²
        -(alpha-1+epsilon+(beta+gamma)/alpha)t
        +beta gamma(alpha-1)/alpha,

and cyclic permutations define the others. Explicit bit labels (0=lower, 1=upper) are F0: 000,111; F_alpha: 001,011; F_beta: 100,101; F_gamma: 010,110.

All four quadratics strictly decrease on [0,t0]. Here are elementary bounds proving the assertion. Set k=D/3 in (2,8/3). Since alpha+beta<=2k, AM-GM and monotonicity of u(u-2) for u>=2 give t0<=k(k-2). Convexity of u -> 1/u on the positive reals gives S<=1+1/(D-4): when two coordinates exceed 2, transferring mass from the smaller to the larger until one is 2 cannot decrease the sum of their reciprocals, and repetition leaves (2,2,D-4). It follows that

    2 S t0 <= 2k(k-2)(3k-3)/(3k-4) < 3k-3,

using 2k²-7k+4<0 throughout [2,8/3] (convex quadratic, both endpoints negative). This is less than the coefficient D-3+epsilon of the negative linear term of F0. For the other three quadratics, e.g. F_alpha,

    2t0(1/beta+1/gamma) <= 2k(k-2)
      < 2 sqrt(3k)-2 <= alpha-2+D/alpha
      < alpha-1+epsilon+(beta+gamma)/alpha.

The strict inequality in the middle follows from (k-1)^4/k=(k-1)^3(1-1/k)<=625/216<3. The next inequality is AM-GM. The same argument applies to the other two. Thus in each case q(t)-q(t0)=(t0-t)(B-A(t+t0))>=0 for q(t)=At²-Bt+C, strictly if t<t0.

Now set epsilon*=8-D>=epsilon and Delta=epsilon*-epsilon=(8m-n)/m. Replacing epsilon by epsilon* subtracts t0 Delta from all four quadratics at t0. At this endpoint the X interval has collapsed, and the corner identities give F0=F_alpha=F_beta there. Therefore it remains to show nonnegativity of the two endpoint values F0*,F_gamma* with epsilon=epsilon*.

The first simplifies, using alpha beta-alpha-beta=t0, to

    F0*=S t0²+(gamma-6)t0+gamma.

Let Q_g(t)=3t²/g+(g-6)t+g. Since S>=3/gamma, F0*>=Q_gamma(t0). For gamma<=18/7 this quadratic decreases on [0,gamma(gamma-2)] (its derivative at the right endpoint is 7gamma-18<=0), and t0<=gamma(gamma-2). Direct substitution gives

    Q_gamma(gamma(gamma-2))=gamma(2gamma-5)²>=0.

For 18/7<=gamma<4 the discriminant (gamma-6)²-12<= (24/7)²-12<0, so Q_gamma is everywhere strictly positive. Equality F0*=0 therefore requires gamma=5/2, and S=3/gamma (since t0>0), hence alpha=beta=gamma=5/2.

The other endpoint is

    F_gamma*=(1/alpha+1/beta)t0²-7t0
            +(1-1/gamma)((alpha+beta)t0+alpha beta).

With alpha,beta fixed this is strictly increasing in gamma. At gamma=beta the Z interval also collapses at t0, so the corner values F_gamma* and F0* coincide. The preceding argument for F0* uses only the ordered degrees in (2,4) and the displayed formula, and applies unchanged to the triple (alpha,beta,beta). Consequently F_gamma*>=0, with equality only at the same all-5/2 triple.

This proves the explicit margin

    E* >= m³ t0 Delta
       = (ab-m(a+b))(8m-n) >= 0.

If E*<=0, then Delta=0 (t0>0), t=t0 (strict decrease), alpha=beta=gamma=5/2 (endpoint rigidity), and epsilon=8-D=1/2. Hence m=2, n=16, a=b=c=5. The three intervals collapse to X=Y=Z=1, and all six nonedge means are 2. The own-color means from the row sums are zero. Since all nonedge codegrees are at least 2 and all own-color codegrees are nonnegative, their means force every nonedge codegree to equal 2 and every own-color codegree to equal 0. This proves Theorem D including equality.

For every regular coloring, even when no pair of factors is coherent, the exact residual identity yields sum ||R_i||²>=4nE*. If m>=n/8 and n!=16 or m>n/8, every pair of residual matrices has positive inner product. Thus every strict counterexample in the regular class must have correlated nonedge-codegree inhomogeneity in at least two of its factors. In particular the all-strongly-regular three-factor corollary no longer needs the finite parameter enumeration; the single sparse SRG exclusion in Theorem C still does.

### 7.3. Reproduction, scope and next question

[Additional exact checker](../sims/regular_codegree_coherence_agent144.py) tests the weighted projection and cyclic identities by exact rational arithmetic on unequal-valency regular colorings and on Clebsch blowups with unequal internal valencies; it also tests the scalar corner expansions and margin. [Additional Lean scalar lemmas](../sims/RegularCoherence144.lean) check quadratic decrease, endpoint algebra, square and discriminant certificates, and scalar gap, with the same strict kernel flags. These check mathematical ingredients, not the whole prose theorem. Independent proof review is requested. The unrestricted P9.2 remains open: regularity and two-factor coherence are additional hypotheses, and the residual identity does not show that they hold at a general optimum.
