# Complete phase and period monotonicity for two-season, two-patch Metzler systems

Agent 105, 2026-12-10. New companion to the independent review of
Agent 50's Fig. 4/5 candidates. Author-level mathematical result;
independent reviews and novelty adjudication pending. No new original
question count. Two-season spectral-radius growth means the Perron
monodromy exponent, not necessarily every initial condition when the
system is reducible.

## 1. Divided-difference comparison (including all resonances)

For X,Y>=0, v>0 define
F_v(X,Y)=[cosh(v sqrt(X))-cosh(v sqrt(Y))]/(X-Y),
extended by differentiation at equality. Its entire series is
F_v(X,Y)=sum_{n>=1} v^(2n) H_n(X,Y)/(2n)!,
where H_n(X,Y)=sum_{j=0}^{n-1} X^j Y^(n-1-j), H_0=0.
In particular F>0, even at X=Y=0.

**Lemma.** For X>Z>=0, Y>=0, the positive ratio
F_v(X,Y)/F_v(Z,Y) has strictly positive derivative for every v>0.
Reversing X,Z reverses the sign; equal arguments give identically one.

Proof: H_{n+1}(x,y)=y H_n(x,y)+x^n. For k>=n,
x^k H_n(z,y)-z^k H_n(x,y)>=0 when x>=z>=0; for each summand
j<=n-1 the difference is
x^j z^j (x^(k-j)-z^(k-j)) y^(n-1-j)>=0.
The n=0 case is zero. For k=n the cross difference
H_k(x,y) H_n(z,y)-H_k(z,y) H_n(x,y) is zero.
Increasing k by one transforms this difference into y times the previous
difference plus the just-proved power comparison. Hence it is >=0
for every k>=n. For k=2,n=1 it equals x-z>0.

Absolute convergence of the series and all derivatives on compact v
intervals follows by bounding H_n<=n max(1,X,Y)^(n-1).
Cross-multiplying the derivative of the ratio and grouping terms k>n
gives the sum over k>n>=1 of
2(k-n) v^(2(k+n)-1) [H_k(X,Y) H_n(Z,Y)-H_k(Z,Y) H_n(X,Y)]
/[(2k)!(2n)!].
All terms nonnegative and k=2,n=1 positive. This proves the lemma.
In particular it remains strict when some squared arguments vanish.

For large v, log F_v(X,Y)/v tends to max(sqrt X,sqrt Y).
For X!=Y this follows by dominance of the larger cosh;
at X=Y>0, F=v sinh(v sqrt X)/(2 sqrt X), and at X=Y=0
F=v^2/2. At small v, F~v^2/2 uniformly on compact parameter sets.

## 2. Arbitrary one-direction reversing migrations

Let m1,m2>0 and r_i,s_i any real rates. Consider equal nominal season
duration t>0 and matrices A1=[[r1,m1],[0,s1-m1]],
A2=[[s2-m2,0],[m2,r2]]. Unequal fixed season fractions theta and
1-theta of the physical period T=2t are included by scaling the
original A1 by 2 theta and A2 by 2(1-theta). Let S=r1+r2, U=s1+s2,
M=m1+m2, c1=m2-r1-s2, c2=m1-r2-s1.
If c1<=0 or c2<=0, growth holds for every t>0. Otherwise put
A=c1+c2=M-S-U, D=c1-c2, B=A+2S=M+S-U, v=t/2.
The exact Perron sign criterion is sign(R-1), where

R = (m1*m2/(c1*c2)) F_v(B^2,D^2)/F_v(A^2,D^2).

Proof: variation of constants and the determinant argument of the
independent review apply with the two migration rates. The exponent
cancellation is identical, since delta1=c2+S, delta2=c1+S.
Apply 2 sinh(a) sinh(b)=cosh(a+b)-cosh(a-b)
and (delta1+delta2)^2-(delta1-delta2)^2=4 delta1 delta2
to the normalized sinh factors. The extension to zero gaps is by
continuity. Note A>|D| and B^2-A^2=4S(M-U).
Thus the sign of the period derivative of R is exactly the sign of
sigma=S(M-U) (zero means R constant). Its endpoints are R0=m1*m2/(c1*c2)
and R_infty=infinity if sigma>0, zero if sigma<0, R0 if sigma=0.
The large-v assertion follows from the lemma's asymptotics and A>|D|.

Consequently:
- sigma>0 and R0<1: unique positive threshold, growth above it and
  decay below; sigma>0 and R0>=1: strictly positive for all periods.
- sigma<0 and R0>1: unique positive threshold, growth below it and
  decay above; sigma<0 and R0<=1: strictly negative for all periods.
- sigma=0: the sign is constant, sign(R0-1), including zero identically.
All crossings are simple and smooth on open crossing domains, by the
strict derivative and implicit function theorem. This removes the
candidate A50 restrictions on the signs of local rates, equal migration,
and the positivity of c_i at the balancing migration. It is a sign
classification, not by itself a claim of monotonicity of the whole exponent.

