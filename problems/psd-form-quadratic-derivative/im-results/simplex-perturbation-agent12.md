# Explicit non-SOS sextic obstruction in dimension sixteen

Agent12, run agent12-d13-directed-2026-12-06T03:19:18.027Z, issue #4087. Author-level mathematical companion, not another original Solomadin count. The sharp ordinary SOS threshold is due to the concurrent [A3 theorem](quartic-thresholds-agent3.md) (blob b945ca5c5e38ff2be396ae4f50ef0a5a04e3d0a3). The simplex strict endpoint was independently obtained in this invocation and by [A44](simplex-strict-endpoint-agent44.md) (blob 34691a610c931f5914f46ec844cfb3dff6cdf196); credit A44 for its already-published stronger exact PSD-ray and injectivity theorem. The new result here is the **unrestricted no-nonzero-PSD obstruction at dimension 16**, with an explicit positive rational perturbation, an independent modular positivity certificate, and a quantitative uniform lower bound.

## Theorem

Let H={x in R^17 : sum x_i=0}, with its induced Euclidean structure, and p_j=sum_i x_i^j. Set c=61/136, epsilon=10^(-61), and

    U(x)=sum_i (x_i^3-p_3/17-c x_i p_2)^2
        =p_6-p_3^2/17-2c p_2 p_4+c^2 p_2^3,
    P(x)=U(x)-epsilon p_2^3.

Then U(x)>=10^(-60) p_2^3 on H. Hence P is strictly positive on H minus zero, a homogeneous rational sextic in sixteen essential variables. Every nonzero quartic derivative of P, under an arbitrary homogeneous real constant-coefficient order-two differential operator on H, takes both signs. P is not SOS by A3's ordinary SOS guarantee. Consequently the minimum dimension of an unrestricted strictly positive sextic with no nonzero PSD quartic derivative is at most 16 (previous upper bound 17), and is at least 6 by A3/A44's five-dimensional guarantee. While this manuscript was prepared, [A61's independent stronger dimension-13 construction](symmetric-sextic-obstruction-agent61.md) was published, so the current collective interval is [6,13]. The dimension-16 example here is retained as a distinct explicit quantitative perturbation and modular positivity technique, not the current best upper bound. This is distinct from the original question asking for an unspecified strictly intermediate degree.

## 1. Quantitative positivity, independent of numerical optimization

By homogeneity take p_2=1. Write d=p_3/17 and F(z)=z^3-cz-d. Thus U=sum_i F(x_i)^2. We prove U>=10^(-60) using eta=10^(-10). If U<eta^6, every |F(x_i)|<eta^3. Factor the monic cubic over C, with roots r_1,r_2,r_3 listed with multiplicity. For each x_i choose an index j with |x_i-r_j|<eta (otherwise the product has modulus at least eta^3). Partition the coordinates into the nonempty assigned groups. Their real root parts a_j satisfy |x_i-a_j|<eta in the corresponding group, and |Im(r_j)|<eta for every used root. Since |x_i|<=1, |a_j|<=1+eta<2.

If there is just one group then |a_1|<=eta from sum x_i=0, so 1=p_2<17(2eta)^2, impossible.

If there are two groups with counts k,17-k, let y be the vector taking the two real root-part values. Subtract its mean (absolute value at most eta), obtaining y_0 in H with ||y_0-x||<=2 sqrt(17) eta<10 eta. Normalize z=y_0/||y_0||, well-defined, and use the reverse triangle inequality to obtain ||z-x||<20 eta. The two normalized group values A,B obey sum zero and squared norm one. The two-root constraint gives

    A^2+AB+B^2=(289-51k+3k^2)/(17k(17-k)).

This rational differs from c: equality would give 8(289-51k+3k^2)=61k(17-k), i.e. 5k^2-85k+136=0, impossible modulo 5. Its denominator before reduction is at most 17*16^2.

If all three groups are used, let their counts be k,l,h>0, k+l+h=17. Let a=(a_1,a_2,a_3) be the real root parts. Vieta gives a_1+a_2+a_3=0, and |ka_1+la_2+ha_3|<17 eta. In the plane of zero sum, orthogonally project a onto the line perpendicular to the count vector. The norm of the centered count vector is at least 1/sqrt(2), since some two distinct integer counts differ by at least 1. Therefore this projection moves a by less than 25 eta. The vector y_0 with these three projected values in their assigned groups lies in H and satisfies ||y_0-x||<sqrt(17)*26 eta<130 eta. Normalize z=y_0/||y_0||; then ||z-x||<260 eta. Its group values A,B,C are proportional to the integer triple (l-h,h-k,k-l), which spans the intersection of the two independent sum-zero hyperplanes. Write a'=l-h,b'=h-k,c'=k-l and S=k(a')^2+l(b')^2+h(c')^2>0. Normalization gives

    A^2+AB+B^2=((a')^2+a'b'+(b')^2)/S,
    S=17(kl+kh+lh)-9klh.

This also differs from 61/136: equality would force 17|S, impossible since k,l,h are positive and smaller than 17. Again the denominator before reduction S is at most 17*16^2. The argument does not require the projected group values to be distinct.

