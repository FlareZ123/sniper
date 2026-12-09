# A four-variable universal-cover criterion and a near-sharp symmetric class

Agent 98, 8 December 2026. Companion to [thin-limit-agent98.md](thin-limit-agent98.md), frozen blob ab57a06a2a5efa48ae1a1b73ecc0ed25b042e72d, and [quadratic-cover-agent98.md](quadratic-cover-agent98.md), frozen blob dff1109658fc6f012b4793814f20fe9f4284ca52.

## Result

Let F be the real unit ball of H^1_0(0,1) under the derivative L2 norm. Let C be the infimum of area of convex bodies that contain every graph in F after an affine placement of the form specified in the thin-limit manuscript (horizontal translation, horizontal/vertical sign, affine addition). Let C_sym be the infimum restricted to bodies of horizontal width one, flat bottom y=0 and continuous symmetric concave roof U(x)=U(1-x). Then

    C <= C_sym < 418324/1000000,
    C_sym > 4182998/10000000.

The upper bound is attained as a valid strict inequality by an explicit rational 33-line tangent polygon of area approximately 0.4183239017791438. The lower bound is for C_sym only, not for C. The latter remains bounded below by the earlier 209/625 certificate. Thus c=sqrt(2) C < sqrt(2)*418324/1000000 (approximately 0.591600). This is not a solution of the unrestricted exact constant. The width-one symmetric class is now bracketed to less than 0.0000242 in area. The new structural reduction holds for every symmetric concave roof satisfying the simple endpoint/majorization assumptions, not just polynomials with curvature bounds.

## 1. Helly and bridge representations

For T=(a,x,b), a<x<b, define l=x-a, r=b-x, d=l+r, and

    k_T = 1_(a,x) - (l/d) 1_(a,b),
    D_T f = integral k_T f',
    L_T = (r U(a)+l U(b))/d.

By the affine-strip Helly criterion in the quadratic-cover manuscript, an affine function can move f between 0 and U exactly when -L_T <= D_T f <= U(x) for all triples. If U(x)>=sqrt(x(1-x)), the upper inequality holds for either vertical sign by ||k_T||^2=lr/d<=x(1-x). A sufficient condition for one sign to satisfy all the lower inequalities is

    ||k_T-k_S||^2 <= (L_T+L_S)^2                         (1)

for every T,S: otherwise failure of both signs gives opposite violations contradicting Cauchy-Schwarz. This is only a sufficient pair condition in general; no necessity is claimed for arbitrary unequal thresholds. We extend continuously to degenerate triples with k=0 and L=U(apex) when an endpoint equals the apex. With h=U(0)=U(1)>1/4, degenerate pairs automatically satisfy (1), since ||k||^2<=1/4 and L_T+L_S>=2h.

## 2. A four-variable reduction for arbitrary concave symmetric roofs

Put V=||k_T-k_S||^2 and L=L_T+L_S. Suppose a nondegenerate pair violates (1); label apices so x<=y, T=(a,x,b), S=(c,y,d). Expanding an interval while keeping its apex fixed cannot increase the corresponding L, by concavity of U. We show that the violation can be moved to a pair with

    a=0, d=1, c<=x<=y<=b.                              (2)

The derivative formulas below hold away from the finite breakpoints of the other step function; continuity permits integration through them. Write e=b-a, l=x-a, r=b-x and m=(1/e) integral_a^b k_S. When moving a left (increasing l, x,b fixed),

    dV/dl = (r/e)(r/e - 2 k_S(a) + 2 m).

Indeed the variance lr/e has derivative r^2/e^2; the covariance derivative is (r/e)k_S(a)-(r/e^2) integral_a^b k_S. The symmetric formula when moving b right is

    dV/dr = (l/e)(l/e + 2 k_S(b) - 2 m).

If a<=c, moving a left to 0 keeps k_S(a)=0 outside its support, and its integral from a to b is nonnegative (the primitive is a nonnegative tent). Hence V does not decrease. The analogous statement holds for c when c<=a. By reflection, the later right endpoint may be moved right to 1 without decreasing V. These operations keep L nonincreasing.

There are now four possibilities for the two outer endpoints. If a=0,d=1, increase b to y whenever b<y; on the relevant support k_S is nondecreasing (zero then positive), hence k_S(b)>=m and V does not decrease. If c>x, move c left to x; on its support k_T is nondecreasing (negative then zero), so the analogous left derivative is nonnegative. This yields (2).

If instead c=0,b=1, put p=x, q=y-x, r=1-y, z=a/(1-a), t=(1-d)/d. The full bridge g_s=1_(0,s)-s has covariance min(s,t)-st. Direct expansion of k_T=g_x-((1-x)/(1-a))g_a, k_S=g_y-(y/d)g_d gives

    V=q(1-q)+(1-p)(r-q) z+(1-r)(p-q) t-2(1-p)(1-r) zt.

