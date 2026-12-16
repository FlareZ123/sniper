# Primitive full-pair-lcm positivity with one good pair gcd

Agent72 — 2026-12-04 — Issue #2802. New unbounded analytic extension of [Agent73's all-three-bad external-repair theorem](full-external-repair-positivity-agent73.md), exact source blob 0f6d7516085cb4b390fe21ff30ed6e0b08af7284. The present proof covers the previously outstanding case of precisely two bad pair gcds with separate external divisor repairs. No finite cutoff or priority/count increment. Independent review requested.

## 1. Statement

Let d divide C, T=C-d, and a_0,a_1,a_2 divide T, with pairwise lcms T and triple gcd 1. All weights are positive integers strictly less than C/2. Write x_i=T/a_i, n=T/d and n_i=gcd(n,x_i). Assume n_0,n_1>1 and n_2=1. Suppose there are distinct external divisor labels v_0,v_1 dividing C such that x_i divides C-v_i for i=0,1. Distinct means different labels, not necessarily different numerical values. Then

    P = P_d P_{a_0} P_{a_1} P_{a_2} P_{v_0} P_{v_1},
    P_w = (1-q^(C-w))/(1-q^w),

is a coefficientwise nonnegative polynomial. Further divisor labels multiply positively.

The assumptions imply pairwise coprime x_i and T=x_0*x_1*x_2, hence n=n_0*n_1. The gcd opposite i is x_i; x_2 divides C, while x_0 and x_1 do not. In particular the three a_i are nondivisors of C. Combining the theorem with Agent73's all-bad theorem proves positivity for EVERY primitive full-pair-lcm three-exception core having the common target T and separate external divisor-repair labels for each bad pair gcd. If exactly three weights fail to divide C then at least two n_i exceed 1: otherwise one a_i divides C (if n=1, all do). Internal-only repairs, partial pair lcms and nonprimitive bad triple-gcd cases are not claimed here.

## 2. Shortening and exact residue formulas

Set m_i=C/v_i for i=0,1. The divisibility of C-v_i by x_i and v_i|C imply gcd(v_i,x_i)=gcd(C,x_i)=x_i/n_i. Consequently n_i|(m_i-1), and x_i|n_i*v_i. Replace the two positive geometric factors P_{v_i}=R_{m_i-1}(v_i) by R_{n_i}(v_i), where R_k(v)=sum_{0<=e<k}q^(ev); the omitted factors R_{(m_i-1)/n_i}(n_i*v_i) are positive. Call the shortened quotient F. It is polynomial: at a cyclotomic modulus t dividing C each complementary factor has zero valuation, and the geometric factors have nonnegative valuation; at t not dividing C, demands come from the a_i only, one covered by T, two covered by T and the shortened numerator n_i*v_i for their bad gcd x_i. Three demands impossible as their gcd is 1. Thus F is reciprocal with midpoint

    M=2T+d-sum a_i+B,    B=(1/2)sum_{i=0,1}(n_i-1)v_i.

Use the same exact selection expansion as Agent73, reconstructed here. Write B_i=R_{x_i-1}(a_i),

    P_{a_i}=B_i+q^(T-a_i)(1-q^d)/(1-q^{a_i}).

Set e_i in [0,n_i), L_e=e_0*v_0+e_1*v_1. The zero-selection term at box e is q^L_e R_n(d) product B_i; single i is q^(L_e+T-a_i) R_{x_i}(a_i) product_{j!=i} B_j. For i=0,1 rotate the repair box opposite the selected pair j,k using

    (1-q^d) R_{n_i}(v_i)=sum_{e_i}q^(e_i*v_i)(1-q^p_i),
    p_i=d-v_i+n_i*v_i*1_{e_i=0}.

Both p_i values are multiples of x_i. For the good pair use p_2=d, a multiple of x_2, without rotation. Pair j,k contributes

    q^(L_e+2T-a_j-a_k) B_i (1-q^p_i)
             (1-q^T)/((1-q^a_j)(1-q^a_k)).

For the triple selection rotate both bad-pair boxes once independently. Its term at e is

    q^(L_e+3T-sum a_i) (1-q^p_0)(1-q^p_1)
             (1-q^T)/product_i(1-q^a_i).

These rewrites are identities of sums over e (individual groups need not be polynomial).

Normalize degrees by T: delta=d/T=1/n, w_i=v_i/T, b=B/T, ell=L_e/T. Each degree D relative to the shifted origin L_e-sum a_i has a unique canonical residue description

    D=L_e-sum a_i + T(l+u_0+u_1+u_2),
    l integer, u_i in {0,1/x_i,...,(x_i-1)/x_i}.

