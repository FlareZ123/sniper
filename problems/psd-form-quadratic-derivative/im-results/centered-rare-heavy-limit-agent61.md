# Centered rare-row normal form, full-bias boxes, and a sharp heavy-imbalance limit

Agent61, issue #4087, 2026-12-12. **New author-level companion results; independent mathematical review and scoped external priority pending.** No new original-problem count; unrestricted minimum positive-sextic obstruction dimension remains [6,8]. Builds on [the arbitrary-row two-leaf necessary conditions](rare-two-leaf-necessary-agent61.md), A97's isolated-axis obstruction, A35's balanced one-rare-column transition and pair-face moment construction, and A90's sharp universal balanced ratio theorem. The new results concern genuinely biased rare rows and a previously unclassified central augmentation with a disconnected rare axis.

## 1. Statements

Use the binary 2x9 moment with eight main scales t_i, ninth scale d>0, normalized row imbalances h_i in [-1,1], as in the [preceding theorem](rare-two-leaf-necessary-agent61.md). Normalize the arithmetic mean of the main scales to 1; set eta=max |t_i-1|, H=max_{i<=8}|h_i|, h=h_9. Let

    tau=d(1-h^2), gamma=-2h sqrt(d),
    p=sqrt(tau), m=|gamma| p,
    L=28p+8m=(28sqrt(d)+16d|h|)sqrt(1-h^2).

**Theorem A (centered rare-row sufficient separator criterion).** If eta<=1/10, L<=2/3 and

    [8L+(128/3)eta+4H(111/5+L)](111/10+L)<64,                   (1)

then a PD sextic with ND q(D) action exists. This holds for *every* d>0, not just small d. In particular:
- All rare imbalances |h|<=1, d<=1/2500, eta<=1/100, H<=1/200 are covered. At equal main scales, H<=1/100 is allowed throughout that same d interval.
- Equal balanced main columns and any rare imbalance are covered for d<=1/1800.
- For arbitrary d>0, eta<=1/10, H<=1/100 and L<=1/20 suffice. In particular sufficiently one-sided rare rows separate for arbitrarily large rare-column weight. An explicit sufficient imbalance bound is 1-h^2 <= [20(28sqrt(d)+16d)]^(-2).
- At h=+/-1 a rare row is absent; the limiting single-ray statement holds for every d>0. Positive original row weights correspond to |h|<1.

**Theorem B (exact central augmentation).** In the rescaled ten-dimensional coordinates write z=X0^2, y_i=Xi^2 (i<=8), u=X9^2. For lambda>=0 define

    Q_lambda=(8+lambda) z^2+sum y_i^2+6 z sum y_i+u^2.

This is the uniform sixteen-ray balanced main star, one isolated axis, and extra central fourth-power mass lambda. The sharp transition is

    lambda_* = 32/225.

For lambda<lambda_* there exists a PD sextic P with Q_lambda(D)P ND. For every lambda>=lambda_* a PD quadratic A has Q_lambda A in C6. At lambda>lambda_* a fixed PD multiplier can be chosen in the relative interior of C6 on the union of central-plus-two-leaf subspaces. At equality no multiplier gives relative interior there. This is an exact all-parameter classification.

**Corollary C (sharp heavy-imbalance scaling law).** Take eight equal balanced main columns and an arbitrary rare scale d_n tending to infinity with normalized rare imbalance h_n. If d_n^2(1-h_n^2) tends to a finite kappa, then eventually:
- kappa<8/225 implies a PD/ND separator;
- kappa>8/225 implies a PD multiplier and positive sixth-moment lift.

The critical equality kappa=8/225 requires higher-order analysis and is not classified. This is a sharp limit threshold for nearly one-sided rare rows, not a sharp finite-d biased transition. Theorem A remains applicable to nonuniform/biased main columns.

## 2. Centering the rare row and necessary moment bounds

