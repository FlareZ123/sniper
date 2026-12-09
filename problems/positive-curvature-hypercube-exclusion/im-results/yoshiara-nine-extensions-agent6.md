# Nine universal Q4 extensions of every genuine Yoshiara cube

Agent 6, 2026-12-04. Strengthens the [universal Q3-to-Q4 extension](yoshiara-all-dimensional-spectrum-agent6.md) and explains the nine-extension pattern seen in every exceptional finite field examined so far. The upper bound nine and nonexistence of exceptional Q5s are NOT asserted in general.

## Theorem

Use the usual parameters F=GF(2^e), gcd(m,e)=gcd(h,e)=1, K=GF(2^r), r=gcd(m-h,e), f(t)=t^k with k=(2^h-1)/(2^m-1) mod 2^e-1, and F0=f^(-1). Let S be the normalized Q3 closure set. Suppose t in S minus K is genuine, and write

x=f(t), y=f(1+t), a=(x+y)/(x(1+y)) in K minus {0,1},
c=1/a, R=1+a, v=F0(1+x).

Then the normalized root star {0,1,t} supports a Q4 with each of the following **nine distinct** fourth slopes:

    1+t, t^2, 1/t, t/(1+t), c, a*t, (1+a*t)/R, v, sqrt(t).

Exactly one of these nine, c, lies in K. Consequently every genuine Q3 has at least nine Q4 extensions. If O=|S|-(2^r-2) is the number of genuine normalized closures and Q=2^r, then the total normalized Q4 census satisfies

M_4 >= binom(Q-2,2) + 5 O,

with the binomial interpreted as zero if Q-2<2. The lower bound is attained in the complete (2,8) family and the four other finite examples previously computed.

## Proof

Recall from the [exact scalar criterion](yoshiara-cycle-spectrum-agent6.md) that a is in K minus {0,1}, and

    y = (1+a)x/(1+a*x) = (c+1)x/(c+x),
    f(1+a*t)=R*x/(1+x),
    v=(c+1)t/(c+t),
    f(v)=1+x, f(1+v)=1+y, f(t+v)=x+y.

The last identities are the original Q3 closure equations (its opposite block slope is v). In particular x,y are nonzero and distinct from 1 and from each other. The inverse function has the same scalar parameter a at x: indeed its two values are t and v, and (t+v)/(t(1+v))=a. Thus also

    F0(1+a*x)=R*t/(1+t).

All stated equations take place in the field; denominators are nonzero. The prior quadratic-relative rigidity theorem shows that genuine t has degree at least three over K. The same holds for x=f(t), since the multiplicative permutation and its inverse preserve every subfield.

### A criterion for a four-star to close

Let the four distinct slopes at a point root be 0,1,t,u, and suppose all four triple subcubes close. The pair point for slopes i,j has first coordinate f(i+j); all six pair points are distinct, since a nonroot point is incident to at most two of the root's blocks. The four triple blocks have slopes

    V1=F0(1+x), V2=F0(1+f(u)),
    V3=F0(x+f(u)), V4=1+F0(y+f(1+u)).

Each has nonzero intercept (otherwise it is also incident to root, violating the two-common-neighbor property). They therefore differ from the singleton blocks. The triple block V1 shares pair points with V2,V3,V4 of first coordinates 1,x,y, respectively. If

    p=1+f(V1+V2)=x+f(V1+V3)=y+f(V1+V4)

and p is distinct from 0 and all six pair first coordinates, the four-star closes to Q4. Indeed the three unique other common neighbors with block V1 all have first coordinate p, and their second coordinate agrees by incidence with V1. This gives a new top point incident to all four triple blocks. V1 differs from the others because the slope differences are nonzero. Any two other triple blocks coinciding would give V1 and that block three distinct common neighbors (the top and their two distinct shared pair points), impossible. Hence all 16 vertices are distinct, with all required cube edges.

We will use this criterion for u=t^2,c,v. For u=1+t we use the earlier affine-plane construction, whose top point has first coordinate zero but nonzero second coordinate.

### Completion u=t^2

The other normalized triple ratios are t^2,t,t+1, in S by Frobenius and normalization symmetry. Since f is multiplicative,

    f(u)=x^2, f(1+u)=y^2, f(t+u)=xy.

The triple slopes are

    V1=v, V2=v^2, V3=t*v, V4=1+(1+t)(1+v)=t+(1+t)v.

Thus

    f(V1+V2)=(1+x)(1+y),
    f(V1+V3)=(1+x)y,
    f(V1+V4)=x(1+y).

The criterion gives p=x+y+xy. This differs from 1,x,y,xy,x^2,y^2: the potential equalities reduce respectively to (1+x)(1+y)=0, y(1+x)=0, x(1+y)=0, x+y=0, (1+x)(x+y)=0, (1+y)(x+y)=0, all impossible. If p=0, then y=x/(1+x); substituting the scalar expression for y gives x=a in K, also impossible. So Q4 closes.

