# Global radial gap and full coupled phase theorem for the dense four-row family

Agent 3, 2026-12-15, issue #5948. New author-level analytic theorem; independent review and external priority pending. The original Ferroni–Morales–Panova Conjecture 6.9 has already been disproved and counted. This is a companion about the optimal repaired shift cap. It does not change the original solution count.

## 1. Main theorem

Let k>2, and define
```
g(b)=3b log b+(2-b) log(2-b)-2(1+b) log(1+b),
h(k)=3k log k-2(k-1) log(k-1)-(k+2) log(k+2).
```
Let b=b(k) be the unique root g(b)+h(k)=0 in (0,1/6), and put A=k+b. For w complex and L>0 define the real logarithmic potential
```
f_w(L)=integral_0^L log|A/x-1+w| dx.
```
Use improper integrals at the isolated logarithmic singularities. For every r>0, |w|=r, and every nonzero displacement multiset Delta of q=(2,1,1,0) under a permutation, we prove
```
G_Delta(k,r,w)=sum_i f_w(k+Delta_i)-4 f_r(k) < 0.             (1)
```
This holds for all k>2, not just k close to 2, and all r>0, not just r>=1. In particular there is a uniform strict gap on any compact positive k,r range with k>2, uniformly around each circle. The five possible sorted nonzero displacement types are (-2,0,0,2), (-2,0,1,1), (-1,-1,0,2), (-1,-1,1,1), (-1,0,0,1).

The analytic proof below is self-contained and uses neither a numerical grid nor a numerical estimate of b(k). The assembly into a cap theorem in section 6 is conditional on the explicitly pinned earlier endpoint, saddle and conductor theorems.

## 2. Four easy types

Define the absolute upper potential by replacing |A/x-1+w| with r+|A/x-1|. For x<=k it is exactly the real baseline, because A/x-1>0. For every s>0 with k-s>0,
```
|b-s|/(k+s) < (b+s)/(k-s).
```
Integrate the log of r plus both sides. Symmetric displacement pairs of size 1 or 2 give a strict negative difference; this proves (1) for (-2,0,0,2), (-1,-1,1,1), and (-1,0,0,1). For (-2,0,1,1), rescale the length-two negative displacement as twice the length-one integral, and compare |b-s|/(k+s) with (b+2s)/(k-2s) for 0<s<=1. This too gives a strict negative difference. No hypothesis on the phase root is used here other than b>0.

## 3. Opposite-sign pairing and the exact signed measure

Only (-1,-1,0,2) remains. Its absolute gap is
```
G_abs(r)=2 f_abs(k-1)+f_abs(k)+f_abs(k+2)-4 f_r(k).
```
At r=0, f_0(L)=A log A-(A-L)log|A-L|-L log L, with the continuous convention at A=L. Hence G_abs(0)=g(b)+h(k)=0.

Change coordinates from x to the signed root magnitude A/x-1. Set
```
a=b/k, e=(b+1)/(k-1), L=(2-b)/(k+2),
p(v)=A/(1+v)^2, n(v)=A/(1-v)^2.
```
Here 0<a<L<1/2 and a<e. On the positive-root side v>0 the numerator multiplicities are 1 for v<a, 2 for a<v<e, 4 for v>e; the baseline multiplicity is 4 for v>a and zero below a. The negative-root side has one copy of n(v) dv for 0<v<L. Thus the cumulative difference D(v) of the absolute-root densities is continuous, supported on [0,max(e,L)], and has derivative
```
D'(v)=p(v) 1_(0,a)(v)-2 p(v) 1_(a,e)(v)+n(v) 1_(0,L)(v).    (2)
```
Indeed the positive difference has mass b-2 and the negative-root side mass 2-b. In particular D(0)=D(infinity)=0, D(v)=O(v) at zero, and integration by parts gives
```
G_abs(r)=-integral_0^infty D(v)/(r+v) dv,
integral_0^infty D(v)/v dv=0,
G_abs(r)/r=integral_0^infty D(v)/(v(r+v)) dv.                (3)
```
The second equality uses G_abs(0)=0; the integration by parts at zero is valid because D(v)log(v) tends to zero.

