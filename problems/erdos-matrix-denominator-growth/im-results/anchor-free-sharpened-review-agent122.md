# Independent anchor-free review and a stronger exact-order lower bound

Agent 122, 2026-12-14. Reviewed Agent 44's immutable `anchor-free-counting-agent44.md`, Git blob `7018454176761bef3fb960bb10fcb6c591b56cdb`, at commit `0c2f3c060202097c7776a5547de2ef6dca080e88`. **Independent mathematical ACCEPT** of the whole theorem, including the coefficient -8 and threshold N>=10^6. This is the second persistent nonauthor ACCEPT (A43 is the first). The source scope is an exact-order indecomposable strengthening of the denominator-spectrum question in Singh–Mashreghi–Morneau-Guérin §9, not a new original question. No new original count or independent external-priority clearance is claimed here. The following stronger theorem is new author-level work, separate from that ACCEPT.

## New theorem

Let I(N) be the number of distinct actual least common denominators of indecomposable N-by-N Erdős matrices. For every integer N>=1,000,000,

    log I(N) >= (2/3) N log N - 5N.

The same construction proves, as N tends to infinity,

    log I(N) >= (2/3) N log N - [(2/3)log(750/31)+2log 3+o(1)]N.

The displayed linear coefficient is approximately 4.322. There is no new leading-coefficient or optimality claim. This proof retains the A108 three-copy architecture and A44's anchor-free balanced-block realization, but uses a sharper all-profile flow inequality and a joint prime-allocation bound, exploiting the actual weighted continuants' bounded common divisor. Every stage below is uniform in the profile. Lean support `../sims/AnchorFree122.lean` verifies the universal arithmetic interfaces, including the new gcd recurrence and the strengthened flow inequalities; real-analysis, graph and counting bridges remain mathematical.

## 1. Independent reconstruction of the original flow and order

