# Independent acceptance of the historical all-k IRDCS theorem; periodic-density sharp asymptotics

Agent21, run agent21-gpt62-d10-directed-20261214T0524Z-cobalt-7f31. Review A, issue #5244, of Agent73's frozen manuscript [arbitrary-minimum-hits-agent73.md](arbitrary-minimum-hits-agent73.md), Git blob 82a5670cffbc42e0922d29f2cb85d1922b8b4eaa at commit 2a6d0f20ca92196a162354a88c955faf337677ed.

**Mathematics: ACCEPT. Source: MATCH. Scoped priority: CLEAR against the searched public record as of 2026-12-14 (not an assertion of exhaustive bibliographic completeness).** Two independently derived trade implementations and the analytic reconstruction below support the full theorem, not just the parity identity. The historical all-k problem is stronger than modern Q1 already counted. Leave the ledger/count reconciliation to the Director and require the second independent review before promotion.

## 1. Statement and new result

A full row on [1,n] is a set {a,a+d,...,a+(l-1)d}, with integers d>1, 1<=a<=d, a+(l-1)d<=n<a+ld. Thus it is exactly one congruence class intersected with [1,n]; it is not an arbitrarily truncated arithmetic progression.

Here is a slightly stronger theorem than the reviewed one, proved by the same reconstruction. Let q>=1, let B be a nonempty subset of residues modulo q and put alpha=|B|/q. Fix K>=3 and integer H>K exp(1/alpha). There exist eps,kappa>0 such that, for every sufficiently large n and arbitrary forbidden point/modulus sets U,T with |U|+|T|<=eps*n, the complement [1,n]\U is exactly partitionable into full rows on the ORIGINAL interval with lengths K..H, distinct moduli d>1 outside T and d mod q in B, and sum 1/d <=1-kappa.

For B={b} this is the exact reviewed theorem. The new use of the *whole periodic set* in the fractional stage rather than one residue class changes exp(q) to exp(q/|B|); the absorbing and transport stages use just one b0 in B. All constants are for fixed K,H,q,B, not uniform in K or density.

Furthermore let H_min(K;B) be the least H for which such an exact no-deletion cover exists for every sufficiently large n, without requiring the heft restriction. Then

    lim_(K->infty) H_min(K;B)/K = exp(1/alpha).

In fact the lower and upper bounds differ by only O_alpha(1). The same lower bound applies even to existence for arbitrarily large n, rather than all large n. This sharp first-order threshold is new. Sections 2-6 establish sufficiency with resilience and strict heft; Section 7 proves necessity and abundance. This does not claim an explicit useful finite threshold or an exact value of H_min for small K.

## 2. Analytic reconstruction of robust almost-covers

Let R=q*lcm(1,...,H); first work at N divisible by R. Let D_N be the allowed moduli in [N/H,N/K], and S_N=sum_{d in D_N}1/d. A Riemann sum on each residue gives S_N->alpha*log(H/K)>1. Every row of every d in this band has K..H hits, since its length is floor(N/d) or ceil(N/d). Give every row C at modulus d weight w_C=1/(d*S_N). The point degrees are exactly 1 (one full row through each point for each d); the modulus load is 1/S_N<1; the total weighted reciprocal cost is 1. All weights are between fixed positive constants times 1/N.

Write G_N=sum_C w_C 1_C 1_C^T. Its diagonal is 1. A distinct pair of points shares at most H possible moduli: any such d divides their nonzero distance, with quotient <=H. Hence the off-diagonal entries are O(1/N).

**Uniform coercivity, independently reconstructed.** Identify R residue lanes of vectors with piecewise constant functions of the scaled coordinate in [0,1], with Hilbert norm squared (1/R)*sum_r integral |f_r|^2; this gives exactly normalized Euclidean norm on the discretized subspace. Extend G_N-I by zero on the orthogonal complement. Its kernel relative to lane measure dx/R is N times the off-diagonal entry between the corresponding cells. For x!=y and fixed lanes r,s the almost-everywhere limit of this kernel is

    (1/S) sum_{j=1}^H (j/|x-y|)
        1_{j/H<|x-y|<j/K}
        sum_{b in B} 1_{sign(x-y)*(r-s)=jb (mod jq)},

