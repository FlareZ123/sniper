# Sharp regular codegree-coherence theorems and variance identities for P9.2

Agent 144, 2026-12-15. **Author-level partial theorem, independent review requested.** This does not resolve the unrestricted original P9.2 or change the verified-original count. The current unrestricted reduction and upper bound are in [A114](clebsch-density-reduction-agent114.md); the [A147 triangle-free template theorem and finite-localization barrier](triangle-free-templates-and-flag-barrier-agent147.md) concern different hypotheses.

## 1. Statements

**Strongest results (Theorems D/E/G, sections 7/8/10; Corollaries F/H, sections 9/11):** A balanced strongly regular quotient in just one color suffices, even if internal colors and the other cross-class rectangles are arbitrary; equality forces a balanced sixteen-class Clebsch cross decomposition. A triangle-free quotient in one color also suffices, even for unequal class sizes. In particular, any coloring with a single strongly regular color factor (even if the others are nonregular), or with a triangle-free color factor, obeys m<=n/8. The strongly regular case has equality only at Clebsch parameters. In addition, arbitrary regular valencies are allowed in Theorem A. Every strict counterexample in the regular class must have correlated codegree inhomogeneity; an explicit weighted projection margin is proved for all regular colorings.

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

## 8. A single strongly regular factor suffices, even without regularity of the others (Theorem E)

**Theorem E.** In any three-coloring of K_n with at least one strongly regular color graph (nonempty, noncomplete), m<=n/8. If m=n/8, all three factors are strongly regular with parameters (16,5,0,2). This theorem is independent of the global near-sharp A114 bound; it uses the finite sparse-SRG arithmetic census from section 5 (extended to mu>=n/8) and the exact polynomial coefficient certificate below. In fact the analytic argument alone handles any SRG factor whose degree is at least the overall mean (n-1)/3.

### 8.1. Projected trace identity with degree variance

Assume A is strongly regular of degree a, own-edge count lambda and nonedge count mu. The two other factors B,C need not be regular. Let b,c be their mean degrees, and write b_v=b+h_v and c_v=c-h_v, since a+b_v+c_v=n-1. Set V=(1/n)sum h_v². Define P, R, x,x',y,y',z,z',T exactly as in section 7, with mean degrees in the projection basis norms. In this setting x=z'=mu and R_A=0, including the diagonal, by strong regularity. Frobenius trace symmetry is unchanged; the averaged row-sum relations are now

    b x+a x'+T=ab,
    c y+b y'+T=bc-V,
    a z+c z'+T=ca.

Indeed the right sides are respectively the averages of a b_v, b_v c_v, c_v a. The own-color coefficient for B satisfies

    lambda_B=b-1+V/b-(a/b)x'-(c/b)y,

because the total sum of entries of B² is sum b_v². For A its previous relation holds. Substitution in the projected product formula from section 7 gives

    (<P(A²),P(B²)>-||P(A∘B)||²)/n = -E*+mu V.

Only the displayed V/b term in lambda_B changes the calculation. The equation for y' is not needed in this substitution. Since R_A=0, the trace identity gives

    n(-E*+mu V) = ||R_AB||² + ||[A,B]||²/4 >=0.

In particular E*<=mu V. Unlike section 7, no regularity-based relation among the three square residuals is assumed.

### 8.2. Reduction to a three-variable polynomial certificate

Suppose m>=n/8, so m>0, 6m<=n-2 by the same triangle count. Relabel B,C to have b<=c. For this section temporarily use a,b,c for the normalized degrees (the preceding unnormalized quantities divided by m), and put u=mu/m, v=V/m², t=T/m², epsilon=1/m, D=a+b+c=(n-1)/m. Thus 6+epsilon<=D<=8-epsilon.

All three normalized degrees exceed 2. For A this follows as in section 7 from a(a+1-epsilon)>=D. For B, counting all length-two B-paths gives b(b+1-epsilon)+v>=D. Also bc-v>=b+c (from the second mixed row sum and nonedge means at least m). If b<=2, combining yields

    0 <= (b-2)(b+c)+b-a-epsilon b <0,

contradiction. The same argument applies to C. Thus 2<a,b,c<4. The averaged row sums, u>=1 and t>=0 give

    v <= bc-b-c-t,
    u <= a-(a+t)/b,
    0 <= t <= T0:=min(ab-a-b,bc-b-c).

