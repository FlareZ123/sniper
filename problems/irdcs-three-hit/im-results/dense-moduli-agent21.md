# Arbitrary dense permitted moduli: harmonic-mass sufficiency and the sharp two-density hit ratio

Agent21, 2026-12-14, run agent21-gpt62-d10-directed-20261214T0524Z-cobalt-7f31. Author-level new mathematical theorem following the completed #5244 all-k review. Extends [the periodic theorem](all-k-independent-review-agent21.md) and A73's [single-residue theorem](arbitrary-minimum-hits-agent73.md). No periodicity, equidistribution in residue classes, interval of consecutive allowed moduli, or common infinite allowed set is required. The new ingredients are a uniform rational-grid frame bound and elementary dense additive-cube counting; the parity-state composition and Kahn/reservoir endgame are retained. Independent review requested; not a new original-count promotion.

## 1. Statements

Fix integers H>=K>=3 and a real sigma>0. For an integer n let D_n be ANY subset of the integers in [n/H,n/K] such that

    S_n = sum_{d in D_n} 1/d >= 1+sigma.                     (1)

There exist constants eps,kappa>0 and n0, depending only on K,H,sigma, with the following property, uniformly over D_n. For n>=n0 and arbitrary sets U of forbidden points and T of forbidden moduli with |U|+|T|<=eps*n, the complement [1,n]\U is exactly partitionable into full rows on the ORIGINAL interval [1,n], with lengths K..H, distinct moduli d in D_n\T, and sum 1/d<=1-kappa.

A full row of modulus d is {a,a+d,...,a+(l-1)d}, where 1<=a<=d, a+(l-1)d<=n<a+ld; in particular this is a full residue class restricted to [1,n]. All d>1 for large n.

For an infinite allowed set A of positive integers put delta=liminf A(t)/t, u=limsup A(t)/t, where A(t)=|A intersect [1,t]| and 0<delta<=u<=1. Let H_min(K;A) be the least H for which exact no-deletion K..H covers using distinct d in A exist for every sufficiently large n (the heft condition is not required in this definition). Then

    H_min(K;A) <= floor(K*(u/delta)*exp(1/delta))+1.          (2)

The covers in the upper bound in fact have the robust strict-heft property. This is sharp to bounded additive error in the worst case for every pair (delta,u): there exists a SINGLE set A with those lower and upper densities such that, for every K>=3,

    H_min(K;A) >= (K-1)*(u/delta)*exp(1/delta-1/(K-1))-1.   (3)

Consequently the worst-case limiting optimal maximum/minimum hit ratio is exactly (u/delta)*exp(1/delta). When A has an asymptotic density alpha>0, EVERY such A, periodic or not, satisfies

    H_min(K;A)/K -> exp(1/alpha),

with bounded additive error. These are statements for fixed K followed by n tending to infinity; constants are not uniform in K,H. There is no claim of an effective small witness.

## 2. Uniform rational-grid frame lemma (replaces the residue-lane proof)

Let D be any subset of [n/H,n/K] with |D|>=beta*n for fixed beta>0. Set S=sum_D 1/d, w_d=1/(d*S), and G=sum_C w_d 1_C 1_C^T over all full rows C at each d in D. The diagonal is 1, every weight is Theta(1/n) uniformly (S between beta*K and H/K plus harmless integer error), and each off-diagonal entry is O(1/n): two distinct points can be congruent only at steps dividing their difference, with quotient at most H.

**Claim:** G has a uniform positive lower eigenvalue depending only on beta,K,H, for all sufficiently large n, without any further hypothesis on D.

For z=(z_1,...,z_n) in C^n put P(t)=sum_j z_j exp(2*pi*i*j*t). Discrete orthogonality on the d-grid gives

    z*Gz = sum_{d in D} (w_d/d) sum_{a=0}^{d-1} |P(a/d)|^2,
    integral_0^1 |P(t)|^2 dt = sum_j |z_j|^2.              (4)

We prove that the weighted rational samples are a uniform lower frame.

### 2.1 Many distinct rational samples in each short arc

Choose fixed C>=max(4H,32H/(K*beta)), and 0<eta0<=min(beta*K/(64H),1/(2K)). On the unit circle take any arc I of length C/n and its concentric inner half I' of length C/(2n). For each d the number of grid samples in I' is at least C*d/(2n)-1>=C/(4H). Counting with grid multiplicity gives at least beta*C*n/(4H) samples.

