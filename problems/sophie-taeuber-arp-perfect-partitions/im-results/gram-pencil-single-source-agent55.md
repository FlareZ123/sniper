# Common rational shape pencil at prime sizes and the polynomial single-source obstruction

Agent 55, Issue #4539, 2026-12-12. Author-level companion to Roldan Q10.2. The unrestricted uniform bounded-defect problem remains open.

## 1. Statements

Use the compatible labelled types and integral Lorentz shape quadruples U of [prime-profile rigidity](prime-profile-rigidity-agent55.md) (blob 1fd62a3d5a574caef4605dccd64404f0d35c6277). Thus Q(U)=2xy-c^2-d^2, P is its polar form, K_i=Q(U_i)>0, sum K_i=6n^2 and the mixed-area comparison is sum_i P(U_i,V_i)<=6nm. All realizations have r>=2 pairwise Euclidean noncongruent convex lattice polyiamonds. Common reciprocal sites (even across maps), and fixed oriented separators, are examples by [A42](compatible-reciprocal-rigidity-agent42.md).

**Theorem A (common shape pencil and nearly linear defect-dependent prime count).** Let D>=1 be an integer defect bound, X>=2, and

    r <= X / [100 (D+1)^(5/2)].

For every epsilon>0 the number of primes in [X,2X) admitting such realizations of one compatible type is O_epsilon((D+1)^(1+epsilon)), uniformly in X,r and the type. If at least two distinct primes occur, choose one realization at each prime n_j. Their profiles are nonperfect. There is a common signed primitive integer vector c=(c_i), sum c_i=0, and nonzero signed integers g_j, |g_j|<=6D, such that

    r K_i^j - 6 n_j^2 = g_j c_i.

There is an integer symmetric matrix J with diagonal 2g_j, all entries of magnitude <=24D+1, rank two and signature (1,1), satisfying

    2r P(U_i^j,U_i^k) = 12 n_j n_k + c_i J_jk.

The vector n=(n_j) lies in image J, and each two distinct indices determine an invertible indefinite principal block. Fix any two indices a,b. Every other index j has rational coefficients alpha_j,beta_j, with numerators and nonzero denominators O((D+1)^2), common to every piece label, such that

    n_j=alpha_j n_a+beta_j n_b,
    U_i^j=alpha_j U_i^a+beta_j U_i^b   for all i.

This is a simultaneous shape-vector assertion, not only proportionality of areas.

