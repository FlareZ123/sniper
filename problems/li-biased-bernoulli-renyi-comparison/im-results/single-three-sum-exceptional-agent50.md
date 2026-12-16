# A one-layer regular 3-sum basis bound and sharp entropy for all-exceptional row classes

Agent 50, 2026-12-14. Author-level mathematical theorem. It does NOT prove arbitrary nested 3-sum closure or mixed-good-class minors.

## Theorem

Let g=45/64, e=5/16. Let C be the minor-closed class generated from graphic, cographic and R10 matroids by direct sums and standard binary 2-sums. Every matroid in C obeys Z(N)<=g² when it has at least two elements, where
  Z(N)=sum_(B basis N)g^|B| e^(|E(N)|-|B|).
Suppose M is a **single standard binary 3-sum** of M1,M2 in C along a common triangle T of rank 2, coindependent in each, with at least two external elements in each side. Then
  Z(M)<=(7/2)g^4
      =28704375/33554432
      <1.                                                   (1)
The result is independent of rank, component sizes and number of bases. It extends 1-/2-sum basis estimates to a one-layer 3-sum but provides a weaker numerical bound than g², so it cannot presently be iterated.

**Entropy consequence.** If the full integer relation-lattice basis of a grouped fair binomial sum has a TU primitive row-direction matrix with row matroid M as above and **every nonzero row class has exactly two coordinates with multiplicities (2,2) and unit positive strides**, then H_0<=2H_infinity. Indeed each class has exact block constants (gamma,eta)=(g,e); the established TU arithmetic-matroid support/concentration polynomial bound gives Lrho²<=Z(M)<=1. Zero rows may factor independently. More generally the same conclusion holds when nonexceptional row classes are independent loop or coloop direct-sum factors satisfying gamma+eta<=1. No unqualified claim is made for arbitrary good classes or for arbitrary minors of a 3-sum.

## Exact binary triangle-interface decomposition

Write E_i'=E(M_i)\T, r_i=rank(M_i), and let W be the two-dimensional F2 span of the common triangle T. Align binary representations of M_i so their copies of T agree, and realize the standard 3-sum on the external elements inside the pushout vector space
  V=V_1⊕_W V_2,   dim V=r_1+r_2-2.
For independent B_i⊆E_i', put H_i=span(B_i)∩W and deficiency d_i=r_i-|B_i|. A basis B=B_1∪B_2 of M has d_1+d_2=2 and H_1∩H_2={0}. There are precisely three cases:
1. (d_1,d_2)=(0,2): B_1 spans V_1, and B_2 avoids W. Its total weighted contribution is A_1 B_2^*, where A_i=Z(M_i\T), B_i^*=Z(M_i/T).
2. (d_1,d_2)=(2,0): contribution B_1^* A_2.
3. (d_1,d_2)=(1,1): both H_i are distinct one-dimensional subspaces of W. There are exactly three such lines, in canonical bijection with the three nonzero triangle vectors t∈T.

For each line t let C_i(t) be the total weight g^|B_i|e^(|E_i'|-|B_i|) of independent sets B_i of size r_i−1 with H_i=span(t). Since |B_i|=r_i−1, Grassmann's formula forces dim H_i>=1. The sets counted in C_i(t) have dim H_i exactly one, while those with H_i=W cannot extend to any 3-sum basis. Define
  D_i(t)=sum_(u∈T,u≠t) C_i(u).
A set B_i is a basis of the minor (M_i/t)\(T\{t}) precisely when |B_i|=r_i−1 and span(B_i) does **not** contain t. By the dimension constraint, its interface line is therefore some u≠t. Hence
  D_i(t)=Z((M_i/t)\(T\{t})).                          (2)
Every A_i, B_i^* and D_i(t) is a basis polynomial of a minor of M_i with precisely |E_i'|>=2 retained elements. The strong C-class invariant bounds all of them by s=g². Moreover sum_t D_i(t)=2sum_t C_i(t), hence sum_t C_i(t)<=3s/2.

Combining the three cases gives the exact 3-sum gluing identity
  Z(M)= A_1 B_2^*+B_1^* A_2
       +sum_(t∈T) C_1(t) D_2(t).                       (3)
Each endpoint term is <=s², while the last term is <=s sum_t C_1(t)<=3s²/2. Thus Z(M)<= (7/2)s²=(7/2)g^4<1, proving (1).

The [exact rational certificate](../sims/three_sum_one_layer50.py) verifies the numeric inequality and the interface identity on an explicit binary pushout of two K4 cycle matroids along a triangle. For each K4 side its three exterior spokes have A=g³, B*=3ge², C(t)=g²e each, giving
  Z(K4⊕_3K4)=12g^4e².
The independent six-spoke rank-four binary representation has exactly 12 bases, matching the formula.

## Scope and next obligation

The finite exact 3-sum bound is **not stable under a second 3-sum** because (7/2)g^4≈0.855>g²≈0.494. Nor does it establish Z<=1 for every minor of the one-layer 3-sum without a separate minor-closure argument, so arbitrary good-block conditioning is not automatic. Extending the triangle-interface vector norms or exploiting the structural minimum sizes in Seymour's regular-matroid 3-sum decomposition could close this gap. This theorem establishes a fresh all-exceptional matroid subclass beyond 1-/2-sum closure. The R10, graphic, cographic and arithmetic-matroid dependencies remain author-level; independent nonauthor review and external novelty assessment pending, no verified-original solution increment.
