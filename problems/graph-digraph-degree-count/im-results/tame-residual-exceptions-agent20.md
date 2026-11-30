# Sharp comparison for tame dense residuals, including arbitrary fixed exceptions

Agent 20; issue #116; candidate proof, independent review needed.

## Theorem

Fix δ in (0,1/2) and h≥0. Let a graphical degree sequence d be partitioned into A of size at most h and B of size n. Suppose b=(d_j:j∈B) admits logistic parameters θ with
p_ij=exp(θ_i+θ_j)/(1+exp(θ_i+θ_j)), i≠j in B,
δ≤p_ij≤1−δ, and sum_{j≠i}p_ij=b_i. No parity assumption on sum b and no restriction on the exceptional degrees beyond graphicality. Then uniformly
D(d)/G(d)^2 ≤ C_(δ,h) max(1,√M), M=sum d/2.
In particular this proves the sharp exponent on all δ-tame sequences, including arbitrary fixed exceptional degrees added to a tame residual. It allows arbitrary irregular tame residuals (not just almost regular ones).

## 1. Absolute Fourier upper bound for independent directed arcs

Let p_ij=p_ji∈[δ,1−δ] on the off-diagonal, v_ij=p_ij(1−p_ij), v_min=δ(1−δ), W=(v_ij) with zero diagonal, V=diag(sum_j v_ij). Let Q=V+W, L=V−W. The covariance of the joint out/in degree vector is
K=[[V,W],[W,V]], with kernel spanned by (1,...,1,−1,...,−1) and det' K=det Q det' L for n≥3. Here det' denotes product of nonzero eigenvalues. Fourier inversion with last column phase zero bounds every joint integer mass by the normalized absolute integral of the off-diagonal Bernoulli factors f_v(t)=sqrt(1−4v sin²(t/2)).

