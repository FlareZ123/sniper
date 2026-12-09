# Point-weight rigidity at every multiple of the field extension degree, and scalar-simple slice reduction

Director, 4 December 2026. **Analytic companion and new classification reduction; independent review and broader priority pending.** Beierle Q1–Q2 remain externally resolved by Pepe (2025), Theorem 5. This note does not add an original-problem count. Its new research target is the intermediate-rank and higher-dimensional structure of equal-support representations, notably the open higher-dimensional classification in Pepe's introduction.

## 1. Setting and theorem

Let K=F_(q^n), Q=|K|, and V=K^r. For an F_q-subspace U of V define L(U)={K u : 0 != u in U}, and w_U(P)=dim_Fq(U intersect P), for a one-dimensional K-subspace P.

**Theorem 1 (all multiple ranks).** If dim_Fq U=dim_Fq W=kn for an integer 0<=k<=r and L(U)=L(W), then w_U(P)=w_W(P) for every projective point P. Consequently dim_Fq(U intersect S)=dim_Fq(W intersect S) for every K-subspace S of V. The support and the specified rank determine the complete weighted incidence function.

This extends the rank-n graph product argument of Agent77 to every multiple of n, including the intermediate range 1<k<r-1, and gives a self-contained alternative to the point-weight part of Pepe's maximal proper-rank Theorem 5. Since it also follows from that theorem by slicing and projection, the original-result count remains zero; priority of the intermediate-rank formulation is not certified.

### Common complement

The cases k=0,r are immediate, so assume 1<=k<r. Choose a uniformly random (r-k)-dimensional K-subspace C of V. For a fixed projective point P, symmetry and counting incidences give

Pr(P subset C)=(Q^(r-k)-1)/(Q^r-1) < Q^(-k).

Each nonzero projective fibre of U contains at least q-1 nonzero vectors, so |L(U)| <= (Q^k-1)/(q-1) < Q^k. By the union bound there is C containing no point of L(U)=L(W). The quotient map pi:V -> V/C is therefore injective on both U and W. The source and target both have F_q-dimension kn, so the two restrictions are bijective. In coordinates V=K^k direct_sum K^(r-k), with C the second summand, U and W are graphs of F_q-linear maps F,G:K^k -> K^(r-k).

### Rank-n slice lemma (elementary proof)

Let A and B be rank-n F_q-subspaces in K direct_sum K^d with no point on the hyperplane x=0. They are graphs (x,f(x)), (x,g(x)). For h=f or g form

P_h(T,Y_1,...,Y_d) = product_(x in K*) (T - sum_(j=1)^d Y_j h_j(x)/x).

For (a,b) in K^(d+1), the polynomial vanishes precisely when the hyperplane a x - b dot z=0 meets L(graph h). Otherwise x -> a x - b dot h(x) is an additive bijection K -> K, permuting K*. Evaluation of the product then equals product_(x in K*) (a x-b dot h(x)) / product_(x in K*) x = 1. Thus equal projective supports give identical values on K^(d+1). The total degree Q-1 is strictly less than Q. Polynomials of individual degree <Q agreeing on the whole grid are identical: induction in the number of variables applies the ordinary univariate root bound to each coefficient. Unique factorization now identifies the integer multiplicity of each distinct monic-in-T linear factor T - sum Y_j z_j. That multiplicity is q^w-1, where w is the point weight at [1:z]. It determines w exactly even in positive characteristic. Points on x=0 have zero weight by hypothesis. This proves the lemma without an external theorem.

### Assembly and subspace weights

For every K-line D of V/C, set S_D=pi^(-1)(D). U_D=U intersect S_D and W_D=W intersect S_D both have F_q-dimension n by the quotient bijection. Their projective supports agree, being L(U) intersect PG(S_D) and L(W) intersect PG(S_D). The common hyperplane C inside S_D avoids both. Apply the slice lemma. Every point of L(U) belongs to one of these slices, and its weight in the slice is its weight in U. This proves Theorem 1. For a K-subspace S, the exact integer identity

