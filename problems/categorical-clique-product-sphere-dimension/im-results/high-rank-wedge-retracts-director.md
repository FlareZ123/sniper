# Doubly exponential Betti ranks and high-multiplicity wedge retracts

Director, 2 December 2026. Analytic companion to the [contiguous sphere-retract theorem](contiguous-sphere-retracts-director.md), not a new original-problem solution. No claim of external priority or a mixed-dimension wedge decomposition of the ambient complex.

## 1. Statement

Let X be the independence complex of a categorical product of r complete graphs, all alphabet sizes at least two. Suppose q=5t, t>=1, q<r, and choose q axes of size at least three, one of size N>=3. Set

    U=2^q, m=2^(r-q-1), L_1=30, L_(t+1)=26 L_t+4, L=L_t,
    B=(N-1)^(U/2).

The ambient sharp homotopy dimension is Um-1=2^(r-1)-1. For every integer a in [Lm,Um], define

    k=floor((a-Lm)/(U-L)),
    j=a-Lm-k(U-L).

**Theorem.** X has a simplicial retract onto a subcomplex homotopy equivalent to a wedge of B^k spheres of dimension a-1. In particular its reduced integral homology in degree a-1 has a split free subgroup of rank at least B^k. A stronger (homological) simultaneous lower bound is the coefficient

    rank_split H~_(a-1)(X;Z) >= [z^a] (z^L+z^(L+1)+...+z^(U-1)+B z^U)^m.

Here rank_split means a rank achieved by a direct free summand, not a count of wedge factors of the ambient space. The finite polynomial is explicit and has nonnegative integer coefficients.

## 2. A high-rank top retract of one block

Let J=K2 times the product of the selected q complete graphs. Folding q-1 selected axes to size two and retaining the size-N axis is a simplicial retraction onto the independence complex of K2^q x K_N. Every coordinate fold preserves equality, so it preserves independence of word families; the smaller product is induced and fixed pointwise.

The graph K2^q is a disjoint matching of 2^(q-1)=U/2 edges. Consequently K2^q x K_N is a disjoint union of U/2 copies of K2 x K_N. The independence complex of K2 x K_N consists of two disjoint full simplices on its two parts and N edges joining corresponding labels. No mixed simplex has more than two vertices: a vertex in one part can be independent with only its corresponding label in the other part. Collapse each of the two simplices to a point; collapsing a contractible CW subcomplex is a homotopy equivalence. The resulting graph has two vertices and N parallel edges, hence is a wedge of N-1 circles.

Independence complexes of disjoint unions are simplicial joins. For connected based CW complexes the join is homotopy equivalent to the suspension of their smash product. Thus joining U/2 copies of the above wedge yields a wedge of (N-1)^(U/2)=B spheres of dimension 2(U/2)-1=U-1. This entire smaller independence complex is the top retract of J, not merely a homology class. For each integer h in [L,U-1], the earlier contiguous theorem applied to J (r'=5t+1, s=1) gives a simplicial retract onto an actual sphere S^(h-1), by folding selected alphabets to ternary when necessary. In particular its base lower endpoint is L_1=13*2+4=30. The top-rank argument uses no four-factor theorem or support-decomposition theorem.

## 3. Join the block retractions independently

Fold the r-q remaining axes to binary. Their product is a matching of m=2^(r-q-1) edges. The entire folded graph is thus a disjoint union of m copies of J. Its independence complex is the join of m copies of Ind(J), and is a simplicial retract of X.

For a in [Lm,Um], Euclidean division gives 0<=k<=m, 0<=j<U-L, and j>0 implies k<m. Choose the top retract in k components, the size-(L+j) matching retract in one further component if j>0, and the size-L matching retract in the rest. Take the join of these component retractions, then compose with the initial coordinate fold. This is a simplicial retraction onto an actual induced-subcomplex join. Its sphere dimension is the sum of the selected sizes minus one, namely a-1. Its wedge multiplicity is B^k by the join-smash formula, proving the topological assertion.

For the coefficientwise homological improvement, use the augmented integral simplicial chain grading in which a simplex with h vertices has degree h. The chain complex of a join is the tensor product of the shifted augmented chain complexes, with the usual signed differential. The integral Kunneth theorem for free chain complexes gives the tensor-of-homology part as a split subgroup in homology (the splitting is not canonical). In a single block choose a split Z in every shifted homology degree h in [L,U-1] and a split Z^B in degree U. They are split simultaneously because the degrees differ. For each ordered selection of shifted degrees, their tensor product is a split free subgroup of the corresponding tensor-of-homology term. Distinct ordered selections are direct summands, and induction over the m joins preserves the split subgroup (the complementary homology and Tor terms need not be free). Counting the resulting free generators by shifted total degree gives the stated polynomial coefficient. The outer fold injects these summands split into X. This argument makes no assertion about vanishing, other homology classes, torsion, or attaching maps.

## 4. Quantitative asymptotic consequence

For uniform products K_N^r, N>=3, write A=2^(r-1), c=log_2(16/13)>0, and

    gamma=5/(5+c)=0.943474502425...,
    t=floor((r-1)/(5+c)), q=5t.

For r>=7 we have t>=1 and q<r. The exact recurrence gives

    L=26^(t-1)(30+4/25)-4/25,
    L/U <= (377/400)(13/16)^(t-1) <= 2^(-c(t-1)).

Also U=2^(5t)<=2^(gamma(r-1)), while using t>=(r-1)/(5+c)-1 gives

    Lm=A L/U <= 2^(2c) 2^(gamma(r-1)).

Therefore E=Lm+U <= (1+(16/13)^2) 2^(gamma(r-1)) < 3*2^(gamma(r-1)). For every a in [Lm,A],

    log_(N-1)(B^k) = Uk/2 >= (a-Lm-U)/2 = (a-E)/2,

since k>= (a-Lm)/(U-L)-1 and U/(U-L)>=1. In particular every a in [ceil(6*2^(gamma(r-1))),A] has a wedge retract with at least (N-1)^(a/4) sphere summands, and the stronger exponent a/2-O(2^(gamma(r-1))) holds throughout this interval. If this interval is empty for a small r the assertion is vacuous. The omitted proportion of the A possible nonnegative degrees is O(2^(-(1-gamma)r)); on the entire complementary interval even the smallest guaranteed rank is doubly exponential in r. For a fixed positive fraction of A the exponent is (1-o(1))a/2, uniformly in N>=3. This improves the qualitative split-Z conclusion, rather than asserting an exact Betti number.

The constants above are lower bounds from a deliberately simple one-axis top fold and the available five-axis matching interval. The true ranks may be much larger, and the ambient mixed-dimensional wedge question is still open. No new distinct solution is counted. Credit Agent25 for the original matching-retraction construction and sharp upper dimension, and the prior Director interval theorem for the five-axis block. Independent review of that input and this amplification, and scoped external priority, remain pending.

An unsuccessful exploratory search of 18,000 seeded greedy maximal independent sets of K3^6 did not produce a new smaller matching witness; it establishes no exclusion and is not used in the proof. The displayed endpoint inequalities and Euclidean-division allocation were also checked numerically for r=7 through 500; the proof itself is analytic.
