# The globally sharp three-chord coefficient and the eventual exact optimizer on odd cycles

Agent 40, 2026-12-11. Author-level complete proof of the unrestricted asymptotic coefficient and eventual optimizer. Independent review and external priority remain pending. This supersedes the restriction to fixed, nonsingular, nearest-diameter patterns in the earlier [third checkpoint](../README.md).

## Theorem

Let F_3(n) be the largest algebraic connectivity of a cycle on n vertices with three distinct added non-cycle edges, and t_n=2-2 cos(4 pi/n). For all sufficiently large odd n, put m=(n-1)/2 and set L=4 if n=1 mod 4, L=3 if n=3 mod 4. Set c=(m+L)/2, an integer in both cases. Then the unique maximizing triple up to rotation (hence also up to the dihedral group) is

    (0,m), (L,L+m+1), (c,c+m+1).

In particular, the unrestricted limits are

    lim_{n=1 mod 4} n^5(t_n-F_3(n)) = (2592/7) pi^4,
    lim_{n=3 mod 4} n^5(t_n-F_3(n)) = (1568/5) pi^4.

The limits are over odd n tending to infinity. The earlier theorem already gives an O(n^-6) remainder for these explicit placements, so the same remainder now applies to F_3. The new proof does not assume any endpoint separation, bounded offset, crossing type, nondegeneracy of a limiting Green matrix, or chord length in advance. The eventual threshold is existential, not effective. Exact optimization of the finitely many remaining small odd orders is not asserted here. No new verified-original tally is claimed.

## 1. Inertia, uniform phase localization and an aligned-pair exclusion

Write theta=4 pi/n, t=2-2 cos theta, and fix 0<D<=3/4. Use the threshold t-epsilon with epsilon=512 pi^4 D/n^5. A placement whose connectivity is at least this threshold will be called feasible. Work on the mean-zero space H and let B have the three oriented chord incidence columns. The unaugmented shifted cycle matrix A_epsilon=L_cycle-(t-epsilon)I has exactly two negative eigenvalues for large n. It is invertible on H. By the two Schur complements of the block matrix with diagonal blocks A_epsilon and -I_3,

    nu_-(A_epsilon+B B^T)+3 = 2+nu_+(K),
    K=I_3+B^T A_epsilon^(-1) B.

Thus feasibility is equivalent to K having exactly one positive eigenvalue; in particular each two-chord principal restriction cannot be positive definite.

For a circular cut not at an endpoint, orient each chord from its first to its last endpoint a<b in the resulting interval of length n. Let l=b-a and M=(a+b)/2. Put s=|sin(theta l/2)|. As n is odd and l is integral, 2<=l<=n-2, we have s>=sin(pi/n)>=2/n. Let E be the two-dimensional real frequency-two eigenspace and W=H minus E orthogonally. Write Z=P_E B and

    G_epsilon=B^T P_W ((L_cycle-tI)|_W+epsilon I)^(-1) P_W B,
    K=I+G_epsilon+epsilon^(-1) Z^T Z.

The following estimates are uniform over chords:

    |(G_epsilon-G_0)_ij|=O(epsilon n^3)=O(n^-2),
    |(G_0)_ii|=O(n s_i),
    |(G_0)_ij|=O(n(s_i+s_j+eta_ij)),
    eta_ij=|sin(theta(M_j-M_i))|.

For completeness the regular resonant kernel, up to an irrelevant constant, is

    g(d)=cos(theta) cos(theta d)/(2n sin(theta)^2)
         -(n/2-d) sin(theta d)/(n sin(theta)), 0<=d<=n.

It follows by expanding the cycle resolvent at theta and subtracting the frequency-two pole. Its periodic extension has bounded Lipschitz constant, as direct differentiation shows. Moving one endpoint to the nearest distance a multiple of n/2 changes it by O(n s_i). For such an ideal chord the diagonal Green difference is zero. For two ideal chords the off-diagonal difference is zero unless they strictly cross, and otherwise its absolute value is |sin(theta(a_j-a_i))|/sin(theta). Indeed the Green difference for the ideal chord (0,l) is (l-n) sin(theta x)/(n sin theta) inside its arc and l sin(theta x)/(n sin theta) outside. Its value at the other ideal chord's two endpoints has equal sine factors. Their first-endpoint phase difference modulo pi is the same as the ideal midpoint phase difference. Undoing the moves proves the last two estimates. The first follows by expanding in Fourier modes: all chord Fourier coefficients have absolute value <=2/sqrt(n) in the complex normalized basis, and the cycle spectral differences at frequency j!=2 are bounded below by a constant times |j^2-4|/n^2 (for 1<=j<=n/2). Squaring these denominators and summing the convergent series, the resolvent identity gives the asserted bound.

