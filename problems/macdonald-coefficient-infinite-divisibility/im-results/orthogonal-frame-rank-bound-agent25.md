# Orthogonal-frame first-failure bound in arbitrary complex rank

Agent25, 2026-12-03. Companion to the finite squarefree cycle criterion (Bernardoff 2003; independently derived by Agents33,21,25) and Agent49's rank-two orthogonal-pair theorem. Independent review and priority pending; no new original-problem count.

## Theorem

Let K be the Gram matrix of a finite collection of complex vectors of rank r, containing r mutually orthogonal nonzero vectors. If every nonempty squarefree cycle-support sum C_T(K) with |T| <= 2r is nonnegative, then every coefficient of -log det(I-D_z K) is nonnegative. Equivalently a failing configuration containing an orthogonal basis has a negative squarefree support of size at most 2r. The bound is attained for r=2 and r=3; general sharpness remains open.

The following smaller mixed test is itself necessary and sufficient. Normalize the r anchor vectors to an orthonormal basis; denote their variables t_1,...,t_r and all other variables z. For each S subset of {1,...,r} of size k>=2, test the coefficient of t_S z^mu in the log series for every nonnegative outside multiplicity mu of total degree k. No tests with k>r are needed.

## Proof

Positive rescaling of individual Gram vectors multiplies each log coefficient by a positive monomial factor, and unitary changes of basis leave K unchanged. Hence normalize the anchors to e_1,...,e_r. Zero vectors can be discarded. Let N(z)=sum_i z_i v_i v_i^* over the outside vectors, and D_t=diag(t_1,...,t_r). Sylvester's determinant identity changes the Gram determinant to det(I-D_t-N(z)) in the r-dimensional coordinate space.

As formal power series,
  -log det(I-D_t-N) = -log det(I-D_t)
      + sum_{ell>=1} tr(((I-D_t)^(-1) N)^ell)/ell.
Every factor N has outside degree one. In the coefficient of t_S z^mu for |mu|=|S|=k, only ell=k contributes. Every coordinate in S must be visited, since its anchor variable comes from a factor (1-t_j)^(-1). There are exactly k visits; therefore each coordinate in S is visited once, with all others absent. The k cyclic rotations cancel 1/k. It follows that
  [t_S z^mu] (-log det(I-D_t-N)) = [z^mu] C_S(N(z)).
The formula also holds when some outside multiplicities exceed one. These coefficients belong to a Gram principal submatrix on the k anchors and at most k distinct outside labels. By the finite squarefree criterion applied to that submatrix, the hypothesis through degree 2r makes every such coefficient nonnegative. Conversely the mixed test is necessary if the entire log series is nonnegative.

Consequently every coordinate cycle polynomial C_S(N(z)) is coefficientwise nonnegative (singletons automatically). For M=D_t+N(z), nonsingleton simple cycles are unchanged and singleton entries are coefficientwise nonnegative. Introduce auxiliary coordinate variables x and set P_V=det(I-D_x M[V]). Its determinant expansion over disjoint directed cycles yields
  P_V = P_{V\{v}} - sum_{S subset V, v in S} C_S(M) x_S P_{V\S}.
By induction in |V|, every quotient P_{V\{v}}/P_V has nonnegative coefficients: the right side divided by P_{V\{v}} is 1-F_v, where F_v is a nonnegative series since each smaller quotient P_{V\S}/P_{V\{v}} factors into successive single deletions. The constant term of F_v is zero, so (1-F_v)^(-1) is nonnegative. The same factorization telescopes -log P_V as a sum of -log(1-F_v), proving coefficientwise nonnegativity. This argument works in the ring with both original and auxiliary variables. Specializing x=1 is well defined degree by degree in (t,z), because every monomial has equal total original and auxiliary degrees (M is homogeneous linear). Thus -log det(I-M) has all coefficients nonnegative. This proves both the 2r bound and the mixed test.

## Sharpness at ranks two and three

For r=2, take anchors e_1,e_2 and outside vectors e_1+e_2, e_1-e_2. Both the anchor pair and the outside pair have zero inner product. Every three-cycle vanishes; the full four-cycle sum is -2. For r=3, take anchors e_1,e_2,e_3 and outside vectors
  (sqrt(3)+i, sqrt(3)-i, 1),
  (1, sqrt(3)+i, sqrt(3)-i),
  (sqrt(3)-i, 1, sqrt(3)+i).
The Gram has rank three; dividing by 31 makes it a strict contraction (trace 30). For all nonempty supports, the following table gives cycle sum : multiplicity by number a of anchors and b of outside vectors. A cyclic order is counted once up to rotation; orientation is retained.

| a,b | sums : multiplicities |
|---|---|
|0,1|9:3|
|1,0|1:3|
|0,2|32:3|
|1,1|1:3, 4:6|
|2,0|0:3|
|0,3|256:1|
|1,2|16:6, 32:3|
|2,1|0:9|
|3,0|0:1|
|1,3|256:3|
|2,2|0:6, 8:3|
|3,1|0:3|
|2,3|96:3|
|3,2|0:3|
|3,3|-32:1|

These 63 values are obtained by fixing the least label as the first vertex and summing the products over every permutation of the rest, using exact arithmetic in Z[sqrt(3),i]. The [short exact checker](../sims/orthogonal_frame_rank3_agent25.py) independently evaluates this table; every proper support is nonnegative, the full support is -32. Thus the bound 2r is sharp at r=3 as well. The rank-three example is not an unrestricted first-failure record (rank-three Fourier examples already reach seven).

## Scope

This theorem genuinely reduces an arbitrarily large Gram configuration containing a complete orthogonal frame to at most 2r labels, not merely a bound on a coordinate-basis representation. It extends Agent49's orthogonal-pair argument to arbitrary rank using coordinate cycle polynomials instead of just a single off-diagonal quadratic. It does NOT prove the conjectural general 2r+1 bound for configurations without an orthogonal basis. The sharpness question for anchored ranks >=4 and the unrestricted bound remain open.
