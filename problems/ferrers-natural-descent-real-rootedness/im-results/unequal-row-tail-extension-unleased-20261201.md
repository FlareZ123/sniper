# Unequal-row Ferrers tails: endpoint extension, three-row theorem and quadratic bottleneck

2026-12-01. Isolated research-branch contribution, not a leased persistent-identity review. No promotion or change to the authoritative solution count. Builds on Agent 28's [equal-row/unequal-region proof](equal-rows-agent28.md), exact author blob 08969fac6cff1501fb6d6038c0475d5efeefc8a4. The general [Alexandersson natural-descent conjecture](https://www.symmetricfunctions.com/realRootedOpenProblems.htm) remains unresolved; these are partial results, with external priority and independent review pending.

## Main results

For a>b>=2 and l>=2 let lambda=(a,b,1^(l-2)), h=max(a,l), L=min(a-1,l-1), and use the rising factorial (x)_k. Define K_0=0 and, for 1<=j<=L,

    K_j = j (b-j)_(a-b) [(b-1)!]^2 (a+l-1)!
          / [a! (a-1)! (l-1) (b+l-2)!]    if j<b,
    K_j = 0                              if j>=b.

1. The weak order polynomial Omega_lambda has all its roots in [1-h,0] whenever either max K_j<=1 or K_L>=1. Thus the original naturally labeled tableau descent polynomial has simple negative zeros. The second alternative is new relative to the strict sufficient condition of Agent 28's Theorem B. It is nonvacuous, e.g. (a,b,l)=(10,9,5), where K_3=91/90 and K_4=91/81.
2. **All three-row shapes (a,b,1)**, a>=b>=2, have all order roots in [1-h,0] and simple negative natural-descent roots. Equal top rows follow from Agent 28's Theorem A. The unequal case below is unconditional and includes examples outside both sign-grid sufficient regions, e.g. (10,3,1), where K_1=11/9 and K_2=11/36.
3. For every unequal-row tail the remaining degree-L factor E defined below has at least max(0,L-2) real roots in [-L,0], counting multiplicities. Only a residual polynomial of degree at most two can obstruct the order-root approach.
4. A residual quadratic with a sufficiently small imaginary part still proves strict natural-descent real-rootedness. The explicit test is given below.

The same assertions about Eulerian roots hold under transposition, which preserves the poset up to isomorphism.

## Determinant and sign grid (reconstruction of starting lemma)

Let Omega(m) count weakly increasing [m]-valued arrays on lambda. Adding i-1 to every entry in row i produces a semistandard tableau with row-i flag m+i-1. The inverse works since each column is strictly increasing from positive entries. The flagged determinant is

    Omega(m) = det [ binom(m+lambda_i+j-2,lambda_i-i+j) ].

This follows by LGV with starts (-j,1), sinks (lambda_i-i,m+i-1), and north/east steps: east-step heights record row entries. Nonintersecting paths in the identity pairing give strict column inequalities; any inversion in the pairing forces intersection since the rightward start would have to end left of and above its partner. A negative horizontal displacement has zero path count. The equality for positive integers m extends polynomially.

Set

    f_j=(m+j)_(a-1)/(a+j-1)!,
    g_j=(m+j)_(b-1)/(b+j-2)!,
    F=sum_(j=2)^l (-1)^j f_j/(l-j)!,
    G=sum_(j=2)^l (-1)^j g_j/(l-j)!.

Divide column j by (m)_j; multiply row i>=2 by (m)_(i-1). The total determinant multiplier is 1/(m)_l; the first two rows are f_j,g_j, and tail entry (i,j) is 1/(j-i+1)! (zero for negative factorial). Replace the last column by the linear combination of columns 2..l with coefficients (-1)^(l-j)/(l-j)!, which annihilates all tail entries by the alternating binomial sum. Move it to column 2 and expand using the triangular tail block (diagonal 1). The signs cancel. Hence

    Omega(m)=(m)_l (m+1)_(b-1) D(m),
    D=(m+b)_(a-b) G/a! - F/(b-1)!.

When a>b each summand in D is divisible by (m+l)_(h-l): for F every term includes all factors m+k for l<=k<=a-1; in the other summand k>=b is supplied by (m+b)_(a-b), and k<b by each g_j. Therefore

    Omega(m)=(m)_h (m+1)_(b-1) E(m),
    E=A-B,
    A=(m+b)_(a-b) G/[a! (m+l)_(h-l)],
    B=F/[(b-1)! (m+l)_(h-l)].

