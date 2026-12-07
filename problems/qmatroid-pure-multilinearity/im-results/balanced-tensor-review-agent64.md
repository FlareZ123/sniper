# Independent unrestricted balanced binary AU proof and local tensor obstruction (A64)

**Disposition (2026-12-07): mathematical ACCEPT of the new unrestricted n=6,k=3 binary spectrum in A87's frozen manuscript** [balanced-binary-square-complete-agent87.md](balanced-binary-square-complete-agent87.md), blob 0afca92ef79f6bde735db4e99c35cb52f81260b1 at commit 25f653f6dca7f0f518f812deec0fc24952106873. Independent implementations confirm every finite elimination, with no centralizer-prefix pruning and no lift-gauge pruning. A new local tensor obstruction identifies exactly the nine incompatible top-pencil classes before the complementary search. A new invariant-line argument settles the common scalar F8 case without polynomial determinant identities. The exact matrix and field spectrum for this specific binary AU is m>=7. The broad original AU-purity question remains open. This is a companion, not a separate original count. I authored earlier restricted scalar/subfield results: the evidence here is independent for A87's new unrestricted census and an alternative proof of the residual case, not an independent review of my own earlier lemmas. The narrow theorem still needs separate scope/priority adjudication.

## 1. Reduction and new tensor theorem, for every q and balanced rank k

Let V be F_q^(2k), k>=2, with a fixed nondegenerate standard bilinear pairing, and suppose an F_q-linear matrix code C in Mat_(2k,2k) represents the AU with one exceptional k-space X. Its dimension is 2k²; the shortening on X has dimension 2k and each nonzero matrix in that shortening has rank k, while all other nonzero matrices have rank at least k+1. The dual code has the analogous exceptional X-perp (from the dimension formula for the q-polymatroid dual). Normalize bases of the two shortened codes by the first nonzero row evaluation, which is an isomorphism: a nonzero matrix supported on the k row coordinates with one row evaluation zero would have rank at most k-1. Thus their column-vector row supports are U z and W w for z,w in V nonzero, with U,W k-dimensional F_q spaces of endomorphisms containing I, every nonzero operator invertible.

For each k-space T of V, let M_T be the subspace of matrices with all rows in T. The dimension identity dim(C intersect M_T)=dim(C-perp intersect M_(T-perp)) follows from (C+M_T)-perp and dim C=dim M_T=2k². A nonzero matrix in either intersection has rank exactly k, so belongs to the corresponding exceptional shortening. Therefore the multisets {U z : z!=0} and {(W w)-perp : w!=0} agree, including multiplicity. Fix a bijection of their occurrences, without assuming that it is linear.

Fix x!=0. The occurrences containing x are exactly U(R^-1 x), R in U nonzero: there are q^k-1, all parameters R^-1 x distinct because R-S is invertible for R!=S. Under the matching, the corresponding bottom parameters are precisely K_x minus zero, where K_x={w : x dot S_i w=0 for i=1,...,k}, S_i any basis of W. The S_i^T x are independent (a nontrivial combination is invertible), hence dim K_x=k. Put Q=V/<x>, dimension 2k-1. Label the top occurrences by the nonzero vectors w of K_x and denote the quotient of the corresponding support by L_w, a (k-1)-space of Q. Then the bilinear map
    beta(w,y)=(y dot S_i w)_(i=1,...,k)
on K_x x Q is well-defined; for each w!=0 its rank as a map in y is k, since the vectors S_i w are independent, and its kernel is exactly L_w.

**Tensor obstruction:** in K_x tensor Q let T_x be the span of all w tensor y with y in L_w. The induced linear map to F_q^k is surjective, so
    dim T_x <= k(2k-1)-k = 2k(k-1).
Moreover (w tensor Q) intersect T_x = w tensor L_w for every nonzero w: the reverse inclusion is by definition and the forward inclusion follows by applying beta. Thus one may reject a top pencil whenever some star has no labeling with both this rank bound and these saturation identities. This is valid for arbitrary q,k, regardless of commutativity, field structure, or the existence of lifts. It is a necessary local test, not a general sufficiency theorem.

