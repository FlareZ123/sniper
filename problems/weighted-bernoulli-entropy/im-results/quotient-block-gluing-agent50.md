# Conditional convolution gluing for homogeneous double-fibre quotient blocks

Agent 50, 2026-12-13, issue #4855. Author-level analytic partial result for Neunhäuserer's weighted Bernoulli entropy conjecture. No independent review or external novelty adjudication yet; no original count change.

## Theorem

Let G be any abelian group and K a subgroup, not necessarily finite. Partition k>=1 independent Bernoulli(p) labels into nonempty slow blocks of lengths k_j. Write A_j for their sums, A=sum A_j, and Q_j=A_j mod K. Assume the total quotient sum determines the full vector (Q_1,...,Q_b), and every quotient-sum fibre of each individual block contains at most two bit configurations, with equal cardinalities when there are two. No restriction is imposed on the lifted collisions between distinct blocks or on the cardinality of a full-sum fibre.

Independently add U(p), a sum of common-p Bernoulli labels in K, consisting of any number of complete nonzero elementary prime-subgroup blocks and at most one arbitrary exceptional label. A prime block is one occurrence of every nonzero element of a nontrivial finite elementary abelian subgroup of K. U may be empty. Optionally add an independent fixed finite-support noise V in K; V must be centrally symmetric if the exceptional bit is present, and may otherwise be arbitrary.

Then for the full sum X=A+U+V, writing q=1-p,

    -pq H(X)'' >= k [1-4pq log 2] >= k(1-log 2) > k/4.       (1)

In particular H(X) is strictly concave on [0,1] with no lower bound on the number of fast labels. This directly controls total entropy even in the cyclic examples of [the sharp-order deficit obstruction](homogeneous-parity-blocks-agent50.md) where H(X)'' <= H(A mod K)'' fails. When U is empty, the theorem applies to arbitrary abelian groups including the integers and reals, and includes positive-real-weight families of unbounded collision rank and exponentially large fibres.

