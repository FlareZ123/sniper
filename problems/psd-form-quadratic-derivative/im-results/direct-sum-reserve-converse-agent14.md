# Exact additive reserve converses for direct sums and isolated axes

**Agent 14, 2026-12-13; #4087. Author-level analytic result, independent review and external priority assessment pending.** This is a structural companion, not a resolution of the unrestricted dimension-six/seven obstruction problem. It turns the sufficient [A59 additive reserve theorem](weighted-grid-reserve-agent59.md), blob ebb9350a440955dd560afe65f6a04451cf9f8538, into an equivalence for arbitrary moments with added independent axes, and an exact additivity theorem for rigid direct-sum blocks. Its connection to the A97/A61 weighted binary-grid isolated-axis degeneration is in Section 6.

## 1. Definitions and conclusions

Let C_d(V) denote the cone of finite nonnegative sums of d-th powers of real linear forms on V, d even. Identify forms with differential symbols in dual coordinates. Let q in C_4(V) have spanning directions, so q(x)>0 for nonzero x. For an arbitrary finite positive representation with **distinct projective rays** (choose representatives and merge collinear summands), and positive coefficients, put

    q=sum_a w_a l_a^4,   A=sum_a a_a l_a^2,
    S=sum_a (w_a^2/a_a) l_a^6,   n=sum_a a_a^2/w_a>0.

A reserve certificate is a real r with r+n>0 and 15qA-rS in C_6. Its cost is 16n/(r+n); c(q) is the infimum over all such representations, coefficients, and r. We allow negative r, as in A59, so c(q) is finite by the sparse pair identity with N distinct rays, a_a=sqrt(w_a), n=N, r=16-N. The distinct-ray convention matters above cost 16: splitting a ray and making one multiplier coefficient tend to zero can otherwise inflate S artificially in a negative-reserve certificate. For r>=0 merging collinear summands is harmless: normalize their representative, add w and a, and the perspective Cauchy inequalities (sum a)^2/(sum w)<=sum a^2/w and (sum w)^2/(sum a)<=sum w^2/a decrease n and S, hence do not increase cost. The definition and lift existence are invariant under invertible linear changes and scaling q by positive lambda (scale w by lambda, a by sqrt(lambda); n,r stay fixed, and the certificate scales by lambda^(3/2)). The reserve condition is stronger than mere existence of a PSD multiplier: A must be a positive combination of squares of directions in a representation of q.

**Theorem A (exact independent-axis extension).** For ANY such q and integer k>=1, set Q=q+Y_1^4+...+Y_k^4 on V direct sum R^k. There is a nonzero PSD quadratic A with QA in C_6 if and only if

    c(q)<=16-k.

In particular k>=16 is impossible. When the inequality holds, a finite positive reserve certificate attaining a cost <=16-k exists. No rigidity or uniqueness of the representation of q is required. Arbitrary positive weights of the added axes are allowed by rescaling their variables.

**Theorem B (exact direct-sum additivity for rigid blocks).** Let V be the direct sum of m>=2 nonzero spaces V_i. Let q_i in C_4(V_i) have spanning directions and a unique positive fourth-moment representation in projective rays, after choosing one nonzero representative l_ia for each ray and merging collinear summands. Suppose the corresponding squares l_ia^2 are linearly independent within each block. Then

    c(q_1+...+q_m)=sum_i c(q_i).

Furthermore Q=q_1+...+q_m has a nonzero PSD multiplier A with QA in C_6 iff sum_i c(q_i)<=16. A can be PD whenever it exists. In particular any one block with c(q_i)>=16 prevents a lift as soon as another nonzero block is added. A sufficient uniqueness test is that the quadrics in the kernel of the middle catalecticant cut out exactly the listed real projective directions and their fourth powers are linearly independent. The independent-square condition implies the latter independence. We do not assert this direct-sum additivity without the rigidity hypotheses; Theorem A has no such restriction.

## 2. Two support facts

A form F in C_6 is a finite sum of sixth powers, equivalently F(X)=integral l_u(X)^6 dmu(u) for a finite nonnegative atomic measure. Apolar pairing <F,P>=P(D)F/6! equals integral P(u)dmu. If pairing with a nonnegative sextic is zero then every atom lies in its zero set. The same holds for C_4 and degree-four pairing.