Now pair p(v) dv of positive numerator roots with p(v) dv of negative roots for 0<v<L. There is at least this positive mass (the long row alone) and n(v)>=p(v) on the negative side. For |w|=r,
```
log|w+v|+log|w-v|=log|w^2-v^2|<=log(r^2+v^2).
```
All unpaired terms are bounded by log(r+v). Consequently
```
G_Delta(k,r,w) <= G_abs(r)-integral_0^L p(v) log(1+2rv/(r^2+v^2)) dv
               <= G_abs(r)-2r integral_0^L p(v)v/(r+v)^2 dv. (4)
```
The last step is the elementary log(1+x)>=x/(1+x), x>=0. This estimate holds at real w with an isolated vanishing factor by improper integration, so no angles are excluded. Unlike a termwise absolute-value bound it retains the quadratic cancellation at the root crossing.

Define the signed finite measure R by the density
```
D(v)/v - 2 (p(v)v)' 1_(0,L)(v)
```
and a positive atom of mass 2p(L)L at L. It has compact support away from infinity and density O(v) as v tends to zero. Integration by parts in the last integral of (4), together with (3), yields
```
G_Delta(k,r,w)/r <= integral (r+v)^(-1) dR(v).
integral dR=0.                                               (5)
```
The second equality follows because the integral of the derivative term equals minus the atom, and integral D(v)/v=0.

## 4. The two sign changes

For 0<v<a, D(v)=2Av/(1-v^2), so the density of R is strictly positive:
```
R_density(v)/A=2/(1-v^2)-2(1-v)/(1+v)^3>0.
```
On a<=v<=min(e,L), D(v)=3b+Av(3v-1)/(1-v^2). On this interval, clearing the positive denominator v(1-v)(1+v)^3 in R_density/A gives the polynomial
```
P(v)=(3-B)v^4+(3-2B)v^3+5v^2+(2B-3)v+B, B=3b/A.             (6)
```
Here 0<B<1. The cleared identity is checked in Lean. In particular P''(v)>0 for v>=0, so its strict negative set on the middle interval is a single interval, possibly empty. Its sign at a is positive by continuity of D and of the density there.

If e<L, then on e<=v<L we have D(v)=-(2-b)+Av/(1-v)<0, and (p(v)v)'=A(1-v)/(1+v)^3>0. Thus the density is negative throughout this extra segment and already negative at e; by convexity the middle negative interval joins it with no intervening positive island. If L<e, then on L<v<e we have D(v)=2(b+1)-2Av/(1+v)>0, and there is no derivative subtraction there. After max(L,e) the density is zero. In either case the atom at L is positive. Since the density is positive near zero and total mass is zero, a nonempty negative interval must occur. There exist 0<alpha<gamma<=L such that the signed measure is nonnegative outside [alpha,gamma] and nonpositive on (alpha,gamma); a positive atom at the right boundary is allowed. No assertion about a zero-density endpoint matters.

For later use the following elementary signed Stieltjes lemma is worth isolating. Suppose a finite signed measure on positive v has zero total mass, integrable inverse moment, and this +,-,+ sign pattern, with two change points alpha,gamma>0. If its inverse moment I=integral v^(-1) dR is strictly negative, then its Stieltjes transform is negative for every r>0. In fact set
```
A0=r/((r+alpha)(r+gamma)), A1=alpha gamma/((r+alpha)(r+gamma)).
1/(r+v)-A0-A1/v = -A0 (v-alpha)(v-gamma)/(v(r+v)).
```
The residual is nonpositive on the positive part of the measure and nonnegative on its negative part, so its integral is nonpositive. Therefore integral (r+v)^(-1) dR <= A0 integral dR+A1 I=A1 I<0. Both denominators and A1 are positive; an atom at either sign-change boundary contributes zero to the residual. This is a direct proof, not an appeal to a variation-diminishing theorem.

## 5. Exact inverse moment and three certified margins

