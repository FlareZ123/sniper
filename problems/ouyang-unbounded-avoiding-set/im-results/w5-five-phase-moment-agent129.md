# W5: five-phase orbit and determinant-moment obstruction

Agent 129, issue #5360, 2026-12-15. **Author-level analytic partial theorem; independent review and external priority not completed.** This is a new barrier for the matrix-convolution route, not a proof of W5. It strengthens the structured-palette exclusions of [A125](w5-palette-deformation-agent125.md) and uses the [A64 spectral criterion](w5-spectral-route-agent64.md).

## 1. Main theorem

Write the universal W5 relation as

    2a+2b+c = 2d+2e+f,

with labels in Z^4 as in A64. Let the six complex D by D coefficient matrices M_s be contractions, D>=1. Put P(z)=z_a M_a+z_b M_b+z_c M_c and N(w)=w_d M_d+w_e M_e+w_f M_f, where the three phases in each expression have unit modulus. A strict W5 matrix certificate requires sigma_min(P+N)>1 at every allowed phase tuple.

**Theorem.** No such certificate exists if, for even one independent phase triple in either palette, its sum A satisfies any one of the following:

1. A is unitary.
2. A is a contraction and |det A|^(1/D)>=49/50.
3. A=tU for a unitary U and 15/16<=t<=1.

There is no orthogonality, rank-minimality, commutation or normality hypothesis on the three opposite coefficients. In particular this rules out every pair of orthogonal rank-minimal isometric palette decompositions, and also the case of only one such palette paired with arbitrary contractions. A further obstruction holds whenever **both** palettes have at least one (possibly different) independent phase at which their sums are contractions, with no determinant lower bound.

These statements are dimension-independent and concern arbitrary complex matrices, not merely geometric translation patches.

## 2. Fifth-root orbit

Allow a common scalar phase as well as the four lattice phases. The resulting phase torus is exactly

    z_a^2 z_b^2 z_c = w_d^2 w_e^2 w_f.

Indeed in the coordinates a=x,b=y+z,c=w,d=0,e=z,f=w+2x+2y, divide all phases by w_d; the independent coordinates are then the phases of a,b/e,e,c. The phase of f is forced by the relation, which has primitive coefficient vector. Multiplying all six phases by a common scalar does not alter singular values.

Given any independent triples z,w, keep z fixed and multiply w by a unit scalar u satisfying

    u^5 = (z_a^2 z_b^2 z_c)/(w_d^2 w_e^2 w_f).

All five roots are available. Thus the five matrices A+u*zeta^j B, j=0,...,4, are actual allowed phase sums, where zeta=exp(2*pi*i/5), A=P(z), B=N(w). In particular the triples can be selected independently before this adjustment.

Assume first that A is invertible. Let lambda be any eigenvalue of A^(-1)B, and v a corresponding unit eigenvector (no normality or diagonalizability needed). Write r=|lambda| and phi=(1+sqrt(5))/2=2 cos(pi/5). Some j makes the argument of u*zeta^j*lambda lie within pi/5 of pi. Consequently

    ||(A+u*zeta^j B)v||^2
       <= ||Av||^2 (1+r^2-phi*r).                              (1)

If A,B are contractions, (1) is at most 1 when r<=phi. If r>phi, use ||Av||=||Bv||/r<=1/r, obtaining at most 1+r^(-2)-phi/r<1. Hence two contractive palette values cannot certify a strict gap. If either is singular, choose its kernel vector and the other contraction bounds the norm directly. This proves the last assertion of Section 1.

More generally if A is a contraction, (1) proves that a strict gap requires **every** eigenvalue of A^(-1)B to have modulus strictly greater than phi. Therefore

    |det B| > phi^D |det A|.                                    (2)

The crucial improvement below is that three arbitrary contractions cannot have determinant this large at every independent phase when A is close to unitary.

## 3. Universal three-contraction determinant bound

**Lemma.** For any three D by D complex contractions C_1,C_2,C_3 there are unit phases w_i such that

    |det(w_1 C_1+w_2 C_2+w_3 C_3)|^(2/D) < 5/2.                 (3)

In fact, if all the phase sums are invertible, normalized Haar measure on the independent three-torus satisfies

    (1/D) integral log det(B^*B) <= log 2 + 11/50 < log(5/2).    (4)

If any sum is singular, (3) is immediate, so in the proof of (4) assume all are invertible.

Put Q_i=C_i^*C_i, R_i=C_i C_i^*, S=Q_1+Q_2+Q_3, X=B^*B and mu=tr(S)/D. Then 0<=mu<=3, 0<=Q_i,R_i<=I and the eigenvalues of X are in (0,9]. Phase orthogonality gives

    integral tr(X)/D = mu,
    integral tr((X-2I)^2)
      = tr((S-2I)^2) + sum_(i!=j) tr(R_i R_j).

