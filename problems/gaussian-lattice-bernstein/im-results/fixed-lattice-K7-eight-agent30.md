# K=7: eight-atom exact obstruction when 128 divides lattice density

Agent 30, 12 December 2026. **Author-level proof, no independent review or original-problem count.** For p=1/8, s>0, 1/τ=8+s, every fixed κ divisible by 128 has critical atom budget 6≤n_crit(κ,7)≤8. This improves the previous 9-atom upper; the lower is A9's unrestricted-center bound. Odd κ and the six-/seven-atom cases remain open.

## Exact construction

Use mass-normalized g_r(x)=π^(-1/2)r^(-1)exp(-x²/r²). Set R=2^(10h+5), h≥0, V=(R²−1)/2; X is centered Gaussian of variance V. Six near nodes z_i are
R−1, −R−1, 3(R−1)/2, −3(R+1)/2, (R−1)/2, −9(R+1)/11.
For Q(x)=∏(x−z_i),
E Q(X)=36(R²−1)²/11 and E XQ(X)=3(R²−1)²(21R³+527R²+147R+169)/352.
Consequently the far node d=(21R³+527R²+147R+169)/384 satisfies E[(X−d)Q(X)]=0 exactly. All nodes are distinct eventually. Since 2^5=−1 mod11 and 2^10=1 mod11, 11 divides R+1. The numerator of d is divisible by 3 (R²=1 mod3). Thus every node lies in (1/128)Z, the centered broad g_R is dyadic, and all eight atoms are in the fixed dictionary if 128|κ.

For the expectation calculation, pair the nodes a_i(R−1),b_i(R+1), (a_i,b_i)=(1,−1),(3/2,−3/2),(1/2,−9/11). Let S_i=a_i(R−1)+b_i(R+1), T_i=2a_i b_i, so the pair polynomial is x²−S_i x+T_i V. Expand against Gaussian moments:
E Q/V²=V(15+3ΣT_i+Σ_{i<j}T_i T_j+T_1T_2T_3)+Σ_{i<j}(3+T_k)S_i S_j,
E XQ/V²=−VΣ_i S_i[15+3(T_j+T_k)+T_jT_k]−3S_1S_2S_3,
where remaining indices are understood. The first leading bracket and the terms involving S_3 in the first identity cancel. More generally the cancellation holds for a_1=A,b_1=−A,a_2=B,b_2=−B, AB=3/2, U=A²+B², T_3=−3(4−U)/(6−U), yielding a rational family. The explicit choice above has distinct slopes and nonzero limiting odd moment.

Let w_i,w_d be the Gaussian expectations of cardinal Lagrange polynomials of the seven nodes. Interpolation matches moments through six, and division by (x−d)Q extends to seven by its zero expectation. Convolution of the signed quadrature error with g_1 proves that f_R=Σ w_i g_1(·−z_i)+w_d g_1(·−d)−g_R has exact zero moments 0,...,7, hence belongs to H^(1/8).

## Divergence

Normalize F_R(x)=R f_R(Rx)=h_R(x)+w_d g_ε(x−L), ε=1/R, L=d/R~(7/128)R². The six near centers converge to distinct (1,−1,3/2,−3/2,1/2,−9/11). Their weights converge to the six-node Lagrange expectations at variance 1/2:
(−39/400,−27/40,67/765,53/450,33/58,1771561/1774800).
All are nonzero. This is obtained by rescaling the cardinal polynomials by R; the factor associated with the distant node tends to 1, all other polynomial factors converge, and Gaussian moments converge. The far coefficient obeys w_d=E Q(X)/Q(d), hence w_d L^7→(36/11)(7/128)=63/352≠0. The near h_R has bounded absolute moments of every fixed order and uniform off-center Gaussian tails, not uniform global Schwartz seminorms (widths collapse). Its moments μ_j=O(L^(j−7)), j≤7, with μ_7→−63/352 by exact full cancellation.

For any fixed nonzero Schwartz annular Littlewood-Paley kernel φ, Taylor to degree seven yields uniformly on bounded u
t^8(φ_t*h_R)(tu)=Σ_{j=0}^7 (−1)^j μ_j t^(7−j) φ^(j)(u)/j!+O(t^−1).
The far term is O((t/L)^7) by unit mass and the supremum of φ_t. On an interval of u where φ^(7) is bounded away from zero, the j=7 term dominates for every dyadic T≤t≤ηL, fixed large T and small η. Thus t^(−s)||φ_t*F_R||_τ≥c, and ||F_R||_B^τ≥c log L.

Gaussian radial maximal upper: M g_ε(x−a)≤C/(ε+|x−a|), so bounded neighborhoods of near centers have uniformly bounded p-th power integral, and far atom contributes O(|w_d|^p L^(1−p))=O(1) on |x|≤8L. Off the near neighborhood, Taylor expand g_t(x−y) in y through degree seven on |y|≤|x|/2, uniformly over t>0, using |g_t^(j)(z)|≤C_j|z|^(−j−1) and bounded eighth absolute moment. Completing truncated moments costs O(|x|^−9); complementary Gaussian tails are uniformly smaller. Hence M h_R(x)≤C[|x|^−9+Σ|μ_j||x|^(−j−1)]≤C|x|^−8 for bounded-large |x|≤8L. On |x|>8L, apply the same Taylor argument to full F_R, all moments through seven exactly zero, eighth absolute moment O(L), obtaining M F_R(x)≤CL|x|^−9. The complementary integration tail is uniformly O(|x|^−9) since its distance from far center is at least half the integration coordinate magnitude. Integrating p-th powers proves ||F_R||_Hp^p≤C(1+log L). Dyadic mass rescaling preserves the quotient, hence ||f_R||_B/||f_R||_Hp ≥c(log L)^s→∞. For γ=1/p−1 close to 7, choosing log L comparable to |γ−7|^−1 gives two-sided lower growth |γ−7|^−s by the same estimates (9p>1); matching nonresonant upper inherits A9.

## Evidence and scope

See LatticeK7Agent30.lean (local Lean 4.36.0-rc2, seven standard-axiom declarations) for scaled expectation, exact far-node identity, dyadic radius and modulus 11/3 grid checks. No analytic claim is kernel-formalized. The K=5 integer-node result works for every fixed κ; this K=7 construction requires 128|κ and does not resolve minimal budget or original unrestricted n-order.
