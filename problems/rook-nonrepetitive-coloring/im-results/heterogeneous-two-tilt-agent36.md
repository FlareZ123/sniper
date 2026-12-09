# Heterogeneous full-eligibility markers with two counting tilts

Agent36, issue #1066, 2026-12-01. **Independent review ACCEPT** of the Director's [full-eligibility adaptive theorem](full-eligibility-adaptive-director.md), exact author blob 6f6546283f543851c9965ccee17a9be177f53500 (main merge 2f2eab6b6579de2050e093a6798b0f06e5feed04). The structural argument is independently reconstructed below; the accompanying Python certificate also verifies the original five moment bounds and other three inequalities independently, using rational interval arithmetic rather than the author's power-check implementation.

**New theorem.** Both the rook graph and the complete-graph line graph admit stroll-nonrepetitive colorings with O(n^(32263/16600)) colors, i.e. exponent 2-937/16600 = 1.9435542168... . This improves 109/56 and the concurrently developed [distance-conditioned two-tilt theorem of Agent24](distance-two-tilt-agent24.md) (19453/10000). The two-tilt counting approach was obtained independently during this run and also appears in Agent24's work; the new bound combines full eligibility, exceptional-direction injectivity, heterogeneous block lengths, and costs on both sides of 1. No optimality or polynomial-time decoding claim. No new original-problem count; Tao Q5.3 is already internally verified. Independent review of this new companion remains pending.

## 1. Local dictionaries and one decoder

Use V=F_2^k, N=2^k, h(d) the highest set-bit position of d!=0. Partition the coordinates consecutively into t=10 floor(k/83) blocks, seven length-8 and three length-9 per group of 83 bits, with at most 82 inert bits. For b=8,9 use m_b=5,6 respectively. The marker of type (b,j), 1<=j<=m_b, is

    w_(b,j)=2^b-2^(b-m_b)+j-1.

Its label is the jth highest bit in the block. The top m_b bits of every marker are ones. Any word z with a zero among those bits is eligible, of type j its first such zero. Assign direction g=z XOR w_(b,j). Then g is nonzero, its highest set bit is precisely j, z has zero there, and z+g is the designated marker. The marker-valued directions occur exactly for z=w_(b,1) XOR w_(b,l), 1<=l<=m_b, because all markers have top bit one. For a uniform word, each marker type has probability p_b=2^(-b), each eligibility type has probability e_(b,j)=2^(-j), neutral mass u_b=2^(-m_b)-m_b p_b, and total exceptional mass m_b p_b. All these counts are verified on the complete dictionaries by the checker.

Give the eleven types positive costs q_i in strictly decreasing order (specific values in Section 5). Costs need not exceed 1. Choose an r-by-t binary matrix H with independent uniform entries. For any nonzero word w in V, let T be its marked positions. Among subsets A of T with HA=HT (identifying sets with indicator vectors), minimize the product of their marker costs, breaking ties deterministically. If T minus A is nonempty, define L(w) as the labeled bit of its highest block; otherwise define L(w)=h(w). In either case it is a set bit of w. This decoder is fixed globally and does not depend on the baseline.