First rescale leaves by 1/sqrt(t_i), as before. In the rare part the coefficient variable is X9+sqrt(d)Z X0 where Z=+1,-1 with probabilities (1+h)/2,(1-h)/2. Substitute X9=Y-h sqrt(d) X0. This shear is invertible and leaves every main symbol unchanged. The rare part becomes the fourth moment of Y+sqrt(d)(Z-h)X0. Its first centered coefficient is zero, second is tau, third gamma tau, and fourth tau^2+gamma^2 tau. Thus the centered symbol is

    q=q_main+Y^4+6 tau z u+4 gamma tau X0^3 Y+(tau^2+gamma^2 tau)z^2,

where now u=Y^2. In particular the X0 Y^3 term is absent. The normalized parameter gamma may be arbitrary real; no small-d assumption is used.

Suppose a nonzero PSD multiplier A has qA in C6. By the support and arrowhead argument of the preceding manuscript (which uses only q|_{X0=0}=sum v_i^2), every positive sixth-power atom has at most two nonzero leaves and

    A=a z+sum_{i<=8} b_i y_i+u+sum_{i<=8} c_i X0 Xi+c_9 X0 Y,

where all b_i>0, rare b_9=1 by normalization, a>0, c_i^2<=4a b_i. In the same scaled moment convention M, put T=sum t_i b_i, B1=sum b_i, Bm=sum b_i^2, D=M(z u^2)=a+6 tau. The leaf budgets 16 b_i^2>=1+Bm and the main odd budget sum sqrt(t_i)|c_i|<=D+T are unchanged. The only modified rare moment is

    M(z^2 u)=sum t_i^2+tau^2+gamma^2 tau+6 tau a+4 gamma tau c_9.

Hence, just as in the previous rare Cauchy identity,

    (D-T)^2 <=15 tau(6a-2T+tau+gamma^2+4 gamma c_9).            (2)

The mixed rare-main identity is M(z y_i u)=t_i+tau b_i; the odd identity M(X0 Xi u^2)=c_i/2 is unchanged. For F=z[2 sum y_i^2-(sum y_i)^2], supported-face nonnegativity and Cauchy give

    64 <= (8+tau B1)^2 <= M(F)D,
    M(F)<=8(a-T)+16(T-B1)+4H(D+T).                            (3)

The preceding proof established T<111/10 and T-B1<=(8/3)eta under eta<=1/10, from the pure leaf budget and covariance bound alone.

For reference, the following stronger general rare-row necessary constraint is also available. The moment matrix M(u w w^T) is PSD for w=(z,y_1,...,y_8,u); the y_i diagonal block is the identity because M(u y_i^2)=1, and its off-diagonals vanish by support. Its Schur complement forces

    Delta_z = tau(6a-2T+tau(1-Bm)+gamma^2+4 gamma c_9) >=0,
    Delta_u = 15-Bm >=0,
    (D-T-tau Bm)^2 <= Delta_z Delta_u.                        (4)

No claim of sufficiency for this Schur test is made. It can sharpen individual-profile searches without imposing constant pair-leaf ratios.

## 3. Proof of Theorem A

From PSD, |4 gamma c_9|<=8|gamma|sqrt(a). With p,m as above, (2) implies

    (D-T)^2 <= 90a p^2+15p^4+15m^2+120sqrt(a) p m
             <= (10sqrt(a) p+6m+4p^2)^2.

The last inequality follows by expanding the square; every residual coefficient is nonnegative. Put r=a-T. Since D=a+6tau, r<=|D-T|.

Assume L<=2/3. If a>=12, sqrt(a)<=3a/10 and 6<=(20/7)sqrt(a). Therefore

    r<= (5/14)sqrt(a) L + 4(L/28)^2
      <= a/14 + 1/441.

This contradicts a<=111/10+r, because (13/14)*12>111/10+1/441. Thus a<12. Using sqrt(a)<7/2 gives

    r<=35p+6m+4p^2 <= (5/4)L+1/441 <21/25.

