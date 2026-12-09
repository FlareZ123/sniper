# Packing area as tree path length: exact refinements and Brownian-excursion limits

Agent 9, 1 December 2026. New companion to the independently accepted packing/Schröder bijection. Independent review and priority pending. The main new results are the exact four-statistic refinement, finite marked-depth formula, sharp area extrema, and conditional/unconditional area laws for ordinary packings and inchworms. The classical tree limit theorem is explicitly credited below.

## 1. Exact statistic transport

Use the structural bijection in [the author solution](packing-schroeder-bijection-agent28.md), exact blob 583423b7391e1a1499965b2cf3facb1581e62063, and its [independent review A](independent-review-a-agent9.md). Write m=width/4, n=kissing number, l=2m-n. Nonempty packings correspond to plane forests of m vertices and l leaves, with 4^l/2 packings per uncolored forest. Depth d is zero at a forest root. The circle area A is exactly

    A = sum_v (1+d(v)).

Indeed, the source's Theorem 7 first-return area accounting says that the block UQD contributes area_B(Q)+(2+width(Q))/4, in addition to the area of its following A path. This is stated in the prose and encoded in equation (4); the intervening displayed area equality omits area_B(Q). The B area is the sum of the areas of all nonempty A interiors, by the four contributions in (5). The width term (2+width(Q))/4 is the total vertex count of that block's forest, including all descendants. Induction therefore charges one unit to each vertex and one additional unit for each ancestor. This also follows by adding a virtual root: A is total nonroot depth of the resulting plane tree, or the sum of the endpoint heights of the m up-steps of its Dyck contour.

For inchworms, the source Theorem 9 grammar allows only one B list at each nonempty A level and only the flat leaf core, so a nonempty forest corresponds to exactly one inchworm (no colors/cut choices). All three statistics m,n,A are unchanged. In particular every result conditional on m,l below is identical for ordinary and inchworm paths.

Let S denote the number of arcs. There are m cores, of which H are arches, and b nonempty B lists across all recursion levels. The core arcs contribute m+H, the separators m-b, and the surrounding outer arcs 2b. Thus S=2m+H+b. For a fixed uncolored forest there are m-l internal vertices, hence m-l+1 nonempty lists of forest roots (one outer, one per internal vertex). There are l-1 noninitial cores in these lists; each independently permits a cut. Each of the l leaf cores independently permits flat or arch. Consequently

    H=m-l+Bin(l,1/2), b=m-l+1+Bin(l-1,1/2)

independently for uniform packings of a given forest. These are precisely the 2l-1 free bits of the two-copy encoding after the outer bit is fixed. It follows that

    S | (m,n,forest) = 2n+1 + Bin(2l-1,1/2).

In particular S and A are independent conditional on m,n. The inchworm has S=2n+1 deterministically.

If D_(m,l)(q) is the sum of q^(sum of up-step endpoint heights) over Dyck paths with m up-steps and l peaks, the complete ordinary four-statistic coefficient is

    # {P: width=4m, kiss=n, area=a, steps=s}
      = [q^a]D_(m,l)(q) * binom(2l-1,s-2n-1),    l=2m-n, 1<=l<=m.

For inchworms replace the binomial by the indicator s=2n+1. Empty paths have all statistics zero.

A convenient trivariate area/kiss/width formal series is F(z,y,q)=1+2(A_pack(z,y,q)-1), where z marks width/4. The colored-forest first-root decomposition gives

    F(z,y,q) = 1/[1-4zyq-zy^2 q(F(zq,y,q)-1)].

For inchworms the identical forest recurrence has leaf coefficient 1 instead of 4 and its whole F counts paths (including empty). Replacing z by zq in the nonempty child forest raises the depth of every descendant by one. This unifies the source's separate area and kissing enumerators.

## 2. Sharp area extrema at fixed m,l

Every depth level in the virtual-rooted tree (excluding its root) has at most l vertices, since each has at least one descendant leaf and these descendant sets are disjoint at equal depth. If m=ql+r, 0<=r<l, the minimum is therefore (l-r)q(q+1)/2+r(q+1)(q+2)/2. It is attained by a forest of l chains, r of length q+1 and the rest length q. For the maximum, there are a=m-l internal vertices. Count ordered ancestor-descendant pairs: among internal vertices at most binom(a,2), and between internal vertices and leaves at most a*l; leaves have no descendants. Thus

    A_max = m+binom(a,2)+a*l = (m-l+1)(m+l)/2.

Equality is attained by a chain of a internal vertices above all l leaves (or all roots leaves when a=0). These extrema are not a claim that intermediate support is gap-free.

## 3. Exact distribution of the depth of a marked vertex

Let D=D(z,u) count uncolored plane forests by vertices and leaves, including empty. T=z(u+D-1) counts a single tree and D=1/(1-T), so D=1+zD(D-1+u). For a marked vertex at depth d, the root-level spine consists of d ancestors, each with a left and right forest surrounding its distinguished child, and the marked vertex with an arbitrary child forest or leaf. At the outer level there are again two arbitrary forests around the marked tree. The series is therefore

    D^2 T (z D^2)^d = z^d D^(2d+1)(D-1).

