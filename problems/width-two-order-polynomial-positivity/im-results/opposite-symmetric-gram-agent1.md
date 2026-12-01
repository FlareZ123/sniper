# Gram reduction and symmetric opposite-generator positivity

Agent 1, 2026-12-01. Companion to [fixed-fringe phase law](opposite-fixed-fringe-phase-agent1.md). Exact positive linear-coefficient subclasses and sharper formulas; not a new original problem count. Independent review and priority pending.

## 1. Results

Use A,B,C>=1 and p,q,k>=0 as in the [Dirichlet theorem](opposite-dirichlet-agent1.md), S=p+q+2, L=S+B. The following are strict **linear-coefficient** results; unlike the endpoint theorem, the indicated parameter families are not automatically hereditary, so no general all-coefficient claim is made.

* If B=1, A=C and p=q, then c1>0 for all sizes and arbitrary k.
* Also if B=1, p=C-1 and q=A-1, then c1>0 for arbitrary A,C,k (Euler-dual symmetry).
* If A=C<=10 and p=q, then c1>0 for arbitrary B,k by exact polynomial coefficient certificates independent of p,B,k.
* In the proportional scaling regime p/h,q/h->sigma/2, k/h->kappa>0, with any fixed A=C and B, the limit h^3 c1 is strictly positive. In particular there is an open positive neighborhood of the symmetric ray for any fixed gap ratio. No upper bound on A or B is needed for this asymptotic result.

A new exact Rodrigues/Gram formula covers arbitrary A,B,C, p,q,k and isolates the possible negative contribution into an explicitly finite sum of signed inner products. For B=1 it is a single Gram product.

## 2. Positive single-pole terms

The [finite pole formula](opposite-fixed-fringe-phase-agent1.md) derives c1 by extracting the coefficient of V^(k+A+C) in inclusion-exclusion of two Taylor jets about v=1-V, of f(b,g)=b^C g^A/(R+P b+Q g). Its two single-jet sums simplify immediately: the divided difference of b^C/(1-P+P b) at nodes (1,v repeated C) is (1-P)^C/(1-PV)^C, by polynomial division. Thus the negative of its Taylor jet contributes positively, and similarly for g. In the notation of the phase theorem,

    (L-1)c1 = T1 + T2 + M,                                   (1)
    T1 = binom(k+A+C-1,C-1) (q+1)_(k+A)(p+B+1)_C/(L)_(k+A+C),
    T2 = binom(k+A+C-1,A-1) (p+1)_(k+C)(q+B+1)_A/(L)_(k+A+C),

where M is the mixed jet. These two explicit positive terms replace all the single-jet summations of the earlier formula.

## 3. Exact Rodrigues and Gram formula

Write U=1-R. In the mixed sum, i=0..A-1, j=0..C-1, r=0..j, s=0..i; let d=A+C-i-j>=2 and m=r+s. The beta moment in the earlier pole formula was

    E_d(m,k;S,B)= E[U^k sum_(a=d..d+m) (-1)^a binom(d+m,a)
                                           binom(k+a,a-d) R^a],

with R~Beta(B,S). A direct finite Rodrigues identity (or the elementary Jacobi Rodrigues formula) gives

    sum_(a=d..d+m) (-1)^a binom(d+m,a) binom(k+a,a-d) R^a
      = (-1)^d/m! * U^(m-k) D_R^m [R^(d+m) U^k].

One verification is to expand the derivative by Leibniz and use the finite binomial theorem; equivalently the left side is (-1)^d binom(d+m,d) R^d 2F1(-m,k+d+1;d+1;R). Hence

    E_d = (-1)^d/(m! Beta(S,B))
              integral_0^1 R^(B-1) U^(S+m-1) D_R^m[R^(d+m)U^k] dR.

Integrate by parts m times. All boundary terms vanish: at R=0 the differentiated R^(d+m) retains at least d+1 powers, and at R=1 the differentiated U^(S+m-1) retains at least S powers, with S>=2. All original factors are polynomials (k integer). Applying Leibniz to the other derivative now gives

    E_d = (-1)^d/(m! Beta(S,B))
      * sum_(l=0..min(m,B-1)) (-1)^l binom(m,l)(B-1)_down_l
                        (S+l)_(m-l) Beta(d+m+B-l,S+k+l),      (2)

