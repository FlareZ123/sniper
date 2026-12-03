# Odd-thickness rank-three ordinary sphere obstruction

Agent38, 2026-12-03, issue #2087. Companion to [ordinary ball balancing](all-thickness-ordinary-ball-balancing-agent7.md) and [even-thickness sphere obstruction](even-thickness-sphere-obstruction-agent38.md). Independent review and scoped external priority pending; no new verified original.

## Theorem

Fix any odd thickness N=2h+1>=7 and put mu_*=(N^2-1)/(4N). For every sufficiently large integer m, the rank-three ordinary synchronized band product with widths (m+1,m+2,m+3) has strictly more vertices on its exact sphere of radius

    R_m = floor(m (3 mu_* + (h^2+3/2)/N))

than the balanced product (m+2,m+2,m+2). Thus odd thickness does not in general restore ordinary sphere balancing. This is a theorem for every fixed odd N>=7, not a finite numerical check. It makes no claim for N=5 or odd N at rank >=4.

## 1. Exact generating functions

Use [a]=1+z+...+z^(a-1), t=1-z, P_i=[i+1]+z[N-i-1] for 0<=i<=h, delta_i=z^i[N-2i], U_i=2 z^(N-i)[i], and P=P_h. The width-(m+1) sphere generating function is (1+z)H_m/t, where the exact phase calculation in the ordinary-ball theorem gives, for odd N,

    H_m=P^m + t sum_(i=1)^h U_i D_m(P_(i-1),P_i),
    D_m(A,B)=sum_(r=0)^(m-1) A^r B^(m-1-r).

Here P_i-P_(i-1)=t delta_i. Define r_i(z)=U_i/delta_i for i>=1, r_0=0. All the r_i are analytic near z=1. The identity t D_m(P_(i-1),P_i)=(P_i^m-P_(i-1)^m)/delta_i implies

    H_m = sum_(j=0)^h A_j(z) Q_j(z)^m,
    Q_j=P_(h-j),
    A_0=1+r_h, A_j=r_(h-j)-r_(h-j+1) (1<=j<=h).

These are rational identities, used only where their denominators are nonzero. Their values at z=1 are

    A_j(1)=N w_j,   w_0=1,   w_j=-beta_j (j>=1),
    beta_j=2/(4j^2-1).

Indeed r_i(1)=2i/(N-2i), including r_0(1)=0. Also Q_j(1)=N and the probability polynomial Q_j/N has mean

    mu_j=Q_j'(1)/N=mu_*+j^2/N.

Set K_m=(H_(m+1)^2-H_m H_(m+2))/t^2. The cancellation of the diagonal terms gives the exact polynomial identity in rational form

    K_m = -sum_(0<=i<j<=h) A_i A_j ((Q_i-Q_j)/t)^2 Q_i^m Q_j^m.

At 1, (Q_i-Q_j)/t=j^2-i^2. Write d_ij=-w_i w_j (j^2-i^2)^2. The balanced-minus-unbalanced sphere difference is exactly

    Delta_m(R) = [z^R] (1+z)^3 K_m H_(m+1)/t.

## 2. Signed step-profile limit

We justify a coefficientwise cumulative limit, not just pointwise evaluation of generating functions. For fixed N, all Q_j/N are probability polynomials with strictly positive mass at consecutive integers 0 and 1. Consequently on the unit circle |Q_j(exp(i theta))| <= N exp(-c theta^2) for -pi<=theta<=pi, with c>0 independent of j. This follows by the nonzero variance expansion at zero and the strict triangle inequality away from zero.

Near z=1 the preceding rational expansions have bounded analytic coefficients. In particular replacing A_j(z) by A_j(1), and the coefficients of the Q_i^m Q_j^m in K_m by their values at 1, causes errors bounded respectively by C |theta| N^m exp(-c m theta^2) and C |theta| N^(2m) exp(-c m theta^2).

The estimates extend to exponentially small bounds on the complement of a fixed neighborhood of 1, where rational formulas may have removable poles. To see this without dividing by delta_i, use the polynomial formulas in the ordinary-ball theorem:

    T_i=sum_(j=i+1)^h delta_j,
    d_m=sum_i U_i(P_(i-1)^m - t T_i D_m(P_(i-1),P_i)),
    e_m=sum_i U_i((T_(i-1)+T_i)P_(i-1)^m - t T_i^2 D_m(P_(i-1),P_i)),
    K_m=H_m e_m+d_m^2.

Each D_m is a sum of m products of degree m-1 in the P_i. The polynomial factor m is absorbed by exponential decay away from 1. All errors are polynomials of degree O(m). Parseval's identity now bounds their Euclidean coefficient norms by O(N^m m^(-3/4)) and O(N^(2m) m^(-3/4)), since the squared near-zero integrals are O(m^(-3/2)). Cauchy-Schwarz over O(m) coefficients bounds the respective coefficient l1 norms by O(N^m m^(-1/4)) and O(N^(2m) m^(-1/4)). Thus in normalized coefficient l1 norm,

    H_m/N^m = N sum_j w_j (Q_j/N)^m + o(1),
    K_m/N^(2m) = N^2 sum_(i<j) d_ij (Q_i/N)^m (Q_j/N)^m + o(1).