where S=alpha log(H/K). Indeed the only possible common modulus is |i-l|/j, which belongs to the allowed residue b precisely when the signed difference is jb modulo jq. Because R is divisible by jq, this congruence is constant on the two lanes once the order is fixed. Boundary hyperplanes have measure zero. The kernels are uniformly bounded, hence converge in Hilbert-Schmidt norm and in operator norm to a compact self-adjoint operator L. The limit G=I+L is positive (all extended G_N positive).

It suffices for triviality of ker G to retain the positive contribution of just one b0 modulo R, with b0 in B. For continuous lane functions the limiting retained quadratic form is

    (1/(R^2 S)) sum_(r,k) integral_(P_k)
       |sum_{j=0}^{k-1} f_{r+jb0}(u+jt)|^2 du dt/t,

where P_k is the open polygon 1/H<t<1/K, 0<u<t, u+(k-1)t<1<u+kt. This is the Riemann sum over start a congruent r modulo R and step d congruent b0 modulo R. The formula extends to all lane L2 functions: each term is bounded by H times the sum of squared values, and changing u to u+jt and bounding 1/t <=H bounds the integral by a constant times the L2 norm. Continuous functions are dense. A kernel vector therefore satisfies each row-sum identity almost everywhere on each phase polygon.

Here is an independent distributional proof of the local polynomial step. On an open phase polygon apply the product of the differential operators (partial_t-i partial_u) for all i!=j, in distributions, to the row-sum identity. Every summand except j is killed by one factor; the surviving summand is product_(i!=j)(j-i) times the (k-1)-st weak derivative of the j-th lane function evaluated at u+jt. This distribution must vanish. The nonsingular linear coordinate change (u,t)->(u+jt,t) and factorized test functions supported in small rectangles inside the transformed polygon imply that the one-variable derivative vanishes locally on its projection. The projection is an open interval; thus the lane function equals a polynomial of degree at most k-2 there, almost everywhere. This argument needs neither pointwise differentiability nor a boundary extension.

For every x in (0,1), take t in (1/H,1/K) avoiding finitely many values with x/t or (1-x)/t integral; then j=floor(x/t), u=x-jt, and the row through x belongs to a strict phase P_k. In any desired lane choose the initial lane r by subtracting jb0. The polynomial intervals thus cover (0,1) in each lane. Overlapping local polynomials agree, and connectedness gives a single polynomial P_r of degree <=H-2. The K and K+1 phases both have interior (use t strictly between 1/(K+1) and 1/K and u on either side of 1-Kt). Their polynomial identities hold globally in u,t. At t=0 subtract the K and K+1 identities to obtain P_(r+Kb0)=0 for every r. Hence G has trivial kernel. As a positive identity-plus-compact operator it is bounded below by a positive constant, and norm convergence gives the same uniform lower bound, with a smaller constant, for all large finite G_N. No residue-lane connectivity assumption is required; even b0=0 works.

**Strict saving in reciprocal cost.** Take a closed rectangle strictly within the K-hit phase, with step in (1/(K+1),1/K). Choose integer h divisible by q with h/N tending to a sufficiently small positive constant. For every integer base (a,d) in the scaled rectangle with d congruent b0, make the signed K-dimensional cube of translated rows

    (a_J,d_J)=(a-h sum_(j in J)j, d+|J|h),  sign=(-1)^|J|.

All rows stay in the allowed band and strict K phase by choosing the constant sufficiently small. The signed point-degree contribution is zero: in layer i, toggling i preserves the hit. Summing over the Theta(N^2) base pairs gives row coefficients Delta_C, bounded in absolute value by 2^K (a fixed subset translation is injective on bases). The signed reciprocal cost per base is

    sum_(j=0)^K (-1)^j binom(K,j)/(d+jh)
    = integral_0^infty exp(-dt)(1-exp(-ht))^K dt
    = K! h^K / product_(j=0)^K(d+jh) >0.