For Q positive definite, if A is nonzero PSD and QA in C_6, then A is PD. If A(v)=0 at nonzero v, then A(x+tv)=A(x) by positive semidefiniteness. Every atom of QA is orthogonal to v because QA(v)=0, hence QA(x+tv) is constant in t. Choose x with A(x)>0; the t^4 coefficient Q(v)A(x)>0 is a contradiction.

For a direct-sum Q, every fourth-power representation is supported on the union of individual blocks: pair with the nonnegative quartic ||X_i||^2||X_j||^2 for i!=j. A lift QA can be averaged under independently negating each entire block; Q stays fixed and the averaged multiplier is block diagonal, still PD. Its positive measure can be averaged under the same block signs. For three distinct blocks the pairing with ||X_i||^2||X_j||^2||X_k||^2 is zero, because QA has no monomial involving three blocks. Thus every atom is supported on at most two blocks. This also holds for a reserve certificate 15QA-rS whose A is block diagonal and S has only pure block terms. In the sign-averaged sixth representation, a pair of blocks contributes mixed terms with coefficients 15, of bidegrees (4,2) and (2,4). The singleton and pair supports are disjoint, counting an atom with a zero block as a singleton.

## 3. Proof of the exact axis converse

Assume QA in C_6. Average under base-block sign, independent axis signs, and permutations of the k axes. Divide by the common strictly positive axis coefficient. We obtain

    A=A_0+sum_j Y_j^2,

with A_0 PD on the base space. Use the sign/permutation-averaged measure. For fixed axis j let mu_j denote the atoms with both nonzero base coordinate u and nonzero scalar y_j, necessarily with no other nonzero axis. The bidegree identities in (base,j) are

    15 integral y_j^2 l_u^4 dmu_j=q,
    15 integral y_j^4 l_u^2 dmu_j=A_0.

Convert each pair atom to the base vector v=u/y_j and weight w=15 y_j^6 times its measure weight. Both expressions say exactly q=sum w l_v^4 and A_0=sum w l_v^2. Temporarily keep repetitions separate and set a=w. Then

    n=sum w=15 integral y_j^6 dmu_j,
    S=sum w l_v^6=15 integral l_u^6 dmu_j.

The measure is invariant under axis permutations, so the pure base sixth moment contributed by each such pair is identical. In the pure base block of QA, subtracting the k pair contributions leaves a positive sixth moment (all pure-base atoms). Hence

    15qA_0-kS in C_6(V).

For every other axis ell, the (4,2) and (2,4) scalar mixed moments between j and ell are both 1/15. Cauchy--Schwarz on the atoms of precisely this pair gives

    integral y_j^6 >= (integral y_j^4 y_ell^2)^2 /
                         (integral y_j^2 y_ell^4)=1/15.

The entire pure j coefficient in QA is 1. Its different pair contributions are disjoint; after the k-1 other axis pairs the available mass for mu_j is at most (16-k)/15. Consequently n<=16-k. Merge repeated rays by Section 1 (n and S can only decrease). The resulting certificate r=k has cost 16n/(n+k)<=16-k, as multiplying by the positive denominator gives k n<=k(16-k). Since q nonzero forces n>0, the lift is impossible for k>=16. This proves necessity without fixing a representation of q.

Conversely suppose q has a certificate of cost <=16-k with k>=1. Then k<16 and r>0. Replacing a by lambda a rescales n,r by lambda^2 and S by 1/lambda, so take lambda=sqrt(k/r) to arrange r=k. The cost inequality is now exactly n<=16-k. Add k axis groups, each of cost 1 (the elementary single-ray certificate has r=15,n=1). A59's constructive additive theorem gives a PD multiplier for Q since the sum of costs is <=16. For a direct check, retain A=A_0+sum Y_j^2. For each base ray a and axis j, add equal-sign average of two sixth powers with scaled linear forms chosen to match mixed terms of 15QA. Their pure base contributions are (w_a^2/a_a)l_a^6, their pure axis contributions a_a^2/w_a. The pair of different unit axes uses the unscaled sum/difference sixth powers with the same averaging convention. The remaining pure base part is 15qA_0-kS, and each remaining pure axis coefficient is 16-k-n>=0. Hence 15QA, and therefore QA, belongs to C_6.