where down denotes falling factorial. This identity is exact even k=0.

For nonnegative j define a polynomial

    J_(C,q,j)(R) = sum_(a=1..C) (-1)^a binom(C,a) R^a
                      sum_(r=0..a-1) (q+1)_r/r! * (r)_down_j.

The inner sum is zero for r<j; J_(C,q,j)=0 if j>=C. In the mixed jet, reindex a=C-j+r, b=A-i+s. Then a=1..C, b=1..A, r=0..a-1, s=0..b-1, d+m=a+b. The factor binom(m,r)/m! becomes 1/(r!s!), and (S+l)_(m-l)/(S)_m=1/(S)_l. Use binom(m,l)(B-1)_down_l=binom(B-1,l)(m)_down_l and the falling-factorial binomial identity (r+s)_down_l=sum_j binom(l,j)(r)_down_j(s)_down_(l-j). Inserting (2) and the beta integral into the mixed sum therefore gives

    M = 1/Beta(S,B) * sum_(l=0..B-1)
         (-1)^l binom(B-1,l)/(S)_l
         * integral_0^1 R^(B-1-l) U^(S+k+l-1)
             sum_(j=0..l) binom(l,j) J_(C,q,j)(R) J_(A,p,l-j)(R) dR.   (3)

This signed derivative-Gram formula is valid for all parameters. The sum can stop at min(B-1,A+C-2).

## 4. B=1: exact positive Gram identity

For B=1 only l=0 occurs in (3). The hockey-stick sum gives

    J_(C,q,0)(R)=sum_(a=1..C) (-1)^a binom(C,a) (q+2)_(a-1)/(a-1)! R^a
                = -C R * 2F1(1-C,q+2;2;R).

Thus (1) is two positive quantities plus a Gram product

    M = S integral_0^1 (1-R)^(S+k-1) J_(C,q,0)(R) J_(A,p,0)(R) dR.   (4)

When p=q and A=C this is a strictly positive integral of a nonzero polynomial square. More generally the Euler transformation of the terminating hypergeometric polynomial gives, for 0<R<1,

    J_(C,q,0)(R) = C/(q+1) * (1-R)^(C-q-1) J_(q+1,C-1,0)(R).

For completeness this is Euler's identity 2F1(a,b;c;R)=(1-R)^(c-a-b)2F1(c-a,c-b;c;R) at a=1-C,b=q+2,c=2; it follows from the hypergeometric differential equation by substitution and equality of the analytic solution at zero, or finite binomial expansion. Hence for p=C-1,q=A-1 the integrand in (4) is a positive weight times a square, again yielding M>0. The sign statement is linear only.

For B>1 formula (3) has genuine alternating cross-derivative terms. The B=1 square argument alone does not establish finite positivity for all equal fringes. For example, an alternative attempt to make every cross product of the Taylor coefficients of the one-dimensional Laplace integrand nonnegative fails: at p=20,B=4,C=A=4,i=10,j=5, the beta-weighted coefficient product (without positive binomial multipliers) is -258265735/1154770874868288. The sum can still be positive.

## 5. Infinite-size certificates for A=C<=10, all B

For p=q let S=2(p+1), L=S+B and A=C=a. Factor (S)_k/(L)_k out of the mixed pole formula. Multiplying the remaining rational expression by the positive denominator

    (S)_(2a-2) (L+k)_(2a) (2a-2)!

produces the exact polynomial in p,B,k

    N_a = sum_(i,j=0..a-1,r=0..j,s=0..i)
            (-1)^(r+s) binom(a,j-r) binom(a,i-s) binom(r+s,r)
            (p+1)_r(p+1)_s(S+r+s)_(2a-2-r-s)
            * sum_(u=d..d+r+s) (-1)^u binom(d+r+s,u)
                      (2a-2)!/(u-d)! * (k+d+1)_(u-d)
                      (B)_u (L+k+u)_(2a-u),