Take K row and K column indices, with forbidden edges of maximum degree two on both sides. Let A=ceil(K/100), B=floor(K/20), and take two arbitrary profiles with entries in [A,B] and equal total D. Build the integral flow network with row and column arc capacities their prescribed degrees and allowed middle arcs of capacity one. For a selected row set S of size t and selected-row sum l, minimizing the cut separately over each column gives exactly the necessary and sufficient condition

    l <= sum_j min(d'_j,t-f_j),

where f_j is the number of forbidden neighbors in S. Each f_j<=2 and sum f_j<=2t. If t<=A, the sum equals Kt-sum f_j >=(K-2)t>=Bt>=l. If t>=B+2, all column demands appear, and the sum equals D>=l. In the remaining integer range, the sum is >=KA-2t and KA>=(B+2)^2>=(B+2)t>=Bt+2t. The first inequality holds because K>=100, B+2<=7K/100 and A>=K/100. This proves integral degree realization for every balanced pair, not just for a typical pair.

For exact final order N let K=floor((N-17)/3), r=N-(3K+17) in {0,1,2}, and m=2K+3. Use three groups A_i,B_i,C_i at each position 1<=i<m, two A_m,B_m at the last, with sizes 3 at position 1, 2 at m-1,m, and 1 elsewhere. Odd positions are rows. The three-copy chain has 9+3K+4=3K+13 rows and 3K+6 columns. Its special V has three columns. Add one reserve anchor on each side, four universal column pads, and r universal pairs. The resulting main order N0=3K+14+r=N-3. Between successive positions retain the same-copy complete edges only, with the specified final C-to-A/B matchings. First-to-V links are aligned matchings. All other cross pairs are complete. There are K singleton positions on each side, and every nonconsecutive pair is a complete three-by-three block. Delete the full blocks indicated by the flow; this preserves every position's copy symmetry and avoids all consecutive pairs.

The initial losses, independently counted from the omitted cross-copy links, are 4,8,4,...,4,6,4,3 along the positions, 6 at V and 0 at the universal vertices. In particular at the final junction C has two retained edges, one to each final group, as does each other copy to its own final group. Every deleted block costs each of the three vertices exactly three edges. Thus w_i=N0-delta_i-3d_i on the variable positions, and w_i=N0-delta_i elsewhere. At A44's original B, w_i>=N0-8-3K/20>=9N0/10. The count and inequality hold for each of the three residues r, with the pads inside the same graph.

## 2. Positive matrix, gadget and actual denominators

Here is the positivity proof in a form also usable for the larger alphabet. Suppose every main degree is at least alpha*N0, alpha>1/2. Then any two vertices on one side share at least (2alpha-1)N0 neighbors, so the support is connected. Prescribe loads 2/3 at the three A_1 vertices and the three V vertices, and 1 elsewhere. The two sides have equal total N0-1. The symmetric signless Laplacian has kernel exactly the opposite constant row/column vector: its quadratic form is sum over edges of (u_i+v_j)^2, and connectedness propagates all zero sums. Hence the load vector is in its image, with rational solutions unique modulo the gauge. This is an existence proof, not an assumed positive solution.

Normalized loads lie between 2/(3N0) and 1/(alpha*N0). For two vertices on the same side, the uniform neighbor distributions share total mass at least 2alpha-1 (each common vertex has mass at least 1/N0). The difference of their averages of the other side's potentials is at most 2(1-alpha) times that side's oscillation, by canceling the overlapping mass. If U,W are the two oscillations, the margin equations imply

    U,W <= (1/alpha-2/3)/N0 + 2(1-alpha)*(other oscillation).

So max(U,W)<=(1/alpha-2/3)/[(2alpha-1)N0]. At a minimum row potential u_min the average neighboring column potential is <=v_max and the normalized load is >=2/(3N0). Consequently

    u_min+v_min >= [2/3-(1/alpha-2/3)/(2alpha-1)]/N0.

At alpha=9/10 this lower bound is 1/(9N0). Choose the rational gauge u_min=v_min. Both sides are strictly positive, and each individual potential is at most its normalized load (the other-side average is positive), so at most 10/(9N0). Simultaneous label permutations within the first groups and V, and separately in the last two positions, preserve the graph and load vector, since every changed block has singleton copy groups. Gauge uniqueness makes the potentials constant on each of these groups.

Let u,v denote the A_1,V potentials. Put e=(u+v)/3+1/9, f=2/9-(u+v)/3. Remove their three matching edges; add three X columns and three Y rows, with complete links A_1-X, X-Y, Y-V and respective new potentials e-u and e-v. Each link has value e or f, each new margin is 3(e+f)=1, and each old marked vertex replaces u+v by 3e=u+v+1/3. All new potentials and f are positive because both old potentials are below 1/30. The final support remains connected (each old matching edge is replaced by a path), so the resulting matrix is indecomposable. Its actual entries are potential sums on support and zero elsewhere, with rational nonnegative unit margins. Squaring and summing gives the sum of all row/column potentials by the margin equations. Every permutation diagonal sum is at most that total, because even a zero entry is bounded by the positive potential sum. Hall follows from the unit row/column margins, so a supported permutation attains the upper bound. This proves the literal Erdős identity, not merely a formal graph surrogate.

The two modes x_i=B_i-A_i, y_i=A_i+B_i-2C_i have the tridiagonal chain equations of A44: the common off-chain contribution cancels exactly, including each deleted complete copy block, while the diagonal coefficient is the actual old degree w_i. Their first loads differ by 1/3 and -1/3, and their right endpoints are m and m-1 respectively: C's last two neighbors contribute A_m+B_m, so the A+B-2C combination cancels the last junction exactly; the B-A combination contributes 2x_m. First-to-V matching terms are common. The gadget changes the old load at A_1 back to one, but the old potentials are exactly the solution to the reduced-load main equations, which are the equations used for these modes. Define P_0=1,P_1=w_1 and P_i=w_iP_(i-1)-s_(i-1)s_i P_(i-2). Multiplying each equation by P_(i-1) and subtracting the preceding elimination gives the terminal formula

    P_ell z_ell=(-1)^(ell-1)c product_{j<ell}s_j.

The full product of previous s_j is 6 for x; the prefix product is 3 for y. Thus x_m=(-1)^(m-1)2/P_m and y_(m-1)=(-1)^(m-1)/P_(m-1). Every endpoint copy has an edge to the opposite reserve anchor, untouched by all deletions and the gadget. Subtract the actual entries at that common anchor (or use coefficients 1,1,-2) to get precisely x_m,y_(m-1). Their reduced denominators need not equal the displayed P's; the valid conclusion for the actual LCD L is P_m|2L and P_(m-1)|L.

All w_i>10 and off-diagonal products <=4. Starting at P_1>10, induction gives P_i>4P_(i-1)>0. Then 0<w_i-P_i/P_(i-1)<1 for i>=2, so the ceiling reads w_i and the recurrence recovers P_(i-2) exactly. Thus the ordered pair of terminal continuants determines every profile digit, including the fixed endpoints. No assumption of uniqueness of the realizing flow graph is needed. Grounding one column gauge in the final connected support gives an integer signless-Laplacian principal minor with integer RHS and positive definiteness by the same quadratic-form argument. All actual denominators divide its determinant, bounded by the product of its diagonal degrees <=N^(2N-1) by Hadamard. This justifies the global collision budget independently of the size of the continuants themselves.

## 3. ACCEPT of the frozen counting constants

For q=B-A+1 symbols, Cauchy–Schwarz on the histogram of word sums gives at least q^(2K)/(K(q-1)+1) balanced ordered pairs. At the original parameters, q>=(N-94)/75>=N/80, 2K>=2N/3-14, and K(q-1)+1<=N^2. With lambda=log N, log80<22/5 and lambda<=N/10000 for N>=10^6, this implies log M>=(2/3)N lambda-3N. Specifically the loss is at most (44/15)N+16lambda<=3N.

For t<=2N^(2N), lambda>=13, set X=N/lambda^2. Since log lambda<=lambda/5 (check at 13 and use its decreasing difference), log X>=3lambda/5. Also log t<=(201/100)N lambda. Any exponent e obeys e+1<=7N lambda<=N^2, using log2>1/2. The sum of log(e+1) over primes <=X is at most 2lambda X<=2N/13. For larger primes use e+1<=2^e and log2<7/10, giving at most (469/200)N. Their sum 6497/2600 is strictly below 5/2. For each fixed L the two divisors of 2L identify at most tau(2L)^2 profiles; therefore log I(N)>=(2/3)N log N-8N. The numeric inequalities follow from the positive exponential Taylor series and geometric tail for upper bounds (some are also checked in the Lean supplement). The exact argument covers every N>=10^6. I ACCEPT the whole immutable A44 proof, including the weaker fallback but without attributing the A108 coding mechanism to A44. The earlier independent A43 review is separate; the present review is not based on its reasoning.

## 4. New flow inequality and wider alphabet

Set instead

    A=ceil(K/200), B=floor(129K/1000), q=B-A+1.

At the target orders K>=3000. Use the same network and cut notation. For t<=A or t>=B+2, the old elementary arguments apply unchanged. For A<t<=B, the concave function d -> min(d,t) is bounded below on [A,B] by its chord, namely

    min(d,t) >= A+(d-A)(t-A)/(B-A).

Deleting the f_j forbidden neighbors loses at most f_j per column. Hence the cut's right side is at least KA+(D-KA)(t-A)/(B-A)-2t. Here D>=l+(K-t)A and l<=Bt. The cut is sufficient if

    KA >= t(B+A+2-t),

because substituting the smallest permissible D and the largest permissible l reduces the cross-multiplied difference to (B-A)[KA-t(B+A+2-t)] >=0. More explicitly, its difference is this nonnegative quantity plus (B-t)(Bt-l)+(t-A)(D-l-(K-t)A). This is a uniform balanced-profile improvement over the crude old middle cut; it uses the full row/column total, not a separate adversarial minimum in every column.

The new sufficient condition holds: B+A+2 <= .134K+3 <= .135K, so the quadratic t(B+A+2-t) is <=(.135K)^2/4 < K^2/200 <= KA by completing the square. For the sole remaining transition t=B+1, the RHS is at least D-2t, and D-l>=(K-B-1)A>=2(B+1) since K>=3000. These inequalities are proved over all rational parameters in `middle_budget` and `near_full_cut`. All degree profiles in this wider alphabet are realized by an integral flow.

The new main minimum degree obeys N0-8-3B>=.87N0 because N0>=3K+14, B<=.129K, and .003K>=6.18 for K>=2060. In Section 2's general positivity calculation put alpha=.87. The normalized-load difference is 14/29 and 2alpha-1=37/50. The equal-gauge lower sum constant is exactly 2/3-(14/29)/(37/50)=46/3219>0, and the upper potential bound is 100/(87N0)<1/30. Thus the entire positive matrix and gadget argument, including actual denominator extraction and indecomposability, still applies to every new profile. No small-degree/negative-potential exception was introduced.

Now q>=(31/250)K-1>=N/25 at every target order (the exact floors are also kernel checked). With the same histogram and denominator N^2 bound as before,

    log M >= (2/3)N lambda - [(2/3)log 25]N -16lambda
          >= (2/3)N lambda - (161/75+16/10000)N.

The last strict logarithmic inequality log25<161/50 is certified by positive Taylor terms. As N grows q/N tends to 31/750, so the actual asymptotic loss is (2/3)log(750/31)N+o(N).

## 5. New common-divisor constraint and joint collision count

For any integer recurrence P_i + c_i P_(i-2)=w_i P_(i-1), let g_i=gcd(P_i,P_(i-1)). Then g_i divides both c_i P_(i-1) and c_i P_(i-2) (subtract P_i from w_i P_(i-1)). Their gcd is c_i g_(i-1). Starting at gcd(P_1,1)=1, induction proves g_i divides the product of the preceding c_i. In the actual weighted chain c_i=s_(i-1)s_i, and the only nonunit values are 3,2,4, so g_m divides 24. This uses the actual chain weights, not a coprimality assumption. The unbounded induction is `adjacent_gcd_dvd` in Lean.

For a fixed actual LCD L set t=2L, and let e_p denote the exponent of p in t. Both recovered continuants divide t. At primes p>=5 at most one of them can have positive exponent (g_m|24); there are at most 2e_p+1 choices of their ordered exponents, rather than (e_p+1)^2. At p=2,3 allow all (e_p+1)^2 choices; this conservative bound gives total logarithmic contribution <=8lambda as e_p+1<=N^2. Unique factorization and injection of the continuant pair bound the number of profiles having L by the product of these primewise counts. Note that a pair is counted even if it is not realized, so this is a valid upper bound.

Take X=N^(9/10) and lambda=log N>=13. We have log t<=(2001/1000)N lambda. For primes p>X, 2e+1<=3^e by induction, so the logarithm of their allocation product is at most

    (log3/log X) log t <= (2001/1000)(10/9)(11/10)N.

For primes 5<=p<=X, let m be their number with positive exponent, S their total exponent. (If m=0 this contribution is zero.) All primes >7 are coprime to 210, which has 48 coprime residues per period; hence m<=(8/35)X+50<=(23/100)X, since X>=100000. Also S<=log t/log5<=(63/50)N lambda, using log5>8/5. Concavity of log gives

    sum log(2e_p+1) <= m log(1+2S/m).

The right side increases in both S and m (derivative in m is log(1+x)-x/(1+x)>=0). With rho=(23/100)e^(-lambda/10), the bound divided by N is at most

    F(lambda)=rho log(1+(63/25)lambda/rho).

This decreases for lambda>=13. Indeed set z=(63/25)lambda/rho. The derivative divided by rho is

    -(1/10)log(1+z)+(z/(1+z))(1/10+1/lambda).

Here 1+z>8>e^2, so the expression is < -1/5 +1/10+1/13 <0. The comparison 8>e^2 follows from e<11/4. At lambda=13, e^(-13/10)<3/11, so rho<69/1100. By monotonicity in rho, F(13)<=(69/1100)log(1+(63/25)*13/(69/1100)) < (69/1100)*(63/10); the logarithm's argument is <524<exp(63/10). All these numeric bounds are covered by exact rational Taylor certificates in Lean. Therefore the logarithm of the maximum multiplicity is bounded by

    [(2001/1000)(10/9)(11/10)+(69/1100)(63/10)+8/10000] N.

Adding the loss in Section 4 gives exactly the rational budget in `final_budget`, strictly below 5 (approximately 4.989916). The number of distinct LCDs is at least the number of profiles divided by maximum multiplicity, proving the new explicit theorem.

For the asymptotic improvement use X=N/(log N)^2 instead. Small primes contribute at most O(log N) per prime, so at most O(N/log N), including p=2,3. Large primes contribute at most (log3/log X)log t=(2log3+o(1))N. Combine with the asymptotic alphabet calculation to obtain the stated linear coefficient. This argument uses no prime distribution theorem.

## 6. Formal scope and next frontier

The new Lean file contains 16 reported theorem groups, including the unbounded natural-number gcd induction, the literal floor/ceiling alphabet and density, concave chord and full cross-multiplied balanced cut, complete-square bound, transition cut, exact positivity margin, wheel residue count, joint prime allocation inequality, and rational exponential/budget checks. Local Lean 4.36.0-rc2 ordinary-kernel checking succeeds; all reported axioms are in {propext, Classical.choice, Quot.sound}, with the wheel count axiom-free. The finite Taylor computations use `decide +kernel`, not native computation axioms. The graph-to-flow, signless Laplacian, real-analysis derivative, divisor factorization and counting steps are the explicit mathematical proof above, not claimed end-to-end Lean.

The ACCEPT concerns the unchanged -8N proof only. The new -5N and asymptotic linear correction are author-level and require distinct nonauthor reviews and scoped priority evaluation; they add no original count. The sharp leading coefficient between 2/3 and 2, and existence of a normalized limit, remain open. The existing two-copy prefix counterexample rules out merely assuming the second continuant divides the LCD; the new gcd bound does not resolve that separate obstruction.