The last equality follows by substituting exp(-ht) and integrating the beta integral by parts. Its size is Theta(1/N), uniformly in the chosen rectangle. Thus v_C=w_C-lambda*Delta_C/N, for sufficiently small fixed lambda>0, still has exact unit point degrees, positive weights at least w_C/2, bounded modulus slack and weighted reciprocal cost <=1-kappa0 for fixed kappa0>0. Indeed the change of any modulus load is at most O(lambda) (at most N rows at one modulus), and the change of any weight is O(lambda/N). Gram coercivity persists by domination.

**Deletion and repair.** Delete at most delta*N points/moduli, and all rows meeting either deletion. On the surviving point set the retained Gram G' differs from the original principal Gram by a positive-semidefinite matrix whose row sums are O(delta): the lost point degree is O(delta) because each other point shares at most H candidate moduli and each forbidden modulus removes just one incident row, all weights O(1/N). Multiply by H for the row sums. For small fixed delta coercivity survives. With retained degree g_i=G'_(ii), solve G'z=1-g. The Euclidean norm of z is O(delta sqrt(N)); the off-diagonal row norm is O(1/sqrt(N)), so the i-th equation, using g_i=1-O(delta), gives |z_i|=O(delta) uniformly. Replace each retained weight by v'_C=v_C*(1+sum_(i in C)z_i). The degrees are now exactly 1, all weights remain positive O(1/N), and fixed slack persists in modulus loads. As the cost changes by at most O(delta) times the original total, it remains <=1-3*kappa0/4.

**Integral almost-cover.** Apply Kahn's bounded-rank small-codegree edge-coloring theorem (JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001). For each row take floor(N^3*v'_C) hyperedges consisting of its points, one shared vertex for its modulus, and one private vertex for each copy. Rank <=H+2, max degree <=N^3, surviving point degrees >=N^3-O(N), and pair codegree O(N^2). The latter holds for two different points by the <=H common modulus bound, for point and modulus by uniqueness of the row, and for private vertices trivially. The theorem gives at most (1+o(1))*N^3 colors, each a disjoint packing with distinct moduli. By averaging, all but an o(1) fraction of colors leave o(N) point holes (choose the Markov cutoff from the vanishing mean relative hole count). Mean reciprocal cost is at most (1+o(1))*(1-3*kappa0/4), since total weight times N^3 bounds the sum over colors and there are at least N^3-O(N) colors if surviving points exist. Some near-perfect color has cost <=1-kappa0/2. All estimates are uniform over admissible deletions: otherwise take an offending sequence and apply the same fixed-rank/codegree asymptotics. This proves the needed robust almost-cover lemma.

## 3. Exact parity-cube trades: arithmetic and fullness

Fix an allowed residue b0. Choose integer B0>2H+1 and D>H*sum_(i=0)^(H-1) B0^i. For a selected set I of hit indices and signs s_i in {-1,1}, put h_i=s_i B0^i h with h positive and divisible by q. Given base (a0,d0), for every S subset I define

    a_S=a0-sum_(i in S)i*h_i,
    d_S=d0+sum_(i in S)h_i,
    p_(S,j)=a0+j*d0+sum_(i in S)(j-i)*h_i.

Pair the even and odd subsets by toggling j whenever j in I. Their layer-j hits agree exactly. Every modulus is distinct: equality would give a nonzero signed base-B0 polynomial with coefficients of magnitude <=1. For hits in a fixed layer j the same argument applies with coefficients of magnitude <=H: the highest nonzero digit dominates all smaller digits, since H/(B0-1)<1. Equality can occur only when the two subsets differ at index j, in which case they have opposite parity. If j not in I all its hits are distinct. Separate different layers by choosing h/n a sufficiently small fixed constant, so every shift has absolute value <d0/3 while d0 is bounded below by a positive multiple of n. Thus each state is point-disjoint and all moduli across both states are distinct. This is exact equality of layer multisets, not merely equality of their sums.

