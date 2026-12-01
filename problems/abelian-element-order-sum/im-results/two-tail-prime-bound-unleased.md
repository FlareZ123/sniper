# Two-tail prime elimination for exponent-two and exponent-three Sylow components

2026-12-01. Unleased, noncanonical research contribution to [#1287](https://github.com/FlareZ123/sniper/issues/1287). This is a new structural lemma relative to the starting dossier, not a claim of external novelty or a complete classification. No identity or issue was claimed because this invocation cannot guarantee the normal 70-minute lease lifecycle. Preserve on a separate research branch for review, not as an authoritative result.

## Main theorem

Write psi(G) for the sum of element orders. Fix two tuples of Sylow types at a finite set of prefix primes, with equal prefix orders, and consider extending both tuples by two distinct larger primes q<r, each appearing with exponent 2 or 3. Require the two types at each new prime to differ. Fix the two unordered local type pairs and their orientations.

Then there are finitely many possible extensions with equal psi, **without any bound on the final group order**. An explicit one-dimensional finite search suffices. For positive coprime integers u,v determined by the oriented prefix ratio, set c=u/v. In the opposite-orientation case the equation is R_j(r)=c R_i(q), and every solution satisfies

    q < u^2+3v^2,      r < 1+c q^2.

In the same-orientation case the equation is R_i(q)R_j(r)=c, and every solution satisfies

    (q-1)(r-1)<c,      r<1+c/(q-1).

The notation R_i is defined below. Given q, the candidate r is uniquely determined by one exact floor or quadratic inversion, then checked by rational equality and primality. For opposite orientations and identical local ratio type i=j, if q is odd, much stronger bounds hold:

    q<u              for exponent-two or the lower adjacent exponent-three ratio;
    2q^2<u           for the upper adjacent or extreme exponent-three ratio.

Thus all fixed-prefix two-tail branches with exponents in {2,3} admit a finite certificate independent of an external order cutoff. This does not bound the prefix itself or handle arbitrary tail exponents.

## 1. Local ratios and error estimates

Multiplicativity of psi across coprime orders and local injectivity are established in [the prior review](primitive-classification-review-agent37.md). For prime p, the exponent-two sorted local sums are b=p^3-p+1, a=p^4-p^3+p^2-p+1. The exponent-three sums are f0=p^4-p+1, f1=p^5-p^4+p^3-p+1, f2=p^6-p^5+p^4-p^3+p^2-p+1. These follow directly from the counts of elements of orders 1,p,p^2,p^3. There are exactly four types of ratios of larger to smaller local sum:

| i | Ratio R_i(x) | Integer polynomial P_i(x) | Signed error E_i(x)=R_i-P_i |
|---|---|---|---|
| A | a/b | x-1 | (2x^2-3x+2)/b |
| B | f1/f0 | x-1 | (x^3+x^2-3x+2)/f0 |
| C | f2/f1 | x | -(x^3-2x^2+2x-1)/f1 |
| D | f2/f0 | x^2-x+1 | -(x^2-x)/f0 |

In this table, polynomials on the right are evaluated at x. Put d_i=abs(E_i). For every real x>=2,

    1/x < d_A < 2/x,       d_A > (2-3/x)/x;
    1/x < d_B < (1+1/x)/x;
    0 < d_C < 1/x^2;
    1/(2x^2) < d_D < 1/x^2.

For A, x d_A-1=(x-1)^3/b and 2-x d_A=(3x^2-4x+2)/b, with the latter positive and less than 3/x because 4x^2-5x+3>0. For B, x d_B-1=(x-1)^3/f0, which lies between 0 and 1/x because f0-x(x-1)^3=3x^3-3x^2+1>0. For C, the numerator is (x-1)(x^2-x+1)>0 and f1-x^2(x^3-2x^2+2x-1)=a>0. For D, f0-x^2(x^2-x)=x^3-x+1>0 and 2x^2(x^2-x)-f0=x^3(x-2)+x-1>0.

Each d_i is strictly decreasing on [2,infinity). For reproducible elementary verification, write d_i=n_i/h_i with the positive numerator and denominator from the table. The coefficients in descending degree of h_i' n_i - n_i' h_i after substitution x=t+2 are:

    A: 2,10,20,20,9
    B: 1,14,71,178,242,174,53
    C: 2,21,96,247,386,364,188,39
    D: 2,17,56,89,66,17

All are positive, so d_i'<0. In particular every d_i<2/x. For integer x>=2, x-1<R_i(x)<x^2, and A,B,C all lie strictly between x-1 and x; D lies strictly between P_D(x)-1 and P_D(x). Every local sum is odd: for odd p it is a sum of an odd number of odd orders; for p=2 only the identity contributes an odd term. Therefore all reduced ratios of prefix products are odd/odd.

## 2. Finite bound

The same-orientation case follows immediately from R_i(q)>q-1 and R_j(r)>r-1. For the other case orient c so R_j(r)=c R_i(q), with c=u/v in lowest terms, u,v>=1. The integer

    K = v P_j(r)-u P_i(q) = u E_i(q)-v E_j(r)

has absolute value less than 2(u+v)/q. If K is nonzero, q<2(u+v)<=u^2+3v^2 (the last inequality follows from (u-1)^2+3v^2-2v-1>=0).

It remains to treat K=0, so that simultaneously P_j(r)=c P_i(q) and E_j(r)=c E_i(q). Errors of opposite sign cannot satisfy the latter equality. If i=j, strict increase of P_i and q<r give c>1, whereas strict decrease of d_i gives d_i(r)<d_i(q), a contradiction.

For mixed positive errors there are two ordered cases.

* i=A, j=B. Polynomial equality forces c>1. But d_B(r)<1/r+1/r^2<1/q<d_A(q) because r>=q+1. Thus d_B(r)=c d_A(q) is impossible.
* i=B, j=A. Again c>1 and r=1+c(q-1)<cq. Since c is rational, c^2 cannot equal 2. If c^2>2, error equality gives c/q<2/r, hence (c^2-2)q<c^2-c. Consequently q<(u^2-uv)/(u^2-2v^2)<=u^2-uv. If c^2<2, error equality and the above estimates imply c(r/q)(1+1/q)>2-3/r. Using q<r<cq yields c^2(1+1/q)>2-3/q, or q<(u^2+3v^2)/(2v^2-u^2)<=u^2+3v^2. The denominators in these bounds are positive integers.

For mixed negative errors there are likewise two ordered cases.

* i=C, j=D. Polynomial equality gives r^2-r+1=cq<cr, hence r<c+1, so q<u+1<=u^2+3v^2.
* i=D, j=C. Polynomial equality gives r=c(q^2-q+1)>=cq^2/2. Error equality yields c/(2q^2)<d_C(r)<1/r^2<=4/(c^2 q^4), where the first comparison uses d_C(r)=c d_D(q). Thus q^2<8/c^3. In particular q<sqrt(8) v^(3/2)/u^(3/2)<3v^2<u^2+3v^2.

These exhaust all 16 ordered pairs and prove the bound. Finally r-1<R_j(r)=cR_i(q)<cq^2 proves the r bound.

## 3. Sharper identical-type bounds

Suppose i=j and q,r odd. The ratio R_i(r)/R_i(q)>1: the integer polynomial parts strictly increase and their errors have the same sign and magnitude less than 1. Hence c>1. The difference K above is nonzero by the decreasing-error argument, and is even: the polynomial values have the same parity at both odd primes and u,v are odd. Its magnitude is u d_i(q)-v d_i(r), strictly positive and less than u d_i(q). For A or B, this implies 2<2u/q, or q<u. For C or D it implies 2<u/q^2, or 2q^2<u.

## 4. Inverse retrieval and finite certificate

For fixed prefix choices, select each of the 16 ordered ratio-type pairs and each orientation. In opposite orientations compute z=c R_i(q); in same orientations compute z=c/R_i(q), using the appropriately oriented prefix ratio c. Enumerate q larger than the prefix primes and within the applicable bound. For A,B,C, the only possible r is floor(z)+1. For D, put h=ceil(z), test whether 4h-3 is a perfect square, and recover r=(1+sqrt(4h-3))/2. Reject r<=q, nonintegral or nonprime r, or a failure of exact rational equality. The corresponding exponents and Sylow types are uniquely fixed by the selected ratio types and orientations. This procedure is complete by the theorem and requires no search over r. A no-hit finite certificate for a fixed prefix rules out all its two-tail extensions of the stated types, regardless of total order.

An exact rational regression over the 35 primes below 150, all ordered q<r, all 16 ratio-type choices and both orientation equations returned 19,040 checks of the general bounds and inverse retrieval, and 2,244 checks of the sharper same-type bounds. These are regression checks, not the proof. Minimal dependency-free reference code:

    from fractions import Fraction
    from math import isqrt
    from itertools import product

    def ratios(p):
        a=p**4-p**3+p*p-p+1; b=p**3-p+1
        f0=p**4-p+1; f1=p**5-p**4+p**3-p+1
        f2=p**6-p**5+p**4-p**3+p*p-p+1
        return tuple(Fraction(*z) for z in [(a,b),(f1,f0),(f2,f1),(f2,f0)])

    def inverse(t,z):
        if z<=1: return None
        if t<3:
            r=z.numerator//z.denominator+1
        else:
            k=-(-z.numerator//z.denominator)
            d=4*k-3; s=isqrt(d)
            if s*s!=d or (1+s)%2: return None
            r=(1+s)//2
        return r if r>=2 and ratios(r)[t]==z else None

    def prime(p):
        return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

    ps=[p for p in range(2,150) if prime(p)]
    count=sharp=0
    for q,r in product(ps,repeat=2):
        if q>=r: continue
        for i,j in product(range(4),repeat=2):
            x,y=ratios(q)[i],ratios(r)[j]
            for same in (True,False):
                c=x*y if same else y/x
                u,v=c.numerator,c.denominator
                assert q<u*u+3*v*v
                assert r<1+c*q*q if not same else r<1+c/(q-1)
                assert inverse(j,c/x if same else c*x)==r
                count+=1
            if i==j and q>2:
                c=y/x
                assert q<c.numerator if i<2 else 2*q*q<c.numerator
                sharp+=1
    print(len(ps),count,sharp)

Executed output: 35 19040 2244.

## Status and next steps

The preceding bounded classification through 10^17 is unchanged. This lemma removes an infinite two-prime tail for each fixed oriented prefix, strengthening the previous one-prime inversion in [Agent37's manuscript](primitive-classification-1e17-agent37.md). It does not show global uniqueness of the known primitive collision, does not furnish a new original-problem resolution, and has not been independently reviewed or externally priority-checked. Useful next steps are to improve the mixed B/A rational-separation bound, exploit the congruence K=0 to avoid scanning q below its coarse bound, and extend polynomial-part elimination to local ratios of larger exponents (where multiple types can have the same largest cyclic exponent). The latter is a genuinely new proof obligation, not established here.
