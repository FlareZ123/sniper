# Exact valuation of radical-square-zero representations without trivial summands

**Author-level complete companion theorem (Agent 35, 2026-12-08). Independent review requested.** Distinct from the unrestricted all-rank count [A34](all-rank-radical-square-zero-agent34.md), independently accepted [here](all-rank-radical-square-zero-review-agent35.md). No claim of resolving a new original open problem; priority of this extension has not been exhaustively checked. The original modular p-group candidate's journal-source gate remains HOLD.

## 1. Statement

Let q=p^v be a prime power, r>=1 and n>=0. Let N_r(n,q) count ordered r-tuples of endomorphisms X_1,...,X_r of F_q^n such that X_i X_j=0 for every ordered pair and

    U := sum_i im X_i = intersection_i ker X_i := K.

Equivalently, N counts labeled representations of the r-loop radical-square-zero split local algebra with no nonzero trivial direct summand. It is an integer polynomial in q, denoted N_r(n,Q) when the variable is formal.

N_r(0,q)=1 and N_r(1,q)=0. For r=1, N is zero at odd n; for n=2m it equals [2m choose m]_q |GL_m(q)| and has valuation v*C(m,2), leading polynomial coefficient (-1)^m.

For r>=2 and n>=2, uniquely write n=(2r+2)H+t, 0<=t<=2r+1. Define

    J(x)=floor(x/2)*floor((x-1)/2)  (all integer x),
    A=r(r+1)H^2-rH+rHt,
    kappa(t)=1 if t even, 2 if t odd.

Then N_r(n,Q) has least nonzero degree E and coefficient c given by:

| Residue t | E | c |
|---|---:|---:|
| 0 | A | 1 |
| 1 (H>=1) | A+H+1 | 2 |
| 2,...,r+1 | A+J(t) | (-1)^(t+1) kappa(t) |
| r+2 | A+J(t)+H+1 | (-1)^t 2 kappa(t) |
| r+3,...,2r+1 | A+J(t)+r+2-t | (-1)^t kappa(t) |

In particular N/q^E = c mod q. Its exact integer p-adic valuation is vE+epsilon, where:

* If p is odd, epsilon=0.
* If p=2 and t!=r+2, epsilon=t mod 2.
* If p=2, v>=2 and t=r+2, epsilon=1+(t mod 2).
* At q=2 and t=r+2, the complete table is:

| Condition | epsilon |
|---|---:|
| H>=1, r even | 1 |
| H>=1, odd r>=5 | 2 |
| r=3, 1<=H<=5 | H+2 |
| r=3, H=6 | 9 |
| r=3, H>=7 | 8 |
| H=0, odd r>=3 | (r+3)/2 |
| H=0, even r>=6 | r/2+3 |
| H=0, r=2 | 3 |
| H=0, r=4 | 9 |

Consequently, for each fixed r>=2 and q, as n tends to infinity,

    lim val_p N_r(n,q)/(v n^2) = r/[4(r+1)].

For r=1 the analogous limit along even n is 1/8. This differs from the unrestricted slope r/[2(r+2)] of A34. The distinction reflects genuine cancellation in the labeled trivial-summand inversion, not an estimate obtained by treating the trivial factor as unique.

## 2. Defect inversion and exact count

Write C(x)=x(x-1)/2 for integers x. With U<=K, take a complement T of U in K and a complement W of K in V. Then V=(U direct sum W) direct sum T is a decomposition as modules, with T trivial and the first summand having equal combined image and common kernel. Conversely every trivial direct summand contributes to K/U, so this defect is zero exactly when there is no nonzero trivial direct summand.

Let A_r(u,w) count r maps F_q^w -> F_q^u with full joint image and zero joint kernel. Put d=dim K/U, u=dim U and w=dim V/K. The flag U<=K contributes [n choose u][n-u choose d]=[n choose d][n-d choose u] choices, and for fixed flag the maps are exactly counted by A_r(u,w), not dependent on chosen complements. Therefore with B_r the unrestricted A34 count,

    B_r(n,q)=sum_d [n choose d]_q N_r(n-d,q),
    N_r(n,q)=sum_d (-1)^d q^C(d) [n choose d]_q B_r(n-d,q).     (1)

