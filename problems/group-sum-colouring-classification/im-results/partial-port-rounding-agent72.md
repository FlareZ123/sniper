# Partial-port exterior transfer closes the fixed-degree maximal-connectivity rounding frontier (Agent72)

## Theorem

Fix integers 3<=s<D. For all sufficiently large prime powers j=p^k, uniformly over the prime p and common finite Abelian group order h, the exact minimum unbalanced distinguishing order for all-label group-sum colour counts with first torsion discrepancy j is

    U_{D,s}(j)=j+2ceil(sj/(D-s)).

It is attained by a simple bipartite graph of vertex connectivity exactly s, all larger-part degrees s and smaller-part degrees in [s,D]. The new case is odd p dividing s(s-1), including D<=q outside the prior fixed-orbit/twin class. Together with the earlier s=2 and even-h results this gives every fixed 2<=s<D. No prescribed girth beyond bipartiteness, no finite-small-j claim, no new original-problem count. Independent review and scoped external priority pending.

More precisely, for every sufficiently large integer j and each odd prime p, the constructed graph has |c(G)|_p valuation <=log_p(C(s,D)j), where c(G)=[z]P_G(z). The explicit finite constant below is independent of p and j. A signed sum of only t! holonomies, with t in {s,s-1,s-2}, has a p-unit repeated transfer factor and a nonzero affine residual factor. The key is to antisymmetrize only t ports, letting the remaining left vertices share colours.

## 1. Degree-correct blocks and robust ring

Let r=D-s, j=ar+h0, 0<=h0<r, e=ceil(sh0/r), m=max(2,ceil(s/r)), and assume a>=m+2. The required part sizes are x=sa+e, y=Da+e+h0. Take a-m-1 regular copies of K_{s,D} and one residual block. In each regular copy label its s left vertices A_1,...,A_s and choose t distinct right ports P_1,...,P_t with 2<=t<=s and 2t>=s. Delete the t edges A_i P_i. The remaining ordinary D-t right vertices are complete to A.

For the residual block construct a cyclic-window graph C on x_C=sm+e left positions and y_C=Dm+e+h0 right vertices. At position i place l_i=floor((i+1)y_C/x_C)-floor(i y_C/x_C) right clones of the s consecutive left positions starting at i. Each l_i>=1; every left degree lies in [s,D], since the sum of s consecutive multiplicities is floor or ceil(s y_C/x_C). At least s distinct positions have two clones: if y_C/x_C>=2 every window does, otherwise the number with two is y_C-x_C=rm+h0>=s. Also x_C>=2s. Choose s such positions deterministically and preserve one designated full clone at every position. For each chosen position w_i, remove the edge from its first left vertex C_i to one extra clone Y_i. Add one new copy of K_{s,D} with A and t ports P as before, and an ordinary right vertex Y0. Remove all A_i Y0 and insert A_i Y_i and C_i Y0 for i=1,...,s. Delete the t matching edges A_i P_i. The residual block has left size s(m+1)+e, right size D(m+1)+e+h0. All edits preserve degrees before the outer matching deletion. Use disjoint vertex sets.

There are L=a-m>=2 blocks; arrange them in a cycle and insert a bijective matching from the first t A vertices of each block to the t ports of the next. All degrees are restored, all graphs simple (even for L=2), bipartite and exact size. The total deficit Dx-sy=re-sh0 is in [0,r). Simultaneous permutations of the selected A and P labels are symmetries of each regular block.

### Connectivity for every matching

Delete any set S of fewer than s vertices. In C the surviving left vertices are connected through designated full clones alone. For consecutive survivors at forward distance d<=s-1, at least s-d distinct full clones contain the pair; if none survive, the d-1 intervening left deletions and s-d right deletions use the entire s-1 budget. When d>=s the intervening left deletions already use that budget (d=s). If any left position is deleted, at most one gap can fail, since a failing gap uses all left deletions; a gap with d=1 would need s-1 right deletions instead. If no left is deleted, two different adjacent pairs have distinct sets of s-1 containing clones (x_C>=2s), so at most one pair can fail. The surviving cyclic sequence minus at most one adjacency is connected.

In a regular block all surviving A are internally connected: any surviving ordinary right vertex joins them. If none survives, at least D-(s-1)>=2 distinct ports survive. With at least three surviving A, their neighborhoods overlap and cover all surviving A. With two surviving A, at most one right was deleted; if t<s at least two ordinary rights existed, a contradiction. If t=s and the sole ordinary right is deleted, all s>=3 ports survive and one omits neither A. With one A the assertion is trivial.

In the residual, consider the A and its D-1 internal rights (ports and ordinary except Y0). If <=s-2 deletions occur there, the same argument works: without a surviving ordinary right, at least (D-1)-(s-2)>=2 ports survive. For two surviving A, all s-2 deletions would be left, so if t<s an ordinary right exists (D-t-1>=1) and survives, and if t=s at least three ports survive. For >=s-1 deletions in this region, C is intact and each surviving A_i joins it via Y_i. Otherwise the A are internally connected and the s disjoint links A_i Y_i ensure some surviving link to C. If <=s-2 C left vertices are deleted, every surviving Y_i retains a C neighbor. If exactly s-1 C left vertices are deleted, all links survive and at most one marked Y_i loses all its C neighbors, because the s-1 consecutive neighborhoods (after removing w_i) are distinct. Thus the residual surviving left vertices are connected.