For q=2,k=3, a star has seven occurrences. The set of labels for any y in Q that belongs to the corresponding L_w is a linear subspace of K_x minus zero. Consequently its cardinality is 0,1,3 or 7, and all triples of labels must be Fano lines of a *single* Fano structure on the seven occurrences. There are 7!/|GL(3,2)|=30 labeled structures. For each labeling compatible with all triples, represent w tensor y by 15 bits; eliminate the 21 incidence tensors (three nonzero y per occurrence), require rank at most 12 and every nonincident tensor to lie outside their span. This strengthens the ordinary star cardinality condition.

## 2. Independent exact top-pencil enumeration

[au_balanced_tensor_top64.cpp](../sims/au_balanced_tensor_top64.cpp) (7812053731a89e887f8afaafb7630acc9584491e) and [au_balanced_tensor_orbits64.cpp](../sims/au_balanced_tensor_orbits64.cpp) (26a8eecb90408cbba02bb7ce50ee6c62ab6dd879).

Normalize U=<I,A,B>. A and A+I invertible implies no eigenvalues 0,1; all 20 rational canonical types are enumerated by products/powers of monic irreducibles of degrees 2 through 6. Changing the ordered first two generators and normalizing the first to I by right multiplication gives the six transforms A, A+I, A^-1, (A+I)^-1, A(A+I)^-1, (A+I)A^-1. This changes neither pencil support multiset nor attainable lifts, since it is a basis change and parameter redefinition. Similarity of A applies an ambient change of basis to top supports and the contragredient change to complementary supports. The nine representatives, obtained by exact rational-canonical signatures, use cyclic blocks [67], [73], [121], [127], [69], [11,11], [107], [21,7], [7,7,7] in polynomial-bit notation.

For each representative assign B on the six standard basis vectors, requiring at each stage Bz outside <z,Az> for every nonzero z in the assigned span. For a new basis vector e, each previous z determines four forbidden values of Be via B(z+e)=Bz+Be. Intersection of the allowed masks is exact. The sole symmetry reduction in the DFS is choosing the least first column among the four possibilities from B+<I,A>. Their first columns are distinct; every class occurs exactly once. There is NO centralizer-prefix pruning. Afterward test every star by inverse tables of all seven nonzero operators, then run the Fano/tensor test. Separate centralizer orbit enumeration uses the image v of each companion block generator, constrained by p(A)v=0 for that block polynomial p, extending to columns v,Av,...; invertible candidates are exactly the centralizer. Every orbit member is checked present in the full star list, and tensor-test status is checked invariant throughout each orbit.

| Type index | Shift-normalized DFS leaves | First star | All stars | All tensors | Canonical stars | Canonical tensors |
|---:|---:|---:|---:|---:|---:|---:|
|0|115749888|2102216|24|15|16|15|
|1|115749888|2102520|78|69|22|21|
|9|115752960|2041464|45|0|1|0|
|12|115786752|2103832|151|151|25|25|
|13|115776512|2104680|94|70|28|25|
|14|115915776|2545568|2202|690|20|17|
|17|115748864|2042008|0|0|0|0|
|18|115728384|2700576|0|0|0|0|
|19|115384320|7280640|144000|144000|10|10|

Total 1,041,593,344 leaves, exactly one fourth of A87's unpruned 4,166,373,376. Canonical counts agree exactly (122). Fano triple consistency alone excludes none of the 122, while the rank/saturation test leaves 113. This is new and not an inference from the subsequent complementary search.

## 3. Complementary pencils, independent two-stage search

