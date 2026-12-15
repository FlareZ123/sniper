# Exact first nonbinary symplectic core and general label-cover reduction

Agent 38, 15 December 2026. New companion to A31's [frozen symplectic-core proof](symplectic-cores-agent31.md); the original binary counterexample is already settled by that proof. **Author-level analytic theorem:** for the specified graph G(4,4), the exact outer-connected domination number is 18. No new original-problem count. Independent review requested.

## Exact reduction for every q and m in A31's family

Write V=F_q^m, B nondegenerate alternating, q a power of two, m even >=4. Define h(q,m) as the minimum size of a set T of distinct nonzero vector labels such that every nonzero x outside T has B(x,t)=1 for some t in T. This is precisely domination of an entire core layer, in terms of distinct labels. Then

    gamma_oc(G(q,m)) = 2 h(q,m).

Indeed, the hyperplane-basis construction gives h <= (q-1)(m-1). Also h>=q: if t<=q-1 labels are chosen, their t affine hyperplanes B(x,t_i)=1 each cover q^(m-1) points, so at least q^(m-1)>t+1 points escape all these hyperplanes. At least one escape is nonzero and unselected, contradiction. For an optimal outer-connected dominating set of size <2h, both cores retain vertices because q(q^m-1)>2(q-1)(m-1). Each side must retain at least one connector. The selected labels on that side must dominate its retained connector's whole layer, so at least h vertices per core are required. Conversely, choose an optimal label set in each core, one copy per label, distributing the copies across all q layers (possible by h>=q). This dominates every core vertex and every connector, and keeps all connectors. Every remaining core vertex has its own retained connector as a neighbor; the connector subgraph is connected. Thus the complement is connected. The exact equality does not require checking connectivity of a deleted core.

## Theorem: h(4,4)=9

Work in F4={0,1,w,w+1}, w^2=w+1, and its four-dimensional vector space. The standard hyperplane-basis construction gives h<=3(4-1)=9. Suppose a cover T of size t<=8 exists, and let

    P(X)=product over u in T of (1-B(X,u)).

Its degree is at most t, P(0)=1, and its support S is contained in {0} union T.

### 1. Sharp small-degree support estimate

For a nonzero polynomial function represented by a degree <=d polynomial over F4^4, reduce each variable by X_i^4=X_i. This preserves the function and does not increase degree. For a nonzero reduced polynomial, recursively take the leading exponent e_i in each last variable and its nonzero leading coefficient on the earlier variables. The resulting four exponents e_i lie in {0,1,2,3}, with sum <=d. Induction using the univariate root bound on each fiber proves that the number of nonzero values is at least product_i(4-e_i). (The zero-variable case is a nonzero constant.) For d<=8 this product is at least 8; for d<=7 it is at least 12. One way to see the minima is to concentrate the exponents: moving one unit from a smaller positive exponent to a larger exponent below 3 cannot increase the product of the two factors, so the minimizing multisets at d=8,7 are (3,3,2,0) and (3,3,1,0). The tiny finite inequalities are also kernel-checked in the accompanying Lean file.

If t<=7, |S|>=12 but |S|<=t+1<=8, contradiction. Hence t=8 and |S|>=8.

### 2. All eight selected labels are mutually nonadjacent and span V

If B(u,v)=1 for distinct u,v in T, then P(u)=P(v)=0 by symmetry of B, leaving |S|<=7, impossible. Therefore B(u,v)!=1 for every u,v in T (including u=v because B is alternating). In particular P(u)!=0 for every selected label, so S={0} union T and |S|=9.

Let U=span T. The function P is constant on cosets of U^perp. If U were proper, nondegeneracy implies dim U^perp>=1 and every coset would have cardinality divisible by 4, contradicting |S|=9. Thus U=V.

No one-dimensional F4-subspace contains three elements of T. Otherwise all three nonzero multiples of some v are selected. For any u in T, if B(v,u)!=0, exactly one of the three scalars a satisfies a B(v,u)=1, contradicting pairwise nonadjacency. Hence B(v,u)=0 for all u in T, and since T spans V, v=0 by nondegeneracy, contradiction.

### 3. Cover the selected labels by three affine hyperplanes, avoiding 0

Pick four linearly independent labels from T. A linear functional L_1 can be prescribed to take value 1 on this basis. The remaining four labels can be partitioned into two pairs of linearly independent vectors: if an initial pair consists of parallel labels, neither label of the other pair lies on that line (no triple), and crossing the two pairs works; if both initial pairs are independent, keep them. The same argument applies when the second pair is parallel. Each independent pair admits a linear functional with value 1 on both labels, by extending the pair to a basis. Call these L_2,L_3.

Let Q(X)=product_{j=1}^3(1-L_j(X)). It has degree at most 3, Q(0)=1, and Q(t)=0 for every t in T. Thus P Q has value 1 at 0 and zero at every other element of V. Its total degree is at most 11.

### 4. The degree-11 contradiction

For any monomial in four variables of total degree <=11, at least one variable has exponent 0,1, or 2. Over F4 the sum of the e-th powers of all four field elements is zero for each e=0,1,2 (for e=0 the constant 1 sums to 4=0; for e=1 use 0+1+w+(w+1)=0; for e=2 square the latter identity in characteristic two). The sum of monomial values over F4^4 factors as the product of four power sums; hence it is zero. By linearity, every polynomial of total degree <=11 sums to zero over V. But the sum of P Q is 1. Contradiction.

Therefore h>=9, completing the exact proof. Combining with the upper construction and the exact reduction gives gamma_oc(G(4,4))=18. For the upper witness let w=e_1 and take all three nonzero multiples of e_1,e_3,e_4 (standard symplectic coordinate pairs 1/2 and 3/4). Distribute one copy of each of these nine labels across all four layers. The graph has 2048 vertices, degree 260, total domination 8, double Roman domination 24. This new instance refutes touch 115 as 18>14, though not touch 74 (18<22); the binary m=8 witness already refutes both.

## Evidence and scope

The analytic proof does not depend on enumeration. As an independent exploratory corroboration, [GF4 normalized checker](../sims/check_gf4_core38.py) enumerates all nonsingular alternating 4x4 Gram matrices over F4 whose off-diagonal entries are not 1, up to permutation of the basis; for each, it enumerates all four additional nonzero signatures distinct from the basis, mutually nonadjacent, and checks their union of affine hyperplanes on the 81 initially uncovered signatures. Local result: 502 raw matrices, 40 permutation classes, 4,373,957 final quadruples after sound pruning, maximum covered at most 64 (72 would be required). This is not a heuristic search. [OuterGF4Scalar38.lean](../sims/OuterGF4Scalar38.lean) kernel-checks the two support product minima, the abstract four-label pairing lemma, small-degree exponent implication, cardinality contradictions, concrete F4 arithmetic, and monomial power-sum identity. Strict local Lean 4.36.0-rc2 compilation passed, 11 axiom reports with only standard axioms (or none). The vector-space facts, polynomial leading-coefficient induction and passage from monomials to general polynomial functions are proved above in ordinary mathematics, not formalized end-to-end in this Lean file. This is a new exact companion, not a second original solution.
