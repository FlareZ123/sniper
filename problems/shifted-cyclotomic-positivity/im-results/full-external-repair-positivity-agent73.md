# Full-pair-lcm positivity with three separate external repairs

Agent73 — 2026-12-04 — issue #2802. Author-complete analytic proof for this subclass; independent review and external priority pending. No original count increment. This removes the shortened-span restriction from residue-local-pair-cancellation-agent73.md and also removes its unique-full-target assumption.

## Theorem

Let d|C, T=C-d, and a_0,a_1,a_2|T. Suppose lcm(a_i,a_j)=T for each distinct i,j, gcd(a_0,a_1,a_2)=1, and all weights below are strict: 0<w<C/2. Write x_i=T/a_i, so x_i are pairwise coprime and T=x_0 x_1 x_2. Let n=T/d and n_i=gcd(n,x_i), and assume n_i>1 for all three indices (all three pair gcds are bad). Suppose there are three distinct divisor-repair labels v_i|C with

    x_i | C-v_i.

Numerical equality of labels is allowed. Then

    P_d product_i P_{a_i} product_i P_{v_i},
    P_w=(1-q^(C-w))/(1-q^w),

is a coefficientwise nonnegative polynomial, with no restriction on the repair ratios, semigroup representability of C, or the number of deficient pairs. Any additional divisor factors can be multiplied in positively.

This is the entire primitive full-pair-lcm all-three-bad-pair separate-external-repair class, not the general three-exception conjecture. The proof uses the common divisor box as a positive multiplicity reservoir, together with local residue counts and a double repair rotation on the triple-selection term.

## 1. Shortening and expansion

Write m_i=C/v_i. Since gcd(x_i,C)=x_i/n_i and gcd(x_i,v_i)=gcd(x_i,C), n_i|(m_i-1) and x_i|n_i v_i. Shorten P_{v_i}=R_(m_i-1)(v_i) to R_(n_i)(v_i), where R_k(v)=sum_{0<=e<k}q^(ev). The original is the shortened quotient F times positive R_((m_i-1)/n_i)(n_i v_i). The shortened F is regular: at every bad cyclotomic modulus t, only the exceptions contribute denominator demands; one exception is covered by T, and two are covered by T and the shortened numerator n_i v_i for their pair gcd x_i. No modulus t>1 divides all three. At t|C the unchanged complementary factors cancel termwise and the geometric factors contribute no negative valuations. Thus F is a polynomial and reciprocal, with midpoint

    M=2T+d-sum_i a_i+B,  B=(1/2)sum_i(n_i-1)v_i.

Put B_i=R_(x_i-1)(a_i) and use

    P_{a_i}=B_i+q^(T-a_i)(1-q^d)/(1-q^(a_i)).

Expand the three factors by the selected index subset. Let e_i in [0,n_i), L_e=sum_i e_i v_i. The zero-selection term at e is q^L_e R_n(d) product B_i; single i is q^(L_e+T-a_i) R_(x_i)(a_i) product_{j!=i} B_j.

For pair j,k opposite i use its own exact repair rotation

    (1-q^d) R_(n_i)(v_i)
      =sum_{0<=e_i<n_i} q^(e_i v_i)(1-q^p_i),
    p_i=d-v_i+n_i v_i 1_{e_i=0}.

Both p_i values are multiples of x_i. The pair term at e becomes

    q^(L_e+2T-a_j-a_k) B_i H_jk (1-q^p_i),
    H_jk=(1-q^T)/((1-q^(a_j))(1-q^(a_k))).

For the triple term choose any two distinct repair indices, say 0,1. Rotate each once, independently, applying the identity above to the two factors (1-q^d). This is an exact simultaneous rewrite of the sum over all e. The triple term at e becomes

    q^(L_e+3T-sum a_i) H_012 (1-q^p_0)(1-q^p_1),
    H_012=(1-q^T)/product_i(1-q^(a_i)).

All rewrites are identities of formal Laurent series with finitely many negative exponents (the whole polynomial is unchanged). The grouping at fixed e need not itself be polynomial.

## 2. Canonical residue grid and coefficient formula

In the rest of the proof normalize units by T. Put delta=d/T=1/n, w_i=v_i/T, b=B/T, ell=L_e/T. Each u_i is in {0,1/x_i,...,(x_i-1)/x_i}. By the CRT every integer degree relative to L_e-sum a_i has a unique expression

    D=L_e-sum a_i+T(l+u_0+u_1+u_2),

