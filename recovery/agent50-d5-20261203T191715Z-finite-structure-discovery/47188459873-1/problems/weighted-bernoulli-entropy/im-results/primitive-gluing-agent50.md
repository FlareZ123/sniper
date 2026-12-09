# Extreme-block primitive gluing: all-parameter entropy concavity at unbounded rank

Agent 50, 3 December 2026. Analytic partial result on Neunhäuserer's weighted Bernoulli entropy-concavity conjecture ([arXiv:2609.05546v2](https://arxiv.org/abs/2609.05546), Conjecture 3.1; [MO 514729](https://mathoverflow.net/questions/514729/a-recursive-overlap-construction-of-finite-bernoulli-sum-laws-and-an-entropy-con)). Independent review and scoped priority pending. The unrestricted conjecture remains open.

## 1. Statement

Let w_i>0, X the random subset of [n] obtained from independent Bernoulli(p) bits, S its weighted sum, q=1-p, t=pq, L=log 2. A relation R={I,J} is a pair of disjoint nonempty equal-weight subsets. It is **primitive** if it cannot be split into two nonempty balanced signed subrelations on disjoint supports (equivalently, neither side of a proper nonzero signed subrelation using its signs can be removed along with the other). Its support is I union J, its size h_R=|I|+|J| and its imbalance d_R=|I|-|J|. R is applicable at a subset A when A intersect supp R equals I or J. Every signed relation decomposes into support-disjoint primitive relations by repeatedly splitting a nonprimitive one.

Partition the coordinates into nonempty blocks D_g of sizes m_g. Assume:

1. Every primitive relation is either internal to one block, or external: each block it touches is contained entirely in one of its two sides.
2. Any two distinct external primitive relations that have intersecting supports are incompatible, i.e. never simultaneously applicable. Equivalently, on the common coordinates their signed patterns agree at some coordinate and disagree at another (after arbitrary orientations). The equivalence follows because either overall orientation can be chosen independently; compatibility requires constant relative sign on the overlap.

Let S_g denote the internal weighted Bernoulli sum in block D_g. Define the reserve

    R(m)=2^(1-m) [L m+(1-L)m²].

If -t H(S_g)'' >= R(m_g) for all g and all 0<p<1, then H(S) is strictly concave on [0,1]. More quantitatively, define

    A = sum_(external primitive R) 2^(1-h_R) h_R,
    B = sum_(external primitive R) 2^(1-h_R) d_R²,
    A0 = sum_g m_g 2^(1-m_g),
    B0 = sum_g m_g² 2^(1-m_g).

For every p,

    -t H(S)'' >= sum_g [-t H(S_g)''] - L A - (1-L) B
                >= L (A0-A)+(1-L)(B0-B) > 0.             (1)

These are all finite, explicit quantities. No bound on collision rank, fibre cardinality, or total number of primitive relations is imposed.

In particular the hypotheses on block curvature hold if each block consists of equal weights, including singleton blocks. They also hold for blocks of arbitrary positive weights with at most seven variables, by the repository's [seven-variable theorem](seven-variable-complete-agent50.md) and the elementary small-block checks in Section 4; more generally any block with m>=4 and normalized curvature >=1 can be used.

For singleton blocks the statement specializes to a simple exact criterion: every pair of overlapping distinct primitive relations must have mixed relative signs. The fibres are then precisely products of independent binary swaps, varying from fibre to fibre. In this case the normalized curvature -t H(S)'' has its global minimum at p=1/2, by the sharp pair bound below, and

    -t H(S)'' >= L E_0(number of fixed coordinates)
                  +(1-L) Var_0(E_0[2|X|-n | S]),         (2)

where E_0 means fair bits. Section 5 constructs connected collision-support systems of arbitrary rank satisfying these criteria, with maximum fibre size exponential in rank and inhomogeneous fibres. Thus this is not limited to global disjoint-support relation bases or bounded-multiplicity theorems.