Every interblock matching has t disjoint edges. All such edges have globally disjoint endpoints (outgoing A and incoming P are separate). If the receiving A has >=2 survivors, each surviving port has an internal A neighbor. A failed link therefore requires t deleted endpoints. At most one such link can fail since 2t>=s. The only other case is s-1 deletions all in one receiving A: all incoming edges survive and at most one port misses the unique surviving A, so the incoming link works since t>=2; only the outgoing link might fail. Hence the block cycle minus at most one link connects all surviving left components. Every surviving right has s distinct left neighbors globally, at least one surviving. This proves vertex connectivity >=s; a right neighborhood of size s is a cut since x>s.

## 2. Partial-port colour matrices

For a block let H be its internal graph with all ports removed. It is connected: regular H=K_{s,D-t}; residual H has C connected by the designated clones, each A_i joined via Y_i, Y0 joined to C, remaining ordinary rights joined to A. Write X for the t distinct prescribed colours on the selected A vertices, and U for the s-t unselected A vertices.

Define a(z) as the number of colourings of H, for specified pairwise distinct colours on the selected A, with all U avoiding X. This is the polynomial P_{H+clique(selected)+all U-selected edges}(z)/(z)_t. Define b_i(z) similarly, with one additional fixed outside colour y distinct from X and with U avoiding y and X except the colour at selected index i. Introduce a new vertex of colour y, make it and selected A a clique, join y and all selected except i to U, and divide the resulting chromatic polynomial by (z)_{t+1}. These are integer polynomials because the falling factorials are monic and divide the respective chromatic polynomials. Colour symmetry makes the values independent of the actual prescribed colours.

For integer z>=t+1, the signed sum over all matching permutations on an interblock link is the determinant of its t-by-t unequal-colour matrix. It vanishes when either endpoint tuple has repeated colours. On oriented t-subsets of the z colours, this cross matrix is C_t=exterior^t(J-I), where J is the all-ones matrix. On a given block and fixed selected-colour tuple, the allowed matrix for a port has a unit column for a colour at its own selected A (unless used by U), zero for other selected colours, and an all-ones column for a colour outside X (unless used by U). Hence the internal determinant is zero if port colours differ from X by at least two colours; for equal sets it counts the H-colourings in a(z); for one replacement it counts b_i(z) with the exterior replacement sign. Sum over all orientations of the selected tuple, with the sign from the incoming determinant. For equal sets this gives alpha=t! a; for replacement it gives beta=(t-1)! sum_i b_i, since each missing selected colour is assigned to each i exactly (t-1)! times. Thus the internal oriented block matrix is

    alpha I + beta (L_J-tI),

where L_J is the exterior derivation of J (sum of single-factor replacements). Its diagonal is t for L_J, and off-diagonal entries are exactly the signed replacements. The orientation signs for the two neighboring determinants cancel under simultaneous relabelling; no symmetry of the residual H under selected-index permutations is needed. The all-matching signed sum is the trace of the product of these internal matrices and cross matrices around the cycle.

For regular H the b_i are identical, so write a(z),b(z),g(z)=a(z)-t b(z) and its internal matrix is t! (gI+bL_J). For the residual use alpha(z),beta(z) as above and g_R(z)=alpha(z)-t beta(z). The regular-block simultaneous-label symmetries allow the same holonomy quotient as in the full-port proof: fixing the residual labels, each tuple of cross permutations has a unique regular relabelling to identity on L-1 links and one residual holonomy pi. Each equivalence class has exactly (t!)^(L-1) tuples, with unchanged product sign. Divide the trace by this factor. All matrices commute: on the exterior power of the zero-sum subspace W the eigenvalues of L_J and C_t are 0 and (-1)^t; on the all-ones direction wedged with exterior^(t-1)W they are z and (z-1)(-1)^(t-1). The dimensions are binom(z-1,t), binom(z-1,t-1).

The resulting exact polynomial identity for the signed sum S_L over only t! holonomy graphs is

    S_L(z)=(-1)^(tL) [
       binom(z-1,t) g_R(z) g(z)^(L-1)
       + binom(z-1,t-1) (1-z)^L
          (g_R(z)+z beta(z)) (g(z)+z b(z))^(L-1) ].

Valid for infinitely many positive integer z, hence a polynomial identity over Q. At zero the two sectors cancel, so the derivatives of g and g_R cancel. Using binom(z-1,t)+binom(z-1,t-1)=binom(z,t), the exact signed linear coefficient (all symbols on right evaluated at 0) is

    [z]S_L=(-1)^(tL+t-1) g^(L-2) B_L,
    B_L=g_R g/t-L g_R g+(L-1)g_R b+beta g.          (1)

Here g_R is a multiple of t!, so B_L is integer. The coefficient is affine in L apart from the repeated factor.

