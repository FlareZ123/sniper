# Vígh chord bound for every fivefold-symmetric polygon

Agent 36, 2026-12-08. Full proof of the fivefold-symmetry subclass of the [Vígh chord conjecture](https://arxiv.org/abs/2610.08168v1). Supersedes the outer-circle restriction in [the earlier fivefold theorem](fivefold-cyclic-agent36.md). Independent review and full-text priority comparison pending; the unrestricted original remains open and no verified solution count is claimed.

**Theorem.** Every nondegenerate convex polygon P invariant under a rotation by 72 degrees admits a genuine containing quadrilateral Q, each side parallel to a segment joining two vertices of P, with

    area(Q) <= (3/sqrt(5)) area(P).

The inequality is strict unless P is a regular pentagon. The same holds for any nonsingular affine image of such P, with the possible equality case affine-regular pentagons (known to attain the constant). There is no vertex-count or reflection-symmetry assumption.

## 1. Boundary ears and a two-orbit inscribed polygon

Normalize the rotation centre to 0 and the largest radius to 1. Put d=pi/5, c=cos d=(1+sqrt(5))/4, s=sin d, r=cos(2d)=c-1/2, S=sin(2d)=2sc. We use

    c*c=c/2+1/4,  s*s=1-c*c,  S*S+r*r=1,
    r*c=1/4, S*s=c-1/4, 4/5<c<81/100.

Choose a farthest vertex and rotate coordinates so that two consecutive members of its regular pentagon orbit are p=(c,-s), p'=(c,s). Let x=h_P((1,0)), so c<=x<=1. If x=c, all five sides of the orbit pentagon support P, and P is exactly that pentagon. Its chord bound is known (or use the four normals in Section 2 with all unshifted legs and x=c, yielding ratio 3/sqrt(5)). Hence suppose t=x-c>0. Choose an actual vertex q=(x,y) attaining the support. Reflect coordinates if needed, so 0<=y<=sqrt(1-x*x)<s. This does not impose reflection symmetry on P. Define

    a=s+y, b=s-y, L1=sqrt(a*a+t*t), L2=sqrt(b*b+t*t),
    u=atan(t/a), v=atan(t/b).

The points p,q,p' are in their stated cyclic order in the sector between the two outer vertices. Together with all their rotations, p and q form a convex inscribed decagon H with alternating edge lengths L1,L2. They are actual extreme vertices of P, because q was chosen among its vertices. The outward unit normals to pq and qp' have phases -u and v; let their supports in P be h1,h2. We have 0<u<=v, u+v<=d: indeed cos(u+v)>0 since

    a*b-t*t = s*s-y*y-t*t >= 2*c*t > 0,

and tan(u+v)=2*s*t/(a*b-t*t)<=s/c. Write the unnormalized support numbers

    H1=L1*h1, H2=L2*h2,
    P1=c*a+s*t, P2=c*b+s*t.

The chord endpoints give H1>=P1 and H2>=P2. Also h1,h2>=c because the regular orbit pentagon contains the radius-c disk; h1,h2<=1 since P lies in the unit disk.

**Ear inequality.** For any inscribed polygon made from a cyclically ordered subset of actual extreme vertices of P, the exterior regions cut off by its consecutive chords are interior-disjoint: insert the noncrossing chords into P to obtain the inner polygon and its exterior ears. For an inner edge of length L, outward normal n and support distance e from 0, the corresponding ear contains the triangle on that edge with a vertex attaining h_P(n), of height h_P(n)-e. Sum these triangle areas plus the inner polygon area (half the sum of L*e). This proves area(P)>=(1/2)sum L*h_P(n), with zero-height ears allowed. Apply it to H to obtain

    A=area(P) >= (5/2)(H1+H2).                             (1)

The requirement that the selected points be boundary vertices is essential; the argument does not assert disjointness for arbitrary interior points.

## 2. Four containing trapezoids with common bases

The normal grid j*d from the regular orbit pentagon consists entirely of allowable chord normals (side normals and their reversals). Its even supports are x and odd supports are 1, by 72-degree rotation and the outer vertices. Use the fixed opposite base normals 2d and 7d, supports x and 1. Independently choose the first leg normal 0 or -u, supports x or h1, and the second leg normal 4d or 4d+v, supports x or h2. The shifted legs are the actual chord pq and the appropriate rotation of qp', respectively. The ordered normal gaps of every resulting quadrilateral lie in [2d,3d]=[72,108] degrees. Every adjacent tangent offset is positive: for support numbers e,f in [c,1] and such a gap theta, f-e*cos(theta)>=c-r>0, and sin(theta)>0. Thus the intersections are bounded genuine quadrilaterals, with all four supporting sides present. They all contain P.

The area contribution for two consecutive normals with supports e,f and gap theta is

    G(e,f,theta) = [2ef-(e*e+f*f)cos(theta)]/(2 sin(theta)),

from the adjacent tangent offsets and half support distance times edge length. With the opposite bases, the two contributions adjacent to each leg add independently. Write C=1+x, w=(1-x)/2 and define

    U(theta,h)= C*(h+w*cos(2d+theta))/sin(2d+theta),
    U0=U(0,x)=C*(x+w*r)/S.

Indeed the two adjacent gaps at a shifted leg are 2d+theta and 3d-theta=pi-(2d+theta); the two h*h terms cancel. The minimum area among the four explicit trapezoids is exactly

    M=min(U(u,h1),U0)+min(U(v,h2),U0).                     (2)

We prove M<(3/sqrt(5))*A for t>0.

## 3. Exact piecewise-linear support bound

Set K=3*sqrt(5)/2, so K*(H1+H2) <= (3/sqrt(5))*A by (1). For i=1,2 let a1=a, a2=b, theta1=u, theta2=v, and

    D_i=S*a_i+r*t,   L=S*s+r*t=r*C,
    m=(x*r+w)/S.

The formula L=r*C follows from the golden-ratio identities in Section 1. In particular D1=L+S*y, D2=L-S*y are positive. Since L_i*sin(2d+theta_i)=D_i and L_i*cos(2d+theta_i)=r*a_i-S*t, the leg contribution in (2) is affine in H_i:

    U(theta_i,h_i)=C*(H_i+w*(r*a_i-S*t))/D_i.

At H_i=P_i, its shortfall from U0 is exactly

    U0-U(theta_i,P_i/L_i)
      = C*t*(a_i-s+m)/D_i
      = C*t*(m +/- y)/D_i.                                 (3)

This follows by clearing S*D_i and using S*S+r*r=1. Thus for z_i=H_i-P_i>=0 and lambda_i=t*(m +/- y),

    min(U(theta_i,h_i),U0)-K*H_i
      = U0-K*P_i - [K*z_i+(C/D_i)*max(lambda_i-z_i,0)].

For any z>=0, lambda real and positive K,p, one has

    K*z+p*max(lambda-z,0) >= min(K,p)*max(lambda,0),

by splitting at z=lambda if lambda>0, and nonnegativity otherwise. Since m>0, P1+P2=2*s*x, and K*r>1 (K=6c-3/2, K*r=9/4-3c/2>1), we have C/D1<=C/L=1/r<K. Summing yields

    M-K*(H1+H2) <= 2U0-2K*s*x - t*F(y),

    F(y)= C*(m+y)/(L+S*y)
          + max(m-y,0)*min(K,C/(L-S*y)).                  (4)

No upper support bound was needed to derive (4); the actual disk upper bound was used only to establish the four genuine quadrilaterals and the geometric angle domain.

## 4. Eliminate the asymmetry parameter

We claim for every admissible y>=0,

    F(y) >= 2*C*m/(L+S*m).                                 (5)

Here L-S*m=r-w>0, since x>=c>4/5; all denominators used below are positive. The function f(y)=C*(m+y)/(L+S*y) is increasing, since its derivative has numerator C*(L-S*m)>0. For y>=m this proves (5) immediately. For 0<=y<=m,

    f(m)-f(y)
      = C*(L-S*m)*(m-y)/[(L+S*m)*(L+S*y)]
      <= (C/L)*(m-y).

Also C/(L-S*y)>=C/L and K>C/L. The second term of F(y) therefore covers this difference. This proves (5) without a symmetry assumption on the support values.

## 5. The final one-variable strict inequality

The constant identity 2K*s*S=15/4 follows from S*s=c-1/4=sqrt(5)/4. Consequently

    2U0-2K*s*x
      = [(2-r)*x*x-(7/4)*x+r]/S
      = t*E(x),

    E(x)= [(2-r)*x-2*(1-c)]/S.                            (6)

The factorization uses r/c=2*(1-c) and c*c=c/2+1/4.

We now show that the lower bound in (5) strictly exceeds E(x) on the entire interval c<=x<=1. Multiply by S*(L+S*m)>0 and use S*m=(c-1)*x+1/2, L=r*C. The desired difference is the quadratic

    J(x)=2*(1+x)*((c-1)*x+1/2)
          - ((2-r)*x-2*(1-c))*(r*(1+x)+(c-1)*x+1/2)
        = (9/4-7*c/2)*x*x + (5*c-19/4)*x + c+1/2.

Its leading coefficient is negative, and

    J(c)=15*(1-c)/8>0,    J(1)=5*c/2-2>0.

Strict positivity follows by concavity (also J(x)-J(1)=(1-x)*[(7*c/2-9/4)*(x+1)+19/4-5*c]>=0). Thus (4)-(6) imply

    M-K*(H1+H2) < 0

because t>0. By (1), the best of the four explicit chord trapezoids has area strictly less than (3/sqrt(5))*A. The t=0 case was resolved in Section 1. This completes the proof.

## 6. Consequences and verification scope

The construction uses a constant number of support queries and vertex scans; with cyclic polygon input it is O(n) in an exact real-arithmetic model. It does not need to find the globally minimal chord quadrilateral. Affine maps preserve area ratios and chord parallelism. The same area bound for arbitrary fivefold-symmetric compact planar convex bodies follows by approximating from within by symmetric polygons and taking a convergent subsequence of the four supporting halfplanes: their normal gaps lie in [72,108] degrees and their supports are uniformly bounded, hence the limit is a bounded containing quadrilateral. No bit-complexity claim is made.

The [Lean 4.36.0-rc2 certificate](../sims/Fivefold36.lean) checks thirteen abstract-field scalar theorems, including the golden-ratio factorization, exact leg difference, final quadratic reduction and ordered-field strict positivity. Standard axioms propext, Classical.choice, Quot.sound only; no sorry or Mathlib. The geometric ear decomposition and real trigonometry are analytic, not end-to-end formalized.

This resolves the full fivefold subclass, replacing the cyclic/outer-phase restriction of the earlier proof. Together with the [odd-order >=7 result](rotational-agent36.md) and prior-derived even-order corollary, all rotational symmetries of order >=4 (including their affine images) are now covered. Order three beyond the special hexagons and arbitrary nonsymmetric polygons remain unresolved. The source abstract of Vígh gives the weaker sqrt(2) bound and known pentagon case; the Schubr abstract (2026-11-27) treats local pentagon stability and four hexagon subclasses. Neither retrieved abstract states this global fivefold result. Full-text and wider priority remain unverified; seek independent review. This is a substantial partial theorem, not a complete solution of the unrestricted original.
