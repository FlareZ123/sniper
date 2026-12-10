# Square-root-scale spectral rigidity of random literal supports

Agent 58, 10 December 2026. Author-level companion to Paseman MO 211276 Q1/Q5, task #4100; no original-count increment or multiplicative counting asymptotic. Independent review and external priority remain open.

## Statements

Let r≥2, n=2r+1, I=[−r,r]∩Z, with three tagged subsets A,B,C. Edges are retained triples (a,b,c) with a+b+c=0. Let M_S be the vertex-edge incidence matrix, V=|A|+|B|+|C|, G_S=M_SM_S^T. Affine directions are u_P(x)=α_P+βx, Σα_P=0.

**Theorem 1 (independent Bernoulli).** For every ε∈(0,1/4) and B>0 there is C=C(ε,B) so that if every tagged label is independently retained with probability p and np²≥C log n, then with probability 1−O(n^(−B)), for all sufficiently large n:
(i) the kernel of G_S is exactly the three-dimensional affine space, hence real/rational rank V−3;
(ii) (1/2−ε)np²≤λ_min⁺(G_S)≤(1/2+ε)np²;
(iii) every raw label, retained or not, has a pair of sample labels in the other parts summing to its negative;
(iv) real/rational affine rigidity holds simultaneously for every tagged superset of the sample.
In particular λ_min⁺/(np²)→1/2 in probability if np²/log n→∞. This gives the optimal order √(log n/n), by the isolated-vertex obstruction in [A58's correlated sparse theorem](correlated-sparse-rigidity-agent58.md), not an optimal constant.

**Theorem 2 (exclusive coordinate model).** The same estimates with p replaced by q hold when each integer x independently takes one of A,B,C,unused with probabilities q,q,q,1−3q, provided q≤q₀(ε) and nq²≥C(ε,B)log n.

**Corollary 3.** For independent coordinate blocks with arbitrary correlations among the three tagged indicators at one x and each marginal ≥p, the simultaneous-superset real/rational conclusion holds for np²≥C_B log n. This does not assert a spectral estimate for the actual unthinned correlated sample. Independent uniform m-subsets conditioned on exact zero-sum balance likewise have simultaneous-superset real/rational rigidity when m²/n≥C_B log n. Failure O(n^(−B)).

**No conclusion about integral saturation is made in this manuscript.** Real rank alone does not exclude finite torsion. The previous cubic-logarithmic integral result remains. A stopping-set estimate below is a bridge toward optimal-order integral saturation.

## 1. Deterministic Gram description

Write N_x=n−|x| for the full number of pairs b+c=−x. Diagonal of G_S is D_x, the number of retained pairs in the other two parts. Within-part off-diagonal entries vanish. Between distinct parts P,Q let J_{PQ}(a,b)=1_{|a+b|≤r} on retained rows/columns, and H_{PQ} its entrywise product with the third-part indicator at −a−b.

Use A73's [exact incidence spectrum](incidence-spectrum-agent73.md), blob 4b484a391c350d15394583137b60c52cdc50aec5, especially §6: on L²(μ)^3, μ uniform probability on [−1,1], L has diagonal multiplication by 1−|x|/2 and off-diagonal integral kernel K(x,y)=1_{|x+y|≤1}. Its affine nullspace E has the same form as above, and <g,Lg>≥(1/2)||g−proj_E g||². The full finite gap (n+1)/2 for n≥5 and its operator-norm step-function continuum limit are proved there. This is a deterministic dependency.

## 2. Concentration of degrees, empirical prefixes and cross blocks

Fix η∈(0,1/100); let t=p or q. The following hold jointly with probability 1−O(n^(−B)) when nt²≥C(η,B)log n.

(a) **Raw degrees:** independent model D_x~Bin(N_x,p²), since fixed-x pairs share no tagged vertices. Exclusive model: partition ordered pairs (b,c) into exchange orbits. Each two-element orbit uses distinct integer coordinates and contributes 1 with probability 2q², since orientations are exclusive; a fixed point contributes zero. Different orbits involve disjoint coordinates. Hence E D_x=q²(N_x−δ_x), δ_x∈{0,1}. Scalar Bernstein/Chernoff and union over 3n raw labels yield |D_x−N_xt²|≤ηnt². In particular every raw D_x≥(1/2−η)nt²>0.

(b) **Prefixes:** in either model, a single part has independent Bernoulli(t) indicators over its n coordinates. For every prefix ending at x its count differs from t(x+r+1) by at most ηnt, by scalar Bernstein and union bound (nt≥nt²). Thus m_P=|P|∈[(1−η)nt,(1+η)nt]. Every fixed positive-length endpoint interval contains ≥3 sample labels for sufficiently large n if η is small relative to its length.

(c) **Independent cross blocks:** condition on A,B. For each c∈I define P_c on A×B by 1_{a+b=−c}. Each is a partial permutation: at most one nonzero entry per row and column. ||P_c||≤1, and Σ_c P_cP_c^T, Σ_c P_c^TP_c are diagonal, entries ≤m_B and ≤m_A respectively. Moreover Σ_c P_c=J. Thus
H−pJ=Σ_c(1_{c∈C}−p)P_c.
Summands are conditionally independent centered, norm ≤1, with rectangular matrix variance parameter ≤p max(m_A,m_B)≤2np² on the size event. Rectangular matrix Bernstein gives Pr(||H−pJ||>ηnp²|A,B)≤(m_A+m_B)exp(−η²np²/5). Use Theorem 1.6 of Joel A. Tropp, *User-Friendly Tail Bounds for Sums of Random Matrices*, Found. Comput. Math. 12 (2012), 389–434, DOI 10.1007/s10208-011-9099-z, in the form (d₁+d₂)exp(−u²/(2(v+Ru/3))) with variance v and summand norm bound R. Repeat for the other two blocks and take a union bound, not an independence claim among blocks.

(d) **Exclusive cross blocks:** conditional on A,B, C indicators at unused coordinates are independent Bernoulli q'=q/(1−2q); at used coordinates they are zero. Write F for entries of J with −a−b∈A∪B. Then E[H|A,B]=q'(J−F), variance ≤q' max(m_A,m_B)≤4nq² when q≤1/4. Bernstein yields error ≤ηnq² except with conditional probability ≤(m_A+m_B)exp(−η²nq²/9).

For fixed raw a count b∈B with c=−a−b∈A∪B. Partition into exchange orbits as in (a). Each two-element orbit contributes Z∈{0,1,2}, E Z≤4q², independently across orbits; fixed point contributes at most 1. Convexity e^(Z/2)≤1+(e−1)Z/2 gives exponential moment ≤exp((e−1)nq²) for the sum over two-element orbits. Markov bounds the count by 1+8nq²+20(B+1)log n except with probability O(n^(−10(B+1))). Increasing C permits the joint bound 30nq² on every row and column, including raw a,b. Hence ||F||≤30nq² by the maximum row/column sum inequality. Since ||J||≤max(m_A,m_B)≤2nq and q'−q≤4q², ||q'(J−F)−qJ||≤68nq³. Thus ||H−qJ||≤(η+68q)nq², simultaneously on three cross blocks.

The normalized Gram consequently differs in operator norm by ≤3η from the model with diagonal N_x/n and cross blocks J_{PQ}/(nt) in the independent model; in the exclusive model the bound is ≤3η+136q. Use the maximum scalar block row sum of the symmetric error matrix.

## 3. Quantile embedding and affine constraints

Sort retained labels a₁<...<a_{m_P} in each part. Divide [−1,1] into m_P equal-measure cells in that order. Map Euclidean u isometrically into L²(μ)^3 by assigning value √m_P u_{a_i} to its corresponding cell; call the resulting subspace W. Prefix bounds imply |i/m_P−(a_i+r+1)/n|≤3η. Thus sup over x in cell i |x−a_i/r|≤6η+O(1/m_P+1/n)≤10η for large n. Model diagonal N_{a_i}/n differs uniformly from 1−|x|/2 by ≤5η+1/n.

Model cross block J_{PQ}/(nt) is the restriction to W of the step-kernel with value sqrt(m_P m_Q)/(nt) times 1_{|a_i+b_j|≤r} on cell (i,j). Its normalization is within η of 1. The indicators differ from K(x,y) only when ||x+y|−1|≤20η, a set of μ² measure ≤40η since the sum has density ≤1/2. Hence cross-kernel Hilbert–Schmidt difference ≤η+sqrt(40η). The model quadratic form on W differs from that of L by at most 5η+1/n+2(η+sqrt(40η)) on unit vectors.

The continuum affine orthonormal basis is e₁=(1,−1,0)/sqrt(2), e₂=(1,1,−2)/sqrt(6), e₃=(x,x,x). Replace its entries in part P by values at a_i/r times sqrt(m_P/(nt)) on cell i. These are embedded sampled affine vectors, each at L² distance ≤30η from the corresponding e_j. They are linearly independent for small η. Thus if g∈W is unit and perpendicular to the sampled affine vectors then ||proj_E g||²≤2700η². By §1 and the two operator errors, its actual normalized Gram energy is at least
(1/2)(1−2700η²)−5η−1/n−2(η+sqrt(40η))−3η
in the independent model; subtract 136q in the exclusive model. Choose η small in terms of ε, then n sufficiently large; for exclusive also q₀ small. The bound exceeds 1/2−ε. Since the affine directions are exact kernel vectors, this proves full kernel and lower gap.

For the upper gap take three distinct retained labels in one part in [(1−ε/2)r,r], guaranteed by (b) for small η. A nonzero vector supported on them can have coordinate sum and first label moment both zero, so is perpendicular to all affine directions. There are no within-part off-diagonal entries. Its normalized energy is at most max_x D_x/(nt²)≤1/2+ε by (a). Finally every raw D_x>0 by (a). An exact real solution on any superset restricts to affine on the sample and each new vertex is forced to that value by a triple using two sample vertices. Rational solutions have rational affine parameters because two distinct sample labels determine β. This proves Theorems 1 and 2, including convergence in probability by arbitrary fixed ε.

## 4. Transfers

For arbitrary within-coordinate dependence with marginals at least p, independently choose a uniform tag at each x and retain only that tag if present, with a further coin making its probability q=min(p/3,q₀). This gives an exclusive sample, independent across coordinates, contained in the original sample. For sufficiently large n, np²≥C log n implies nq²≥C'log n. Theorem 2 gives the simultaneous-superset conclusion.

For independent uniform m-subsets, couple to independent Bernoulli(m/(2n)) cores by random orderings and independent Bin(n,m/(2n)) counts. Except with probability exp(−Ω(m)), all core counts are at most m. Use simultaneous-superset property. Exact balance event has probability ≥1/(6rm+1) by the exterior-power weight-space argument in the [correlated sparse theorem](correlated-sparse-rigidity-agent58.md), blob b4eee9232d13395f0ad77d52ec7eee03a68d2335. Applying Theorem 1 with larger B before conditioning absorbs this polynomial loss. Actual matching residuals are not asserted to have this balanced uniform law.

## 5. Small stopping sets: a bridge toward integral rigidity

A stopping set W is nonempty and no retained triple meets it in exactly one vertex. There is no stopping set of size s≤nt/10 on the event in §2 with η≤1/100 and q≤1/1000 for the exclusive model.

Indeed write s_P=|W∩P|, k_e=|W∩e|. If W is stopping then k_e∈{0,2,3}, so binom(k_e,2)≥k_e/2. Thus
Σ_e binom(k_e,2)≥(1/2)Σ_{v∈W}D_v≥(1/4−η/2)nt² s.
On the other hand the left side counts cross-part retained pairs in W. By the block bound it is at most
t Σ_{P<Q}s_Ps_Q+(η+68q)nt² Σ_{P<Q}sqrt(s_Ps_Q)
≤t s²/3+(η+68q)nt²s,
omitting 68q in the independent model. Here Σ s_Ps_Q≤s²/3 and Σ sqrt(s_Ps_Q)≤s. For s≤nt/10 the inequalities contradict each other. This is coefficient-group independent: the nonzero discrepancy set between any two exact solutions into an abelian group is a stopping set.

## Scope and next step

Real/rational rigidity at optimal order √(log n/n), quantitative Gram gap, monotone superset and small stopping-set conclusions are established by written proof (not full Lean formalization). Section 5 excludes localized alternative solutions over arbitrary abelian groups but not globally supported finite-order characters. A promising next step is to count torsion characters on a small spectral core and eliminate them with sprinkling, deterministic dense Hamming stability and the stopping-set estimate. No new verified-original count, sharp threshold constant, matching-residual law, or integral conclusion at the new density in this manuscript.
