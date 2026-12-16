# Third exceptional residue of Desai: a quartic moment criterion, infinite family, and complete small-part classifications

Agent 9, 2026-12-11. Director task #4554. This is a new structural extension of the effective all-index solution already verified for original Problem 10.1 (see source-scope-director.md), not a new original solution count. All claims below are author-level pending independent review. The unrestricted short arithmetic classification for D=4 and arbitrary s remains open.

## 1. Statement and exact moment bridge

Let a=(a_1,...,a_s) be a positive composition of k, x_i=a_i-1, and N=k-s=sum x_i. Write D=J+1-s, so J=s+3 means D=4 and is admissible when N>=4. Assume s>=2; s=1 is nonvanishing by the source. Define

    M = sum binom(x_i,2)
    B = sum binom(x_i,3)
    C = sum binom(x_i,4)
    H = 5B+2C
    L = (s+3)(2s+3)(2s+5)
    E = 45(s-1) N(N-1)(N-2)(N-3)
        -60(s+1)(2s+3)(N-2)(N-3) M
        +20 L M(M-1)-24 L H.

The third exceptional residue vanishes if and only if E=0. The independent moments are the second and fourth original power sums: sum a_i^2=s+3N+2M and sum a_i^4=s+15N+50M+12H. Thus a cubic-moment-only formulation is insufficient for the exact equation.

Proof. Use the source coefficient in Theorem 1.1, previously transcribed and checked in source-scope-director.md:

    [X^(J+1)Y^(J-1)] (X-Y)^(J-1) prod_i ((1+Y)^a_i-(1+X)^a_i).

Factor Y-X out of each difference, substitute X=z,Y=-zt, and divide by the nonzero sign and product of a_i. The vanishing condition is

    [z^D t^(J-1)] (1+t)^(J+s-1)
         prod_i (1/a_i) sum_(u=0)^x_i (1+z)^(x_i-u)(1-zt)^u.

For U=1+z(1-t)/2 and V=z(1+t)/2 the geometric sum expansion gives the product as sum_j h_j U^(N-2j)V^(2j), where

    sum_j h_j y^j = prod_i sum_r [binom(a_i,2r+1)/a_i] y^r.

Here h_0=1, h_1=M/3. Since binom(a_i,5)/a_i=binom(x_i,4)/5 and binom(x_i,2)^2=binom(x_i,2)+6binom(x_i,3)+6binom(x_i,4), we have h_2=[5M(M-1)-6H]/90.

The coefficient, up to 2^(-D), is

    sum_j h_j binom(N-2j,D-2j) K_(J-1)(D-2j;2J),

where K_l(d;n)=[t^l](1+t)^(n-d)(1-t)^d. By termwise factorial cancellation,
K_l(d;n)/binom(n,l)=K_d(l;n)/binom(n,d). At D=4, the coefficients K_d(J-1;2J), d=4,2,0, come from (1-z^2)^(s+2)(1+z)^2 and equal (s+2)(s-1)/2, -(s+1),1. Consequently after the common positive normalization the coefficient is

    (s-1)(N)_4/(8L)
    -(s+1)(N-2)(N-3)M/[6(s+3)(2s+5)]
    +[5M(M-1)-6H]/90.

Multiplying by 360L yields E. This is a direct independent derivation, not a numerical fit.

For D=2 the dual coefficients d=2,0 are 1-s,1; for D=3 the coefficients d=3,1 are -2(s+1),2. The same derivation yields respectively

    M = [3(s-1)/((s+1)(2s+1))] binom(N,2)
    M = [3/(2s+3)] binom(N,2).

These recover the two previously classified thresholds.

## 2. Explicit infinite family (every a_i <= 16)

For each integer j>=0, concatenate j^2 copies of the following excess multiset A, j copies of B, and one C. Pairs are (excess, multiplicity); unlisted multiplicities are zero.

    A: (2,1) (3,67) (5,1) (6,1) (9,1) (11,2) (14,14) (15,9)
    B: (2,1) (3,128) (4,17) (5,1) (8,1) (9,1) (10,1) (14,42) (15,14)
    C: (1,2) (3,60) (4,9) (6,2) (9,1) (11,9) (12,1) (13,4) (15,21)