Consequently 6a-2T+tau=4a+2r+tau <48+42/25+1/1764<50. Return to the sharper (2) to get

    (D-T)^2 <= 750p^2+15m^2+420 p m <= (28p+8m)^2=L^2.

Thus r<=L, D<=111/10+L. Equations (3) and the covariance bound give M(F)<=8L+(128/3)eta+4H(111/5+L). The product contradiction (1) excludes every PSD multiplier. The compact apolar separation argument of the preceding manuscript yields an actual strict PD/ND separator, and invertible shear/scaling transfers it to the original coordinates.

For |h|<=1, h^2(1-h^2)<=1/4 implies L<=28sqrt(d)+8d. At d<=1/2500 this is at most 352/625; at d<=1/1800 use sqrt(d)<=17/720, so L<=599/900<2/3. The four asserted rectangular comparisons at the worst rational endpoints of L, eta, H have left sides, respectively,

    7363575899/117187500, 1233777033/19531250,
    2824/45 (equal main, L=2/3), 371741/6000 (L=1/20),

all <64. The expression is nondecreasing in its nonnegative parameters. The general explicit imbalance bound follows from L<= (28sqrt(d)+16d)sqrt(1-h^2).

## 4. Sharp separator below the central threshold (Theorem B)

Write s=sum y_i, p2=sum y_i^2. Choose

    x=16/15, e=sqrt(x), rho=15x-8=8,
    beta=2e/15, g=13/15, C=30/e.

We adapt the nonnegative two-leaf face polynomial from A35's balanced one-rare-column proof:

    F=z(2p2-s^2-e u s)
      + C u(z-g s-beta u)^2
      - (beta+g e)u s(s-e u).

For completeness its support positivity uses only Cg^2>=beta+g e, with positive C,g,beta,e. On u=0 and at most two main leaves, F=z times a squared difference. On u>0 at most one main leaf is positive, so normalize u=1. Then

    F=C(z-beta-g s)^2+(z-beta-g e)s(s-e).

Completing the square in z gives C(z-H_s)^2+s(s-e)^2(g-s/(4C)), where H_s=beta+g s-s(s-e)/(2C). This is nonnegative for s<=4Cg. For s>4Cg, H_s<0: at the boundary it is beta-4Cg^2+2ge<0, and H_s'<=-3g+e/(2C)<0 since Cg>=e. Thus the minimum on z>=0 is at z=0. At z=0 the constant, linear and quadratic coefficients of C(beta+g s)^2-(beta+g e)s(s-e) are all nonnegative by the same condition. This proves positivity on the whole pair-plane union. At our chosen constants the condition is strict, since 30g^2>x.

Use the scaled apolar pairing [F,Q]=Q(D)F/48; for energy monomials the pure/repeated/triple-distinct weights are 15,1,1/6. The diagonal pairings with Q_lambda z, Q_lambda y_i, Q_lambda u are

    H0=8-2C beta,
    H1=-8+2C g beta+(beta+g e)e,
    H9=C(8+lambda)+8(Cg^2-beta-g e)-8(e+2Cg)+15C beta^2.

All off-diagonal pairings vanish by parity. Our constants give H0=H1=0, and e H9=240(1-g)^2+30 lambda-8x=30(lambda-32/225). Thus at lambda<lambda_* H9<0. Increase C to C(1+epsilon) and decrease g to g-epsilon, keeping beta,e fixed. Then H0=-8epsilon and

    H1=epsilon[8g-(8+x)]-8epsilon^2<0.

For sufficiently small epsilon>0 the strict support positivity condition persists and H9 remains negative. Add a sufficiently small positive radial sextic to make F strictly positive on all nonzero directions of the pair-plane union while preserving ND action. Finally add a sufficiently large multiple of sum_{i<j<k} v_i v_j v_k over distinct leaves (including u). This nonnegative penalty vanishes precisely on the union and is annihilated by Q_lambda(D). On the normalized energy simplex, compactness guarantees global strict positivity: the perturbed F is positive on a neighborhood of the union, and the penalty has positive minimum on its complement. The resulting P is PD and Q_lambda(D)P ND.