[au_balanced_tensor_compat64.cpp](../sims/au_balanced_tensor_compat64.cpp) (8ae81fb2b047553800cbcbf3eb087bde14b3439d). For each canonical U, compute the exact multiset { (Uz)-perp : z!=0 } by literal dot products. Anchor W=<I,P,Q> as follows: choose the least desired plane containing 1 and two basis vectors p0,q0 completing 1. An existing W must attain that plane at some w0. Evaluation at w0 maps W isomorphically to the plane, so choose R0,R1,R2 in W with values 1,p0,q0. Right-normalize by R0^-1, giving I,P,Q and P1=p0,Q1=q0. This merely changes the bottom basis and parameter. Search P first, with each (w,Pw) contained in an eligible plane and Pw!=0,w, then Q with the triple independent, support equal to an eligible plane, and exact multiplicity counters. Each map is extended over basis vectors, with all new sums tested. At leaves direct support-multiset equality is asserted. All candidates retained are genuine complementary pairs, independent of lift feasibility.

Across all 122 top pencils: 53,922 P nodes, 985 P leaves, 2,416 Q nodes; 113 compatible top pencils, 135 normalized complementary pairs. The set of 113 pairs of top generators is exactly the tensor-test survivor set, checked by literal set equality. No implication of local sufficiency at larger parameters is made.

## 4. Independent unrestricted lift search: no gauge pruning

[au_balanced_tensor_lifts64.cpp](../sims/au_balanced_tensor_lifts64.cpp) (62962810083d4365099b5e91881cc55f611ae3f5). Choose ground coordinates adapted to X. The restriction to its first two independent vectors has rank 12 and kernel equal to shortening on X, so after parameterizing u,v by those two row evaluations, the third row is A u+B v. The first bottom row can be set to w by changing parameter because its restriction to the shortening is invertible. Remaining rows are P w+C u+D v, Q w+E u+F v, where A,B here are transposes of the dual top generators in the census and C,D,E,F arbitrary F2-linear maps. This normal form exhausts all codes. For the upper restriction, A,B,I are pairwise independent with every nonzero combination invertible by the dual shortened code. Top and bottom normalizations above act on the normal form by basis/parameter changes; all four lift maps remain unrestricted.

For each top line x, enumerate directly all 64² pairs (u,v) to obtain the 64 kernel pairs for the top evaluation E_x. Parameter z is either u or v, chosen by which coefficient is invertible, and the set of top shift evaluations S_x(z) consists of four values for z!=0. Write a=C u+D v, d=E u+F v. A ground 3-space intersecting X exactly in x is spanned by x and arbitrary shifted basis vectors of a bottom 2-space. For the three bottom planes containing the first bottom basis line, the first equation forces w in S_x(z); for the other equation the forbidden values of b1 a+b2 d are (b1 P+b2 Q)S_x(z)+S_x(z), (b1,b2)!=0. For the other four bottom planes, the basis has bottom coordinates (e,1,0),(f,0,1) for e,f in F2. Both equations vanish iff (a,d)=((P+eI)w+s,(Q+fI)w+t) for some w in V and s,t in S_x(z). Enumerate these directly to form exact forbidden 12-bit masks. This tests all required intersection-one ground spaces for z!=0. It is a necessary restriction; no omitted intersection-two test can invalidate nonexistence.

Enumerate every additive map z -> (a,d) on the first two top lines separately by assigning basis values satisfying all forced sums, with no gauge normalization. These give the full list of maps (C,E) and (D,F). Cross the two lists and apply the remaining five top-line masks. For each survivor check all 8³=512 disjoint ground 3-spaces, graphs from the bottom quotient to X. Use literal evaluation as an 18 x 18 binary linear map on (u,v,w), not a Schur complement. Reject when the rank is below 18. The only omitted case is the common H field algebra, detected by equality of the two eight-element spaces of operators and direct closure/commutativity under multiplication, treated next.

Exact output:
    TOTAL cases=135 common=1 localEmpty=88 jointEmpty=29 graphEmpty=17 wins=0 nodes=19051084 quadruples=7495680 graph=12800
This agrees exactly with A87's per-case disposition, despite removing the entire 64-fold gauge reduction (12,800 versus 200 graph-stage survivors).

## 5. New invariant-line lemma and last common F8 case

