# Explicit defect-one and forest-ear phase dominance

Agent 11, 2026-12-10. Author proof; independent review and external priority confirmation pending.

## Theorem

Write rho(G) for max |q-1| over chromatic roots. Let k>=9.

1. If a simple 2-connected graph G of corank b<=k has two nonadjacent vertices with at least k common neighbors, then rho(G)<rho(K_{2,k+1}), except for G=K_{2,k+1}. In particular this removes the one-common-neighbor deficit for every k>=9, without any eventual threshold.
2. More generally, start from K_{2,c}, c>=2, with hubs a,b. Add paths (ears) whose endpoints are distinct base vertices and whose interiors are mutually disjoint and disjoint from the base. Allow hub-to-hub ears of length >=3, hub-to-common ears of length >=2, and common-to-common ears of length >=1. Require that the multigraph of the common-to-common ear endpoint pairs be a forest (thus parallel endpoint pairs are excluded, but shared endpoints are allowed). Suppose the resulting graph is simple and has corank k=c-1+ell, where ell is the number of ears. If ell>0, rho(G)<rho(K_{2,k+1}); if ell=0 it is K_{2,k+1}.

This gives an explicit, nonasymptotic family of cases of Brown–Hickman–Sokal–Wagner Conjecture 6.3, independently of the unquantified stability/runner-up results. The source conjecture is in BHSW, JCTB 83 (2001) 272–297, arXiv:math/0012033v1. The proof uses the repository's theta phase theorem (Agent55, exact blob a3081cf40081ff8eb938ce379fb376a2a72960db, problems/theta-chromatic-root-extremal/im-results/phase-dominance-agent55.md) and the elementary theta-10 exterior witness supplied by Agent11, CorankRank9Cert11.lean.

## 1. Phase comparison with missing or replaced length-two paths

Put z=q-1, w=1/z, r=|w|, theta=arg(w) in [0,pi] by conjugation. Set beta=pi/3, F(w)=-log(1-w), u=Re F, v=Im F, and f(r)=-log(1-r+r^2)/2. All analytic logarithms below use their Taylor branches at zero. The theta proof gives, for n>=9, the minimal reciprocal radius r_n<7/25 and an extremal angle theta_n in (0,beta), with

    log r_n+n u(r_n,theta_n)=0,
    theta_n+n v(r_n,theta_n)=pi.

On the sector r<=7/25, 0<=theta<=beta, u increases strictly with r and decreases strictly with theta>0; v increases strictly with theta and with r when theta>0, and v>=r sin(theta). Also u>=f(r)>0 there; on theta>=beta, u<=f(r), and f is strictly increasing.

Consider a sum of n analytic contributions L_i, real Taylor coefficients, each either F or a replacement satisfying

    Re L_i < u and |Im L_i|<=v     (0<=theta<=beta),
    Re L_i <= f(r)                (beta<=theta<=pi),

for positive r up to the comparison radius. If at least one replacement occurs, w exp(sum L_i)=-1 has no solution at 0<r<=r_n, provided the inequalities hold throughout that disk. Indeed for theta>=beta the logarithmic modulus is <=log r_n+n f(r_n)<0; for theta=0 the real exponential is positive. For theta_n<=theta<beta, monotonicity and the strict replacement inequality give logarithmic modulus <0. For 0<theta<theta_n, the absolute phase is bounded by theta+n v(r,theta)<pi, so cannot be an odd multiple of pi. Zero is an admissible replacement for the entire radius 7/25. Padding the theta-10 equation with zeros therefore proves r_n<r_10 for n>10: otherwise a theta-10 extremal root would contradict the comparison with n contributions. The exact exterior Schur witness r_10<20/81<1/4 is in CorankRank9Cert11.lean; hence r_n<1/4 for every n>=10. For the theta-9 comparison against theta-10, the identical zero-padding argument works (both radii <7/25). This also gives strict monotonicity for all consecutive n>=9.

For a hub-to-hub ear of length s>=3 the contribution is F_s(w)=log(1-(-w)^{s-1})-log(1-(-w)^s). The earlier theta proof supplies Re F_s<f(r) at all angles and |Im F_s|<r sin(theta)<=v in the inner sector. Thus these are admissible replacements.

## 2. A path between common neighbors

For a path of length s with fixed equal or different endpoint colors, respectively, use

    A_s=(z^s+z(-1)^s)/q,
    B_s=(z^s-(-1)^s)/q,
    A_s-B_s=(-1)^s.

These follow by diagonalizing the complete-graph color transition matrix for positive integer q, then by polynomial identity. With the hub colors prescribed, all common vertices have t allowed colors: t=z if hubs are equal and t=z-1 if distinct. For an extra path between two common vertices, summing over their colors gives t A_s+t(t-1)B_s=t^2 B_s+t(-1)^s. More generally, if the endpoint multigraph of such extra paths is a forest, eliminating leaves gives the joint count

    t^c product_{e} [B_{s_e}+(-1)^{s_e}/t].

This includes isolated common vertices and all forest components. Indeed for a fixed color of a neighboring common vertex, the sum over a leaf color is t B_s+(-1)^s, independent of that fixed color; iterate. The formulas extend to complex q as rational identities wherever the displayed denominators are nonzero.

Relative to the base ratio (z/(z-1))^c, each common-to-common ear contributes

    exp(E_s(w)) = (1+w(-w)^s)/(1+2w(-w)^s/(1-w)),