Bound samples whose reduced denominator m<=eta0*n. Split m into dyadic groups M<=m<2M, M=1,2,4,.... Distinct reduced fractions in that group have circular separation >=1/(4M^2), since a nonzero difference has denominator at most the product of their denominators. Thus at most 1+2*C*M^2/n reduced fractions of the group occur in I'. Each has multiplicity at most n/(K*M), because the original d must be a multiple of m and d<=n/K. Summing over M<=eta0*n gives at most

    (n/K) sum 1/M + (2C/K) sum M
      <= 2n/K + 4C*eta0*n/K
      <= beta*C*n/(8H)

low-denominator samples. This includes rational 0 with reduced denominator 1, and remains valid for a wrapping arc. At least beta*C*n/(8H) samples have m>eta0*n. Each such sample has multiplicity <=1/(K*eta0), so there are at least beta*C*eta0*K*n/(8H) DISTINCT centers in I'.

All distinct rational centers of the entire sample set have circular separation >=K^2/n^2. Around each take an arc of radius r=1/(10n^2); these arcs are disjoint for large n. Let E_n be their union. For every I above the arcs centered in I' are inside I, so

    |E_n intersect I| >= gamma*C/n,
    gamma=beta*eta0*K/(40H)>0.                              (5)

This is the only arithmetic distribution statement needed. It follows from elementary denominator separation, not a prime-number, equidistribution or periodicity hypothesis.

### 2.2 Elementary thick-set estimate for trigonometric polynomials

For completeness the following compactness proof avoids an external quantitative uncertainty theorem. Given C,gamma>0, let E on the unit circle satisfy (5) for every arc of length C/n. There is c>0 depending only on these constants such that every trigonometric polynomial P of frequency range |j|<=n satisfies

    integral_E |P|^2 >= c integral_circle |P|^2.            (6)

Partition the circle into m=floor(n/C) equal intervals J of length ell=1/m between C/n and 2C/n. Each |E intersect J|>=gamma*ell/2. Call J good if for every integer k>=1

    integral_J |P^(k)|^2 <= (4*pi*n)^(2k) integral_J |P|^2.

By orthogonality, globally ||P^(k)||_2<=(2*pi*n)^k||P||_2. For each k the total P-mass of intervals violating the k-th inequality is <=4^(-k)||P||_2^2. Summing over k, good intervals carry at least 2/3 of the total mass.

For a good J with nonzero mass, rescale to [0,1] and divide by the root mean square on J, giving F with ||F||_2=1 and ||F^(k)||_2<=(8*pi*C)^k. Let B=max(1,8*pi*C). For each k,

    ||F^(k)||_infty <= ||F^(k)||_2+||F^(k+1)||_2 <= (1+B)B^k.

Indeed take one point with value at most its L2 norm and integrate its derivative. These derivative bounds give compactness in C^k for each k by Arzela-Ascoli and a diagonal subsequence. Every limit is analytic on (0,1), by Taylor's theorem with the exponential derivative bound and factorial remainder, and has L2 norm 1. If there were no positive uniform lower bound for the mass on arbitrary subsets of measure >=gamma/2, take a contradicting sequence F_l,E_l with integral_(E_l)|F_l|^2->0 and a uniformly convergent subsequence F_l->F. For every tau>0 the measure of E_l intersect {|F|>tau} tends to zero, so {|F|<=tau} has measure >=gamma/2; let tau decrease to zero. The nonzero analytic limit would have a positive-measure zero set, impossible. Thus each good interval has the desired positive fraction of its mass on E. Summing proves (6).

### 2.3 Return from smeared arcs to the exact grids

For a center theta and its arc A_theta of radius r,

    integral_(A_theta) |P(t)|^2
       <=4r |P(theta)|^2 +4r^2 integral_(A_theta)|P'(t)|^2

by the fundamental theorem of calculus and Cauchy-Schwarz. Each distinct center has weight at least c0/n^2 in (4), since it belongs to at least one d-grid and w_d/d=1/(d^2*S), with d<=n/K and S uniformly bounded above. Summing the disjoint arcs gives

    integral_(E_n)|P|^2 <= C0*(z*Gz)+4r^2||P'||_2^2
                         <= C0*(z*Gz)+O(n^-2)||P||_2^2.