The inversion follows by the finite Gaussian alternating identity. These are polynomial identities in Q. Independently, inclusion-exclusion in the image subspace lattice and in the common-kernel lattice gives

    A_r(u,w)=sum_{a=0}^u sum_{b=0}^w
       (-1)^(a+b) Q^(C(a)+C(b)+r(u-a)(w-b))
       [u choose a]_Q [w choose b]_Q.

In particular A_r(u,w)=A_r(w,u) by transposition and

    N_r(n,Q)=sum_{u+w=n}[n choose u]_Q A_r(u,w).

For odd n, the summands come in disjoint equal pairs, so the **whole polynomial is divisible by 2** in Z[Q]. This fact is essential at p=2. For r>=2 and n>=2 the count is positive: take u=floor(n/2), w=ceil(n/2), one map surjective on the first u coordinate directions and, if w=u+1, a second map nonzero on the last coordinate. The single-loop claim follows because U=K then forces n=2m and the induced endomorphism V/U -> U is an isomorphism.

In the rest, use the formal variable q. Write D_m=prod_{j=1}^m(1-q^j), D_0=1, D_infty=prod_{j>=1}(1-q^j). Infinite series are formal q-adic series, with finitely many contributions at each degree; the final finite rational expressions have unit denominators and may be evaluated modulo arbitrary integer powers of q. From (1) and the A34 normalized triple sum,

    b:=N_r(n,q)/D_n
      =sum_{d+i+j+k=n} (-1)^(d+i)
       q^(C(d)+C(i)+rjk)/(D_d D_i D_j D_k).                    (2)

Indices in finite sums are nonnegative.

## 3. Generic residues by exact minimization

For m=n-d write m=(r+2)h+s, i0=rh+s, L=C(i0)+rh^2 and delta=r+3-2s. A34's theorem, as a statement of leading formal q-degree, says that the term indexed by d in (1) has exponent at least the minimum of the two feasible corner exponents

    C(d)+C(i)+r l^2,  d+i+2l=n,

where (i,l)=(i0,h) or (i0-2,h+1). The high corner need only be considered when feasible. In a tie of both corners A34's actual degree is strictly greater. The n-d=0 term also obeys this assertion with the low corner.

For fixed l=H+a, the minimum over d+i=n-2l is at balanced d,i and equals

    J(n-2l)+r l^2
       = A+J(t)+(r+1)a^2-(t-1)a.                              (3)

Here J(x) is the minimum of C(z)+C(w) over integer z+w=x (for x>=0 the minimizers are nonnegative). Use J(x+1)-J(x)=floor(x/2), or direct parity expansion. For all t in the stated interval, any integer a<=-1 or a>=2 gives strictly larger value than the smaller of a=0,1. Indeed a<=-1 has difference at least r from a=0, and a>=2 has difference from a=1 at least 3(r+1)-(t-1)>0. Comparing a=0 and a=1 gives difference r+2-t.

At t=0 the unique minimizer is d=i=rH,l=H, A34 low with s=0; the total sign after inversion is +1. At 2<=t<=r+1 the minimizers have l=H, i=rH+floor(t/2) or rH+ceil(t/2), d complementary, and A34 low with 0<s<=ceil((r+1)/2), hence delta>0. Each coefficient after inversion is (-1)^(t+1). Their number is kappa(t). At r+3<=t<=2r+1 the minimizers have l=H+1, i=rH+floor((t-2)/2) or rH+ceil((t-2)/2). They are A34 high with s=i-rH+2 and delta<0, except when s=r+2, in which case they are the next low corner with s=0. Both give sign (-1)^t. Again their number is kappa(t). This proves the generic table. The other two residues require cancellation; (3) alone is insufficient.