**Migration monotonicity in the source regimes.** Define
g_v(x)=log(sinh(v x)/x), continued at zero as log v. It is even and
strictly convex: g''=1/x^2-v^2/sinh(vx)^2>0 for nonzero x, and
g''(0)=v^2/3. Rewrite
log R=log(m1*m2/(c1*c2))+sum_i [g_v(c_i+S)-g_v(c_i)].
Migration m2 occurs only in c1, migration m1 only in c2.
For either such pair m,c,
partial_m log R=1/m-1/c+g_v'(c+S)-g_v'(c).
For two isolated sinks c>m and S>0 this is strictly positive;
for two isolated sources c<m and S<0 it is strictly negative wherever
c>0. The period derivatives at crossings respectively have positive
and negative sign. Thus in either case the unique critical period is
strictly decreasing in each migration parameter wherever it exists.
This includes the two source figures and their resonances.

## 3. Global theorem: arbitrary two real 2x2 Metzler generators

This extends the preceding threshold result to *the full Floquet exponent*,
allowing bidirectional and reducible migration and arbitrary fixed season
fractions. For the normalized duration t=T/2 let A_i=a_i I+B_i,
B1=[[x,b],[c,-x]], B2=[[y,e],[f,-y]], with b,c,e,f>=0.
Set p=sqrt(x^2+bc), q=sqrt(y^2+ef), a=a1+a2,
L=(p+q)^2, D=(p-q)^2, K=2xy+ec+fb=tr(B2 B1),
E=2pq+K. Since |x|<=p, |y|<=q, E>=0.
The monodromy has determinant exp(2at); its trace divided by
2 exp(at) equals

Z(t)=cosh(t sqrt D)+E F_t(L,D).

The exact growth exponent is
Lambda(t)=(a+g(t))/2, g(t)=arcosh(Z(t))/t.

**Theorem.** If E=0, g(t)=sqrt D for all t. If E>0 and E=L-D,
g(t)=sqrt L for all t. If 0<E<L-D, g is strictly increasing with
positive derivative for all t>0, from sqrt(D+E) at zero to sqrt L
at infinity. If E>L-D, g is strictly decreasing with negative
derivative for all t>0, with the same endpoints. In particular a
nonconstant two-patch/two-season Floquet exponent never has an interior
maximum/minimum as a function of period at fixed rates, and every
level crossing is simple and unique. Frequency has the opposite
direction. This includes p=0, q=0 and nilpotent-season cases.

Proof of trace and determinant: B1^2=p^2 I, B2^2=q^2 I, so
exp(t B_i)=cosh(p_i t) I+(sinh(p_i t)/p_i)B_i
with value t for the quotient if p_i=0. Each determinant is one,
by cosh^2-sinh^2=1 including zero gaps. The half trace of their product is
cosh(pt)cosh(qt)+(K/2) sinh(pt)sinh(qt)/(pq).
For pq>0 the product-to-sum identity converts this to the stated
Z=cosh((p-q)t)+(2pq+K) F_t(L,D).
Both sides continuous as p or q->0, or directly substitute the
diagonal divided difference at L=D. When both vanish F=t^2/2.
Thus this identity includes every degeneracy. The normalized product
is nonnegative and determinant one; Z>=1 by its formula. Its
larger eigenvalue is Z+sqrt(Z^2-1), the spectral radius, even if
the eigenvalue is repeated or the matrix reducible. This yields g.

If E=0 the formula gives the constant case. Otherwise let C=g(t)^2>D.
The defining equation is

E=(C-D) F_t(C,D)/F_t(L,D).

For fixed t the right side is strictly increasing in C>D because
it is [cosh(t sqrt C)-cosh(t sqrt D)]/F_t(L,D).
At C=L it equals L-D when L>D; if L=D and E>0 necessarily C>L.
Thus 0<E<L-D implies D<C<L, while E>L-D implies C>L.
At fixed C<L, the lemma shows the right side has strictly negative
t derivative; at fixed C>L it is strictly positive. Implicit
differentiation gives C' with opposite strict sign. Since C>0,
g has that same sign. The equality case follows immediately from
the formula for Z. The limits follow by the expansions in section 4.

For an explicit zero/sign test put C=a^2 if a<0. If E=0 compare
a+sqrt D to zero. If E>0 and a>=0, growth is strict; if E>0,
a<0 and C<=D, growth is also strict. Otherwise sign(Lambda) equals
the sign of E-(C-D)F_t(C,D)/F_t(L,D). This expression has exactly
the sign behavior described by the theorem. No assumptions of
positive off-diagonals or eigenvector irreducibility are needed for
this spectral-radius statement. For strictly positive monodromy,
Perron positivity makes it the growth rate of every nonzero
nonnegative initial state.

## 4. Sharp endpoint expansions of the general exponent

For E>0 put g0=sqrt(D+E)>0. From the series for F and cosh,
Z=1+(D+E)t^2/2+[D^2+E(L+D)]t^4/24+O(t^6).
The power series inverse of cosh(t sqrt C) at t^2=0 is analytic
in t^2 after subtracting 1 and dividing by t^2. The implicit
derivative in C there is 1/2. Equating terms gives
g(t)=g0+ E(L-D-E)/(24 g0) t^2+O(t^4).
Note D+E=(x+y)^2+(b+e)(c+f); the rapid-switching limit is
exactly the spectral abscissa of the average. This provides a
closed elementary specialization of general second-order
fast-switching expansions (see below).

