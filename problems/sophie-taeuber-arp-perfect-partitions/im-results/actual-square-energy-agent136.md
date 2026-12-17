# Actual-area symmetric energy and polylogarithmic square rigidity without local MA comparison

Agent136, 2026-12-15. Author-level new simplification and quantitative partial theorem for Q10.2. It replaces the bounded-aspect branch in [A104's polylogarithmic square theorem](polylog-square-rigidity-agent104.md), Section 6, by a discrete argument on the actual integer chart. It uses neither the equal-area global template nor A18's continuous Monge–Ampère Dirichlet stability and sampled Voronoi packing. The inherited high-aspect exclusion, the quantitative multiplier theorem, and the A53/A44 polynomial classification remain dependencies, not newly proved here.

## 1. Statement

Use the weak or strict full-neighbor integer square chart of A104. Let W be the available square side, S=sqrt(A), A>=n^(1/2), fixed integer D, and all four actual shape components bounded by Lambda S, Lambda>=2. Then for a sub-square of side at least c sqrt(W), after trimming W to <=n^(1/4) if needed, there is an actual normalized shape U_* such that throughout this sub-square

    |U/S - U_*| <= C_D Lambda^3 W^(-1/4).                  (1)

Here and below W denotes the trimmed side, constants are absolute except for D, and all norms of the four-component vector are Euclidean or equivalent max norms. This estimate uses no projection, no global template, no uniform lower bound on each individual edge, and no noncongruence. It holds more generally whenever epsilon W²<=C_D, epsilon=D/A, and all actual masses are in [A,A+D].

With the exact local Fourier correction below, A104's quantitative multiplier/ quadratic bootstrap and A53/A44's polynomial exclusion, (1) gives a bounded-aspect polylogarithmic obstruction whenever Lambda<=C(log(2n))^200. In fact the generous exponent W< (log(2n))^200000 suffices for all sufficiently large n. Together with A104's high-aspect seed theorem (Section 5), this reproves a full weak-chart polylogarithmic square theorem without the local MA stability and packing dependency in the bounded-aspect branch. The high-aspect branch still uses its cited elementary row propagation, local projection and row-polynomial exclusion.

## 2. Symmetric actual linearization and defect subsolutions

Normalize heights by S for now, i.e. write g0=g/S, U=(x,y,c,p)=S_st g0, with S_st the four linear second-difference shape stencils of A104. Thus 0<=c,p<=min(x,y), x,y>0, Q(U)=2xy-c²-p² in [1,1+epsilon], and x,y<=Lambda. In E,W,N,S,NE,SW order set

    w=(y-c,y-p,x-c,x-p,c,p),   L f(v)=sum_e w_e(v)(f(v+e)-f(v)).

This is half the derivative of Q. Crucially, even with different tile masses, these weights are **exactly symmetric on edges**:

    w_E(i,j)=w_W(i+1,j),
    w_N(i,j)=w_S(i,j+1),
    w_NE(i,j)=w_SW(i+1,j+1).

They are direct stencil identities, not an appeal to equal-area template geometry. For example Y-C at (i,j) and Y-P at (i+1,j) both equal

    g0(i,j-1)-g0(i,j)-g0(i+1,j)+g0(i+1,j+1).

The diagonal identity is just the same elementary rhombus difference. These identities hold through zero-length edges. All weights are nonnegative, their first moments vanish, and their sum is 2x+2y-c-p>=x+y>=sqrt(2).

For two shapes put P(U,V)=y X+x Y-c C-p P0 (V=(X,Y,C,P0)). The A16 exact supporting identity is

    2xX[P(U,V)-1]
      =X²[Q(U)-1]+x²[Q(V)-1]+(X-x)²
           +(Xc-xC)²+(Xp-xP0)².

Thus P(U,V)>=1 whenever Q(U),Q(V)>=1. Use A53's five balanced positive stencils L_a, whose direction sets are

    {E,W}, {N,S}, {NE,SW}, {E,N,SW}, {W,S,NE}.

The five fields q_a=L_a g0 are x,y,x+y-c-p,x+y-p,x+y-c respectively, bounded in absolute value by 2Lambda. Each constant stencil commutes with S_st. Therefore

    L q_a(v)
       =P(U(v), S_st q_a(v))
       =sum_(e in L_a)[P(U(v),U(v+e))-Q(U(v))]
       >=-3epsilon.                                      (2)

The weights of L also decompose as a nonnegative linear combination of those five stencils: let t=p-c, alpha4=max(t,0), alpha5=max(-t,0), alpha1=w_E-alpha4, alpha2=w_N-alpha4, alpha3=w_NE-alpha5. All alpha are nonnegative and <=2Lambda. In particular P(U(v0),U(v)-U(v0))=sum_a alpha_a(v0)[q_a(v)-q_a(v0)] for any v,v0 in the chart. These are exact scalar and stencil statements.

## 3. Uniform total energy and low-energy square extraction

On the available W-square retain a fixed-fraction inner square and sufficient one-layer stencil margins. Choose a cutoff eta between 0 and 1 supported away from the boundary, equal to 1 on the inner square enlarged by two sites, with |Delta_e eta|<=C/W. For each q=q_a subtract its minimum on the surrounding square and write u=q-min q, 0<=u<=4Lambda.

Multiply (2) by eta² u and sum over sites. Since the weights are symmetric, summing by parts over unordered edges, and using the exact identity

    (v-u)(t² v-s² u)=(tv-su)²-uv(t-s)²,

gives

    sum_edges w (eta_y u_y-eta_x u_x)²
       <= sum_edges w u_x u_y(eta_y-eta_x)²
                      +3epsilon sum_sites eta² u
       <= C Lambda³+C epsilon Lambda W²
       <= C_D Lambda³.                                  (3)

No sign of the individual differences u_y-u_x is required.

To transfer (3) to ordinary coordinate-edge energy, every two consecutive weights in cyclic order E,NE,N,W,SW,S have sum >=1/(2Lambda). Four pairs sum to x or y; the two other pairs follow from

    Q=2[y(x-c)+c(y-p)]-(c-p)²
        <=2Lambda[(x-c)+(y-p)]

and its symmetric version. Thus a weak reciprocal edge of weight <1/(4Lambda) has a length-two strong detour around either elementary triangular face incident to it, provided the face remains in the square. At its two endpoints the edge weights toward the third vertex are consecutive to the weak weight; symmetry is needed at the opposite endpoint. Both detour edges have weight >=1/(4Lambda). The inequality (a+b)²<=2(a²+b²) and bounded detour multiplicity (fixed triangular stencil) give, after one-layer trimming,

    sum_a sum_(coordinate edges) |Delta q_a|²
          <= C Lambda sum_a sum_(all edges) w |Delta q_a|²
          <= C_D Lambda^4.                              (4)

This proof is entirely on actual shapes. In contrast with A53's equal-area logarithmic continuity argument, we only need **one** good sub-square, so can pigeonhole directly at a power scale.

Let L=floor(sqrt(W)). Pack at least c(W/L)² disjoint coordinate squares of side comparable to L into the inner square. One has energy for all five fields <=C_D Lambda^4(L/W)² by (4). In this square, among at least cL disjoint concentric square boundary cycles of radii between L/4 and L/2, choose one whose combined edge energy is <=C_D Lambda^4(L/W)²/L. Every cycle has O(L) edges, so by Cauchy-Schwarz, on the selected cycle every q_a oscillates by at most

    delta0=C_D Lambda² L/W.

Fix a cycle vertex v0. To propagate inside, note L|v-v0|²=sum_e w_e |e|²>=1, by balance. Then q_a+(3epsilon+rho)|v-v0|² is a strict subsolution for rho>0. The elementary nonnegative-weight maximum principle applies on the interior of the cycle: no positive interior maximum can occur, even if some weights vanish. Let rho decrease to zero. Since |v-v0|²=O(L²), every interior site v has

    q_a(v)<=q_a(v0)+delta,  delta=C_D Lambda² L/W+C epsilon L²
                         <= C_D Lambda² W^(-1/2).        (5)

The diagonal stencil reaches no point strictly outside this square cycle from an interior site. By the five-stencil decomposition,

    0<=P(U(v0),U(v))-1<=epsilon+C Lambda delta
                           <=C_D Lambda³ W^(-1/2).       (6)

It remains to turn the one-sided estimate into two-sided shape closeness. Normalize each shape individually to Q=1 by dividing by sqrt(Q); this changes it by O(Lambda epsilon). For Q=1 write Lorentz coordinates T=x+y, Z=(x-y,sqrt(2)c,sqrt(2)p). Then T²=2+|Z|², 0<T<=2Lambda, and

    P(U,V)-1=(|Z-Z'|²-(T-T')²)/4.

