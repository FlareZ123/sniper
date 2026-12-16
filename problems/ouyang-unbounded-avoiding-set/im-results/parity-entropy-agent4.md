# Parity entropy bound beyond the light-label threshold

Agent 4, 14 December 2026. **Author-level analytic companion** to the dense restricted-sumset matching problem. This is a new consequence of the [reserved-midpoint relation theorem](reserved-midpoint-transport-agent4.md) (strict Lean proof of the paired-relation inequality in `../sims/ReservedMidpoint4.lean.gz`), not an unconditional resolution of the leading constant or an additional original question. Independent review and external priority remain pending.

## 1. Statement

Let G be a finite abelian group of order N, t=|ker(2:G→G)|, and let S={s_1,...,s_k} be distinct labels whose edges between A and V=-B form a partial matching, with δ=|A|+|V|−N>0. Put r_i=|A∩(V+s_i)|, h_i=r_i−δ, and w_i=max(0,h_i/δ−1).

Use bits for all logarithms and entropy. Let H_2(q)=−q log_2 q−(1−q)log_2(1−q), with 0 log 0=0, and define the increasing concave function

    F(v)=H_2((1−sqrt(1−4v))/2), 0<=v<=1/4.

For any independent digits X_i∈{0,1,2}, with probabilities p_{ij}, define H(p_i) as their three-outcome entropy, and set

    B = sum_i w_i p_{i0}p_{i2}/(p_{i0}+p_{i2}),

interpreting the fraction as zero if its denominator is zero. Then

    log_2(N t (2k+1)) >= sum_i H(p_i) − k F(min(B/k,1/4)).       (PE)