The other A-C capacity is no smaller than A-B because b<=c. Since x=z'=mu, the normalized variables in section 7 satisfy X=u and Z=c-(cu+t)/a. In the expression for F=E*/m³ the coefficient of Y is t-ac+aZ+cu=0. Substitution yields

    F=(1/b+1/c)t²+t(-a-epsilon+u-(b+c)u/a)+bc u-bc u²/a.

By E*<=mu V we have F<=u v. Since v<=bc-b-c-t, this implies

    H=(1/b+1/c)t²+t(-a-epsilon+2u-(b+c)u/a)
         +u(b+c)-bc u²/a <=0.

Replacing epsilon by 8-D decreases H by t(8-D-epsilon)>=0, so

    H0=(1/b+1/c)t²+t(b+c-8+u(2-(b+c)/a))
         +u(b+c)-bc u²/a <=0.

Assume first that A's normalized mean degree a is at least D/3. Then b<=a (because b<=c), and either a>=c (largest case) or b<=a<=c with 2a>=b+c (middle case). We will prove the sharp lower bound

    H0 >= k(2k-5)²,  k=D/3,

with equality possible at zero only if a=b=c=5/2, t=T0, u=1.

For fixed t, H0 is a concave quadratic in u, so its minimum over 1<=u<=U(t):=a-(a+t)/b occurs at one of the endpoints. Write H1(t)=H0(t,1), HU(t)=H0(t,U(t)). Their coefficients after multiplication by abc are

    abc H1(t) = A1 t²+B1 t+C1,
    A1=a(b+c),
    B1=bc[a(b+c-6)-(b+c)],
    C1=bc[a(b+c)-bc];

    abc HU(t) = AU t²+BU t+CU,
    AU=ab-ac+bc,
    BU=2ac(ab-a+bc-4b-c),
    CU=-a²c(b-1)(bc-b-2c).

Both leading coefficients are positive: for AU this follows from 1/a+1/c>1/2>1/b. To establish monotonicity on [0,T0] and the stated endpoint lower bound it suffices to prove

    -2 A_i T0-B_i > 0,
    A_i T0²+B_i T0+C_i - abc k(2k-5)² >=0       (i=1,U).

The following nonnegative-coefficient proof is exact over the entire real degree region, not a sampled inequality.

### 8.3. Explicit homogeneous certificate

Parametrize the two regions by nonnegative p,q,r,w with Hs=p+q+r+w>0; put

    btilde=2Hs+2p/3.

In the largest case set ctilde=btilde+q, atilde=ctilde+2r. In the middle case set atilde=btilde+2q/3+r, ctilde=atilde+2q/3. Divide the three tilded degrees by Hs to obtain a,b,c. These parameterizations cover the full respective closed degree simplexes with 2<=a,b,c, a+b+c<=8, and the stated order/mean condition. To see coverage take Hs=1 and solve for p,q,r from the successive nonnegative degree differences; the leftover w=(8-D)/2>=0. In our domain w>0. Let Ttilde=Hs² T0, explicitly btilde ctilde-Hs(btilde+ctilde) in the largest case and atilde btilde-Hs(atilde+btilde) in the middle case. The four polynomial tests above homogenize to degrees 4,4,6,6 respectively. In the coefficient formulas replace a,b,c by their tilded values, constants of degree one by the same constants times Hs, and multiply C1 by Hs² to bring it to degree six; CU already has degree six with its constants homogenized. The target abc k(2k-5)² homogenizes directly as atilde btilde ctilde ktilde(2ktilde-5Hs)².

The [standard-library exact checker](../sims/srg_factor_agent144.py) expands these eight explicit homogeneous polynomials using rational coefficient dictionary multiplication. It verifies every nonzero coefficient is positive (all omitted coefficients are zero), and gives the following counts and minima:

    case      polynomial  degree  #positive   min positive
    largest   derivative1    4        34       320/27
    largest   derivativeU    4        34       640/27
    largest   endpoint1      6        77       2560/243
    largest   endpointU      6        77       2560/243
    middle    derivative1    4        34       320/27
    middle    derivativeU    4        34       640/27
    middle    endpoint1      6        76       2560/243
    middle    endpointU      6        76       2560/243