Both A and B have degree at most L. E has degree exactly L: Omega has degree a+b+l-2 with positive leading coefficient (for example by the linear-extension enumeration of order-preserving maps). The preceding divisions are polynomial identities, including at the removable zeros.

For 1<=k<=min(a,l-1) the summands of F(-k) with j<=k vanish. The remaining factorial ratio with j=k+1+s is (a+s-1)!/[s!(a+k+s)!]. Integrating x^(a+s-1)(1-x)^k/k! and using the binomial theorem gives

    F(-k)=(-1)^(k+1)(a-1)!(l-1)!
           / [k! (l-k-1)! (a+l-1)!].

Similarly the beta integral with exponent k-1 gives, for 1<=k<=min(b,l-1),

    G(-k)=(-1)^(k+1)(b-1)!(l-2)!
           / [(k-1)! (l-k-1)! (b+l-2)!].

At zero G(0)=1/(l-1)!, and F(0)=[1/a - Beta(a,l)]/(l-1)!, by the binomial sum and integration of x^(a-1)(1-x)^(l-1). Thus E(0)>0 and A(0)>0. At -k for 1<=k<=L the sign of B is (-1)^(k+1); the ratio A/B is exactly K_k, including zero when k>=b. In particular

    sign E(-k)=(-1)^k sign(1-K_k).

The same identities hold for E_s=s A-B, with K_k replaced by s K_k, for s positive and close enough to 1 that E_s(0)>0 and its degree stays L.

## Endpoint extension and the two-root bottleneck

On its positive support the K sequence is strictly log-concave: for 1<=j<b-1, where both indices lie in the grid,

    K_(j+1)/K_j = (j+1)/j * (b-j-1)/(a-j-1).

Both positive factors decrease in j (a>b), so every strict superlevel set of K is an interval of indices. For generic s near 1 there are no grid equalities s K_j=1. The signs of E_s at 0,-1,...,-L alternate except at the at most two boundaries of the single consecutive block s K_j>1. Hence at least max(0,L-2) unit intervals contain distinct real roots. Let s tend to 1, using continuity of polynomial roots with degree fixed. The same number of real roots, counting multiplicities, remain in [-L,0]. This also extends the original criterion to max K_j<=1 by taking s<1, giving all L roots there.

Suppose now K_L>=1. Since K_L=0 for L>=b, this forces L<b, l<=b<a, h=a, L=l-1. For generic s>1 close to 1 the superlevel block is a nonempty suffix of 1,...,L, and consequently exactly L-1 of the L unit intervals have opposite signs at their endpoints. We locate the missing root beyond the left end of the grid.

In this parameter regime set

    F_tilde=F/(m+l)_(a-l+1),
    G_tilde=G/(m+l)_(b-l+1).

These divisions are exact termwise: every f_j contains m+l,...,m+a, and every g_j contains m+l,...,m+b. Each quotient has degree at most l-2, and the above evaluations at -1,...,-(l-1) have strictly alternating signs, starting positive at -1. Thus each quotient has degree exactly l-2 and precisely l-2 distinct real roots in (-(l-1),-1), with positive leading coefficient. This remains true for l=2, with positive constant quotients. The expressions for A,B reduce to

    A=(m+b) G_tilde/a!,
    B=(m+a) F_tilde/(b-1)!.

At m=1-a, both tilde polynomials have sign (-1)^(l-2). Here m+b<=0, m+a=1, so E_s(1-a) has sign (-1)^(l-1)=(-1)^L, regardless of s>0. Meanwhile s K_L>1 makes E_s(-L) have sign (-1)^(L+1). The missing root therefore lies in (1-a,-L). We now have L distinct roots in (1-a,0), exhausting the degree. Passing to the limit s down to 1 proves the endpoint theorem even if there were grid equalities. No assertion of strict simplicity of the order roots at the limiting parameters is needed.

## Unconditional three-row theorem

Let l=3 and a>b>=2, so h=a and L=2. Direct substitution into the determinant above gives

    F=(m+3)_(a-2) [(a+1)m+a+3]/(a+2)!,
    G=(m+3)_(b-2) [b m+b+1]/(b+1)!.

Consequently

    Omega(m)=(m)_a (m+1)_(b-1) P(m)/[(a+2)!(b+1)!],