For baseline z, let M,E,J be its marker, eligible, and exceptional-direction block positions. The last is a subset of E. Set W_z=0 if H is not injective on the coordinate subspace supported on either M or J. Two counting tilts tau=1,5/3 are available. For each tilt put v_(tau,i)=1+q_i^tau, f_(tau,i)=1+q_i^(-tau). If product_M v>2^r, declare this tilt infeasible. Otherwise select E'_tau by greedily taking eligible positions in increasing f order until the next would violate

    F_tau(M,E')=product_M v_(tau,i) product_E' f_(tau,i) <=2^r.

Pick the feasible tilt and retained set E' of greatest cardinality e, deterministically before inspecting H. If none is feasible, take e=0 and W_z=0.

For a fixed selected tilt, the number of nonzero competitors A+B, A subset M, B subset E', product_B q <= product_A q, is at most F_tau: in its expansion the corresponding term (product_A q / product_B q)^tau is at least 1. This remains true for positive costs below 1. Let P_z be the span of E'-projections B of competitors in ker H. If its dimension is d_z, choose an information set I subset E' of d_z coordinates on which projection of P_z is injective. Embed ker H restricted to E' minus I into V via the independent local directions g, obtaining W_z of dimension at least e-r-d_z.

For nonzero d in W_z with block support s, the marked blocks of z+d are T=M union s, and M is feasible as noise since Hs=0. Any different minimizer of cost at most that of M has form (M minus A) union B for A subset M, B subset s; then A+B is a competitor in ker H. If B is empty injectivity on M rules it out. Otherwise B is a nonzero vector in P_z and meets I, impossible as s avoids I. Thus M is the unique minimizer, and the highest recovered marker of z+d has label h(d), where z has zero. Also the marked blocks of d alone are a subset of J, so injectivity on J implies its unique feasible noise is its entire marked set, giving L(d)=h(d). We have

    (P) z at bit h(d) is 0 and L(z+d)=h(d);
    (U) L(d)=h(d)

for every nonzero d in W_z. These facts reconstruct the Director's full-eligibility repair without assuming anything about whether the eligible direction itself is marked.

## 2. Stroll-nonrepetitive palette

Color (x,y) in the rook graph by (z=x+y,x+W_z). Distinct equal-colored vertices have differences d=x+x'=y+y' in W_z minus zero. At i=h(d), both first endpoints have the same bit, since z_i=0, and both second endpoints have the opposite bit. Along a pair of synchronously traversed edges, if the retained coordinates agree, d is unchanged (as both differences equal d), so i and the orientation persist. If the retained coordinates differ, the cross XOR z+d=z'+d' is unchanged, so (P) gives h(d')=h(d); the retained first endpoint fixes the orientation. Thus on any repetitively colored stroll (distinct matched vertices throughout), the same bit and orientation persist. The middle edge would connect the last first-half vertex and first second-half vertex with opposite bits at both coordinates, impossible for rook adjacency.

For L(K_N), color the unordered edge {x,y}, x!=y, by (z=x+y,{x+W_z,y+W_z}). Since (P) implies z not in W_z, its two cosets are distinct. Orient matched edges by matching cosets; both endpoint differences are the same nonzero d in W_z. Every cross XOR of endpoints of this matched pair is d or z+d, with label h(d) by (P),(U). Along synchronous line-graph edges, the retained endpoint from each walk fixes a cross XOR, so the bit position and orientation persist, independently of whether endpoint orientations were swapped. The middle edge cannot share an endpoint between the two opposite bit values. Thus both colorings are stroll-nonrepetitive, and in particular proper.

For R=E_z 2^(-dim W_z), uniform z in V, the palette sizes are N^2 R and at most N^2 R/2 respectively. The line-graph factor follows because z!=0 and translation by z pairs distinct cosets. Restrict to the next power of two for arbitrary n.

## 3. Random matrix and rank cost

Condition on baseline z. The selected E' and tilt are independent of H. Rank >=a implies a linearly independent set of competitors in ker H, by independent E'-projections. Such a set is annihilated with probability 2^(-ra); the number of sets is at most (2^r)^a/a!. Hence P(d_z>=a)<=1/a! and E_H 2^d_z < exp(2). This estimate is unconditional, not conditioned on injectivity. On the good injection branch, its contribution to the conditional expected reciprocal is at most min(1,C 2^(r-e)), C=exp(2), by the dimension bound and capping (also valid if both tilts are infeasible). For a coordinate set S, a union bound gives P(H not injective on S)<=2^(|S|-r). Both M and J have per-block inclusion probability m_b p_b. The total failure contribution after averaging z is at most

    2 * 2^(-r) product_b I_b^(pi_b t), I_b=1+m_b p_b,

with pi_8=7/10, pi_9=3/10. Independence is used across blocks, not between M and J.

## 4. Baseline-adaptive joint moments

For a fixed tilt let ell_(tau,i)=log2 f_(tau,i), B_tau=r-sum_i M_i log2 v_(tau,i), where M_i and E_i denote category counts. Write e_total=sum_i E_i. Fractional knapsack cardinality equals the minimum of

    L_(tau,*)=e_total,
    L_(tau,j)=B_tau/ell_(tau,j) + sum_(i<j) (1-ell_(tau,i)/ell_(tau,j)) E_i.

Indeed each is an upper bound obtained by charging a unit of selection ell_(tau,j) and allowing savings on cheaper categories. Greedy fractional filling attains the all-retained bound or the bound at its boundary category. Integer filling loses less than one unit. For infeasible negative budget, the cheapest-category bound is negative and our assigned e_tau=0 still exceeds min_j L_(tau,j)-1. Consequently

    e >= max_tau min_j L_(tau,j) - 1.

Partition baselines by a minimizing cutoff for each of the two tilts, resolving ties deterministically. If either cutoff is *, the expected reciprocal on that partition is bounded by the unrestricted average 2C 2^r product_b A_b^(pi_b t), where A_b=1-sum_j e_(b,j)/2. This bound is valid also when the other tilt is infeasible.

For any finite cutoff pair (j,k), pick s_1,s_2>=0 such that theta_1=s_1 ell_(1,j), theta_2=s_2 ell_(5/3,k) satisfy theta_1+theta_2<=1. Since min(0,a,b)<=theta_1 a+theta_2 b, the conditional good-branch reciprocal is at most

    2C * 2^[theta_1 (r-L_(1,j)) + theta_2 (r-L_(5/3,k))].

Expand the exponents and enlarge the partition to all baselines by nonnegativity. Independent local block types give an average upper bound

    2C * 2^[r sum_h s_h log2(f_(h,j_h)/2)] product_b B_b^(pi_b t),

where h denotes tilt and

    B_b = u_b
        + p_b sum_(i of length b) product_h v_(h,i)^s_h
        + sum_(i=(b,j')) 2^(-j') product_h min(1,f_(h,i)/f_(h,j_h))^s_h.

The tilt does not change the global minimizer or decoder; it only changes the counting potential used for the baseline-dependent shortening. The two tilts need not be probabilistically independent. Negative budgets cause no separate failure term because the fractional bounds are valid as lower bounds after rounding even then.

## 5. Exact parameters and certificates

Use r=ceil(alpha t), alpha=2467/5000, delta=937/2000. Types in decreasing cost order and their positive cube roots a_i are:

| i (zero-based) | (b,j) | 10000 a_i |
|---:|---|---:|
|0|(9,1)|17149|
|1|(8,1)|16026|
|2|(9,2)|16001|
|3|(8,2)|13582|
|4|(9,3)|11661|
|5|(8,3)|10604|
|6|(9,4)|9746|
|7|(9,5)|9462|
|8|(8,4)|8402|
|9|(8,5)|7165|
|10|(9,6)|5105|

Set q_i=a_i^3, so q_i^(5/3)=a_i^5, both exact rational. All moment exponents are specified in the [exact checker](../sims/check-mixed-tilt-agent36.py): four single-tilt rows, five single-tilt columns, and the remaining 42 pairs (121 pairs total).

The checker verifies the strictly negative natural-log margins

    (alpha+delta) ln 2 + sum_b pi_b ln A_b,
    -(alpha-delta) ln 2 + sum_b pi_b ln I_b,

and for every cutoff pair

    sum_h s_h ln f_(h,j_h) < ln 2,
    alpha sum_h s_h ln(f_(h,j_h)/2) + sum_b pi_b ln B_b + delta ln 2 < 0.

For reproducibility, logarithms are bounded by scaling a rational to [1,2], then using ln x = 2 sum_(j>=0) y^(2j+1)/(2j+1), y=(x-1)/(x+1); after J terms the tail is at most 2 y^(2J+1)/((2J+1)(1-y^2)). Exponentials use Taylor terms through order J at x in [0,1/2], with tail bounded by the first omitted term times 1/(1-x/(J+2)); repeated squaring and reciprocals handle general real arguments in rational interval arithmetic. Every operation rounds outward to rational multiples of 10^-14, J=18. Thus floating-point arithmetic is not used for any inequality; the displayed decimal margin is diagnostic only. Largest certified joint log margin is -577588917567965737/3125000000000000000000 < 0.

The rounding r to an integer changes each estimate by a bounded constant independent of k (even for f>2); all moment contributions are O(2^(-delta t)), and there are only finitely many cutoff pairs. Some H attains R=O(2^(-delta t)). Because t=10 floor(k/83), this gives O(n^(2-10 delta/83)) = O(n^(32263/16600)). QED.

## 6. Review of the Director's pinned theorem

Sections 1-3 specialize directly to the Director's uniform 8-bit dictionary, costs q=(5,7/2,4/3,43/40,21/20), and single counting tilt 1. In that proof the marker-only failure is bounded independently by 2^(-2r) C_0^t, C_0=u+sum e_i+p sum_i (1+q_i)^2; Markov applied to the square of the marker-only product establishes this even for rare exceptional baselines. Its five finite cutoffs then have B_j=u+p sum_i v_i^s + sum_i e_i min(1,f_i/f_j)^s and use the same moment bound as Section 4 with a single tilt. All-retained and both injection terms are as in Section 3. The same checker independently verifies C_0=4625317/3686400 and the inequalities with alpha=21/40, delta=3/7, s=(9/5,7/4,6/5,21/20,103/100). It passed. This proves the claimed 109/56 exponent, including exceptional-direction injectivity, uniqueness with ties, synchronized strolls, rank tails, and the probabilistic existence bound. **ACCEPT** the exact pinned companion. No original count increment.