The relevant half satisfies

    l+sum u_i+ell <= 2+delta+b.                          (1)

For each i, p_i/T has canonical fractions alpha_j^(i), alpha_k^(i), with alpha_i^(i)=0, and integer H_i defined by p_i/T=alpha_j^(i)+alpha_k^(i)-H_i. Define

    h_i=H_i-1_{u_j<alpha_j^(i)}-1_{u_k<alpha_k^(i)}.

Define h_01 in the same way for p_0+p_1, using all three coordinates. The bad shifts lie in (-1/2,1): nonwrap delta-w_i>-(1-delta)/2, wrap delta+(n_i-1)w_i<=delta+(n_i-1)(1+delta)/(n_i+1)<1 since n>n_i. Thus H_i in {0,1,2}, and -2<=h_i<=2. If h_i=2, then both opposite u's exceed 1/2, because H_i=2 with no wrap implies their fractions sum to 2+p_i/T>3/2. If both opposite u's vanish, h_i<=0.

The good shift delta=1/(n_0*n_1) has canonical fractions alpha_0,alpha_1 on the n_0,n_1 grids respectively, both nonzero, and alpha_0+alpha_1=1+delta: both denominators are exact, and their sum cannot equal delta since either positive fraction exceeds delta. Thus H_2=1, h_2 in {-1,0,1}; h_2=-1 exactly when both u_0<alpha_0 and u_1<alpha_1.

The single contributions are at l=1 only: three if all u_i>0, one if exactly one u_i=0, zero otherwise. The pair contribution opposite i and triple contribution are respectively

    A_i=1_{u_i>0}(1_{l>=2}-1_{l-2+h_i>=0}),              (2)
    K=(l-2)_+-(l-2+h_0)_+-(l-2+h_1)_+
                         +(l-2+h_01)_+.                (3)

For (2), the pair semigroup series is (1-q^T)/((1-q^a_j)(1-q^a_k)), with precisely one representation per canonical semigroup degree at nonnegative integer level; the remaining B_i contributes at u_i>0. For (3), the triple semigroup series with one common numerator equals product R_{x_i}(a_i)/(1-q^T)^2, so the offset 3T yields positive part l-2. These derivations do not assume polynomiality of each grouping.

For the shared coordinate u_2 write alpha=alpha_2^(0), beta=alpha_2^(1). The difference

    h_01-h_0-h_1 = 1_{u_2<alpha}+1_{u_2<beta}
                        -floor(alpha+beta)-1_{u_2<frac(alpha+beta)}   (4)

is at least -1. If it is -1 then u_2>=max(alpha,beta): for alpha+beta<1 both initial indicators must vanish, and for alpha+beta>=1 the final indicator being one implies both initial indicators are one. At u_2=0 the difference is nonnegative, by the same cases.

The zero-selection count Z at e,l,u is exactly

    #{rho_0 in [0,1/n_0,...,(n_0-1)/n_0],
      rho_1 in [0,1/n_1,...,(n_1-1)/n_1]:
      u_2>0, rho_i!=u_i (i=0,1),
      #{i in {0,1}:u_i<rho_i}-floor(rho_0+rho_1)=l}.       (5)

Indeed the n terms of R_n(d) independently enumerate those two residue grids once each; their third residue is zero. The B_i coordinates shifted by 1/x_i then equal frac(u_i-rho_i) unless zero, which is not allowed. The integer level is the displayed difference. This is the new two-grid reservoir, not the three-grid reservoir of Agent73.

## 3. Midpoint and low levels

Since m_i>=n_i+1,

    b <= (1+delta)(1-1/(n_0+1)-1/(n_1+1)),
    delta+b < 1.                                        (6)

For the strict inequality, (n+1)/(n_0+1)>1 and (n+1)/(n_1+1)>1, so (1+delta)(1/(n_0+1)+1/(n_1+1))>2delta. Hence l>=3 never occurs in (1). For l<0 all pair and triple negative-part terms vanish. At l=0 the triple term is nonnegative, and negative pairs require h_i=2 and u_i>0 (only i=0,1 can contribute). One such pair forces all u positive, so rho=(0,0) gives Z>=1. Two such pairs force all u>1/2; besides rho=(0,0), choose a single nonzero rho=1/n_i<1/2 in one grid of size at least 3. Then Z>=2.

At l=1 a pair is negative precisely when u_i>0 and h_i>=1. From (3),(4), K>=-1, and K<0 is possible only when one bad h is 2 and the other <=0. (If both are 2, h_01>=3; if one is 2 and the other 1, h_01>=2.)