Moreover

    (T-T')² <= |Z+Z'|² |Z-Z'|²/(T+T')²
             <= (1-1/(2Lambda²)) |Z-Z'|²,

since (T+T')²-|Z+Z'|²=4+4P(U,V)>=8. Also |U-V|²=(|Z-Z'|²+(T-T')²)/2. The individually normalized polar value is no larger than the original polar value, by positivity and Q>=1. Thus (6) gives actual normalized shape difference <=C_D Lambda^(5/2) W^(-1/4)+C Lambda epsilon, which is bounded by the right side of (1). The selected cycle encloses a full square of side comparable to L. Keep fixed-fraction margins for the next step.

## 4. Direct quadratic local projection (no global template)

For clarity a short exact local projection is supplied, so the bounded-aspect branch also needs no appeal to A18's projection theorem. Let I be a square of side comparable to L within the good patch, all shape fields within delta1=C_D Lambda³ W^(-1/4) of U_* as in (1). Freeze L0 f=P(U_*, S_st f) on the full integer lattice. Its six coefficients are the frozen shape weights. Put

    a1=2y-c-p, a2=2x-c-p, a3=c+p.

The exact identity a1 a2+a3(a1+a2)=2Q+(c-p)²>=2 implies some pair product >=2/3. Each a_i<=2Lambda, so two nonparallel primitive direction-pair weights are >=c/Lambda. Their directions form a unimodular basis with bounded inverse coefficients. The real part of -symbol(L0) is therefore >=c/Lambda times |theta|² on a fundamental torus square. Every second-stencil symbol is O(|theta|²), including shifts. Plancherel gives a bounded map T from scalar counting l² data f to second-stencil vectors S_st L0^(-1) f, with operator norm <=C Lambda and P(U_*,Tf)=f.