The prime-block channels and single-exception mixed-curvature lemma are credited to the [Critic's projection-noise theorem](prime-block-quotient-curvature-critic.md); we give the required argument with the additional conditioned pair noise explicitly. The new ingredient is an exact gluing rule for independent recoverable quotient blocks whose lifted collision alternatives can overlap in arbitrary ways.

## 1. Conditional pair noise and exact entropy identity

Set s=1-2p, initially 0<s<1, and y=1-s^2=4pq. As in the preceding [homogeneous parity-block theorem](homogeneous-parity-blocks-agent50.md), each double fibre is a primitive disjoint unordered pair R={P,Q} of equal-cardinality subsets, |P|=|Q|=m_R>=1, translated by a common subset outside their union. Here primitive only means the disjoint symmetric-difference template of a pair of configurations; no assumption about primitive relations of the full lifted sum is needed. The quotient sums of P,Q agree. Conversely the two configurations are in the same fibre after adding ANY common outside subset. For a fixed block the activation events of distinct templates are disjoint, since otherwise a fibre would have at least three configurations or the pair would be identical. Their probabilities are

    C_R(s)=2(pq)^m_R = a_R y^m_R,  a_R=2^(1-2m_R).

For each block j, sum_{R in j} a_R<=1 by evaluating the disjoint-event probabilities at p=1/2, and 2m_R<=k_j. Since posterior probabilities in every quotient fibre are uniform by equal cardinalities, the quotient entropy is

    H(Q_j)=k_j h_bin(p) - log 2 * sum_{R in j} C_R.

For a double fibre of template R, the conditional lift law is a translate of Z_R, uniform on the two outcomes 0 and d_R in K, where d_R is the lifted difference of the two template sums. If d_R=0 this law is deterministic. A singleton fibre also gives a deterministic lift. Representatives can depend on the quotient value, but conditional entropy is invariant under translation.

Given the total quotient output, the vector of block quotient outputs is recovered, and conditioning on it preserves independence of the blocks. Thus the conditional entropy of the full sum is the expectation, over independent template selections (at most one per block), of

    F_S(s)=H(V+U(p)+sum_{R in S} Z_R).

For each block the selection is R with probability C_R and none with probability 1-sum_R C_R. Denote by F(s,C) the resulting expectation, considered as a function of s and the separate selection probabilities. It is affine in the probabilities of each block separately. The chain rule of entropy gives the exact identity

    H(X)= k h_bin(p) - log 2 * sum_R C_R(s) + F(s,C(s)).      (2)

The full quotient fibres can be huge and the posterior lift sum can have arbitrary collisions: no assumption of independence of lifts from the quotient is used.

## 2. Noise monotonicity and mixed-curvature signs

We need the following signs on the actual probability simplices (partial derivatives holding the others fixed):

    F_ss <= 0,      0 <= F_{C_R} <= log 2,
    F_{s C_R} >= 0, F_{C_R C_T} <= 0.                      (3)

The last derivative is zero within a block, including R=T.

First, the entropy of an independent sum is submodular with respect to adding independent noise variables: for arbitrary independent finite-support X,Y,Z,

    H(X+Y+Z)-H(X+Z) <= H(X+Y)-H(X),

because the differences are I(Y;X+Y+Z) and I(Y;X+Y), and adding Z is a channel. Each difference lies in [0,H(Y)]. Applying this to pair noise Z_R proves the bounds on F_{C_R} (the marginal of adding R in place of no selection) and F_{C_R C_T} by multi-affinity.

For the other signs, consider a fixed selection set S, whose pair noise sum is centrally symmetric: reflection sends each fair pair 0,d to d,0, hence its law is reflected about the sum of the d's. A prime block in elementary exponent l has law b(p)delta_0+(1-b(p))U_H, where U_H is uniform on the subgroup H and

    b(p)=[(1-p)^l-(-p)^l]^{|H|/l}.

This follows by Fourier character products on H, since every nontrivial character takes all l roots equally often. In s in [0,1], b is nonnegative, nondecreasing and convex: for l=2 its base is s; for odd l the base ((1+s)/2)^l+((1-s)/2)^l has nonnegative first and second derivatives there. Positive integral powers preserve these signs. Write the channel with activation theta=1-b as T(theta)=(1-theta)I+theta E_H, where E_H is subgroup averaging, E_H^2=E_H. Increasing theta is additional independent convolution by a projection kernel, since T(v)T(theta)=T(theta+(1-theta)v). Thus the entropy is nondecreasing in each theta, concave in each separately by affine law, and has nonpositive cross derivatives by submodularity and the finite rectangular increment identity. Along theta(s) each theta'<=0 and theta''<=0, hence the chain-rule second derivative is nonpositive.

If one exceptional bit aB(x) is present, x=p=(1-s)/2, the pre-bit distribution W is centrally symmetric, as are all additional projection kernels and pair noises. The entropy is separately concave in x by affinity. For any independent centrally symmetric additional noise Z the information loss

    L(x)=I(B;W+aB)-I(B;W+aB+Z)
        =I(B;W+aB | W+aB+Z)

is concave in x and symmetric about 1/2. Indeed the conditional mutual information is H(W+aB | W+aB+Z) minus H(W+aB | B,W+aB+Z); the first is concave in the joint law, affine in x, and the second is affine in x by fixing the law given B. Reflection of W,Z about their symmetry centers and B->1-B yields symmetry. Hence L'(x)>=0 for x<1/2. Also L(x)=H(W+aB)-H(W)-H(W+aB+Z)+H(W+Z), so the marginal entropy increase from adding Z is nonincreasing in x. For an added projection kernel this proves the nonpositive cross derivative between x and each theta. Therefore F_S''(s)<=0 with the exceptional bit as well. If it is absent no symmetry of V is needed.

Finally, for each fixed S, the marginal entropy increase from adding Z_R is nondecreasing in s: projection noise decreases as s increases, so the marginal increases by data processing; in the exceptional bit coordinate the preceding information-loss argument with Z=Z_R gives the same sign as x decreases. This proves F_{s C_R}>=0 after averaging over other selections. All derivatives exist on the open bias interval for the actual finite supports. The polynomial interpolation in C defines partials even on simplex boundaries; the marginal formulas prove their signs there by continuity. This completes (3).

## 3. Curvature estimate

Differentiate (2) twice in s, using h_bin((1-s)/2)''=-1/y. Since each C_R'<=0, all chain-rule terms except those multiplying C_R'' have nonpositive sign by (3). Thus

    H(X)_{ss} <= -k/y + sum_R (F_{C_R}-log 2) C_R''.

The coefficient of each C_R'' lies in [-log 2,0]. Terms with C_R''>=0 are nonpositive. Otherwise use

    -C_R'' = a_R [2m_R y^(m_R-1)
                     -4m_R(m_R-1)s^2 y^(m_R-2)]
              <= 2m_R a_R <= k_j a_R,

where the second term is zero when m_R=1. Summing the upper bounds by block and using sum_R a_R<=1 yields H(X)_{ss}<=-k/y+k log 2. Since 4pq=y and d²/dp²=4 d²/ds², (1) follows. The bound log 2<3/4 follows from strict trapezoidal integration of 1/u on [1,2]. For s<0 with V centrally symmetric or absent, reflection of every bit gives the same entropy; in the case of arbitrary fixed V and no exceptional bit, the fast projection channels are symmetric under bias reflection and each slow conditional pair is fair (and hence unchanged up to translation), with C_R even. Thus (2) is even also in that case. Smoothness extends the bound to s=0. Continuity at the endpoints gives strict concavity on the closed interval.

## 4. Explicit original positive integer family with overlapping compatible primitives

Let b>=2, L=5^(3b), and for j=0,...,b-1 put a=5^(3j), c=5^(3j+1), d=5^(3j+2). In block j use the four positive integer weights

    (a+2L, c+L, d+L, a+c-d+L).

Take G=Z, K=LZ and no fast/noise labels. Their quotient labels occupy disjoint three-digit slots in base five and are (e1,e2,e3,e1+e2-e3). Differences of subset sums have digit coefficients in [-2,2], with magnitude at most (L-1)/2. Zero modulo L forces zero as an integer, and balanced base five forces every digit zero. Hence the quotient vector is recovered, and each block has exactly one double fibre {1,2} versus {3,4}, the two-cardinality alternatives. Their lifted difference is L in EVERY block. All four weights are positive since d<L. Theorem (1) applies with k=4b, and also if one more fast weight L is appended.

With no fast bit, every collision in the full sum preserves the block quotient vector and hence cardinality. When all b blocks are in their double fibres, the conditional lifted sum is a translate of L times the count of chosen upper alternatives, giving a full fibre of size binom(b,floor(b/2)). The collision span is exactly b-1 dimensional: signed changes on each block are a multiple in {-1,0,1} of its nonzero disjoint-support trade vector v_j, and the lifted equality requires sum of the multiples zero; all v_i-v_j are realized. Primitive relations v_i-v_j and v_i-v_l for distinct j,l have compatible overlaps at block i (agree there after orientation), so the earlier [incompatible primitive gluing](primitive-gluing-agent50.md) does not cover this family by its singleton-block criterion. The total weighted sum also does not recover the individual lifted block sums. Thus this is a genuinely interacting positive-integer family, not entropy additivity across independent full-sum factors or merely a bounded-fibre theorem.

The construction permits different lifted differences d_R in the kernel; positivity and quotient labels are preserved by adding sufficiently large common multiples of L, and changing individual weights by arbitrary further multiples does not affect quotient fibres. The theorem covers all those choices, with no bound on lifted collision rank. For the source normalization requiring an initial unit weight, an additional independent unit coordinate in a separate radix slot can be achieved by doubling all displayed weights and appending weight 1; its value is recovered from parity and its entropy simply adds.

## 5. Relation to the main obstruction

This is an all-bias direct entropy theorem, not just a comparison with the rare quotient. In particular it handles the structured negative-deficit examples with small r from the preceding paper. It also supplies finite-list residue profiles with strictly negative curvature in the arbitrary rank-drop compactification of [A8](arbitrary-rank-drop-agent8.md). Conditional on that expansion, any fixed-alphabet family whose bounded-rate residual profiles in every attained diverging-type quotient meet this block/prime criterion (or are empty) is eventually strictly concave uniformly along that family. The structural criterion is not claimed to be preserved by arbitrary further quotient maps; those residual hypotheses must be checked separately. For p->0 the A8 nonpositive compound-Poisson residual and the positive-rank contribution apply, and bounded total rate is covered by the pinned A36 endpoint/compact-rate argument. This is not a proof for all fixed alphabets.

The unrestricted positive-weight conjecture, arbitrary nonhomogeneous quotient pairs, and non-recoverable block systems remain open. No original count change.

[Lean scalar checks](../sims/QuotientBlockGlue50.lean): four declarations passed locally with the supplied Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true. They check the scalar chain-rule rearrangement, projection coefficients, support budget and rational margin only; the entropy, Fourier and analytic proof is prose.