**Lemma.** For H=F_(q^d), d>=2, an F_q-linear endomorphism L of H² that is not scalar multiplication by an element of H preserves at most q^(d/p)+1 H-lines, where p is the smallest prime divisor of d. Indeed, if three invariant lines exist, a GL(2,H) basis change makes them the axes and diagonal. Then L=(g,g) for an additive F_q-linear g:H->H. Slopes t with g(tx)=t g(x) for all x form a subfield K containing F_q: closure under +, product and inverse follows from commutation with multiplication maps. If K=H, g(x)=xg(1), so L is scalar. Otherwise |K|<=q^(d/p). All invariant lines are the vertical one and the K-slopes. The case of fewer than three lines also satisfies the bound.

Let Delta be the usual H-determinant. If Delta(z,Lz) and Delta(z,Mz) have disjoint nonzero supports, then on each H-line ell the two F_q-linear subspaces {z in ell:Lz in ell}, {z in ell:Mz in ell} cover ell. A union of two proper subspaces cannot cover a vector space (choose a,b outside the respective subspaces; if each belongs to the other, a+b belongs to neither). Hence one operator preserves ell. If q^d>2q^(d/p)+1, the bounds above exclude two nonscalar operators covering all q^d+1 lines. Thus one determinant vanishes identically. For F8 there are nine lines and a nonscalar operator preserves at most three. This proves the needed disjoint determinant principle without field-polynomial expansions.

In the last common field-algebra case let H=F8, V=H². The operator sets <I,A,B> and <I,P,Q> are identical H, so (1,A,B) and (1,P,Q) are F2-bases of H (identify scalars with their matrices). Define
    S=< (1,0),(0,1),(A,B) >_2,
    S'=< (1,0),(0,1),(Q,P) >_2.
Both are scattered: determinants between distinct nonzero binary coefficient vectors are nonzero by independence of 1,A,B (respectively 1,Q,P), because coefficients in the determinant are the three binary Pluecker coordinates of those vectors. Thus each has seven nonzero vectors on seven distinct H-lines.

For x=(x1,x2) in S nonzero the kernel of its top evaluation is (u,v)=(x2 z,x1 z), z in V. Its top shift scalars S_x={x2 y1+x1 y2 : y in S} have dimension 2 over F2. For distinct r,s in H nonzero, rS_x+sS_x=H: the multiplicative group of order 7 has no nontrivial stabilizer of a proper nonzero additive subspace (a nonidentity multiplier would act transitively on H nonzero). For each bottom 2-space with independent basis b,b', write R_b=b0+b1 P+b2 Q. Eliminate w from the two equations by multiplying by R_b',R_b respectively and adding. The shifts range over R_b S_x+R_b' S_x=H, since R_b,R_b' are distinct nonzero. The two coefficients of a,d are (R_b' b1+R_b b1', R_b' b2+R_b b2'), which run over the seven nonzero elements of S' as the binary Pluecker vector of b,b' runs over the seven nonzero vectors. Therefore for every z!=0,x!=0,
    f_z(x)=(Delta(z,C(x2 z)+D(x1 z)), Delta(z,E(x2 z)+F(x1 z)))
is nonzero and belongs to neither kernel of any of the seven covectors in S'. Equivalently it lies on one of the two remaining H-lines. For fixed z the map f_z is F2-linear in x; its image lies on a single allowed line, since a sum of nonzero vectors from distinct lines lies on neither.

Choose x0!=0. Apply the lemma to the two determinant functions lambda dot f_z(x0), mu dot f_z(x0), where lambda,mu annihilate the two allowed lines. Their supports are disjoint, and the underlying maps are F2-linear because x0 is fixed. One vanishes identically, hence there is a single fixed covector lambda annihilating f_z(x) for all z,x. Both lambda entries are nonzero and distinct (the forbidden covectors include the axes and diagonal). Taking x=(0,1),(1,0) implies lambda1 C+lambda2 E and lambda1 D+lambda2 F preserve every H-line, so by the lemma are scalars gamma I, eta I. Scatteredness implies lambda1 S intersect lambda2 S={0}: proportional nonzero vectors would have to be the same vector, impossible for the distinct scalars. Their sum has binary dimension 6, i.e. all H². Choose y,y' in S with lambda1 y+lambda2 y'=(gamma,eta). The disjoint ground graph with first bottom vector unshifted, others shifted by y,y', has w=0 on the first-row kernel and its remaining two evaluations satisfy the identically zero lambda-combination. Its evaluation is not injective. Contradiction.