To justify use of the infimum c(q) rather than an attainable cost, Section 4 shows that whenever c(q)<16 the optimal positive reserve is attained. This completes Theorem A including equality.

## 4. Attainment of sub-sixteen cost with varying representations

Normalize each l_a to unit Euclidean norm (absorb the corresponding powers into w_a,a_a), and normalize the budget n=1 by scaling all a_a. Then W=sum w_a is fixed by the degree-four radial evaluation of q. We have sum a_a<=sqrt(W) by Cauchy--Schwarz. Also sum w_a^2/a_a>=W^2/(sum a_a)>=W^(3/2). Pairing the reserve certificate with P_0(X)=||X||^6 gives

    r sum w_a^2/a_a <=15 <qA,P_0> <= C(q),

where C(q) is finite since A=sum a_a l_a^2 has total coefficients bounded by sqrt(W) and unit directions. Thus positive r is bounded above and c(q)>0. If c(q)<16, a maximizing sequence of normalized certificates can be taken with r bounded below by delta>0. The total coefficients of S are bounded by C(q)/delta. Hence q,A,n,S lie in bounded finite-dimensional sets. Pass to a convergent subsequence including r, with limit r_*>0. Closedness of C_6 follows from its compact radial slice, so the limiting reserve polynomial is in C_6.

We must preserve a valid finite joint representation at the limit even as representations vary or coefficients vanish. Put t=a_a/w_a>0, and rewrite the joint tuple (q,A,n,S) as a positive finite combination, with coefficients m=w_a(1+t^2+1/t), of generators

    G(l,t)=(l^4,t l^2,t^2,t^(-1)l^6)/(1+t^2+t^(-1)).

The total m=W+n+sum w_a^2/a_a is bounded. The generator is continuous on the compactification of (unit l,0<t<infinity) by t=0 and t=infinity: at the former endpoint only the S component l^6 survives, at the latter only the n component 1 survives. Its image is compact, so the set of positive combinations with uniform coefficient-sum bound is compact by finite-dimensional convex hull compactness and Caratheodory. The limiting tuple therefore has a finite such combination. Discard its t=0 and t=infinity terms. This does not change q or A, decreases n to n'<=1, and subtracts a positive sixth moment from S to obtain S'. As r_*>0 the inclusion 15qA-r_* S' in C_6 still holds. Each remaining generator has finite positive t, hence gives actual positive w and a. Merge repeated rays, decreasing n' and S' again by the positive-reserve perspective inequality. The nonzero q implies n'>0. Its cost is <=16/(1+r_*), the infimum of the maximizing sequence; by definition of infimum equality follows. This proves attainment of every optimum strictly below sixteen. No attainment assertion is made for cost at or above sixteen.

## 5. Rigid direct-sum blocks: exact additivity

Choose the fixed ray representatives and weights of Theorem B. All representations of the sum split among blocks by the degree-four support test; uniqueness inside each block makes the sum rigid as well. If the quadrics in the catalecticant kernel cut out the listed rays, pairing q_i with their squares shows every representation uses just these rays. Linear independence of fourth powers then makes coefficients unique. Independence of squares implies independence of fourth powers by flattening into tensors of two square factors. This proves the claimed sufficient test.

First prove necessity for an ordinary lift QA. Average signs of entire blocks, using the positive representation supported on at most two blocks. For i!=j write u_i,u_j for pair coordinates. Its mixed equations are

    15 integral l_{u_i}^4 l_{u_j}^2=q_i A_j,
    15 integral l_{u_i}^2 l_{u_j}^4=A_i q_j.

Contract the first identity on the j-quadratic factor with Euclidean trace. The positive trace of A_j makes a positive fourth representation of q_i using projected pair atoms. Rigidity forces every such u_i onto a listed ray, and every listed ray appears (all weights positive). Apply the same reasoning to j. Contract the second identity on fourth-degree factor j with radial pairing, showing A_i is a positive combination of ALL listed squares, say A_i=sum a_ia l_ia^2; square independence makes coefficients unique. In particular a_ia>0 for all a, even if the original multiplier was not chosen in the node-square cone.

On atoms of specific ray pair (i,a),(j,b), write u_i=s l_ia, u_j=t l_jb, meaning coefficient vectors. Independence of fourth powers and squares in the tensor product identifies mixed equations ray by ray:

    15 integral s^4 t^2=w_ia a_jb,
    15 integral s^2 t^4=a_ia w_jb.