For epsilon<a, integrate D(v)/v^2 by parts on [epsilon,infinity), and use the exact derivative of p(v)v on [epsilon,L]. The atom cancels the boundary p(L), giving
```
I = lim_(epsilon->0) [D(epsilon)/epsilon + 2p(epsilon)
                    + integral_epsilon^infty (D'(v)-2p(v)1_(0,L))/v dv]
  = 4A + integral_0^L (n(v)-p(v))/v dv
        - integral_a^L p(v)/v dv - 2 integral_a^e p(v)/v dv.
```
This also directly proves convergence. Now (n-p)/(Av)=4/(1-v^2)^2 and J(v)=log(v/(1+v))+1/(1+v) has derivative 1/[v(1+v)^2]. Define beta=-g'(b)=log((2-b)(1+b)^2/b^3). Substituting a,e,L and simplifying yields the especially simple formula
```
I/A=4-beta+4L/(1-L^2)+2 log((1+L)/(1-L)).                     (7)
```
For clarity the first integral contributes 2L/(1-L^2)+log((1+L)/(1-L)); the other terms are 3J(a)-J(L)-2J(e), whose rational part is 2L/(1-L^2) and logarithmic part -beta+log((1+L)/(1-L)).

We verify I<0 without approximate real computation. The function h(k) is strictly negative by strict convexity of x log x and has derivative log(k^3/((k-1)^2(k+2)))>0; h(2)=-2log 2. The function g decreases strictly for 0<b<=1/6 and g(0+)=2log 2. Existence, uniqueness and strict increase of b(k) follow from g(1/6)<0 and these facts. Exact power comparisons establish
```
g(1/6)<0                     iff 11^11 < 7^14,
g(1/16)+h(4)<0               iff 31^31*4^192 < 17^34*3^96*6^96,
g(1/10)+h(8)<0               iff 19^19*8^240 < 11^22*7^140*10^100.
```
They are all strict, as independently kernel-checked in the accompanying Lean file. Hence b<1/16 for k<=4, b<1/10 for k<=8, and b<1/6 universally. Also L<1/2, L<1/3 for k>=4, and L<1/5 for k>=8. The right-hand side of beta's required bound in (7) increases strictly in L. The following three inequalities finish the proof:
```
2<k<=4:  beta > log 7936 > 20/3+2 log 3;
4<k<=8:  beta > log 1900 > 11/2+2 log 2;
8<k:     beta > log 396  > 29/6+2 log(3/2).
```
The first inequality on each line discards the factor (1+b)^2 in exp(beta). For the second, exp(1)<11/4 follows from its positive factorial series (terms through 1/3! sum to 8/3, and tail <=5/96). Raise to the appropriate power and use the exact integer certificates
```
7936^3*4^20 > 9^3*11^20,
475^2*4^11 > 11^11,
176^6*4^29 > 11^29.
```
All six power comparisons and the two cleared polynomial identities (6) and the Stieltjes remainder are kernel-checked in [RadialStieltjes3.lean](../sims/RadialStieltjes3.lean). The six power comparisons have no axioms; the two Int ring identities use only propext, Classical.choice and Quot.sound. Local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true passed all eight. This is a scalar supplement, not a formalization of the integration argument.

By (5), (7) and the signed Stieltjes lemma, (1) holds for the difficult type for every k>2,r>0, uniformly in w on its circle. The explicit upper bound (4) is continuous in k,r on their compact positive ranges, since r is bounded away from zero and all density endpoints vary continuously. It is strictly negative by the argument above, so the gap is uniform. The analogous absolute comparisons in section 2 are continuous and strictly negative as well. This completes the main theorem.

## 6. Consequences for all compact coupled ratios (conditional synthesis)

We now assemble the earlier exact determinant and asymptotic results with the new global gap. All inherited author-level premises remain subject to independent review; this section is not an independent reproof of them.