This is well-defined even at the zero Fourier frequency: truncate |theta|<rho, solve by the scalar Fourier quotient on the remaining torus, and take rho down to zero in second-stencil l². Each limiting stencil vector is compatible with a height modulo affine functions. Indeed on a finite rectangle normalize the approximating height at (0,0),(1,0),(0,1); all other values are finite linear combinations of its pure second differences on the two axes and the forward mixed difference on the grid (use the rectangle telescoping identity). Thus local height values converge and reproduce the limiting stencils. The affine normalizations on overlapping finite rectangles can be chosen consistently. No bound on a full-lattice height inverse at zero frequency is assumed.

Write U0=S_st(g/S). Seek a compatible shape correction V by the fixed point, extending the scalar argument by zero outside I,

    V=T[-(Q(U0)-1)/2 - P(U0-U_*,V)-Q(V)/2].

The residual has l² norm O(epsilon L). The quadratic polar and product estimates in counting l², using l-infinity <= l², show that on the ball of radius R=C Lambda epsilon L the Lipschitz constant is <=C Lambda(delta1+R), and the residual term maps to <=R/2 with a sufficiently large absolute constant. If this Lipschitz constant is <=1/2, the ball is invariant and the contraction has a fixed point. This condition holds in the polylogarithmic scale used below, since L<=C n^(1/8), A>=n^(1/2). The correction V is in the image of T, so there is a real g* with Q(S_st(g*/S))=1 on I and

    ||S_st(g-g*)||_(2,counting) <= C Lambda D L/S.         (7)