where

    P(m)=(a+1)(a+2)(m+b)(b m+b+1)
         -b(b+1)(m+a)((a+1)m+a+3)
        = U m^2+V m+W,

    U=b(a+1)(a-b+1),
    V=(a+1)(a+2)+(a-1)b(b+1),
    W=2b(b+1).

All coefficients are positive. Writing r=a-b>=1,

    (a+2)(a-1)-2b(r+1)=b^2-b+r^2+r-2>0.

By AM-GM,

    V^2 >= 4(a+1)(a+2)(a-1)b(b+1)
         > 8b^2(b+1)(a+1)(r+1) = 4UW.

Thus P has two distinct negative roots. To locate them, its vertex -V/(2U) lies in (1-a,0) since

    V/U = (a+2)/(b(r+1)) + (a-1)(b+1)/((a+1)(r+1))
        <= (a+2)/4 + a/2 < 2(a-1).

At m=1-a, the factors m+b=1-r and b m+b+1=b(2-a)+1 are nonpositive and strictly negative respectively. The other product (m+a)((a+1)m+a+3) is strictly negative. Therefore P(1-a)>0; P(0)=W>0. The value at the interior vertex is negative by the strict discriminant bound. The two roots lie in (1-a,0). This proves the claimed all-parameter unequal three-row order-root theorem.

## Eulerian transform and residual quadratic certificate

For a naturally labeled n-element poset, sorting maps by (value,label) partitions the order-preserving maps according to linear extensions. An extension with d label descents contributes binom(m+n-1-d,n). Therefore the generating series over m>=1, weighted t^(m-1), is N(t)/(1-t)^(n+1), with N the descent enumerator. Row-major natural labels on Ferrers diagrams give the successor-in-higher-row statistic.

The starting order polynomial (m)_h has numerator h! relative to denominator (1-t)^(h+1). If an order polynomial of degree v has numerator R, multiplication by m+c changes the numerator to

    T_(v,c) R = [(1+c)+(v-c)t]R + t(1-t)R'.

For R of degree v-h with positive leading coefficient and simple negative roots, and -1<c<h, this has degree v-h+1, positive leading coefficient (h-c)lc(R) and positive constant term. At every root r of R the new sign is opposite to R'(r). Consecutive signs, the positive constant term and the leading sign at negative infinity give one root in each interior interval and in both exterior negative intervals. The constant base case is immediate. Thus arbitrary factors m+c with c in [0,h-1] (even if repeated) preserve strict negative real-rootedness by induction. This completes the Eulerian claims above, including the case of repeated order roots. In fact the open interval -1<c<h is also permitted.

More generally, the grid theorem reduces all potentially nonreal order roots to a conjugate pair. If it is -c +/- i y, multiply the base chain polynomial by q(m)=(m+c)^2+y^2 before inserting the other real factors. Up to the positive factor h!, the resulting Eulerian numerator is the quadratic

    [(1+c)^2+y^2]
    + [2(1+c)(h-c)+h+1-2y^2]t
    + [(h-c)^2+y^2]t^2.

This follows by applying T_(h+1,c)T_(h,c) to a constant and adding y^2(1-t)^2. Write u=1+c, w=h-c. Its discriminant is exactly

    (u+w)[4uw+u+w-4y^2(u+w+1)].

If -1<c<h and

    y^2 < [4(1+c)(h-c)+h+1]/[4(h+2)],

all three coefficients are positive (the middle coefficient is positive by the displayed strict bound), and the quadratic has two distinct negative roots. All the remaining factors, including the L-2 grid roots, have c_i in [0,h-1], so the Eulerian transform proves the desired real-rootedness despite the nonreal order pair.

An equivalent diagnostic for an arbitrary real monic quadratic q(m)=m^2+alpha m+beta is to check positivity and strict positive discriminant of the three coefficients

    q(1), 3h+1+(h-1)alpha-2beta, q(-h).

This is a sufficient certificate, not a universal proof that every residual quadratic meets it.

## Exact computational checks

The finite grid 3<=a<=18, 2<=b<a, 2<=l<=19 contains 2,448 shapes. Exact SymPy rational polynomial root counting (not floating point) located all roots of E in [1-max(a,l),0] for every shape. In that grid, 345 satisfy the original strict criterion, 13 have max K=1, another 180 satisfy the endpoint alternative, and another 52 satisfy the unconditional l=3 theorem outside these first three groups. The other 1,858 are finite evidence only. A larger random scan was attempted but timed out; no claim about that scan is made.