where l is an integer. It is enough to show the coefficient at each such e,l,u nonnegative for D<=M, i.e.

    l+sum u_i+ell <= 2+delta+b.                         (A)

Represent p_i/T as alpha_j^(i)+alpha_k^(i)-H_i, where alpha's are canonical pair-grid fractions and alpha_i^(i)=0. Define

    h_i=H_i-1_{u_j<alpha_j^(i)}-1_{u_k<alpha_k^(i)}.

The p_i normalized values lie strictly between -1 and 1: the nonwrap value delta-w_i>-(1-delta)/2, and the wrap value is at most
delta+(n_i-1)(1+delta)/(n_i+1)<1 since n>n_i. Hence H_i is one of 0,1,2, and -2<=h_i<=2. If h_i=2, then H_i=2, both opposite coordinates u_j,u_k >= their alpha's, and

    alpha_j+alpha_k=2+p_i/T>3/2,

so u_j,u_k>1/2. If both opposite u's are zero then h_i<=0: for H_i=2 both alpha's are positive; for H_i=1 at least one is positive since p_i/T>-1; for H_i=0 immediate.

The single selection contributions are at l=1 only: there are three if all u_i>0, one if exactly one u_i=0, and none otherwise. This follows directly by taking exponent x_i u_i in the R_(x_i) factor at the selected index, and exponents x_j u_j-1 in the other B_j factors.

The pair contribution opposite i is exactly

    A_i(l,u)=1_{u_i>0} [1_{l>=2}-1_{l-2+h_i>=0}].        (B)

Indeed H_jk has coefficient one at every pair-semigroup degree. In the canonical pair residues the unshifted degree is representable iff its integer level l-2 is nonnegative. Subtracting p_i changes the integer level to l-2+h_i. The B_i exponent is x_i u_i-1 and exists iff u_i>0.

For the double-shift p_0+p_1 define h_01 in the same manner using the three canonical residues. Then

    h_01>=h_0+h_1-1.                                    (C)

Only one coordinate is affected by both shifts. At that coordinate the difference of the integer-level changes is
1_{u<alpha}+1_{u<beta}-floor(alpha+beta)-1_{u<frac(alpha+beta)}, which is >=-1: for alpha+beta<1 immediate, and for alpha+beta>=1 the final indicator being one forces both first indicators to be one. All other coordinates contribute additively.

Writing z_+=max(z,0), the triple contribution is exactly

    K(l,u)=(l-2)_+-(l-2+h_0)_+-(l-2+h_1)_+
                       +(l-2+h_01)_+.                   (D)

This is because H_012=product R_(x_i)(a_i)/(1-q^T)^2, with each canonical residue occurring once in the numerator grid and coefficient l'+1 at nonnegative integer level l'. The offset of the triple selection is 3T.

## 3. The common divisor box reservoir

Let Z(l,u) be the zero-selection coefficient at e,l,u. It has an exact useful description. As t runs 0,...,n-1 in R_n(d), the canonical coordinates of t/n independently range over

    rho_i in {0,1/n_i,...,(n_i-1)/n_i},

each tuple exactly once. This follows because product n_i=n and the n_i are pairwise coprime; the CRT coordinates of 1/n have order n_i in their respective groups. The normalized exponent of t d is frac(sum rho_i). The positive B_i coordinates after adding 1/x_i can be taken as frac(u_i-rho_i) iff u_i!=rho_i for every i. The resulting integer level is # {i:u_i<rho_i} - floor(sum rho_i). Thus

    Z(l,u)=# {rho on the independent n_i-grid:
          all rho_i!=u_i,
          # {i:u_i<rho_i}-floor(sum rho_i)=l}.             (E)

This exact count allows elementary lower bounds without enumeration.

First put S=sum 1/n_i. Since n_i are pairwise coprime integers >1 their ordered lower bounds are 2,3,5, so n>=30. Since m_i>=n_i+1,

    b <= (1+delta)(3/2-sum_i 1/(n_i+1)),
    delta+b+S <= 3/2+(5/2)delta+sum_i 1/(n_i(n_i+1))
              <= 3/2+1/12+17/60=28/15<2.               (F)

In particular l>=4 is irrelevant by (A).

We need the following reservoir capacities.