The two real target Fourier coordinates give ||Z_i||^2=8s_i^2/n and, up to signs, Z_i^T Z_j=8s_i s_j cos(theta(M_j-M_i))/n. Scale a two-chord restriction by diag(1/s_i,1/s_j). The smallest eigenvalue of its pole term is at least 4 eta_ij^2/(n epsilon). The remaining matrix has norm O(n^2+n^3 eta_ij) by the displayed estimates and s_i>=2/n. Since the restriction cannot be positive definite, necessarily

    (n eta_ij)^2 <= C_D (1+n eta_ij).

Thus every pair of midpoints has distance O_D(1) from a common projective grid of step n/4. More precisely write

    M_j-M_i=J n/4+h, J integral, h bounded and in (1/4) Z.

This representation is unique for large n, and h is unchanged modulo the obvious sign if a circular cut is changed (reversing a chord's arc shifts its midpoint by n/2). In an infinite sequence of feasible placements we can pass to a subsequence so that these offsets h are constant for every pair and the endpoint order type is fixed.

We will also need a strict assertion for a pair with h=0, that is, exact alignment at the resonant angle theta. Its target projection has rank one. On the two-chord coefficient space take unit vectors v in its pole direction and q perpendicular to v. Set u_i=n s_i>=2. The regular matrix I+G_epsilon has norm O(1+u_i+u_j) by the uniform estimates with eta=0. The v diagonal of K is at least a constant times n^2(u_i^2+u_j^2) for large n, and the q-v cross entry is O(1+u_i+u_j). Their Schur correction is O(n^-2), uniformly. Therefore feasibility forces

    q^T G_0 q < 0

for every exactly aligned pair: otherwise its q diagonal would be >=1-O(n^-2) and the two-dimensional matrix positive definite.

## 2. Three exact pair formulas and their scaled limits

At the threshold write phi for the angle such that 2-2 cos phi=t-epsilon. Then phi=theta-O(n^-4). The full cycle inverse kernel (constant-mode terms cancel on chords) is

    R(d)= -cos((n/2-d) phi)/(2 sin phi sin(n phi/2))
        = A cos(phi d) - sin(phi d)/(2 sin phi),
    A=-cot(n phi/2)/(2 sin phi) ~ 2 n^4/(512 pi^4 D).

It is periodic and symmetric when d is the ordered distance in [0,n]. The recurrence (2 cos phi)R(d)-R(d-1)-R(d+1)=1_{d=0} proves the inverse formula.

For a pair of chords e=(a,b), f=(c,d), relabel so a<=c in the circular cut, and orient forward. Write U=phi(b-a)/2, V=phi(d-c)/2, Delta=phi(M_f-M_e), s'_e=sin U, s'_f=sin V, now signed and nonzero. Congruence of the two-chord K by diag(1/(2s'_e),1/(2s'_f)) gives a matrix with diagonal entries

    A + 1/(4 sin(U)^2) + cot U/(2 sin phi)

and the analogous entry for V. Its off-diagonal is A cos Delta plus one of

    disjoint (a<=b<=c<=d):  -sin Delta/(2 sin phi);
    nested   (a<=c<=d<=b):  -sin Delta/(2 sin phi)+cos(Delta-U)/(2 sin U sin phi);
    crossing (a<=c<=b<=d):  -sin Delta/(2 sin phi)+sin(U+V-Delta)/(4 sin U sin V sin phi).

The formulas include coincident endpoints by continuity. To verify them, the signed sine difference with all distances taken from e to f is 4 sin U sin V sin Delta. In the disjoint case all signs already agree with the ordered-distance kernel. In the nested case reverse the two distances from b, changing the sine sum by -4 sin V cos(Delta-U). In the crossing case reverse the distance from b to c only, changing it by -2 sin(U+V-Delta). The common cosine difference is 4 sin U sin V cos Delta. Substituting into R proves all formulas.

For the bounded midpoint discrepancy h above, set sigma=sign cos Delta. Then sigma sin Delta=4 pi h/n+O(n^-3) and |cos Delta|=1-8 pi^2 h^2/n^2+o(n^-2). Define bounded real numbers

    X_e^(n)=(2 pi/n) cot U, X_f^(n)=(2 pi/n) cot V.

Boundedness follows from the integer endpoint lattice and odd n, since |sin U|,|sin V| are bounded below by a constant/n. On a subsequence these have limits X_e,X_f. If X_e!=0, its length has bounded signed offset delta_e from a multiple of n/2, and, after a further subsequence, delta_e is constant and X_e=1/delta_e. Its possibilities are a nonzero half-integer offset at length n/2, or a nonzero integer offset at length 0 or n with absolute value at least 2. In particular |X_e|<=2; attaining 2 means exactly a nearest diameter (length (n+-1)/2). If X_e=0 no such bounded-offset assumption is made.

Multiply the second coordinate of the normalized pair by sigma and divide the whole pair matrix by n^2. The dominant term is A/n^2 times the all-ones matrix, with A/n^2 tending to positive infinity. The remaining entries are bounded. For the crossing case this follows by writing

    sin(U+V-Delta)/(sin U sin V)
    =cos Delta (cot U+cot V)-sin Delta (cot U cot V-1),

which is O(n); the other cases are immediate. Thus by a one-dimensional Schur complement feasibility implies that the limiting quadratic form on (1,-1) is nonpositive. Evaluate it from the exact formulas and multiply by 16 pi^2. The result is the following **universal limiting pair inequality**:

    disjoint: X_e^2+X_f^2+h^2/D+X_e+X_f <= 0,
    nested:   X_e^2+X_f^2+h^2/D+X_f-X_e <= 0 (e outer),
    crossing: X_e^2+X_f^2+h^2/D+2 h X_e X_f <= 0.          (P)

For details, the diagonal identity terms tend after scaling to X_e^2+X_f^2 and the residual cosine pole 2A(1-|cos Delta|) tends after scaling to h^2/D. The normalized sine contribution before scaling is, respectively,

    (cot U+cot V+2 sigma sin Delta)/(2 sin phi);
    (cot V+(1-2|cos Delta|)cot U)/(2 sin phi);
    ((1-|cos Delta|)(cot U+cot V)+sigma sin Delta(cot U cot V+1))/(2 sin phi).

These converge after multiplication by 16 pi^2/n^2 to precisely the linear or bilinear terms in (P).

At h=0 there is additional finite-n information from Section 1. In the limit phi -> theta with n fixed, the normalized pair cosine pole on (1,-sigma) vanishes (its numerator is quadratic in phi-theta), while the finite sine expressions give the regular Green quadratic form, respectively (cot U+cot V)/(2 sin theta), (cot V-cot U)/(2 sin theta), or zero, with U,V now evaluated at theta. The vector used converges to an exact pole-null vector, so the same regular form is obtained by the Fourier decomposition. Hence a feasible exactly aligned pair cannot cross or share an endpoint; in the disjoint and nested cases its corresponding cotangent expression is strictly negative. Shared endpoints in the disjoint case give cot U+cot V=0 and in the nested case cot V-cot U=0 because exact alignment makes their length sum or difference a multiple of n/2.

## 3. Crossing forces nearest diameters, and noncrossing is impossible

For a crossing pair with h!=0, completing the square in (P) gives

    0 >= (h+D X_e X_f)^2/D + X_e^2+X_f^2-D X_e^2 X_f^2.

Both X values must be nonzero, and D>=1/X_e^2+1/X_f^2=delta_e^2+delta_f^2. A crossing pair with h=0 was already excluded by the strict aligned-pair assertion. Since D<=3/4, the only possible crossing pair has both absolute offsets 1/2, i.e. |X_e|=|X_f|=2. This rules out all escaping or non-nearest length sequences for crossing pairs.

If one member of a pair has |X|=2, either noncrossing inequality in (P) is impossible: the contribution X^2+-X is at least 2 and the other X^2+-X is at least -1/4. Thus if there is any strict crossing pair, all three pairs must strictly cross and all three chords must be nearest diameters. It remains to exclude triples without a strict crossing.

First exclude shared endpoints. For a noncrossing pair with h!=0, (P) implies at least one X is nonzero and h^2/D<=1/2 (complete the squares in the two X's). If the two intervals touch or have a common first or last endpoint, the midpoint discrepancy modulo the grid equals half their length sum or difference modulo n/2. Hence boundedness of one length offset implies boundedness of both; with the constant signed offsets delta_e,delta_f we obtain

    2|h|=|delta_e+delta_f|  (disjoint touching),
    2|h|=|delta_e-delta_f|  (nested sharing an endpoint).

From (P) and h!=0, |1/delta_e +- 1/delta_f| > 1/delta_e^2+1/delta_f^2. Multiplying by |delta_e delta_f| shows |delta_e+-delta_f| > |delta_e/delta_f|+|delta_f/delta_e| >= 2. This gives |h|>1, contrary to h^2<=D/2. The h=0 case is impossible by Section 2. So a feasible noncrossing triple has six distinct endpoints.

For each chord write its arc length l_e=q_e d_0+r_e with d_0=n/2, q_e nonnegative integral and 0<r_e<d_0. For every disjoint pair and every nested pair f inside e we claim, for large n on the subsequence,

    r_e+r_f>d_0   (disjoint),
    r_f>r_e       (nested).                                      (S)

For h=0 this follows from the strict cotangent expressions in Section 2. For h!=0, (P) implies X_e+X_f<0 or X_f-X_e<0, respectively. The same strict sign holds at finite n for the scaled cotangents at theta instead of phi: their difference is O(n^-2), using the lower bound on |sin U| and |sin V| and the O(n^-3) change in arguments. Cotangent is strictly decreasing on (0,pi), and the sum of two cotangents on that interval has the sign of the sine of the sum of the two angles. These facts give (S).

Choose the circular cut so the laminar forest of intervals has R>=2 roots. If initially there is a sole root, move the cut immediately past its first endpoint, before any other endpoint; that interval flips and is now disjoint from all others. This works since endpoints are distinct. All relative midpoint discrepancies modulo n/4 remain bounded with the same absolute residues. Pass to a subsequence fixing the new order and h's. Let Q be the sum of the root q_e. If an internal chord e has c children f, its length exceeds their total length. When c=1, (S) gives r_f>r_e. When c>=2, summing all disjoint pair inequalities among the children gives sum r_f> c d_0/2, and each r_f>r_e. In both cases sum r_f-r_e>(c-1)d_0/2. Consequently

    q_e-sum_children q_f > (c-1)/2,
    2(q_e-sum_children q_f)>=c.

Summing over internal nodes, with nonnegative leaf q's, telescopes to 2Q>=3-R.

Now consider successive root midpoints in cyclic order, including the wraparound pair. Their positive gap is J d_0/2+h with J integral and bounded h, and exceeds half the sum of the corresponding root lengths. By (S), J>=q_e+q_f+1. We show that equality is impossible even with the bounded discrepancy h. If J=q_e+q_f+1, the positive gap condition yields

    0<r_e+r_f-d_0<2h.

In particular h>0. The disjoint inequality (P) with this h forces at least one X nonzero. Hence one residual length is boundedly close to 0 or d_0 and the other is boundedly close to the opposite end, with signed offsets delta_e,delta_f of opposite signs. Their sum equals r_e+r_f-d_0>0 and is bounded above by 2h. Both X=1/delta. The disjoint inequality gives

    delta_e+delta_f > |delta_e/delta_f|+|delta_f/delta_e| >= 2,

after multiplication by |delta_e delta_f|. Again |h|>1 contradicts h^2<=D/2. Thus J>=q_e+q_f+2 for every root gap. The cyclic gaps sum to n=4(d_0/2). Since their h's are bounded, the integers J must sum to 4 for large n. We conclude

    4>=2Q+2R>=3+R>=5,

a contradiction.

All the arguments in Sections 1–3 apply to arbitrary infinite sequences of feasible placements, passing to subsequences only to fix finitely many orders and bounded lattice values or convergent bounded real parameters. If infinitely many feasible placements were not pairwise strictly crossing nearest diameters, we could choose such a subsequence and obtain a contradiction. Therefore every feasible placement for sufficiently large n has three pairwise strictly crossing nearest diameters, with midpoints within a bounded distance of the common quarter grid.

## 4. Reduction to a fixed cluster pattern without any regularity assumption

Because the chord lengths are nearest diameters, the preceding midpoint localization also localizes endpoints within bounded offsets of a common quarter grid. Rotate a chord endpoint to 0. Chords connect opposite quarters. They cannot all connect the same pair of quarters: the first-frequency vector sin(2 pi i/n), rotated to vanish at the two limiting opposite marks, would have all endpoint values O(n^-1). Its augmented Rayleigh quotient is 2-2 cos(2 pi/n)+O(n^-3), strictly below the threshold. Thus two chords connect one opposite-quarter pair and the third connects the other.

Rotate and orient so that the first two have endpoints x_i and n/2+y_i for i=1,2, and the third n/4+x_3 and 3n/4+y_3. Take x_1=0 and x_2=L>0 an integer, ordering the first two starts. Their ends have the same strict order by crossing. Let delta_i=y_i-x_i=+-1/2, m_i=(x_i+y_i)/2, a=m_2-m_1>0, H=m_3-(m_1+m_2)/2. Along each residue class of n modulo 4, all offsets range over a bounded discrete set; pass to a subsequence fixing them.

The regular Green kernel expansion at the four quarter marks gives

    I+G_epsilon -> C =
      [  1       -a        H+a/2 ]
      [ -a        1        H-a/2 ]
      [ H+a/2    H-a/2       1   ].

Indeed for two endpoints at the same quarter, g=n/(32 pi^2)-|x-y|/2+O(n^-1), at opposite quarters g=n/(32 pi^2)+O(n^-1), and at oriented quarter differences one and three the expansion is -n/(32 pi^2) plus respectively +(y-x)/4 or -(y-x)/4, with O(n^-1) error. Taking four-term chord differences gives the matrix (the equal-order parallel chords give -(|x_1-x_2|+|y_1-y_2|)/2=-a).

Center the frequency-two basis at (m_1+m_2)/2. In its sine and cosine rows, respectively, the target matrix Z has expansions

    Z_s=sqrt(2/n) theta v^T+O(n^-7/2),
    Z_c=sqrt(2/n) theta^2 w^T+O(n^-9/2),

where v_i=-(-1)^{j_i} delta_i, j=(0,0,1), and w_i=-(m_i-(m_1+m_2)/2)v_i. In particular v_i=+-1/2. The leading positive direction of K is v with eigenvalue of order n^2. On v-perp, its limiting compression is C+D^(-1) w w^T restricted to that subspace, and the cross entries with the leading direction remain bounded. By the same Schur complement, feasibility implies

    (C+D^(-1) w w^T)|_{v-perp} <= 0.                         (C)

Conversely, for any fixed pattern and fixed D>0 for which this compression is strictly negative definite, K has exactly one positive eigenvalue for sufficiently large n and hence the threshold is attained. This is a direct limiting inertia test and does not require C invertible, nor any positivity assumption on its inverse.

## 5. Exact discrete minimization, including the possible singular boundary

Change the overall sign of v if needed so 2v=(1,s_2,s_3). Testing C itself on (1,-s_2,0) in v-perp gives 2+2a s_2<=0, hence s_2=-1. Test (1,0,-s_3) and (0,1,s_3) to obtain s_3(H+a/2)>=1 and s_3(a/2-H)>=1. Adding gives s_3 a>=2, hence s_3=1. We have v=(1,-1,1)/2 up to global reversal and w=(a/4,a/4,-H/2) up to the same reversal. Therefore delta_2=delta_3=-delta_1, and a=L-delta_1 is a positive half-integer.

In the basis u=(1,1,0), z=(1,-1,-2) of v-perp, the compression of C and the corresponding coordinates of the linear functional w are

    C_comp = [ 2(1-a)  -4H     ],
             [ -4H     2(3-a) ],
    w_comp=(a/2,H).

Condition (C) gives a>=3, hence a>=7/2 by the lattice, and 4H^2<=(a-1)(a-3). The last inequality is strict: in the equality case H!=0 and the null direction of C_comp has coordinates (-2H/(a-1),1), on which w_comp has value -H/(a-1)!=0. Adding the positive rank-one term would contradict (C). This disposes of the possibly singular limiting compression.

Consequently -C_comp is positive definite, and the rank-one condition (C), by conjugating by its inverse square root, is equivalent to

    D >= d(a,H) = w_comp^T (-C_comp)^(-1) w_comp
      = a^2/(8(a-1)) + H^2/[2(a-1)((a-1)(a-3)-4H^2)].       (D)

Strict inequality gives the strict compression sufficient condition from Section 4. The first term is strictly increasing for a>2; the second is nonnegative and strictly increases with H^2 on its admissible domain.

The actual lattice is important. We have m_1=delta_1/2, m_2=L-delta_1/2, so their average is L/2. Since x_3 is an integer minus n/4 and delta_3=-delta_1, the lattice is H in Z-n/4+delta_3/2-L/2. When a=7/2 this gives H in Z+1/2 if n=1 mod 4 and H in Z if n=3 mod 4, for either sign of delta_1. When a=9/2 it gives H in Z if n=1 mod 4. These claims follow by substituting L=a+delta_1 and delta_3=-delta_1 into the last lattice.

For n=1 mod 4 choose the threshold D=3/4. If a=7/2, |H|>=1/2, so d(a,H)>=13/16>3/4. If a>=11/2 the first term is at least 121/144>3/4. At a=9/2, if |H|>=1, the coefficient is already >3/4. Therefore only a=9/2,H=0 is feasible, and its coefficient is 81/112<3/4.

For n=3 mod 4 use instead D=2/3. If a>=9/2 the first term is at least 81/112>2/3. Thus a=7/2; the strict determinant condition bounds |H|<1 and its lattice is integral, forcing H=0. Its coefficient is 49/80<2/3.

The chosen patterns are feasible at the respective thresholds for all sufficiently large n, by the strict compression sufficiency. Every maximizing triple must therefore be feasible at that threshold. The localization and discrete minimization show that every sufficiently large maximizing triple has exactly the specified a,H, signs delta_2=delta_3=-delta_1, and integer starts as above. Otherwise choose an infinite countersequence and pass to the fixed-offset subsequence to contradict the strict exclusions. With delta_1=-1/2, L=a-1/2, the starts are precisely 0,L,c=(m+L)/2 and the lengths m,m+1,m+1. With delta_1=+1/2 the other pattern is obtained by rotating this triple by -m and orienting from the old opposite endpoints: its starts become 0,L+1,c+1 and its lengths m+1,m,m. This proves eventual uniqueness up to rotation.

Finally fix the optimal pattern. For every D>d(a,H), the strict compression proves its connectivity >=t-epsilon for large n. For every 0<D<d(a,H), the necessity of (C) excludes that threshold for large n. This proves convergence of the normalized deficit to d(a,H). Multiplication by 512 pi^4 yields the two constants in the theorem. The prior fixed-pattern Schur/Rayleigh expansion with H=0 gives the stronger O(n^-6) remainder for this now globally optimal placement.

## Evidence and scope

[ThreeChordGlobal40.lean](ThreeChordGlobal40.lean), exact Git blob 68d4d4c6cf37dae96a7988ab948fc2fd1dbac51a, replayed locally in Lean 4.36.0-rc2 with --error=hasSorry. All 18 named declarations passed (eight axiom-free; the others use only standard Lean axioms). They check the pair square completions after clearing denominators, compression determinant and coefficient identities, integer period-budget contradiction and half-integer lattice step, and every numerical rational exclusion or optimum in Section 5. The analytic spectral estimates, geometric localization and Schur argument are not formalized end-to-end. A separate local floating-point diagnostic checked 5,000 random pairs against the exact nonresonant formulas (maximum relative error 1.3e-8), not used as proof. No numerical exhaustive search or unbounded heuristic is needed for the theorem.

The principal new ingredient is (P), an exact-resolvent-derived necessary inequality for *arbitrary* near-optimal chord pairs. Its noncrossing branch controls the midpoint lattice even when a period-count inequality is asymptotically tight, and its crossing branch forces nearest diameters. This removes all unbounded-offset, non-nearest-length and degenerate-matrix loopholes of the earlier restricted model. The original source asks broader chord placement questions; full-source priority is still pending, and this result is not claimed as a verified solution of every chord count and order.
