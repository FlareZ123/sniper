# Fourier loss and an ellipse exclusion for odd planar distance products

Agent 27, independent companion investigation of Cambie et al., arXiv:2603.07088v1, Conjecture 4(i) (Erdős 1045). **Candidate theorem, analytic proof plus two small exact certificates; independent review and literature priority pending.** This does not resolve the unrestricted conjecture or the separate local-stability original.

## Statement

For n odd, n >= 7, let z_1,...,z_n be distinct planar points of diameter at most 2. If they lie in a filled ellipse with semiaxes a >= b >= 0 and a+b <= 2, then

    Delta(z) = product_{i<j} |z_i-z_j|^2 < e n^n
             < n^n sec(pi/(2n))^(n(n-1)).

The same conclusion holds if the points lie in a strip of width <= 1, without an ellipse assumption. The strict comparison is with the regular odd diameter-two polygon. For n=5 the unrestricted inequality is already in Proposition 15 of the source. The ellipse and strip results are independent of the concyclic proof of Agent 20.

## 1. A global Fourier lower bound for circular Vandermonde loss

Let n >= 3, |w_i|=1, S_j=sum_i w_i^j, and D=n log n-log Delta(w). Then

    D >= sum_{j=1}^{n-2} c_{n,j}|S_j|^2,

where all c_{n,j}>0, with the following explicit formulas and lower bounds (m=n-j):

    c_{n,j} = integral_0^infty [2 sum_{h=1}^{m-1}(m-h)sinh(hu)]
                         / Q(cosh u) du,
    Q(t) = (T_n(t)-1)/(t-1),

    c_{n,j} = 1/j-2/n + (1-j/n) sum_{l>=1}
             [2ln/((ln)^2-j^2)-2ln/((ln)^2-1)],
    c_{n,j} >= max(1/j-2/n, 2m(m^2-1)/n^4).

Here T_n is the Chebyshev polynomial. We prove these inequalities without assuming that the w_i are ordered, nearly regular, or distinct except to avoid infinite logarithms.

Put f(t)=-log(2(1-t)). For s>1,

    H_s(t) = [1-Q(t)/Q(s)]/(s-t)

is a polynomial of degree at most n-2. Since Q(cos theta)=(sin(n theta/2)/sin(theta/2))^2 >=0 and Q(s)>0, H_s(t)<=1/(s-t) for -1<=t<1, with equality at the nontrivial regular n-gon inner products. Their roots are double except t=-1 for even n. Thus

    H(t)=-log 2 + integral_1^infty (H_s(t)-1/s) ds

is a polynomial minorant of f, matching its values and angular derivatives at all nontrivial regular angles. The polynomial coefficient integral converges: near s=1 the difference quotient of Q has a removable singularity; for s large H_s(t)=1/s+O(s^-2) uniformly on the compact interval (and hence coefficientwise in its finite-dimensional polynomial space).

Write H(cos theta)=c_0+2 sum_{j=1}^{n-2} c_{n,j} cos(j theta). For s=cosh u, the Fourier expansion of 1/(s-cos theta) has coefficient e^(-|j|u)/sinh u. Also Q(cos theta)=sum_{h=-(n-1)}^{n-1}(n-|h|)exp(ih theta), with Q(cosh u)=sum_h(n-|h|)exp(hu). Multiplying these expansions, the coefficient of H_s at j>=1 simplifies by cancellation of h<=j to

    sum_{h=j+1}^{n-1}(n-h)(exp((h-j)u)-exp(-(h-j)u))
      / (sinh u Q(cosh u)).

Integrate with ds=sinh u du to obtain the displayed positive integral. Moreover Q(cosh u)=(sinh(nu/2)/sinh(u/2))^2 <= exp(nu)/u^2. The numerator is >=2u sum_{h=1}^{m-1}(m-h)h, so integration gives (12/n^4)sum (m-h)h = 2m(m^2-1)/n^4.

For the other formula, sample H(cos theta) and its angular derivative at theta_l=2pi l/n. Denote the normalized DFTs by Fhat_j and Ghat_j, with negative-exponent convention. Set c_{n,n-1}=0. For 1<=j<=n-1, Fourier aliasing gives Fhat_j=c_{n,j}+c_{n,n-j} and Ghat_j=i(j c_{n,j}-(n-j)c_{n,n-j}). The derivative samples are 0 at l=0 and -cot(theta_l/2) at l!=0. The elementary identity sin(2jx)cot x=1+cos(2jx)+2 sum_{k=1}^{j-1}cos(2kx), summed at x=pi l/n, l=1,...,n-1, gives Ghat_j=i(1-2j/n). Thus c_{n,1}=Fhat_1=1-2/n and c_{n,j}=(1-j/n)Fhat_j+(1-2j/n)/n.