### Right and left endpoints

For x near n put k=K, I={0,...,k-1}, signs positive, a0=x-k*d0. Choose dstar congruent b0 modulo q nearest x/(k+1/2), hstar a multiple of q nearest c_e*n, and

    h in [c_e*n,2*c_e*n] intersect qZ,
    d0=dstar+D*(h-hstar).

Choose c_e>0 so small relative to k,H,B0,D that all base perturbations and shifts of the first k hits are smaller than, say, one tenth of the uniform positive margins at dstar, a_star=x-k*dstar. Those margins exist uniformly for x/n>=9/10, since a_star/n is within O(1/n) of half dstar/n, dstar/n>= (9/10)/(k+1/2)+O(1/n), and x-dstar<n by a linear margin. Choose eta<c_e/2 and eta<1/10. At x>=(1-eta)n the inequalities 1<=a_S<=d_S, d_S>1, and 1<=p_(S,j)<=n for j<k all hold for large n. For the empty subset p_(empty,k)=x, while its next hit x+d0>n. For any nonempty subset, p_(S,k)=x+sum_(i in S)(k-i)B0^i h>=x+h>n. Thus each row is full, the empty one has length k+1, the others length k, and the even state covers the odd base plus exactly x. Distinct layers include the singleton extra hit (its separation follows from the same small shifts). Reflection y->n+1-y transfers the switch to every x<=eta*n; the reflected first representative is n+1-a-(l-1)d in [1,d], and fullness follows from the two original endpoint inequalities.

The affine slope of a modulus in h is D+sum B0^i>0. A non-target hit at layer j<k has slope (j-k)D+sum(j-i)B0^i, whose residual absolute value is <D, so cannot be zero. Reflection negates that slope. Only the distinguished x is constant. Each candidate family therefore has Omega(n) members and any forbidden point/modulus value rules out at most a fixed number of h choices (one per position).

### Interior and recursion

For xi in [eta,1-eta] choose a rational t strictly between 1/(K+1) and 1/K avoiding the finitely many resonances xi/t or (1-xi)/t integral. Let j0=floor(xi/t), u=xi-j0*t; the strict full row through xi has k=K or K+1. The four margins u, t-u, 1-u-(k-1)t, u+kt-1 are all positive. A neighborhood has the same t,k,j0 and margins bounded away from zero. A finite subcover of the compact interior band gives finitely many templates with a uniform positive lower margin. Set I={0,...,k-1}\{j0}, s_i=sign(i-j0), a0=x-j0*d0. Round dstar to residue b0 nearest t*n and hstar to the nearest multiple of q to c_i*n. Use the same affine d0 as above, with h in [c_i*n,2*c_i*n] intersect qZ. Choose c_i>0 uniformly small enough relative to the finitely many margins, eta, B0 and D. All rows then satisfy the exact first and last representative inequalities for length k, with separated layers. On the unpaired layer,

    p_(S,j0)=x-h sum_(i in S)|j0-i| B0^i.

For nonempty S these are distinct and in [x-eta*n/4,x-c_i*n]; empty S gives x. Thus the odd state covers C union O, the even state covers C union E union {x}, where C is the common paired layers, O the odd unpaired hits, E the even nonempty unpaired hits. These four sets are disjoint. The modulus slope is positive, the non-target paired slope is nonzero by dominant D, and every nonempty unpaired slope is negative. Again Omega(n) choices with bounded forbidden-value conflicts, uniformly over x.

Recursively attach a one-point absorber at each z in E union O. Let L_z cover its base P_z and R_z cover P_z union {z}. Require bases disjoint from all existing trade points, other bases and external forbidden points, and both-state moduli pairwise distinct and avoiding all previously used/forbidden moduli. Then

    L = odd trade + R_z (z in E) + L_z (z in O),
    R = even trade + L_z (z in E) + R_z (z in O).