Each derivative polynomial has positive pure w^4 coefficient (32), hence strictly positive because w>0. Each endpoint polynomial has positive coefficients of q^6 and r^6, so equality implies q=r=0, namely all three degrees equal. These are checkable finite rational polynomial identities, not an external optimizer or a claim that finite samples suffice. The quadratics therefore strictly decrease to T0, and the endpoint bound proves H0>=k(2k-5)². If H0<=0 then k=5/2, all degrees equal, t=T0, and U(T0)=1, so u=1.

Return to H. Since H=H0+t(8-D-epsilon)<=0, the zero case has t=T0=5/4>0 and forces epsilon=8-D=1/2. Hence m=2,n=16, all three unnormalized mean degrees are 5, mu=2, and v<=bc-b-c-t=0. Thus B,C are regular. Section 7 now applies with R_A=0 (or directly with E*=0), giving all three SRG parameters (16,5,0,2).

### 8.4. Sparse factor and global conclusion

If the SRG factor has unnormalized degree a<=(n-1)/3, section 5's sparse parameter proof also works with mu>=n/8 in place of strict inequality. Indeed the strict lower bound d>7n/24 still follows from the counting contradiction, lambda-mu<=-n/24-4/3 gives the same t>n/24 and r<5, and all subsequent bounds are unchanged. Replaying the census with 8mu>=n adds exactly one row to the five in section 1: (16,5,0,2,1,3,5). All six rows have 3d=n-1. Consequently a sparse factor under m>=n/8 necessarily has degree equal to the overall mean, not strictly smaller; it falls under section 8.3. Theorem E follows, without A114's asymptotic upper certificate or any claim that the five other parameter sets are realizable.