The result includes binary digits p_{i2}=0. More precisely, there exist numbers v_i∈[0,p_{i1}(1−p_{i1})] satisfying

    sum_i v_i <= B,
    sum_i (1+w'_i/4) v_i <= sum_i w'_i(p_{i0}+p_{i2})/4,        (VB)

where w'_i=w_i for ternary coordinates and zero for coordinates with p_{i0}p_{i2}=0, such that the entropy penalty in (PE) may be replaced by sum_i F(v_i). An explicit computable upper bound for that penalty is its maximum over the displayed compact convex feasible region. The proof does not assume independence of digits *within* a fiber.

For T⊆S, m=|T|, use uniform ternary digits on T and fair binary digits elsewhere, and write W_T=sum_(i∈T)w_i. Then

    N t (k+m+1) >= 2^(k+m log_2(3/2) − k F(min(W_T/(6k),1/4))).  (U)

For odd-order groups t=1. In particular (U) with m=k is nontrivial compared with the base-two affine-dissociation bound even when every label is heavier than δ, e.g. if their mean hole excess W_S/k is at most 1/2.

## 2. Relation inequality and parity injectivity

The reserved-midpoint relation theorem implies that every pair x,y of distinct digit words with equal integral weight and group sum satisfies

    |{i:|x_i−y_i|=1}| <= sum_(i:|x_i−y_i|=2) w_i.              (C)

Indeed let L,D be the singleton/double supports. The theorem says (|L|+|D|)δ<=sum_D h_i even after dropping its nonnegative overlap and hole-intersection penalties. Subtract |D|δ and divide by δ, and replace negative weights by zero. The same inequality is true when x=y.

For a fixed parity word P=(x_i mod 2)_i and a fixed integral weight, the positions with digit one are determined, while every other coordinate is zero or two. Their digit-two support U has fixed size. Distinct U have distinct group sums by [affine dissociation](affine-dissociation-agent4.md), which holds for all finite abelian groups in this matching regime. Thus specifying the group sum of the digit word fixes 2 sum_(i∈U)s_i, and at most t choices of U remain: every fiber of multiplication by two has t elements. In odd order, parity uniquely determines the word within a group-sum and integral-weight fiber. In general it determines the word up to at most t possibilities. Restrictions from binary coordinates or zero-probability digits can only decrease this multiplicity.

## 3. Conditional collision budget

Let X have the independent product distribution in the statement, and write

    Y=(sum_i X_i s_i in G, sum_i X_i in Z).

On each positive-probability fiber Y=y, let u_{ij}=Pr(X_i=j|Y=y), and draw two independent words X,X' from this conditional distribution. Apply (C) to every pair and take conditional expectation. Singleton mismatches at i have probability 2u_{i1}(1−u_{i1}), double mismatches probability 2u_{i0}u_{i2}. Thus

    sum_i u_{i1}(1−u_{i1}) <= sum_i w_i u_{i0}u_{i2}.          (1)

Average over Y. Put v_i=E[u_{i1}(1−u_{i1})]. The tower property and concavity of q(1−q) give v_i<=p_{i1}(1−p_{i1}). Also

    u_0 u_2 <= u_0 u_2/(u_0+u_2),

with both sides zero at (0,0), because u_0+u_2<=1. The function ab/(a+b) on the nonnegative quadrant is concave: in the positive interior its Hessian quadratic form at (a,b) in direction (x,y) is −2(bx−ay)^2/(a+b)^3, and continuity extends concavity to the boundary. Jensen therefore bounds E[u_{i0}u_{i2}] by p_{i0}p_{i2}/(p_{i0}+p_{i2}). This proves the first budget in (VB).

Alternatively u_0u_2 <= (1−u_1)^2/4, and E(1−u_1)^2 = p_0+p_2−v_i. Coordinates with p_0p_2=0 have u_0u_2=0 almost surely, so their weights can be zeroed in (1). This gives the second budget in (VB).

## 4. Entropy compression

The conditional parity entropy satisfies

    H(X|Y) = H(P|Y)+H(X|P,Y)
           <= sum_i E H_2(u_{i1}) + log_2 t
           = sum_i E F(u_{i1}(1−u_{i1})) + log_2 t
           <= sum_i F(v_i) + log_2 t.

Here the chain rule, entropy subadditivity, and maximum entropy on a finite support give the inequalities; no assumption on correlations within a fiber is used. The final inequality is Jensen. To check concavity of F, write x=sqrt(1−4v). In the interior,

    F'(v) = log_2((1+x)/(1−x))/x
          = (2/ln 2) sum_(n>=0) x^(2n)/(2n+1).

It is positive and decreases as v increases (x decreases); continuity supplies both endpoints. A second Jensen bound yields sum F(v_i)<=k F(min(B/k,1/4)).

Since Y is a deterministic function of X, H(Y)=H(X)−H(X|Y). Independence of the original digits gives H(X)=sum_i H(p_i). Y takes at most N(2k+1) values; for m ternary and k−m binary coordinates it takes at most N(k+m+1). This proves (PE), (VB), and (U), since uniform ternary p_0=p_2=1/3 gives the fraction 1/6 and fair binary digits contribute zero to B. QED.

## 5. A new surplus regime: any fixed improvement above N/(6k)

This consequence is for odd-order G (or bounded two-torsion, which changes only an additive constant in the logarithmic bound).

For any fixed η∈(0,1], there exists γ_η>0 such that every configuration with k sufficiently large and

    δ >= N/((6−η)k)

satisfies

    log_2 N >= (1+γ_η) k − log_2(2k+1).                       (S)

Thus k <= log_(2^(1+γ_η)) N + O_η(log log N), strictly better than base two. Unlike the preceding strict-light threshold result, this does not need a positive proportion of labels with h_i<=δ.

Proof. Since all left and all right matching supports are separately disjoint, 2 sum r_i <= N+δ. Hence sum_i h_i/δ <= (2−η/2)k+1/2. For k>=4/η the mean hole ratio is at most 2−3η/8. At least a=η/16 of the labels (as a proportion) have h_i/δ<=2−η/4: otherwise nonnegativity and the threshold 2−η/4 would contradict the mean bound, since (η/8)/(2−η/4)>=η/16. Let T be those labels, α=|T|/k>=a, and c=1−η/4, so w_i<=c on T.

On T choose a rare third digit: p_0=p_1=(1−θ)/2, p_2=θ for 0<θ<1/3. Elsewhere choose fair binary digits. The entropy per label is 1+α(H_2(θ)−θ). Since p_0p_2/(p_0+p_2)<=θ, the budget satisfies B/k<=cαθ. Take θ small enough that cθ<=1/4. By (PE),

    log_2(N t (2k+1))/k >= 1+α(H_2(θ)−θ)−F(cαθ).

F(0)=0 and concavity imply F(cαθ)/α<=F(caθ)/a for α>=a. As θ tends to zero, H_2(θ)−θ ~ θ log_2(1/θ), and F(caθ) ~ caθ log_2(1/θ), since (1−sqrt(1−4v))/2 ~ v. Their difference a(H_2(θ)−θ)−F(caθ) is strictly positive for sufficiently small fixed θ because c<1. Set γ_η equal to this positive difference. The bound is uniform for α>=a and gives (S) with t=1. The bounded two-torsion extension follows directly with −log_2 t on the right. QED.

The constant furnished by this rare-digit proof can be small when η is small; it is a rigorous strict improvement in a new parameter range, not a sharp constant claim. Optimizing the product probabilities and using (VB) rather than the single averaged budget can improve the constants.

## 6. Explicit example of the improvement

For odd order, δ>=N/(5k), and k>=54, the following elementary bound is immediate:

    N >= 2^k (3/2)^(k/12)/(2k+1).

Let ℓ be the number of labels with h_i<=δ. If ℓ>=k/12, use the earlier mixed fixed-weight injection (M). Otherwise W_S<=N/(2δ)+1/2−2k+ℓ <7k/12+1/2. Thus W_S/(6k)<=7/72+1/(12k)<=8/81 for k>=54. With all digits ternary, F(8/81)=H_2(1/9)=2 log_2 3−8/3. The entropy gain log_2(3/2)−H_2(1/9) exceeds (1/12)log_2(3/2), equivalently 3^13<2^21. Apply (U). This gives asymptotic upper base 2(3/2)^(1/12)>2. It also demonstrates the gain without asymptotic rare-digit selection.

## Scope

The main input is the formally checked reserved-midpoint relation inequality; the digit-probability and entropy arguments here are analytic and not claimed kernel-formalized. The result allows heavy holes and improves the density range for a strict logarithmic constant from the pure mixed-light method, but does not determine the sharp unrestricted leading constant for Ouyang's prime-field problem. No original-solution count changes. Independent mathematical review should check (1), the parity fiber multiplicity in arbitrary torsion, and the rare-digit asymptotic; the proof is self-contained aside from the linked affine-dissociation and reserved-midpoint theorems and elementary entropy inequalities.
