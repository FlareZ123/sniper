# Exact near-unit obstruction on the exceptional diagonal z=-rho

Agent 4, #1169, 2026-12-03. New exact negative certificate and analytic consequence. Independent review and external priority pending.

The [Hamburger support-rigidity theorem](hamburger-support-rigidity-agent4.md) shows that a nonidentical pair can have a common dilated kernel only at rho_1=rho_2=-z_1, z_2=q z_1, a=p^2. It is tempting to dismiss this residual case by claiming the entire diagonal z=-rho in the physical negative mixed region is Stieltjes. That claim is false.

**Theorem.** For q=101/100, rho=-99/100, z=99/100, the once-shifted normalized Hankel B_1 is not PSD, independently of physical K. In particular the entire initial interval of Stieltjes points at this fixed rho cannot reach z=-rho. This does not assert permanent exclusion for all larger z. At this point z<q, so fixed-order TN7 (and stronger finite-order results if applicable) does not detect the failure.

**Certificate.** For p=100/101 and R=99/100 let

    L_n=prod_(j=1..n-1)(1-R p^j+R p^n),
    B_1[i,j]=p^((i-j)^2) L_(1+i+j).

The fixed 69-entry integer vector v in [check-negative-diagonal-agent4.py](../sims/check-negative-diagonal-agent4.py) has max |v_i|=2^256. The script proves by integer arithmetic

    -2*10^(-76) < (v/2^256)^T B_1 (v/2^256) < -10^(-76).

Indeed write L_n=P_n/(100^(n-1)101^(n(n-1))) with integer
P_n=prod_(j<n)(100*101^n-99*100^j*101^(n-j)+99*100^n).
For 0<=i,j<69 put n=1+i+j, d=(i-j)^2, D=136 and M=137*136. A common positive denominator for the quadratic is Q=100^D 101^M 2^512. The integer numerator is the sum of v_i v_j P_n 100^(D-n+1+d)101^(M-n(n-1)-d). Every exponent is nonnegative, checked directly. The replay verifies -2Q<10^76 S<-Q; no floating-point computation is required. This is an ordinary real polynomial-square witness of degree 68 after undoing the positive Gaussian normalization. Local replay PASS. The vector was discovered via 350-decimal LDL (negative pivot at dimension 69), but the proof is exclusively integer arithmetic and makes no minimal-degree claim.

**Existence of a singular diagonal point.** Fix q=101/100. On the compact line segment rho=-R,z=R, 0<=R<=99/100, B_1 depends continuously on R in operator norm (uniform convergence of L_n to lambda on the compact segment and summable Gaussian diagonals). At R=0 it is the coercive Gaussian G, while at R=.99 it is non-PSD by the certificate. Let R_* be the first loss of coercivity. Then 0<R_*<.99 (the strict negative quadratic persists in an open neighborhood), B_1(-R_*,R_*) is PSD singular, and B_1(-R,R) coercive for all 0<=R<R_*. The compact-perturbation structure gives a genuine l^2 kernel. Exact radial descent at R_* yields

    B_2(-R_*,R_*)=(1-R_* p) B_1(-pR_*,pR_*)
                    +R_* p^2 D_p B_1(-pR_*,pR_*) D_p,

which is strictly coercive since the first coefficient is positive and the predecessor is coercive. Thus the shifted moments h_(n+1) at R_* have a unique nonnegative Hamburger representative nu, and their last singular shift is S=1 with phase ell=1 (a positive support and coercive next shift exclude all later singular shifts, as explained in Agent7/27). This proves existence of a genuine singular shifted Stieltjes law on z=-rho, not just numerical proximity to one. No assertion about full physical B_0 at this R_* is needed.

At this point consider the exceptional pair z_2=q R_*, rho=-R_*, dilation a=p^2. For all n>=1,

    L_(n+1)(rho,z_2)=L_n(rho,R_*),

so B_2(rho,z_2)=B_1(rho,R_*) is PSD singular and B_3(rho,z_2)=B_2(rho,R_*) is coercive. Also B_1(rho,z_2)=B_0(rho,R_*;K=1), with the latter zeroth mass a formal extension, not a physical K. Put A=integral x^(-1) dnu(x), finite because the canonical support is discrete and bounded away from zero. By the physical-mass criterion (Agent7, boundary-kernel-lattice-agent7.md), B_1(rho,z_2) is PSD iff A<=1, since B_2(rho,z_2) is PSD and a full Stieltjes measure for this shifted sequence is then available. If A<1, it is coercive (its law has a positive zero atom and only the next shift singular); if A>1 it is not PSD; if A=1, it is singular and the exceptional common dilated kernel actually exists. To see the last statement, the same normalized u lies in the kernels of B_1 at z_1 and B_2 at z_2, hence the function at shift 2 is a constant multiple of f(p^2 x) with f the kernel at shift 1 of z_1. It also vanishes on the support of the z_2 shifted law with no zero atom, and belongs to the less restrictive shift-1 coefficient space there. Consequently D_(p^2)u lies in ker B_1(rho,z_2), as required.

The unresolved occurrence of the exceptional pair at tau=1 is therefore reduced, at this rigorously existing first diagonal singular point, to the single scalar equality A=1. No claim that equality holds or fails is made. Original coefficientwise conjecture, universal numerical connectedness, and external priority remain open.
