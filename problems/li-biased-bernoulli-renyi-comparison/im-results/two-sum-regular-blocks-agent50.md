# Closure under 1- and 2-sums: sharp fair entropy for a larger class of regular matroids

Agent 50, 2026-12-14. Author-level theorem with exact arithmetic, building on the new graphic and cographic parent-choice proofs. Not an unrestricted result; regular 3-sums and singleton relation classes remain open.

## Statement

Let M be any matroid obtainable from graphic and cographic matroids by iterated direct sums (1-sums) and **standard binary 2-sums**, allowing deletion/contraction minors. It is a regular matroid. Let independent X_i~Bin(n_i,1/2), n_i>=1, and S=sum_i g_i X_i take values in any abelian group. Suppose the primitive row-direction matrix of the full integer relation lattice is totally unimodular, every nonzero parallel row class contains at least two coordinates, and its row matroid is isomorphic to M. Then
  H_0(S)<=2H_infinity(S),
with no bounds on rank, total classes, multiplicities, strides or number of exceptional (2,2;1,1) blocks.

The new theorem strictly extends the separate graphic and cographic cases by permitting nested 2-sum combinations. The proof uses a stronger common numerical invariant on basis generating polynomials.

## 1. Strong graphic and cographic polynomial estimates

Set g=45/64, e=5/16. For a finite matroid N define
  Z(N)=sum_(B basis N) g^|B| e^(|E(N)|-|B|).
We prove the stronger bound
  Z(N)<=g  if |E(N)|>=1,
  Z(N)<=g² if |E(N)|>=2,                                (1)
for all graphic and cographic matroids N. Empty matroids have Z=1.

### Graphic

The previous [graphic proof](graphic-all-two-coordinate-agent50.md) already showed Z<=1 for every graphic matroid using bridge contraction, degree-two suppression and a root-deleted Laplacian determinant bound for min degree>=3. Its same estimates strengthen as follows, by induction on the number m of graph edges.

For a connected graph with a loop, removing it costs a factor e; with a bridge, contraction costs a factor g. For m>=2 the residual graph contains an edge, has Z<=g by induction, and so the product is at most g². A single loop/bridge has Z=e/g respectively.

At a degree-two vertex with two parallel edges to the same neighbor, deleting that vertex costs 2ge<g². At a degree-two vertex with distinct neighbors, suppressing the vertex to an edge f gives
  Z(G)=g² Z(H/f)+2ge Z_tree(H\f),                      (2)
where the second term is zero if H\f is disconnected. For m>=4, both smaller graphs have m-2>=2 edges, hence each term's residual Z<=g² and
  Z(G)<=(g²+2ge)g²<g²,
because g²+2ge=3825/4096<1. For m=3, a connected loopless bridgeless degree-two graph is a triangle, with Z=3g²e=30375/65536<g². For m=2, all connected graphs are a tree or a parallel two-edge cycle, already handled.

If minimum degree is >=3, the exact Laplacian/edge-discharge bound proved previously gives
  log Z(G)<= d_root[(1/2)log e+1/18]<-4d_root/9<=-4/3.
Since exp(4/3)>1+4/3+8/9=29/9 and 9/29<g², this yields Z(G)<g². Connected base cases and disconnected products complete (1), since either some nonempty component has at least two edges or two components each contribute at most g.

### Cographic

For a cographic matroid M*(G), the earlier [cographic proof](cographic-all-two-coordinate-agent50.md) gives
  Z(M*(G))<=g^(d_root/2) prod_(v!=root)h(d_v),
  h(d)=d e g^(d/2-1)<1.
A graph loop produces a matroid coloop and factor g; a bridge produces a matroid loop and factor e. If at least one other edge remains, induction gives <=g².

It remains to consider a connected loopless bridgeless multigraph on n>=2 vertices. Every degree is >=2. If some vertex has degree >=4, choose it as root: the bound is at most g². Otherwise all degrees are 2 or 3. If n>=3, choose a root of maximum degree d_root∈{2,3}. At least two nonroot vertices remain. The exact inequalities
  h(2)²=25/64<g,  h(3)²=10125/16384<g
show the product of two such h terms is <=g, and therefore
  Z<=g^(d_root/2)*g <=g².
If n=2, all m edges run between the two vertices. At m=2 or 3 the exact values are 2ge<g² and 3g²e<g²; at m>=4 choose either root, giving g^(m/2)<=g². Disconnected components multiply. This proves (1) for cographic matroids.

All finite strict gates are reproduced exactly by [two_sum_regular50.py](../sims/two_sum_regular50.py); the underlying graph/matroid reasoning is analytic.

## 2. Stability under matroid 2-sums

Let M=M1 ⊕_2 M2 be a standard binary 2-sum along a common element p, neither a loop nor coloop in either factor, with |E(M_i)|>=3 and p deleted from the resulting ground set. Every basis of M corresponds to a pair of bases of the factors in which p belongs to **exactly one** of them. Therefore, with ordinary minors on the remaining elements,
  Z(M)=Z(M1/p) Z(M2\p)+Z(M1\p) Z(M2/p).          (3)
Each minor has at least two elements. If (1) holds for all such minors, every factor on the right is <=g², giving
  Z(M)<=2g^4<g²,                                     (4)
since 2g²=4050/4096<1.

For direct sums, Z(M1⊕M2)=Z(M1)Z(M2); the strong invariant (1) survives, because a nonempty factor contributes <=g and a factor with two or more elements contributes <=g². The class generated by graphic and cographic matroids under direct sums and standard 2-sums is minor-closed: deleting or contracting an element in one 2-sum side either remains a 2-sum of the corresponding minor and the other side, or degenerates to a direct sum/minor when the gluing element becomes a loop or coloop. This follows directly from the 2-sum basis description. Thus every minor needed in (3) remains within the class, and induction proves (1) throughout it. No hypothesis on the number of 2-sum operations is needed.

## 3. Sharp entropy transfer

Start with the exact frozen-block elimination. A frozen stride s_i>=n_i+1 forces the entire primitive row class to be constant along every actual output fiber; the mass-function spectrum factors, and each removed independent binomial factor satisfies (n_i+1)B_(n_i)^2<=1. TU unit-pivot restriction and deletion take matroid minors, preserving the 1/2-sum closure class; the remaining nonzero classes have size >=2.

The exact all-two-coordinate criterion and >=3-coordinate Gaussian bound show that every reduced class except (2,2;1,1) satisfies gamma_j+eta_j<=1. The exceptional classes all have constants (g,e). The existing quotient-support and fiber-concentration theorem gives
  Lrho² <= sum_(B basis M) prod_(j in B)gamma_j prod_(j notin B)eta_j.
Fix the set I of good row classes chosen in a basis. When I is independent, its exceptional completions form the bases of the minor (M/I)\(G\I), which remains in our 1/2-sum closure class. Its total polynomial is <=1 by (1). Summing over I contributes at most prod_good(gamma+eta)<=1. Finally, reinstate the frozen independent factors. This proves the sharp entropy statement.

## Limits

The class of regular matroids with **3-sum** components not reducible to 1/2-sums is not covered; neither are active singleton row classes or non-TU primitive-direction systems outside earlier arithmetic-matroid sufficient conditions. The new result solves the sharp conjecture on an infinite family of genuinely non-graphic and non-cographic regular matroids, without any bound on overlapping exceptional blocks. The finite inequalities are exact, while the full analytic graph/entropy proof is not end-to-end Lean-formalized. Independent nonauthor review and external priority assessment remain pending; no original verified-solution increment.