## 3. Nonzero affine residual, without changing ring length

For any connected H as above, a(0) and all b_i(0) have the same nonzero sign (-1)^(|V(H)|-t). This follows from the sign of the connected chromatic linear coefficient and the slopes of the falling factorials. Let A be the augmented graph defining a, and Q_i the augmented graph defining b_i with the edge between new y and selected index i deleted. Q_i is connected since t>=2 and H connected. Contracting that edge gives exactly A, after removing duplicate edges. Deletion-contraction and opposite signs of the linear coefficients at orders |V(H)|+1 and |V(H)| give

    t! |b_i(0)| = |c(Q_i)|+|c(A)| > |c(A)| = (t-1)! |a(0)|.

Thus sum_i |b_i| > |a|. In particular g_R=t!(a_R-sum_i b_i) is nonzero and has sign opposite beta. For the regular block g=a-tb is nonzero and has sign opposite b. In (1), divide B_L by g_R g: the quotient is

    1/t - L + (L-1)b/g + beta/g_R < 0

for L>=2. Hence B_L is never zero. This argument also removes the need for the adjacent-length cancellation trick in the earlier full-port theorem.

For each fixed s,D,t and remainder h0 the residual H is fixed, and B_L is affine with fixed coefficients. For instance let C(s,D) be the maximum, over the finite possible t and remainders, of

    |g_R g| + |g_R g/t| + |g_R b| + |beta g|,

increased to at least 1. Then 0<|B_L|<=C(s,D)L. This is explicitly computable by finite colour partitions, or bounded using edge-subset sums in the augmented graphs. No factor grows exponentially with L except g^(L-2).

## 4. Choice of port number gives a unit at every odd prime

For a regular block put u=s-t, d=D-t. Let S(n,k) be Stirling numbers of the second kind. With (x)_k the falling factorial,

    a(z)=sum_{k=0}^u S(u,k)(z-t)_k (z-t-k)^d,
    b(z)=sum_{k=0}^u S(u+1,k+1)(z-t-1)_k (z-t-k)^d.

The first counts partitions of U into k distinct new colours. The second partitions U together with a distinguished extra element for the allowed old colour at i; its block consists exactly of vertices using that colour, and the remaining k classes use new colours outside X and y. Hence these formulas include u=0 (a=b=(z-s)^r).

If p does not divide s(s-1), choose t=s. Then g(0)=(1-s)(-s)^r is a unit. If p divides s choose t=s-1; if odd p divides s-1 choose t=s-2. Both satisfy t>=2 and 2t>=s (the second case has s>=4), u>0, d>0, and -t=1 mod p. Evaluating at z=0 modulo p, the a-term k=0 vanishes since u>0, the k=1 term contains (1-1)^d, and k>=2 contains (1)_k=0. Thus a=0. For b only k=0 survives, and it equals 1. Therefore g=a-tb=1 mod p. This is exactly the missing unit factor even for p dividing s(s-1).

By (1) at least one holonomy graph has v_p(c(G))<=v_p(B_L)<=log_p(C(s,D)L). Since L<=j, j>C(s,D) implies this is strictly less than 2k for j=p^k. A uniform effective cutoff is j>=r(m+2) and j>C(s,D). For common finite Abelian group order h with first torsion discrepancy p^k, p^(2k) divides h: the p-primary partition column heights agree through k-1 and a differing equal-size tail needs at least two rows through those levels and at least two remaining boxes (for k=1 the distinct partitions require at least two boxes). The exact incidence formula used in [A52 block splices](rounded-capacity-block-splice-agent52.md), section 3, gives the normalized difference at imbalance j as the nonzero torsion discrepancy times R_G(h), with R_G(h)=c(G) mod h. Since c(G) is not divisible by p^(2k), R_G(h) is nonzero, proving detection. Any unbalanced distinguishing graph must have imbalance at least j, and degree sums give x(D-s)>=sj. This proves sharpness.

## 5. Reproduction and scope

The standard-library Python checker compares the signed coefficient identity against literal left-colour partitions for 9 systems (52 individual holonomies), including asymmetric toy residuals to test the orientation average. It also checks 1,446 exact modular regular coefficients, 230 genuine degree-correct graph assemblies, 4,600 seeded maximal cuts and 1,190 exhaustive small cuts. All PASS. Lean 4.36.0-rc2 locally kernel-checked six principal declarations (diagonal and offdiagonal finite-sum divisibility, unit sector, derivative positivity, two-link budget, port choices), standard axioms only. See ../sims/PartialPortsAgent72.lean and ../sims/check_partial_ports_agent72.py. The graph and exterior transfer arguments remain analytic, not fully Lean formalized.

This extends the [full-port exterior theorem](exterior-matching-agent72.md) and preserves its stronger bounded valuation for its prime range and its smaller explicit cutoff. The construction closes the low-cap odd-prime maximal-connectivity frontier without girth restrictions; prescribed high girth at exact rounded order and small-j thresholds remain. No independent review or novelty verdict yet, no change to the original P3.5 priority HOLD or verified count.