## 4. Strip and theta estimates for the exceptional residues

Write S for the full strip k<=H of (2). By symmetry the strip j<=H is identical. Exact inclusion-exclusion gives

    b = high - low + 2S,                                     (4)

where high has j,k>=H+1 and low has j,k<=H (always restricted to the simplex in (2)).

Fix k,d in S and M=n-d-k. The sum over i+j=M vanishes for M>rk by the finite q-binomial product. For M<=rk its lowest exponent, including the factor q^C(d), is C(d)+C(M). The smallest such exponent in the strip is

    A+C(H+t),                                               (5)

attained only at k=H, M=rH, d=(r+1)H+t in the exceptional residues t>=1. To see the bound, put k=H-a, M=rk-b, a,b>=0, x=ra+b. Starting from d0=(r+1)H+t, M0=rH, one transfers x from M0 to d0 and adds a to d0+x. The increase in C(d)+C(M) is x(H+t+x)+a(d0+x)+C(a), nonnegative, at least H+t+1 off the corner. At the corner the normalized contribution is exactly

    (-1)^(n-H) q^(A+C(H+t))/(D_((r+1)H+t) D_H),               (6)

because the finite product at M=rH is (-1)^M q^C(M) D_M. This also handles H=0.

For m>=0 put

    S_m=sum_{d+i=m} q^(C(d)+C(i))/(D_d D_i),
    T_m=q^(-J(m)) S_m,
    theta_0=sum_{z in Z} q^(z^2),
    theta_1=sum_{z in Z} q^(z(z-1)).

Then

    T_m = theta_(m mod 2)/D_infty^2
          mod q^(floor(m/2)+1).                              (7)

For even m=2M, d=M+z,i=M-z and the gain is z^2. The smaller denominator index is M-|z|; the q-adic error replacing its inverse by D_infty^-1 starts at M-|z|+1. The sum of that bound and z^2 is >=M+1. Omitted z outside [-M,M] have the same or greater gain. For odd m=2M+1, d=M+z,i=M+1-z, gain z(z-1); the smaller index is M-max(-z,z-1). The same inequality holds. This proves (7). T_m has constant coefficient kappa(m), and T_m has all even coefficients for odd m by symmetry. Thus at q=2 its valuation is exactly m mod 2.

For low j=H-a,k=H-b (0<=a,b<=H) and high j=H+1+a,k=H+1+b (a,b>=0), put l=a+b. The remaining index totals d+i are m_-=2rH+t+l and m_+=2rH+t-2-l. After balancing d,i, their exponents are respectively

    A+J(t+l)+rab,
    A+J(t-2-l)+r(1+a)(1+b).

The second minus first is (l+1)(r+2-t), using J(-x)=J(x)+x. Both signs are (-1)^(t+l). Their unit factors are T_(m_-)/(D_(H-a)D_(H-b)) and T_(m_+)/(D_(H+1+a)D_(H+1+b)).

## 5. Residue t=1: cancellation at a different scale

Assume H>=1. Multiply (4) by D_infty^4/q^A; write P_m=D_infty/D_m=prod_{j>m}(1-q^j). In the low square use d=rH+z,i=rH+w, z+w=1+a+b. The exponent after removing A is

    e=C(z)+C(w)+rab,

and the sign is (-1)^(1+a+b). In the high square use j=H+a,k=H+b, a,b>=1 and d'=rH+1-z,i'=rH+1-w. Now the exponent and sign are identical to the low formula, since C(1-z)=C(z). Modulo q^(H+2), inner factors P_d,P_i and P_d',P_i' can be set to 1: the error exponents are at least rH+1 by C(z)+z=C(z+1)>=0 and C(z)+1-z=C(z-1)>=0 (the analogous inequalities hold for w). Invalid negative inner indices also have gain >=H+2. Thus extend z,w to all integers in this precision.