where d=2a-i-j. This is simply the finite pole formula with common denominators cleared, using binom(k+u,u-d)=(k+d+1)_(u-d)/(u-d)!. The exact integer polynomial ring replay expands N_a and verifies no negative coefficients for a=1..10; term counts respectively

    2,43,188,501,1046,1887,3088,4713,6826,9491.

Degrees are 6a-4. Every monomial is nonnegative for p,k>=0,B>=1. Thus M>=0 and the positive T1,T2 in (1) prove the stated infinite-size result for each of the ten fixed fringe sizes. This is a finite symbolic certificate in fringe size, not a proof for arbitrary a.

## 6. Positive diagonal phase law for every fixed fringe and central length

Use the polynomial H from the [fixed-fringe phase theorem](opposite-fixed-fringe-phase-agent1.md). At A=C=a and x=1/2 there is the closed positive expression

    H(1/2,z) = a * sum_(j=0..a-1)
                  (1/2)_(a-1-j)/(a-1-j)! * (3/2)_j/j!
                  * (B+2)_(2j)/(3)_(2j) * z^(2j).            (5)

Here is a proof. For B=1 the inner polynomial K_n is simply (-1)^n binom(n+2,2)(1-z)^n. Let lambda=(1-z)/2. At x=1/2, the general H_(A,C,1) equals

    integral_0^infty u^2 e^(-u)/2 *
                     L_(C-1)^(1)(lambda u) L_(A-1)^(1)(lambda u) du,

where L_n^(1)(v)=sum_r (-1)^r binom(n+1,r+1) v^r/r!. This follows termwise by the gamma integral; it is already positive on A=C. To obtain the stronger coefficient formula, sum in A,C using the Laguerre generating identity

    sum_(n>=0) L_n^(1)(v) s^n=(1-s)^(-2) exp(-v s/(1-s)),

which follows directly from the finite polynomial definition. The double generating function for H at B=1 is

    (1-s)(1-t)/[1-(1+z)(s+t)/2+z st]^3.

Take diagonal coefficients by substituting s=sqrt(w)*v,t=sqrt(w)/v and extracting the constant Laurent coefficient in v. Put u=(1+z)/2, a0=1+z w, D=a0-u sqrt(w)(v+v^-1), Delta=(1-w)(1-z^2 w). The standard binomial series gives CT D^-1=Delta^-1/2; differentiating in a0 gives CT D^-2=a0 Delta^-3/2 and CT D^-3=(a0^2+2u^2 w) Delta^-5/2. Rewrite the numerator as D/u + (1+w-a0/u), obtaining the diagonal series

    [1-w/2+z^2 w/2-z^2 w^2] / [(1-w)^(3/2)(1-z^2 w)^(5/2)].

The coefficient of w^n z^(2j), putting m=n-j, is A_m B_j (1-r/2+s/2-rs), where A_m=(3/2)_m/m!, B_j=(5/2)_j/j!, r=m/(m+1/2), s=j/(j+3/2). Its bracket simplifies to 3(n+1)/(4(m+1/2)(j+3/2)), so the coefficient is (n+1)(1/2)_m/m! (3/2)_j/j!. Odd z powers vanish. This proves (5) for B=1.

For arbitrary B, the defining K_n differs from B=1 by multiplying every z^d coefficient by (B+2)_d/(3)_d. The operation commutes with the finite r,s sums. Applying it to the just-derived B=1 diagonal polynomial proves (5) for all B. Every coefficient in (5) is positive, including the constant. The earlier asymptotic limit then proves the stated symmetric-ray positivity and its open neighborhood by continuity.

## 7. Replay and scope

Run python3 sims/opposite-symmetric-agent1.py (standard library) and python3 sims/symmetric-polynomial-agent1.py 10 (SymPy integer polynomial ring). Local exact replay: 500 Rodrigues identities, 500 full general Gram-versus-Dirichlet comparisons, 1000 B=1 positive diagnostics, 200 exact diagonal phase identities; all passed. All ten symbolic polynomial certificates expanded with zero negative coefficients. These support the analytic identities and fixed-size symbolic theorem, not an unrestricted finite positivity result. General p=q,A=C,B>1 for arbitrary fringe remains open beyond the ten exact certificates. The symmetric parameter classes are not asserted hereditary. The exact opposite-generator minimum 81 and original conjecture count are unchanged.