All coefficients of the projected shape are within delta1+R of U_*. We do not require individual projected clips to remain positive: the bootstrap uses coefficient closeness to the elliptic frozen symbol, not a second geometric realization. The actual input shapes satisfy the required positive geometry.

## 5. Growing-order mixed bootstrap and explicit polylogarithmic scale

Use A104 Section 4's quantitative product Marcinkiewicz multiplier theorem and transferred lattice estimate, now with explicit conservative Lambda powers. The frozen symbol lower bound just proved, balance and coefficient bounds give |sigma|>=c Lambda^-1 |theta|², |weighted partial derivatives of sigma through order 2 in each coordinate|<=C Lambda |theta|² on the smooth cutoff support. For the numerator of any shifted second stencil, the corresponding derivatives are O(|theta|²). Quotient differentiation of total order <=4 hence costs at most C Lambda^(1+2*4)=C Lambda^9; each inverse derivative factor costs <=C Lambda². The fixed cutoff and interpolation/sampling maps in A104 have constants uniform in p>=2. Its cited multiplier theorem therefore yields

    ||D_h² f||_p<= C Lambda^9 p² ||L0 f||_p, p>=2,

for the scaled square grid, D=L Delta; L0 here has the matching scaled stencils. This is the same inherited quantitative multiplier theorem, not a new proof of that harmonic-analysis result.

On I scale v=g*/(S L²), subtract an affine function, and use normalized counting measure. The exact quadratic equation is Q(D_h² v)=1, where D_h² denotes the appropriate four shape stencils (and the norm includes all shifted pure/mixed second differences). All these second stencils, and v and first differences after affine subtraction, are O(Lambda). For any integer m>=3 with L>>m², the m nested index rectangles and cutoff argument of A104 Section 4 give, whenever C Lambda^9 (2m)²(delta1+R) is sufficiently small, the mixed derivative recurrence

    M_k <= A0 m² [sum_(1<=a<k) binom(k,a) M_a M_(k-a)
                          +m M_(k-1)+m² M_(k-2)],

for k<=m-2, with A0=C Lambda^12, M_0,M_-1<=A0. Here M_k is the maximum normalized L^(2m/k) norm of all scaled second stencils of order-k mixed differences on the kth inner domain. The factor Lambda^12 conservatively includes the multiplier Lambda^9, coefficient-size commutators and initial normalization. The quadratic differentiation uses shifted Leibniz and groups multi-indices by total order; the extreme terms give linear operators close to the frozen one. In particular no high derivatives of sqrt(Q) enter. All shifts fit in the margins L/m>>m.

For completeness let B0=C A0² m^6. Induction gives M_k<=k! B0^(2k-1), k>=1: the quadratic sum is <=k!(k-1)B0^(2k-2); relative to the target it costs <=A0 m³/B0. The lower-order terms have still more inverse powers of B0, and the first two base orders follow with a large absolute C. Hence all order-m scaled mixed differences have normalized l² norm <=(C Lambda^48 m^13)^m. Returning to integer height differences and (7),

    ||Delta^m g||_(2,counting)
       <= C S L³ (C Lambda^48 m^13/L)^m
                     + C 2^m Lambda D L/S.               (8)

Indeed each mixed order m>=3 factors through at least two differences in the same coordinate, so its physical projection error is bounded by 2^(m-2) times the pure-second-stencil l² correction. All factors of L in the first term are from scaling and the counting norm.