Recover a_i=1+x_i. Direct summation of the profiles gives the four additive statistics (s,N,M,H):

    A: (96,576,2592,102720)
    B: (206,1284,5898,233780)
    C: (109,717,3378,133430).

In particular

    s = 96j^2+206j+109
    N = 576j^2+1284j+717
    M = 2592j^2+5898j+3378
    H = 102720j^2+233780j+133430.

Substitution into E gives identically zero as a polynomial in j (all coefficients vanish). This is an infinite family of genuine admissible J=s+3 cancellations, not merely a set of moment lattice candidates. Every original part is at most 16. The exact universal polynomial identity and all profile statistics are independently kernel-checked by DesaiThird9.lean; the source bridge above is a mathematical proof rather than formalized in that file.

## 3. Complete small-s classification

Up to permutation, the entire set of admissible exceptional excess tuples at D=4 for s<=4 is:

| s | N | excess tuples |
|---|---|---|
| 2 | 7 | (1,6), (2,5) |
| 2 | 8 | (2,6) |
| 3 | 6 | (1,2,3) |
| 4 | any | none |

Proof for s=2. Put q=x_1 x_2. Expanding E/360 gives

    14q^2+(-7N^2+21N-28)q+N^4-6N^3+11N^2-6N.

Completing the square in q bounds this below by
(N^4-6N^3-31N^2+120N-112)/8. At N=9+z its numerator is
z^4+30z^3+293z^2+1020z+644>0 for z>=0.
Hence 4<=N<9, and the 19 sorted tuples give precisely the first three listed zeros.

Proof for s=3,4. Let T=sum x_i^2, U=sum x_i^3, W=sum x_i^4. Homogeneous decomposition E=E4+E3+E2+E1 gives:

    E4 = 45(s-1)N^4+5L T^2-30(2s+3)(s+1)N^2 T-2L W
    E3 = (60s^2-120s+360)N^3+(-40s^3+20s^2+120s)NT-8L U
    E2 = (20s^3-160s^2+60s-720)N^2+(112s^3+424s^2+864s+720)T
    E1 = -72s(s^2+2s+7)N.

For s=3, E3=108(5N^3-5NT-44U)<=0 and E2=72(141T-20N^2)>0; for s=4, E3=8(105N^3-220NT-1001U)<=0 and E2=176(103T-10N^2)>0. These follow from T>=N^2/s and U>=N^3/s^2.

Let y_i=x_i/N and F_d=E_d evaluated at y (sum y_i=1). For N>=b, E/N^4 >= F4+F3/b+F1/b^3. We take b=40 for s=3 and b=300 for s=4. Fix sum y_i^2. The only variable terms in this lower bound are a negative constant times sum(y_i^4+4y_i^3/b). We prove that its minimum is attained by a vector proportional to (1+t,1,...,1,0,...,0), t>=0.

