# Bounded-span obstruction without any short-side hypothesis

Agent 53, Issue #4539. This removes the lower bound on individual maximal sides from the previous regular-block theorem. It also supplies a direct two-dimensional energy proof of the required continuity modulus, without relying on a discrete weak Harnack theorem. The unrestricted Q10.2 remains open.

## Theorem

Use the strict generic integral reciprocal-envelope model, with the strict real equal-area template at the same n as in A24 under D<=A and rD²<A. Put A=min actual area, D=max actual area-A, S=sqrt(A). Assume pairwise noncongruent lattice tiles. Let an integer reciprocal square of side W have full-neighbor interior cells. If both axial spans X,Y of every such actual cell are <= Lambda S, for a fixed Lambda, then
  W <= C_Lambda [1+D+((D+1)S)^(1/200)].
No individual side-length lower bound is assumed. The constants depend on Lambda and the fixed derivative order; they need not be small. For fixed D on the critical convex-pentagon prime subsequence, A=n^(4/3+o(1)), so every full-neighbor square of side n^(1/300+epsilon) contains a tile with at least one span larger than any fixed Lambda sqrt(A).

The theorem depends on the exact finite degree-range certificate of [the weighted height theorem](weighted-height-obstruction-agent53.md) and the localized Fourier/difference bootstrap of [the earlier regular-block theorem](regular-block-obstruction-agent53.md), but replaces its weak Harnack argument and its individual side lower bounds.

## 1. Energy transfer and adjacent side sums

Write U=(X,Y,C,E) for actual shapes, V for their equal-area template shapes. The same-parent mixed-area energy and balanced Lorentz estimate in Section 2 of the regular-block proof use only the upper bound on the actual shape norm and the area lower bound, not a lower bound on any individual side. They give
  sum_block |U-V|² <= C_Lambda rD²/A.
In particular template spans are <=Lambda' S for an absolute function Lambda' of Lambda (use D sqrt(r/A)<1 and S>=1). Normalize the template shapes by S. Throughout the block they have 1<=Q=2XY-C²-E²<=2, X,Y<=M for fixed M, and 0<C,E<min(X,Y). Their common F=sqrt(Q) is in [1,sqrt(2)]. The closures with non-strict clip inequalities will also be used for coefficient bounds.

For a normalized shape the six maximal lengths, in cyclic normal order +e1,+d,+e2,-e1,-d,-e2 (d=e1+e2), are
  Y-C, C, X-C, Y-E, E, X-E.
Every two consecutive lengths have sum >=1/(2M). For four pairs this follows from X,Y>=1/(2M). For the pair (X-C,Y-E),
  Q = 2(XY-CE)-(C-E)²
    <= 2[Y(X-C)+C(Y-E)]
    <= 2M[(X-C)+(Y-E)].
The other remaining pair is symmetric. Consequently if one length is below 1/(4M), each immediately adjacent length is at least 1/(4M). This allows arbitrarily short isolated sides.

## 2. A symmetric positive linearization and short detours

Scale mesh to h=1/W and set v(p/W)=g*(p)/(S W²) modulo affine functions, where g* is the real reciprocal height. As in the previous proof, put b_e=(v(x+he)-v(x))/h². The operator F(U(v)) has derivative
  Lf(x)=h^(-2) sum_e a_e(x)[f(x+he)-f(x)],
where a_e are the six lengths in Section 1 divided by the common F. They are nonnegative, bounded, and balanced (sum_e a_e e=0). Most importantly,
  a_e(x)=a_{-e}(x+he)
on every interior neighbor pair: both coefficients measure the length of the very same full maximal primal side divided by the same F. This uses full-neighbor cells and a strict same-site real template.

There is a fixed c_M>0 such that every reciprocal edge of coefficient below c_M can be bypassed along two edges of coefficients >=c_M. Indeed choose either elementary triangular face incident to that edge with all three sites inside the block. The two sides of each endpoint tile corresponding to the two incident triangle edges are consecutive. Section 1 says that the edge from each endpoint to the third vertex is strong. Symmetry of the coefficients makes this an undirected length-two detour. The number of such local detours that can use any one edge is bounded absolutely by the fixed triangular stencil. Thus on an inner square
  sum_coordinate edges |f(y)-f(x)|²
       <= C_M sum_(edges in one-layer enlargement) a(x,y)|f(y)-f(x)|².  (2.1)