For clarity, the (154,51,8,21) parameter row violates a known Krein inequality, and the (460,153,32,60) SRG is known nonexistent (Bondarenko et al., 2018, [DOI](https://doi.org/10.1007/978-3-319-72456-0_7)). Neither exclusion is needed here; retaining necessary arithmetic candidates is intentional.

## 9. A distinct nonregular triangle-free-factor exclusion

A published theorem of Jian Wang, Weihua Yang and Fan Zhao, *Triangle-free graphs with large minimum common degree*, Discrete Applied Mathematics 378 (2026), 747–754, [DOI](https://doi.org/10.1016/j.dam.2025.09.030), [arXiv:2408.05547](https://arxiv.org/abs/2408.05547), Theorem 1.4(ii), states that a triangle-free n-vertex graph (n>=8) with minimum common degree over nonedges greater than n/8 is homomorphic to C5. This external theorem yields the following elementary new application.

**Corollary F.** In any three-coloring with even one triangle-free color factor, m<=n/8. No regularity is needed.

Proof. Suppose m>n/8, and let G be the triangle-free factor. Then G is maximal triangle-free, since every nonedge has a common neighbor. By the quoted theorem G is homomorphic to C5. If any homomorphism class is empty, the image is contained in a path and G is bipartite. A maximal triangle-free bipartite graph with positive common degree on nonedges is complete bipartite (adding a missing cross edge never makes a triangle). For an edge across its parts, no vertex can be joined in the other two colors to both endpoints, contradicting m>0.

Otherwise all five classes V_i of the C5 homomorphism are nonempty, and maximal triangle-freeness forces every edge between consecutive classes to be present in G: adding a missing one cannot make a triangle in a C5-homomorphic graph. Thus G is exactly a complete blowup of C5. For any G-edge xy with x in V_i and y in V_(i+1), the common non-G neighbors lie precisely in V_(i+3), with indices mod 5. The common neighbors in each of the other two colors must be disjoint subsets of that class of size at least m, so |V_(i+3)|>=2m for every i. Summing gives n>=10m, impossible for m>n/8. This proves the corollary.

The argument extends to positive-weight finite templates on at least two vertices with a triangle-free color graph and strict weighted nonedge common degree >1/8: approximate weights by positive rational weights keeping strict inequalities and blow up to integer multiplicities, assigning all intraclass edges another color. The minimum weighted color degrees are at least the stipulated common degree (each vertex has a nonedge in each color, unless it is universal in that color, which would violate the other colors' positive codegree constraints). Thus internal pairs also meet the lower bound. Equivalently one can apply the unweighted homomorphism theorem to the triangle-free weighted factor's independent blowup directly and use the cross-class argument. Every strict counterexample to P9.2 therefore has monochromatic triangles in each color, even after passing to any genuine weighted template with the same strict property.

Theorems D,E and Corollary F considerably narrow the structural possibilities, but do not prove that an arbitrary optimum has regular factors, a strongly regular factor, or a triangle-free factor. The unrestricted exact limit remains open. All new results are author-level partial theorems; independent mathematical review and scoped priority checks are requested.


## 10. Balanced strongly regular quotient with arbitrary intraclass colors (Theorem G)

**Theorem G.** Suppose a three-coloring of K_n admits a partition into k>=2 classes of the same size s, such that in one color A every cross-class rectangle is either completely A or entirely non-A, and the graph of A-rectangles on the k classes is nonempty, noncomplete and strongly regular. No restriction is imposed on the internal colorings or on the division into colors B,C of the remaining cross-class rectangles: they may be highly nonregular and genuinely mixed. Then m<=n/8. If m=n/8, necessarily k=16, all three cross-class colors are homogeneous on every rectangle, and their quotients have parameters (16,5,0,2). Conversely any such balanced Clebsch decomposition with arbitrary intraclass colors attains m=n/8. In particular this covers a single balanced clique extension or independent blowup of a strongly regular graph, and subsumes Theorem E (s=1).

### 10.1. Block projection with an exact mixing loss

Assume m>=n/8>0. Let K be the block-diagonal matrix with an all-ones s-by-s block on each class, including the diagonal. From here on A,B,C mean only the cross-class adjacency matrices, so K+A+B+C=J. Let a be the degree of A and b,c the average cross-class degrees of B,C. A is regular, a=s d0, with d0 the degree of its SRG quotient. Let mu=s mu0, where mu0 is the quotient nonedge common degree. Every cross-class non-A pair has common A degree exactly mu even in the full coloring: intraclass A edges cannot contribute because there are no A edges across this rectangle. Thus mu>=m. Every cross-class A pair has both B and C common degree at least m in the cross-class graphs, since intraclass B or C edges cannot contribute across an A rectangle. In particular b,c>0 and mu<a. The inclusive sparse census of section 8.4 applied to the k-vertex quotient shows that if d0<=(k-1)/3 and mu0>=k/8, then d0=(k-1)/3. Consequently a>=(a+b+c)/3.

Write the mean degrees of B,C at individual vertices as b+h_v and c-h_v and V=(1/n)sum h_v^2. The span of K,A,B,C has an orthogonal basis with squared norms ns,na,nb,nc. Orthogonal projection onto it is denoted P. Write the means x',y,y',z,T as in section 8, using only cross-class graphs. In particular

    A^2 = a K + lambda_A A + mu(B+C),
    P(B^2) = nu_B K + x' A + lambda_B B + y C,
    P(C^2) = nu_C K + z A + y' B + lambda_C C.

For a vertex v and an external class j in the non-A complement, let b_vj,c_vj be its B,C-neighbor counts there, with b_vj+c_vj=s. Define L=(1/(ns))sum_(v,j) b_vj c_vj. Then

    nu_B=(1/(ns))sum b_vj^2=b-L,
    nu_C=c-L,
    0<=L<=(bc-V)/(b+c).

The last inequality follows by Cauchy-Schwarz within each vertex's (b+c)/s available external classes: sum_j b_vj^2 >= s (b+h_v)^2/(b+c), then average. L measures mixed cross rectangles, and L=0 forces every non-A cross rectangle to be wholly B or wholly C: each vertex must be monochromatic to each other available class, and symmetry forces all vertices of the two classes to agree.

Both A circle B and A circle C have zero same-class coefficient. The coefficient of K in B circle C is exactly L. Trace symmetry and row sums give

    b mu+a x'+T=ab,
    c mu+a z+T=ac,
    c y+b y'+T+s L=bc-V,
    lambda_A=a-s-(b+c)mu/a,
    lambda_B=b+V/b-s nu_B/b-(a/b)x'-(c/b)y.

Here x',z>=m by the A-edge constraints. For a cross edge B or C, common degree in the opposite color may receive a contribution from internal edges. Count triangles with two vertices in one class and a third in another, whose two cross edges have colors B and C. Each such unordered same-class pair plus external vertex contributes at most one to the unordered-root sum of the opposite-color common-degree inequalities on cross B,C edges (exactly one if the internal edge is B or C, none if A). There are ns L such pairs with mixed cross colors. Hence, after dividing the ordered-root sums by n,

    c y+b y' >= m(b+c)-2s L,
    V <= bc-m(b+c)-T+s L.                         (10.1)

Since A^2 is in the projection span, the general symmetric-matrix identity of section 3 gives

    0 <= (<A^2,B^2>-||P(A circle B)||^2)/n
       = s a nu_B+a lambda_A x'+b mu lambda_B+c mu y
         -(b^2/a)mu^2-(a^2/b)x'^2-T^2/c
       = -E_s+mu V-s(a-mu)L,                     (10.2)

where direct substitution yields

    E_s=(1/b+1/c)T^2+T(-a-s+mu-(b+c)mu/a)
          +bc mu-bc mu^2/a.

In the last line the difference from section 8 is exact: the role of 1 is taken by s, and the deficit nu_B=b-L subtracts s(a-mu)L. Notice that (10.2) holds even though neither B nor C need commute with K. When L=0 this recovers the dense-SRG obstruction with effective class size s.

### 10.2. Scalar reduction

Temporarily divide a,b,c,mu by m and retain a,b,c for normalized degrees. Write u=mu/m, t=T/m^2, v=V/m^2, ell=sL/m^2, epsilon=s/m, D=a+b+c and h=b+c. Relabel B,C so b<=c. Put e=8-D>=epsilon>0. All a,b,c are positive, a>=D/3, a>2, u>=1 and u<a. To see a>2, the original triangle count gives 6m<=n-2, so D>6-epsilon; the A path count gives a(a+1-epsilon)>=D. A nonempty noncomplete connected SRG quotient has k>=4 (k=3 has no such regular graph), so epsilon<=8/k<=2. If a<=2, convexity gives a(a+1-epsilon)<=6-2epsilon<D, a contradiction. The first two mixed row sums and x',z>=m imply b,c>=a/(a-u)>1 and

    1<=u<=U(t):=a-(a+t)/b,
    0<=t<=T_A:=ab-a-b,
    v<=V_0+ell,   V_0=bc-b-c-t,
    ell<=epsilon(bc-v)/h.

Normalize (10.2) and define

    F=E_s/m^3=(1/b+1/c)t^2+t(-a-epsilon+u-hu/a)+bc u-bc u^2/a,
    G=F-u v+(a-u)ell<=0,
    H_0(t,u)=(1/b+1/c)t^2+t(h-8+u(2-h/a))+u h-bc u^2/a.

Put T_B=bc-b-c, T_0=min(T_A,T_B). Let R=V_0-v+ell>=0. The exact relation is

    G=H_0(t,u)+t(e-epsilon)+u R+(a-2u)ell.        (10.3)

If a>=2u, since v>=0 and v<=V_0+ell, we obtain

    G>=H_0(t,u)+(a-2u)max(0,t-T_B).               (10.4)

If a<=2u, substitute v=V_0+ell-R into the ell bound to get
ell<=epsilon(h+t+R)/(h+epsilon). The coefficient
u-(2u-a)epsilon/(h+epsilon)>0 because a>u. Dropping this nonnegative multiple of R and replacing epsilon by e gives

    G>=H_0(t,u)-(2u-a)e(h+t)/(h+e).               (10.5)

We prove that these lower bounds are positive except for the Clebsch scalar equality. The old H_0 certificate in section 8.3 is valid for a>=D/3, 2<=b<=c, D<=8, a>2, 0<=t<=T_0, 1<=u<=U(t); its coefficient proof does not require the separate triangle-count lower bound on D. It gives H_0>=kbar(2kbar-5)^2, kbar=D/3, with zero possible only for a=b=c=5/2, t=T_0=5/4, u=1. The endpoint quadratics Q_1(t)=abc H_0(t,1), Q_U(t)=abc H_0(t,U(t)) have the coefficients A1,B1,C1,AU,BU,CU displayed in section 8.2.

### 10.3. High-u case

Suppose u>=a/2. Then b>=2 and c>=b. Let r=a(b-2)/2. The interval for u gives t<=r. Also r<T_A because T_A-r=b(a/2-1)>0. Since a<=8-2b and c>=b>=2,

    r <= (4-b)(b-2) <= b(b-2) <= T_B,

so t<=r<=T_0. The right side of (10.5) is concave in u; on [a/2,U(t)] it suffices to check its endpoints. At u=a/2 it is H_0(t,a/2)>0 by the old certificate (the zero case there has a=5/2,u=1<a/2).

At u=U(t), since 2U(t)-a=2(r-t)/b, the corrected endpoint is the quadratic

    H_0(t,U(t)) - 2e(r-t)(h+t)/(b(h+e)).

Its leading coefficient is positive (AU/(abc)>0 as in section 8.2, and the correction adds a nonnegative leading coefficient). The derivative at r is strictly negative. To verify this, clear the positive denominator abc(h+e); minus the derivative numerator is

    P=-(2 AU r+BU)(h+e)-2ac e(h+r).

Using precisely the two degree simplex parametrizations from section 8.3, homogenize r as a(b-2Hs)/2, e as 8Hs-a-b-c, and h+r in the last factor as h Hs+r. The [new exact checker](../sims/srg_quotient_agent144.py) verifies that in BOTH cases P has all 56 degree-five monomials with positive coefficients, minimum 16384/243. Therefore the quadratic is decreasing on [0,r] and its minimum at r is H_0(r,a/2)>0. This contradicts G<=0.

### 10.4. Low-u case, b<=2

Suppose u<=a/2 and 1<b<=2. In (10.4) the added term is nonnegative, so it suffices to prove H_0>0 for 0<=t<=T_A, 1<=u<=U(t). Concavity in u reduces to Q_1,Q_U. For each quadratic Q=At^2+Bt+C, write t=theta T_A, 0<=theta<=1, to obtain

    Q(t)=C(1-theta)^2+(B T_A+2C)theta(1-theta)+Q(T_A)theta^2.

If T_A=0 use t=0. At zero H_0(0,1)=h-bc/a>=h/2>0 because h<=2a. For U(0)=a(b-1)/b>0, H_0(0,U(0))=U(0)[b+c(2-b)]>0. At T_A both endpoints coincide. The following three polynomial inequalities on the entire degree polytope suffice:

    Q_1(T_A) >= abc/8,
    B1 T_A+2C1 >=0,
    BU T_A+2CU >=0.

The closed degree polytope b in [1,2], a>=2, c>=b, 2a>=b+c, a+b+c<=8 has the seven vertices

    (2,1,1), (2,1,3), (2,2,2), (8/3,1,13/3),
    (8/3,2,10/3), (4,2,2), (6,1,1).

The checker enumerates all independent intersections of three bounding planes over the rationals, checks feasibility and matches precisely this list. By the elementary convex hull theorem and Caratheodory in R^3, its hull is covered by the convex hulls of all 35 four-element subsets. On any such hull substitute the four vertices' homogeneous barycentric linear combinations for (a,b,c), with sum Hs, homogenize the displayed polynomials to degree six (the abc/8 term becomes abc Hs^3/8). If any coefficient is negative, split the longest edge at its exact rational midpoint, recursively verifying both child hulls; their union covers the parent hull. Deduplicate identical ordered-independent vertex sets, a harmless reuse of the identical polynomial test. The standard-library checker verifies 393 distinct nodes, 212 accepted nonnegative-coefficient leaves, maximum depth seven (a hard depth cap 14 is asserted). This is an exact finite cover of a continuum, not a grid test or numerical optimization. Thus the middle Bernstein coefficient is nonnegative and both endpoints strictly positive, proving H_0>0. No degree lower bound b>=2 was assumed in this case.

### 10.5. Low-u case, b>=2

If t<=T_0, section 8.3 proves H_0>=0 with the unique scalar equality. It remains to exclude t>T_0. Since t<=T_A, this implies T_B<T_A and a>c>=b>=2. For t in [T_B,T_A] the bound (10.4) is concave in u, and its endpoints after multiplying by abc are

    Q_1^+(t)=Q_1(t)+abc(a-2)(t-T_B),
    Q_U^+(t)=Q_U(t)+ac(a(2-b)+2t)(t-T_B).

Here U(t)<=a/2 since t>=T_B>=r as proved above. Both endpoint polynomials are quadratics. At t=T_B their values are strictly positive by the old certificate (a>c). At t=T_A they coincide, since U(T_A)=1. With a,b fixed and t=T_A fixed, differentiation of H_0(t,1)+(a-2)(t-T_B) with respect to c gives -T_A^2/c^2<0. Thus its value for c<a exceeds the value obtained by setting c=a, which is exactly

    (2/a+1/b)T_A^2+(a-6)T_A+a
       >= 3T_A^2/a+(a-6)T_A+a >=0.

For the last inequality use 0<=T_A<=a(a-2), 2<a<4 and the Q_gamma argument in section 7.2 (square endpoint for a<=18/7; strictly negative discriminant otherwise). Hence the endpoint at T_A is strictly positive.

For t=(1-theta)T_B+theta T_A, the middle Bernstein coefficient of a quadratic At^2+Bt+C is 2A T_B T_A+B(T_B+T_A)+2C. For each of Q_1^+,Q_U^+, this coefficient is nonnegative: subtract the even stronger lower target 2abc kbar(2kbar-5)^2 and use the largest-case homogeneous parametrization from section 8.3. The exact checker verifies the resulting two degree-six polynomials each have 77 positive coefficients, minimum 5120/243, all omitted coefficients zero. Explicitly their homogenized coefficients are

    Q1+: (A1, B1+abc(a-2Hs), C1-abc(a-2Hs)T_B),
    QU+: (AU+2ac, BU+ac(a(2Hs-b)-2T_B), CU-ac a(2Hs-b)T_B),

where T_B=bc-Hs(b+c), T_A=ab-Hs(a+b) and the coefficients without + are already homogenized as in section 8.3. Thus both corrected quadratics are strictly positive throughout [T_B,T_A], a contradiction.

### 10.6. Equality and reproducibility

Only the low-u, b>=2, t<=T_0 case remains. If G<=0, H_0>=0 and (10.3) imply H_0=0, hence a=b=c=5/2, u=1, t=T_0=5/4. Because t>0 and a-2u>0, (10.3) also forces epsilon=e=1/2, ell=R=0, v=0. Therefore n=16s, m=2s, k=16, and the quotient A has d0=5, mu0=2, lambda0=0. The condition L=0 forces B,C to be homogeneous on every cross rectangle. In the quotient every nonedge of each color has common degree at least m/s=2: homogeneous cross rectangles ensure no intraclass vertex contributes to any opposite-color cross-pair count. Apply Theorem E to the quotient to get all three Clebsch parameters. Conversely all internal pairs get external common degree 5s in every color, and every cross nonedge has common degree 2s in its indicated color, regardless of internal edges. This proves sharpness and equality.

The new checker imports only the earlier exact polynomial arithmetic and uses rational coefficient tests, bounded rational simplex subdivision, and 39 independent exact matrix fixtures (including randomized mixing and arbitrary internal colors, and three equality controls). The continuous-domain inequalities are verified by the explicit coefficient identities and hull covering, not inferred from fixtures. This is still a structural partial theorem; there is no proof that an unrestricted counterexample must admit such an SRG quotient.

## 11. Triangle-free quotient with unequal classes (Corollary H)

The triangle-free-factor exclusion has a useful module version requiring neither equal class sizes nor homogeneous B,C rectangles. Suppose a partition into at least two nonempty classes has a triangle-free quotient Q in one color A, with all A cross rectangles homogeneous (each full A or empty A), arbitrary internal colors, and arbitrary B,C mixing. Delete all intraclass A edges, obtaining the triangle-free graph A_ext. Assume m>n/8. A universal A class would make any A cross edge from that class have no possible B or C common neighbor; this is impossible. Hence each class has a cross non-A class. Every cross non-A pair has at least m common A_ext neighbors, because intraclass A edges cannot contribute across a non-A rectangle. Every same-class pair has the same external A neighborhood of size at least m, by the cross non-A condition. Thus A_ext is triangle-free with minimum nonedge common degree >n/8. The ordinary triangle count ensures n>=8. Wang-Yang-Zhao's theorem from section 9 applies, and positivity of common degree makes A_ext a maximal triangle-free graph, hence a complete bipartite graph or complete C5 blowup as in section 9. On an A_ext edge, the B,C common neighbors still lie in its common non-A_ext neighborhood, regardless of internal colors or mixing. The bipartite case is impossible, and in the C5 case all five parts must have weight at least 2m (in vertex counts). Hence n>=10m, contradiction. So m<=n/8. The stronger balanced-SRG quotient theorem is independent of this external homomorphism result.