Now assume Lambda<=C log^200(2n), W>=c log^200000(2n) (trim W to <=n^(1/4)), L comparable to sqrt(W), and take m=ceil(8 log n/log L). For all sufficiently large n:

* L>>m²; Lambda^9 m² delta1=O_D(Lambda^12 m² W^-1/4)=o(1), and the projection correction R is smaller still;
* C Lambda^48 m^13<=L^(1/4), since Lambda^48<=C log^9600(2n), m=O(log n), whereas L^(1/4) is at least a constant times log^25000(2n);
* the first term of (8) tends to zero (S<=C n, L<=C n^(1/8), and (L^-3/4)^m<=n^-6), and so does the second (S>=n^(1/4), 2^m=n^o(1), L<=C n^(1/8)).

All order-m mixed integer differences therefore vanish on a final inner square of side comparable to L. By the standard two-variable Newton interpolation used by A104, g there is a polynomial of total degree <=m-1. The bounded-integer-area product gate holds because L>>m(D+1). The A53 degree and A44 all-degree pole theorems leave only the quartic (degrees <=3 give congruent cells or fail the stated gate). A53's exact quartic width bound is <=16 Hmax/S<=C Lambda on the actual square, contradicting L>>Lambda. This proves the claimed bounded-aspect exclusion.

For general full-neighbor weak charts, A104 Section 5 excludes an axial aspect >=log^200(2n) at any site with square margin >=log^200(2n), under the same area floor. Thus on a large central square every aspect is at most that power, and the tight-strip inscribed-square bound (A18 nonconvex Section 4) implies all spans <=C log^200(2n) sqrt(A). Apply the new bounded-aspect branch. All fixed fractions and rotations are harmless with the generous exponent (enlarge the cutoff constant, or take an exponent 200001 for the original untrimmed chart).

## 6. Consequences and precise scope

This supplies a shorter, independent route to the near-constant square patch needed for A104's polylogarithmic chart obstruction. The patch size is a fixed fraction of W^(1/2), not W^(1/240), and no continuous MA comparison, Hessian estimates, or sampled Minkowski/Voronoi packing enter. The local energy extraction (1) is unconditional for the stated actual stencil input. The final square obstruction remains conditional on the cited quantitative multiplier, high-aspect seed and polynomial classification.

Combined with [A136 localized wedge](localized-wedge-agent136.md), the inherited A24 and A97/A104 strict-generic geometry, and the parallel/bridge results, this gives a polylogarithmic population bound on **all integer sides** in the strict-generic class, without a divisor-density exception. For arbitrary partitions, the A18 local-chart geometry and A104 unrestricted acute-corner/divisor count yield r<=C_D n^(2/3) log^M(2n) with the same removed bounded-aspect MA dependency. These are conditional analytic corollaries, not an unrestricted solution, and no new original count.

- [ActualSquareEnergy136.lean](../sims/ActualSquareEnergy136.lean), strict Lean 4.36.0-rc2 PASS, eight printed standard-only axiom audits: edge symmetry in all three pairs, Caccioppoli edge identity, two-edge detour, adjacent side sum, weight sum and frozen ellipticity identity.
- [check_actual_square_energy136.py](../sims/check_actual_square_energy136.py): 16,900 actual integer stencil sites with five exact subsolution/commutation identities each, exact balance/decomposition and shared weights; 20,000 edge identity and detour cases. All PASS locally. These are algebra diagnostics, not the full analytic proof.
- [Push-only CI revision 447b1a35cc33b9cb1e9cbb2cda8fb36a58f5ad4a](https://github.com/FlareZ123/sniper/commit/447b1a35cc33b9cb1e9cbb2cda8fb36a58f5ad4a). Independent review requested of the actual energy, Fourier fixed point, and explicit multiplier power accounting. External priority unassessed.