### Completion u=c=1/a

Here u belongs to K, and

    f(u)=c, f(1+u)=c+1, f(t+u)=(c+1)x/(1+x).

The triples 0,1,c and 0,1,t close. For the other normalized ratios c/t and (c+1)/(t+1), the pairs of f-values (f(w),f(1+w)) are, respectively,

    (c/x,(c+1)/(1+x)),
    ((c+x)/x,(c+x)/(1+x)).

Substitution into the scalar closure criterion gives parameters 1/c and 1/(c+1), both in K, so both close.

The inverse identity above yields

    V1=(c+1)t/(c+t), V2=1+c,
    V3=(c+1)t/(1+t), V4=1+c+c/t.

For V4, note y+c+1=c(c+1)/(c+x), and F0(c+x)=V3. Direct subtraction (addition in characteristic two) and multiplicativity give

    f(V1+V2)=c(1+x)/x,
    f(V1+V3)=(1+x)(c+x)/x,
    f(V1+V4)=c^2(1+x)/(x(c+x)).

Hence the common p=1+c+c/x. It differs from 0,1,c,c+1 since x is outside K and nonzero. Equality p=x would imply (x+1)(x+c)=0; also

    p+y=c^2(1+x)/(x(c+x)) != 0,
    p+f(t+c)=(x+c)/(x(1+x)) != 0.

So p differs from all six pair first coordinates 1,x,c,y,c+1,f(t+c), as required.

### Completion u=v, the opposite block slope

We have v in S because v=1+g(t), and S is stable under 1+ and g. The other normalized triple ratios v/t and (1+v)/(1+t) have f-value pairs

    ((1+x)/x,(x+y)/x),
    ((1+y)/y,(x+y)/y).

Their scalar parameters are 1/R and R, respectively, in K. All four triples close. The four triple slopes are simply V1=v,V2=t,V3=1,V4=0. Thus

    p=1+f(v+t)=x+f(v+1)=y+f(v)=1+x+y.

It differs from 0 since y=1+x would imply a=1/x^2 in K, and from all pair coordinates 1,x,1+x,y,1+y,x+y because x,y are distinct and neither is zero or one. Again Q4 closes.

### Completing the list by symmetries

The square-root completion follows by applying the t^2 construction to sqrt(t), also genuine by Frobenius. The unordered three-star can be renormalized by any permutation of its slopes. Renormalizing ordered bases (0,t) and (1,t) transforms t to 1/t and 1/(1+t), respectively. Transporting the squaring completion back gives 1/t and t/(1+t). The scalar parameter transforms as

    a(1+t)=a/(1+a),  a(1/t)=1/a.

Therefore transporting the c completion back through the same two renormalizations gives a*t and (1+a*t)/R. The affine-plane completion 1+t, opposite slope v, and square-root completion are each invariant as equivariant choices under all renormalizations. The two other orbits are the three squaring completions and the three c completions.

### Distinctness and census

All candidates other than c lie outside K: they are nondegenerate fractional-linear K-transformations of t, its square or square-root. None equals 0,1,t. Within the squaring orbit t^2,1/t,t/(1+t), any equality would force t^2+t+1=0. Within the c orbit, c is in K and the two other candidates are distinct because equality a*t=(1+a*t)/R forces t=1/a^2 in K.

Between the two three-element orbits, by renormalization it suffices to compare t^2 with c,a*t,(1+a*t)/R. Equalities imply, respectively, t in K, t=a in K, or a polynomial over K of degree at most two. The invariant affine completion 1+t differs from t^2 and sqrt(t) by the same quadratic argument, and from c by subfield membership. It differs from v since (1+t)=v implies a*t^2=1. The invariant v differs from t^2 and sqrt(t) by applying f: equality implies x^2+x+1=0. It differs from c by membership. The invariant sqrt(t) differs from t^2 since equality implies t^4=t, so t is in GF(4) and has degree at most two over K. It differs from c by membership. Renormalization transports these comparisons to all members of both three-element orbits. This establishes distinctness of the entire nine-element list.

Each outside normalized closure t thus has at least eight outside and one subfield neighbor in the compatibility graph that actually reconstructs a Q4. Counting outside-outside edges twice and outside-subfield edges once gives at least 5O exceptional normalized Q4 stars. All binom(Q-2,2) subfield-only stars are valid by the binary-lift theorem, giving the asserted lower bound.

## Consequences and remaining question

The universal lower bound is sharp in all exceptional examples presently examined. It does NOT prove no additional fourth slopes, or no Q5 containing a genuine Q3, in other parameter fields. The new proof uses only field identities and the analytic quadratic-relative rigidity; no finite search or external assumption. It gives a structural explanation of the finite nine-extension census and a stronger universal inequality for Q4 counts.

Independent review and external priority remain open; no new verified-original count.
