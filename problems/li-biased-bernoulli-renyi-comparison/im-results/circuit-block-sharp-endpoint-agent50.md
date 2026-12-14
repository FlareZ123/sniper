# Sharp fair support/min-entropy inequality on circuit-block relation lattices

Agent 50, 2026-12-14. Author-level theorem with independent review and priority pending. Extends [the disjoint rank-one theorem](one-relation-sharp-endpoint-agent50.md) to a genuine overlapping-relation family; the unrestricted Li Conjecture 1.1 remains open.

## Statement

Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum_i g_i X_i in any abelian group. Write K={z in Z^t:sum g_i z_i=0}. Suppose, after coordinate reflections, that the active relation coordinates are partitioned into nonempty blocks G_1,...,G_k and
  K={z:z_i=h_j for i in G_j, h_j in Z, sum_j h_j=0},
with all other coordinates fixed to zero. Then L rho^2<=1, where L=|supp S| and rho=max_s P(S=s). Equivalently H_0(S)<=2H_infinity(S). The same holds for disjoint direct sums of such relation blocks and of arbitrary rank-one relation blocks from the earlier theorem.

In particular **every rank-two unimodular relation lattice** is covered: a basis matrix whose columns generate K and whose rows form a totally unimodular matrix has, after a unimodular parameter change and sign reflections, nonzero rows from {e_1,e_2,e_1+e_2}, since the two distinct diagonal directions would have determinant magnitude two. If only two directions occur, the relations have disjoint support and the earlier theorem applies. If all three occur, reflect the third block to put its shifts into the sum-zero form above. Zero rows factor out. This also covers higher-rank unimodular relation matrices whose nonparallel row directions form a single circuit. A graph-incidence application is arbitrary multi-theta graphs (any number of internally disjoint paths between two terminals, arbitrary edge multiplicities) with independent cycle blocks and bridges attached. Here edge weights can be real differences of rationally independent vertex potentials; the exact relation lattice is the integer flow lattice.

The original complete conjecture for all real weights is not asserted. The hypothesis on the **full integer relation lattice**, not merely on some of its generators, is essential.

## 1. Strong one-block estimate

For a block G with m coordinates, put M_i=n_i+1, b_i=1/M_i, P=prod M_i, L_G=P-prod(M_i-1), a=L_G/P=1-prod(1-b_i). Its internal difference profiles are the chains of count vectors modulo the all-ones vector. Each such chain has nonnegative unnormalized probability sequence g(s)=prod_i f_(n_i)(x_i+s), where f_n is the fair binomial mass function, extended by zero.

For every chain, when m>=2:
  P a ||g||_1^2 <= 3/4,                           (A)
  P a ||g||_1^2 <= 2/(3-a/2),                     (B)
  P ||g||_infty^2 <= (3/4)^m <= (3/4)^2,
  P ||g||_infty^2 <= (2/(3-a))^2.                (C)
For m=1, Pa=1, ||g||_1=1, and P||g||_infty^2<=min(3/4,2/(3-a)).

Proof. The preceding theorem's Lemma 1 gives alpha_n^(-2)>=1+3n/2, where alpha_n=max f_n; C_i=alpha_(n_i)^(-2)/M_i>=4/3 and >=1+(1-b_i)/2. The two max-norm bounds follow immediately by multiplying the individual bounds (use b_i<=a).

For the chain's L1 norm, order b_1>=b_2>=...; the first two factors have total shifted product at most alpha_(n_1+n_2) (it is a single atom of the difference of independent fair binomials, hence a translate of their sum). Bound the others by their individual maxima. Put a_12=b_1+b_2-b_1b_2 and L_12=M_1+M_2-1. Thus
  P a ||g||_1^2 <= (a/a_12) L_12 alpha_(n_1+n_2)^2 prod_(i>=3) C_i^(-1).
The factor a/a_12 is at most 1+(m-2)b_2(1-b_1)(1-b_2)/a_12, by the union bound on the remaining factors. For fixed b_2 the quotient decreases as b_1 grows; hence it is at most 1+(m-2)(1-b_2)^2/(2-b_2). Meanwhile
  prod_(i>=3) C_i >= [1+(1-b_2)/2]^(m-2)
                    >= 1+(m-2)(1-b_2)/2
                    >= 1+(m-2)(1-b_2)^2/(2-b_2).
These factors cancel, leaving L_12 alpha_(n_1+n_2)^2 <= 2/(3-1/L_12). Since L_12>=3 this is at most 3/4. Also 1/L_12=b_1 b_2/a_12<=a_12/2<=a/2: indeed b_i<=1/2 gives a_12>=3(b_1+b_2)/4 and a_12^2>=9 b_1b_2/4>=2b_1b_2. This proves (A) and (B), including arbitrarily imbalanced multiplicities. In particular the all-ones rank-one bound now has a stronger elementary proof without Hölder.

## 2. Exact support formula and convolution bound