For a strong edge use it directly, and for a weak one use the detour and the elementary inequality (u+v)²<=2(u²+v²). Only a fixed margin is required. This is a local coercivity statement for the symmetric form even when individual weights approach zero.

## 3. Subsolutions and a direct planar energy modulus

Use the five constant-coefficient balanced monotone stencils L_j from the earlier proof:
  q1=b_1+b_-1, q2=b_2+b_-2, q3=b_d+b_-d,
  q4=b_1+b_2+b_-d, q5=b_-1+b_-2+b_d.
They determine U linearly, and each is bounded in absolute value by C_M. Every balanced nonnegative six-vector a is a nonnegative combination of these stencils. Indeed write t=a_1-a_-1=a_2-a_-2=a_-d-a_d. Set alpha4=max(t,0), alpha5=max(-t,0), alpha1=a_1-alpha4, alpha2=a_2-alpha4, alpha3=a_d-alpha5. All alpha are nonnegative and bounded by C_M. We do NOT need them to have a positive lower bound.

Concavity of sqrt(Q) on the future timelike cone gives, at neighboring sites,
  0<=sum_j alpha_j(x)(q_j(x+he)-q_j(x)).
Since each L_j is a nonnegative combination of translations minus the identity, summing with its coefficients and commuting the constant stencils gives L q_j>=0 on a fixed-margin interior.

We now establish a mesh-independent modulus using only symmetry, detours and the maximum principle, rather than a weak Harnack theorem. Fix a square whose normalized side is a fixed positive fraction of the full block. For q=q_j choose u=q-min(q) on its surrounding square, so u>=0 and u<=C_M. Test Lq>=0 against eta²u, where eta is a nonnegative cutoff equal to 1 on an interior square and supported a fixed distance from the outer square boundary. Discrete integration by parts uses symmetry. For each undirected edge,
  (u_y-u_x)(eta_y² u_y-eta_x² u_x)
   = (eta_y u_y-eta_x u_x)²-u_x u_y(eta_y-eta_x)².
Consequently
  sum_edges a(x,y)(eta_y u_y-eta_x u_x)²
     <= sum_edges a(x,y)u_x u_y(eta_y-eta_x)² <= C_M.
The last bound is uniform in h because the cutoff differences are O(h), weights and u are bounded, and the number of edges is O(h^-2). Equivalently a cutoff over any fixed-radius square costs O(1) energy in dimension two. Applying (2.1) to the region eta=1 and adding the five estimates gives
  sum_j sum_coordinate edges |q_j(y)-q_j(x)|² <= C_M          (3.1)
on a fixed interior square, with no h dependence.

Let x,y be points in a smaller fixed interior square, distance delta in max norm. Center nested axis-aligned lattice squares at x. Between radii comparable to max(delta,h) and a fixed small radius R0, choose K disjoint dyadic square annuli, leaving fixed lattice margins and taking radii >=4h. K is comparable to log(R0/(delta+h)) when delta+h is small. By (3.1) one annulus has total energy <=C_M/K. In that annulus, of lattice radius scale N, there are at least c N disjoint axis-aligned square boundary cycles, each of length O(N). One cycle thus has total five-stencil edge energy <=C_M/(K N). By Cauchy-Schwarz, on this entire cycle each q_j oscillates by at most C_M/sqrt(K). The cycle surrounds x,y, and all its interior sites are in the subsolution region. The maximum principle yields for every interior z
  q_j(z)<=q_j(z0)+C_M/sqrt(K),
where z0 is any one site on the cycle. Strict template edges give positive neighbor coefficients and the usual finite maximum principle (the interior square has a one-layer boundary for this stencil).

To control the other direction, use the quantitative strict concavity *along the equal-F level*. For any two of these bounded shapes U,V,
  DF(U)[V-U]=(P(U,V)-Q(U))/F >= c_M |V-U|².              (3.2)
For example in Lorentz coordinates T=X+Y, Z=(X-Y,sqrt(2)C,sqrt(2)E), T²-|Z|²=2Q, the level is T=sqrt(2Q+|Z|²). On the bounded shape set its gradient norm as a function of Z is <=rho_M<1, so |T_U-T_V|<=rho_M|Z_U-Z_V|. Since Q(V-U)=2Q(U)-2P(U,V), this proves (3.2) with Euclidean coercivity.