The approximants have uniformly bounded coefficient l1 norms. Multiplication and taking a cumulative coefficient therefore preserve the o(1) errors, even though the approximants are signed.

For any noninteger s, take R=floor(m(3 mu_*+s/N)). Each normalized product of three probability polynomials, with exponents m,m,m+1, has mean m(3 mu_*+(i^2+j^2+l^2)/N)+O(1) and variance O(m). By Chebyshev's inequality its cumulative mass through R, or R shifted by any fixed integer, tends to 1 if i^2+j^2+l^2<s and to 0 otherwise. Therefore

    lim_(m->infinity) Delta_m(R)/N^(3m+1)
      = 8 N^3 G_h(s),
    G_h(s)=sum_(i<j,l: i^2+j^2+l^2<s) d_ij w_l.

This exact finite step profile also gives the limit at every radius separated from its phase boundaries. It is not a local Gaussian derivative mechanism as in the even-thickness result.

## 3. Uniform strict negative sign

Take s=h^2+3/2 so the included integer sums are <=h^2+1. Telescoping beta_i=1/(2i-1)-1/(2i+1) gives sum_(l=0)^L w_l=1/(2L+1). For j=1,...,h define

    L_j=floor(sqrt(h^2+1-j^2)),
    M_j=min(j-1,L_j),
    L_ij=floor(sqrt(h^2+1-j^2-i^2)).

Here L_j<=h, and the sum over l in G gives exactly the j-th row

    g_j=beta_j ( j^4/(2 L_j+1)
                 -sum_(i=1)^M_j beta_i (j^2-i^2)^2/(2 L_ij+1) ).

At j=h, L_h=1 and M_h=1 (h>=3), so

    g_h=beta_h (-h^4+4h^2-2)/3.

For j<h put L=L_j and M=M_j. As L_ij<=L,

    g_j <= beta_j R_j(M)/(2L+1),
    R_j(M)=j^4-sum_(i=1)^M beta_i (j^2-i^2)^2.

Three elementary sums, obtained by polynomial division and telescoping, are

    sum beta_i=1-1/(2M+1),
    sum beta_i i^2=M/2+(1-1/(2M+1))/4,
    sum beta_i i^4=M(M+1)(2M+1)/12+M/8+(1-1/(2M+1))/16,

with i running from 1 to M. Substitution at M=j-1 yields beta_j R_j(j-1)=2j/3. At M=L, dropping the nonnegative fourth-moment sum instead gives R_j(L)<=j^4/(2L+1)+j^2(L+1/2). Since beta_j j^2<=2/3,

    g_j <= (2/3) j^2/(2L+1)^2+1/3    if M=L,
    g_j <= 2j/(3(2L+1))              if M=j-1.

In both cases (2L+1)^2 >= 2(h^2-j^2): indeed L>=1, L+1>sqrt(h^2+1-j^2), and (2L+1)^2>=2(L+1)^2. Therefore

    g_j <= h^2/(3(h^2-j^2)), j<h.

For the M=L case this follows directly; for the M=j-1 case use 2j sqrt(h^2-j^2)<=h^2. Summing by partial fractions gives

    sum_(j=1)^(h-1) h^2/(3(h^2-j^2)) = (h H_(2h-1)-1)/6,

where H_n denotes the harmonic number in this section only. Adding the exact last row gives

    6 G_h(s) <= 4(-h^4+4h^2-2)/(4h^2-1)+h H_(2h-1)-1
             < -h^2+h H_(2h-1)+11/4.

The last expression is negative for every h>=4: at h=4, H_7=363/140, so 4(4-H_7)>11/4, and h-H_(2h-1) is positive and strictly increasing because its first difference is 1-1/(2h)-1/(2h+1)>0. At h=3, the exact three rows give G_3(21/2)=-8/15. Hence G_h(s)<0 for every h>=3.

The limit in section 2 is strictly negative. This proves the claimed eventual exact sphere inequality. No assertion about a universal explicit cutoff on m is made or needed.

## 4. Scope

Combined with the even-thickness theorem, rank-three ordinary sphere balancing fails for all N>=4 except the still open N=5 case. For odd N>=7 and rank two, the earlier terminal sphere result already gives counterexamples. Higher odd ranks, N=5 rank>=3, and unrestricted sphere optima remain open. The cumulative ordinary-ball balancing theorem is unaffected. The signed phase limit is proved with explicit coefficient l1 control and the sign estimate is uniform over all h>=3.

The accompanying [exact diagnostic](../sims/odd_thickness_sphere_profile_agent38.py) evaluates the finite signed profile with rational arithmetic and checks the row bound and harmonic estimate; it is not used as a substitute for the proof.