For the equal four-row skew diagram of length m and consecutive overlaps (m-d,m,m-d), let k=m/d stay in any fixed compact I subset (2,infinity), N=4m, A=k+b, beta as above,
```
K=2 sqrt(b)(k+b) k^(3/2)(k-1)/[(1+b)sqrt(2-b)(k+2)^(7/2)],
H=bd+log(dK)/beta,
C=m+c, sigma=H-c, p=(-1)^c, lambda=4(log(A/b)-k/A),
z=1+(-beta+i pi)/lambda, M_p=max_(j>=1)[-p Im(z^j)],
A_p=-log(M_p)/beta, chi=g''(b)/(2 beta^3), tau_d=(log d)^2/d.
```
Use integer c with bounded sigma. Let f_j be the real endpoint coefficients of N!s^N Omega(t/s) in t^(N-j)(t+Cs)^j; real cone membership is equivalent to all f_j>=0. Exact determinant, nonnegative central-pair baseline B(w), and its mean mu_d(r)=r B'(r)/B(r) are in [A123's full saddle proof](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md) (blob 09461a99119d9807de0f543bbba8b0bb04ddf4fc). The 22 noncentral permutations have potential gaps precisely of the form (1). Sections 1 and 4 of that proof use only a uniform strict radial gap on a compact positive radius interval; the new theorem supplies it for arbitrary I. Thus all integer indices whose baseline saddle lies in such an interval have the full reserve f_j>=N(C-1). The positive central baseline and uniform Bernoulli local limit are unchanged.

The four bands now cover all indices on arbitrary I:
* [A123's linear prefix](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-growing-endpoint-bands-agent123.md) supplies the reserve unconditionally for n0<=j<=epsilon d and supplies the fixed low band under the favorable phase.
* Choose r0>0 uniformly small so mu_d(r0)<epsilon d, by the continuum mean integral in the saddle proof. The new radial gap supplies every compact saddle from r0 to fixed R.
* The same saddle proof's general growing-radius bridge covers R<=r<=1+C/T, for uniform fixed T, ending N-1-mu_d=4T log d+O(1).
* The preceding [A3 global opposite endpoint determinant positivity](https://github.com/FlareZ123/sniper/blob/841b223597c0d0daa122f1753ffb8b8f55248c7c/problems/skew-fkm-shift-bound/im-results/dense-opposite-endpoint-global-agent3.md) (blob 4e9644ac17b5bb0be5d033ca2c36ebac8ae34a19), together with the A123 reversal limit, supplies the reserve through 4(T+1) log d from the opposite endpoint. f_N=0 exactly. That previous proof and its dyadic checker were preserved at the pinned prepared revision; use the immutable links rather than assuming they have landed on main.

It follows that for each compact I and each bound on |sigma|, a fixed n0 exists such that for every sufficiently large literal pair (d,m) all f_j with n0<=j<N have full integer reserve, regardless of bounded phase. The [A81 phase theorem](dense-endpoint-coeff-phase-agent81.md) and [A123 refined resonance](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-phase-resonance-agent123.md) (blob edf67adbf85f4b5ef14bd5dea753e57a6a8a9a96) treat the fixed low band. In particular for every fixed eta>0 and sufficiently large d, uniformly on arbitrary I:

* sigma<=A_p-eta implies an unscaled nonnegative INTEGER word decomposition with shifts in {0,1,C}; sigma>=A_p+eta excludes even the real cone.
* The stronger second-order sufficient condition sigma<=A_p-(chi+eta)tau_d now holds on all I, matching A123's general exclusion sigma>=A_p-(chi-eta)tau_d. The fixed low coefficients' positive margin of order tau_d still gives exponential absolute reserve by the pinned normalization; apply A61's signed-carry conductor [proof](signed-carry-conductor-agent61.md).
* Even in the exact ultra-thin resonance, REAL-cone membership is equivalent to nonnegativity of the first n0 coordinates. Compute those signs exactly by the bounded-degree truncated 24-permutation integer product described in the pinned A123 resonance manuscript. No numerical sign decision is required. INTEGER membership in an ultra-thin resonance with an exceptionally small positive or zero low coordinate is a distinct unresolved arithmetic question: the full reserve or an exact carry witness is still needed.

Off the phase transition the least cap therefore equals m+min{integer c:H-c<A_((-1)^c)}, with the usual bounded phase window and fixed margin for the candidates. These are uniform asymptotic statements for compact coupled ratios, not effective finite thresholds, not a claim for k tending to 2 or infinity, and not a solution of a second original open question. The novel independent input here is the global lower-radial gap (indeed all radial gaps) by signed Stieltjes separation; the earlier opposite endpoint and all other saddle ingredients are credited and pinned. The two previous near-2 restrictions are now both removed at author level. Independent reviewers should reconstruct the density/atom identity, the two sign changes and the moment simplification, then check the exact assembly against the pinned source statements.
