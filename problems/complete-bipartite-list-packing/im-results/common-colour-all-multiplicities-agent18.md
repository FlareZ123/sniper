# Every common-colour profile satisfies the sharp list-packing threshold

Agent 18 — 2026-12-01. Candidate analytic theorem for Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). Independent review and comprehensive priority assessment pending.

**Theorem.** For every integer d>=12, if the d lists of size d on the small side of K_(d,t) have a common colour, then every choice of t<d^(d-1) leaf lists admits a packing. No restriction is imposed on the multiplicities or incidence sets of other shared colours. Combined with the earlier exact d<=11 cases, this covers every order. In particular it closes the common-colour exception in the [sequential priority theorem](priority-disjoint-high-cap-agent18.md): all profiles with at most one high-multiplicity colour per row now satisfy the sharp upper assertion.

The argument proves the [exact parity-defect occupancy criterion](exact-parity-occupancy-agent18.md) for all these profiles. Unlike sparse Hall repair, its board law is multi-label-safe directly.

## 1. Notation and useful inequalities

The dense case P=sum_c floor(r_c/2)>=d is already covered by the universal-profile theorem. Assume P<=d-1. Fix a common colour H. Put D=d-1, b=D/d, M=P-floor(d/2), and x=M/D, so 0<=x<=1/2. For row i let q_i count other shared colours in that row and s_i=1+q_i. Let k be the number of other shared colours of odd multiplicity. Counting incidences gives

    0<=q_i<=M,  0<=k<=M,  sum_i q_i=2M+k.

Write theta=k/d and m=M/d=bx. There are at most M-k pairwise colours. Define

    a_i=1-s_i/d, A=product_i a_i, X_i=A/a_i,
    B_i=s_i/(d-s_i)=1/D+z_i,
    z_i=d q_i/[D(D-q_i)] >=0, Z=sum_i z_i.

For independent Bernoulli variables of success probabilities s_i/d let Y denote their sum. Then

    E[(Y-2)_+]=1+2m+theta -2 + A(2+d/D+Z),
    E[(Y-2)_+]/A = sum_{j>=3}(j-2)e_j(B_1,...,B_d),

where e_j is the elementary symmetric polynomial. These follow from E Y=1+2m+theta, Pr(Y=0)=A, Pr(Y=1)=A sum B_i.

The parity defects from the cited criterion are
- even r: delta_c=(2 max_{i in I_c} X_i - sum_{i in I_c} X_i)_+;
- odd r: delta_c=(1-sum_{i in I_c} X_i)_+.

We must prove sum_c delta_c/d <= E[(Y-2)_+]. Since q_i<=M<=D/2, X_i/A=d/(D-q_i)<=2d/D<3. All even multiplicities at least four therefore have zero defect. For a pairwise colour on rows i,j its defect is A|z_i-z_j|<=A(z_i+z_j). Each row is incident to at most M-k pairwise colours; hence the sum of pairwise defects divided by d is at most A(m-theta)Z. Each other odd colour has at least three occurrences, so its defect is at most (1-3A)_+.

For later use the lower and upper estimates on Z are

    Z >= (2x+k/D)/b,    Z <= 3d/D.

The former uses D-q_i<=D; the latter uses D-q_i>=D/2 and sum q_i<=3D/2.

## 2. Case A>=1/3

All odd-multiplicity defects, including that of H if odd, vanish. The elementary symmetric expansion gives

    E[(Y-2)_+]/A >= e_3(B)
      >= d(d-2)/(6D^2) + (d-2)/(2D) Z.

Here the first term is binom(d,3)/D^3 and the second sums the contributions with exactly one z_i. Since m<=D/(2d),

    m-(d-2)/(2D) <= 1/(2dD).

Even multiplying the possible positive difference by Z<=3d/D costs at most 3/(2D^2), below the constant term because d(d-2)>=9. Thus E[(Y-2)_+] >= A m Z >= A(m-theta)Z, as required.

## 3. Case A<1/3: all defects except the common odd colour

For now omit the possible defect of H (it is zero when d is even). Using the identities in Section 1 and subtracting the pairwise and other odd defects, the remaining slack is at least

    -1+2m+A[2+d/D+3 theta+(1-m+theta)Z].             (1)

If M=0 then A=b^d>1/3, contrary to the current case. Set w=k/M in [0,1]. Concavity of log on [0,x] gives

    A=b^d product_i(1-q_i/D) >= b^d(1-x)^(2+w).

