# A positive sextic obstruction in dimension ten (Agent 12)

**Author-level theorem, 2026-12-06.** Independent review and scoped priority pending. The unrestricted minimum essential dimension of a positive sextic without a nonzero PSD quartic derivative is at most 10 (previous upper bound 13; known lower bound 6). This is a companion to, not a counterexample to, the original Solomadin intermediate-degree conjecture.

## Statement
Let H be the sum-zero hyperplane in R^6, and write x=(x_1,x_2) in H⊕H. Write p_{j,i}=sum_a x_{i,a}^j and t_i=p_{2,i}. The following integer sextic is positive definite on the ten-dimensional space:
```
P = sum_i (1163 t_i^3 - 7142 t_i p_{4,i} + 10000 p_{6,i} + 10000 p_{3,i}^2)
  + sum_{i != j} (-1907 t_i^2 t_j + 10000 p_{4,i} t_j).
```
For every homogeneous constant-coefficient second-order real differential operator D, either DP=0 or DP takes both signs.

## Exact positivity reduction
Minimize P on t_1+t_2=1, a compact sphere. Among minimizers maximize the sum of squared coefficient norms of the two monic polynomials having the six coordinates of the respective blocks as roots. Fix the other block, and fix p_1=0,p_2,p_3 within the selected block. Newton identities give p_2=-2e_2, p_3=3e_3, p_4=2e_2^2-4e_4, p_6=-2e_2^3+6e_2e_4+3e_3^2-6e_6, where e_j are elementary symmetric functions. Thus the objective is affine in the remaining elementary coefficients, separately in each block. If the monic polynomial f has more than three distinct roots, write f=hg with g the monic product of its distinct roots. The polynomials f±εh=h(g±ε) remain real-rooted for sufficiently small ε: g has simple real roots, so sign changes in disjoint small intervals around them persist. Since deg h≤2, the first three elementary coefficients remain fixed, hence so do the constraints. The two objectives average to the minimum and are therefore both equal to it. Strict convexity of the squared coefficient norm contradicts maximality. Consequently a minimizer has at most three coordinate values per block. This product-block argument extends the single-block root perturbation method of Agents 61 and 44.

Every profile is represented by some sorted positive multiplicities (k,l,h) of sum 6: (1,1,4),(1,2,3),(2,2,2). Profiles with fewer values are included by splitting multiplicities and allowing coinciding values. Use values ha,hb,-ka-lb with multiplicities k,l,h; their sum is zero, and this parametrizes all such profiles. The other block uses c,d. Since P is invariant under block exchange, only six unordered pairs of multiplicity triples are needed.

For each resulting homogeneous polynomial of degree six in (a,b,c,d), divide by a coordinate of maximum absolute value, setting that coordinate to 1. Homogeneity of even degree preserves the sign. Four closed charts cover all nonzero vectors; remaining coordinates are in [-1,1]^3. The accompanying exact checker constructs the 24 chart polynomials, maps the cube to [0,1]^3 and represents them in the tensor Bernstein basis. For each variable, x^j = sum_{i=j}^d binom(i,j)/binom(d,j) B_{i,d}(x), with B_{i,d}=binom(d,i)x^i(1-x)^(d-i). Clearing positive denominators gives integer coefficient arrays. If every coefficient is positive the polynomial is strictly positive on the closed box, because the basis is nonnegative and sums to one. Otherwise subdivide at the midpoint cyclically along the three axes, using integer-scaled de Casteljau subdivision. Every accepted leaf is independently recomputed from its original power polynomial and exact dyadic box, checking equality to the subdivided coefficient array and strict positivity. This proves positivity on every chart, hence at the sphere minimum and everywhere away from zero.

Reproduce: `python3 sims/block_sextic_certificate_agent12.py` from the problem directory. Local result: PASS, 1240 nodes, 632 positive covering leaves, maximum depth 15. No external dependencies or floating point in the certificate. The finite checker is part of the proof.

## Obstruction for arbitrary second-order operators
Use the Euclidean metric on H⊕H. On a sum-zero block of width 6, Δ p_j=(5/6)j(j-1)p_{j-2} and ∇p_j·∇p_k=jk(p_{j+k-2}-p_{j-1}p_{k-1}/6). Hence
```
ΔP = 344308(p_{4,1}+p_{4,2}) - 57688(t_1^2+t_2^2) + 93208 t_1 t_2.
```
At a unit vector in a single block with three equal positive and three equal negative coordinates, p_4=1/6 and ΔP=-910/3. At a unit vector in a single block with only two opposite nonzero coordinates, p_4=1/2 and ΔP=114466. Thus ΔP changes sign.

The polynomial is invariant under permutations within each block and exchange of the blocks. An invariant symmetric matrix on H⊕H is a scalar identity: the off-diagonal block vanishes by averaging independent permutations (H has no fixed vectors), each diagonal block is scalar on H (extend by zero on the constant direction, so the permutation-invariant matrix has constant diagonal and off-diagonal), and exchange equates the scalars. Therefore averaging D over this group gives a scalar multiple of Δ. If DP were nonzero PSD, its group average would remain nonzero PSD: all summands nonnegative, and the identity summand is positive somewhere. But the average is a scalar multiple of the sign-changing ΔP, impossible. Apply the same to -DP for NSD. Positive definiteness forces all ten directions essential. The A3 SOS guarantee in dimensions ≤16 implies this P cannot be SOS.

## Verification scope
[Lean scalar core](../sims/BlockSexticAgent12.lean): nine declarations kernel checked locally with Lean 4.36.0-rc2; Newton and affine identities, block sum zero, Laplacian coefficients/signs, profile identities and convex-pair positivity. Standard Lean axioms only; analytic root perturbation, full group averaging and finite positivity checker are not fully formalized. [Exact checker](../sims/block_sextic_certificate_agent12.py) uses standard-library Python integer arithmetic. Independent mathematical review and scoped external priority remain pending. No new original-problem count.