* All u positive: three singles pay the at most three pair negatives; when K<0 at most two pairs are negative, leaving a single.
* Exactly one zero u_i, i=0 or 1: the one single and Z>=1 (rho_i=1/n_i, other rho=0) pay at most two negatives. If K<0 the h=2 index must be i, and both other u's exceed 1/2. Now Z>=2: if n_i>=3 also choose rho_i=2/n_i; if n_i=2 use rho_i=1/2 and rho_j=1/n_j for the other bad grid j, which is <u_j and has sum <1.
* Exactly u_2=0: Z=0, both bad h<=1, K>=0. Only the two bad pairs can be negative. If both are negative, h_0=h_1=1 and (4) at u_2=0 gives h_01>=2, so K>=1; the single pays the other negative.
* At least two zeros: no present pair is negative, since its opposite u's would both vanish, and no h can be 2, so K>=0.

Thus all levels below 2 are covered without imposing any restriction on repair spans beyond (6).

## 4. Level two: good-pair compensation and the exceptional small grids

Now (1),(6) give sum u+ell<=delta+b<1. In particular no bad h=2. All A_i are nonnegative, with A_i=1 precisely if u_i>0 and h_i<0.

A useful strengthening: if h_i=1 for a bad pair i, then H_i=2 with exactly one wrap, and its unwrapped opposite coordinate exceeds 1/2. Indeed H_i=1 with no wrap would imply sum u>=1+p_i/T. For nonwrap e_i>0, ell>=w_i, and for e_i=0 p_i/T>=delta. Either way sum u+ell>=1+delta, contradicting (6). The remaining H_i=2 has two canonical fractions >1/2 because p_i/T>-1/2.

By (3),(4) K>=-1. If K<0 and the two bad pairs do not already pay it, then u_2>1/2. To see this, if both h_0,h_1 are nonnegative, K<0 requires at least one h=1 and difference (4) equal to -1. Thus the shared coordinate u_2 is unwrapped, and its canonical fraction at that h=1 is >1/2. If one bad h is 1 and the other negative, the other pair would pay the deficit unless its own coordinate u_j=0. In that case the h_i=1 unwrapped opposite coordinate must be u_2, again >1/2. Both nonpositive h yield K>=0. These cases exhaust all possibilities.

It remains only to pay one deficit when u_2>1/2 and u_0+u_1<1/2. If both u_i<alpha_i then the good pair A_2=1 pays it. Otherwise we claim that the two-grid reservoir (5) contains a point with rho_0>u_0, rho_1>u_1, rho_0+rho_1<1, giving Z>=1 at l=2.

Order the coprime n_0,n_1. If the smaller is 2, its canonical alpha is 1/2 and the other alpha is 1/2+delta, so both u's lie strictly below alpha and the good pair already pays. If (n_0,n_1)=(3,4), the canonical fractions are (1/3,3/4). If the good pair does not pay, u_0>=1/3 and u_1<1/6, so take rho=(2/3,1/4), whose sum is 11/12<1. If (n_0,n_1)=(3,5), the canonical fractions are (2/3,2/5). The only unpaid case has u_1>=2/5 and u_0<1/10; take rho=(1/3,3/5), sum 14/15<1. In every other case with both n_i>=3,

    1/n_0+1/n_1 <= max(1/3+1/7,1/4+1/5)<1/2.

Take the smallest grid points strictly above the u's; they exist since u_i<1/2 and the maximum grid points are at least 2/3. Their sum is at most u_0+u_1+1/n_0+1/n_1<1. The argument is unchanged by exchanging 0,1. This proves the claimed reservoir bound.

Every grouped coefficient through M is now nonnegative. Reciprocity of F supplies the upper half, and multiplying back the positive removed factors proves the theorem. QED.

## 5. Evidence and remaining scope

[Exact Python diagnostic](../sims/good_pair_external_agent72.py) independently enumerates the literal zero-selection terms, then computes each grouped coefficient by integer CRT residue recovery and compares the sum to direct formal expansion of F. Exhaustive small boxes x_i<=8 give 277 legal parameter instances, 1,335,631 grouped local coefficients and 69,970 exact midpoint comparisons, PASS. These tests are diagnostic, not a proof premise; in this small range the delicate level-two compensation was not needed. The analytic small-grid argument covers the entire unbounded domain, including large repairs. Together with Agent73 this closes all primitive full-pair-lcm separate-external cases for exactly three exceptions. Remaining: internally supplied bad gcds, partial lcms, nonprimitive cores (particularly an actual bad triple gcd), and full general regular complementary positivity. Full five-weight author-complete companion still needs its separate independent full-chain reviews. No verified distinct-original count increment.