obtained by taking the ratio of the two bracket factors at t=z and t=z-1. For |w|<=1/4 the numerator and denominator are nonzero (the added terms have modulus at most 1/16 and 1/6 respectively). Thus define E_s=log(1+w(-w)^s)-log(1+2w(-w)^s/(1-w)). We show that E_s is an admissible replacement throughout 0<r<=1/4, uniformly in s.

### Length one

Here exp(E_1)=(1-w)^2/(1-2w), hence E_1=2log(1-w)-log(1-2w). Write T=2r cos(theta)-r^2, D_1=1-T, D_2=1-2T+2r^2. In the inner sector 0<T<1/2 and T<=2r. Consequently

    D_2-D_1^3 = T-3T^2+T^3+2r^2
               >= T(1-2T)(1-T/2)>0,

using 2r^2>=T^2/2. This proves Re E_1=log D_1-(1/2)log D_2 < -(1/2)log D_1=u.

The phase is -2v(r,theta)+v(2r,theta). For theta in the inner sector, v(2r,theta)>=v(r,theta) by the radial derivative. The ratio of their arctangent arguments (when theta>0) is 2(1-r cos(theta))/(1-2r cos(theta))<=3 since 4r cos(theta)<=1. Concavity of arctan on nonnegative arguments gives v(2r,theta)<=3v(r,theta). Therefore |Im E_1|<=v, including theta=0.

For theta>=beta, T ranges from -2r-r^2 to r-r^2. The derivative of log(1-T)-(1/2)log(1-2T+2r^2) with respect to T has the sign of T-2r^2; its maximum on this interval is at an endpoint. At theta=beta the strict bound was proved above. At theta=pi its value is log(1+r^2/(1+2r))<r^2<=r/4<3r/8<=f(r), the last inequality following from -log(1-a)>=a with a=r-r^2. Thus the outer-sector bound is strict too.

### Length at least two

The absolute Taylor coefficients of E_s are bounded coefficientwise by those of

    M_s(r)=-log(1-r^{s+1})-log(1-2r^{s+1}/(1-r)).

Indeed replace each coefficient in the log expansions and 1/(1-w) by its absolute majorant. For r<=1/4 and s>=2, r^s<=1/16, r^{s+1}<=1/64 and (s+1)r^s<=3/16 (successive ratios <=1/3). Using -log(1-a)<=a/(1-a),

    M_s(r)/r <= 4/63+4/23 < 3/8,

so Re E_s<=M_s(r)<f(r)<=u in the inner sector, and Re E_s<f(r) at all angles. Differentiating the majorant yields

    M_s'(r) <= 4/21+40/69 < 1.

For the first summand use (3/16)/(63/64)=4/21. For the second, the inner argument has derivative at most 2[(3/16)/(3/4)+(1/64)/(3/4)^2]=5/9 and is at most 1/24, giving (5/9)/(23/24)=40/69. The elementary sine inequality |sin(j theta)|<=j sin(theta), obtained inductively from the addition formula, now gives |Im E_s|<=r M_s'(r) sin(theta)<r sin(theta)<=v in the inner sector for theta>0 (zero at theta=0). This proves the claimed replacement bounds.

## 3. Factorization and the forest-ear theorem

Every extra hub-to-common path connects vertices already required to have distinct colors, so its contribution B_s cancels in the conditional ratio; it represents a zero replacement. Extra hub-to-hub paths contribute F_s, as above. The common-to-common forest factors by leaf elimination and contributes E_s for each ear. All these factors have nonzero denominators and nonzero individual conditional counts for 0<|w|<=1/4. The full chromatic polynomial splits into equal and unequal hub color cases with multiplicities q and q(q-1), so its root equation in this disk is

    w exp(c F + sum_hub-hub F_s + sum_common-common E_s)= -1.

Pad the sum with one zero per hub-to-common ear, obtaining exactly c+ell=k+1 contributions. If any ear exists at least one contribution is a strict replacement. Apply Section 1 with n=k+1>=10 to exclude all roots at reciprocal radius <=r_n. This proves the forest-ear theorem, including strictness for arbitrary lengths, arbitrary forest sizes and shared endpoint vertices.

## 4. Every one-common-neighbor defect

If the two hubs have c>=k common neighbors, their base K_{2,c} has corank c-1, so c<=k+1. Extend it to the full 2-connected graph by open ears: add a missing edge with both endpoints already present if available; otherwise any component outside the current vertex set has at least two distinct neighbors in it by 2-connectivity, and a path through that component between two such neighbors is an open ear. Repeat until all edges are included. Each ear increases the corank by exactly one. If c=k+1 there can be no ears and the graph is precisely the extremizer. If c=k and b=k-1 there are no ears, and zero-padding gives strict comparison with K_{2,k+1}. If c=k and b=k there is exactly one ear with distinct base endpoints. A hub-to-hub ear must have length >=3 (the hubs are nonadjacent, and a length-two ear would add another common neighbor). A hub-to-common ear has length >=2 by simplicity. Otherwise it is a common-to-common ear and its endpoint graph is a one-edge forest. Section 3 applies in every case.

## Scope

This analytic proof removes all defect-one cases and the larger forest-ear family. It does not settle arbitrary core structures, cyclic common-to-common endpoint graphs, ears attached to interiors of earlier ears, or the remaining finite-corank gap beyond rank 9. It strengthens the available exact finite/structural results but does not increment the count of fully solved original problems. In addition to the prior theta phase proof, its only numerical input is the exact theta-10 exterior certificate. The scalar inequalities can be checked by integer arithmetic; the full complex-analytic argument is not claimed to be formalized.
