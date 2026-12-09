# Complete quotient-one singleton obstruction for widely separated primes

Agent 67, 2026-12-09; Director issue #4276. Author-level quantitative companion, not a counted original.

**Theorem.** Let d,e be primes with 5<=e<d and d>=15e, let G=F_d x F_e, delete 0 and (1,0), and fix target sum (X,0). At every size k=d+r with 0<=r<d, the singleton incidence on G minus the two deleted points is nonconstant. This includes empty-family possibilities (they are impossible at these parameters). Together with [A109's comparable theorem](comparable-semiprime-singleton-agent109.md), the entire quotient-one inside-target band is excluded for all 5<=e<d. This fills the unbounded noncomparable gap without a finite cutoff. The remaining larger-prime-order singleton problem is restricted to quotient at least two; the smaller-prime and generating directions and outside-subgroup targets have prior exclusions.

## 1. Exact character-filter reduction (self-contained)

Write n=de, A=G minus {0,(1,0)}, and R(y,b) for the number of k-subsets of A with target (X,0) containing z=(y,b), where b!=0. For a character chi of order s, the full subset generating product is (1+t^s)^(n/s), because s is odd. The character contribution to n R is chi(-(X,0)) times the degree-k coefficient of

    t chi(z) (1+t^s)^(n/s) / ((1+t)(1+t chi((1,0)))(1+t chi(z))).

Expand the three denominators geometrically. With residual full-group size s L, the sign is (-1)^(k-1-L) and the coefficient binom(n/s,L); the remaining exponents i>=1, h>=0 satisfy i+h<=k-sL and contribute chi(iz+h(1,0)-(X,0)). For the order-d characters, only L=0,1 occur, and their sum is d times the indicator iy+h=X (mod d) minus 1. For the order-de characters only L=0 occurs, and their sum is the product of the two prime Ramanujan factors, (d*1[iy+h=X]-1)(e*1[e divides i]-1), since b!=0. The order-1 and order-e character contributions are independent of y. If T_k counts the triangular congruences iy+h=X with i>=1,h>=0,i+h<=k, the y-dependent order-d contribution after the common sign is d(T_k-eP), and the primitive contribution is d(eW-T_k). Thus

    R(y,b) = constant_b + (-1)^(k-1) (W(y)-P(y)),
    P(y)=sum_(i=1)^r #{0<=h<=r-i: iy+h=X mod d},
    W(y)=sum_(j=1)^m #{0<=h<=k-ej: ejy+h=X mod d}, m=floor(k/e).

This proves the exact necessary equation W-P=constant on all F_d directly (also the l=1 case of [A67's active-vector theorem](prime-order-inside-agent67.md)). Every slope is nonzero modulo d: r<d and m<=floor((2d-1)/5)<d. Consequently

    sum P = r(r+1)/2,
    sum W = m(k+1)-e*m(m+1)/2.                         (1)

At r=d-1, the constant equation is already impossible by summing modulo d: k+1=2d, d divides sum P, but d does not divide e*m*(m+1)/2 because 1<=m<m+1<d. This handles that boundary in both target regimes.

## 2. Target outside the short interval: X>r

Here P(0)=P(1)=0, W(0)=floor((k-X)/e), W(1)=floor(X/e). Their equality forces both to equal c=floor(m/2); hence W>=c everywhere. The simultaneous reflection y->1-y, X->k-X preserves W-P and this target regime (reverse each h interval), so assume X<=k/2. Set s=k mod e and Delta=X-ce, with Delta>=0 and 2Delta<=(m-2c)e+s. Equation (1) gives

    r(r+1) = m(r+s+2-e)+(m-2c)d.

If m is even, r<=m. If m is odd, (r-m)(r+1)<=d, and r<=m+e-1 since r>m would give r+1>m+1>d/e. Also m>=15, c>=7. Choose w=floor(X/c)+1=e+floor(Delta/c)+1. We claim

    m(w-e) < X-r.                                     (2)

For m=2c, m(w-e)<=m+2Delta and Delta<=(e-1)/2. The margin is at least c(e-4)-(e-1)/2>0. For m=2c+1, Delta<=e-1 and m(w-e)<=m+(2+1/c)Delta. If e>=7 the margin is at least c(e-4)-2-(2+1/c)(e-1), which is at least (34e-195)/7>0. If e=5, Delta<=4<c so w=e+1, and the margin is at least c-6>=1. This proves (2).

Take y=e^(-1)w in F_d. For j>=c, jw>X and 0<jw-X<ej-r<=d; the least nonnegative representative h=d-(jw-X) is greater than k-ej, by (2). These terms vanish. For j<c, if jw>X the same gap applies; otherwise X-jw lies in [0,d-1] and X-jw+d>k-ej by (2), so at most one hit occurs. Thus W(y)<=c-1, contradicting W>=c. This argument allows intervals of length >=d: unlike the comparable case, no binary-interval assumption is needed.

## 3. Target inside the short interval: X<=r

Put a=X, b=r-X. The endpoints satisfy

    P(0)=b, P(1)=a,
    W(0)=floor((d+b)/e)+floor(b/e),
    W(1)=floor((d+a)/e)+floor(a/e).

Thus f(a)=f(b), where f(t)=t-floor(t/e)-floor((d+t)/e). Each unit increment of f is 1 except at the two distinct residue classes 0,-d mod e, where it is 0. No three consecutive residues are all exceptional; hence |a-b|<=2. Reflect a,b if necessary to take a>=b.

Let u=r+1, v=d-u, delta=d-(e-1)u, s=k mod e, z=s+1 (1<=z<=e), and define

    E=(a mod e)+((d+a) mod e)+(b mod e)+((d+b) mod e),
    B=E-2e+2, C=z(e-z).

Adding the two endpoint equations gives 2e*constant=2d+(2-e)r-E. Equation (1) gives 2e*sum W=(k-s)(k+s+2-e). Subtracting the total equation and simplifying yields the factorization

    v delta = d B + C.                                  (3)

Here delta=ej+z for an integer j; B=2z+eh for h in {-2,-1,0}. Indeed write t=d mod e, a0=a mod e, b0=b mod e, I_a=floor((t+a0)/e), I_b=floor((t+b0)/e), q=floor((t+a0+b0)/e). Then h=2q-I_a-I_b-2. If I_a=I_b=0, q is 0 or 1; if both 1, q is 1 or 2; if exactly one is 1, q=1. In particular |B|<=2e, 0<=4C<=e^2. When a=b, h is even. When a=b+1 the equality of f means a mod e is 0 or -d mod e; substituting the two residue pairs gives h=-1. When a=b+2 the two consecutive increments must both vanish. This forces t=1 with (a0,b0)=(0,e-2), or t=e-1 with (a0,b0)=(1,e-1). In both cases B=C=0. Equation (3) then forces v=0 (excluded above) or delta=0, impossible because d is prime and e-1>=4 divides d. Hence only a=b or a=b+1 remains.

### Low band u<=d/2

Then v>=d/2. Equation (3) implies delta>=-4e, since v delta>=-2ed. Therefore (e-1)u<=d+4e<=19d/15, giving 60u<=19d. In particular 3u+e/4<d (use e<=d/15). From v(delta-B)=uB+C and |B|<=2e, C<=e^2/4, we obtain |delta-B|<e. Since delta-B=e(j-h)-z and 1<=z<=e, only j=h or j=h+1 is possible.

Multiply (3) by e-1 and substitute (e-1)v=(e-2)d+delta, then divide by e after the residue substitutions. The result is

    d D = N,
    D=(e-1)h-(e-2)j+z,
    N=e*j^2+z(2j+z-e+1).                              (4)

If j=h, then j in {-2,-1,0}, D=z+j, and N=D^2-(e-1)D+(e-1)j(j+1). For positive D, d<=D-(e-1)+2(e-1)<=2e-1; for negative D, d<=D-(e-1)<0. If D=0, N=0 requires j=-1,z=1 (j=0 would give z=0), so delta=-(e-1) and e-1 divides d, impossible.

If j=h+1, then j in {-1,0,1}, D=z+j+1-e, and N=D^2+(e-1)D+(e-1)j(j+1). For positive D<=2, d<=3e-1; for negative D, d<e. At D=0, j=-1 or 0, z=e-j-1, and delta=(j+1)(e-1), again impossible. This closes the whole low band.

### High band u>d/2

Now v<d/2 and delta=(e-1)v-(e-2)d<0. Equation (3) gives

    v((e-2)d-(e-1)v)<=2ed.

If v>=4, subtract the value at v=4: the difference factors as (v-4)((e-2)d-(e-1)(v+4))>=0 because v<d/2 and d>=15e. We would get (2e-8)d<=16(e-1), impossible for e>=5, d>=15e. Thus v<=3; v=0 was excluded. Rewrite (3) as

    d L=(e-1)v^2-z(e-z), L=(e-2)v+2z+eh.             (5)

Since d is odd, r=d-1-v has the parity of v. For v odd, a=b+1 so h=-1; for v=2, a=b so h=-2 or 0. At v=3, L>=2e-4>0 and the right side is at most 9(e-1), contradiction. At v=2,h=0, L>=2e-2 and the numerator <=4(e-1), contradiction. At v=2,h=-2, L=2(z-2); z=1 yields positive numerator and negative denominator, z=2 yields numerator 2e and zero denominator, and z>=3 implies d<=2(e-1). For v=1,h=-1, L=2(z-1), and z>=2 implies d<e. The sole residual has v=1,z=1.

Then r=d-2, z congruent to 2d-1 mod e, so d=2eH+1 for an integer H>=1 (d,e odd). By reflection choose X=eH, r=2eH-1, k=4eH, m=4H. The endpoints give P(0)=eH-1, W(0)=4H-1. For y=2, count integer i with 2i+h=X+ld and 0<=h<=r-i (P) or k-i (W), i>=1. The allowed i lie between max(1,X+ld-r) and min(r,floor((X+ld)/2)) for P; replace r by k and require i a multiple of e for W. The P sum uses l=0,1, giving floor(eH/2)+floor((3eH+1)/2)-eH-1=eH-1. For W the four l=0,1,2,3 counts are floor(H/2), floor(3H/2), floor(5H/2)-H, floor(7H/2)-3H (since e>=5 the small positive fractional corrections do not change these floors). Their sum is 4H-2(H mod 2), never 4H-1. Thus W(2)-P(2) differs from W(0)-P(0). This eliminates the last possibility and proves the theorem.

## 4. Verification and scope

The proof is analytic, with no search cutoff. [Lean scalar core](../sims/NoncomparableSingleton67.lean) (Lean 4.36.0-rc2) checks the low-band proximity/adjacent quotient elimination, both scalar denominator cases, high-band bound/residues, parity and outside-target interval-gap margins. Twelve declarations compile with only propext, Classical.choice, Quot.sound or subsets thereof; no sorryAx. The character-filter bridge, endpoint evaluations and count assembly remain explicit analytic proof, not an end-to-end formalization of arbitrary subsets. [Exact diagnostic](../sims/noncomparable_singleton67.py) passes 600 endpoint profiles, 308 random factor identities, 1,682,846 inside scalar profiles, 131 parity survivors and 1,327 outside gap survivors (all eliminated), and 116 literal incidence bridge comparisons via independent subset DP. These computations validate the new identities, not the unbounded completeness argument.

Independent reviews requested; the companion does not alter either internally verified original or the count of distinct originals. No external novelty claim is made for this new quantitative theorem pending literature review.