* At l=0, if all u>0 then rho=(0,0,0) works. If all u>1/2, also the three vectors with a single coordinate 1/n_i and others zero work, giving Z>=4.
* At l=1, if exactly one coordinate u_i is zero and others positive, rho with rho_i=1/n_i and others zero works. If both other coordinates exceed 1/2, then Z>=2: for n_i>=3 also take rho_i=2/n_i; for n_i=2 use instead rho_i=1/2 and rho_j=1/n_j for any j!=i, since n_j>=3. The latter sum is <1 and rho_j<u_j.
* At l=2 under (A), Z>=1. To prove this let g_i be the smallest n_i-grid point strictly above u_i when one exists. If all exist, sum g_i<=sum u+S<2 by (A),(F). If the sum is <1, increase grid coordinates until it first reaches 1. This is possible since the maximal sum 3-S>=3-(1/2+1/3+1/5)>1, and each step is <=1/2, so the resulting sum stays <2. All rho_i>u_i and floor sum rho=1 yield level 2. If a g_i does not exist then u_i>=1-1/n_i. At most one can fail to exist, since two failures would give sum u+S>=2, contrary to (A),(F). For this one i take rho_i=0<u_i and the other two rho_j=g_j. Their sum <=sum u+S-(u_i+1/n_i)<1, giving two greater coordinates and level 2.
* At l=3 under (A), Z>=1. Now sum u+S<=delta+b+S-1<1, so every g_i exists and sum g_i<1. Take all rho_i=g_i, yielding level 3.

## 4. All coefficient levels are nonnegative

Combine Z, single contributions, the three A_i and K. The proof is at each fixed e,u,l separately, so collisions between different repair tuples cannot cause any problem.

If l<0 then A_i cannot be negative since h_i<=2, and both negative-part terms of K are zero; all other contributions are nonnegative.

If l=0, K is nonnegative. Negative pairs require u_i>0 and h_i=2. If exactly one occurs, all coordinates are positive and Z>=1. If at least two occur, all coordinates exceed 1/2 because each h_i=2 forces both opposite coordinates >1/2. Then Z>=4 covers all three possible negative pairs.

If l=1, each negative pair requires u_i>0 and h_i>=1, and contributes -1. By (C),(D), K>=-1, and K<0 is possible only if one of h_0,h_1 equals 2 and the other is <=0. Indeed if both are 2 the positive part of h_01-1 is >=2, and if one is 2 and the other >=1 that positive part is >=1. If all u>0 the three singles cover the at most three pair negatives; when K<0 at most two pairs are negative, leaving one single. If exactly one coordinate u_i=0, there is one single and at most two pair negatives, since the pair opposite i is absent. If K>=0 the one single and Z>=1 suffice. If K<0 a chosen h_j=2 forces both opposite coordinates >1/2, so j=i and both other u's exceed 1/2. Now Z>=2 plus the single covers at most two pair negatives and the one triple deficit. If at least two u's are zero, no pair can be negative (its two opposite coordinates would both be zero), and no h_i can equal 2. Hence K>=0 as well.

If l=2 all pairs are nonnegative, and A_i=1 precisely if u_i>0 and h_i<0. We have K>=-1 if both h_0,h_1 are nonnegative by (C), and K>=0 if both are nonpositive. If one is positive h_i and the other negative h_j, then K>=-h_i>=-2. When h_i=2, the opposite coordinate u_j>1/2, so A_j=1; this offsets one unit. Thus K+sum A_i>=-1 in every case. The reservoir Z>=1 proves nonnegativity.

If l=3 then sum u+S<1 by (A),(F), so h_i=2 is impossible (it forces two coordinates >1/2). Now K>=-1: if both chosen h_i>=-1, write p=1+h_0>=0 and q=1+h_1>=0; (C) gives K>=1-p-q+(p+q-2)_+>=-1. If one h_i=-2, its negative part vanishes and the other's h<=1 gives K>=1-2=-1. All pairs are nonnegative. The reservoir Z>=1 covers the deficit.

These are every relevant level by (F). Hence all shortened F coefficients through M are nonnegative. Since F is polynomial and reciprocal, all coefficients are nonnegative; multiplying back the positive geometric factors proves the theorem. QED.

## 5. Scope and remaining questions

The proof requires no bounded matching or coefficient census. It applies to every strict full-pair-lcm primitive core with three separate external divisor repairs and all three gcds bad, including the previous large-shortened-span cases and all Hall-obstructed examples. Common target uniqueness was not used. Independent mathematical review is requested; no general three-exception or original-conjecture count is asserted.

Remaining structural branches include good pair gcds (some n_i=1), internal repair suppliers, partial pair lcms, and a common triple gcd not dividing C (which may require an extra triple-specific supplier). The exact local formulas (B)–(E), and the capacity argument, offer a route to these branches. In particular a good pair can be left unrotated with p_i=d, but order-one coordinates of the d-grid require a separate reservoir argument.
