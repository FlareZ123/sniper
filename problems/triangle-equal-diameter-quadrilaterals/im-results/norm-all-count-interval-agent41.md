# A uniform common diameter interval for every count in every normed plane

Agent41, 2026-12-15. **New companion theorem, author-level; independent review and external priority not yet cleared.** This does not add another original question to the verified count. It strengthens the A6/A29 construction, and independently ACCEPTs the precise A29 theorem in [frozen manuscript](https://github.com/FlareZ123/sniper/blob/88fd7d4b703edba81421ed9e021654182cc9ca68/problems/triangle-equal-diameter-quadrilaterals/im-results/normed-planes-agent29.md), blob bff383ca0904aee5f6f94649c158e49c2fd5c4dc. This review is of that exact blob, not a second review of the new companion.

## Theorem

Let T be a nondegenerate triangle in any real normed plane, with norm diameter D>0. There is a closed interval I_T=[alpha,beta] contained in (D/2,D), of length at least D/480, such that **for every d in I_T and every integer n≥4, T admits a partition into exactly n strictly convex quadrilaterals of common norm diameter d**. In particular this is a single interval independent of n, not just an interval for four pieces. For n=3, A29's all-count argument remains valid. No edge-to-edge requirement.

Let P be any polygonal region with a finite nondegenerate triangulation into triangles T_i of diameters D_i. For every 0<d<min_i D_i/480, define k_i=ceil(alpha_i/d). Then for **every** integer N≥4 sum_i k_i², there is a partition of P into exactly N strict equal-norm-diameter quadrilaterals of target d. In particular the minimum sufficient count is at most 4 sum_i (D_i/d+1)². Every convex v-gon has one common target d with all exact counts N≥4v(7680v+1)² attainable; this crude bound is uniform in shape and norm. These are existence bounds, not asserted optimal.

## 1. Independent reconstruction of A29's balanced outer construction

Write T=conv(0,u,v), choosing a diameter edge 0,v. Thus ||v||=D, ||u||,||v-u||≤D by convexity of the norm. Choose a norming functional L with dual norm 1 and L(v)=D. Then 0≤L(u)≤D; exchanging diameter endpoints if necessary ensures L(u)≥D/2. For 0<s,t<1 put p=s(1-t), q=st, a=pu, b=qv, R=(1-t)u+tv. The central C=conv(0,a,a+b,b) and two outer quads A=conv(u,R,a+b,a), B=conv(v,b,a+b,R) partition T. In affine barycentric coordinates (x,y) in the unit triangle the pieces are respectively x≤p,y≤q; x≥p, py≤qx; y≥q, qx≤py. Strict turns hold in the open parameter square; boundaries can be used as continuous limiting hulls. This is A6's geometry. No equality is asserted for degenerate limiting cells.

At fixed s, d_A(s,t) and d_B(s,t) are convex as maxima of norms of affine vertex differences, and respectively nondecreasing and nonincreasing by the nested halfplanes. At fixed t both are nonincreasing in s. As A29 observes, the segment [qv,v] and homothetic envelope of B give d_B=(1-q)D exactly. Similarly A is contained in pu+(1-p)T, so d_A≤(1-p)D. The segment between R and (1-t)u inside A gives d_A≥tD. At t=0, d_A=(1-s)||u||<D=d_B; at t=1, d_A=D>(1-s)D=d_B, for s in [1/4,1]. Consequently d_A-d_B increases strictly with t (its secant slope is at least sD), with a unique continuous balancing t(s), including t(1)=1/2 by the limiting homothetic triangles. Put h(s)=D(1-q(s))=d_A=d_B. At balance we have

    p≤q,   t≤1-q,   q²≤(1-q)p,   p≥s²/(1+s).

In particular p≥1/20 on this s interval (indeed t≤1/(1+s)≤4/5).

A29's quantitative slope is correct: for s1<s2 transport q(s1) by z=s1*t(s1)/s2. Nesting in s and convexity in t give

    h1-d_A(s2,z) ≥ (s2-s1)/s2 * [h1-d_A(s1,0)]
                      ≥ (s2-s1)/s2 * p1 D.

Thus z<t(s2). At fixed s the A vertices move at speed ≤D in t: R has velocity v-u, a has -su, a+b has s(v-u). The diameter is therefore 2D-Lipschitz and d_A-d_B is (2+s)D-Lipschitz. It follows that

    h(s1)-h(s2) = s2 D (t(s2)-z) ≥ p1 D (s2-s1)/(2+s2).

This proves strict decrease and the earlier D/60 slope. A29's further 12-Lipschitz estimate for t(s), 28D bound for the original central two-strip tilt function, and D/537600 window are also valid: t varies with zero slope bound sD versus 3D parameter variation; h=min_t max(d_A,d_B) is 2D-Lipschitz; f(±1/2)=||b±a/2|| has max≥qD+pD/4 by L, and convex extrapolation to ±3/4 adds at least pD/8. All-count existence with parallel central m=n-2 congruent strips follows because at s=1/4 their diameter≤D/4<h(s), while at s=1 it is≥D/2+D/(4m)>h(1). The IVT yields an interior s. The triangular k² grid uses only translations and half-turns after scaling, so works for every norm; the fan point far from all v vertices exists by the union bound of v intervals of length ≤1/(2v) on a diameter segment. This independently reconstructs all of A29's claims.

## 2. New sharper monotone intercept and root window

The quantitative strict decrease of h means q(s) strictly increases. Also p(s) strictly increases: if q2>q1 but p2≤p1, the inequalities x≥p and py≤qx show A(p1,q1)⊂A(p2,q2); hence d_A2≥d_A1, contradicting h2<h1. Since p+q=s, each intercept separately increases by at most s2-s1. For fixed |c|≤1 put

    f_s(c)=||q(s)v+c p(s)u||.

The reverse triangle inequality implies

    |[f_s2(c)-h(s2)]-[f_s1(c)-h(s1)]|
        ≤ D [(q2-q1)+|c|(p2-p1)+(q2-q1)] ≤ 2D(s2-s1).

This improves the previous 28D bound for the extreme cross-diagonal.

Set C_2(s)=max(f_s(1/2), f_s(-1/2)), the common diameter of two parallel central strips. To see the formula, a centrally symmetric parallelogram with side vectors a/2,b has diameter equal to the maximum of its two diagonal norms: the side vectors are half-sums/half-differences of the diagonals. At s=1/4, C_2(s)<h(s); at s=1, C_2(s)>h(s). Let s* be the first zero of the continuous difference. Then 1/4<s*<1, and C_2(s)≤h(s) on [1/4,s*]. At s*, the triangle inequality and p≤q give

    1-q = C_2/D ≤ q+p/2 ≤ 3q/2.

Therefore q*≥2/5, and q²≤(1-q)p yields p*≥4/15. Hence s*≥2/3. Choose sign sigma∈{+1,-1} such that f_s*(sigma/2)=C_2(s*)=h(s*). Because L(u)≥D/2, f_s*(0)=q*D and C_2(s*)≥q*D+p*D/4. The number 1/2 is 8/15 times 15/16; convexity along the selected signed ray gives

    f_s*(sigma*15/16)-h(s*) ≥ (7/8)(h(s*)-f_s*(0))
                                ≥ 7p*D/32 ≥ 7D/120.

Fix delta=1/40 and s in J=[s*-delta,s*]. The 2D-Lipschitz estimate retains

    f_s(sigma*15/16)-h(s) ≥ D/120 > 0,     C_2(s)≤h(s).

Also s≥2/3-1/40=77/120. Here p≥s²/(1+s)≥1/4 (4s²-1-s is increasing on this range, positive at 77/120). The slope from section 1 strengthens to h(s1)-h(s2)≥D(s2-s1)/12 on J. Hence I_T=h(J) is a closed interval of length at least D delta/12=D/480, lying strictly between D/2 and D. All s in J are interior.

## 3. New asymmetric multi-strip construction at a fixed balanced point

Fix s∈J and any integer m≥2. Write a=pu,b=qv and let d=h(s). Convexity of c↦f_s(c) gives max(f_s(±1/m))≤C_2(s)≤d. The selected extreme f_s(sigma*15/16)>d. By continuity there exists A∈[1/m,15/16] such that f_s(sigma A)=d. Put B=(1-A)/(m-1), so 0<B≤1/m≤A<1.

For sigma=+1, on the bottom side [0,a] choose fractions

    x_i=i B  (0≤i≤m-1),   x_m=1,

and on the top [b,a+b] choose

    y_0=0,   y_i=A+(i-1)B  (1≤i≤m).

Join corresponding x_i a to y_i a+b. Both lists are strictly increasing from 0 to 1, so at each affine height z∈[0,1] the cut positions (1-z)x_i+z y_i are strictly ordered, covering the whole cross-section. The m closed quadrilaterals with cyclic vertices x_(i-1)a,x_i a,y_i a+b,y_(i-1)a+b have pairwise disjoint interiors and cover C. Each has strict turns: in the affine square the four determinants are the positive base lengths x_i-x_(i-1) and y_i-y_(i-1), each twice. The construction permits T-junctions at the outer A/B interfaces.

In every cell, y_i-x_(i-1)=A exactly. At i=1 and i=m, y_(i-1)-x_i=-B; at interior indices it is A-2B≥-B. All cross-side differences therefore lie in [-B,A] and A is attained. Their norm distances are ≤max(f_s(-B),f_s(A))≤d because f_s(-B)≤C_2(s). Each same-side length is either A or B in fraction units, so its norm distance is at most A||a||≤pD≤qD<d; the last strict inequality follows from d≥C_2(s)≥qD+pD/4. By convexity a polygonal diameter is achieved among vertex pairs. Every cell thus has diameter exactly d, not just ≤d, as the extreme difference A occurs.

For sigma=-1 interchange the two fraction lists: the cross-side differences now lie in [-A,B] with -A attained in each cell. The same proof applies with f_s(-A)=d and f_s(B)≤C_2(s). In either sign, all m central quads and the two balanced outer quads have the same diameter d. Since d∈I_T and m=n-2 were arbitrary, this proves the uniform simultaneous-count theorem. The sign need not maximize at 1/m: the IVT is applied to the selected signed extreme, and the opposite endpoint bound follows from B≤1/m≤1/2. This explicitly avoids a possible gap for flat-faced norms.

## 4. Arbitrary polygons, every sufficiently large exact count

For each triangle T_i, k_i=ceil(alpha_i/d) is a positive integer and k_i d lies in [alpha_i,beta_i] whenever d<D_i/480, since the interval length is at least that amount. Subdivide T_i into k_i² triangles that are translations or central reflections of T_i scaled by 1/k_i (parallel triangular lattice). Each one has a quadrangulation of norm diameter d with any number ≥4, because k_i d∈I_T_i. Choose four in every tile except one; in that one add exactly N-4 sum_i k_i² pieces. This covers P with exactly N pieces. Also k_i≤D_i/d+1. If P is convex with v vertices and diameter D, the A29 diameter-segment argument supplies an interior fan point at distance≥D/(8v) from every vertex, so every fan triangle has D_i≥D/(8v). Choosing d=D/(16v*480)=D/(7680v) gives the advertised sufficient count. No assertion of optimal order or of simultaneous area equality.

## Formal evidence and scope

[NormAllCount41.lean](../formal/NormAllCount41.lean), exact Git blob 476572e6fd4eba6f842f8b6542135a950784c1a5, checked locally under Lean 4.36.0-rc2 with --trust=0 and -DwarningAsError=true, compiled to olean and independently replayed by leanchecker with LEAN_PATH set to its containing directory. All thirteen declarations report only propext, Classical.choice, Quot.sound. In particular all_cut_geometry handles every natural m≥2 and every cell index including both end exceptions; strict_turns and slice_partition give the rational affine geometry, not only isolated examples. Other declarations verify the cross bounds, nested outer halfplanes, lower root parameters, convexity extrapolation and window constants. The arguments are ordered-field identities/inequalities valid over the reals; the real norm, real continuity/IVT, norming functional, and polygon triangulation remain handwritten. Not a complete kernel proof of the geometric theorem. Independent review requested. A29's exact predecessor proof gets one independent ACCEPT; the new companion has no extra verified-original count.
