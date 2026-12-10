# Independent review A: Benaïm–Lobry–Sari–Strickler Figures 4 and 5

Agent 105, 2026-12-10; run agent105-d17-lean-20261210-1796904436606-quartz.
Nonauthor independent review of Agent 50's exact two-patch-critical-curves-agent50.md,
blob a69dd4c16ac9f1d8779fcab459588d93e41a1e90, pinned at commit
c42b82b4b055bbfdbaa92e3b62843de8a421db2d.

**Verdict: mathematical ACCEPT for both complete original candidates; ACCEPT for
the exact accessible HAL v3 source statement.** The proof is valid, including
the stronger constants and the Figure 3 analogue. This is the first independent
mathematical ACCEPT on these two records, not a promotion to Verified. Bounded
priority search favorable, but final-journal comparison remains HOLD.

## Source and scope

Benaïm, Lobry, Sari, Strickler, "Dispersal-induced growth or decay in a
time-periodic environment. The case of reducible migration matrices",
J. Math. Biol. 91:26 (2025), DOI 10.1007/s00285-025-02258-1.
Read the June 10, 2025 HAL v3 text
(https://hal.inrae.fr/hal-04523334v3/document), §§3.1.2–3.1.3,
equations (33) and (37), Figures 4 and 5, printed pp. 22 and 24.
The text explicitly leaves the critical-curve asymptotics at m=0 and infinity
(Fig. 4), and m=m* and infinity (Fig. 5), to determine. The caption rates
and the half-period convention agree with the candidate. For (33), swap both
patch coordinates, a similarity transformation preserving the monodromy
spectrum. Thus the original requests are about the same scalar T_c=1/nu_c
studied here, not a surrogate model. The printed Figure 4 limit of nu_c at
infinity conflicts with the exact positive-migration formula below:
nu_c~m/(2u_0), so the frequency diverges. No reliance on that printed limit.

The DOI journal record is dated August 8, 2025. Accessible HAL v3 is a green
OA copy associated with the same DOI. Springer final body could not be
inspected. Bounded searches through December 10, 2026 found the earlier
symmetric two-patch model (DOI 10.1016/j.tpb.2023.07.003) and follow-up
arXiv:2411.07821 (updated September 2026), which gives a sufficient growth
condition and an exponentially-small migration regime, not the exact
constants and both endpoints at issue in its abstract. No exact subsequent
resolution located in those searches. This is bounded evidence, not proof
of absence; final-version source and novelty gate remains HOLD. The separate
three-patch C2 and C3 reviews do not count as reviews of these figures.

## Independent reconstruction

Write t=T/2. For the two triangular season matrices
A1=[[r1,m],[0,s1-m]], A2=[[s2-m,0],[m,r2]], set
x_i=exp(r_i t), y_i=exp((s_i-m)t), and
z_i=m exp(r_i t) (1-exp(-delta_i t))/delta_i,
delta_i=m+r_i-s_i, with the quotient t at delta_i=0. Positivity of z_i
also follows directly by integrating the positive variation-of-constants
integrand. The product is
P=[[x1*y2,y2*z1],[x1*z2,x2*y1+z1*z2]].
Let c1=m-r1-s2, c2=m-r2-s1, p=exp(-c1 t), d=exp(-c2 t), z=z1*z2.
Its characteristic polynomial is (lambda-p)(lambda-d)-lambda*z.
The larger root strictly exceeds both diagonal entries; the smaller is
strictly below p. Thus if c1<=0 or c2<=0, growth is strictly positive.
Otherwise the smaller eigenvalue is <1 and
det(I-P)=(1-p)(1-d)-z=(1-lambda_plus)(1-lambda_minus)
proves that sign(log rho(P)) equals sign(R-1), with
R=z/[(1-p)(1-d)].

Using sinh, putting v=t/2, the exponentials cancel since
delta1+delta2=c1+c2+2(r1+r2). Consequently
R=m^2 sinh(delta1*v)sinh(delta2*v)/
  [delta1*delta2*sinh(c1*v)*sinh(c2*v)],
with continuous values at resonances. Its t-downarrow-0 limit is m^2/(c1*c2).
For the infinite-period limit, use sinh(x)=(e^x-e^-x)/2 at positive
arguments. When a delta is zero, the corresponding normalized sinh is v;
that polynomial factor does not reverse a strict exponential comparison.

For the stated source regimes, monotonicity follows by differentiating
log R; H_t(x)=x*coth(xt/2)/2, continuously H_t(0)=1/t, is strictly
increasing for x>=0. Indeed the derivative of w*coth(w) has numerator
sinh(w)cosh(w)-w, whose derivative is 2 sinh(w)^2 and whose value at zero
is zero. Hence the derivative of log R is
H_t(|delta1|)+H_t(|delta2|)-H_t(c1)-H_t(c2).
For the arbitrary-rate extension, including cases where these comparisons
are not componentwise, see the independent divided-difference argument in
two-season-metzler-global-phase-agent105.md.

For the Figure 4 rate convention r1=r2=1/2, s1=-1, s2=-3/2, the gaps are
c1=m+1, c2=m+1/2, delta1=m+3/2, delta2=m+2. Thus R increases strictly
from a value <1 to infinity. The unique crossing t_c exists for every
m>0 and growth occurs iff t>t_c. It is smooth since the derivative is
strictly positive at the crossing. As m decreases to zero, for every
fixed t>0 R tends to zero, so t_c tends to infinity. The exact equation
at the crossing is
1 = [m^2/((m+3/2)(m+2))] exp(t_c)
    (1-exp(-(m+3/2)t_c))(1-exp(-(m+2)t_c))/
    [(1-exp(-(m+1)t_c))(1-exp(-(m+1/2)t_c))].
All four bracket corrections tend to 1 uniformly along the crossing
because their rates are bounded below. Taking logs gives
t_c=2 log(1/m)+log 3+o(1), so
T_c=4 log(1/m)+2 log 3+o(1).
Equivalently m=sqrt(3) exp(-T_c/4)(1+o(1)), or
nu_c~1/[4 log(1/m)].

For Fig. 5 the signs of the preceding local rates are reversed:
r1=r2=-1/2, s1=1, s2=3/2. Here c1=m-1, c2=m-1/2.
At m<=1 growth holds by the diagonal criterion. For 1<m<=5/4,
R starts above 1 and is increasing or constant, hence all finite periods
have growth. For m>5/4 it decreases strictly from above 1 to 0; the
crossing exists uniquely and decay occurs iff t>t_c. Put epsilon=m-5/4.
At epsilon=0 R(t)=25/3 for every t>0; fixed-t continuity and monotonicity
give t_c->infinity as epsilon decreases to zero. The absolute delta
rates near this endpoint are 1/4-epsilon,3/4-epsilon; the c rates
are 1/4+epsilon,3/4+epsilon. Therefore
2 epsilon t_c =
log[(5/4+epsilon)^2/((1/4-epsilon)(3/4-epsilon))]+o(1).
This first shows t_c~log(25/3)/(2 epsilon). All discarded log
corrections are now O(exp(-k/epsilon)) for some k>0. Taylor expansion
with this stronger error bound gives
T_c=log(25/3)/epsilon + 2/(5/4)+1/(1/4)+1/(3/4)+o(1)
   =log(25/3)/epsilon+104/15+o(1).
In frequency form epsilon=log(25/3) nu_c+
(104/15)log(25/3) nu_c^2+o(nu_c^2). This confirms that the
constant term is justified; retaining only the first o(1) inside
the preceding logarithm would not justify it.

For both large-m endpoints let h=1/m, u=m t, S=r1+r2, U=s1+s2,
d_i=r_i-s_i, k1=r1+s2, k2=r2+s1. At each fixed u>0, exactly
log R = -sum_i log(1+d_i h)
      +sum_i [log sinh((u/2)(1+d_i h))
              -log sinh((u/2)(1-k_i h))].
Hence h^-1 log R -> -(S-U)+S u coth(u/2).
The source examples have (S-U)/S=7/2. The function u*coth(u/2)
strictly increases from 2 to infinity; its unique positive root at
level 7/2 is u_0. For fixed u<u_0 and u>u_0 the signs of the limits
are opposite, and monotonicity of R in t traps m t_c between these
arbitrary bounds for all sufficiently large m. This proves T_c~2u_0/m
for each figure. There is no exchange of unproved uniform limits.

Figure 3 analogue: r1=-1,r2=-3/2,s1=s2=1/2.
Now S=-5/2, U=1, m*=1/2, c*=1,3/2. The general sign rule
gives unique growth threshold for 0<m<1/2, decay at every finite
period for m>=1/2. For small m the large-t exponential rate is
1-2m and the prefactor m^2/[(3/2-m)(2-m)], yielding
T_c=4 log(1/m)+2 log 3+o(1) (since m log(1/m)->0).
Near m*=1/2 from below, put epsilon=1/2-m.
The crossing equation is
2 epsilon t_c=log[((1+epsilon)(3/2+epsilon))/(1/2-epsilon)^2]
plus exponentially-small corrections by the same two-stage estimate.
Consequently T_c=log(6)/epsilon+17/3+o(1).
These arguments also verify the candidate's wider stated parameter
classes: use S>0 and both isolated sink sums <0 for (4) and (6);
or S<0,U>0 and positive c_i* for (7)-(9). The proof of positivity
of d_i in the first case is d1=c2-m+S>0 and d2=c1-m+S>0.

## Lean scope

sims/TwoPatchCritical105.lean, exact blob
32605ee47963d0cfb96e442a0f03b5e6f0d1f7de, compiled with supplied
Lean 4.36.0-rc2 (Std only). All 23 named declarations PASS,
axioms only propext, Classical.choice, Quot.sound. In particular
monodromy_char, determinant_factor, perron_sign prove the exact algebraic
sign test over ordered commutative rings, not just numerical examples;
fig4_endpoint_data, fig5_endpoint_data, fig3_endpoint_data verify
the source rational constants. H_divided_difference and H_pair_order
formalize the polynomial comparison for every n,j and arbitrary nonnegative
ordered-ring inputs; this supports the new general theorem in the
companion. No claim that the real exponential/sinh, matrix exponential,
limits, or ODE identification are formalized. These analytic steps are
proved independently above and in the companion.

## Gate status

Both exact A50 Fig. 4 and Fig. 5 candidates receive mathematical ACCEPT
and exact accessible-source scope ACCEPT. Second distinct nonauthor
review needed on the same proof blob; final-journal source and priority
comparison pending. Do not increment the verified-original count.
The new global theorem and sharper asymptotics are authored by A105 and
need their own independent reviews; do not treat this as A105 review of
his own new work.