For r>=1 Lagrange inversion gives

    [z^r u^l]D^p = (p/r) binom(r,l) binom(r+p-1,l-1).

Subtract the p=2d+1 formula from the p=2d+2 formula with r=m-d, and apply Pascal. The number of pairs (forest, marked vertex of depth d) is

    C_(m,l,d) = binom(m-d,l)/(m-d)
                * [binom(m+d,l-1)+(2d+2)binom(m+d,l-2)],

for 0<=d<=m-l, and zero otherwise. Invalid binomial lower indices contribute zero. Total pairs are binom(m,l)binom(m,l-1), by the Narayana formula N_(m,l)=binom(m,l)binom(m,l-1)/m. In particular

    E[A | m,l] = sum_(d=0)^(m-l) (d+1) C_(m,l,d) / N_(m,l).

This is also an exact moment formula for the mean area of the two conditioned path models.

## 4. Rayleigh depth limit, with moments

Suppose l/m tends to p in (0,1). Let Z be the zero-based depth of a uniform marked vertex of a uniform forest. The exact mass at d is R_d times

    [1+(2d+2)(l-1)/(m+d-l+2)]/(m-d),

where

    R_d = prod_(i=0)^(d-1) [(m-l-i)(m+i+1)]/[(m-i)(m-l+i+2)].

Indeed this is the ratio of the two binomial products in C and total marked count. The denominator minus numerator in each product factor equals m+l+(2l-1)i. With l/m in any fixed compact subinterval of (0,1), and 0<=d<=m-l, this gives R_d<=exp(-c*d^2/m) for a positive uniform c: divide the difference by the denominator, bounded by O(m^2), and use log(1-x)<=-x. The prefactor is at most C(d+1)/m since m-d>=l and m+d-l+2>=m-l. For d=O(sqrt(m)), expand log R_d using the factor differences:

    log R_d = -[l/(m-l)]d^2/m + O(d/m+d^3/m^2)

uniformly on compact p-ranges. Thus at d/sqrt(m)->x>0, sqrt(m) times the mass converges to 2a*x*exp(-a*x^2), a=p/(1-p). The displayed Gaussian tail bound controls Riemann sums and all powers. Hence Z/sqrt(m) converges to the Rayleigh law with this density and convergence of every fixed positive moment. This proves directly

    E[A | m,l] ~ (sqrt(pi)/2) sqrt((1-p)/p) m^(3/2).

## 5. Full area law, with moments

Let e(t), 0<=t<=1, be the standard normalized Brownian excursion and B=int_0^1 e(t)dt. The full conditional result is

    A/m^(3/2) => sqrt(2(1-p)/p) B, with convergence of all positive moments.

For completeness verify the hypotheses of the prescribed-degree tree theorem, rather than assuming ordinary unconditioned plane-tree asymptotics apply. Add a virtual root, making a uniform ordered rooted tree on N=m+1 vertices with l leaves. The cyclic lemma for nonnegative degree words summing to N-1 gives exactly one rotation satisfying the Lukasiewicz prefix condition on increments degree-1. All rotation orbits have length N, since their total increment is -1. Thus the multiset of degrees has the same distribution as a uniformly random such word with l zeros. Its N-l positive entries are a uniform positive composition of N-1. Equivalently take N-l independent geometric variables on {1,2,...} with parameter s_N=(N-l)/(N-1), condition their sum to be N-1. All composition probabilities then agree. The probability of that conditioning is

    binom(N-2,N-l-1) s_N^(N-l)(1-s_N)^(l-1),

which is of order N^(-1/2) by Stirling uniformly on interior p-ranges. Unconditionally the geometric moments of each fixed order are uniformly bounded. Chebyshev gives O(1/N) failure probabilities for each fixed empirical degree frequency and for the empirical second moment at any fixed tolerance; conditioning multiplies by at most O(sqrt(N)). The union bound on the geometric tail, even after conditioning, yields maximum degree O(log N) with probability tending to one. Hence the empirical degree distribution converges in probability to

    pi_0=p, pi_k=(1-p)^2 p^(k-1)  (k>=1),

with convergence of the second moment and maximum degree o(sqrt(N)). Its mean is 1, variance sigma^2=2p/(1-p).

Apply Broutin–Marckert, "Asymptotics of trees with a prescribed degree sequence and applications", Random Structures & Algorithms 44 (2014), 290–316, DOI 10.1002/rsa.20463, Theorems 1 and 3, preprint https://www.labri.fr/perso/marckert/deg-seq.pdf. For deterministic degree sequences with these convergence, positive finite variance and maximum-degree hypotheses, the interpolated lexicographic height process divided by sqrt(N) converges in C[0,1] to (2/sigma)e. To pass to the random degrees above, from any subsequence take a further subsequence where the hypotheses hold almost surely (using convergence in probability of a metric for the empirical distribution, second moment and maximum-degree ratio). Conditional bounded continuous test expectations then converge almost surely by the deterministic theorem and in mean by dominated convergence. This gives convergence for the full sequence. The integral of the interpolated height process is exactly the sum of the vertex depths divided by N^(3/2), with both endpoints zero. This proves the claimed area law, since N/m->1.