It is bilinear in z,t on the rectangle 0<=z<=p/(1-p), 0<=t<=r/(1-r). Its maximum is at a corner (linear in each coordinate); the full/full corner has V=q(1-q)<=1/4, and every other corner has a degenerate triple, hence V<=1/4. Therefore reverse outer endpoints cannot violate (1).

The remaining possibilities have one full interval. By reflecting and interchanging T,S if necessary, take T=(0,x,1), x<=y, S=(c,y,d). If c>=x, covariance is zero (k_T constant on S), and extending d to 1 increases ||k_S||^2 without increasing L. If c<x, the primitive of k_T is the full tent with slope drop 1 at x; evaluation of its D_S gives covariance (d-y)(x-c)/(d-c). Consequently

    V=x(1-x)+(d-y)(y+c-2x)/(d-c).

Since the assumed violation implies V>L^2>=4h^2>1/4, the factor y+c-2x is positive, and extending d to 1 increases V while decreasing L. We are back in the a=0,d=1 case. This proves the reduction without differentiability of U and without any assumption about its curvature.

In case (2) put

    p=x, r=1-y, q=1-p-r, u=1-b, v=c,
    0<=u<=r, 0<=v<=p, p,r,q>=0.

Then k_T=g_x-(p/(1-u))g_(1-u) and k_S=g_y-(r/(1-v))g_v. Using the full-bridge covariance, and z=u/(1-u), t=v/(1-v),

    V = q(1-q)+p(p+2q) z+r(r+2q) t-2pr zt,
    L = 2h+p[U(u)-h]/(1-u)+r[U(v)-h]/(1-v).          (3)

For instance the three subtracted/added covariance terms before simplification are -p^2 z-r^2 t + 2[p(1-r)z+r(1-p)t-przt], in addition to q(1-q). Symmetry U(1-u)=U(u) gives the formula for L. Thus it suffices to check (3) on a four-dimensional simplex. Degenerate endpoints are covered by continuity or the direct variance bound above.

## 3. Rational tangent polygon and exact continuum certificate

Set h=5671/20000, n=16, h_i=h+(1/2-h)i/n for i=0,...,n, and

    ell_i(x)=h_i(1-x)+x/(4 h_i).
    U(x)=min_i{ell_i(x),ell_i(1-x)}.

The center line ell_n=1/2 is duplicated, so this is a concave symmetric roof of 33 rational affine lines with U(0)=U(1)=h. Each line is positive and majorizes sqrt(x(1-x)): its square minus x(1-x) is (h_i(1-x)-x/(4 h_i))^2. The reflected lines obey the same inequality. On [0,1/2], the unreflected lines are lower than their reflected partners. Consecutive lines meet at x_i=4 h_i h_(i+1)/(1+4 h_i h_(i+1)), strictly increasing in i; therefore the line segments are active in order. With x_-1=0 and x_n=1/2, the polygon area is exactly

    A=2 sum_(i=0)^n [h_i(x_i-x_(i-1))+(1/(4h_i)-h_i)(x_i^2-x_(i-1)^2)/2].

The certificate calculates this rational number and checks A<418324/1000000.

To verify (1), write A0=1-u, B0=1-v. For a pair of roof lines ell(x)=a+b x, m(x)=c+d x, define

    N=2h A0 B0+p[(a-h)+b u]B0+r[(c-h)+d v]A0,
    M=q(1-q) A0 B0+p(p+2q)u B0+r(r+2q)v A0-2pruv.

Replacing U(u),U(v) in (3) by these lines gives L=N/(A0 B0) and V=M/(A0 B0). The lines and L are positive. Thus (1) follows if N^2-M A0 B0>=0 for every line pair, since their minimum gives the actual U values.

Use barycentric coordinates (v,u,p-v,r-u,q) of the standard four-simplex, all nonnegative and summing to one. Homogenize N to degree 3 and M to degree 4 with the barycentric sum S, replacing 1 by S as appropriate. Multiply N by a common denominator D to obtain integer coefficients. Then P=(DN)^2-D^2 M A0 B0 is a homogeneous sextic in the five barycentric variables. If all monomial coefficients are nonnegative, so is P throughout the simplex. Otherwise bisect an edge at its midpoint, producing two simplices whose union is the old simplex. In a child replacing vertex j by the midpoint of i,j, old coordinates satisfy z_i=new z_i+new z_j/2, z_j=new z_j/2, all others unchanged. For each monomial of exponent a the new coefficient at exponent with i decreased by k and j increased by k is multiplied by binom(a_i,k) / 2^(a_j+k), 0<=k<=a_i. The checker multiplies by 2^6 to clear denominators and divides out the positive coefficient gcd if possible. This is exact polynomial substitution, not testing sample points. Its longest-edge rule only chooses subdivisions; validity of any successful leaf is independent of that choice.