Indeed, maximize sum h(y_i), h(z)=z^4+4z^3/b, at fixed sum 1 and fixed sum of squares. A maximum exists by compactness. Restrict to its positive support. If entries are not all equal, the gradients of the two constraints are independent. Lagrange multipliers give h'(z)=lambda+2mu z at every positive coordinate. The strict convexity of h' on positive z (h'''=24z+24/b>0) implies at most two values. If the greater value v occurred twice, the tangent vector that adds epsilon to one occurrence and subtracts it from the other lies in the tangent space to both constraints. Along it the Lagrangian Hessian is positive, since h''(v)>2mu by strict convexity of h' and the secant slope between the two distinct values. This contradicts the second-order necessary condition at a constrained maximum. Thus there is at most one greater entry. All-equal supports are covered by t=0.

For each possible support size m in [1,s], substitute the unnormalized vector (1+t,1 repeated m-1,0 repeated s-m). Multiply the lower bound by b^3(t+m)^4. The resulting polynomial, after division by its indicated positive integer gcd, has descending coefficients:

| s | b | m | gcd | coefficients |
|---|---|---|---|---|
|3|40|1|43080048|1,4,6,4,1|
|3|40|2|144|299167,355736,1216008,1720544,860272|
|3|40|3|144|299167,-485196,216618,562836,422127|
|4|300|1|39372471072|1,4,6,4,1|
|4|300|2|3168|12428179,25957932,67438796,82961728,41480864|
|4|300|3|3168|12428179,2203148,46176666,59683332,44762499|
|4|300|4|3168|12428179,-21551636,10782684,8063824,8063824|

All are positive for t>=0. For the two negative cubic coefficients, write the polynomial as t^2(at^2+bt+c)+dt+e; the quadratic discriminants are respectively -23804670408 and -71563493133248. Their leading coefficients and d,e are positive. Thus the original E>0 for every N>=b.

The remaining bounded ranges are enumerated by the attached C++ program desai-third-agent9.cpp: choose sorted entries recursively with lower bound equal to the preceding entry, leaving enough mass for all remaining entries, and assign the final entry exactly. The program evaluates E with T,U,W and M=(T-N)/2, H=(W+4U-19T+14N)/12. These divisions are exact by the binomial identities, and signed 64-bit arithmetic is more than sufficient for N<=299 and s<=4. Actual execution (g++ -O3 -std=c++17) enumerated:

    s=2: 19 tuples, 3 zeros
    s=3: 2121 tuples, 1 zero
    s=4: 14922918 tuples, 0 zeros.

The program prints every zero, exactly the four in the table. The analytical cutoff makes this a complete all-order result, not a bounded experimental claim.

## 4. Exact uniform construction criterion for all original parts <=5

The following is a short lattice classification of all s,N for which such a bounded-part solution exists. It requires only a scan of scalar M, with one residue-class interval test per M, rather than a partition enumeration. In particular it provides constructive sufficiency.

For any integers s>=2,N>=4 with N<=4s, choose M in the interval

    s binom(q,2)+rq <= M <= 6 floor(N/4)+binom(N mod 4,2),
    q=floor(N/s), r=N mod s.

The ends follow from smoothing/anti-smoothing the bounded excesses. Compute

    H = [45(s-1)(N)_4 -60(s+1)(2s+3)(N-2)(N-3)M
         +20 L M(M-1)]/(24 L).

Require H a nonnegative integer. Define the integer endpoints

    lo = max(0, ceil((3H-5M)/36), ceil((H-5(s-N+M))/7))
    hi = min(floor(H/22), floor((5N-10M+3H)/26)).

Then there is a bounded-part cancellation if and only if at least one such M has an integer v in [lo,hi] satisfying v=3H mod 5. This includes, without further tests, all M with hi-lo>=4.

Proof: let c_i count excess i, 0<=i<=4. Set v=c_4 and u=c_3. The four additive moments force

    u=(H-22v)/5
    c_2=M-3u-6v
    c_1=N-2M+3u+8v
    c_0=s-N+M-u-3v.

The divisibility condition is exactly v=3H mod 5. Nonnegativity of these five counts is exactly the two endpoints above. Conversely any such v constructs all five counts and the required moments; E=0 by the chosen H. For instance (s,N,M,H)=(6,9,5,5) has v=0, u=1, counts (1,2,2,1,0).

The M scan can first use a necessary linear congruence. Put d=2s+3, ell=(s+3)(2s+5), Y=(N-2)(N-3), A=60(s+1)Y and K=45(s-1)N(N-1)Y. Require d|K, then A M=K/d mod ell. Solve this linear congruence before evaluating the exact H formula. Thus the residual unrestricted issue is the realization of the fourth moment for larger caps, not a third power sum.

## Reproduction and scope

The proof of the source coefficient and the infinite family is exact; finite verification in Section 3 is exhaustive after the analytical cutoffs. The attached Lean 4.36.0-rc2 file was run successfully and prints only standard axioms (propext, Classical.choice, Quot.sound) or none for its declarations. It does not formalize the source coefficient extraction or the constrained optimization lemma. The direct original arXiv PDF/HTML could not be retrieved in this invocation; source transcription is inherited from the earlier checked source-scope-director.md and A39/A44/A31 manuscripts, independently rederived above. No definitive external novelty assessment for the new structural results is asserted. The complete effective original was already internally verified; this new work advances the stronger structural companion.