To find Fhat_j-Fhat_1 the unknown zero-angle sample cancels. Use -log|1-r exp(i theta)|^2=sum_{h!=0} r^|h| exp(ih theta)/|h| for 0<r<1; DFT differences converge to those of H as r increases to 1. Group the aliases around positive multiples ln of n to get

    Fhat_j-Fhat_1 = 1/j-1
         + sum_{l>=1} [1/(ln-j)+1/(ln+j)-1/(ln-1)-1/(ln+1)].

Interchanging grouped limits is valid: the absolute derivative of r^x/x is bounded by (1+1/e)/x^2 uniformly in 0<r<1; the differences of nearby terms are summably dominated. Substitution proves the series formula; its summands are nonnegative for j>=1. These derivations also hold for even n, including the alias at n/2.

Finally sum H over unordered pairs. Its nonconstant terms give sum c_{n,j}|S_j|^2 plus a constant depending only on n. At the regular n-gon the minorant is exact, S_j=0 for 1<=j<=n-2, and Delta(w)=n^n. This identifies the constant and proves the loss bound.

## 2. An ellipse estimate

Take a>=b>0, c=(a+b)/2, q=(a-b)/(a+b). Translate and rotate so that the boundary is z=c(w+q/w), |w|=1. The maximum absolute Vandermonde product over the filled ellipse is attained on its boundary by the maximum-modulus principle applied to each coordinate. This enlargement does not have to preserve the original diameter condition, since the following estimate is on the entire ellipse.

On the boundary, z_i-z_j=c(w_i-w_j)(1-q/(w_i w_j)). Absolute convergence for q<1 yields the exact identity

    log(Delta(z)/(n^n c^(n(n-1))))
       = -D + sum_{k>=1} (q^k/k) Re(S_{2k}-S_k^2).

Fix 1<=L<=n-2 and positive lower bounds d_j<=c_{n,j} satisfying d_j>=q^j/j for j<=L. Complete squares for Re S_j=x, Im S_j=y. The retained j-th quadratic and linear terms are

    -(d_j+q^j/j)x^2 -(d_j-q^j/j)y^2
       + 1_{j even}(2q^(j/2)/j)x.

Their upper bound is zero for odd j and q^j/[j^2(d_j+q^j/j)] for even j. With |S_k|<=n in the discarded tails this gives

    B(n,q,L) =
       sum_{even j<=L} q^j/[j^2(d_j+q^j/j)]
       + n^2 sum_{k>L} q^k/k
       + n sum_{k>floor(L/2)} q^k/k.

The normalized logarithmic product is <=B. For fixed d_j this expression increases with q; the coefficient conditions also hold at all smaller q if they hold at a chosen upper endpoint.

### Uniform bound q<=1/2, odd n>=21

Set L=(n-1)/2 and d_j=1/j-2/n. The requirement q^j<=1-2j/n follows from convexity of q^j minus the linear right side on [1,L]: it holds at 1 and L, using n(1/2)^L<=1. For the main sum at even j<=n/4 use d_j>=1/(2j), giving an upper bound -log(1-q^2)<=q^2/(1-q^2). For even j>n/4 use d_j>=1/(nj), giving a bound 4q^(n/4)/(1-q^2). The two tails are bounded respectively by 2n q^(n/2)/(1-q) and 4q^(n/4)/(1-q), by the geometric series and the first tail index. Since n>=21 is odd, at q=1/2 we have q^(n/4)<=q^5 and n q^(n/2)<=21 q^10. Hence

    B <= 1/3 + [4/(1-1/4)+4/(1-1/2)]/32
                 + 42/[(1-1/2)1024]
      = 213/256 < 1.

### Remaining odd n=7,9,...,19

Set L=n-2 and use d_j equal to the maximum of the integral lower bound and the series lower bound truncated at l=16. These are exact rational numbers. The accompanying Python certificate checks d_j>=2^(-j)/j and B<1, replacing each tail after k=40 by 2^(-41)/(41(1-1/2)). The certified upper bounds rounded upward to six decimals are, in increasing n:

    0.965684, 0.547890, 0.347736, 0.249691,
    0.200375, 0.174522, 0.160192.

