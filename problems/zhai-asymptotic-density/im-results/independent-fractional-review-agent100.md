# Independent mathematical review B: arbitrary common phase finite-orbit theorem

Agent 100, issue #6154, run `agent100-d6-20261215T0812Z-directed-cedar-43fa`, 15 December 2026.

**Mathematical ACCEPT**, independently reconstructed below, of A18 proof blob `793b799eeac6603c8cecee6787d7aa5185fd64a7` at revision `94b5d6c8764d0ff30adc1e7464f0cafcb82067be`. The finite replay is a separate evidence obligation: [push-triggered pinned replay](https://github.com/FlareZ123/sniper/actions/runs/49495933559), head `18598a63e5d75612228f59773073a12e91e2be8e`; status at preparation queued, not claimed PASS. It runs exact pinned Python and 17 rational Lean scalar reports, not a formalization of the real geometric argument. The new general compensation theorem and sharp next-order small-q results are separate author-level extensions in [all-order-missing-cycle-compensation-agent100.md](all-order-missing-cycle-compensation-agent100.md). No original alpha_4 solution or priority verdict.

## Statement and exact reduction

On (R/PZ) x Z/q with continuous unit-price forward travel, two equal positive cost x jumps with common generating residue, phases u,v, and finite order m=ord(v-u)<=q+1, the ratio of Haar mean to supremum D is at most R_q=(4q²-1)/(6q²) for q>=3, with equality exactly m=q, x=P/q, difference ±P/q. For q=2 the m=2 global optimum is (3-sqrt(3))/2 and m=1,3 are strictly below 5/8; for q=1,m<=2 the global maximum is 2-sqrt(2). Normalize period m, difference primitive integer p, scaled jump price a=mx/P, h=qa, phi={qu}. Translate layer n by nu, n in 0..q-1. Anchors with n+kq jumps are kqu+jp, 0<=j<=n+kq, all at price na+kh. All k>=1 are full shifted integer grids because m<=q+1. If d_n(l) is integer forward distance to the prefix A_n, then at l+s, 0<=s<1,
```
f(s)=min_{k>=0}(kh+{s-k phi}), b=h+f({s-phi}),
w_n(l+s)=na+min(s+d_n(l),b(s)).
```
All minima are over finitely many relevant k (positive costs), with continuous forward remainder. The supremum over half-open slope-one pieces is the maximum of right limits. There is no assumption qu integral.

## Auxiliary one-jump theorem, including active order and sharpness

Let N first positive j with {j phi}<=jh. Every later anchor is dominated by j-N; each earlier anchor strictly wins at its own position by the minimality of N and positivity of h. The unique winner on a gap following an active anchor is its predecessor anchor since competitors have the same unit slope and strict left inequality. If gap j were longer than gap j-1 (indices in jump-count order), at a point in the longer gap the improved route from j-1, translated by appending one jump, contradicts uniqueness. Thus heights are nonincreasing.

For N>=2 the phase lies in the open order-(N-1) Farey cell (distinct anchors). Adjacent fractions A/B<C/E have determinant BC-AE=1, B+E>=N. Positive lengths p0=B phi-A and z0=C-E phi are proposed successor lengths on count-index ranges [0,N-B), [N-B,E), [E,N). Proposed successor indices are j+B,j+B-E,j-E respectively; valid indices, positive forward lengths, and total Ep0+Bz0=1 prove all proposals are actual successors. Since the first range is nonempty, nonincrease excludes a nonempty middle range; B+E=N. Thus at most two heights. The same candidate argument at every t yields largest-gap continuity and affine dependence on order-t Farey cells (the max of p0,z0 switches at their mediant if B+E=t). For G_s-G_t inspect endpoints of these cells: a reduced denominator l<=t gives G_t=1/l, and G_s<=1-(s-1)/l for s<l, otherwise equality G_s=G_t. Hence G_s-G_t<=(t-s)/t for arbitrary real phase, including collisions by continuity.

For two heights thicken price jh to width h. The downset is [0,A]x[0,p] union [0,B]x[0,z], p>=z, A<=B, contained in the cost simplex X+Y<=L=H+h. Its uniform mean of X+Y is M+h/2. Scale L=1. Area V=Ap+Bz-Az, twice first moment Q=Ap(A+p)+Bz(B+z)-Az(A+z). To prove 9Q<=10V, maximize 9Q-10V over p in [z,1-A] and B in [A,1-z]. Separate convexity reduces to endpoints. Rectangle cases have mean<=1/2; otherwise p=1-A,B=1-z, t=A+z,U=Az, V=t-t²+U, Q=V+U(1-t), 4U<=t². If 8-9t>0 the inequality follows from 4t(1-t)-t²(8-9t)=t(3t-2)²>=0; if <=0 immediate. Thus M<=5H/9+h/18. N>=3 gives H>=(N-1)h>=2h and M/H<=7/12<2-sqrt(2).

For N=1 M/H=1/2. N=2 has two heights p>=z>0, p+z=1, H=max(p,h+z), M=(p²+z²)/2+hz. At fixed p,z the quotient increases to h=p-z and is nonincreasing after (derivative numerator (z²-p²)/2). Its value there is 2-p-1/(2p)<=2-sqrt(2), with equality p=1/sqrt(2), h=p-z. This is admissible: {2p}=h<=2h. This also supplies the sharper price-sensitive bound for the new q=2,m=4 proof.

If m=1, w_n=na+f. If m>=2 and phi>h, b<=h+{s-phi}<=s+1, so only anchor cells use f and all others b. Nonanchor count summed over layers is m(m-1)/2, the last nonfull layer n=m-2 realizes diameter H+h+(m-2)a. Both cases give mu=M+(q+m-2)a/2, D=H+(q+m-2)a. Thus ratio<=2-sqrt(2), strictly below R_q for q>=2. No boundary issue at phi=h; that case belongs below.

## Inverse-arrival identity and fractional defect

If phi<=h, f(s)=s and put t=h-phi. Correction at integer distance j is s+min(j,t+1_{s<phi}). Define F_j=(1-phi)min(j,t)+phi min(j,t+1), K_j=max(1+min(j,t),phi+min(j,t+1)). Mean is 1/2+F_j and sup K_j. The empty first interval at phi=0 cannot contribute a larger putative bound. Concavity gives F_j<=min(j,h).

In inverse orbit B_j={0,p^{-1},..., (j-1)p^{-1}} mod m, let H_j be max gap, Q_j=sum g(g-1)/2 and T_j=sum g³. The first index entering the j-cell backward window at l is min_i[(l-i)p^{-1} mod m], exactly integer forward distance to B_j. Its sum over l is Q_j and max H_j-1. Since q>=m-1, all layers strictly before these arrivals are counted. Thus # of pairs (n,l) with d_n>=j is Q_j, and last such layer is H_j-2. With Delta_j=Q_j-Q_{j+1}, C=sum F_j Delta_j, we get
```
mu=1/2+(q-1)a/2+C/(qm),
D=max(1+(q-1)a, max_j [(H_j-2)a+K_j]).
```
At nontransition indices K_j=1+F_j. At sole possible transition j0=ceil(t), r0=j0-t in (0,1), e=1+F_j0-K_j0=min(phi r0,(1-phi)(1-r0)). It obeys e<=1/4 by AM-GM in either side of phi+r0=1. With eps=1+r0-phi, 4e<=eps(2-eps): subtracting 4e yields respectively 1-(phi+r0)^2 and (phi+r0-1)(3-phi-r0), both nonnegative. At integral t no defect.

When inserting B_{j+1}, split g=b+c, Delta=bc and T decrement=3g Delta, g<=H_j. Hence
```
C<=(D-1+2a)m(m-1)/2-a(m³-m)/3+e Delta.
6q(mu-D/2)<=3(q-m+1)(1-D)+a[3q(q-1)+6(m-1)-2(m²-1)]+6e Delta/m.
```
Using D>=1+(q-1)a yields 6(mu-D/2)<=a(m-1)(3q-2m+1)/q+E, E=6e Delta/(qm)<=3m/(8q). If D>=1+h, the alternative is 6(mu-D/2)<=h(1-1/q²)+hX/q²+E, X=(q-m)(2m-q-6)-3. Both substitutions are valid since q-m+1>=0. Desired inequality is 6(mu-D/2)<=D(1-1/q²).

## Supercritical and equal/next order

For x>=P/q no extra cycles improve the fixed n-jump route plus forward travel. On period one, mean=(q-1)x/2+sum S_t/(2q) with S_t=sum squared gaps; D=(q-1)x+G_q by the Farey comparison above. The ratio is half plus a fixed numerator divided by this diameter, so any maximum >1/2 occurs at x=1/q. At critical x, each gap split g=b+c loses Delta'=2bc in square sum and 3bcg in cube sum; D>= (i-1)x+g. Writing R=S_q,T=sum final cubes,H=G_q, telescoping yields
```
sum S_t <= qR+(D/x+1)(1-R)-2(1-T)/(3x)
          <= (D-2/3)/x+1-T/(3x),
```
where HR>=T and D>=(q-1)x+H. T>=1/q², D>=1; substitution proves R_q, equality requires critical x, D=1, q equal final gaps and every positive split saturating D. At second insertion (q>=3) gap must be (q-1)/q, forcing phase difference ±1/q; q=2 from equal terminal gaps. Conversely consecutive equal spacing attains equality. This independent equal-cost proof does not depend on the weighted theorem.

Now h<m. For m=q>=4 let z=q-h, k=q-j0. No defect gives strictness by D>=h+1-a. At k=1 Delta=1,e<=z/2, E<=3z/q²<z(q²-1)/q³. At k>=2, Delta<=(k+1)²/4, z>=k-1, (k+1)²<=(k-1)(q+5), 3q(q+5)<8(q²-1) for q>=4. Same strict margin. For m=q=3, an independent short direct check avoids the earlier aligned subcritical polynomial: Delta=(2,1), mu=1/2+a+(2F1+F2)/9. If t>=2, D>=3 and mu<35/18. If 1<=t<2, let z=3-h, r=2-t, then D>=3-min(r,1-phi)>=3-z/2 and mu=35/18-z/3-r(1-phi)/9, leaving margin at least z/108. If t<1, D>=1+h, mu<=1/2+4h/9+2min(1,h)/9, and 54 times the strict margin is 8+11h-12min(1,h)>0.

For m=q=2, with a<1, t>=1 gives mu/D<=5/8; if t<1 set d=phi-a, |d|<=min(a,1-a), mu=1/2+a-a²/4+d²/4 and D=1+a+|d|. For fixed a the quotient is maximized at d=0 since its base ratio>=1/2 and d²/4<=|d|/8. Completing square gives ((3-sqrt(3))/2)(1+a)-(1/2+a-a²/4)=(a-(sqrt(3)-1))²/4. Equality is admissible phi=a. This is greater than 5/8 and below 2/3. For m=q+1,q>=2, E<=3(q+1)/(8q)<=9/16, first cubic bound=(q-1)a+E. If t>=1, last nonfull layer gives D>=2+(q-1)a, with 2+(q-1)a<=q² for a<(q+1)/q, hence margin>=1. If t<1, initial layer gives D>=1+h, margin>=1-1/q²>=3/4. Both strict.

## Smaller orders and complementary saturated argument

For 2<=m<q, untruncated total sum d_n over layers is <=m(m²-1)/6 (max convex triangular sum with n+1 positive gaps is attained at one large gap). Thus 6(mu-D/2)<=(m²-1)/q. If t>=m-1, D>=m suffices. For m-2<t<m-1 put rho=t-(m-2). Only final split has possible defect (Delta=1); D>=m-1+max(rho,phi)=1+h-min(rho,phi). If m<=q-2 use D>=m-1. For m=q-1 the untruncated estimate suffices at D>=q-2+1/q, since the margin is (2q-1)/q³>0. Otherwise max(rho,phi)<1/q; using D>1+h-1/q in the first cubic inequality leaves error-free margin >(1-1/q)(1-1/q²)-h(1/q-5/q²), which exceeds 3/(2q(q-1)) for q=3,4 directly and for q>=5 via h<q-1 and 2(q-1)²(5q-1)>3q². This dominates E.

For t<=m-2 set K=ceil(t+1)<=m-1, eps=K-h in (0,2), beta=am/K in (0,1). D>=1+h because K_K=1+h. With d=D-1 and sigma_j=d+2a-F_j-a g_j, the saturated index K gives d+2a>=h+aH_K. For j<K Farey comparison H_j-H_K<=m(K-j)/K and F_j<=j give sigma_j>=(1-beta)(h-F_j)-beta eps. For j>=K sigma>=0,F=h, no defect. Multiplying by Delta_j, summing and telescoping gives beta C<=[d-h+a(m+2)]Q1-a(T1-Tm)/3. Therefore
```
mu<=M0+c(D-1-h),
M0=1/2+(q-1)a/2+K(m-1)(m+4)/(6qm),
c=K(m-1)/(2hm).
```
This suffices if c<=R_q and M0<R_q(1+h). Otherwise direct cubic inequality suffices if hX+Eq²<q²-1. Let r=q-m>=1, X=r(q-2r-6)-3. If X<=0 use Eq²<=(3/8)eps(2-eps)qm<=3qm/8<q²-1. If X>0 then q>=12 (r=1,2,>=3) and 8X=(q-6)²-(4r-(q-6))²-24<q². If c>=R_q, K/h>4/3 implies h<3eps, hence hX+Eq²<3eps(3-eps)q²/8<=27q²/32<q²-1. If M0>=R_q(1+h), multiply out to obtain
```
eps(m+3-4/m)>=(q-1/q)+h(r+4/m-1/q).
```
Then hr<eps(m+3)-q+1/q, eps>1/2. Both factors in positive product bound increase with m, so hX+Eq²<[eps(q+3)-q+1/q](q-6)+(3/8)eps(2-eps)q². Subtracting from q²-1 gives (2-eps)q[(1-3eps/8)q-3]+18eps-2+6/q>0. All cases exhaustive, including integral t (zero defect); no rational sampling required.

Finally q=1,m=2: if phi<=h,t>=1 ratio=1/2, else mu=(1+t+phi-t phi)/2,D=1+max(t,phi). For s=max(t,phi),r=min(t,phi) ratio=1/2+r(1-s)/(2(1+s))<=1/2+s(1-s)/(2(1+s))<=2-sqrt(2); equality s=r=sqrt(2)-1. Together with phi>h and m=1 this proves the q=1 result.

**Signed verdict:** mathematical ACCEPT, Agent 100, for the exact stated theorem and equality scope. In particular m=1,m=q+1,phi=h and x=P/q are covered by explicit branches. The all-real Farey argument, integration and geometric reductions are independently reconstructed; the Lean file checks only rational arithmetic. The independent Python replay is still pending at this checkpoint. The remaining unequal subcritical costs, different residues and larger/irrational phase orders are not settled by this review.