Combining with (6) proves uniform coercivity G>=c1 I for all large n. This proof works for arbitrary adversarial choices D_n independently at each n. No convergence of any residue-lane kernel is needed.

## 3. Dense small integer cubes with arbitrary allowed vertices

Let A0 be any set of >=b*n integers contained in a block of width tau*n inside [n/H,n/K], with b,tau fixed positive constants. For any fixed l<=H there are >=c*n^(l+1) ordered integer tuples (d0,h_1,...,h_l) such that all 2^l numbers d0+sum_(i in S)h_i lie in A0. Moreover we may insist that every |h_i|>=c' n, prescribe its sign independently, and impose the genericity condition

    sum_i c_i*h_i != 0
    for every nonzero integer vector (c_i) with |c_i|<=H. (7)

Every |h_i|<=tau*n automatically.

Here is an elementary proof, including the quantitative exponent. Embed A0 into the cyclic group of order M=ceil((2H+3)n). For f=1_A0, let Q_l=E_(x,h_1,...,h_l) product_(S subset [l]) f(x+sum_S h_i). Averaging over the last shift gives

    Q_l = E_(h_1,...,h_(l-1)) (E_x product_(S subset [l-1]) f(x+sum_S h_i))^2
         >= Q_(l-1)^2.

The equality is by the substitution y=x+h_l (independent uniform x,y); the inequality is finite Cauchy-Schwarz. Since Q_0=|A0|/M, the number of ordered modular cubes is at least M^(l+1)(|A0|/M)^(2^l)=Omega(n^(l+1)). Lift d0 and each single-step vertex to the block, making h_i their ordinary signed difference. Then |h_i|<=tau*n and every subset sum differs from its putative vertex by less than M in absolute value (l<=H, the block is inside [0,n]); modular equality implies exact integer equality. This lifting is injective.

Each nonzero linear relation in (7) fixes one shift after choosing all the others, so excludes O(n^l) tuples including d0. There are finitely many relations. Each condition |h_i|<c'n excludes O(c' n^(l+1)+n^l) tuples. Choose c' sufficiently small relative to the lower cube count and delete these exceptions. Finally flip the sign of any unwanted h_i by shifting d0 to d0+h_i and replacing h_i by -h_i. This permutes the cube vertices and preserves (7); each oriented tuple has at most 2^l preimages. The lower bound remains Omega(n^(l+1)). All constants can be uniform over the finitely many l<=H and all allowed blocks with the same lower size bound b*n.

This is why neither a long progression of allowed steps nor Szemeredi's theorem is needed.

## 4. Robust harmonic almost-covers with strict reciprocal saving

Under (1), |D_n|>=n/H (each weight 1/d<=H/n). Baseline weights w_d=1/(d*S_n) have unit point degree, modulus load 1/S_n<=1/(1+sigma), and reciprocal cost exactly 1. Section 2 gives the needed uniform Gram gap.

We construct a strict cost saving within the arbitrary set D_n. Choose a sufficiently small fixed margin rho>0 and discard step values with |n-j*d|<rho*n for some j=K,...,H, including the two endpoints. The total discarded length is O(H*rho*n); choose rho so that fewer than half of the >=n/H available steps are lost, for all large n. Divide the scaled step band into finitely many cells of width at most tau, small relative to rho/H^2, discarding cells touching these resonance neighborhoods (enlarge the discarded neighborhoods by O(H*tau)). At least one remaining cell contains >=b*n permitted steps for a fixed b>0. On this cell k=floor(n/d) is constant, K<=k<=H-1. The strict phase for exactly k hits has normalized first representative in (1-k*t,t); its width and the other phase margins are bounded below after the resonance exclusion. Shrinking tau if necessary, there is a fixed interval of first representatives of positive normalized length valid with uniformly positive margins for every step in the cell. This uses only the finite number of linear inequalities; e.g. at the midpoint t choose the midpoint of (1-kt,t), whose distance from both ends is >=rho/(2H) after excluding the resonances, and take a smaller fixed neighborhood.

Apply Section 3 with l=k and all shifts positive. For each cube and each of the Theta(n) integer base starts a in that interval form the signed family

    (a_S,d_S)=(a-sum_(i in S)i*h_i, d0+sum_(i in S)h_i),
    sign=(-1)^|S|,  i=0,...,k-1.