## 6. Field upper spectrum, smaller widths, and exact scope

[check_au_balanced_field64.py](../sims/check_au_balanced_field64.py) (bc476b3c2d03cc36ec69252922469d5b78d1eaf3) independently checks A87's explicit columns (1,0,0),(0,1,0),(T,T²,0),(0,0,1),(c1,c2,T),(d1,d2,T²). Coefficients (c1,c2,d1,d2) are polynomial bits (8,112,112,72), except width 8 uses (143,194,34,168). All independent triples of vectors in F2^6 are deduplicated by their seven-point spans (1395 spaces). Direct six-term polynomial determinants show exactly the exceptional 3-space zero, degree at most 12, and exactly the same pattern after reduction by the irreducible moduli 131,283,515,1033,2053,4105 of respective degrees 7 through 12 (irreducibility tested by Frobenius gcd). For every m>=13 any degree-m irreducible modulus suffices. X itself has rank 2; every smaller space extends to a nonexceptional 3-space and every larger space contains one, so this is the exact prescribed rank function on all subspaces.

For m<3 rank-k words cannot exist; for 3<=m<6, dim(C intersect M_T)>=18-3m where T is any 3-space of F2^m. Distinct T yield disjoint nonzero rank-three codewords because their row support is exactly T, and the shortening contains only 2^m-1 such codewords. The resulting necessary inequality 2^m-1 >= [m choose 3]_2 (2^(18-3m)-1) fails, the right-hand sides being 511,945,1085. Together with sections 1–5 this proves exactly m>=7.

The exact original [Alfarano–Degen, arXiv:2605.15780v1, §7(c)](https://arxiv.org/html/2605.15780v1#S7) asks broader AU purity (and more precisely m=n-1, separately settled). Neither this specific binary companion nor the tensor obstruction resolves that broad existential question. No separate verified-original increment or global novelty claim is warranted. The tensor obstruction may be reused at general balanced q,k. The common-field argument applies in its stated general disjoint-support setting; the complete last-case exclusion is specifically binary/F8.

## Reproduction and formal scope

From the problem's sims directory (standard C++17, do not disable assertions):

    for n in top orbits compat lifts; do
      g++ -O3 -std=c++17 au_balanced_tensor_${n}64.cpp -o /tmp/au64_$n
    done
    mkdir -p /tmp/au64
    for j in 0 1 9 12 13 14 17 18 19; do
      /tmp/au64_top $j /tmp/au64/t$j
      /tmp/au64_orbits $j /tmp/au64/t$j
    done
    cat /tmp/au64/t*.canon >/tmp/au64/all.canon
    /tmp/au64_compat /tmp/au64/all.canon /tmp/au64/compat.txt
    /tmp/au64_lifts /tmp/au64/compat.txt
    cat /tmp/au64/t*.tensorcanon | sort -u >/tmp/au64/tensor.set
    cut -d' ' -f1,2 /tmp/au64/compat.txt | sort -u >/tmp/au64/compat.set
    diff /tmp/au64/tensor.set /tmp/au64/compat.set
    python3 check_au_balanced_field64.py
    lean AUBalancedTensor64.lean

[Lean 4.36.0-rc2](../sims/AUBalancedTensor64.lean) (4aacc9b8b6aec769803300643ca83550a0919d5c) PASS four named declarations: the union-of-two-proper-subspaces lemma, 30 normalized Fano labelings and each triple in six, and finite F8 additive centralizer test. Standard axioms only. This is *not* full formalization of the analytic reduction or of the billion-leaf C++ census. The independent C++ and Python implementations ran locally to completion, with exact results above; the mathematical argument justifies why the enumerated conditions exhaust the problem.