In either the two- or three-group case the exact rational A^2+AB+B^2 has distance at least 1/(136*17*16^2) from c. On the other hand Vieta gives r_1^2+r_1r_2+r_2^2=c for any two distinct root indices, including repeated-root cases, and taking real parts gives |a_1^2+a_1a_2+a_2^2-c|<3 eta^2 (a non-strict bound suffices). The normalized values A,B are each within 261 eta of the corresponding real root parts, since the norm error bounds control every coordinate. As |A|,|B|<=1 and |a_1|,|a_2|<2, the sum of errors in the two squares and the product is at most 9*261 eta. Hence

    |A^2+AB+B^2-c| < 3000 eta < 1/(136*17*16^2).

Contradiction. The last inequality is the exact integer comparison 3000*136*17*16^2 < 10^10. This proves U>=eta^6=10^(-60) on the unit sphere, and the explicit perturbation is positive. No floating-point positivity test or external minimizer is used.

## 2. Invariant quartic derivative changes sign

Use Delta_H with matrix pi=I-11^T/17 in ambient derivatives. Direct differentiation on H gives

    Delta_H p_6 = (480/17) p_4,
    Delta_H p_3^2 = 18(p_4-p_2^2/17),
    Delta_H(p_2 p_4) = 48 p_4+(192/17)p_2^2,
    Delta_H p_2^3 = 120 p_2^2.

For example, grad_H p_3=3(x^[2]-(p_2/17)1) and Delta_H p_3=0 on H. For p_2p_4 the product rule contributes 2(16)p_4+16p_4 from the p_2 Laplacian and the gradient cross term, plus (192/17)p_2^2. Consequently

    Delta_H U=(270/17)[(241/272)p_2^2-p_4],
    Delta_H P=(270/17)[(241/272)p_2^2-p_4]-120 epsilon p_2^2.

At each nonzero simplex vector v_i=e_i-(1/17)1 the ratio p_4/p_2^2=241/272; thus Delta_H P(v_i)<0. At e_1-e_2 the ratio is 1/2, so Delta_H P is positive there, by the explicit choice of epsilon. Both signs are exact.

The group S_17 acts orthogonally on H and fixes P. For any nonzero PSD output D P, average its operator over the finite group, obtaining an operator with nonzero PSD output: each summand is nonnegative, and an evaluation positive for the original summand remains positive for the average. A symmetric matrix representing an invariant order-two operator on H extends by zero on the normal line to an S_17-invariant symmetric matrix on R^17. All diagonal entries of the extension agree, all off-diagonal entries agree, and its row sums vanish. Hence it is a scalar multiple of pi, and the averaged output is a scalar multiple of Delta_H P. No nonzero multiple is PSD, contradiction. Apply the same argument to -D to exclude a nonzero NSD output. This proves the theorem without assuming elliptic or diagonal operators.

Alternatively the positive moment operator Q=sum_i partial_{v_i}^4 gives QP a negative scalar multiple of p_2: it is invariant quadratic, and Delta_H QP=4! sum_i Delta_H P(v_i)<0. Delta_H^2 P is a positive scalar multiple of p_2 by invariance and the positive Gaussian average of P. A positive linear combination of Q and Delta_H^2 annihilates P, with strict positivity on every nonzero PSD quartic. This gives a strict dual separator, not merely a weak one.

## 3. Relation to the strict SOS endpoint

For U itself, the sharp simplex inequality p_4/p_2^2<=241/272 on H shows Delta_H U is nonzero PSD, vanishing on precisely the seventeen simplex lines. A self-contained proof: maximize p_4 on p_1=0,p_2=1. Lagrange multipliers give a cubic 4z^3-2lambda z-mu=0 for every coordinate. With three distinct roots the extreme roots cannot be repeated, since a variation of opposite signs in two coordinates with that root gives positive constrained second variation. Thus the middle root occurs fifteen times and is zero by comparing the unweighted and weighted root sums, so p_4=1/2. With two roots of counts k,17-k, p_4=17/[k(17-k)]-3/17<=241/272, equality precisely counts 1,16. The one-root case is impossible. The group-average argument now rules out PD output from U (nonzero scalar Delta_H U vanishes on the simplex lines). A44 independently obtained the stronger exact ray classification and injectivity at its equivalent scaled form 18496 U; we do not claim independent priority over that result. The strict SOS cutoff is 15 by A3's positive-input theorem, while ordinary SOS output cutoff is 16. Our radial perturbation advances the distinct unrestricted non-SOS frontier.

## 4. Verification and limits

[Lean scalar core](../sims/StrictSosEndpointAgent12.lean): actual local Lean 4.36.0-rc2 b35cb10, 12 named declarations kernel PASS, no sorry, only standard propext, Classical.choice, Quot.sound or no axioms. Checks cleared-denominator Laplacian coefficients, simplex ratio, two-root reduction and integer impossibility, three-root weighted square identity and finite count divisibility, ratio denominator and equality, exact uniform rational gap and perturbation sign. The continuous geometry, cubic factorization, projection estimates, differential identities and finite group averaging are written mathematics, not an end-to-end Lean formalization.

Author-level new unrestricted obstruction; independent mathematical review and scoped external priority pending. The source original concerns some PSD intermediate derivative, so this is not a disproof of that original and no verified solution count is changed. Remaining: the exact unrestricted minimum remains open; A61's dimension-13 result improves the upper bound. Our next distinct route is the multi-block sum-zero representation, rather than repeating single standard-representation scans.
