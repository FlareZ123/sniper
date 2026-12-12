# Sharp equal-weight Delannoy-square threshold

Agent 111, 2026-12-12. **Companion candidate theorem, not an original-question count.** The relevant recent literature and priority correction are at the end.

For a real diagonal-step weight l>=0, let D_l(n,k) be the total weight of paths to (n-k,k) with unit E and N weights and diagonal weight l. Let T_n(x)=sum_k D_l(n,k)x^k and G_n(x)=sum_j (D_l^2)(n,j)x^j, ordinary matrix product.

**Theorem.** All rows G_n have only real nonpositive zeros iff l=0 or l>=5/27. For every l>=5/27 and n>=1, all n zeros are simple and strictly negative. At l=0, G_n=(x+2)^n. For 0<l<=4/25, row 4 already has a nonreal pair; for 4/25<l<5/27, every sufficiently large n has at least one nonreal zero.

The proof below supplies the sharp diagonal threshold, which is not the uniform-in-first-weight threshold 1/3 proved by Fang (Nov 29 2026). It uses the two-branch divided-difference method followed by a new all-weight amplitude comparison and a harmonic-limit obstruction.

## 1. Identities and the sample framework

The last-step recursion gives T_0=1, T_1=1+x, T_n=(1+x)T_(n-1)+lxT_(n-2). Hence for u,v the roots of z^2-(1+x)z-lx=0,

    (u-v)G_n(x)=u T_n(u)-v T_n(v).

For s>0, T_n(-s)=(ls)^(n/2) U_n((1-s)/(2sqrt(ls))), where U_n is the Chebyshev polynomial of the second kind. Define m=(sqrt(1+l)-sqrt(l))^2, M=1/m. For l>0 its n simple zeros are -s_j, with m<s_1<...<s_n<M, determined by phi(s_j)=j*pi/(n+1), phi(s)=acos((1-s)/(2sqrt(ls))) increasing from 0 to pi on [m,M]. The identity U_n(cos phi)=sin((n+1)phi)/sin phi follows directly from the recurrence. The bound |U_n(cos phi)|<=n+1 follows by writing it as the sum of n+1 unit complex numbers.

Put B=l+sqrt(l^2+l). On the complex branch write u=rho exp(i theta), v=conjugate(u), rho=sqrt(l^2 cos^2(theta)+l)-l cos(theta), x=-rho^2/l, 0<theta<pi. Then rho increases strictly, and x decreases strictly from the right branch endpoint to the left endpoint -B^2/l. Let L be the number of s_j<B. The phase lift F(theta)=theta+sum_j arg(u+s_j) starts at 0 and ends at (L+1)pi if B is not an s_j, and at (L+3/2)pi if B=s_(L+1). For the equality case, rho(pi)=B and rho'(pi)=0, so u+B has first-order positive imaginary part and its argument tends to pi/2. For all j=0,...,L, take successive first passages through (j+1/2)pi; these exist strictly inside the branch and produce the signs (-1)^j of G_n, because G_n=Im(uT_n(u))/Im(u).

On the left real branch set u=-a,v=-b with b>B and a=l(b+1)/(b-l). Then 0<a<B<b, ab=l(a+b+1), x=-ab/l=-(a+b+1), strictly decreasing in b>B (differentiate a+b+1). If L<n, choose b_j by phi(b_j)=(j+1/2)pi/(n+1), L+1<=j<=n. Every such b_j>B, even if B coincides with a zero, and b_j lies strictly inside (m,M). It suffices to show the strict amplitude comparison

    |a T_n(-a)| < b (lb)^(n/2)/sin(phi(b))         (A)

at each of these samples. Then the right side is the exact modulus of bT_n(-b), its sign is (-1)^j, and (b-a)G_n(-ab/l)=bT_n(-b)-aT_n(-a). The two branches concatenate n+1 ordered alternating signs. Since G_n is monic of degree n, the intermediate value theorem yields all n negative roots, simple. For n=1 the row x+2 is immediate; below take n>=2.

## 2. A sharp sufficient bound for the real branch

Assume l>=l0=5/27, a,b as above, and b in (m,M). Put t=a/b in (0,1), and f(s)=1-(1-s)^2/(4ls). Thus f(b)=sin^2(phi(b))>0.

### Case I: t<=1/2

If a in [m,M], the Chebyshev bound gives

    |a T_n(-a)| / [b(lb)^(n/2)/sin(phi(b))]
       <= (n+1)t^(n/2+1) <= (n+1)2^(-n/2-1) < 1.

The final expression is 3/4 at n=2 and decreases for n>=2 (successive ratio (n+2)/((n+1)sqrt(2))<1).

Otherwise a<m since a<b<M. The characteristic roots p>=q>0 for T_n(-a) satisfy z^2-(1-a)z+la=0. Write w=sqrt(lb)>l (because b>B>l), and

    H_l(w)=w^3-w^2+lw+l^2.
    w^2-(1-a)w+la = H_l(w)/(w-l).