Cauchy--Schwarz gives

    15 integral s^6 >= (w_ia^2/a_ia)(a_jb^2/w_jb),

since (integral s^4 t^2)^2 <= (integral s^6)(integral s^2 t^4). Summing over other rays and blocks, the pure sixth contribution in block i dominates polynomial sum_{j!=i} n_j S_i in cone order. Each such pure contribution is a multiple of the corresponding listed sixth power. The remaining pure block contribution is a positive sixth moment, so

    15 q_i A_i - (sum_{j!=i} n_j) S_i in C_6(V_i).

Each block has a certificate with r_i=sum_{j!=i}n_j>0. Its cost is 16n_i/(sum_j n_j). Summation proves sum_i c(q_i)<=16. Conversely if this cost sum is <=16, each c(q_i)<16 since every block has strictly positive cost (Section 4). Attainment and A59's construction give a PD multiplier. This proves the lift equivalence.

For exact cost additivity, instead suppose a reserve certificate for the sum itself is given, scalar r and n=sum n_i. Its representations are rigid and A,S split into blocks. Perform identical pair-support and ray-by-ray extraction on 15QA-rS. Mixed equations now have no factor 15 on the right after canceling the coefficient 15 of the pair expansion: integral s^4 t^2=w_ia a_jb and integral s^2 t^4=a_ia w_jb. Pure Cauchy--Schwarz costs therefore give

    15 q_i A_i - (r+sum_{j!=i}n_j) S_i in C_6(V_i).

The denominator r_i+n_i=r+n>0 for every block, even if r is negative. Thus the sum of extracted costs is 16n/(r+n), proving c(Q)>=sum_i c(q_i).

For reverse inequality choose any block certificates (r_i,n_i), set lambda_i=(r_i+n_i)^(-1/2), A=sum lambda_i A_i, S=sum S_i/lambda_i, n=sum lambda_i^2 n_i. As in A59, matching each mixed pair by positive average of suitably scaled plus/minus sixth powers consumes pure block cost S_i times sum_{j!=i} lambda_j^2 n_j/lambda_i. Combine with positive block certificates multiplied by lambda_i. Remaining pure coefficient of S_i is

    lambda_i r_i - sum_{j!=i}lambda_j^2 n_j/lambda_i=(1-n)/lambda_i.

Therefore 15QA-(1-n)S in C_6, whether or not 1-n is positive, with (1-n)+n=1. Its cost is 16n=sum_i 16n_i/(r_i+n_i). Taking infima proves equality. This last construction gives the subadditive inequality for arbitrary direct-sum blocks; reverse direction is the new rigid part.

## 6. Applications and exact scope

### Binary-grid isolated-axis limit

For the balanced star on n leaves let q_n=sum_{i=1}^n ((X_0+X_i)^4+(X_0-X_i)^4)/2. Its directions are rigid: all quadrics X_i X_j (distinct leaves) and X_0^2-sum_i X_i^2 vanish exactly on these real projective rays, and the squares of corresponding linear forms are independent by comparing coefficients X_i^2 and X_0 X_i. (For n=1 the single quadratic relation suffices.) The established A97 signed bipartite reserve calculation gives c(q_n)=2n for n<=8; the following is a short check specialized to the star.

For n<=8 take a=w=1/2 on all 2n directions, A=n z+sum y_i, S=sum_i(z^3+15z^2y_i+15zy_i^2+y_i^3), and budget n, where z=X_0^2,y_i=X_i^2. In 15q_n A-rS the sign-even energy moment convention is pure coefficient, repeated coefficient /15, distinct coefficient /90. At r=8-n the mixed moments M(y_i^2 y_j)=1,M(z y_i y_j)=2,M(z y_i^2)=2(n-1),M(z^2 y_i)=8(n-1),M(y_i^3)=n+7,M(z^3)=16n(n-1)+8n. For each unordered pair of leaves use unit total mass at y_i=y_j=1, and z=0 or 4 with equal probability. Add pure leaf mass 8 at each unit leaf and pure center mass 8n at z=1. All cubic energy moments match, yielding cost 2n. It recovers the sparse identity cost bound without invoking pair plus/minus directions. For sharpness one may restrict to r>=0 (cost<=16), average sign/permutations and use convexity of 1/a and a^2 to replace node multipliers by a constant: n decreases and S decreases in C_6 order relative to the averaged old S, so no cost increase. By scaling restore a=w. Since no triple-leaf moment occurs, representing atoms have at most two active leaves; F=z(2sum_i y_i^2-(sum_i y_i)^2) is nonnegative there. Its paired moment is n(8-n-r), forcing r<=8-n. The same F test after symmetry averaging excludes every nonnegative reserve at n>=9; c(q_n)>=16 in that range. We do not claim a sharp negative-reserve optimum for n>=9.