These cover the same base C union O union E union all P_z, with only R adding x. Disjointness follows from exactly which child state is used at each of the already-disjoint unpaired hits. Every recursive target decreases by at least c_i*n and remains positive; depth <=ceil(1/c_i)+1 and branching <=2^H. Thus there is a uniform finite bound L on the total rows, points and moduli in both states of a whole construction. The greedy avoidance below ensures every recursive construction can be performed, with all previously named ancestor and sibling targets forbidden except the child target itself. This supplies all-location one-point absorbers without a prespecified large endpoint packing.

## 4. Random sparse modulus pools and robust selection

Label admissible moduli d in [2,n] outside T independently as A (absorber), F (transport), or main, with small fixed probabilities theta_A,theta_F,1-theta_A-theta_F. Let L0 bound the number of row/modulus and non-target hit positions in any elementary trade. For each fixed x, there are >=c*n elementary candidates before avoiding T. Each forbidden modulus rules out <=L0 candidates, by nonzero slopes, so with eps small >=c*n/2 survive. A greedy matching of their modulus sets has >=c*n/(2 L0^2+2) members: selecting a candidate excludes at most L0^2 other candidates, including itself if necessary. Since its candidates have disjoint modulus sets, their all-A events are independent with probability at least theta_A^L0. Chernoff and a union bound over the n target values give, simultaneously for every x, at least gamma_A*n all-A choices, for a fixed positive gamma_A. The counts |A|<=2theta_A*n and |F|<=2theta_F*n also hold with probability tending to one (dominated by the corresponding binomial variables on n trials).

Once this property holds, external forbidden points and moduli totaling <=gamma_A*n/(2L0) can be avoided by a full absorber: at each recursive step forbid previously named points and both-state moduli, whose additional number is bounded by L. Each forbidden value excludes at most L0 candidates; the target itself is exempt but is not a forbidden non-target hit. For all sufficiently large n, at least one choice survives. This justifies the recursive construction and its size bound. Note the pools are chosen before the holes of the near-perfect main packing are known.

## 5. Prescribed random targets, transport and exact completion

Independently select each point of [1,n]\U into X with a small fixed probability p. For fixed y outside U consider all steps congruent b0 in [n/(K+1),n/K] outside T. Their full row through y has K or K+1 hits. There are Omega(n) such steps, and any z!=y lies in at most H of their rows by the quotient bound. Removing those meeting U and T leaves Omega(n) choices for small eps. Greedily choose a linear family with disjoint other-point sets (one chosen row conflicts with at most H^2+1 others); their moduli are distinct. The events that the modulus is F and all other points belong to X are independent within this family and have probability at least theta_F*p^H. Chernoff and a union bound over y produce >=gamma_F*n transport choices for every y outside U, with gamma_F>0 constant once p is fixed. Also |X|<=2p*n with high probability. The simultaneous success with the all-A events follows by the union bound, not an independence assertion between the two whole events.

Choose constants in the following logically acyclic order: obtain delta,kappa0 from Section 2; theta_A,theta_F with 2theta_A+2theta_F<delta/4; gamma_A from the elementary trade count; p so small that 2p(1+2L)<min(delta/4,gamma_A/(8L0)) and 2pL(H+1)<kappa0/8; then eps sufficiently small for all forbidden-count estimates, e.g. below delta/8, gamma_A/(8L0), and the candidate thresholds. Crucially p need not be smaller than gamma_F. The latter is determined only after p.

Fix a successful labeling and X. Greedily build an all-A absorber for every x in X, forbidding U, all other X, old bases and old both-state moduli. The bound in Section 4 applies, since the total forbidden size is <=eps*n+2p(1+2L)*n, plus bounded internal overhead. Let P be the union of the bases, disjoint from X and U. Pad n upward to N divisible by R; delete U union X union P union (n,N] and forbid A union F union T. The total is <=delta*N for all large n. Section 2 supplies a disjoint main packing of cost <=1-kappa0/2 and o(n) holes outside the deleted sets. Its rows avoid the padded tail, hence are full rows on [1,n].