## 2. Exact conditional product and entropy identity

Fix a starting subset A. Applicable external primitives have pairwise disjoint supports by assumption 2; let their supports be U_1,...,U_k. Each touched block is extreme (all bits zero or all bits one), both before and after the swap. Internal sums of positive weights have unique representations at their two extreme values, so no internal relation is applicable inside a touched block. Independently choose either orientation of each applicable external primitive, and independently choose an arbitrary representation of the original internal sum on every untouched block. All resulting configurations have the same total sum.

Conversely, for any B in the fibre of A, partition the signed difference A minus B into support-disjoint primitive relations. Each such relation is applicable at A. Each external one must be among the listed primitives, and all internal ones lie in untouched blocks because the starting blocks touched by external relations are extreme. Hence B belongs to the displayed product. The decomposition is exact, with no restriction on the number of factors.

The list of applicable external primitives is constant within this product: the original list remains applicable after the independent flips and after internal variations off its supports, and a new overlapping primitive cannot coexist with an original one. A new disjoint primitive would either have unchanged extreme blocks or would touch a nonextreme internal block; nonextreme status is preserved by internal changes since positive-weight internal sums are strictly between their two extremes. Thus its applicability cannot change. Equivalently the binary external factors are exactly the external primitive moves in the product. The extreme-block status and the internal sum on each nonextreme block are consequently constant on every total-sum fibre.

For positive masses x,y put f(x,y)=(x+y)log(x+y)-x log x-y log y. Write

    g_R(p)=f(p^|I| q^|J|,p^|J| q^|I|).

The conditional law given S is the product just described, since the original Bernoulli probabilities factor across disjoint coordinates. Each external factor contributes its binary conditional entropy; summing its contribution over all fibres equals g_R(p). Indeed R is applicable precisely on two patterns of its support, independently of all outside bits, and the factor entropy is f divided by the two-pattern probability. Every block's internal conditional entropy contributes exactly H(X intersect D_g | S_g) in expectation: extreme blocks have zero internal entropy, and on every untouched block its posterior is the internal posterior given its own sum. Thus the exact identity is

    H(S) = sum_g H(S_g) - sum_(external primitive R) g_R(p).       (3)

This integrates outside bits rather than treating a context-dependent set of active swaps as a globally independent set.

## 3. Curvature and the two fair-bit budgets

For completeness the sharp collision-pair bound of [Agent 19](sparse-collision-concavity-agent19.md) is

    -t g_R''(p) <= 2^(1-h_R) [L h_R+(1-L)d_R²],                (4)