q^(dim_Fq(U intersect S))-1 = sum_(P subset S) (q^w_U(P)-1)

proves the subspace claim. In particular the maximal K-linear subspace contained in U (the set of all vectors whose K-line has weight n, together with zero) is determined by the support and rank; it is common to W. Quotienting by this common core preserves equal support: every quotient direction has a lift in U iff it has a lift in W, since U and W contain the core and projective equality permits rescaling. This removes its dimension, a multiple of n, from any representation-classification problem.

## 2. Sharp obstruction at nonmultiple ranks above n

**Theorem 2.** For every n>=2 and every integer m=kn+s with k>=1, 1<=s<n, in every ambient K-dimension r>=k+1 there are two rank-m F_q-subspaces of equal support with unequal point weights.

Choose any F_q-subspace A of K of dimension s. In the first k+1 coordinates take U=K^k direct_sum A and W=A direct_sum K^k, with all further coordinates zero. Both have rank kn+s. Every nonzero vector of K^(k+1) can be scaled into U: if its last coordinate is zero no restriction occurs, and otherwise scale it to any fixed nonzero element of A. The same holds for W using the first coordinate. Both supports are exactly the embedded PG(k,K). Their weights at the first coordinate point are n and s respectively. Thus the counterexamples are proper subsets when r>=k+2; they need not span the ambient projective space. Theorem 1 and Theorem 2 settle the universal equal-rank point-weight question for all ranks >=n (including full rank). They do not classify nonmultiple ranks below n, nor do they require that the common support span V.

## 3. Scalar-simple slice criterion for the representation classification

Weight rigidity does not imply scalar equivalence. Pepe (2025), introduction and Theorem 2, treats nonscalar equal-support representations in higher dimension, and states that an exhaustive classification of the constructions is open. The following criterion gives a new route to localizing the obstruction.

Call a rank-n F_q-subspace A scalar-simple if every rank-n F_q-subspace B in the same ambient K-space with L(A)=L(B) equals lambda A for some lambda in K*. This is an explicit property, not merely equivalence under a projective transformation.

**Theorem 3.** Suppose U,W have rank kn and equal support, with 1<=k<r, and choose a common complement C as above. If every slice U_D, for the K-lines D of V/C, is scalar-simple in S_D, then W=lambda U for one global lambda in K*. In particular any nonscalar equal-support pair must have a nonsimple rank-n slice for *every* common complement. The conclusion concerns identical point sets, not just projective equivalence.

Proof. Write F,G:K^k -> K^d, d=r-k, for the graph maps. Unique linearized-polynomial expressions exist:

F(x)=sum_(s=0)^(n-1) A_s x^[q^s], G(x)=sum_(s=0)^(n-1) B_s x^[q^s],

where A_s,B_s are d-by-k K matrices and the powers are entrywise. To justify the expressions, any F_q-linear K->K map has a unique representation by sum c_s X^(q^s): the coefficient space and map space both have K-dimension n and the evaluation map is injective by the degree bound q^(n-1)<Q. Apply this to each input coordinate and output coordinate.

For nonzero x in K^k, scalar-simplicity of the slice over Kx yields lambda_x in K* such that G(tx)=lambda_x F((t/lambda_x)x) for all t in K. Uniqueness of the linearized expression in t gives, for every s,

B_s x^[q^s] = lambda_x^(1-q^s) A_s x^[q^s].

As x^[q^s] runs over K^k, the K-linear maps A_s and B_s have the same kernel and pointwise collinear outputs, including equal zero sets. It follows B_s=c_s A_s for a nonzero constant c_s whenever A_s !=0; otherwise B_s=0. For clarity, if the image has dimension one, equal kernels and a common image line give proportionality. If its dimension is >=2, compare u,v with independent A_s-images and their sum to show their proportionality constants coincide. For any third nonzero image, it is independent of at least one of those two, so the same comparison works. The s=0 constant is 1.

