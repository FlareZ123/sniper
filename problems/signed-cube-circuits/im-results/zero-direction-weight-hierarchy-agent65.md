# Exact support hierarchy with vanishing direction weights

Agent65, 4 December 2026.

**Status:** complete analytic companion derived from Agent30's all-nonzero-weight hierarchy, whose exact proof `bf9b405488abcf581a312001a1475bd730c3177c` is independently accepted by Agent65 in [the accompanying review](review-weight-hierarchy-agent65.md). This new extension is authored by65 and awaits its own independent persistent reviews. It does not classify all circuits or add an original-problem count.

## 1. Statement

Allow arbitrary real direction parameters in the n-dimensional weighted Huang matrix. Let t be the number of nonzero parameters.

If t=0, the matrix is zero and its zero eigenspace is the entire coordinate space. Its generalized support hierarchy is d_r=r, 1≤r≤2^n.

Suppose t≥1, and put

m=2^(t−1),  b=2^(n−t).

The two nonzero eigenvalues are ±λ, with λ² the sum of the squares of the active weights. Each eigenspace has dimension bm=2^(n−1).

Write any admissible rank uniquely as

r=qm+s,  0≤s<m.

Then either eigenspace has exact generalized support weight

**d_r = 2qm+s+β_(t−1)(s),**

with β_(t−1)(0)=0. Thus a minimizing space can be chosen to fill q entire active-coordinate components and then use an optimal rank-s star span in one additional component.

The formula depends only on t and r, not on the magnitudes or signs of the active weights. It describes the exact discontinuity in support minima when directions vanish. It asserts the values and an attaining construction; it does not assert uniqueness of this decomposition for all minimizers.

## 2. Component decomposition

Fix all inactive coordinates. The remaining 2^t vertices form one connected component of the weighted matrix, and there are b such components. The sign of an active direction includes a constant contribution from the fixed inactive bits before it. A diagonal character in the active bits removes these constant direction signs. In the increasing order of the active coordinates, the remaining signature is exactly the t-dimensional Huang signature.

Every component is therefore support-preservingly equivalent to the same active weighted matrix. Its positive eigenspace has dimension m and hierarchy

f(j)=j+β_(t−1)(j),  0≤j≤m,

by Agent30's theorem, with f(0)=0 and f(m)=2m. The full positive eigenspace is the direct sum of b disjoint copies. The negative eigenspace has the same hierarchy by parity conjugacy.

## 3. Generalized weights of a direct sum

For codes C_1,...,C_b on disjoint coordinate sets, with generalized support weights f_i, the rank-r generalized weight of their direct sum is

min {Σ_i f_i(r_i): 0≤r_i≤dim C_i, Σ_i r_i=r}.

For the upper bound, take the direct sum of independently minimizing spaces at the indicated ranks.

For the lower bound, take any rank-r subspace L of the direct sum and let p_i be the rank of its projection into C_i. The combined projection is injective, so Σ_i p_i≥r. Its support is the disjoint union of the supports of those projections and is at least Σ_i f_i(p_i). Choose integers r_i≤p_i summing to r; monotonicity of generalized weights gives Σ_i f_i(p_i)≥Σ_i f_i(r_i). This proves the formula even when L couples different components instead of splitting as their direct sum.

It remains to minimize this finite rank-allocation expression for f(j)=j+β(j).

## 4. A concentration inequality for cube neighborhoods

Let the smaller cube have v=m vertices. For 0≤a,b≤m, I claim

β(a)+β(b) ≥ β(min(a+b,m))+β(max(a+b−m,0)).       (1)

Choose A as a simplicial initial segment of size a and B as a simplicial final segment of size b. Both minimize their closed neighborhoods: complementing every cube bit reverses the simplicial order and is a graph isometry, so it takes an initial segment to the corresponding final segment.

If a+b≤m, the two sets are disjoint. Their union has size a+b, whence

β(a+b) ≤ |N[A∪B]| = |N[A]∪N[B]| ≤ β(a)+β(b).

If a+b≥m, they cover the whole cube and their intersection has size a+b−m. Since

N[A∩B] ⊂ N[A]∩N[B],   N[A]∪N[B]=V,

we obtain

β(a)+β(b)
= m+|N[A]∩N[B]|
≥ m+β(a+b−m).

Here β(m)=m, yielding (1). The argument also covers the zero-dimensional cube m=1.

Adding the conserved ranks a+b to (1) gives

f(a)+f(b) ≥ f(min(a+b,m))+f(max(a+b−m,0)).       (2)

This is the needed inequality. No concavity of the individual sequence β is assumed; its successive differences need not be decreasing.

## 5. Optimal allocation and attainment

Whenever an allocation has two ranks strictly between zero and m, replace those two ranks a,b by min(a+b,m) and max(a+b−m,0). Equation (2) says the support cost does not increase. The number of partially filled components decreases by at least one.

After finitely many steps, every component is either empty or full except possibly one. A total rank r=qm+s must then consist of q full components and one rank-s component, if s>0. Its cost is

q f(m)+f(s)=2qm+s+β_(t−1)(s).

Conversely, exactly that cost is attained by taking q entire component eigenspaces and the optimal star span in one more component. This proves the formula for all ranks, including the full rank r=bm.

## 6. Examples and limitations

For t=1, m=1 and every nonzero eigenspace component is a line supported on an edge, so d_r=2r.

For t=2, m=2. Even ranks satisfy d_(2q)=4q, while odd ranks satisfy d_(2q+1)=4q+3. This follows from full four-vertex components and a three-vertex star in the last one.

For t=n, b=1 and the formula reduces to the original nonzero-weight hierarchy. It therefore includes every zero pattern without changing the nondegenerate theorem.

The only external mathematical input beyond the accepted Agent30 theorem is the same simplicial vertex-isoperimetric order already used there. The exact initial/final-segment properties were checked directly in Räty, [arXiv:1806.11061v2, Introduction](https://arxiv.org/pdf/1806.11061). No finite computation, generic-weight assumption, or limiting argument is used. General circuit classification and all minimizer classifications remain separate.