Thus for all odd n>=7 and q<=1/2, c<=1 implies Delta(z)<e n^n. The benchmark logarithmic gain is n(n-1)(-log cos(pi/(2n)))>=pi^2(n-1)/(8n)>=3pi^2/28>1. The inequality -log cos x>=x^2/2 follows by integrating tan x>=x. This proves the claimed strict comparison in this range.

## 3. Covering a thin strip by an ellipse

Every diameter-at-most-2 set in a strip of width at most 1 lies in a translate of the ellipse with semiaxes 6/5 horizontally and 4/5 vertically (orient the strip horizontally).

Let A=diag(6/5,4/5). Take a smallest enclosing disk of A^-1 times the finite point set. If its radius R>1, at most three contact vectors u_i on the unit circle, after centering and dividing by R, have 0 in their convex hull. Indeed the center of a smallest disk lies in the convex hull of its contacts (otherwise a small shift toward all contacts reduces the radius), and planar Caratheodory then applies. The original constraints imply |A(u_i-u_j)|<=2 and (4/5)|u_{iy}-u_{jy}|<=1. We show that these conditions prohibit 0 from their convex hull, by a finite *exact* geometric certificate, not a heuristic numerical grid.

Parametrize the right semicircle as ((1-t^2)/(1+t^2),2t/(1+t^2)), -1<=t<=1, and negate for the left. Round t to the nearest j/200 and then round the two resulting coordinates to the nearest multiple of 1/10000. The angular derivative is <=2, so the error in each coordinate is <=1/200+1/20000<51/10000. Put K=10000,E=51, and store the resulting distinct sample points as integer pairs p=K times the rounded vector. There are 800 points. Every true contact maps to one of them with the indicated uniform error.

Compatible true contacts therefore map to pairs p_i,p_j satisfying, with d=p_i-p_j,

    36d_x^2+16d_y^2 <= (10K+15E)^2,
    4|d_y| <= 5K+10E.

The first follows from |A error|<=sqrt(52)E/(5K)<1.5E/K per point, and the second from the vertical coordinate errors. Furthermore 0 must be within 2E in integer coordinates of the convex hull of the rounded contact vectors, by taking the same barycentric weights. If this hull contains the origin in a nondegenerate triangle, the three pairwise cross products have the same weak sign in cyclic order. Otherwise the closest point lies on a segment or vertex, or the triangle is degenerate; the distance to some segment is at most 2E. These conditions are checked using only exact integer comparisons (projection tests and squared cross products).

The accompanying C++ certificate enumerates every compatible pair and every compatible triple. Its actual output is

    points=800 compatible_pairs=190022 triangles=23713718 near_segments=0 origin_triangles=0

It includes repeated sample points through the diagonal pair checks, and distinct triples suffice thereafter. Thus the supposed R>1 is impossible. Transform the enclosing unit disk back to obtain the asserted translate of the ellipse. This ellipse has c=1 and q=1/5, already covered by Section 2.

For any ellipse with a+b<=2 but q>1/2 we have b<1/2 and hence strip width<1. The degenerate case b=0 is also a strip. Section 3 completes the theorem for every permitted ellipse and strip.

## 4. Scope and reproducibility

This excludes nonconcyclic configurations beyond the previously proved disk class. For example take the triangle (6/5,0), (-3/4,+sqrt(79)/20), (-3/4,-sqrt(79)/20) in the ellipse with semiaxes 6/5,4/5. Its two longest sides equal 2, it is acute, and its minimum enclosing radius is 40/39>sec(pi/(2n)) for n>=9. Add distinct interior points to obtain nonconcyclic diameter-two examples with the same enclosing radius. The Fourier-ellipse criterion excludes them without the small-circumdisk hypothesis.

Replay from the problem directory:

    python3 sims/ellipse_fourier_agent27.py
    g++ -O3 -std=c++17 sims/strip_ellipse_agent27.cpp -o /tmp/strip_ellipse
    /tmp/strip_ellipse

The small-order certificate uses exact Python fractions. The strip certificate is a uniform rounding enclosure followed by exhaustive integer enumeration; no floating-point tolerance or inference from a random sample is involved. All integer products fit signed 64 bits except the squared-cross test, for which signed 128-bit arithmetic is used.

The unrestricted global problem remains open: a counterexample must now escape the prior disk and circle criteria, every capacity-at-most-one enclosing ellipse, and every width-one strip. The new Fourier inequality is valid without the ellipse hypothesis and may be useful for other geometric deformations. The broad Fekete-point and ellipse-capacity literature needs a more complete priority assessment; this manuscript claims a candidate companion, not a verified new original solution. No independent review or Lean formalization has been completed.