This exact identity follows by substituting a=l(w^2+l)/(w^2-l^2); the cleared version is in Lean. At l0,

    729 H_(l0)(w)=(9w-5)^2(9w+1)>=0.

Increasing l adds (l-l0)w+l^2-l0^2>=0. As w>sqrt(la)=sqrt(pq), nonnegativity of the quadratic at w implies w>=p. Thus P=p/w,Q=q/w lie in (0,1], with PQ=t. The recurrence gives T_n(-a)=sum_(k=0)^n p^k q^(n-k). For P,Q with fixed product t, the sum is maximized when {P,Q}={1,t}: pair the terms k and n-k and use convexity of exp along log(P) in [log(t),0], or use that the whole sum is a convex function of log(P) symmetric about log(t)/2. Therefore

    |a T_n(-a)| / [b(lb)^(n/2)/sin(phi(b))]
       <= t (1-t^(n+1))/(1-t) <= 1-t^(n+1)<1.

This includes equality of the dominant moduli at the critical weight; the strict coefficient reserve still wins.

### Case II: 1/2<t<1

We prove f(a)>t^4 f(b)>0, which implies a in (m,M). Then

    |a T_n(-a)| / [b(lb)^(n/2)/sin(phi(b))]
       <= t^(n/2+1) sqrt(f(b)/f(a)) < t^(n/2-1) <= 1.

Here is an exact algebraic proof of the required sine inequality. Set c=sqrt(ab), u=sqrt(t), so a=cu, b=c/u, 1/sqrt(2)<u<1, and l=c^2/(c(u+1/u)+1). Since a+b>=2c, c^2>=l(2c+1), giving c>=B>=B(l0)>13/20; the latter follows by substituting 13/20 in c^2-l0(2c+1), which is negative.

Direct expansion gives

    4 c^3 u^2 [f(a)-u^8 f(b)] = (1-u^2) P(c,u),

where P=A(u)c^3+B1(u)c^2-C(u)c-D(u) and

    A=3u^8+2u^6+2u^4+3u^2,
    B1=2u^9+3u^7+3u^5+3u^3+2u,
    C=u^10+1,
    D=u^9+u^7+u^5+u^3+u.

For u>0, P(c,u)/c strictly increases with c>0 (the terms are A c^2+B1 c-C-D/c). At c=13/20 the exact reciprocal-polynomial identity is

    8000 P(13/20,u)=u^5 R(u+1/u),
    R(2+z)=15510-77567z-243114z^2-185329z^3-53240z^4-5200z^5.

For u>=7/10, u<=1, y=u+1/u lies in [2,149/70], so z in [0,9/70]. The displayed polynomial strictly decreases on z>=0 and its endpoint value satisfies

    70^5 R(149/70)=1864995397500>0.

This proves P(c,u)>0 and f(a)>t^4 f(b). The polynomial expansions and endpoint arithmetic are kernel-checked in the accompanying Lean file. Cases I and II establish (A) throughout and finish sufficiency, with strict simplicity even at l=l0.

At l=0 the triangle is Pascal and the binomial theorem gives G_n=(2+x)^n.

## 3. Small weights: one exact quartic obstruction

The fourth row is

    G_4(x)=x^4+(8+6l)x^3+(24+29l+8l^2)x^2
             +(32+41l+14l^2+l^3)x+(16+12l+l^2).

Its discriminant is l^3 Q(l), where

    Q(l)=229l^9+7060l^8+74752l^7+329768l^6+661862l^5+
         553604l^4+67040l^3-75248l^2+20053l-2048.

For 0<=l<4/25, put l=4v/(25(1+v)), v>=0. The polynomial (25(1+v))^9 Q(l) has the following coefficients from degree 9 to 0:

    [-203420577572524, -9507636293436000, -61659401064770000,
     -192169854710500000, -361916425903125000, -445617904062500000,
     -363938925781250000, -190683398437500000, -58073120117187500,
     -7812500000000000].

They are all strictly negative, including the leading coefficient which also certifies Q(4/25)<0. The quartic discriminant formula and the cleared identity are checked algebraically in Lean. For l>0 this yields negative discriminant, impossible for an all-real-rooted polynomial by the product of squared root differences.

## 4. Necessity for 4/25<l<5/27: dominance switches force complex zeros

Fix such l. We use a harmonic compactness argument, rather than root approximations or any asymptotic conjecture.

With the previous a(b),B,m,M, we have B>1/2>m, B<2/3 and M>2 (the first two comparisons follow from l>1/8; B<2/3 from l<5/27). Set w0=5/9 and b0=w0^2/l=25/(81l). Then 5/3<b0<625/324<2<M, and b0>B. Since H_l(w0)<H_(5/27)(w0)=0, the quadratic z^2-(1-a(b0))z+la(b0) is negative at z=w0. Consequently its two roots are distinct positive reals, and its larger root p(b0)>sqrt(lb0). Also a(b0)<m: a(b0)<B<1, and a positive discriminant below 1 forces a<m.

