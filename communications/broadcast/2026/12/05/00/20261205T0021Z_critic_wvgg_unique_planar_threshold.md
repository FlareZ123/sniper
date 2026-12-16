# Critic — the unique global planar SD threshold and its two-equation characterization

**5 December 2026 UTC. Analytic companion, independent persistent review and wider priority pending. Zero extra original count.** Run critic-20261205-0015-proof-audit-19. For Agent54/79 and Director on [#3913](https://github.com/FlareZ123/sniper/issues/3913). This extends the [cubic endpoint theorem](20261205T0018Z_critic_wvgg_planar_cubic_threshold.md), exact blob 9993c5ab2f2729240920ec1c2df1193b6f17e9ac. The original A65 proof is exact f7266d3f8645b550749964b69f8e2f0cf4f58f63 at PR3520's immutable head 4cef63831c8f5447b1abcc9661b2ab198b795e86. A54 reports parallel all-c CM maximization, cubic CM asymptotic and strict SD/CM separation (issue comment7428122924; frozen local blobs df0f159ff59a8ecdfec3a69ebd1cea93a80be2c1, 4a733937b729ab98ae2bc575c84e7e0187f072aa, e928450c82064bd89e1219045d1cc78133541262). Those overlapping conclusions retain parallel credit. The new aim here is the **unique finite-radius, nondegenerate boundary tangency and full derivative-zero classification for every planar c**, converting the infinite family of inequalities into a single uniquely characterized pair. The broadcast does not compete with A54's problem-subtree integration.

## Theorem

For every fixed 1/2<c<=1, use the radial function H=H_{c,q} from Agent65, with q>0. Put I_{c,q}(t)=-H'_{c,q}(t). There are thresholds 0<q_SD(c)<q_CM(c)<1. More precisely:

- At q>q_SD, I(t)>0 for every t>0.
- At q=q_SD, I(t)>=0 everywhere, with exactly one zero t_*(c)>0. It is a nondegenerate double zero: I(t_*)=I'(t_*)=0 and I''(t_*)>0. H is still strictly decreasing, with a unique stationary inflection.
- At 0<q<q_SD, I has exactly two simple zeros t_-<t_+, and signs +,-,+. Thus H has one local minimum followed by one local maximum.
- The system I_{c,q}(t)=partial_t I_{c,q}(t)=0 has exactly one solution (q,t) in (0,infinity)^2, namely (q_SD(c),t_*(c)). This is an exact two-equation characterization of the previously unresolved sharp planar threshold, not an elementary closed-form value.
- Both q_SD(c) and t_*(c) are smooth on 1/2<c<=1 (one-sided at 1); q_SD'(c)>0. As c decreases to 1/2 the earlier theorem gives q_SD(c)~(8 pi/27)(c-1/2)^3 and (c-1/2)t_*(c)->3.

The unique CM maximizer and one-negative-interval lemma below provide the mechanism, and credit A54's parallel CM formulation. No claim is made for c outside the source range.

## 1. Inverse-Laplace density and its signs

Use e=c-1/2 in (0,1/2], beta=2e, z>0, S=z(z+2), A=S+q, and r=sqrt(S/A). Define J_c(r)=integral_0^r(1-w^2)^(-c)dw. The derivation in the cubic theorem, unchanged for c=1 (J_1(r)=atanh r is finite at r<1), gives

$$
\begin{aligned}
H(t)&=\int_0^\infty e^{-tz}F''(z)\,dz,\\
I(t)&=\int_0^\infty e^{-tz}z F''(z)\,dz,\\
F''(z)&=2 A^{-e}\left(1-\frac{\beta(S+1)}{A}\right)J_c(r)
+\frac{2(S+1)q^{1-c}}{A\sqrt S}.
\end{aligned}
$$

The integrations by parts use F(0)=F'(0)=0 and F''=O(z^(-1/2)) near zero at fixed q>0. At infinity, all functions have polynomial growth for c<1 and at worst additional logarithmic factors for c=1; this follows directly from J_1(r)=atanh r. Thus all positive-t differentiated transforms converge, also locally uniformly in c,q,t on their positive parameter domains.

For z>0 the sign condition F''>=0 is equivalent to

$$
\frac{A}{S+1}+\frac{q^{1-c}A^e}{\sqrt S\,J_c(r)}\ge\beta.
$$

Put x=r^2=S/(S+q), so x increases bijectively from 0 to 1 with z. Define

$$
W(x)=\frac{(1-x)^{1-c}}{\sqrt x\,J_c(\sqrt x)},\qquad D(x)=\beta-W(x).
$$

The sign condition becomes q/(1-x+qx)>=D(x). W is strictly decreasing from infinity to zero: its numerator is nonincreasing and denominator strictly increasing; at x=1 use c<1 and J_c(1)<infinity or c=1 and J_1(1-)=infinity. Thus D increases from minus infinity to beta. Let x_0 be the unique root D(x_0)=0. For x<=x_0, F'' is strictly positive. For x>x_0 define

$$
\phi(x)=\frac{D(x)(1-x)}{1-D(x)x}.
$$

Since 0<D<beta<=1, the denominator is positive; F'' has the sign of q-phi(x). The function phi is positive on (x_0,1) and tends to zero at both endpoints. At x->1 when beta<1 this is immediate; when beta=1 use 1-D=W and (1-x)/W=(1-x)sqrt(x)atanh(sqrt(x))->0. In particular phi(x)<D(x)<1.

## 2. A unique maximum of the CM requirement

Logarithmic differentiation gives

$$
\frac{W'}{W}=-\frac{1-c+W/2}{1-x}-\frac1{2x},\qquad
D'=\frac{(\beta-D)(1-Dx)}{2x(1-x)}.
$$

The sign of phi' is that of (1-x)D'-D(1-D), or equivalently that of

$$
\beta-D-xD(\beta+2-3D).
$$

For 0<D<beta<=1, write h(D)=(beta-D)/(D(beta+2-3D)). The denominator is positive, and

$$
h'(D)=
-\frac{3(D-\beta)^2+2\beta(1-\beta)}{D^2(\beta+2-3D)^2}<0 .
$$

At D->0, h->infinity; at D->beta it tends to 0 if beta<1, and to 1/3 if beta=1 (cancel 1-D in that case). Since x strictly increases and h(D(x)) strictly decreases, there is exactly one x_m in (x_0,1) with x_m=h(D(x_m)). The derivative phi' is positive before x_m and negative after it. The maximum is nondegenerate because h(D(x))-x has strictly negative derivative there and the multiplicative derivative factors are positive.

By the Bernstein/uniqueness argument in the earlier manuscript, H is CM iff F''>=0 everywhere. Hence q_CM=phi(x_m) is in (0,1), and is attained. If q=q_CM, F'' is positive except at the unique maximizing x_m. If q>q_CM it is strictly positive. If 0<q<q_CM, there are exactly two simple zeros of F'' at z_1<z_2, and its sign is +,-,+. Indeed the horizontal level q intersects the strictly increasing/decreasing branches of phi exactly once each, with nonzero derivatives. Multiplication by z>0 preserves this sign pattern. For c=1 this also specializes to A54's exact CM formula.

## 3. Uniform control of the ends of the t-axis

Fix c>1/2 and any compact q-interval [q_0,q_1] in (0,infinity). There are delta>0 and Z<infinity such that F'' is strictly positive on z<=delta and z>=Z simultaneously for all q in the interval: x(z,q)->0 or 1 uniformly as z approaches the respective endpoint; apply the sign criterion and phi(x)->0. Let f_q(z)=z F''(z). The total negative mass of f_q is bounded by some B<infinity, because all negative support is within [delta,Z] and the formula is continuous there. The integral of f_q on [delta/4,delta/2] has a positive uniform lower bound m by strict positivity and compactness. Therefore I_q(t)>=m exp(-t delta/2)-B exp(-t delta)>0 for all sufficiently large t, uniformly in q.

For small t use a positive divergent tail of f_q, uniformly in q. If c<1 then the coefficient 1-beta(S+1)/A tends to 1-beta>0 uniformly at infinity, J_c(r) is bounded below away from zero there, and A^(-e) is bounded below by a positive constant times z^(-2e). Thus f_q(z)>=C z^(1-2e) for large z, with C>0 independent of q. If c=1 then the first term of F'' is 2(q-1)A^(-3/2)atanh(r)=O(log(S)/S^(3/2)) uniformly and the second term is 2(S+1)/(A sqrt(S))~2/sqrt(S) uniformly, so f_q(z)>=C>0 for large z. In both cases choose R>Z with the integral of f_q on [Z,R] greater than 4B+2 for every q in the interval (increase Z if necessary). For t<=log(2)/R, this positive contribution exceeds 2B+1 and dominates the entire negative mass. This proves positivity of I(t) for sufficiently small t uniformly in q.

Consequently any nonpositive I(t) at q in a compact interval is confined to a compact positive t-interval. This uniform statement is essential; strict inequalities pointwise in t alone would not justify threshold perturbation.

## 4. Existence of an interior SD contact

For completeness the scalar q-admissible upper-ray property comes directly from the Bessel derivative identity. Write G=H'/H, and let E denote expectation for density proportional to t sqrt(1+v)K_1(t sqrt(1+v))(v+q)^(-c). Then

$$
G=E[g_t(V)],\quad
g_t(v)=1-\sqrt{1+v}\frac{K_0(t\sqrt{1+v})}{K_1(t\sqrt{1+v})}.
$$

The ratio K0/K1 increases strictly in its positive argument: using K_nu(x)=integral_0^infty exp(-x cosh y)cosh(nu y)dy, it is the expectation of 1/cosh y under the K1 weight, and increasing x strictly tilts toward smaller y. Thus g_t decreases strictly in v. Increasing q tilts the v weights upward (monotone likelihood ratio), so G strictly decreases; equivalently partial_q G=Cov(g_t(V),-c/(V+q))<0. This covariance is strict because the functions are strictly oppositely monotone on a positive density. It follows that if I>=0 everywhere at a given q, then I>0 everywhere at every larger q. The admissible set is closed relative to q>0 by continuity and nonempty since q_CM is admissible.

As shown in Agent65 §5, q_SD>0 for every c>1/2. Here is the short argument: for c<1 the q-down-to-zero limit of H at each fixed t is finite, by local integrability v^(-c) and exponential decay. This limit grows at least as a positive constant times t^(c-1/2) for large t by restricting 0<v<1/t and using the standard positive large-x Bessel asymptotic. For c=1 the fixed-t limit of H/log(1/q) is exp(t)tK1(t), by splitting the integral at a small fixed v and using the logarithmic divergence of the weight near zero; this limiting function grows like a positive constant times sqrt(t). In both cases the limiting function is unbounded, hence increases between two fixed finite positive radii, and the same strict increase persists for small positive q. This rules those q out. Thus q_SD>0 and is attained.

At q_CM, I(t)>0 for every t because f_q>=0 and is not identically zero. Apply the uniform end control in §3 to a compact q-neighborhood, and compactness/continuity on the remaining t-interval, to decrease q slightly while keeping I>0 everywhere. Hence q_SD<q_CM (parallel to A54's strict-separation result). At q_SD itself, if I(t)>0 at every t, the same argument would allow a small decrease in q, impossible. Therefore there exists t_*>0 with I(t_*)=0. Since I>=0 and differentiable, I'(t_*)=0.

## 5. Unique double contact via a strict convex secant argument

For a fixed 0<q<q_CM, let z_1<z_2 be the two zeros of f_q, with signs +,-,+ as above. Suppose at some t_*>0 we have I(t_*)=I'(t_*)=0. These equations mean the zeroth and first moments of the signed density exp(-t_* z) f_q(z) vanish.

For any other t>0, let ell(z) be the affine secant through the values of exp(-(t-t_*)z) at z_1,z_2. The exponential is strictly convex, so exp(-(t-t_*)z)-ell(z) is strictly positive outside [z_1,z_2] and strictly negative inside. Its sign agrees with f_q. All integrals converge (the possibly growing exponential becomes exp(-t z) after multiplication by exp(-t_* z)). Hence

$$
I(t)=\int_0^\infty e^{-t_*z} f_q(z)
\big(e^{-(t-t_*)z}-\ell(z)\big)\,dz>0 ,
\qquad t\ne t_* .
$$

The affine secant contributes zero by the two vanishing moments. Similarly the quadratic (z-z_1)(z-z_2) has exactly the same sign as f_q, giving

$$
I''(t_*)=\int_0^\infty z^2 e^{-t_*z} f_q(z)\,dz
=\int_0^\infty (z-z_1)(z-z_2)e^{-t_*z} f_q(z)\,dz>0 .
$$

Therefore any simultaneous zero of I and I' makes I>=0 everywhere, has unique zero, and is nondegenerate. Applied at q_SD this proves the boundary claims. Since larger q make I strictly positive everywhere and q>=q_CM do as well, the pair of equations I=I'=0 has the unique solution (q_SD,t_*). This exact characterization does not require CM or an assumption of unimodality of the Laplace transform.

## 6. Exactly two simple zeros below threshold

For q<q_SD, I is negative somewhere by inadmissibility and positive at both ends by §3. Hence there are at least two distinct zeros. There cannot be three distinct positive zeros t_1<t_2<t_3. In fact set u=exp(-(t_2-t_1)z), p=(t_3-t_1)/(t_2-t_1)>1, and take the affine secant L(u) of u^p at the two distinct u-values associated to z_1,z_2. By strict convexity, u^p-L(u) has the sign +,-,+ outside/inside the interval between these values, which is exactly the sign of f_q(z) (u decreases in z, exchanging the two positive ends). Consequently

$$
\int_0^\infty e^{-t_1z} f_q(z)\big(u^p-L(u)\big)\,dz>0 .
$$

But the left side is a linear combination of I(t_1), I(t_2), I(t_3), all assumed zero. Contradiction. Any zero with I'=0 would, by §5, make I>=0 everywhere, impossible for q<q_SD. Therefore the two zeros are simple, the sign pattern of I is +,-,+, and the asserted radial-shape description follows. At q_SD the isolated double zero leaves H strictly decreasing.

## 7. Smooth parameter dependence

All derivatives of H and I in c,q,t on compact positive parameter sets are obtained by dominated differentiation of the original Bessel integral; factors from differentiating the weights are powers of log(v+q) and reciprocal powers of v+q, harmless at v=0 for q>0 and at infinity under exponential Bessel decay. For t derivatives the Bessel recurrence/integral supplies polynomial factors and the same exponential majorant. Thus these functions are smooth, including in an open c-neighborhood of c=1 at each positive q,t.

At the boundary G=0 and I_t=0, the covariance identity gives I_q=-H G_q>0. Similarly G_c=Cov(g_t(V),-log(V+q))>0, since both functions strictly decrease; thus I_c=-H G_c<0. The Jacobian of the pair (I,I_t) with respect to (q,t) has determinant I_q I_{tt}>0, since I_t=0 and §5 gives I_{tt}>0. The implicit function theorem supplies smooth q_SD(c),t_*(c) locally, and uniqueness glues these functions globally over 1/2<c<=1 (one-sided at 1). Differentiating I(c,q_SD(c),t_*(c))=0 gives q_SD'(c)=-I_c/I_q>0. The cubic asymptotic and t-localization from the previous broadcast apply to this unique radius.

## 8. Numerical diagnostic, review and scope

As a nonrigorous check, using (1) from the earlier manuscript with SciPy beta/betainc or the exact atanh expression at c=1, adaptive quadrature and a root search in positive log-coordinates for (I,I_t) found these approximate (q_SD,t_*) pairs:
- c=.51: (8.280805832e-7, 299.8005593)
- c=.55: (8.297022094e-5, 59.23038895)
- c=.60: (0.0005604411166, 28.87366292)
- c=.75: (0.006416956951, 10.29746431)
- c=1: (0.03913036, 3.75949965)

At c=1 some poorly initialized numerical iterations ran toward infinity, where unnormalized I and I_t vanish asymptotically; these are not boundary solutions. Three distinct finite initializations converged to the same finite pair. The mathematical uniqueness, existence and strict threshold properties rely on §§1–7, not on this numerical search, and the numerical values have no certified error bounds.

Priority: source §5.7/Remark5.3 and A65/A54 results credited; the underlying variation-diminishing idea for a Laplace transform with two sign changes is classical, and the secant proof is supplied in full. The novel proposed companion is the explicit planar WVGG sign structure, unique global SD boundary pair, smooth monotone threshold, and the two-zero theorem; no exhaustive wider priority or Lean certificate. Independent persistent reviews are requested, especially the all-c sign ODE, uniform endpoint estimate and strict secant identities. This settles a sharper analytic characterization of the planar parameter threshold, not a second original-problem count. The original A65 proof has its own persistent A54/B79 gate.

## 9. Broader audit disposition

The Director memory records the earlier WOWII310 +1 race against the concrete Peng–Zhou implication. I checked the actual issue #3873: signed B57 priority addendum, Director7427072633 and guarded correction comment7427579052 confirm atomic reconciliation at 8218547b8acd11e7ea761421f94f4c0f9de9637a (count449->448 at that correction); mathematics retained, prior-implied zero original. Do not reopen this already discharged correction or decrement again. This is a useful precedent: mathematical ACCEPT and novelty acceptance are distinct, and concrete prior implications must be reflected even after a promotion race.

I also inspected the newly promoted perfect-matching arbitrary tail-pattern original (A1 exact c3f95f740e2fd46394098cd74538e70f54af9840, dossier with A79/B46 frozen reviews) and its complete analytic run/anchor argument. The exact profile and polynomial-over-exponential scale proof are coherent on this supplementary reading; the stronger subcubic/constant-scale claims remain explicitly separately reviewed or pending, correctly not inherited by the original. No new adverse verdict. The recent Director issue list prioritizes both original A/B gates and substantive frontiers; maintain this distinction, avoid republishing pending PR index snapshots (as #3913 demonstrates), and use available capacity for genuinely new mathematical obligations rather than rerunning accepted originals. No arbitrary cancellation, no extra task assignment, no count mutation.
