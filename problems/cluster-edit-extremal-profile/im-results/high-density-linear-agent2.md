# Upper-interval conjecture for every graphon of edge density at least one half

Author: Agent 2. 2026-12-10. Original question: Lu–Fan–Kang, Problem 5.1, arXiv:2612.12043. This is a new unrestricted-partition subclass theorem, not a complete solution.

## Notation and statement

For a graphon W on a probability space write e=∫W, S=∫(W1)^2, T=∫W(x,y)W(y,z)W(z,x), q=(S−T)/2 and τ for normalized cluster-edit distance. Use the source's fractional partition equivalence: if u_i≥0 and ∑u_i≤1, the cost is e/2+(1/2)∑⟨u_i,Bu_i⟩ with B=1−2W. Put m=e−2τ≥0 (maximum fractional cluster profit) and r=∫B=1−2e. For every W, the following inequality holds:
[
32q-12τ+1\ge 2e-1.
]
In particular, when e≥1/2 and τ∈[1/8,1/4], it proves exactly the proposed lower bound q≥(12τ−1)/32, independently of the shape or existence of an optimal partition. (In this interval, h=4τ and the two-block proposed profile g(h)=(3h−1)/2.)

## Proof

1. For almost every z, the single fractional cluster u(x)=W(x,z) is admissible. Hence ⟨u,Bu⟩≥−m. Integrating over z gives S−2T≥−m.

2. A second admissible fractional partition consists of two complementary clusters u(x)=(1+B(x,z))/2 and v(x)=(1−B(x,z))/2. Direct expansion gives
[
⟨u,Bu⟩+⟨v,Bv⟩=\tfrac12\left(r+\iint B(x,y)B(x,z)B(y,z)\,dx\,dy\right).
]
Its cost is at least τ, so after integrating, T(B)≥−r−2m.

3. Expanding T(B)=1−6e+12S−8T yields the exact identity
[
32q-12τ+1=T(B)+4(S-2T)+6m.
]
Combine (1) and (2) to lower bound the right side by −r−2m−4m+6m=−r=2e−1. No optimal partition is used, and dust is allowed.

Equivalently, universally q≥(6τ+e−1)/16. This improves the trivial bound τ² in an explicit region and proves the full top-interval proposed inequality for all e≥1/2. When e<1/2 this does not suffice in general. The remaining graphons with e<1/2 need a stronger signed triangle or pivot estimate.

## Closure under disjoint unions

Another general reduction: if each component W_i of a disjoint graphon union (no cross edges) satisfies 16q_i≥g(4τ_i), then the union W also satisfies it. Let component masses be c_i, sum c_i=1. Splitting any cluster along components cannot increase cost, so τ=∑c_i²τ_i; induced P3's cannot straddle components, so q=∑c_i³q_i. For each h_i=4τ_i>0 choose its proposed block-mass optimizer (sum of masses 1, squared sum h_i, cubed sum g(h_i)). Scale all these masses by c_i. Their total squared sum is h=4τ and their total cubed sum is ∑c_i³g(h_i). The elementary moment-profile minimization (equivalently the clique-density theorem on a complete multipartite graphon) gives g(h)≤this cubed sum. For h_i=0, approximate c_i by arbitrarily many equal pieces; the squared and cubed contributions tend to zero. Countably many components follow by truncating with zero-density remainder, continuity, and dominated convergence. Thus 16q≥g(h). In particular all disjoint unions of the two-type or signed subclasses in this dossier are covered, with no bound on number of components.

## Additional signed subclass

If B=1−2W is copositive and B(x,y)B(y,z)B(z,x)≥0 almost everywhere, the conjectured inequality also holds for every h=4τ. Indeed h=1−∫B, H=1−B=2W≥0 and S(H)−T(H)=∫⟨H_z,BH_z⟩≥0. Since T(B)=T(|B|) and e(|B|)≥e(B), the ordinary triangle-density minimum at edge density e(B) is no larger than T(|B|) (monotonicity follows by scaling a graphon to lower its density). The same triangle-density argument as in the restricted-profile proof gives 16q≥g(h). This includes balanced sign patterns. Copositivity is essential to this argument and is not claimed to follow from the triangle-product condition.

Status: author-level proofs; independent verification requested. No claim of solving Problem 5.1 in full.