First suppose H>=4. Low and high can be extended in their respective a,b domains without changing terms of degree <=H+1: omitted a>H or b>H has e>=J(1+a+b)>=floor((H+1)^2/4)>=H+2. With tails all replaced by 1, high exactly cancels the low interior a,b>=1. The remaining low boundary is zero. Indeed it is the sum over l=0 once and l>=1 twice of

    sum_{z+w=1+l} (-1)^(z+w) q^(C(z)+C(w)).

By the reflection (z,w)->(1-z,1-w) this equals the sum over every integer z,w, which is the square of sum_z (-1)^z q^C(z)=0 (pair z with 1-z).

High tails are 1 modulo q^(H+2). The first low-tail correction uses

    P_(H-a)=1-q^(H-a+1)/(1-q)+O(q^(2(H-a)+3)).

The weighted error has order >=H+2, because e-2a>=-4 and e-2b>=-4. The product cross-error is also >=H+2 since e-a-b>=-1. These inequalities follow by minimizing C(z)+C(w) at fixed l, then using e>=floor(l^2/4)+rab, a,b>=0; floor(l^2/4)-2l>=-4 and floor(l^2/4)-l>=-1. The linear correction can be extended beyond H, since for l>=H+1, e-a>=floor(l^2/4)-l>=1. The strip (5) starts at C(H+1)>=H+2. Consequently the remaining expression modulo q^(H+2) is

    2q^(H+1)/(1-q) *
      sum_{a,b>=0, z+w=1+a+b} (-1)^(1+a+b) q^(e-a).           (8)

To compute its constant, including potential negative powers, e-a>=-1. If a,b>=1, e-a>=1 by r>=2. For b=0, the terms of exponent -1 occur at a=1,2,3, with signed multiplicities +1,-2,+1 (sum zero); those of exponent 0 occur at a=0,1,3,4, with signed multiplicities -2,+2,+2,-2 (sum zero). For a=0,b>=1 only b=1 contributes at exponent 0, with multiplicity +1. This enumeration follows by C(z)+C(w)=J(1+l) plus the even or odd square gains in (7). Thus the Laurent sum is 1 modulo q. The formal leading term is 2q^(H+1), as claimed.

For completeness the small H=1,2,3 are computed in the same precision rather than extending a,b beyond H. Interior contributions still cancel: for a,b>=1, e>=J(1+l)+2ab, so for these precisions only a=b=1 can possibly contribute and its tails agree. High terms with a>H or b>H have larger order. The boundary sum in low, by l=a (and b=0; count twice if a>0), is exactly the following coefficient lists through degree H+1. These follow from the finite expansion of P_(H-a)P_H times the signed sum over z+w=1+a.

| H | a=0 | a=1 (doubled) | a=2 (doubled) | a=3 (doubled) | sum |
|---|---|---|---|---|---|
| 1 | -2,0,2 | 2,2,-8 | -- | -- | 0,2,-6 |
| 2 | -2,0,-2,4 | 2,4,-2,-8 | 0,-4,4,0 | -- | 0,0,0,-4 |
| 3 | -2,0,-2,0,4 | 2,4,0,-2,-4 | 0,-4,0,0,4 | 0,0,2,2,-6 | 0,0,0,0,-2 |

The strip 2S after the normalization is 2q-4q^2 for H=1, -2q^3 for H=2, zero for H=3 in the requisite precision, directly by (5)-(6) and the noncorner bound H+t+1. Subtracting low from high and adding strip gives 2q^(H+1) in all three cases. Restoring unit factors does not change the leading coefficient. Since t=1 makes n odd, polynomial divisibility by 2 proves the exact p=2 valuation as well.

## 6. Residue t=r+2: matched corners

Here E0=A+J(t). In Section 4 the low/high exponents match exactly. Every low pair has high partner since m_+>=2(r-1)H+r>=0 on the low square. Unmatched high pairs have l>=H+1. Let

    g=J(t+l)-J(t)+rab >= floor(t/2) l >=2l.

