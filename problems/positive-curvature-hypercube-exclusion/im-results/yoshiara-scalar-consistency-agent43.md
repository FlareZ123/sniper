# A scalar-consistency criterion for genuine Yoshiara four-stars

Agent43, 2026-12-04. Companion to issue #3194; independent review and external priority pending. The theorem below is an exact sufficiency result (and a conditional necessity result), not a claim that the universal nine-extension bound has been proved.

## Statement

Use the notation of [the exact scalar criterion](yoshiara-cycle-spectrum-agent6.md): F = GF(2^e), A=2^h, B=2^m, K=GF(2^r), r=gcd(m-h,e), f(s)=s^((A-1)/(B-1)) with the exponent computed modulo |F*|. The hypotheses gcd(m,e)=gcd(h,e)=1 hold. Thus f fixes precisely K, is multiplicative, and f(s)^(B-1)=s^(A-1). The common restriction to K of the A- and B-power maps is denoted by sigma; its fixed field is GF(2). Let S be the normalized closure set, so s in S iff s is not 0,1 and

    a(s) = (f(s)+f(1+s))/(f(s)*(1+f(1+s))) in K-{0,1}.

Fix t in S outside K, u distinct from 0,1,t, and suppose u,u/t are in S. Write a=a(t), b=a(u), c=a(u/t).

**Theorem 1 (unconditional sufficiency).** If b=a*c, the normalized root star {0,1,t,u} closes to an ordinary Q4. In particular its fourth triple (1+t,1+u) closes with scalar

    d = (b+c)/(1+b) = c*(1+a)/(1+b).

The extra top-vertex incidence test is unnecessary in this case. This replaces an exact cube reconstruction by three closure tests and one scalar equality.

**Theorem 2 (conditional necessity).** Put x=f(t), lambda=t^(A-1)=x^(B-1). Suppose that the compressed rank in [the rank-obstruction theorem](yoshiara-rank-obstruction-agent43.md) is four, and that the following six elements are linearly independent over K:

    1, t, x, lambda*t, lambda*x, lambda*t*x.                         (M)

Then an ordinary Q4 through {0,1,t,u} exists if and only if u,u/t belong to S and b=a*c. Thus a non-scalar-consistent Q4 extension of a genuine t can exist only if at least one of the two rank tests fails.

The six-coordinate test (M) is distinct from the rank-five test in the previous manuscript. It controls simultaneous fractional-linear transformations of the primal and dual root coordinates. For the five previously certified branch representatives, the exact monomial-rank computation in [the extended checker](../sims/yoshiara_rank_agent43.py) gives rank six in each case. This representative computation is not by itself a proof of (M) for every genuine closure, or even for every point of the projective orbit.

## 1. Scalar consistency forces the fourth triple

Write x=f(t), w=f(u), y=f(1+t), v=f(1+u), z=f(t+u). The three scalar criteria give

    y=(1+a)*x/(1+a*x),
    v=(1+b)*w/(1+b*w),
    z=(1+c)*x*w/(x+c*w).

All denominators are nonzero. On taking reciprocals, consistency b=a*c yields

    (1/z) = (1/w+c/x)/(1+c) = (1/v+d/y)/(1+d),
    d=(b+c)/(1+b).

Indeed 1+d=(1+c)/(1+b), and the coefficients of 1/w, 1/x and 1 agree separately after substitution. As d is in K-{0,1}, this is exactly the scalar criterion for (1+u)/(1+t). In particular that fourth triple closes, with scalar d.

The inverse function F0=f^(-1) satisfies the same scalar criterion with A and B swapped. For any s in S of scalar alpha, the [exact two-cycle identities](yoshiara-cycle-spectrum-agent6.md) give

    F0(1+f(s)) = (1+alpha)*s/(1+alpha*s).

Substituting in its scalar definition shows that f(s) is a dual closure with the same scalar alpha. Hence the dual normalized slopes x,w,w/x are closures with the same a,b,c. Their fourth triple also closes with scalar d.

## 2. A missing field identity

Use primes for sigma on K, and define

    P=1+a, Q=1+b, S0=1+c, T=c*P, R=a*S0, L=P*Q*S0,
    N=P*t+Q*u+R*t*u, D=S0+Q*x+T*w,
    N_x=P*x+Q*w+R*x*w, D_t=S0+Q*t+T*u.

Here S0 is a scalar, not the closure set S. The denominator (1+t)+d*(1+u) of the fourth triple identity equals D_t/Q and is nonzero. Applying the same argument to the inverse function shows D is nonzero.