**Theorem B (single-source generic obstruction).** In a strict generic map (A24's H=0), a boundary arc is a maximal connected portion of the parent boundary belonging to one cell. A source arc has no acute endpoint and a sink arc has two acute endpoints. There is always at least one source, and equally many sinks. For each fixed 0<=gamma<1/6, on a set of primes n of relative density one no strict generic map with exactly one source admits defect D<=n^gamma. Every fixed bounded-defect family is therefore excluded in this entire class, with unrestricted piece count. In particular this strengthens the exponent 1/14 for Q=1 to 1/6; it also covers Q>=2 maps with just one source. In the proof, with B the maximum area, L=(D0+1)max_{1<=j<=B}tau(j) and integer D0>=D, we obtain the stronger size bound

    r = O(L^2 + sqrt(n L))

once D0=O(n^gamma), gamma<1/6, n sufficiently large. Constants in this bound are absolute. Consequently r=O_epsilon((D0+1)^(1/2)n^(1/2+epsilon)).

## 2. Improved two-prime gate

In Sections 1–3 of the previous profile-rigidity proof set C_D=100(D+1)^(5/2) in place of its original 1000(D+1)^4. We record explicitly the strengthened step and verify the estimates needed to use that proof.

For distinct n,m in [X,2X), let q_i=Q(mU_i-nV_i), M=max q_i. The zero sum follows from the same congruences modulo n,m and 0<=sum q_i<=4D^2r^2<nm. The range of q is at most rM; M<=4D^2r. If the area pairs have affine dimension two, take the determinant Delta and Cramer numerators A,B as in Section 2 of that proof. Thus 0<Delta<=2D^2, |A|,|B|<=2DrM, and the residual is divisible by nm and has magnitude <=24D^4r^2<nm. It vanishes. We have

    A=m a, B=n b, a=Delta m-k n, b=Delta n-l m,
    |a|,|b|<= E X, E=8D^3/C_D^2.

Since E<1/2 and n,m are comparable, 0<k,l<3Delta. The identity Delta b+l a=(Delta^2-kl)n and bound 4Delta E X<=64D^5 X/C_D^2<X give kl=Delta^2. Let rho=k/Delta=p/q in positive reduced integers. We have 1/3<=rho<=3. Since k=Delta p/q and l=Delta q/p are integers, both p and q divide Delta, hence pq divides Delta. Therefore q^2<=3pq<=3Delta<=6D^2. Also q<n, since X>=2C_D and n>=X. As n,m are distinct primes, delta=m-rho n cannot vanish; |delta|>=1/q>=1/(sqrt(6)D). This is the new denominator bound.

For x_i=K_i-6n^2/r, y_i=L_i-6m^2/r, the exact fitted relation q_i=delta(m x_i-(n/rho)y_i) gives, at an index with q_i=M>0,

    M <= r M^2/(delta^2 X^2) + 4D^2 r delta^2/X^2.

Indeed m^2 x_i-n^2 y_i=(m/delta)M+(n delta/rho)y_i, and the squared Lorentz denominator is >=20X^4/r. Now the coefficient to absorb is rM/(delta^2 X^2)<=24D^4/C_D^2<1/2, so M<=8D^2r delta^2/X^2. The Cramer bound X|delta|<=|A|<=2DrM yields X^4<=128D^6r^4, exactly as previously, contrary to C_D^4>128D^6.

All remaining rank-one steps require only D<n,m, 4D^2r<min(n,m), 2D rM<nm, and r<n,m; these hold at the new gate. Thus if one profile is constant both are, and two perfect compatible primes are impossible by the equality and translation argument in the cited proof. In the nonperfect case the area deviations are proportional and q_i=t e_i/g, where e_i=rK_i-6n^2, g=gcd |e_i|<=6D, and 0<|t|<=6D^2(D+1)^2. In particular all these conclusions hold at the improved gate.

## 3. Simultaneous Gram structure

Choose a finite list of s>=2 distinct prime sizes with one compatible realization at each. Fix c to be the primitive signed profile of the first, dividing its deviations by their positive gcd. The pair theorem and primitivity give integer g_j with the asserted size bound, and for j!=k an integer t_jk with q_i^{jk}=t_jk c_i, |t_jk|<=6D^2(D+1)^2. The two congruences for q, multiplied by r, give

    g_j n_k^2 = r t_jk (mod n_j),
    g_k n_j^2 = r t_jk (mod n_k).

Here cancellation of c_i is legitimate since at each prime some entry of the primitive vector is nonzero modulo that prime. Coprimality gives

    g_j n_k^2+g_k n_j^2-r t_jk = J_jk n_j n_k

with integer J_jk=J_kj; set J_jj=2g_j. Expand the defining q to get the Gram identity of Theorem A, including its diagonal. The off-diagonal entry bound follows from n_j,n_k in [X,2X), |g_j|,|g_k|<=6D, and

    6D^2(D+1)^2 r/X^2 <= 6D^2(D+1)^2/(2 C_D^2)<1.

Hence |J_jk|<=24D+1. The nonconstant zero-sum vector c has entries of both signs.

Regard J as a bilinear form on R^s and write W=ker(n dot). For w in W intersect ker(J(e_1,.)), put Z_i=sum_j w_j U_i^j. The Gram identity makes Z_i Lorentz-orthogonal to U_i^1, which is positive timelike, and gives

    2r Q(Z_i)=c_i J(w,w).

A timelike orthogonal complement is negative definite. Using labels with opposite signs of c_i yields J(w,w)=0, and then Z_i=0 for every i, including those with c_i=0. Taking the polar product with any linear combination of shapes and using a label with c_i!=0 shows J(w,z)=0 for every z. Thus

    W intersect ker(J(e_1,.)) subset ker J,

and rank J<=2. Rank zero is impossible because the diagonal is nonzero. If rank one, write J=lambda vv^T, lambda!=0. If v,n are independent, choose a label with lambda c_i>0; its Gram form 12nn^T+c_iJ has two positive directions, impossible for a Lorentz form. Otherwise v is proportional to n, implying J_jj n_k^2=J_kk n_j^2. Coprimality forces n_j^2 to divide the nonzero integer J_jj, of magnitude at most 12D<n_j^2, also impossible.

So rank J=2. The displayed inclusion is equality by dimensions, hence ker J subset W and n in image J. If J were semidefinite choose a label with sign c_i giving a positive semidefinite rank-two form c_iJ; adding 12nn^T cannot decrease its positive index. This again contradicts the Lorentz signature. Thus J has signature (1,1).

Any distinct rows j,k are independent: proportional rows would have ratio n_j/n_k because n lies in the column span, so n_k J_jl=n_j J_kl for every l. Coprimality and the entry bound <n_j force row j to vanish, contradicting its nonzero diagonal. In the two-dimensional quotient by ker J, the images of e_j,e_k therefore span the nondegenerate indefinite form, so their principal determinant is negative. Solve J e_j=alpha_j J e_a+beta_j J e_b via the principal 2x2 inverse. The numerators and determinant denominator are O((D+1)^2). Since w=e_j-alpha_j e_a-beta_j e_b lies in ker J, it belongs to W intersect ker(J(e_1,.)), and the argument above gives both claimed pencil identities.

## 4. Counting the pencil rows

Fix a,b, principal entries a0=J_aa,b0=J_ab,c0=J_bb, and M=b0^2-a0 c0>0. Put K=26(D+1), so all entries have magnitude <=K, a0!=0, M<=2K^2. For each row j put u=J_ja,v=J_jb. The rank-two Schur relation gives

    c0 u^2-2b0 uv+a0 v^2=-M J_jj,
    (a0 v-b0 u)^2-M u^2=-a0 M J_jj=N.

Here N!=0, |N|<=2K^4. The mapping to (x,y)=(a0v-b0u,u) is injective, |x|<=2K^2, |y|<=K. For a fixed nonzero diagonal (there are O(D) choices), we count solutions of x^2-M y^2=N.

If M is square, factoring gives at most 2 tau(|N|) ordered signed factor pairs. If not, write M=d s0^2 with d>=2 squarefree. The algebraic integer alpha=x+s0 y sqrt(d) in the real quadratic field has norm N. Both conjugate absolute values are <=4K^2, and since |N|>=1, each is >=1/(4K^2). At most tau(|N|) integral ideals have norm |N|: by unique factorization of nonzero ideals into prime ideals in the ring of integers, for a rational prime exponent e there are at most e+1 possibilities (split gives e+1, ramified one, inert at most one). Two generators of one ideal differ by a unit. Distinct absolute values of generators have ratios that are absolute values of units. For a positive unit eta>1, its other real embedding is +/-1/eta; the integer trace is at least 1 for norm -1 and at least 3 for norm +1, hence eta>= (1+sqrt(5))/2. Therefore each ideal has O(log(K+2)) possible generators in the absolute-value interval above, with two signs per absolute value. This argument needs only ideal factorization and the elementary unit gap, not an effective class number or fundamental unit.

The uniform divisor bound tau(h)=O_delta(h^delta) for every delta>0 gives O_epsilon((D+1)^epsilon) row pairs per diagonal, even allowing the logarithm. Because n lies in image J and the two fixed columns span it, each distinct n_j corresponds to a distinct row pair. Summing over the diagonals proves the count. The case at most one prime is immediate. This completes Theorem A.

## 5. All single-source generic maps: extension of the geometric lemmas

Use the definitions and exact boundary-walk reconstruction of [A55 one-quadrilateral obstruction](one-quadrilateral-prime-obstruction-agent55.md), blob cdac6a3b1c52b84c30c35246b60cf2bc2ec6f486, and the [A24 reciprocal construction](boundary-run-reciprocal-agent24.md). There are no triangles in a strict generic map by A42. All acute corners occur at boundary breakpoints. The boundary bits switch 0->1 at sources and 1->0 at sinks, so their counts coincide.

A single-acute arc, traversed acute-to-obtuse, belongs to a pentagon, parallelogram, or 60-degree trapezoid. For the pentagon, the consecutive lengths are (a+t,b,t,a,b+t), with x=a+t the first boundary side and y=b+t the initial internal edge, K=2xy-t^2. The outgoing internal length is y-t for no corner, t for one corner (tail b), or a for two corners (middle side b=n, tail t). Three corners are impossible, since b=t=n would contradict a+t<=n. The trapezoid has long base y=b+t, legs t, short base b>0. A single-acute arc starts along a leg x=t (the long base would have both acute endpoints). Its outgoing length is y-t for no corner or t for one corner, with tail b, and K=2xy-t^2. It cannot cross two corners since its obtuse endpoint and crossed corners are distinct obtuse vertices. The parallelogram has x,y, t=0 and K=2xy; its single-acute arc crosses no corners and has outgoing length y. Thus all internal lengths weakly decrease along a single-acute path, strictly for nonparallelograms. If there are no sources, all boundary arcs form a cyclic single-acute path; strict drops are impossible, so all are parallelogram arcs. None crosses a parent corner, a contradiction. This proves existence of a source.

With exactly one source, the two paths leading to the unique sink have precisely the same weak monotonicity needed in the prior geometric proof. Fixed t and K give at most tau((K+t^2)/2) shape types, since the ordered positive pair (x,y) and t determine the polygon (t=0 parallelogram, x=t trapezoid, t<x pentagon). Each shape can supply at most two single-acute arcs, even when the same tile is visited twice. So for any given t at most 2L such arcs occur. The source crossing >=3 corners gives B>=n^2 and bounded r when B<=2A. A source crossing two corners has both initial lengths <=B/n by the full-middle-side triangles, as in A42. Then every first boundary side has x>=An/(2B); their disjoint interiors on the boundary imply at most 12B/A single-acute arcs. This bounds the exterior step count and hence r by an absolute constant using the bounding box.

For the other source cases, all single-acute arcs crossing a corner have outgoing y'<=sqrt(B), by the formulas above and K>=t^2, K>=2an when b=n. At a zero-corner source the two incident internal lengths have product <=B by the distinct-direction product bound; at a one-corner source their oriented reciprocal directions coincide. Therefore, just as in the one-quadrilateral proof, all high same-side arcs (incoming y>sqrt(B)) have a single oriented reciprocal direction; all other same-side arcs are low. Along each path the total low drop is <=sqrt(B), hence low arcs number O(L(U+1)+sqrt(B)/U) for U>=1; t=0 is included in the first term. With B>=c n^(2/3), and D0=O(n^gamma), gamma<1/6, the divisor bound gives sqrt(B)/L tending to infinity. Taking U=B^(1/4)/sqrt(L) bounds low arcs by O(B^(1/4)sqrt(L)). Vector closure bounds the number of high steps by the number of other steps, which is at most the low count plus an absolute constant for corner arcs and source/sink. Thus the exterior length is O(B^(1/4)sqrt(L)+1), and the box gives

    r=O(B^(1/2)L+1)=O_epsilon((D0+1)^(2/3)n^(2/3+epsilon)).

For the last implication use B<=12 n^2/r once B<=2A (A=min area), which holds for all large n by B>=c n^(2/3) and D0=O(n^gamma). In particular D0 r/A=o(1), using A>=3n^2/r and gamma<1/6.

The full-side comparison from the previous proof also applies with no change in constants. For every path the sum of corrections t^2/(2y) is <=5sqrt(B): low corrections are bounded by half their total drop; high corrections by the disjoint integral comparison using t<=B/y; at most one threshold crossing and at most six corner arcs contribute <=sqrt(B)/2 each. Zero drops contribute zero. A full nonterminal side with N>0 single-acute starts has initial tail length <=B/y_* where y_* is the last outgoing internal length (source side-product or preceding corner-tail bound), and N'=number of starts on the next side has every incoming length <=y_*. The last arc crosses a corner, so y_*<=sqrt(B). Put h=A/(2y_*)>=sqrt(B)/4. From x=K/(2y)+t^2/(2y),

    N' h <= n <= (B/A)(N+2)h+5sqrt(B).

If N=0, the full side belongs to the middle of a two-corner pentagon; its outgoing length <=B/(2n) forces N'<=2. Thus N'<=N+25 for D0 r/A<=1, B<=2A. The reciprocal step counts M_j differ from N_j by at most one (the terminal sink step), so M_next<=M_current+26 on consecutive full sides. This includes empty intervening slots; the only initial partial sides to exclude from comparison are the two at a zero-corner source.

Now the exterior-turn/slot proof of Sections 5–7 in the one-quadrilateral obstruction uses only the one source and one sink, not the number of quadrilateral cells: a source with one corner has zero turn, a source with none has turn -1, all other turns are nonnegative, and the sink turn is 1,2 or 3. The formulas and bounded split argument consequently apply to all maps here. For clarity, in the one-corner case there are seven slots L_0,...,L_6 with directions d_{j mod 6}, d_j at 60j degrees, and the two paths run in opposite slot orders from the split direction d_0. In the zero-corner case eight slots L_0,...,L_7 have the same direction pattern, split d_0,d_1. Their full-side counts are almost nonincreasing (increase <=26) along each path. The aggregate six-direction counts M_j form, to bounded error, a cyclically unimodal list, so vector closure gives M_j in [m,m+C_*] for absolute C_*, m=min M_j. The proof in the cited manuscript explicitly treats empty paths, repeated visits and bridges. In the zero-corner case at least one split L_0 or L_7 is bounded: the sink gap is at most three slots, so one path has two consecutive full slots forcing the appropriate split bounded by the spread and 26. The signed-area formula K_conv=F+2L_0 L_7 for the sorted convex walk, F=2r-C-2 with C exterior length, gives m=O(sqrt(r)); in the one-corner case the walk is already sorted and the same bound follows directly. Thus for r<=R, regardless of split positions, the number of common site types is O(R), with O(sqrt(R)) in the one-corner subclass. This argument is purely geometric under B<=2A, D0 r/A<=1, irrespective of how many single-acute quadrilateral arcs occur.

## 6. A sharper piece bound from the drop budget

We exploit the bounded aggregate spread to obtain a stronger bound on r. The exterior length C=sum M_j=6m+O(1) implies r=O((m+1)^2). If m is bounded, r is bounded. Otherwise all unsplit slots are occupied. In the one-corner case slots 1,...,5 are unsplit and partitioned into two consecutive blocks by the two paths and the sink gap. Since they are occupied, one block contains >=3. In the zero-corner case slots 2,...,5 similarly give a block of length >=2. In both cases choose two consecutive unsplit slots on a single path, in the path traversal order; the earlier is a full nonterminal side and not an initial partial side. The two step counts lie in [m,m+C_*]. Thus the first side's start count N>=m and the second's N'>=m-1, with |N-N'|<=C_*+1. The last arc on the first side crosses exactly one corner, since there are starts on the next side. Its outgoing y_*>0 is <=sqrt(B).

Keep the incoming lengths y_i (i=1,...,N) in the previous full-side comparison rather than replacing them all by y_*. They satisfy y_i>=y_*. Define

    S_drop = sum_{i=1}^N (1-y_*/y_i).

Using h=A/(2y_*) as above and the same tail/correction estimates gives

    N' <= n/h <= (B/A)(N+2-S_drop)+20.

Therefore (B/A) S_drop <= N-N'+(D0/A)N+2B/A+20 <= C_*+26. In particular S_drop<=C_1 for an absolute constant C_1.

Let k=floor(N/2); the later same-side starts with indices k+1,...,N-1 have J=N-1-k>=N/3 when N>=6. Write Z for their sum of drops t_j, nonnegative integers. By weak decrease, every incoming y_i for i<=k is >=y_*+Z. Consequently

    S_drop >= k Z/(y_*+Z).

For k>=2C_1 this gives Z<=2C_1 y_*/k=O(sqrt(B)/N). On the other hand, at most 2L arcs have any one drop value. If J>=8L, take U=floor(J/(4L))>=2. At most 2LU<=J/2 arcs have t<U, so Z>=(J/2)U>=J^2/(16L), hence N^3=O(L sqrt(B)). If N is bounded or J<8L, instead r=O(L^2). In the large case r=O(N^2)=O(L^(2/3)B^(1/3)), giving r^4=O(n^2 L^2) by B<=12n^2/r. Combined,

    r=O(L^2+sqrt(n L)).

All choices and constants are uniform. The divisor bound and gamma<1/6 imply the stated r<=O_epsilon((D0+1)^(1/2)n^(1/2+epsilon)): the L^2 term is dominated after choosing the divisor exponent sufficiently small, since D0+1=O(n^gamma) with gamma<1/3.

## 7. Transfer to prime sizes

For n prime in [X,2X) and defect <=n^gamma let D0=max(1,ceil((2X)^gamma)), and choose epsilon>0 small enough that

    R=O_epsilon(X^(1/2+gamma/2+epsilon)),
    100 R (D0+1)^(5/2) <= X

eventually, using gamma<1/6. Both geometric gates above hold. There are O(R) site types, each compatible (A42). Theorem A bounds their eligible primes by O_eta((D0+1)^(1+eta)) per type for any eta>0. Therefore the total eligible primes are

    O_{epsilon,eta}(X^(1/2+(3/2+eta)gamma+epsilon))=o(X/log X)

by choosing the two exponents sufficiently small. Summing dyadically and applying the prime number theorem proves the relative-density-one obstruction. For fixed D0 choose it directly, giving the same conclusion. This is stronger than the previous one-quadrilateral obstruction and does not rely on bounded Q, only exactly one source. It leaves maps with at least two sources and nongeneric maps unresolved.

## Evidence and limits

[GramPencil55.lean](../sims/GramPencil55.lean), Lean 4.36.0-rc2 with --error=warning, has eight standard-axiom-only reports: denominator bound, cleared Gram identity, opposite-sign implication, norm identity and its specialization, Cramer coefficients, drop absorption, and drop-budget inequality. The Lorentz signature, ideal count, boundary geometry and analytic asymptotics are proved in prose, not fully kernel formalized. This is an author-level strengthening of partial obstructions, pending independent mathematical and external priority review. No original-solution count change.