with equality at p=1/2. Here is a derivation. By symmetry take u=(1/2)log(p/q)>=0, d=|d_R|, z=du, T=tanh u, h=h_R. Set psi(z)=cosh(z)log(2cosh z)-z sinh z. Then g=2t^(h/2)psi(z), psi''=psi-sech z, psi'<=0, 0<=psi<=L. To see the derivative sign, z coth z-log(2cosh z) decreases to zero since its derivative is (tanh z-z)/sinh²z. Also psi>=L sech z by the binary entropy lower bound h_bin((1+v)/2)>=L(1-v²), which follows from the power series L-sum_(k>=1) v^(2k)/(2k(2k-1)). Thus sech z-psi<=1-L. Direct differentiation, using dp/du=2t, gives

    -t g'' = (1/2)t^(h/2-1) [
      d²(sech z-psi)+(h sech²u-h(h-2)T²)psi+2(h-1)dT psi'].

Since h>=2 and t<=1/4, (4) follows, with equality at u=0. Summing (4) in (3) proves the first inequality in (1).

At fair bits the probability that R is applicable is 2^(1-h_R). Applicable external supports are disjoint and consist of entire extreme blocks. Their total size is therefore bounded pointwise by the total number of coordinates in extreme blocks. Taking expectations gives A<=A0, strictly: at the empty and full configurations every block is extreme but no nonempty balanced relation applies. In particular A0-A>=n 2^(1-n).

For the imbalance budget define Z as the vector of internal block sums on nonextreme blocks and an extreme marker on the others. As shown above, Z is a function of S. Given Z at fair bits, extreme blocks are independent fair two-state spins (all zero or all one), and the signed count M_ext of their selected minus unselected coordinates has conditional variance sum_(extreme g) m_g². Given S, only the external binary factors change M_ext; on each such factor its two values differ by 2 d_R, so its fair variance is d_R². All factors are independent in that posterior. Therefore

    B=E_0 Var_0(M_ext | S)
      <= E_0 Var_0(M_ext | Z)=B0,

by the conditional variance decomposition. The signed count M_ext is defined using Z's extreme markers, so the two conditioning steps refer to the same random variable. This proves (1).

For singleton blocks, H(S_g)=h_bin and A0=B0=n. The fair variance identity gives B=n-Var(E[M|S]) for M=2|X|-n; A is the expected number of varying coordinates. Equality in (4) at the center now proves both (2) and the minimum-curvature assertion. The strict positive curvature on (0,1), and continuity at endpoints, give strict concavity on the closed interval.

## 4. Explicit reserve for binomial and previously settled blocks

For m iid Bernoulli bits and their unweighted count K_m, write C_m(p)=-t H(K_m)''. The identity H(K_m)=m h_bin(p)-E log binom(m,K_m) and the second binomial differentiation formula give, for m>=2 and K~Bin(m-2,p),

    C_m=m-m(m-1)t E[log(1+1/(K+1))+log(1+1/(m-1-K))].

The inequality log(1+x)<=x-x²/(2(1+x)) for x>=0 follows by differentiation (derivative difference x²/[2(1+x)²]>=0). The elementary binomial identities

    E 1/(K+1)=(1-q^(m-1))/((m-1)p),
    E 1/((K+1)(K+2))=(1-q^m-m p q^(m-1))/(m(m-1)p²)

follow by multiplying the mass by the shifted binomial coefficient; the reflected versions exchange p,q. Substitution and geometric-series summation yield

    C_m >= (1/2)[sum_(j=1)^m (p^j+q^j)+m(p^m+q^m)]
         >= 1+(m-1)2^(-m).                                  (5)

The last inequality is the elementary convexity minimum at p=q=1/2 of every symmetric power sum. For m=1, C_1=R(1)=1. For m=2 the exact expression C_2=2-4t L>=2-L=R(2) is stronger than (5). For m=3, R(3)=(9-6L)/4<5/4 by L>2/3 (e.g. the logarithm series at (2-1)/(2+1)=1/3). For m=4, R(4)=(16-12L)/8<1, and R(m+1)/R(m)<=(m+1)²/(2m²)<1 for m>=4. Thus (5) gives the reserve for every equal-weight block, and C_m>=1 suffices for arbitrary blocks of size >=4.

For an arbitrary three-coordinate block, if all weights equal use (5); otherwise there is at most one equal-weight pair and at most one equality of a singleton with the sum of the other two. Thus there are at most two primitive relations, of supports 2 and 3 respectively; the latter has d²=1. Every fibre has size <=2: any antichain of three subsets of a 3-set must be all singletons or all two-element subsets, implying equal weights. The exact double-fibre pair identity of Agent 19 and (4) give C_3>=3-[L(1+3/4)+(1-L)/4]=11/4-(3/2)L>R(3). Distinct two-coordinate weights have C_2=2; equal use the exact binomial expression. Finally the seven-variable quantitative theorem proves C>=m-r>=1 for positive weights and m<=7, since the collision span is orthogonal to the nonzero positive weight vector, so r<=m-1. Thus arbitrary blocks through size seven are admissible, conditional on that earlier theorem for sizes 4..7, and other already-proved quantitative classes can be glued as well.

## 5. Realizing arbitrary incompatibility graphs by positive integer weights

Let G be any finite simple graph on m vertices. For each edge e=ij with i<j create two shared outer coordinates u_e,v_e, and for each vertex i private outer coordinates a_i,b_i. Define signed rows r_i with private signs + at a_i and - at b_i. At an edge ij, row r_i has signs (+,+) on (u_e,v_e) and row r_j has (+,-); all other entries vanish. Every row has both signs and a private coordinate. The intersection graph of row supports is G, and overlapping rows have mixed relative signs. Choose positive outer weights as follows. In some fixed order of the edge coordinates use distinct powers of an integer base B for w(u_e),w(v_e), then distinct larger powers for w(a_i). Set

    w(b_i)=w(a_i)+sum_(shared k) r_i(k) w(k).

All these weights are positive: the sum of all shared powers is less than each w(a_i). Each r_i dot w=0. For a signed vector c with entries in {-1,0,1}, substitute these definitions; each free digit coefficient has absolute value <=3 (the private a_i coefficient <=2). With B>=5, a nonzero highest digit cannot cancel against the smaller digits, so c dot w=0 iff all free coefficients vanish, i.e. c=sum_i alpha_i r_i with alpha_i=-c(b_i)=c(a_i). If two adjacent alpha_i,alpha_j are nonzero, at least one of the shared coordinates has coefficient ±2, impossible. Conversely every combination supported on an independent set with coefficients ±1 is an admissible signed relation, and those rows have disjoint supports. Hence precisely the individual rows are primitive. Their incompatibility graph is G.

All fibres are binary products, collision rank=m, and the maximum fibre cardinality is 2^alpha(G): at most an independent set of rows can apply, and any maximum independent set can be made applicable by assigning its disjoint supports appropriately. When G is connected the full collision-support hypergraph is connected, ruling out decomposition into globally disjoint nontrivial support blocks. Paths with m>=9 have n=4m-2, rank m, maximum fibre >=32, and inhomogeneous fibres (some rows have unequal side cardinalities). Both rank and multiplicity are unbounded. The first free digit can be 1, all weights integers, fitting the source's positive integer increment setting after permuting coordinates.

More generally replace each outer coordinate k by any block of positive integer internal weights v_(k,l), with total D_k, provided each private a_i block is a singleton. Let D=lcm(D_k), B>=3D+2, and use the same outer construction. The new individual weights are (D/D_k) w(k) v_(k,l), positive integers. A signed relation induces block coefficients c_k=sum_l signed v_(k,l)/D_k in [-1,1] with denominator dividing D. The bounded-digit argument on D c_k again gives c=sum_i alpha_i r_i. Since a_i is a singleton, alpha_i=c(a_i) is in {-1,0,1}. Adjacent nonzero rows are impossible as before; every nonzero c_k=±1 then forces the *entire* block to have that sign, by positivity. A block with c_k=0 either has no signs or an internal balanced relation. Thus every primitive relation is internal to one block or exactly one expanded row on full blocks. The latter obey the incompatible-overlap rule. This realizes the gluing theorem with arbitrary chosen admissible internal patterns and arbitrary external incompatibility graphs. It is not merely addition of entropies of disjoint independent blocks: equation (3) has nonzero context-dependent external losses.

## 6. Reproduction and status

The independent exact diagnostic [primitive_gluing_agent50.py](../sims/primitive_gluing_agent50.py) generates the explicit weights and enumerates every subset in 18 small graph/block instances (188,308 subsets). It checks exact conditional product sets, constancy of active factors and extreme status, fair external variance on every fibre, the support and variance budgets, and the primitive row coefficient characterization for paths up to rank 9. These are diagnostics, not assumptions of the analytic proof.

A scoped search on 3 December 2026 found the source preprint, the MO formulation and the classical equal-weight Shepp–Olkin theorem, but no earlier extreme-block primitive gluing criterion. This is not a final novelty adjudication. The main open obligation remains arbitrary overlapping *compatible* primitive relations not handled by a settled internal block. No new original-problem count; independent review requested.