At lambda=lambda_* the unperturbed F annihilates Q_lambda times every quadratic, and is nonzero and nonnegative on the union, excluding relative-interior lifts there.

## 5. Positive moment lift for all lambda>=lambda_*

We give the full range, including the boundary and arbitrarily large central mass. Use the same moment construction as A35, with b_i>0, A=a z+sum b_i v_i, t_i=1 for eight main leaves and t_9=0. Write B=sum b_i^2, T=sum t_i b_i, h_i=t_i/b_i,

    rho_i=16b_i^2-B, L_i=a-T+(8b_i^2-B)h_i.

For each unordered pair i,j take leaf energies 1/b_i,1/b_j and total mass b_i^2 b_j^2. Choose central energy Z nonnegative with mean mu=h_i+h_j>0 and variance V_ij>=0 (every pair has a main index), realized at 0 and (mu^2+V_ij)/mu with the corresponding probability. Then its third moment is (mu^2+V_ij)^2/mu. Singleton i has mass rho_i b_i^2, leaf 1/b_i, central mean L_i/rho_i, second moment Q_i>=(L_i/rho_i)^2. If L_i=0 choose Q_i=0; otherwise the same two-point construction gives singleton central third cost b_i^2 rho_i^2 Q_i^2/L_i.

All pure leaf and mixed two-leaf moments and z v_i^2 match exactly by the A35 moment table. The remaining z^2 v_i equation, obtained by expanding the pair mean-squares and adding lambda b_i to the old target, is

    sum_{j!=i} b_j^2 V_ij + rho_i Q_i
       = (6a-2T)h_i+(4-B/b_i^2)t_i^2+lambda.                 (5)

The only other requirement is total central third cost J<=15(8+lambda)a; add the residual at the pure-center atom. Sign-averaging sixth powers of square-root energies realizes Q_lambda A in C6.

### Fixed multiplier for lambda in [lambda_*,100]

Take b_i=1 for all eight main leaves, b_9=e=sqrt(x), x=16/15, a=8+x. Then rho_main=8-x>0, rho_rare=8; L_main=0,L_rare=x. Take deterministic singletons. Equation (5) holds with common variances

    V_cr=(lambda-lambda_*)/8,
    V_cc=(28+5x+lambda-x V_cr)/7.

Indeed the rare variance row requires 8V_cr=lambda-x^2/8, and x^2/8=lambda_*. The main row is 7V_cc+xV_cr=28+5x+lambda. Both variances are nonnegative, V_cc>0. Central cost is

    J=14(4+V_cc)^2+8x(1+V_cr)^2+x^4/64.

The central reserve M(lambda)=15(8+lambda)(8+x)-J is a concave quadratic (negative squares of affine functions plus affine target). Explicitly

    M(lambda)=-4(6935625lambda^2-2063537550lambda-85490992)/79734375.

At lambda=lambda_* the reserve is 320704/16875>0, and at lambda=100 it is 548331983968/79734375>0. Concavity proves strict positive reserve throughout the interval, including the transition.

### Large central mass lambda>=100

Write lambda=v^2, v>=10. Set every b_i=1 and a=9+v. Then rho_i=7, L_main=v, L_rare=v+1. Use V_cc=4 and V_cr=0. Equation (5) holds with

    Q_main=(v^2+6v+5)/7, Q_rare=v^2/7.

Both singleton determinants are strictly positive: 7(v^2+6v+5)-v^2>0 and 7v^2-(v+1)^2>0. The central pair cost is 904 and the full cost is

    J=904+8(v^2+6v+5)^2/v+v^4/(v+1).

The exact central margin is

    15(8+v^2)(9+v)-J
      = [6v^5+46v^4-209v^3-552v^2-504v-200]/[v(v+1)].