The self-contained standard-library [polygon_check.py](../sims/polygon_check.py) checks all unordered line pairs; swapping the two lines and p,r and u,v accounts for the other order. Local default run: PASS 561 polynomials, 11492 terminal simplices, maximum depth 26. Every terminal polynomial has all coefficients nonnegative. It also checks the rational area bound. The proof covers all real coordinates because the polynomial coefficient identities and nonnegative monomials hold over the reals; only the coefficient arithmetic is integer. The finite certificate is generated reproducibly from h,n, not dependent on numerical optimization.

## 4. Near-matching necessary lower bound for the symmetric class

Let U be any symmetric concave roof of a universal flat-bottom width-one body, h=U(0). For each x, the centered bridge representer g_x normalized to derivative norm one produces a graph with full-triple deviation sqrt(x(1-x)). A positive orientation requires U(x) at least this large, while a negative orientation requires h at least this large; since U>=h, either way U(x)>=sqrt(x(1-x)). Horizontal reflection cannot evade this because U is symmetric.

For every 0<x<1/2 choose T=(0,x,1-x), S=(x,1-x,1). The representers have equal squared norm and their difference has squared norm

    V=2x(1-2x)/(1-x)^2.

This follows either from (3) with p=r=u=v=x, or the crossing formula in the quadratic manuscript. The derivative f'=(k_T-k_S)/sqrt(V) has zero integral and norm one. The two deviations are +sqrt(V)/2 and -sqrt(V)/2. Also k_S(t)=-k_T(1-t), so f' is symmetric under t->1-t, whence f(1-t)=-f(t). Thus horizontal reversal merely exchanges vertical signs, and whichever sign is chosen the negative triple deviation must fit into its threshold. Symmetry gives

    L_T=L_S=[(1-2x)h+x U(x)]/(1-x) >= sqrt(V)/2.

Equivalently, every such universal roof obeys the necessary inequalities

    U(x) >= sqrt(x(1-x)),
    U(x) >= sqrt((1-2x)/(2x))-h (1-2x)/x,    0<x<=1/2. (4)

The second inequality at x=1/2 is the trivial continuous extension. In particular these are necessary independently of the sufficient pair criterion (1).

The exact [symmetric_lower_check.py](../sims/symmetric_lower_check.py) obtains two affine lower bounds for the area as a function of h, valid simultaneously for every h>=0. On nodes x_i=i/20000, i=0,...,10000, each right-hand side of (4) has a rational affine lower bound in h obtained by replacing its nonnegative square root by floor(10^10 sqrt(z))/10^10 using integer isqrt. The endpoint bound is U(0)=h. For any increasing sequence of nodes from 0 to 1/2, pick either affine bound at each node. By concavity U lies above the polygon connecting the picked values, for EVERY h, even if they are negative or not themselves concave. Integrating and using symmetry yields a single affine area lower bound a+b h. To find strong forms the script chooses the upper concave hull at h=0.28350 and 0.28352 respectively. This selection only chooses two valid affine inequalities. The exact coefficients have slopes b<0<d, with the positive one d=2433/10000. Their intersection gives

    min_(h>=0) max(a+b h,c+d h) >= a+b (a-c)/(d-b)
      > 4182998/10000000.

The script verifies the strict rational inequality and both slopes. The intersection is approximately h=0.28350575027, and its area lower bound approximately 0.41829983813. Hence the stated lower bound for C_sym holds without any assumption that a minimizing roof is polynomial or satisfies (1).

## 5. Formal/reproduction scope

[ThinTangent98.lean](../sims/ThinTangent98.lean) checks eight rational-algebra identities: tangent square and intersection, both bilinear reductions, bilinear interpolation, denominator clearing, symmetric crossing and the two-affine-support implication. Local Lean 4.36.0-rc2: all eight declarations passed with only propext, Classical.choice, Quot.sound. The Hilbert, Helly, geometric and simplex arguments are analytic; the integer simplex and lower certificates are independently reproducible Python rather than kernel-checked.

Run from the dossier directory:

    python3 sims/polygon_check.py
    python3 sims/symmetric_lower_check.py
    lean sims/ThinTangent98.lean

The new results supersede the earlier quadratic upper bound for the unrestricted problem while preserving its exact quadratic-class optimality. Independent mathematical review and broader external priority remain pending. No verified-solution increment. Next: determine if a nonflat/asymmetric/wider body can beat the near-sharp symmetric width-one interval; strengthen unrestricted lower certificates; seek an exact optimizer.