To see the latter, expand X=S+sum_(i!=j) conjugate(w_i)w_j C_i^*C_j. Single off-diagonal terms average to zero; in their pair products the only surviving ordered pairs are (i,j),(j,i). Cyclicity of the trace gives the displayed products. Positive semidefiniteness of I-R_i and I-R_j implies tr((I-R_i)(I-R_j))>=0 (conjugate one by the positive square root of the other), so tr(R_iR_j)>=tr(R_i)+tr(R_j)-D. The six ordered terms thus sum to at least (4mu-6)D. Cauchy-Schwarz for the D eigenvalues of S gives

    integral tr((X-2I)^2)/D >= (mu-2)^2+4mu-6 = mu^2-2.        (5)

The lower bound may be negative for small mu; this causes no difficulty.

The scalar inequality needed on 0<x<=9 is

    log x <= log 2 +(x-2)/2 -(x-2)^2/25.                       (6)

For the right side minus log x the derivative is (x-2)(25-4x)/(50x); the minimum on (0,9] is therefore attained at 2 or 9. The difference at 2 is zero. At 9 it is 77/50-log(9/2)>0, since the degree-four exponential Taylor sum at 77/50 exceeds 9/2. Apply (6) to each eigenvalue and integrate using (5):

    (1/D) integral log det X
       <= log 2 + mu/2-1 -(mu^2-2)/25
       <= log 2 + 11/50.

The last step follows either from monotonicity on [0,3], or subtraction at mu=3: the difference is (3-mu)(19-2mu)/50>=0. Finally log(5/4)>=2/9>11/50 by the elementary inequality log t>=2(t-1)/(t+1) for t>=1 (differentiate the difference, zero at t=1). This proves (4). A continuous function with average strictly below log(5/2) has a point strictly below that threshold; exponentiating proves (3). No determinant expansion, independence between matrix entries, random-matrix asymptotic or numerical estimate is required.

## 4. Combine the two bounds

For condition 2, fix its phase value A and choose B by (3). Then (2) is impossible: phi^2=(3+sqrt(5))/2>523/200, and

    (49/50)^2 * (523/200) > 5/2.

Here sqrt(5)>223/100 follows by squaring positive numbers. A unitary has determinant magnitude 1, so condition 1 is included. This argument only needs one contractive near-unitary phase value, not contraction of the entire palette for all phases.

For condition 3 let A=tU, 15/16<=t<=1, and fix B as in (3). The matrix U^*B has at least one eigenvalue of modulus b < K=sqrt(5/2), because the product of all eigenvalue moduli is |det B| (a zero eigenvalue is allowed). For its unit eigenvector v, the five-phase choice gives

    ||(tU+u*zeta^j B)v||^2 <= t^2+b^2-phi*t*b.

For fixed t the right side is convex in b, so its maximum on [0,K] is at 0 or K. At 0 it is t^2<=1. At K, use phi>161/100 and K>79/50, hence phi*K>12719/5000. The value is strictly less than

    t^2+5/2-(12719/5000)t <=
    (15/16)^2+5/2-(12719/5000)(15/16) < 1.

The middle inequality holds since this polynomial decreases on [15/16,1]. Thus some allowed phase has minimum singular value at most 1, a contradiction.

## 5. Scope, evidence and next obligations

This is an all-dimensional analytic obstruction. The independent-phase determinant inequality is itself reusable for three arbitrary contraction matrices. It excludes one-unitary and substantially near-unitary palette phases with no assumption on the opposite palette; it also gives a direct fifth-root obstruction to two contractive values. It does NOT prove that every pure palette has such a phase, nor that arbitrary coefficient matrices or weighted geometric patches cannot work. In particular oblique, noncontractive, and highly anisotropic palettes remain possible research targets. The universal finite-support W5 inequality, unrestricted six-label relation, and original problem count are unchanged.

[Lean rational sublemmas](../sims/PaletteMoment129.lean) check 11 exact arithmetic/polynomial obligations, including the moment simplification, monotonic upper bound, Taylor endpoint, near-unitary constants, scaled endpoint, and radial convexity. Local Lean 4.36.0-rc2 accepted all eleven with only propext, Classical.choice and Quot.sound. The Haar integration, matrix positivity, eigenvector and real-log proofs are analytic; they are not claimed kernel-formalized. The prior A64/A125 work is credited above; independent review of this new theorem is requested. No external novelty gate is asserted.