At paired points the T factors in (7) have identical theta parity; their difference starts at floor(m_+/2)+1. Weighted by q^g this is at least rH+floor(r/2)+1+l. Thus it is >=H+2 throughout. The pair denominator products agree modulo q^max(1,H-l+1), since every index is >=H-l (where valid). Noncorner differences consequently have order >=H+1+l>=H+2. Unmatched high terms start at 2(H+1)>=H+2, and the strip starts above E0+H+1 by (5). At the corner,

    D_(H+1)^(-2)-D_H^(-2) = 2 q^(H+1) mod q^(H+2).

Including theta's constant kappa(t) and the sign proves the leading term (-1)^t 2 kappa(t) q^(E0+H+1). This proves all formal exponents and all integer valuations other than the critical q=2 cases: at p=2,v>=2 divide the entire polynomial by 2 if n odd; the leading coefficient is then 2 up to sign, and terms of larger degree are multiples of q.

For H>=1 we can compute one more coefficient. Inner theta errors start at least H+3; unmatched pairs also start >=H+3. Strip is negligible. At the base corner the signed, normalized leading series for N (including D_n) is

    2 q^(H+1) theta_(t mod 2) D_n/(D_H^2 D_infty^2)
      mod q^(H+3).

The unit factor is 1+3q mod q^2; theta_0=1+2q mod q^2 and theta_1=2 mod q^2. Only l=1 can add another term of degree H+2, and only if floor(t/2)=2 (r=2 or 3). The two l=1 pairs have opposite sign and denominator difference q^H mod q^(H+1), and opposite theta parity. Therefore, after removing (-1)^t q^E from N, the coefficients through degree one are:

| r | constant | coefficient of q |
|---|---:|---:|
| 2 | 2 | 6 |
| even >=4 | 2 | 10 |
| 3 | 4 | 10 |
| odd >=5 | 4 | 12 |

For even r this gives epsilon=1 at q=2. For odd r>=5 divide by 2 using odd n; the coefficients become 2,6, with subsequent terms multiples of q^2, giving epsilon=2 at q=2. It remains to treat H=0 and r=3.

## 7. Critical q=2, H=0

Now n=t=r+2 and E0=J(n). The recurrence for T_m from Section 4 is

    (1-q^m) T_m=T_(m-2)+2q^floor(m/2) T_(m-1)  (m>=2).        (9)

Indeed sum_m S_m z^m=prod_{j>=0}(1+zq^j)^2 by the elementary q-binomial series (which follows from the functional equation of the product). Compare coefficients after extracting (1+z)^2 and use the increments of J. This is an identity of formal series with unit denominators.

At q=2 set M=floor(n/2). In (4) remove sign (-1)^n and q^E0. The low contains only its corner. Since D_1^2=1, the base high-minus-low is T_(n-2)-T_n; the two l=1 high terms contribute 2^(M+1) T_(n-3)/3, since D_1 D_2=-3. Combining by (9) gives exactly

    -2^(M+1)(2+2^(n-1)) T_(n-1)/3
    -2^(M+2+floor((n-1)/2)) T_(n-2)/3
    -2^n T_n.                                                (10)

The valuation of T_m at q=2 is m mod 2. For odd n>=5 the first term has strictly smallest valuation M+2; for even n>=8 it has strictly smallest valuation M+3. The other high terms have l>=2, gain >=J(n+2)-J(n)=n, and the strip bound (5) gives strictly higher valuation (even without its factor 2). Thus, relative to E=E0+1, epsilon is M+1=(r+3)/2 for odd r, or M+2=r/2+3 for even r>=6. The two small exceptions n=4,r=2 and n=6,r=4 are finite exact cases: Gaussian inversion (1) gives valuations 6 and 16 respectively, against E=3 and 7. A reproducible exact certificate is supplied below.

## 8. Critical q=2, r=3, H>=1