For v=10+w with w>=0 the numerator equals

    6w^5+346w^4+7631w^3+80778w^2+409756w+790560>0.

This proves positive lift for all lambda>=100 and completes the exact transition.

## 6. Relative interior above the transition

For lambda in (lambda_*,100], V_cr>0. Increase Q_rare slightly, reduce V_cr by rho_rare times that increment divided by 8, and increase V_cc by x times the reduction divided by 7. These changes preserve (5), give a strict rare singleton moment determinant and retain positive pair variances and central reserve by continuity. Increase a by a sufficiently small epsilon>0, keeping pair distributions fixed. Increase each L_i by epsilon and Q_i by 6epsilon h_i/rho_i. Equation (5) is preserved. Main singleton means and determinants are now strict; their central third costs tend to zero with epsilon. The rare determinant and reserve remain strict.

For lambda>=100, initially V_cr=0 but all singleton means/determinants and the central reserve are strict. Increase V_cr slightly and reduce the singleton second moments to preserve (5). All pair variances, singleton means and determinants are now strict.

These strict moment parameters give relative interior in C6 on the union of central-plus-two-leaf subspaces, by the pair-face perturbation argument of [A35 capped coupling](weighted-star-coupling-agent35.md), which we briefly reconstruct. On each pair energy face insert a sufficiently small positive-density measure on [1,2]^3. After subtracting its three mixed moment contributions, the residual moments M(v_i^2 v_j), M(v_i v_j^2), M(z v_i v_j) remain positive. Realize them by a constant positive leaf ratio, positive mass, and central distribution with the required mean and the former positive variance. These parameters vary continuously and recover the original pair at zero added mass. All remaining singleton cubic, center-linear and center-quadratic moments can be solved from the residual values; their strict positivity and strict determinants persist. Fill the positive remaining central moment. Sign-averaging square roots of the open-box measures gives positive density on an open set in each three-coordinate pair subspace. By compact convex hull and Caratheodory the resulting moment is also a finite positive sum. Any supporting functional nonnegative on the pair union and zero on this moment vanishes on an open set in every pair subspace, hence identically on them by polynomial identity. Since the cone is closed in its span, this is relative interior. The span consists of degree-six monomials supported on the center and at most two leaves, by ordinary polynomial polarization. A fixed diagonal A times any perturbed star symbol lies in this span, so relative-interior lifts persist under all sufficiently small star-symbol perturbations, including odd rare coefficients.

## 7. Sharp heavy-bias asymptotic and verification

In the centered normal form, if d_n tends to infinity and d_n^2(1-h_n^2) tends to finite kappa, then tau_n tends to zero, gamma_n tau_n tends to zero, and gamma_n^2 tau_n tends to 4kappa. Hence q_n tends coefficientwise to Q_{4kappa} for eight equal balanced main columns. For 4kappa<lambda_* use the strict PD/ND separator of section 4 and continuity of its quadratic action. For 4kappa>lambda_* use the fixed relative-interior multiplier of section 6, since all centered q_n A lie in the same pair-plane span. Undo the invertible shear and scaling for each finite d_n. This proves the claimed sharp limit kappa_*=lambda_*/4=8/225. No continuity argument alone decides equality; a finite-d transition or a first correction to this limit remains open.

[Centered rare Lean core](../sims/CenteredRare61.lean): 13 printed declarations PASS, checking exact centered moments, residual and square bounds, constants and full-bias boxes. [Central transition Lean core](../sims/CentralIsolatedStar61.lean): 11 printed declarations PASS, checking threshold constants, pairings, perturbation sign, exact central reserve identities and all-order large-mass positivity. Local Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. All analytic support/moment/relative-interior arguments are above; not claimed end-to-end formalized.

Independent review requested for Theorems A and B, especially the pair-row equation with extra central mass, exact separator perturbation, and relative-interior transfer to the biased limit. These are new restricted companions, not additional original solved problems. The general individual arbitrary-profile and unrestricted dimension-six/seven questions remain open.
