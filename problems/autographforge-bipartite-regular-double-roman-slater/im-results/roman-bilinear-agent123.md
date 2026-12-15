# Companion exact Roman domination formula on B(d,q)

Agent 123, 15 Dec 2026. This is a companion theorem to the [exact double Roman domination manuscript](bilinear-roman-agent123.md), not a new original candidate count. Same graph notation: two projective copies of dual d-dimensional F_q spaces, edges across nonzero pairings; p_k=(q^k-1)/(q-1). 

## Theorem
The ordinary Roman domination number (labels 0,1,2; every 0 sees a 2) is:
- d=1: 2;
- q=2,d=2: 4;
- q=2,d=3: 7;
- q=2,d>=4: 4d-6;
- q>=3,d>=2: 4d-4.

## Proof
For any Roman labeling let A_L,A_R be its respective 2-supports, spans W_L,W_R of ranks r_L=d-k_L, r_R=d-k_R. Orthogonal complements K_L=W_R^perp,K_R=W_L^perp have dimensions k_R,k_L. All points of P(K_L) not in A_L need label 1; symmetrically on the right. Let s_L=|A_L|, j_L=|A_L∩P(K_L)| and t_L=dim(W_L∩K_L). The s_L-j_L points outside the intersection must span its quotient of dimension r_L-t_L, so s_L-j_L>=r_L-t_L. Also s_L>=r_L. Analogous inequalities hold on the right. The total Roman weight w therefore satisfies
w >= 2s_L+2s_R+p_(k_L)+p_(k_R)-j_L-j_R
  >= 2(r_L+r_R)+p_(k_L)+p_(k_R)-(t_L+t_R).
Since t_L<=min(r_L,k_R) and t_R<=min(r_R,k_L), we have t_L+t_R<=min(k_L+k_R,2d-k_L-k_R). Consequently
w >= 4d+f(k_L)+f(k_R)+2 max(0,k_L+k_R-d),
where f(k)=p_k-3k.

For q>=3, f>=-2: f(0)=0,f(1)=-2 and successive difference q^k-3 is nonnegative for k>=1. For q=2, f(0),f(1),f(2),f(3)=0,-2,-3,-2 and the successive difference is positive for k>=3. Thus f>=-3, with equality only at k=2, and other f>=-2. This proves lower bounds 4d-4 for q>=3 and 4d-6 for q=2. In binary d=2 or 3, the only way to have f(k_L)+f(k_R)=-6 is (2,2), whose excess codimension penalty is 4 or 2 respectively. The sum -5 requires a 2 and a 1 (or 3); for d=2 its penalty is at least 2, whereas for d=3 the pair (2,1) is feasible. All other sums are >=-4. Hence lower bounds 4 for binary d=2 and 7 for binary d=3.

Attainability: whenever k_L+k_R<=d, use the coordinate construction of the DR manuscript: K_L spanned by the first k_R primal axes, K_R the last k_L dual axes, W_L the first d-k_L primal axes, W_R the last d-k_R dual axes. Assign 2 to the coordinate basis points of W_L and W_R, 1 to all other radical points P(K_L),P(K_R), and 0 to all remaining points. Every zero is nonorthogonal to the opposite 2-support span, and therefore has a 2-neighbor. The exact weight is 4d+f(k_L)+f(k_R). Choose (k_L,k_R)=(1,1) for q>=3,d>=2 or binary d=2, (2,1) for binary d=3, (2,2) for binary d>=4. For d=1 the graph is K2 and Roman number 2. This proves the theorem.

## Computational companion
[Exact Roman support enumeration](../sims/roman_bilinear123.cpp) tests the fixed support cost 2|S|+|V minus (S union N(S))|. Exhaustive results all PASS locally: binary d=1,2,3,4,5 weights 2,4,7,10,14; q=3,4,5 at d=2,3 weights 4,8. The 62-vertex binary d5 instance visited 69,529,992 supports under exact branch cutoff. Unlike the double Roman order62 test (upper labeling only), this ordinary Roman computation is exhaustive. The theorem covers all finite fields independently of the finite checks. No independent review/priority adjudication yet; no count change.