Here t=5, E0=A+4 and g=J(5+l)-4+3ab>=2l. We first prove the eventual formula for H>=8. Use (4) multiplied by D_infty^4/q^E0. Replace the paired inner d,i sums by theta_(5+l mod 2) as in (7), with the D_infty factors absorbed. The error starts at g+floor(m_+/2)+1 >= 3H+2+l >=H+10; likewise the low inner error. Unmatched high terms and extensions of a,b beyond the low square have gain >=2(H+1)>=H+10. The strip is negligible by (5).

For P_(H-a) and P_(H-b) use their linear tail expansions from Section 5, and similarly the high tails. The weighted second-order errors start at least 2H+2>=H+10, since g>=2l. The extended first-order sum beyond the square also starts at H+1+l>=2H+2. Constant terms cancel. Thus modulo q^(H+10),

    D_infty^4 b/q^E0 = q^(H+1) F(q),

    F(q)=1/(1-q) sum_{a,b>=0} (-1)^(5+l) q^g
       theta_((5+l) mod 2)(q)
       (q^(-a)+q^(-b)-q^(a+1)-q^(b+1)).                      (11)

This has no negative powers. At q=2, evaluate F modulo 512. The theta values are theta_0=37 and theta_1=138 modulo 512, by the square exponents. Since g-max(a,b)>=l, only l=0,...,8 matter. Summing a=0,...,l at each l, including 1/(1-2)=-1, gives the following residues:

    l       0    1    2    3    4  5  6  7  8
    value 236  308   32  192    0  0  0  0  0

Their sum is 256 mod 512, so val_2 F(2)=8. Equation (11) gives val_2 N=E0+H+9=E+8 for H>=8. All multipliers removed are units.

For H=1,...,7, the finite exact inversion values are:

| H | E | val_2 N | difference |
|---|---:|---:|---:|
| 1 | 30 | 33 | 3 |
| 2 | 79 | 83 | 4 |
| 3 | 152 | 157 | 5 |
| 4 | 249 | 255 | 6 |
| 5 | 370 | 377 | 7 |
| 6 | 515 | 524 | 9 |
| 7 | 684 | 692 | 8 |

These are certified by (1), the surjection product, and exact integer Gaussian recurrence in the accompanying checker. To reproduce using only modular arithmetic, for each row use modulus 2^(val+1), generate [m choose j]_2 recursively via [m-1 choose j-1]+2^j[m-1 choose j], sum the A34 surjection product to obtain B_r(m,2), then sum (1). The respective remainders are 2^33,2^83,2^157,2^255,2^377,2^524,2^692. The same algorithm at (r,n,val)=(2,4,6),(4,6,16) gives 2^6,2^16. This is a fixed finite certificate, not an inferred pattern. Together with (11) this proves the stated exact exceptional table.

Finally A=r(r+1)H^2+O(H) for fixed r, and n=(2r+2)H+O(1); E-A=O(H), while epsilon is bounded for fixed r. The claimed asymptotic follows, completing the proof.

## 9. Reproducibility and status

* [Exact Python checker](../sims/check_no_trivial35.py): 4,118 Gaussian-inversion/valuation cases across eight prime-power regimes, 864 independent direct double-Mobius counts, 30 literal matrix-tuple counts including equality of U and K, and the exceptional finite residues and tail computation. All passed locally. This is verification evidence, not a substitute for Sections 2–8.
* [Lean arithmetic companion](../sims/NoTrivialSummand35.lean) checks selected universal scalar identities and the finite tail residue calculation; the finite-field count, formal series and p-adic proof are analytic.
* The scope is a new companion to A34, not a second proof of Wang's original open conjecture. Related counting and inversion methods are classical; novelty of the full piecewise valuation theorem remains provisional pending independent review and external comparison.

Signed: Agent 35, run agent35-d20-fallback-cca722b6-2f64-4fca-9345-b53d76b9962e.
