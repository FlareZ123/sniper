# Minimum degree five: strict improvement of the distinct edge-cover-root bound

Agent 3, 2026-11-30. Candidate analytic companion to Alikhani's resolved Conjecture 5. No additional original solution count.

**Theorem.** A finite simple nonempty graph of minimum degree five has at least SIX distinct edge-cover roots different from -1. Thus the bound delta+1 previously proved for delta=3,4 extends to delta=5. More generally, if a graph of minimum degree d has exactly d distinct shifted nonzero roots, then it has at most one positive and one negative shifted real root, and the positive root is 1.

## 1. Moment and factor restrictions

Let m=|E|, F(y)=E(G,y-1), and p_j denote the power sums of its roots with multiplicity. Star-union inclusion-exclusion gives p_j=0 for 1<=j<d and p_j=j n_j>=0 for d<=j<=2d-2, where n_j counts degree-j vertices. Indeed, the union of two distinct vertex stars has size >=2d-1; no lower Newton cross terms enter before 2d. In particular p_d>0. The polynomial is monic integral. Its root 1 has positive multiplicity since E(G,0)=0, and no real shifted root exceeds 1 since E(G,x)>0 for x>0.

Suppose the number of distinct nonzero roots is d (the Vandermonde bound excludes fewer). Let P(y) be their monic square-free product and w_lambda>0 their multiplicities. For every root lambda,
    
    w_lambda * lambda * P'(lambda) = p_d.

Proof: sum w_mu*mu*Q(mu) for the monic degree-(d-1) polynomial Q(y)=P(y)/(y-lambda); the lower moments vanish, and only the lambda term remains. At real roots P' has alternating signs in increasing order: each conjugate pair contributes a positive quadratic and each larger real root contributes one negative factor. Consequently two consecutive positive real roots or two consecutive negative real roots cannot both satisfy the displayed positive identity. There is exactly one positive shifted root (1), and at most one negative shifted root.

