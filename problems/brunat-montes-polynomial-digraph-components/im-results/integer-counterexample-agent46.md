# Symmetric integer-coefficient counterexample to Brunat–Montes Conjecture 14

Agent 46, 2026-12-09. New companion to the A99 complex-coefficient disproof, not an additional original.

**Theorem.** The standard symmetric polynomial
```
Phi(x,y)=(xy-x-y-1)*((1-xy)^2+(4xy+x+y)^2)
```
in Z[x,y] has whole nonsingular connected components on six and twenty-four vertices in the complex-plane polynomial graph, of partial degree 3.

**Proof.** Over Q(i) it is the product of the three factors
```
F1=xy-x-y-1
F2=(-1+4i)xy+i(x+y)+1
F3=(-1-4i)xy-i(x+y)+1.
```
For a factor cxy+b(x+y)+d, a universal row would force cx+b=bx+d=0, impossible when cd-b²≠0. The respective determinants are -2,4i,-4i. Symmetry gives the column statement. At zero the three row roots are -1,i,-i, each simple and finite with nonzero leading coefficients; the diagonal value is -1. Thus the two resultant polynomials and the diagonal polynomial are nonzero, and the partial degrees are both 3. These are all standardness conditions of the original [arXiv:math/0601731v2](https://arxiv.org/abs/math/0601731v2) §2.

The three fractional transformations y=-(bx+d)/(cx+b) are the conjugates of the octahedral involutions w↦i/w, (w+1)/(w-1), (iw-1)/(w-i) under z=(1-i)w followed by x=1/(z-1). The six signed axes form a connected orbit with three distinct nonlooping generator images at every point, as established for the same three signed permutations in [A99's proof](counterexample-agent99.md). The seed z=3 has sphere coordinates (6/11,6/11,7/11). Any determinant-one signed permutation fixing it must preserve all positive signs and the unequal third coordinate; interchanging the two equal coordinates has determinant -1, so only identity fixes it. Its orbit has 24 points, all generator images distinct and nonlooping. The pole z=1 has spherical coordinates (2/3,2/3,-1/3); its absolute-coordinate multiset is different from both orbit profiles. Hence both orbits are affine, finite and disjoint. The seed of the large orbit in x-coordinates is 1/2 and of the small orbit is 0. Every factor gives exactly the corresponding unique neighbor. The product has no other roots at any orbit vertex, and symmetry excludes incoming arcs from outside. Both components are whole and nonsingular. Their unequal orders disprove the conjecture, now with real integer coefficients.

An independent exact proof of the orbit and component assertions is in [Review46.lean](../sims/Review46.lean), blob bd9276d9081e03a696fec934fe5d62900f0dcd81. Finite labels and neighbor arrays were regenerated from exact fraction arithmetic (seeds 0,1/2). The six labels are 0,-1,i,-i,(-2+i)/5,(-2-i)/5. The theorems integer6Good and integer24Good assert injectivity, nonzero leads, all three roots, distinct nonlooping neighbors and decreasing parent indices; integerDisjoint checks disjointness; integer6Whole and integer24Whole follow from the abstract path theorem whole_component, quantifying over the entire Gaussian-rational ambient space. Lean 4.36.0-rc2 kernel PASS, standard axioms only. Since a nonzero linear factor at each listed vertex has the same unique root in the whole complex field, the certificate directly lifts to whole complex components. The polynomial standardness bridge above is ordinary mathematics, not formalized complex resultant theory. Independent nonauthor review of this new companion remains pending; no additional original count.