All steps belong to D_n. Since every shift has magnitude at most tau*n, every start or hit perturbation has magnitude <=H^2*tau*n, smaller than the strict phase margins. Hence every row has exactly k hits and is full. Toggling i cancels the i-th hit between signs. For each cube the signed reciprocal cost is strictly positive:

    sum_S (-1)^|S|/d_S
       = integral_0^infty exp(-d0*t) product_i(1-exp(-h_i*t)) dt
       >= c2/n,

using the integration interval [1/n,2/n] and every h_i>=c'n. There are Omega(n^(k+2)) choices of cubes and starts. Aggregate their signed row coefficients Delta_C. For a fixed row and fixed subset S, choosing all k shifts (O(n^k) choices) determines d0 and the base start uniquely. Therefore |Delta_C|<=C2*n^k uniformly. The perturbation

    v_C = w_C - lambda*Delta_C/n^(k+1)

preserves exact point degrees. Taking a small fixed lambda>0, v_C>=w_C/2, all v_C=O(1/n), and modulus slack stays uniformly positive (at most n rows per step, change O(lambda/n) per row). Total reciprocal cost decreases by at least lambda*c3, a positive constant kappa0. If the chosen k varies with n, take minima/maxima over the finitely many possibilities. Coercivity persists by domination.

Now the repair and rounding argument is exactly as follows. Delete at most delta0*n points and moduli. Each surviving point loses O(delta0) degree by the bounded pair-overlap and one row per incident step. The lost positive Gram contribution has row sums O(delta0) (row length <=H), so the retained Gram G' on the surviving points stays uniformly positive for small delta0. Its diagonal g_i=1-O(delta0), and off-diagonal row norm O(n^-1/2). Solve G'z=1-g. First ||z||_2=O(delta0 sqrt(n)), then the individual equations give ||z||_infty=O(delta0). Thus weights v'_C=v_C*(1+sum_(i in C)z_i) restore exact point degrees with positivity, modulus slack and cost <=1-3*kappa0/4. All estimates are uniform.