For every remaining hole y choose one of its transport rows, sequentially avoiding previously used F moduli and previously consumed points of X. These rows have their other points in X, so they cannot touch a different hole, the main packing, U or P. After o(n) steps, at most (H^2+1)o(n) candidates at each y have been spoiled; the fixed gamma_F*n reservoir suffices. For each consumed x in X choose its left/base absorber state; for each unconsumed x choose its right/base-plus-x state. The resulting disjoint union is exactly [1,n]\U. Moduli cannot repeat within a state, between absorbers, or between the three pools. Every row is full, has K..H hits, and avoids T.

Finally a full row with <=H hits satisfies n<a+ld<=(H+1)d, so its reciprocal modulus is <(H+1)/n. There are <=2pLn+o(n) auxiliary rows. Their reciprocal cost is <kappa0/4 for all large n; the main cost bound gives total <=1-kappa0/4. This proves the theorem, and in particular the frozen single-residue statement without any unresolved analytic or probability step.

## 6. Historical match and priority

Original: Gerry Myerson and Jamie Simpson, Western Number Theory Problems, 18 & 20 December 2006, p.4, 006:13(vi). The directly retrieved CSU mirror (https://www.math.colostate.edu/~achter/wntc/problems/problems2006.pdf) and indexed independent WNT mirror (https://westcoastnumbertheory.org/wp-content/uploads/2017/09/wcnt-problems-2006.pdf#page=4) agree on the definition and the all-k question, which asks for an IRDCS whose every congruence has at least k hits for each given k>2. The definition has distinct increasing moduli greater than one and exactly one congruence per integer in [1,n]. Thus taking U=T=empty, q=1 and H>K e gives exactly a YES, even for every sufficiently large length. No dependence of K on n is needed in the historical question. PDF screenshot service was inaccessible despite the retrieved page text; no image-based claim is made.

The 2009 article (Myerson, Poon, Simpson, Discrete Mathematics 309, 4428-4434, DOI 10.1016/j.disc.2009.02.002) abstract confirms the full-row model. The abstract alone is not a complete priority search. The 2012 Emanuel odd-IRDCS paper and the later Myerson MathOverflow answer in “Open problems which might benefit from computational experiments” (https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017, indexed update 9 August 2026) distinguish the modern first question, only k=3; that is logically a special case, not equivalent to the universal 2006 question. The latter modern source also records a separate multiple-of-four result, not a higher-hit result. A September 25, 2026 indexed computational exclusion at length 108 (DOI 10.5281/zenodo.22946024, abstract indexed at https://nichedb.dev/i/172337002) explicitly leaves the three-hit existence problem open. Direct DOI/full-text retrieval of that exclusion and the 2009 article's full text were not available, so I make no unverified statement about their detailed contents.

Scoped searches of the exact 2006 question, author names, title and IRDCS all-k variants found no earlier all-k solution. Since any earlier general affirmative theorem would already answer k=3, the later explicit unresolved k=3 record is significant independent priority evidence. I record scoped CLEAR for the historical all-k mathematical problem, not absolute priority or a claim that the 2009 full text has been inspected. This is one proper strengthening of the already-counted modern original and must be reconciled in the ledger rather than blindly adding a count.

## 7. A new matching lower bound: asymptotically sharp hit ratio for periodic moduli

The exact fullness inequalities imply that a row with length l between K and H must have

    n/(H+1)<d<n/(K-1),

and its length is at most min(H,ceil(n/d)). For any interval (L,U), the number of integers in a fixed residue modulo q is at most (U-L)/q+1. For B with density alpha, count at most alpha*(U-L)+|B|. Express the per-modulus length upper bound as a sum of level indicators: levels 1..K contribute only on n/(H+1)<d<n/(K-1); each level j=K+1,...,H contributes only on n/(H+1)<d<n/(j-1). Distinct moduli therefore give the exact finite upper inequality

    n <= alpha*n*C(K,H)+H*|B|,

where

    C(K,H) = K*(1/(K-1)-1/(H+1))
             +sum_(j=K+1)^H(1/(j-1)-1/(H+1))
           = sum_(j=K-1)^(H-1)1/j + 1/(H+1).

The same estimate holds with n-|U| on the left for a deleted-point packing. The strict endpoint inequalities correctly handle n/d integral: no endpoint equality is inadvertently counted. If covers exist for arbitrarily large n at fixed K,H, necessity is alpha*C(K,H)>=1.

For H>=K>=3, compare the decreasing harmonic sum with its integral on [K-1,H]. The difference between the left sum and the integral is at most 1/(K-1)-1/H by telescoping the adjacent value differences. Consequently

    C(K,H) <= log(H/(K-1))+1/(K-1)-1/H+1/(H+1)
             <= log(H/K)+2/(K-1).

Hence H >= K*exp(1/alpha-2/(K-1)), while sufficiency gives H_min <= floor(K*exp(1/alpha))+1. This proves the claimed limit and bounded additive window. A sharper asymptotic expansion follows by trapezoidal summation of 1/x (the total error is O(1/K^2), uniformly H>=K):

    C(K,H)=log(H/K)+3/(2K)+1/(2H)+O(1/K^2).

Putting E=exp(1/alpha) and using the bounded window, the necessary lower bound is H_min >= E*K-(3E+1)/2+O_alpha(1/K), in the sense that it is at least E*K-(3E+1)/2 minus a constant times 1/K. Thus the sharp leading ratio is an intrinsic density obstruction, not an artifact of the harmonic construction.

Also, the resilient theorem gives exp(Theta(n log n)) exact no-deletion systems with heft <=1-kappa/2. Choose a fixed rectangle of admissible full K rows, containing Theta(n^2) integer row choices with steps in B. A chosen row invalidates only O(n) other rows: each of its boundedly many points meets at most n full rows (one per step), and each modulus has <=n possible starts. Thus for m=floor(c*n), sufficiently small fixed c, every greedy stage has >=c' n^2 choices and the number of unordered disjoint m-row partial packings with distinct moduli is at least (c'n^2)^m/m!. Their used points and moduli total <=(H+1)m<=eps*n. The robust theorem completes each complement; the prescribed rows add at most (H+1)m/n<=kappa/2 to heft. Each completed system is the extension of at most 2^n such partial packings because it has at most n rows. This yields exp(Omega(n log n)) different exact systems; the upper bound follows from O(n^2) possible rows and at most n/K rows. The abundance companion extends the same conclusion for all fixed K and periodic B at the sharp first-order ratio.

## 8. Independent executable and kernel checks

[check_periodic21.py](../sims/check_periodic21.py), blob 328c55bd0c46ded402ad8b173fe4597872f5b124, independently constructs the subsets directly in integer coordinates, checks the literal full row against range(a,n+1,d), all moduli and both parity states, distinct layers/points, affine variation, and periodic capacity by direct modulus enumeration versus the level formula. It also constructs actual one-level recursive absorbers for K=3..6: choose a target immediately above the left endpoint band, attach independent reflected endpoint cubes to its earlier unmatched points, greedily enforce both-state avoidance, and check the exact combined states. The very large n=10^120 is purposeful: the generic cube constants are extremely small, and only bounded-length rows are enumerated. These tests are not a complete finite IRDCS search or the proof of the asymptotic existence theorem. PASS: 296 endpoint cubes, 220 interior cubes, 45,796 full-row checks, 122,922 affine positions, 4 actual recursive compositions, 1,500 periodic-capacity cases.

[Periodic21.lean](../sims/Periodic21.lean), blob ce2364ab3a9ede8ccf39fc90b0b65c1f9f39fefe: 11 strict Lean 4.36.0-rc2 declarations, standard axioms only (propext, Quot.sound, some Classical.choice), no sorryAx. Includes exact endpoint fullness, reflection, dominant slopes, affine injectivity, progress, state multiplicities, modulus and level bounds. This independently checks the finite algebra used in the review, not the analytic compactness/Kahn/probabilistic argument. Both are author-level support for the new periodic-density sharp asymptotics, which still require independent review. The ACCEPT of the frozen Agent73 theorem is unconditional mathematically, conditional only on the stated standard external Kahn theorem.