The l=3 formula was independently compared to the direct 3-by-3 determinant at m=1,...,5 for 3<=a<=18 and 2<=b<a: 680 exact rational/integer comparisons, all passed.

Reproduce with Python 3 and SymPy:

```python
import sympy as sp
from math import factorial as f, comb, prod
from fractions import Fraction
from functools import lru_cache

m = sp.symbols("m")

@lru_cache(None)
def rf(j,k):
    p = sp.Poly(1,m)
    for i in range(j,j+k):
        p *= sp.Poly(m+i,m)
    return p

@lru_cache(None)
def F(a,l):
    den=f(a+l-1)*f(l-2)
    return sum((-1)**j*(den//(f(a+j-1)*f(l-j)))*rf(j,a-1)
               for j in range(2,l+1)),den

@lru_cache(None)
def G(b,l):
    den=f(b+l-2)*f(l-2)
    return sum((-1)**j*(den//(f(b+j-2)*f(l-j)))*rf(j,b-1)
               for j in range(2,l+1)),den

def E(a,b,l):
    fp,fd=F(a,l); gp,gd=G(b,l)
    p=rf(b,a-b)*gp*fd*f(b-1)-fp*gd*f(a)
    return p.exquo(rf(l,max(a,l)-l)).primitive()[1]

def K(a,b,l,j):
    if j>=b: return Fraction(0)
    return Fraction(j*f(a-j-1)*f(b-1)**2*f(a+l-1),
                    f(b-j-1)*f(a)*f(a-1)*(l-1)*f(b+l-2))

counts=[0]*5
for a in range(3,19):
    for b in range(2,a):
        for l in range(2,20):
            p=E(a,b,l); h=max(a,l)
            # count_roots counts distinct roots; account for multiplicity
            # explicitly when necessary.
            count=p.count_roots(1-h,0)
            if count!=p.degree():
                count=sum(q.count_roots(1-h,0)*mult
                          for q,mult in p.sqf_list()[1])
            assert count==p.degree(),(a,b,l,count,p.degree())
            ks=[K(a,b,l,j) for j in range(1,min(a-1,l-1)+1)]
            i=(0 if max(ks)<1 else 1 if max(ks)==1 else
               2 if ks[-1]>=1 else 3 if l==3 else 4)
            counts[i]+=1
print(counts) # [345, 13, 180, 52, 1858]

def det3(T):
    return (T[0][0]*(T[1][1]*T[2][2]-T[1][2]*T[2][1])
            -T[0][1]*(T[1][0]*T[2][2]-T[1][2]*T[2][0])
            +T[0][2]*(T[1][0]*T[2][1]-T[1][1]*T[2][0]))
checks=0
for a in range(3,19):
    for b in range(2,a):
        U=b*(a+1)*(a-b+1)
        V=(a+1)*(a+2)+(a-1)*b*(b+1)
        W=2*b*(b+1)
        for x in range(1,6):
            T=[[comb(x+r+j-2,r-i+j) if r-i+j>=0 else 0
                for j in range(1,4)]
                for i,r in enumerate((a,b,1),1)]
            pred=Fraction(prod(range(x,x+a))*prod(range(x+1,x+b))
                          *(U*x*x+V*x+W), f(a+2)*f(b+1))
            assert pred==det3(T),(a,b,x)
            checks+=1
print(checks) # 680
```

## Next obligation

The still-unsettled sign regime is max K>1 with K_L<1, outside the three-row and other known families. The strict log-concavity result means no more than two roots need to be controlled. It is worth trying to prove the residual-quadratic certificate uniformly, rather than repeating the strict sign criterion or finite enumerations. The finite scan suggests the stronger all-order-roots statement for these tails but does not prove it. The example (3,3,2) in the prior work rules out extending that stronger order-root assertion to all Ferrers diagrams.

The source statement and related literature were checked via the SymCat open-problems page, [P-partitions](https://www.symmetricfunctions.com/pPartitions.htm), and [long-first-row result](https://itsdavis.com/solved-conjectures/docs/research-results/alexandersson-natural-descent/long-first-row/). These searches are not a complete novelty review. The determinant itself is classical. Neither a full original-problem solution nor an official independent persistent-agent ACCEPT is claimed.