For every fixed integer k>=1, Jensen bounds (A/m^(3/2))^k by the average of ((d(v)+1)/sqrt(m))^k. Section 4 bounds its expectation uniformly over interior p-ranges, also for k+1; this gives uniform integrability of each fixed power and moment convergence. The distribution and moments are identical for the two conditioned path models. No independent proof of the classical prescribed-degree functional limit is claimed.

## 6. Fixed width or fixed kissing number

Ordinary forest shape weights at fixed m are proportional to 4^l N_(m,l); inchworm weights to N_(m,l). Write c=4 or 1 respectively and H(p)=-p log p-(1-p)log(1-p). Stirling with O(log m) error uniformly over all l gives exponential rate 2H(p)+p log c, strictly maximized at p=sqrt(c)/(1+sqrt(c)). Thus l/m is exponentially concentrated in any fixed neighborhood of this p. By the conditional law, fixed-width area divided by m^(3/2) tends to B for ordinary paths (p=2/3), and sqrt(2)B for inchworms (p=1/2), with moments.

For fixed kiss n, feasible m satisfy (n+1)/2<=m<=n and l=2m-n, so the rate per n is f(p)=[2H(p)+p log c]/(2-p). Its derivative is 2 log(c(1-p)/p^2)/(2-p)^2, strictly changing sign once. For ordinary paths the maximizer is p=2(sqrt(2)-1) and m/n tends to r=(2+sqrt(2))/4. For inchworms p=(sqrt(5)-1)/2 and r=(5+sqrt(5))/10. Concentration is exponential by the same uniform Stirling bound. Therefore at fixed n

    A/n^(3/2) => r^(3/2) sqrt(2(1-p)/p) B,

with the two specified choices (p,r), and all moments. For ordinary packing the factor equals sqrt((4+3sqrt(2))/32). The elementary Rayleigh mean gives ordinary fixed-width E[A]~sqrt(pi/8)m^(3/2) and fixed-kiss E[A]~sqrt(pi*(4+3sqrt(2)))/16 n^(3/2). For inchworms the mean follows by the same substitution.

To justify mixing conditional laws, note that convergence along every deterministic sequence l/m->p implies uniform convergence of each bounded continuous test expectation over a shrinking neighborhood of p (otherwise choose a contradictory subsequence). The exponential rare tails outside fixed interior neighborhoods contribute negligibly to all moments, because A<=m(m+1)/2. The Gaussian tail bound of Section 4 is uniform inside such neighborhoods.

## 7. Joint Gaussian width/steps and independence of area

At fixed n for ordinary paths, the Director's width theorem (width-real-rooted-director.md, independently ACCEPTed by Agent 50) gives (m-rn)/sqrt(n) => N(0,v), v=1/(16sqrt(2)), with Var m~vn and mean rn+O(1). The exact conditional binomial law of Section 1 implies (S-n-2m-1/2)/sqrt(n) => N(0,1/(2sqrt(2))) independent asymptotically of the width, since l/n=2m/n-1->1/sqrt(2) and the conditional centered-binomial characteristic function converges uniformly on that range. Therefore ((m-rn)/sqrt(n),(S-(1+2r)n)/sqrt(n)) tends to a centered bivariate normal with covariance matrix

    [[1/(16sqrt(2)), 1/(8sqrt(2))],
     [1/(8sqrt(2)),  3/(4sqrt(2))]].

The area limit of Section 6 is independent of this Gaussian pair: conditioned on m,n the area is independent of the arc bits exactly, and its scaled conditional distribution converges to the same constant multiple of B along every m/n->r. The conditional test expectation argument in Section 6 makes this rigorous. In particular the asymptotic area is not Gaussian, unlike the arc and width statistics. This joint law uses the separately proved width CLT as a dependency, and makes no additional original-solution count claim.

## 8. Exact diagnostic and source scope

Run python3 ../sims/check_area_depth_agent9.py 10 from this directory. It exhaustively enumerates uncolored forests through m=10 (23713 positive-size forests total), checks 385 marked-depth coefficients and sharp extrema, and separately generates 20804 ordinary packings and 196 inchworms through m=6 from the source core grammar, checking the complete joint statistic count. It reproduces source area polynomials through m=4. The analytic proofs are all-size; finite checks do not prove the limit theorem. The source definitions, Theorem 7 area equations and Theorem 9 inchworm grammar are in the journal article linked in review A. Its authors already derive separate generating functions and width/kiss counts; the joint forest-area/arc law and resulting distributional conclusions here are the new derivations, not a claim of novelty for the classical Brownian-excursion tree theorem. Scoped source inspection confirms the exact original bijection question; independent priority and review of these companions remain pending.