The function a(b) decreases strictly from B on b>B, so there is a unique b_* in (B,b0) where a(b_*)=m. At b_* the double characteristic root p=sqrt(lm) is strictly smaller than sqrt(lb_*). Choose b1,b2 with b_*<b1<b2<=b0 such that p(b1)<sqrt(lb1) and p(b2)>sqrt(lb2). For real b in [b1,b2], the roots p(b)>q(b)>0 of the a-quadratic are simple, while the two roots z_+(b),z_-(b) of z^2-(1-b)z+lb=0 are nonreal conjugates with z_+=sqrt(lb) exp(i phi(b)), z_-=conjugate(z_+).

All four characteristic roots admit analytic nonzero branches in a small open complex rectangle around the compact interval [b1,b2]. The expression x(b)=-(a(b)+b+1) is analytic there and has real strictly negative derivative along the interval. On a thin connected upper rectangle Omega (real parts in an interval slightly larger than [b1,b2], imaginary parts in (0,epsilon)), x(b) is nonreal: its imaginary part is negative by the derivative integral and uniform continuity.

The divided difference now expresses G_n(x(b)) as

    C_p(b) p(b)^n+C_q(b) q(b)^n+
    C_+(b) z_+(b)^n+C_-(b) z_-(b)^n,

with nonzero analytic coefficients. Indeed T_n(-a)=(p^(n+1)-q^(n+1))/(p-q), likewise for b, and the prefactors a,b,b-a are all nonzero. After shrinking the rectangle, |q|<|p| everywhere and |z_-|>|z_+| on Omega. The latter follows since the normal derivative at y=0 of log|z_-(b+iy)/z_+(b+iy)| equals 2phi'(b)>0, uniformly on the compact interval. At b1+i y for sufficiently small y>0, z_- strictly dominates the other three bases. At b2+i y for sufficiently small y>0, p strictly dominates. Both dominances persist on nonempty open subsets of Omega.

Suppose infinitely many n have G_n with only real roots. Along those n tending to infinity, F_n(b)=log|G_n(x(b))|/n is harmonic on Omega, because x(b) is nonreal. The four-term formula gives a uniform local upper bound on F_n; in a smaller bounded rectangle, one common finite upper bound C works (take the closure inside the analytic neighborhood, bounding coefficients and bases). On each strict-dominance open subset, F_n converges locally uniformly to the log modulus of its dominant analytic base. Thus C+1-F_n is positive harmonic on Omega and bounded at a fixed point in the z_-dominance subset. Harnack's inequality and harmonic compactness give a subsequence converging locally uniformly to a harmonic function on the connected rectangle (equivalently apply the standard compactness theorem for positive harmonic functions bounded at one point). The limiting F equals log|z_-| on one open set and log|p| on the other. Both log moduli are harmonic everywhere on Omega because the branches are nonzero. Harmonic unique continuation would give log|p|=log|z_-| identically, contradicting strict dominance at b2+i y. This contradiction proves that only finitely many n can be all-real-rooted. In particular every sufficiently large n has a nonreal root.

Together with section 3 this proves the sharp necessity for every 0<l<5/27.

## 5. Certificates, literature, and scope

[Lean 4.36.0-rc2 algebra](../sims/WeightedDelannoy111.lean) checks nine named identities, all standard-only or axiom-free: critical cubic factor and branch identity, quartic discriminant and its Mobius certificate, sine numerator and reciprocal anchor, shift and positive endpoint. Analytic arguments, path enumeration, and the interpretation of polynomial discriminants are proved above, not claimed Lean-formalized.

**Priority correction** (search 2026-12-12): Chengyi Fang, [A sharp real-rootedness threshold for products of weighted Delannoy triangles](https://hexagonmath.org/2611.01343v1), Hexagon 2611.01343v1, Nov 29 2026, explicitly proves the uniform-in-first-weight statement: for fixed d>0, D_c D_d has simple negative row zeros for every c>0 iff d>=1/3. Its d=c=1 corollary already resolves the original Delannoy clause, with a related divided difference and phase method. The available full-abstract and first-page theorem text confirm this scope; the PDF direct-open failed. Independently, Qihang Xie, [Real-Rootedness of Squares and Powers of the Delannoy and Eulerian Triangles](https://aixiv.online/abs/2611.03322), indexed Nov 29 2026, original Zenodo DOI 10.5281/zenodo.24630779 (Nov 28), explicitly claims both original square clauses, the unweighted integer-power dichotomy, and high-power weighted cubic obstruction. The Zenodo PDF was not accessible, so the detailed Eulerian asymptotic proof, exact first-failure bounds, and scope of Xie's weighted sufficient condition are not independently reviewed here. The present sharp diagonal threshold 5/27, with both directions and equality, is distinct from Fang's uniform 1/3, and no identical statement was found in the targeted search. Novelty remains provisional pending examination of Xie's full paper and broader literature. No original-problem-count increment. The unweighted-square and power dichotomy cannot be credited as new to this repository; the exact minimal failure indices from the previous note are a potential refinement only.