Fix the internal difference profile in each block. The feasible common-shift parameter in block j varies over an integer interval of length ell_j>=1. The sum-zero relation means the only remaining quotient coordinate is the sum of those shifts. It varies over an interval of length sum ell_j-(k-1). The corresponding masses are the convolution of the unnormalized block sequences g_j. Summing interval lengths over all internal profile combinations (there are L_j=P_j a_j profiles and their lengths sum to P_j) gives the **exact** support formula
  L/P = sum_j prod_(i!=j) a_i - (k-1) prod_i a_i,
where P=prod_j P_j.
For any chosen omitted block j, the maximum mass of a convolution is at most ||g_j||_infty prod_(i!=j)||g_i||_1.

If two blocks are singletons then their weights are equal in the reflected coordinates: shift +1 in one and -1 in the other belongs to K. Merge their binomial counts. The new relation lattice is exactly of the same form with one fewer block: the quotient map on count vectors sums the merged coordinates, and the image of the old relation lattice is precisely the new one. Repeat. If k<=2 after merging then the disjoint rank-one theorem handles the result. Hence assume k>=3 with at most one singleton block.

Choose an omitted block of minimum a_j=c, so
  R := (L/P)/prod_(i!=j) a_i = 1+sum_(i!=j) c/a_i - (k-1)c <= k.
Normalize the convolution estimate by multiplying the selected blocks' L1 factors by P_i a_i, and the omitted block's max factor by P_j. Then L rho^2 <= R times the product of those normalized factors.

If every block has size at least two, the product is at most (3/4)^(k+1), hence the result follows from k(3/4)^(k+1)<=1 for k>=3 (at k=3 the value is 243/256 and the subsequent ratio is at most one).
If exactly one block is a singleton, the product is at most (3/4)^k, sufficient for k>=7 (7*3^7<4^7, with subsequent ratios less than one).
It remains to treat one singleton and 3<=k<=6.

## 3. Exact continuous-domain estimate for the exceptional small k

In either exceptional case c<=1/2, since the singleton's a is 1/M<=1/2. If the omitted block is the singleton, put u_i=a_i for the k-1 remaining blocks; use (B) and the singleton max bound. The required upper bound is
  F = [1+sum_i c/u_i-(k-1)c] * (2/(3-c)) prod_i (2/(3-u_i/2)),
with c<=u_i<=1.

If a non-singleton is omitted, its max factor is at most (2/(3-c))^2. The selected singleton's L1 factor is one. Its a=s>=c, so replacing c/s by one only increases R. With k-2 other selected non-singleton parameters u_i, the upper bound is
  F = [2+sum_i c/u_i-(k-1)c] * (2/(3-c))^2 prod_i (2/(3-u_i/2)).
In both expressions, holding the other coordinates fixed, dependence on u has form positive_constant*(d+c/u)/(3-u/2), with d>=1-c>0. The sign of its derivative is the sign of (d/2)u^2+c u-3c, an increasing function for u>0. There is no interior maximum. Thus the maximum over the compact box is attained at a corner (u=c or 1 for each parameter). Starting with all u=c, switching a coordinate to 1 decreases the bracket R by 1-c and multiplies the corresponding factor by (6-c)/5. Such a switch cannot increase the objective: R<=k-(k-1)c<=6-c, and
  (R-1+c)(6-c) <= 5R
is exactly (1-c)(6-c-R)>=0.

It therefore suffices to set every u_i=c. The two upper bounds become
  F_A(k,c)=[k-(k-1)c] * (2/(3-c)) (2/(3-c/2))^(k-1);
  F_B(k,c)=[k-(k-1)c] * (2/(3-c))^2 (2/(3-c/2))^(k-2).
Both decrease as k grows from 3, since their successive ratio is at most
  (1+1/k)*2/(3-c/2) <= (4/3)*(8/11) < 1.
For k=3 the claims reduce to
  8(3-2c) <= (3-c/2)^2(3-c)
  8(3-2c) <= (3-c/2)(3-c)^2.
Subtract the left-hand sides. The first difference is 3-2c+(15/4)c^2-c^3/4>0. The second is 3-(13/2)c+6c^2-c^3/2; with u=1/2-c>=0 it equals 19/16+(7/8)u+(21/4)u^2+u^3/2>0. This covers the full continuous domain and completes the theorem.

## 4. Reproduction and limits

[circuit_blocks50.py](../sims/circuit_blocks50.py) independently enumerates internal count chains and convolves integer masses, checks exact L and L rho^2, tests the stronger block norms, and tests rational scalar bounds. Local run PASS: 585 circuit configurations, rational grid of 501 c values for every k=3..6 and every corner (proof above handles every real c). [CircuitBlocks50.lean](../sims/CircuitBlocks50.lean) checks eight exact algebra/inequality declarations (corner identity/comparison, two scaled polynomial identities and positivity, two unbounded coarse-exponent inductions), strict Lean 4.36.0-rc2 with only standard propext/Classical.choice/Quot.sound. Probability and lattice reductions are prose proofs.

No new original-solution increment. The unresolved frontier now includes unimodular relation row matroids with several overlapping circuits, nonunimodular overlapping relation lattices, and the general conjecture. The present theorem is fully all-multiplicity and all-rank on its stated class, not an experiment or a fixed finite search.