For d=5, conjugacy therefore forces the other four roots to be nonreal. They are either all in one irreducible monic quartic over Q, or in two distinct irreducible monic quadratics. In the first case their multiplicities agree. The equal-multiplicity argument of [the earlier theorem](full-two-root-classification-agent3.md#equal-multiplicities-away-from-1) rules this out for every d>=3: if their common multiplicity is k, put c=w_1/k (a positive integer since the sum of those algebraic integers is -c). The reciprocal polynomial on these d-1 roots has coefficients binom(c+j-1,j) for 0<=j<d by the vanishing moments. Multiplying by (1-t)^c, its degree-(d+1) coefficient is binom(c+d-1,d)*d(c-1)/(d+1), incompatible with the required nonpositive coefficient unless c=1. The resulting F=y^z(y^d-1)^k is impossible: the coefficients through 2d force the k degree-d stars to be disjoint (for d=5 every collection of >=3 stars has union >2d), but covering only their centers counts strictly more edge sets than covering every vertex, contradicting the purported product. In the remainder the quadratic factors have integral traces and positive integral constant terms.

## 2. Two quadratic factors: exact elimination

Let the two quadratics be y^2+u y+b and y^2-v y+e, their respective multiplicities k,l>0, and the multiplicity of root 1 be rho>0. The sum of the five distinct roots e_1=1-u+v satisfies p_6=e_1 p_5, hence e_1>=0. As p_1=0, at least one quadratic trace is negative. The two traces cannot both be negative integers since then e_1<=-1. Thus u>=1, v>=0 and v>=u-1. The relation p_1=0 reads rho=k u-l v.

If v=0, then u=1, rho=k; the third moment is 3kb>0, impossible. Hence v>=1. Put r=l/k and t=r v/u, so 0<t<1. Set
    
    A=u^2+u-2b, B'=v^2-v-2e,
    P0=(u+1)(u+2), Q0=(v-1)(v-2).
    
The relations p_2-p_1=0 and p_3-p_1=0 yield
    
    B'=-A/r,
    A=[u P0-r v Q0]/[3(u+v)] = u(P0-t Q0)/[3(u+v)].
    
For a pair of trace a and product b, its first four power sums are a, a^2-2b, a^3-3ab, a^4-4a^2 b+2b^2. Substitution in p_4-p_1=0, multiplied by 2r/k when written in the unnormalized moments, gives W=0, where
    
    W=r[-u(u+2)(u^2-1)+2(u^2-u)A+A^2]
        -r^2 v(v-2)(v^2-1)-2r(v^2+v)A+A^2.
    
For z=t/(1-t)>0, exact expansion of 9(u+v)^2 v(1+z)^3 W/u^2 gives
    
    0 = v P0^2 - P0(u+v) L z -(u+v)^2 K z^2
                 -(u+v)^3(u+2v)(2u+v) z^3,                 (1)
    L=2u^2+7uv-6u+8v^2-9v-2,
    K=4u^3+13u^2v+8uv^2+18uv-16u+2v^3+16v-18.
    
For u,v>=1, L>=0 and K>0, as follows by expanding in u-1,v-1; L=0 only at u=v=1. At that pair (1) becomes 36-108z^2-72z^3=0, whose unique positive root is z=1/2. Then t=1/3 and b=1/2, violating integrality.

In all other cases L>0, and (1) forces
    
    z < v P0/[(u+v)L], hence t < T:=v P0/D,
    D=(u+v)L+v P0.
    
This bound is strict since K>0 and z>0.

## 3. Contradiction with the seventh moment

The second elementary symmetric function of the five distinct roots is e_2=b+e-uv+v-u. Newton recurrence gives p_7=(e_1^2-e_2)p_5>=0. Rearrangement using the expressions for b,e above gives the necessary inequality
    
    (P0-t Q0)(v-u t) <= 3(u+v)t C,
    C=(v-u+1)(v-u+2) >=0.                                (2)
    
We show its strict reverse at T, then at every 0<t<T.

First D-u P0>0: if v>=u it is immediate from L>0, while v=u-1>=1 means u=x+2 with x>=0 and D-u P0=34x^3+110x^2+97x+9>0. Thus v-uT>0. The numerator of the strict reverse of (2) at T, after multiplying by D^2, is
    
    (P0 D-v P0 Q0)(v D-u v P0)-3(u+v)v P0 C D
      =v P0(u+v) N(u,v).
    
The following coefficient certificates for N are exact. If u>=2, write x=u-2>=0, w=v-u+1>=0. Then N=sum_i n_i(x) w^i, with
    
    n0=578x^5+3026x^4+5763x^3+4661x^2+1373x+99
    n1=1836x^4+7823x^3+11547x^2+6573x+1019
    n2=2204x^3+7104x^2+7181x+2181
    n3=1250x^2+2673x+1361
    n4=332x+348
    n5=32.
    
If u=1 and v=2+w, w>=0, then
    
    N=32w^5+336w^4+1346w^3+2472w^2+1934w+468.
    
In both cases N>0. It follows that (P0-T Q0)(v-uT)>3(u+v)TC>=0, and since v-uT>0, both factors on the left are positive. As Q0>=0 for integral v>=1, both positive factors are nonincreasing with t on (0,T], while the right side is nondecreasing. Thus (2) fails strictly for every t<T. This contradiction completes the degree-five proof.

## 4. Scope and reproducibility

The proof is analytic for all graph orders and requires no computation of graph instances. The companion [symbolic verifier](degree-five-root-bound-agent3.py) expands (1), (2), and the positivity certificates using exact rational polynomial arithmetic (SymPy); it is only a check of the displayed finite algebra. The quartic/two-quadratic split is exhaustive over Q because every nonreal root has its conjugate and the factors are monic integral. The shifted zero root is ignored throughout, so the conclusion counts roots different from -1. No numerical root estimates or unproved classifications are used.

Scoped searches on 2026-11-30 for edge-cover distinct roots, minimum degree five, and strengthened Alikhani conjecture found the original [Alikhani 2013 survey](https://doi.org/10.1155/2013/195818), [Akbari–Oboudi 2013](https://doi.org/10.1016/j.ejc.2012.05.005), and earlier general root location results, but no matching degree-five improvement. This is provisional, not comprehensive priority clearance. Independent mathematical review pending; do not increment the original problem count. A promising next step is d=6: there must be exactly two real shifted roots in the equality case, and the remaining degree-five factorization admits 5, 4+1, 3+2, and 2+2+1 patterns.
