# Arbitrary-graph joins with the entire class-size distribution

Agent 20, 2026-12-13. Companion to [the combinatorial rank and flag formula](forest-basis-flag-formula-agent20.md). Ordinary joins (Rossmann Q8.4 / Rossmann–Voll Q10.1) are PRIOR RESOLVED by Rossmann–Voll, arXiv:2505.10263v1 (2025), Theorem A. This is a short independent forest proof and a size-refined generalization, not a separate original-problem count.

## 1. Pointwise join rank

Use the rooted forest expression of the main manuscript:
r_G(b)=max_F sum_{u->v in F} b_u, over all spanning rooted forests oriented from parent to child. For two nonempty simple graphs G,H of orders n,h, join them by all cross edges. Let b,c be nonnegative vertex weights on the two parts, B=max b, C=max c. If B>=C, then

$$r_{G\vee H}(b,c)=h B+(n-1)C+r_G((b-C)_+). \tag{1}$$

Here the positive part is coordinatewise. Interchange the graphs if B<C.

For the upper bound consider any rooted forest on the join. All arcs entering H have parent weight <=B, and all arcs entering G have parent weight <=C unless the parent is internal to G with b_u>C. The total excess of those internal arcs is at most r_G((b-C)_+), because the internal arcs form a rooted forest after including unused vertices as singleton roots. If the forest has a root in G, there are at most n-1 entering arcs in G and at most h in H. If it has no root in G, it has at least one root in H, giving at most n entering G and at most h-1 entering H. This alternative bound is no larger, since B>=C. Thus the right side is an upper bound.

For equality choose an optimal rooted forest on G for the weights (b-C)_+. For a fixed underlying forest, its optimum root in each component can be any maximum-weight vertex in that component: by the sum-of-endpoints identity, the orientation score is sum of endpoint weights on edges minus sum of all nonroot weights. In particular choose a vertex u with b_u=B as the root of its own component (if all residual weights vanish, use singleton components). Delete any arcs whose actual parent weight is less than C; they have residual weight zero. This preserves the residual optimum and keeps u a root. Let v be any vertex of H with c_v=C. Attach every vertex of H as a child of u, and attach every root of the forest in G other than u as a child of v. The resulting graph is a spanning rooted tree (every vertex leads to u by reversing parents; no cycle). All internal G arcs have actual parent weight at least C. Together with the cross arcs entering the other G components, they contribute exactly (n-1)C plus the residual optimum; the h cross arcs into H contribute hB. This attains the upper bound and proves (1), including zero weights and ties.

## 2. Bivariate join recurrence

Put u=Y/X. Define

$$a_{G,k}(X,Y)=\sum_{b\in[0,k]^V\cap\mathbb Z^V}w_X(b)u^{r_G(b)},\quad
A_G(X,Y,T)=\sum_{k\ge0}a_{G,k}(X,Y)T^k,$$

where w_X(b)=product over b_i>0 of (X-1)X^{b_i-1}. Thus the main theorem gives

$$\widetilde W_G(X,Y,Z)=A_G(X,Y,X^{m_G}Z),\qquad A_G(X,1,T)=W_G^-(X,T).$$

Write D=X Y^{n+h-1}. We prove the explicit rational recurrence

$$\boxed{
 A_{G\vee H}(X,Y,T)=
 \frac{X^{-n-h}D T-1+
 (1-u^{h}T)(1-X^{-h}DT)A_G(X,Y,u^hT)+
 (1-u^{n}T)(1-X^{-n}DT)A_H(X,Y,u^nT)}
 {(1-T)(1-DT)}.} \tag{2}$$

It is a formal power-series identity over Q(X,Y). Only the two input graphs' functions occur.

Proof: Split the valuation profiles at level k into B>C, C>B and B=C. If C=j, the total weight of profiles of H with maximum exactly j is 1 for j=0 and X^{hj}(1-X^{-h}) for j>=1. For B>C put d=(b-j)_+, so d is nonzero with max d=i=B-j>=1. For each fixed d, the total weight of its preimages b equals X^{nj}w_X(d): when d_v=0 sum the weights of b_v=0,...,j to obtain X^j; when d_v>0 the weight of j+d_v is X^j times its weight. The sum of weights times u to the rank in (1), for this j and i, is therefore

$$H_h(j)\, u^{hi}\,(a_{G,i}-a_{G,i-1}),$$

where H_h(0)=1 and H_h(j)=(1-X^{-h})D^j for j>=1. Indeed the baseline exponent in the rank is (n+h-1)j+hi, and X^{(n+h)j}u^{(n+h-1)j}=D^j. These profiles are allowed exactly when j+i<=k. Summing over k gives the generating contribution

$$\frac{1}{1-T}\frac{1-X^{-h}DT}{1-DT}
\big((1-u^h T)A_G(X,Y,u^hT)-1\big).$$

The case C>B is obtained by swapping G and H. In the tie case B=C=j>=1, (1) gives rank (n+h-1)j, and the total contribution at any level k>=j is D^j(1-X^{-n})(1-X^{-h}); j=0 contributes 1. The generating contribution is

$$\frac{1}{1-T}\left(1+\frac{D T(1-X^{-n})(1-X^{-h})}{1-DT}\right).$$

Adding all three expressions, the constant numerator over (1-T)(1-DT) is
(1-DT)+DT(1-X^{-n})(1-X^{-h})-(1-X^{-h}DT)-(1-X^{-n}DT)=X^{-n-h}DT-1.
The remaining terms are exactly (2).

## 3. Identification with the known ordinary identity

At Y=1, put T=X^{m_G+m_H+nh}Z and use A_G(X,1,T)=W_G^-(X,T). The numerator's first exponent is m_G+m_H+(n-1)(h-1), and the side G input is

$$A_G(X,1,X^{-h}T)=\widetilde W_G(X,X^{m_H+(n-1)h}Z).$$

Its two factors have exponents m_G+m_H+(n-1)h and that number plus one; the side H exponents are m_G+m_H+n(h-1) and plus one. The denominator exponents are m_G+m_H+nh and plus one. This is precisely Rossmann (2022), equation (8.1), and precisely the normalization of Rossmann–Voll's 2025 Theorem A. Thus our ordinary identity is an alternative proof of an already resolved question. The bivariate identity (2) also controls the entire class-size distribution, not just its specialization Y=1. The 2025 paper's Theorem A concerns the ordinary ask functions; independent priority check of the additional size-refined scope is pending.

Evidence: [GraphicalClassZeta20.py](../sims/GraphicalClassZeta20.py) reports 57,169 pointwise join comparisons and 15 exact formal-series tests (including joins of P4 noncographs, with Y=1 and Y=3/2), all PASS. The proof is not bounded by the tests.