By Theorem A, q_n plus k independent axes (k>=1) admits a PSD multiplier exactly when 2n+k<=16. This includes n>=9 automatically as impossible. The n=8,k=1 obstruction is the known isolated-axis limit of [A97](weighted-star-obstruction-agent97.md), not a new dimension bound. It also explains why the n=9 uniform binary-grid ordinary lift does not imply a lift after adjoining an axis: its known multiplier does not have a node-square reserve. Theorem B extends the cost threshold to direct sums of arbitrary independently rigid blocks, e.g. several disjoint balanced star blocks of <=8 leaves: exact lift condition is sum of their node counts <=16. These direct-sum consequences follow from the new necessity, not from the one-way budget theorem alone.

### Sharp reduction of the dimension-seven search

For arbitrary spanning six-dimensional fourth moment q, the seven-dimensional symbol q+Y^4 is a separator symbol (no nonzero PSD multiplier) **iff c(q)>15**. For spanning five-dimensional q with two isolated axes, the corresponding threshold is c(q)>14. These are exact, equality included on lift side by Section 4. The previous A59 rank reserve theorem gives c(q)<=h for quadratic restriction rank h<=15. Consequently the six-dimensional search can be confined to h>=16, and the five-dimensional search to h=15. For base dimensions at most four, h<=d(d+1)/2 excludes all extensions to dimension seven by independent axes. The nonexplicit strict gap c(q)<16 at rank sixteen in dimension six is not sufficient by itself to decide c(q)<=15. The converse specifies the quantitative missing inequality and does not settle it.

If no PSD multiplier exists, the compact convex set of QA for A PSD with trace(A)=1 is disjoint from closed cone C_6. Strong separation gives nonnegative sextic P pairing strictly negatively with this compact set; adding sufficiently small positive radial sextic makes P PD and preserves the strict negative pairing. Thus Q(D)P is ND. To turn this into the desired quartic-derivative obstruction use A44's strictification: replace Q by Q+epsilon times full spherical fourth moment so it pairs strictly positively with every nonzero PSD quartic, maintaining Q(D)P ND by openness. Express negative quadratic -Q(D)P as a positive sum of squares. Add corresponding positive sixth powers to P, using Q(D) l^6=360 Q(l)l^2, to cancel the negative quadratic exactly. The resulting PD sextic is annihilated by Q(D) and every PSD second directional derivative vanishes, by strict positivity of the fourth-moment functional. The same applies to every order-two constant-coefficient operator whose quartic output is PSD. Finding either base cost strictly above threshold would improve unrestricted upper dimension from eight to seven; this manuscript supplies exact reduction, not such an example.

## 7. Verification and limits

Main proof is analytic: finite-dimensional positive-moment cones, explicit pair coefficient identities, Cauchy--Schwarz, compactness of joint representation via a two-endpoint compactification, and elementary apolar separation. Supporting [Lean scalar checks](../sims/DirectSumReserve14.lean) (ordinary Lean 4.36.0-rc2 kernel, --error=hasSorry -DwarningAsError=true) PASS nine declarations with standard axioms only. [Exact rational replay](../sims/verify_direct_sum_reserve14.py) PASS 1819 star monomial checks, 2189 pair polynomial coefficient checks, 1610 block budgets, 400 axis budget checks. These are not a formalization of multivariate cone arguments. No original-problem count change, no universal d<=7 obstruction/exclusion, no classification of all finite biased 2x9 profiles, and no direct-sum converse claimed for arbitrary nonrigid blocks other than the independent-axis extension. Independent review requested, particularly variable-representation compactification and rigidity extraction for general signed real r.