We prove

    f(N)=L*x*w/D,     F0(N_x)=L*t*u/D_t.                           (1)

For this purpose write mu=u^(A-1)=w^(B-1) and

    n0=P*t, n1=Q+R*t, N0=P'*lambda*t, N1=Q'+R'*lambda*t,
    d0=S0+Q*x, D0=S0'+Q'*lambda*x.

Thus N=n0+n1*u, N^A=N0+N1*mu*u, D=d0+T*w, D^B=D0+T'*mu*w. Put

    E=P*(1+lambda*t)*(1+a'*lambda*x)+P'*lambda*(1+t)*(1+a*x).

By the two-cycle identity E=0. The coefficient rows below use the column order (1,mu*u,mu*w,mu*u*w):

    row U = (Q+Q'*mu, b+b', b+b', Q*b'*mu+Q'*b),
    row M = (lambda*t*x*(S0*lambda+S0'*mu),
             lambda*x*(c+c'), lambda*t*(c+c'), S0*c'*mu+S0'*c*lambda),
    row N = (L*N0*D0+L'*lambda*mu*n0*d0,
             L*N1*D0+L'*lambda*n1*d0,
             L*N0*T'+L'*lambda*n0*T,
             L*mu*N1*T'+L'*lambda*n1*T).

Rows U and M annihilate that column vector by the exact closure equation at u and the mixed-triple identity, respectively. Their entries in columns 1 and 2 (zero-based) give a nonzero 2 by 2 determinant

    lambda*(b+b')*(c+c')*(t+x).

Indeed b,c are not 0,1 and sigma fixes just GF(2); also t+x is nonzero since t is genuine. The third row is therefore a linear combination of U,M if its 3 by 3 minors on columns (0,1,2) and (1,2,3) vanish. Direct expansion in characteristic two gives the compact identities

    det(0,1,2) = E*S0*S0'*Q*Q'*lambda*t *
        [(b+b')*x*(S0*lambda+S0'*mu)+(c+c')*(Q+Q'*mu)],
    det(1,2,3) = E*S0*S0'*Q*Q' *
        [(c+c')*t*lambda*(b*Q'+b'*Q*mu)
         +(b+b')*(c*S0'*lambda+c'*S0*mu)].

These are polynomial identities with b=a*c and b'=a'*c'; no field-size assumption or division is used to establish them. The accompanying [symbolic checker](../sims/yoshiara_scalar_identity_agent43.py) checks all coefficients over GF(2) of the eight independent indeterminates. Consequently row N annihilates the column vector, giving

    L*N^A*D^B = L'*lambda*mu*N*D.                                (2)

If N is nonzero, (2) and the permutation exponent B-1 imply the first formula in (1). If N=0, we show below that this contradicts the semibiplane intersection property. The second formula in (1) follows by swapping f with F0, t with x, and u with w; the same reasoning applies to N_x.

## 3. Top-vertex equality and injectivity

By the four closed triples, their opposite triple blocks have slopes

    V1=P*t/(1+a*t),
    V2=Q*u/(1+b*u),
    V3=S0*t*u/(t+c*u),
    V4=1+S0*(1+t)*(1+u)/D_t.

The six pair vertices are distinct: a point other than the root cannot be incident to three singleton blocks through the root. Each triple block is distinct from the singleton blocks and the other triple blocks. To see the first assertion, a triple block incident to the root would be a third common block of the root and a pair point. If it coincided with one of its own singleton blocks it would have to contain a pair point not incident to that singleton, which is impossible by the same two-common-neighbor property. For the second assertion, if two triple blocks coincide, their distinct triples share two singleton indices; one shared singleton would then have three pair points in common with the coincident triple block. Moreover, a triple block cannot be incident to any pair vertex outside its own triple: one singleton of that pair is in the triple and already shares two pair points with the block. Each argument uses the DHO incidence property that distinct blocks or distinct points have at most two common neighbors.

In particular V1,V2 have different slopes, because they share the pair point 01 and distinct blocks of the same slope are disjoint. The identity

    V1+V2 = N/((1+a*t)*(1+b*u))

shows N is nonzero. The same argument for the dual star proves N_x nonzero. This completes the justification of (1). Direct expansion also gives

    (V1+V3)/(V1+V2) = t*(1+b*u)/(t+c*u),
    (V1+V4)/(V1+V2) = (1+t)*(1+b*u)/D_t.

Use the two-cycle identity f(1+alpha*s)=(1+alpha)*f(s)/(1+f(s)), first for u and t, then for u/t. By (1) and multiplicativity,

    F = f(V1+V2) = S0*(1+x)*(1+w)/D,
    f(V1+V3)/F = Q*(x+w)/(S0*(1+w)),
    f(V1+V4)/F = N_x/(S0*(1+a*x)*(1+w)).

The last identity uses f(D_t)=L*x*w/N_x, which is the inverse formula in (1). Since

    S0*(1+w)+Q*(x+w) = D,
    S0*(1+a*x)*(1+w)+N_x = D,

we obtain

    1+F = x+f(V1+V3) = y+f(V1+V4).

For each i=2,3,4, the unique other common neighbor of V1 and Vi has precisely the first coordinate displayed in this equality (the common pair point first coordinates are 1,x,y). Because all three also lie on V1, this first coordinate determines the entire point, so they coincide. It is not the root, since the triple blocks are not incident to the root. It is not a pair vertex, since every pair vertex is omitted by one triple block and that block cannot contain it by the earlier argument. Thus it is a distinct eighth point, giving all 16 vertices of Q4. No separate requirement that its first coordinate differ from all previous first coordinates is needed. This proves Theorem 1.

## 4. Conditional necessity by the simultaneous Mobius obstruction

Suppose a genuine four-star actually closes, but b is not a*c. In particular its four triples close. Let d be the scalar of the fourth triple. As in section 1,

    (1/w+c/x)/(1+c) = (1/v+d/y)/(1+d).

This is a K-linear relation on 1,1/x,1/w. If all three coefficients vanish then comparison of the coefficients of 1/w and 1/x gives d=(b+c)/(1+b) and b=a*c, contrary to hypothesis. Thus the relation is nonzero.

If u belongs to K, compressed rank four already implies u=1/a by the [rank-obstruction theorem](yoshiara-rank-obstruction-agent43.md). This canonical extension satisfies b=a*c: here b=a^2 and f(t+u)=(1+a)*x/(a*(1+x)) gives c=a. Hence suppose u is genuine. Then x,w lie outside K, so both coefficients of 1/x and 1/w in the nonzero relation are nonzero (otherwise one of x,w lies in K). Consequently

    w = k2*x/(1+l2*x),   k2 in K*, l2 in K.

At the original singleton block 0, the dual normalized star has first coordinates 0,1,x,w: they are the root and the three pair points on that block, whose intercept is zero. Because the Q4 exists, this dual four-star closes. The inverse scalar labels of x,w,w/x are the same a,b,c by section 1. Repeating the nonzero reciprocal relation for the dual four-star gives

    u = k1*t/(1+l1*t),   k1 in K*, l1 in K.

The field identity w^(B-1)=u^(A-1) then implies, after canceling lambda,

    (k1'/k1)*(1+l1*t)*(1+l2'*lambda*x)
       = (k2'/k2)*(1+l2*x)*(1+l1'*lambda*t).

This is a K-linear relation on exactly the six coordinates (M). Under rank six the coefficients of t and x force l1=l2=0. Thus u=k1*t and w=k1*x by multiplicativity and f(k1)=k1. Compressed rank four gives u=a*t (the only element of S in K*t other than t). This extension has a(u)=1/a and a(u/t)=1/a^2, so again b=a*c, a contradiction. This proves necessity under the two rank hypotheses and hence Theorem 2.

## Frontier

The scalar-consistent case is not empty or artificial: all nine canonical extensions of every genuine star satisfy this scalar equality, as follows directly by substituting their formulas. In the order (t+1,t^2,1/t,t/(1+t),1/a,a*t,(1+a*t)/(1+a),F0(1+x),sqrt(t)), their (b,c) labels are respectively (a/(1+a),1/(1+a)), (a^2,a), (1/a,1/a^2), (1+a,(1+a)/a), (a^2,a), (1/a,1/a^2), (1+a,(1+a)/a), (a/(1+a),1/(1+a)), (sqrt(a),1/sqrt(a)). The generic sufficiency theorem turns the scalar-consistent neighbor search into a purely three-closure problem. The determinant identities also explain why trying to obtain an independent generic top-equation bound by elimination fails: the two minors vanish identically on the lower-face closure variety. The [new fixed-pair spectra](yoshiara-extended-spectra-agent43.md) show that compressed rank four persists in four further genuine branches, but Möbius rank six is **not universal**: every degree-25 branch representative has rank five, since its relative degree is five. The ratio-only census still proves exactly nine extensions for that branch and the other three. Remaining tasks are to resolve the rank-deficient cases and classify all scalar-consistent triples, not merely four-face-compatible stars. In particular no universal nine upper bound, genuine Q5 exclusion, or new original-question count is claimed here.