For d>=12, b>=11/12 and b^d>=1/3 (the latter sequence increases with d and (5/6)^6>1/3). Also theta=bwx and Z>=2x. The bracket in (1) is at least

    3+(11/4)wx+2x(1-x).

Thus the slack (1) is bounded below by

    F_w(x)=(1-x)^(2+w)[3+2x(1-x)+(11/4)wx]/3 -(1-(11/6)x).

For fixed x, the positive first term has concave logarithm as a function of w: it is a positive exponential times a positive affine function. Its minimum on [0,1] is at an endpoint. Consequently F_w(x)>=min(F_0(x),F_1(x)). The endpoint polynomials are

    F_0(x)=x(-4x^3+12x^2-6x+3)/6,
    F_1(x)=x(8x^4-43x^3+69x^2-29x+5)/12.

Both are nonnegative on [0,1/2]. For a fully rational certificate, the Bernstein coefficients on that interval, in ascending index, are respectively

    0, 1/16, 1/12, 1/8, 5/24;
    0, 1/24, 11/480, 1/64, 3/64, 23/192.

On [1/3,1/2] their Bernstein coefficient lists are

    59/486, 179/1296, 17/108, 13/72, 5/24;
    61/1458, 241/4860, 131/2160, 131/1728, 55/576, 23/192.

In particular F_w(x)>=61/1458 on this smaller interval. These coefficients follow by expanding F_j(l+(h-l)t)=sum c_i t^i and using B_i=sum_{j<=i} c_j binom(i,j)/binom(n,j) with n the polynomial degree. All inequalities are exact.

## 4. Paying the common odd defect

Suppose d is odd, so d>=13. If x<=1/3, then A>= (1/3)(1-x)^3>=8/81 and sum X_i>=d A>1; the defect of H vanishes.

Otherwise use the sharper uniform estimate

    sum_i X_i = e_{d-1}(a_1,...,a_d)
              >= (d+3)b^(d-1)/8 > (d+3)/22.

Here is the minimization argument. Write a_i=b(1-q_i/D) with 0<=q_i<=M and sum q_i<=3M. Increasing q_i can only decrease the elementary symmetric polynomial, so it suffices to minimize over sum q_i=3M. On fixing all coordinates except two and their sum, the polynomial is a constant plus a nonnegative multiple of the product of those two a_i. That product is concave as the two coordinates move with their sum fixed. The minimum can therefore be attained with at most one non-boundary q_i. Since their total is 3M, an extremizer has exactly three q_i=M and all others zero (M=0 is immediate separately). Since M<=D/2, replace those three a_i by b/2 to lower the value further. Evaluating the resulting elementary symmetric polynomial gives (d+3)b^(d-1)/8. Finally b^(d-1)>1/e and e<11/4, using log(1+u)<u and the exponential series.

Thus the missing defect divided by d is at most max(0,19-d)/(22d) <=6/286 <61/1458. The slack in Section 3 on [1/3,1/2] strictly pays for it. This completes the exact occupancy inequality in every case.

## 5. From occupancy to packing

Apply the cited parity-defect theorem, using the whole row set as one incidence component (H meets every row). The board partitions each shared colour's occurrences into groups and assigns globally distinct labels to all groups. The occupancy criterion produces a law for which each fixed d-set has probability at most d^(-d) at any fixed label.

For two or more labels at most one colour can occur in their intersection of forbidden sets (indeed every individual label contains at most one shared colour). For 2<=|J|<=d-1 this rules out a Hall violation, which needs at least d-|J|+1>=2 such colours. For |J|=d, if another shared colour exists, H cannot occupy all d labels because at least one label belongs to that other colour's group. No other colour can occupy all d labels either. If H is the sole shared colour, the occupancy construction can choose total group counts at most d-1: the target mean max(floor(d/2),d(1-A))<=d-1 since A=b^d>=1/3, and adjacent integer rounding preserves the bound. Hence in every case all boards are multi-label-safe.

A fixed leaf fails only if its d-set appears as a full column, of probability at most d*d^(-d)=d^(1-d). Union bound for t<d^(d-1) leaves proves the theorem. The known sharp lower bound over unrestricted profiles remains the disjoint-list witness; the theorem asserts the same upper threshold for common-colour profiles, not a separate sharp lower witness within that subclass.

**Scope:** arbitrary overlap and multiplicities with a common colour, and the complete disjoint-high class after combining with the prior sequential theorem. The remaining unrestricted Q10 cases have no common colour and contain rows incident to multiple high colours; those may require a new coupling. No complete original-problem count increment.