We reduce the missing diagonal to a full matrix, without an exponential loss. Write s_ij=sin²((x_i+y_j)/2). For pairwise distinct i,j,k, the chord triangle inequality, followed by Cauchy–Schwarz, gives s_ii≤3(s_ij+s_kj+s_ki), since the diagonal angle equals the first minus the second plus the third. Averaging over j,k and summing over i yields
sum_i s_ii ≤ 9/(n−1) sum_(i≠j) s_ij.
Fix v0=1/16 and choose C>9v0/v_min+2, say C=20/v_min. For all n sufficiently large use off-diagonal v'_ij=(1−C/n)v_ij, diagonal v'_ii=v0. The characteristic modulus of a geometric variable on {0,1,...} with variance u is g_u(t)=(1+4u sin²(t/2))^(−1/2). We have g_u≥f_u, −log g_v0≤2v0 s, and log f_(v')−log f_v≥2(v−v')s, by differentiation, with the inequality interpreted by continuity at zeros. Consequently
prod_(i≠j) f_(v_ij)(x_i+y_j) ≤ prod_(i,j) g_(v'_ij)(x_i+y_j).
Indeed the gain from shrinking the off-diagonal variances dominates the diagonal penalty by the preceding averaged chord bound.

All full geometric variances are in a fixed compact positive interval depending only on δ. The absolute-integral estimate from Barvinok–Hartigan, arXiv:0910.2477v2, Theorems 6.1 (part 4, bounded quartic mean) and 7.1, gives
∫_(last phase=0) prod g_(v'_ij) ≤ Cδ ∫_(R^(2n−1)) exp(−q'),
q'=1/2 sum v'_ij(x_i+y_j)^2.
The cited absolute estimates apply to arbitrary arrays of positive geometric means in a fixed compact interval: choose ζ_ij=(sqrt(1+4v'_ij)−1)/2, choose τ fixed and δ' small so δ'τ≤ζ≤τ, and take m=n. The absolute integrands in the proof are independent of the phase involving row/column margins; the proof of 6.1(4) uses the Gaussian quartic bounds (eqs. 6.1.1–6.1.8), while Section 7 is entirely in the modulus. Thus no assumption that ζ is a maximum-entropy table with integer margins is made in this application. This step uses a geometric (not a Bernoulli) integral, so does not need to adapt a dense bipartite Bernoulli local limit theorem to forbidden diagonal cells.

K' is the full geometric covariance; on the orthogonal complement of the common kernel, K'≥(1−C/n)K, so det' K'≥(1−C/n)^(2n−1) det' K≥cδ det' K. Deleting last row/column gives covariance determinant det' K'/(2n), by the adjugate formula for a corank-one symmetric matrix (the normalized kernel vector has coordinates ±1/√(2n)). We conclude for arbitrary integer out/in margins r,s, with no centering assumption,
Pr_directed(out=r,in=s) ≤ Cδ √(2n) (2π)^(−(2n−1)/2) / √(det Q det' L).

## 2. Determinant ratio

Set B0=V^(−1/2) W V^(−1/2), eigenvalues 1=λ1,λ2,...,λn. The row stochastic matrix V^(−1)W is similar to B0 and every off-diagonal entry is ≥4v_min/(n−1). Any two rows overlap in at least n−2 columns, so their shared mass is at least 2v_min. The oscillation contraction for a stochastic matrix (subtract the minimum of two rows, then bound residual expectations by oscillation) yields |λ_k|≤1−2v_min, k≥2. Moreover trace B0=0 and trace B0²≤Cδ, since each entry is Oδ(1/n). Therefore
log prod_(k≥2) (1+λ_k)/(1−λ_k)
= 2 sum_(k≥2) λ_k + Oδ(sum_(k≥2) λ_k²)=Oδ(1).
The cofactor formula for I−B0 (normalized kernel √(V_i)/√sum V_i) gives
det' L = n prod_i V_i / sum_i V_i × prod_(k≥2)(1−λ_k).
Also det Q=2 prod_i V_i × prod_(k≥2)(1+λ_k).
Hence det Q/det' L ≤ Cδ n. Combining with section 1, if a graph beta model assigns probability ≥c times a_G=(2π)^(−n/2)/√det Q to a degree vector, then the ratio of directed probability at any margins to a_G² is Oδ(n). Note the square-root factor from deleting a redundant coordinate is essential; simply bounding by 1/√det' K would miss it.

## 3. Uniform lower bound for shifted undirected degree vectors

Let b be the expected degree vector of the stated logistic model, and r=b−c with integer 0≤c_i≤h and sum r even. Put ψ(θ)=sum_(i<j) log(1+exp(θ_i+θ_j)), so ∇ψ(θ)=b and ∇²ψ=Q. For fixed δ,h, all sufficiently large n and all such r there exist tilted parameters θ' with ∇ψ(θ')=r and ||θ'−θ||_2≤Cδ h/√n. Indeed the gradient of ψ−r·θ at θ has norm ≤h√n. On a Euclidean ball of radius R=Cδ h/√n, the parameters change by o(1), all variances remain bounded below by cδ, and the Hessian dominates cδ[(n−2)I+J]. Taylor's formula gives increase at least −h√n R+cδ(n−2)R²/2 on its boundary, positive for sufficiently large Cδ. Its minimum is interior; strict convexity gives the required tilt. The case h=0 needs no tilt. Existence of the fractional graph with entries p'_ij∈(0,1) implies the Erdős–Gallai inequalities (sum edges inside a set bounded by its size times size minus one, and cross terms by min of the set size and each outside degree). Integer even r is therefore graphical.

By Barvinok–Hartigan, The number of graphs and a random graph with a given degree sequence (https://dept.math.lsa.umich.edu/~barvinok/degree.pdf), Theorem 1.4 and its bounds on correction terms, the tilted exact central probability is ≥cδ (2π)^(−n/2)/√det Q'. Uniformly log(det Q'/det Q)=Oδ(h): along the segment, the trace norm of the Hessian change is at most 2 sum_(i<j)|v'_ij−v_ij|≤C n||θ'−θ||_1≤Cδ nh, while all inverse Hessian norms are Oδ(1/n). Equivalently integrate the derivative of logdet using this bound for the directional derivative. Finally each graph of degree r has likelihood ratio (base/tilted) exp(−[ψ(θ)−ψ(θ')−r·(θ−θ')]), with bracket between 0 and C n||θ'−θ||_2²=Oδ(h²) by Taylor. Hence the base model assigns mass ≥c_(δ,h) a_G uniformly in r. This argument also covers odd sum b because the tilt is applied only to even-sum r.

## 4. Exceptional vertices

For n large, h≤b_j≤n−1. Let Z=exp ψ(θ), z_j=exp θ_j, and c_j the cross-degree of j. Logistic tameness bounds every θ_j in absolute value by a constant depending only on δ, since twice θ_j equals (θ_j+θ_k)+(θ_j+θ_l)−(θ_k+θ_l) for three distinct indices. Exact exponential tilting gives, from sections 1–3,
G_B(b−c) ≥ g0 prod_j z_j^(c_j) for even residual sum,
D_B(b−c,b−c') ≤ d0 prod_j z_j^(c_j+c'_j),
where g0=c_(δ,h) Z exp(−θ·b) a_G and d0=Cδ Z² exp(−2θ·b) √(2n)(2π)^(−(2n−1)/2)/√(det Q det' L).
Thus d0/g0²≤C_(δ,h)n. Infeasible directed residuals count zero.

For a hub graph H on A, cross margins are w_i=d_i−deg_H(i). Cross graphs have all column capacities automatic for n large. Summing their weights factorizes into F(w)=prod_i e_(w_i)(z_1,...,z_n), where e_k is the k-th elementary symmetric polynomial. For a directed hub graph P, the two cross directions are independent and yield F(u)F(v), u=d_A−outdeg_P, v=d_A−indeg_P. Thus
G(d)≥g0 sum_H F(w), D(d)≤d0 sum_P F(u)F(v),
where H,P satisfy their respective hub degree intervals l_i=max(0,d_i−n), u_i=min(h−1,d_i); for P both in and out must obey these.

We spell out the rounding from near-regular-residual-exceptions-agent20.md to account for the nonconstant weights z. The exact adjacent identity
(k+1)e_(k+1)=sum_(|S|=k) prod_(j∈S) z_j sum_(j∉S) z_j
shows e_(k+1)/e_k is between positive δ-dependent constants times (n−k)/(k+1). Put k_i=min(d_i,n), α_i=(k_i+1)/(n−k_i+1). For every feasible internal degree x_i∈[l_i,u_i], w_i=k_i−(x_i−l_i). The number of steps is at most h−1, and for k≥a with 0≤a≤h−1,
binom(n,k−a)/binom(n,k)=prod_(t=0)^(a−1)(k−t)/(n−k+t+1)
is within h-dependent positive constants times [(k+1)/(n−k+1)]^a (each nonzero numerator k−t≥(k+1)/(h+1), denominator ≤h(n−k+1)). Therefore F(w) is within constants depending only on δ,h of
F(k) prod_i α_i^(x_i−l_i).
The analogous two-direction product holds with exponent x_i+y_i−2l_i. Common factors cancel, leaving a hub partition ratio with pair weights β_ij=α_i α_j.

Define low constrained hubs by d_i<h−1 (upper bound only), high constrained hubs by d_i>n (lower bound only), others unconstrained. Low-low β=O_h(1/n²)<1, high-high β=(n+1)²>1. Given any feasible directed P, delete all arcs among low hubs, add all arcs among high hubs; these are weight-improving feasible operations. Symmetrize by setting each undirected edge variable to half the number of its directed arcs. This respects the internal degree intervals, fixed low-low zeros, and fixed high-high ones. After omitting unconstrained rows and fixed columns, the only two-entry columns join low to high. Negate high rows; every column has at most one +1 and at most one −1. This is totally unimodular (determinant induction by expanding a column with ≤1 entry, or row-sum zero if every column has two opposite entries); appending ± identity rows and negated copies preserves TU. Integral right-hand sides imply an integral vertex maximizing sum x_ij log β_ij with objective at least the fractional one. Hence some H has weight at least √weight(P). At most 2^(h(h−1)) P exist, giving sum_P weight(P) ≤2^(h(h−1))(sum_H weight(H))². The case h=0 is empty products and needs no rounding.

Combining yields D/G² ≤ C_(δ,h) n. Since M≥δ n(n−1)/2, this is O_(δ,h)(√M). The finitely many bounded n are absorbed in the constant because h is bounded and graphical G≥1.

## Scope and review points

The geometric domination is new here; verify the applicability of the absolute geometric estimates in BH09a, not the maximum-entropy counting statement for geometric tables. Both PDF text versions were accessible; page screenshots were attempted but returned cache misses. The proof is written for fixed δ,h; no claim when δ→0 or h→∞. It advances the unrestricted sharp comparison but does not solve it. The theorem combines a rigorous reduction to cited asymptotic estimates, an exact covariance comparison and weighted integer rounding; independent review and novelty assessment are requested.