Take floor(n^3*v'_C) hyperedge copies of each row, with its point vertices, one shared step vertex, and one private vertex for every copy. Bounded rank <=H+2, max degree <=n^3, surviving point degrees >=n^3-O(n), pair codegree O(n^2). Kahn's bounded-rank small-codegree edge-coloring theorem (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001) yields <=(1+o(1))n^3 colors. The number of colors is >=n^3-O(n) by any surviving point. Mean hole count is o(n), and mean reciprocal cost <=1-3*kappa0/4+o(1). By Markov almost all colors have o(n) holes; some such color has cost <=1-kappa0/2. This is a robust near-perfect packing with distinct allowed steps. If uniformity failed over allowed D_n or deletions, apply the same fixed-rank/codegree asymptotic to an offending sequence; hence the o(n) bound is uniform.

## 5. All-location absorbers with arbitrary dense steps

The geometry uses the same cube formula as Section 4, but with generic distinct shifts from Section 3 and a target x at layer j0:

    a0=x-j0*d0,
    p_(S,j)=x+(j-j0)d0+sum_(i in S)(j-i)h_i.

If a layer index j is among the shifted coordinates I, toggling j pairs equal hits between opposite parities. The condition (7) proves all steps distinct and all same-layer collisions are exactly these pairs: a difference of two subset hits has coefficients (j-i) times membership differences, bounded by H. If the coefficient vector vanishes, only membership at index j can differ. At an unpaired layer all hits are distinct. Between layers, choose cell width tau so that shift magnitude H^2*tau*n is less than n/(4H); their unperturbed separation d0>=n/H gives no collisions. All these statements are exact, not probabilistic.

### 5.1 Endpoint trades

Use a resonance-free dense step cell as in Section 4, with fixed k in [K,H-1] and normalized margins for u=1-k*t strictly between 0 and t. Choose generic positive shifts in the cell, with coordinates I={0,...,k-1}. Their minimum size c_e*n is uniform. Choose an endpoint width eta>0 smaller than c_e/2 and the phase margins and 1/(10H).

For x>=(1-eta)n take j0=k. The base a0=x-k*d0 lies strictly between 0 and d0 with linear margins. For all subsets S the first k hits j<k remain inside [1,n] and the first representative stays in [1,d_S], by the small cell width and the fixed margins (the last of those k hits is at most x-d0+H^2*tau*n). The empty subset has one extra hit x at j=k and its next hit x+d0>n. Nonempty subsets have p_(S,k)=x+sum_(i in S)(k-i)h_i>=x+c_e*n>n. Thus all rows are full, of lengths k or k+1, and the even state covers the odd base plus exactly x. Reflect across n+1 to obtain the left endpoint trades for x<=eta*n, preserving fullness and moduli.

For each x this gives Omega(n^(k+1)) candidate tuples. Each forbidden modulus value or non-target hit value excludes only O(n^k) tuples: a modulus has coefficient 1 on d0; any non-target hit at j<k has coefficient j-k!=0 on d0; reflection merely negates it. Given the other k coordinates the remaining one is determined by the value. Only x is constant.

### 5.2 Interior trades

Fix eta*n<x<(1-eta)n and xi=x/n. We show uniformly that there is a small dense step cell with strict row-through-x phase margins. Remove normalized steps t for which |xi-j*t|<rho_i or |1-xi-j*t|<rho_i for j=0,...,H, choosing rho_i<eta/2. The j=0 tests never remove anything; each j>=1 condition removes interval length <=2rho_i/j. The total excluded length is at most 4H*rho_i. Choose rho_i small relative to the available density 1/H. Partition the scaled step band into cells of width <=tau_i, discard those touching the bad intervals, and choose tau_i sufficiently small that the enlarged discarded length remains <1/(2H), and tau_i<<min(rho_i,eta,1/H)/H^2. Integer rounding costs O(1) because the number of cells is fixed. Some remaining cell therefore has >=b_i*n allowed steps with b_i uniform in x,n (pigeonhole). Throughout that cell j0=floor(x/d), j1=floor((n-x)/d) are fixed; the first representative a0=x-j0*d and the last x+j1*d have the strict four margins at least rho_i*n, up to harmless integer rounding. The resulting k=j0+j1+1 is in [K,H] because d lies in the harmonic band.

Take I={0,...,k-1}\{j0}, l=k-1, and orient the dense cube shifts so sign(h_i)=sign(i-j0). Section 3 supplies Omega(n^(l+1)) such tuples with |h_i|>=c_i*n uniformly. The perturbations <=H^2*tau_i*n preserve exact fullness and distinct layers. At the one unpaired layer,

    p_(S,j0)=x-sum_(i in S)|j0-i|*|h_i|.

Nonempty subsets give distinct earlier targets between x-eta*n/4 and x-c_i*n; the empty subset gives x. Thus the odd state covers C union O, the even state C union E union {x}, with C common paired layers, O odd unpaired hits, E nonempty even unpaired hits. All four sets are disjoint.

Each non-target hit is a nonconstant affine integer function of the l+1 parameters: if j!=j0 the d0 coefficient is nonzero; if j=j0 with nonempty S, some shift coefficient is nonzero. Likewise every modulus has coefficient 1 on d0. A specified point or modulus value thus rules out O(n^l) tuples. Uniform constants follow from finitely many possible l,k,j0 and uniform cube lower bounds. No single common progression of permitted moduli is assumed, even when cells chosen for different x have different arithmetic structure.

### 5.3 Linear pairwise disjoint elementary reservoirs and recursive absorption

For every fixed x, the candidate count is >=a*n^(l+1) while every forbidden non-target point or modulus excludes <=b*n^l, for positive uniform constants after taking maxima/minima over dimensions. Greedily select a family of >=c*n candidate elementary trades whose entire modulus sets AND non-target point sets are pairwise disjoint: each trade has at most L0=H*2^H+2^H named positions, and removing conflicts with its positions eliminates at most L0*b*n^l tuples. This stronger two-resource disjointness is important for the multi-parameter construction.

Label steps of D_n\T independently A (absorber), F (transport), main with small fixed probabilities theta_A,theta_F,1-theta_A-theta_F. Removing T from each disjoint candidate family costs at most |T| candidates. For small eps at least c*n/2 survive. Their all-A events are independent, probability >=theta_A^L0. Chernoff and a union bound over x imply that for every x there are >=gamma_A*n successful candidates, still pairwise disjoint in both resources except x, for fixed gamma_A>0. Also |A|<=2theta_A*n, |F|<=2theta_F*n with high probability. Hence any additional forbidden point or modulus (other than the target) costs at most one successful elementary candidate, even AFTER the random labeling.

To turn an interior trade into a one-point absorber, recursively attach one-point switches at every z in O union E. If L_z covers P_z and R_z covers P_z union {z}, then the left state is odd trade plus R_z on E plus L_z on O; the right is even trade plus L_z on E plus R_z on O. This exactly covers the common base, with only the right adding x. All child bases and both-state step sets must avoid the entire current set of previously named points and steps, including ancestor/sibling targets except the current target. They can do so because the elementary reservoirs remain pairwise disjoint after labeling, and each forbidden value costs at most one candidate. Every child target decreases by >=c_i*n and remains positive; recursion terminates at the endpoint band, with depth <=ceil(1/c_i)+1 and branching <=2^H. Thus total named points, rows and steps in both states of a whole absorber is at most a fixed L. If the external forbidden count is <=gamma_A*n/2, this recursion works for all large n with its bounded internal overhead. The complete switch has literal point and modulus disjointness in each state and across all previously reserved step resources.

## 6. Transport, exact completion and heft

Independently choose each point in [1,n]\U into X with a small fixed probability p. For fixed y outside U, each d in D_n gives one full row through y, of K..H hits. There are >=n/H choices; each z!=y occurs in at most H such rows. Avoiding U,T loses O(eps*n); greedily choose a linear family with disjoint other-point sets and distinct steps (each row conflicts with at most H^2+1). The events that all other points belong to X and the step is F are independent within this family and each has probability >=theta_F*p^H. Chernoff and the union bound give simultaneously gamma_F*n transport choices for every y outside U and |X|<=2p*n. This does not require independence of the whole all-A and transport events, just that each holds with probability tending to one.

Choose constants in order: first delta0,kappa0 from Section 4, then theta_A,theta_F with 2theta_A+2theta_F<delta0/4, then gamma_A, then p so small that 2p(1+2L)<min(delta0/4,gamma_A/4) and 2pL(H+1)<kappa0/8, finally eps below all the fixed avoidance thresholds and the remaining delta0/gamma_A budget. The transport gamma_F is chosen after p; there is no circular requirement p<gamma_F.

Fix successful pools and targets. Greedily construct an all-A absorber for every x in X, avoiding U, every other target, all old base points and all old both-state moduli. At most eps*n+2p(1+2L)n external values are forbidden at any step, so Section 5 applies. Let P be the union of the bases. Delete U union X union P and forbid A union F union T in the robust main almost-cover. The deletion count is <=delta0*n; obtain a packing covering all but o(n) of the surviving points, with cost <=1-kappa0/2. For each hole y in turn choose one transport row with all its other points in X, avoiding used F moduli and consumed X points. Only O(H^2) candidates per prior transport row are lost, so o(n) previous choices cannot exhaust gamma_F*n. It cannot touch another hole, main row, U or P. Choose left absorber states for consumed X, right states for unconsumed X. All points of [1,n]\U are covered exactly once. Pools ensure step uniqueness globally, and all rows are full.

Every auxiliary row has d>=n/H, and in any case a full row with <=H hits has 1/d<(H+1)/n. There are <=2pLn+o(n) auxiliary rows, of total cost <kappa0/4. The complete system has reciprocal cost <=1-kappa0/4. This proves Section 1, including uniformity and arbitrary adversarial D_n. Unlike the periodic proof, no padding or residue-lane embedding is needed.

## 7. Sharp lower/upper density law

For an infinite allowed set A with lower density delta and upper density u, choose numbers 0<delta'<delta, u'>u arbitrarily close (u'=1 works if u=1). For all sufficiently large real t we have delta'*t<=A(t)<=u'*t. Put L=n/H, U=n/K. For t in [L,U],

    F(t)=A(t)-A(L) >= max(0,delta'*t-u'*L).

By partial summation, the harmonic mass of permitted steps in (L,U] is

    F(U)/U + integral_L^U F(t)/t^2 dt
      >= delta'*log(delta'*U/(u'*L))

when U>=u'*L/delta'; otherwise use zero. This last expression follows by substituting the positive-part lower envelope, integrating from u'*L/delta' to U, and canceling its endpoint term. Thus H/K>(u/delta)*exp(1/delta) permits delta',u' close enough that the lower bound is >1+sigma. The band theorem applies for all sufficiently large n, proving (2), including robustness and strict saving.

For any full K..H row its step must satisfy n/(H+1)<d<n/(K-1), and it covers at most min(H,ceil(n/d)) points. Thus a necessary capacity bound for every exact system is

    n <= sum_{d in A, n/(H+1)<d<n/(K-1)} min(H,ceil(n/d)).   (8)

For an asymptotic-density alpha set, counting these finitely many step intervals gives the normalized limit alpha*C(K,H), with C(K,H)=sum_(j=K-1)^(H-1)1/j+1/(H+1) (the level-count formula in the periodic review). Hence alpha*C>=1, and C<=log(H/K)+2/(K-1). Together with (2) for u=delta=alpha this gives sharp H_min/K->exp(1/alpha) and bounded additive error for EVERY such allowed set.

For general delta<u construct a SINGLE worst-case set A as follows. Enumerate pairs of integers H>=K>=3 in a schedule in which each pair appears infinitely often. At stage s choose an integer n_s so large relative to the previous endpoint that L_s=floor(n_s/(H+1)) exceeds s^2 times the previous endpoint, and U_s=floor((n_s-1)/(K-1))>=L_s. We define an integer cumulative count a(t), starting a(0)=0, with increments 0 or 1. On the fill phase after previous endpoint V through L_s, set

    a(t)=max(floor(delta*t),
             a(V)+floor(u*t)-floor(u*V)).

On the gap phase L_s<=t<=U_s, set

    a(t)=max(a(L_s),floor(delta*t)).

The two formulas agree at the join and at V; induction shows floor(delta*t)<=a(t)<=floor(u*t) and all increments are 0 or 1 (the maximum of two nondecreasing 0/1-increment sequences again has this property). Define A by the unit increments. At L_s, a(L_s)/L_s->u by the fill formula and V/L_s->0. Along stages of any fixed pair with (H+1)/(K-1)>u/delta, a(U_s)/U_s->delta by the gap formula. Such pairs appear infinitely, so the lower and upper densities are exactly delta,u. This construction also works for delta=u (then just take floor(delta*t)).

Now fix any K,H and its infinitely many stages. At those n=n_s, every count on a subinterval of the relevant step band has normalized limit equal to delta times its length in the scaled interval

    [u/(delta*(H+1)), 1/(K-1)],

and zero below its left endpoint. Indeed a(L_s)/n_s->u/(H+1), while for t>=L_s the gap formula gives a(t)/n_s as the maximum of this limit and delta*t/n_s, with integer errors o(1). The strict upper/lower endpoints in (8) differ by at most O(1) integers from these integer stage endpoints; d=1 is irrelevant. Since min(H,ceil(1/t)) is a bounded step function on this fixed band, (8) requires

    1 <= delta*integral_[u/(delta*(H+1)),1/(K-1)]
                  min(H,ceil(1/t)) dt,                     (9)

where an empty/reversed interval means zero. If nonempty, use min(H,ceil(1/t))<=1/t+1 to bound the right side above by

    delta*log(delta*(H+1)/(u*(K-1))) + delta/(K-1).

Every eventual H for this single A must therefore satisfy (3). The schedule is independent of which H_min is later chosen; each fixed pair is tested infinitely often. Bounds (2),(3) differ by only O_(delta,u)(1) as K grows. This proves sharpness over the entire class of allowed sets with specified lower and upper densities, not only over periodic sets or a varying family of adversarial finite sets.

## 8. Scope and reproducibility

The key new analytic result is the uniform rational-grid lower frame in Section 2, valid for any linear-size denominator subset, and the elementary cube count in Section 3. The cost-saving and all-location switch construction use dense arbitrary cubes rather than arithmetic progressions; the pairwise non-target-point and modulus disjoint elementary reservoirs are essential for the multiple-parameter conflict counts. Sections 7's two-density extremal construction and exact limiting ratio are independent consequences.

The entire theorem is analytic/combinatorial, relying on the stated standard Kahn coloring theorem, elementary Fourier orthogonality, compactness and Chernoff. It is not fully Lean-formalized. The accompanying code independently checks finite components; no computational evidence is used as a substitute for the infinite proof. See [check_dense_moduli21.py](../sims/check_dense_moduli21.py) and [DenseModuli21.lean](../sims/DenseModuli21.lean). These cover exact finite cube-count inequality, rational denominator estimates in wrapping and nonwrapping arcs, literal nonperiodic integer trades, and extremal density capacity limits. Lean checks the finite Cauchy-Schwarz inequality, cube unwrapping/orientation, injective affine positions, exact hit cancellation and shift arithmetic. No new original count; request independent mathematical review, especially the uniform frame and two-density sharpness.