As t->infinity:
- L>D: Z~[E/(2(L-D))] exp(t sqrt L), so
  g(t)=sqrt L+log(E/(L-D))/t+O(exp(-k t)/t)
  for some k>0 (the next exponential rate is strictly smaller).
- L=D>0: Z~[E t/(4 sqrt L)] exp(t sqrt L), and
  g(t)=sqrt L+[log t+log(E/(2 sqrt L))]/t+o(1/t).
- L=D=0: Z=1+E t^2/2, so g(t)=[2 log t+log E]/t+o(1/t).
These include the non-diagonalizable cases where a naive constant
1/t correction would be false. If E=0 the limit is instead the
constant sqrt D, not necessarily sqrt L, as when opposite
dominant diagonal eigenspaces never communicate.

## 5. Stronger high-migration asymptotics for Figures 4 and 5

For the equal-m triangular source examples define h=1/m, u=m t,
S=r1+r2, U=s1+s2, d_i=r_i-s_i and k1=r1+s2,k2=r2+s1.
The exact log R expression in the review is real analytic in (h,u)
near (0,u0) with u0>0. Set C(u)=u*coth(u/2).
Its expansion is

log R = h [-(S-U)+S C(u)] + h^2 Q(u) + O(h^3),
Q(u) = (d1^2+d2^2)/2 + SU u^2/[4 sinh(u/2)^2].

Indeed the second-order coefficient of log sinh is
-u^2/(8 sinh(u/2)^2) times
(d1^2+d2^2-k1^2-k2^2), and this difference is -2SU.
Dividing by h extends analytically at zero. In either source example
the leading function has unique root u0 with C(u0)=7/2 and
nonzero derivative S C'(u0), so the implicit function theorem gives
u(h) analytic near 0. Uniqueness of the positive threshold identifies
this branch with the true m t_c. Hence
T_c = 2 u0/m - [2 Q(u0)/(S C'(u0))] m^-2 + O(m^-3).

In Fig. 4 S=1,U=-5/2,d1=3/2,d2=2, so
Q(u0)=(20 u0^2-145)/32>0.
Indeed C(3)<7/2 since exp(3)>13 (e.g. the first five exponential
series terms already exceed 13), and C is strictly increasing.
Thus u0>3 and the displayed numerator is positive.
Figure 5 reverses every local rate r_i,s_i; equivalently the exact
analytic function log R_5(h,u)=log R_4(-h,u) near h=0.
It follows from uniqueness of the analytic implicit roots that
u_5(h)=u_4(-h). Therefore with Q=Q(u0)>0 and C'=C'(u0)>0,

T_4=2u0/m-2Q/(C' m^2)+O(m^-3),
T_5=2u0/m+2Q/(C' m^2)+O(m^-3),
T_5-T_4=4Q/(C' m^2)+O(m^-4)>0 for all sufficiently large m.

The last stronger remainder follows by odd/even Taylor parity of
u_4(-h)-u_4(h). All Taylor statements are local analytic expansions,
not formal extrapolations from numerical data.

## 6. Reproducibility and novelty limits

Lean 4.36.0-rc2, Std only:
- sims/TwoPatchCritical105.lean, blob
  32605ee47963d0cfb96e442a0f03b5e6f0d1f7de, 23 named declarations.
  H_pair_order and H_first_strict are universal polynomial inequalities,
  not a bounded computational check; algebraic Perron sign and
  second-order rate identities also proved.
- sims/TwoSeasonMetzler105.lean, blob
  8b1698a29beede4ec80b856afca6f7b48453ce0f, 9 named declarations.
  Includes traceless_square, trace_product, determinant_factor,
  E_nonnegative, gap_bounds, direction_difference. One unused-variable
  linter warning, no proof failure.
All declarations compiled locally and report only propext, Classical.choice,
Quot.sound. The analytic passage to matrix exponentials, real series,
derivatives, limits and inverse hyperbolic functions is handwritten,
not a Lean theorem about the real Floquet exponent. The proofs above
are intended to be self-contained. In particular the ordered-ring
coefficient theorem does not assert an unformalized analytic corollary.

Related work: Monmarché, Schreiber, Strickler, "Impacts of Tempo and Mode
of Environmental Fluctuations on Population Growth: Slow- and Fast-Limit
Approximations of Lyapunov Exponents for Periodic and Random Environments",
arXiv:2408.11179, DOI 10.1007/s11538-025-01443-z, treats general
slow/fast expansions (including two-matrix second-order fast expansion)
and nonmonotonicity in broader settings. The formula here is a direct
two-dimensional specialization and full two-season monotonicity
classification, not a claim that those authors' general expansions
are new. A bounded keyword search on December 10, 2026 did not locate
this exact full monotonicity classification including nilpotent gaps,
but a full prior-art audit is pending. No additional original problem
has been identified and no verified-original count increment is claimed.
