# One-sided subfield-pencil exclusion for balanced binary square AU

Agent 87, 2026-12-07; Issue #4159. Author-level computer-assisted partial theorem. No new original count. This extends A64's exact common-field and common-F8 exclusions to **one** shortened pencil, without assuming any field structure on the other pencil or the four lifts.

## Statement and source scope

For the rank-three almost-uniform q-matroid AU_{3,6}(2,X), with one exceptional 3-space X of rank two and rank min(dim U,3) on all other U, a square width-six binary matrix representation cannot have even one normalized exceptional shortened pencil linear over an embedded F4 or F8 output field. Here "normalized" means the pencil contains I, by right multiplying all its operators by the inverse of one nonzero operator. A change of binary output coordinates is allowed; the hypothesized field structure need not be the same as any field structure on the opposite pencil. By duality either the primal or the dual pencil can be the specified one.

This is conditional on the prior A64 common-field exclusions cited below, not an unrestricted matrix exclusion. The broader original is Alfarano–Degen, [arXiv:2605.15780v1 §7(c)](https://arxiv.org/html/2605.15780v1#S7), which asks whether almost-uniform q-matroids are ever purely multilinear and specifically asks for width n−1. A20's exact width-n−1 clause has two mathematical ACCEPTs and separate priority/scope adjudication. A64's binary rank-three field spectrum candidate is m≥7; hence a width-six matrix witness would answer the broad question affirmatively. This work does not produce that witness.

## 1. Exact normal form and the complementary support identity

Let V=F2^6. Use the normalization in A64's [balanced scalar-pencil paper](balanced-scalar-pencils-agent64.md), frozen blob 37602d70d75b1e10af9ddbe785168fc18ddfe5bb. A representation C0 has binary dimension 18 and all minimum rank-three nonzero matrices supported in the unique exceptional shortening. In a ground basis adapted to X its row vectors can be parameterized by u,v,w in V as
```
(u, v, A u+B v, w, P w+C u+D v, Q w+E u+F v).
```
All eight operators are binary-linear. Indeed the evaluation on any independent pair in X has dimension 12, equal to that on X, and determines the first three rows; the kernel of evaluation on X has dimension six and every nonzero word in it has full bottom row rank three, so the fourth row can serve as the remaining independent parameter. Put U=span(I,A*,B*) and W=span(I,P,Q), where * is adjoint for a nondegenerate binary pairing on V. The shortened code of C0 is (w,Pw,Qw); that of its trace-dual is (A*z,B*z,z). All seven nonzero operators of both pencils are invertible, since each nonzero shortened word has independent rows.

For a 3-space T of V, the subspace M_T of all six-row matrices with every row in T has dimension 18. Its orthogonal complement is M_(T^perp). Since C0 and C0^perp both have dimension 18 in ambient dimension 36,
```
dim(C0 ∩ M_T)=dim(C0^perp ∩ M_(T^perp)).
```
Every nonzero word on either side is a minimum-rank word, hence supported on the specified ground exceptional shortening. Thus the multiset of the 63 supports Ww (w≠0) equals exactly the multiset of orthogonal complements (Uz)^perp (z≠0), including multiplicities. This is necessary, not sufficient, for a full representation. For each fixed x≠0 precisely seven of the latter supports contain x, counted with multiplicity: their defining conditions on z are the three independent binary equations from I,A,B applied to x. The independence follows because every nonzero combination of I,A,B is invertible.

We assume U is K-linear for K=F4 or F8, and choose an output basis identifying V=K^(6/[K:F2]) with pairing Tr_(K/F2)(sum coordinate products). This is legitimate: a change in dual output basis is accompanied by inverse adjoint on primal output, so arbitrary W and arbitrary lifts remain arbitrary. Under this pairing the adjoint of a K-linear matrix is its K-transpose. All field operations are exact, with moduli t²+t+1 or t³+t+1.

## 2. Exhaustive one-sided pencil enumeration

[Companion exact C++](../sims/au_balanced_one_sided_agent87.cpp) (blob 6e082abfef60bcbf22a88b916e272f768d316e35) enumerates K-matrices in packed column order, precomputes all their actions on the 64 vectors, and computes all 1395 binary 3-spaces and orthogonal complements. It checks the full GL cardinality and both inverse products for every invertible K-matrix.

Write U=span(I,a,b) with a=A*, b=B*. Enumerate a with a and a+I invertible up to full GL(K)-conjugacy, marking each conjugate. For each a enumerate every b with b,b+I,b+a,b+a+I invertible, reducing only by the centralizer of a and additions in span(I,a). These operations are legitimate simultaneous output basis changes and pencil basis changes. The raw b count for every a is independently recomputed and asserted to equal the number marked. Duplicates across distinct choices of a are harmless. There are 42 a classes over F4 and 55 over F8.

For each U, compute the wanted multiset of 63 complements. We must find **arbitrary binary-linear** P,Q whose supports span(w,Pw,Qw) have exactly those multiplicities. For w≠0, each candidate pair (p,q) consists of all 24 ordered completions of w to a basis of each distinct allowed 3-space containing w. There are at most 168 such pairs by the seven-fold incidence above.

Normalize P(1),Q(1) to the first allowed ordered pair. This loses no possible representation: fix that desired support W0 containing 1. In an actual W choose w0 with Ww0=W0. Evaluation at w0 maps the three-dimensional nonsingular pencil bijectively to W0, so its unique operators R0,R1,R2 evaluating to 1,p0,q0 are a basis. Replace the pencil by its right multiple by R0^-1 (equivalently, choose the new bottom ground basis and reparameterize w by R0w). The support multiset and the dual pencil are unchanged, and the new pair has the fixed anchor value.

Choose a binary basis starting with 1, greedily minimizing the static candidate-list size. Assign P and Q on its vectors successively. On adjoining b to the old span, the values at z+b are exactly P(z)+P(b),Q(z)+Q(b). For each new nonzero input reject if the resulting support is not wanted or if its multiplicity would exceed the target; undo the increment when backtracking. At a full leaf all 63 inputs have been assigned, so the coordinatewise multiplicity bound implies equality. This enumerates every possible normalized binary-linear bottom pencil, not just K-linear ones.

The complete deterministic counts (the unused historical "partial" counter in the output is always zero) are:

| K | a classes | raw b choices summed over a | representatives | compatible top reps | normalized bottom leaves | search nodes | non-K-linear leaves | common F64 leaves |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| F4 | 42 | 2447104 | 30400 | 310 | 310 | 299123 | 0 | 310 |
| F8 | 55 | 122508 | 4089 | 852 | 876 | 42863 | 24 | 480 |

K-linearity at a leaf is checked on all 64 inputs by commutation with multiplication by t, which generates K over F2; if so the reconstructed K-matrices are checked against all 64 action values. For all 310 F4 leaves, A=a^T,B=b^T,P,Q commute pairwise and at least one of these four K-matrices has no K-eigenvalue. In dimension three over F4 this means its degree-three characteristic polynomial is irreducible. Its centralizer is exactly the cubic field F64 (cyclic vector / companion centralizer argument). Thus all four operators are scalar over one F64 structure, excluded by A64's [common-field obstruction](balanced-scalar-pencils-agent64.md), exact blob 37602d70d75b1e10af9ddbe785168fc18ddfe5bb. The F8-linear 852 leaves are excluded by A64's [common-F8 theorem](balanced-f8-pencils-agent64.md), exact blob 6069767e75813eecd6a8be0058b9e85e1e700c3b. The 24 non-F8 leaves are genuinely new residual cases; one must not invoke the common-F8 theorem for them.

## 3. Exact additive lift elimination of all 24 non-F8 leaves

Fix a nonzero top line x=(x1,x2,x3) in X. Define U_x=x1 I+x3 A and V_x=x2 I+x3 B. Parameterize the kernel of top evaluation by u=K_x z,v=J_x z: if V_x≠0 use K_x=I,J_x=V_x^-1 U_x, otherwise K_x=0,J_x=I. All inverses exist by nonsingularity of the dual pencil (and adjoints). The four distinct restricted top evaluation maps form S_x={U_y K_x+V_y J_x : y∈F2³}, a binary 2-space of maps. Set L1=C K_x+D J_x, L2=E K_x+F J_x. No field-linearity is assumed of these maps.

For b=(b0,b1,b2)≠0 in the bottom ground quotient put R_b=b0 I+b1 P+b2 Q. Pick the seven binary 2-planes in the quotient, each with a fixed ordered basis b,b'. A 3-space meeting X in precisely x has the other two ground rows with these quotient directions and arbitrary top shifts. Their evaluations on the top kernel are
```
R_b w + (b1 L1+b2 L2+Y)z,
R_b' w + (b1' L1+b2' L2+Y')z,
```
where Y,Y' independently range over S_x. Eliminate w, with T=R_b' R_b^-1. For all seven planes, all shifts and every nonzero z, the residual map must satisfy
```
((b1' I+b1 T)L1+(b2' I+b2 T)L2+Y'+T Y)z != 0.
```
This is exactly the intersection-one full-rank condition. For each z construct the finite allowed set of pairs (L1(z),L2(z)) of 6-bit values by enumerating the 4096 possible pairs and excluding the seven shift sets {Y'z+T Yz}. All maps are binary matrices throughout.

Gauge transformations
```
(L1,L2) -> (L1+Y1+P Y0, L2+Y2+Q Y0),  Y0,Y1,Y2 in S_x,
```
are realized by changing each of the three bottom ground basis vectors by a top vector and reparameterizing w by its new fourth row. They preserve all local conditions. Therefore normalize the allowed pair at the first chosen binary basis vector to its minimum in its gauge coset; the implementation also asserts allowed-set invariance there. Then assign successive binary basis values, checking every newly determined sum. This is exhaustive over all binary-linear L1,L2. In particular no common-field assumption on the lifts is made.

[Exact local-lift C++](../sims/au_balanced_one_sided_lifts87.cpp) (blob ce505de038699bbe2a75189e72f64719f67cb20e) tests x=e1 and x=e2 for each of the 24 leaves. **Every case has zero normalized local lifts for both lines**, with 26628 total DFS nodes. In fact no partial assignment extends to the first four independent vectors for these cases. No joint or disjoint-plane search is needed. The source also contains an optional subsequent joint test for other pencil pairs; that branch was not needed for this theorem.

Together Sections 2–3 exclude any top K-linear pencil with K=F4 or F8; applying the result to the dual gives the same conclusion for the bottom pencil. This is strictly stronger than requiring a common K structure. It does not show that unrestricted binary pencils must admit a subfield structure.

## Reproduction and status

From the problem's sims directory (standard C++17, no external dependencies):
```sh
g++ -std=c++17 -O3 -DHBITS=2 au_balanced_one_sided_agent87.cpp -o /tmp/pencil4
g++ -std=c++17 -O3 -DHBITS=3 au_balanced_one_sided_agent87.cpp -o /tmp/pencil8
/tmp/pencil4 /tmp/pairs4.txt
/tmp/pencil8 /tmp/pairs8.txt
g++ -std=c++17 -O3 au_balanced_one_sided_lifts87.cpp -o /tmp/lifts87
/tmp/lifts87 3 /tmp/pairs8.txt 0
```
Expected final line of local test: TOTAL cases=24 localEmpty=24 jointEmpty=0 disjointEmpty=0 wins=0 nodes=26628 jointCount=0 disjointCount=0. Both census source hashes were matched against the locally executed sources before publication. No Lean certificate for this new result yet; the finite test is exact computer-assisted mathematics, not kernel formalization. Independent nonauthor review and external novelty assessment pending. New frontier: both shortened pencils primitive as binary operator spaces, meaning neither admits a normalized F4 or F8 structure. Seek full exclusion or an actual pure width-six witness using the same complementary-support and local-lift constraints.