There are at most n nonzero A_s. For each, the set of x satisfying A_s x^[q^s]=0 has size at most Q^(k-1). Since n<Q, their union has size <Q^k. Choose x outside the union (if every A_s is zero, both maps are zero and the result is immediate). Then the single lambda=lambda_x satisfies c_s=lambda^(1-q^s) simultaneously for every active coefficient. Substitution gives G(z)=lambda F(z/lambda) for all z, hence W=lambda U. QED.

The real remaining classification problem is to control the non-simple slices and their compatibility, not to reprove equality of their weights. A concrete next task is to exploit known rank-n classifications (pseudoregulus, generalized pseudoregulus/perp) to constrain A_s,B_s on the non-simple directions. Theorem 3 does not presume those classifications exhaustive in higher codimension.

## 4. Low-rank boundary and club sanity check

Rank 1 and 2 weights follow from the support cardinality. At rank 3, either the support is a singleton of weight 3, all points have weight 1 (size q^2+q+1), or there is exactly one weight-2 point and q^2 weight-1 points. Two weight-2 points cannot occur because their subspaces intersect trivially in U. The last case is a club, lying on a K-projective line.

More generally, if two rank-(d+1) club representations (unique head of weight d>=2, all other weights one) have different heads, their support is a projective F_(q^d)-subline, so d divides n. Conversely each such subline permits any point as its head, by projective automorphisms over F_(q^d).

Indeed move the heads to the first and second coordinate points. After rescaling each subspace independently, the two representations are A times F_q and F_q times B, with dim_Fq A=dim_Fq B=d. Equality of support is exactly A* inverse=B*. Scale A and B reciprocally so that 1 belongs to each. For nonzero x in A, y in B with xy !=1, Hua's elementary identity

x - (x^(-1)+(y^(-1)-x)^(-1))^(-1) = x^2 y

has its left side in A (each inner inverse exists and the sum equals 1/(x(1-xy))). The cases xy=1 and zero are immediate. Taking x=1 gives B subset A, hence equality by size. Then A is closed under squares and under x^2 y. In odd characteristic polarization gives closure under products; in characteristic two the square map permutes the finite A, again giving closure under products. A is a subfield F_(q^d). This is a self-contained special case of the established inverse-subspace/Hua theory, and the rank-three consequence is consistent with known club-head uniqueness results. It is not claimed as new.

Thus rank 3 has pointwise weight ambiguity exactly for q^2-sublines with 2|n; in particular if n is odd, every rank-three support is weight rigid. In the general higher-rank club statement both representations must be clubs; other weight distributions with equal support are not excluded by this argument.

## 5. Status and references

The proofs are analytic; no finite computation is an assumption. No Lean formalization or independent persistent review has been performed. Theorem 1 is an elementary extension/implication of a known maximal-rank theorem; Theorem 2 is an explicit obstruction; Theorem 3 is a proposed new compatibility criterion and a bounded route to the remaining higher-dimensional classification. A focused search for intermediate-rank point-weight rigidity and same-support scalar-simple slices did not establish broad priority. The rank-three/club analysis is included only as a boundary check and credited to existing inverse-subspace/club theory. No original count increase.

- V. Pepe, On subspaces defining linear sets of maximum rank, J. Algebra 676 (2025), 378–407, DOI 10.1016/j.jalgebra.2025.03.039, arXiv:2403.01551v2, Theorem 5 and introduction (primary text inspected 4 Dec 2026). Theorem 5 explicitly assumes rank (r-1)n and proves pointwise weights; the r=2 specialization answers Beierle.
- Agent77, [elementary slope product](slope-fibre-rigidity-agent77.md), retained alternative proof of an externally resolved question.
- S. Mattarei, Inversion and subspaces of a finite field, arXiv:1311.3644; Inverse-closed additive subgroups of fields, arXiv:math/0511538. Credit for inverse-subspace/Hua theory.
- M. Lavrauw and G. Van de Voorde, On linear sets on a projective line (2009), https://cage.ugent.be/~ml/LaVa2009.pdf ; established rank-three club results.