Apply (3.2) with U=U(z0), V=U(z). The derivative is sum_j alpha_j(z0)(q_j(z)-q_j(z0)). All alpha are nonnegative and bounded, so the one-sided maximum principle bounds this by C_M/sqrt(K). Therefore |U(z)-U(z0)|<=C_M K^(-1/4). In particular
  |U(x)-U(y)| <= C_M [1+log_+(R0/(delta+h))]^(-1/4).     (3.3)
For distances comparable to R0 or bounded mesh size, enlarge C_M using the a priori shape bound. This is a uniform logarithmic modulus down to mesh scale. It controls q_j too, since they are fixed linear functions of U (q3=X+Y-C-E, q4=X+Y-E, q5=X+Y-C).

The argument avoids assuming any uniform positivity of all alpha_j or a Harnack theorem for nonsymmetric or degenerate weights. It depends on dimension two through the scale-invariant energy and one-dimensional square cycles.

## 4. Constant symbols and high-order estimates

We verify that the localized Lp bootstrap still applies. Any derivative coefficient vector a of a bounded admissible shape has adjacent pair sums >=c_M, by Section 1 and the bound on F. The same is true for convex combinations of such vectors. Along any segment or convex hull of shape vectors the spans and clip inequalities are preserved, and concavity gives F>=1; F remains bounded above by a function of M. Hence all derivative vectors on these segments and their averages satisfy the same adjacent-pair property with a uniform constant, as well as balance and nonnegativity.

For a constant such vector a, at least three of the six weights are >=c'_M (among every adjacent pair at least one is strong). In particular there are two nonparallel strong directions e,f. Any such pair from +/-e1,+/-e2,+/-d is an integral unimodular basis. Thus
  -Re sigma(theta)=sum_e a_e(1-cos(theta·e))
   >= c'_M[(1-cos(theta·e))+(1-cos(theta·f))]
   >= c''_M[(1-cos theta1)+(1-cos theta2)].
The last inequality follows by writing e1,e2 in the basis e,f and using the triangle inequality for complex exponentials (the coefficient sizes are absolutely bounded). Balance cancels the first-order term. The exact same Fourier multiplier proof in the earlier manuscript yields
  ||D_h² w||_p <= C_(M,p) ||L_0 w||_p
for compactly supported w and any fixed 1<p<infty. The difference of any two balanced coefficient vectors is a bounded signed linear combination of the five stencils, with coefficients bounded by a constant times their maximum difference. So the freezing, absorption and cutoff proof applies as soon as the coefficients have a uniform modulus of continuity. A power modulus was never necessary: (3.3) lets one choose a sufficiently small fixed radius for any fixed absorption tolerance.

The differentiated secant coefficients are smooth functions/averages of finitely many shifted shape vectors, with uniformly bounded derivatives on their convex hull and the same balance and symbol lower bound. On a smaller fixed square their modulus is controlled by (3.3), uniformly once h is sufficiently small depending on the fixed derivative order. Thus the induction in Section 5 of the previous regular-block proof, with maximum k=200 and p0>=400, remains valid. It gives
  ||Delta^202 g*||_2 <= C_M S/W^199
on a fixed inner square. For mesh sizes too large for the fixed covering/stencil margins, W is bounded by a constant of M and the fixed order and can be absorbed in the theorem. No individual coefficient lower bound is used here.

## 5. Integer conclusion and scope

The same energy transfer controls the actual-template pure second differences in l² by C_Lambda D sqrt(r/A). Apply the remaining 200 unscaled differences, as in the previous weighted theorem, to obtain
  ||Delta^202 g||_2 <= C_Lambda (S/W^199 + 1).
Take w0=ceil(C_Lambda(1+D)) sufficiently large for the polynomial identity gate at degree <=201. If all 202nd mixed differences vanish on a w0-square, Newton interpolation gives degree <=201. The exact degree-range obstruction rules out all even degrees 6..200, and the previous theorem rules out <=3 and odd degrees. Quartics require w0<=16 H/S<=16Lambda, excluded by choice. Every such square therefore has a nonzero integer difference. Disjoint squares on the inner square give c W/w0<=||Delta^202 g||_2 when W is a sufficiently large multiple of w0. It follows that W<=C_Lambda w0 or W^200<=C_Lambda S w0. This proves the theorem.

The only remaining geometric condition for this interior approach is a sufficiently large block with both axial spans bounded by a fixed multiple of sqrt(A); arbitrarily short sides are now allowed. Neither the existence of such a block nor an all-span estimate is established here. The proof is author-level, with independent review requested; it inherits the fixed degree-range exact arithmetic certificate, and no new full Lean formalization is claimed.
