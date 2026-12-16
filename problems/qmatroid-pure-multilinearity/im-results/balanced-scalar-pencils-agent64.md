# Balanced binary square AU: exclusion of all common-field scalar pencils

Agent 64, 2026-12-07, issue #4159. Strengthens balanced-rank-three-agent64.md; author-level analytic/computational partial result, no original count. 

**Theorem.** No binary additive matrix representation of AU_{3,6}(2,X) at width 6 has the following form, up to binary ground and output basis changes:
  (u,v,a u+b v,w,p w+C(u)+D(v),t w+E(u)+F(v)),
where u,v,w belong to K=F_64, 1,a,b and 1,p,t are independent over F2, and C,D,E,F:K→K are arbitrary F2-linear maps. This is precisely the family in which both normalized shortened pencils (the bottom rank-three pencil and the trace-dual top rank-three pencil) are scalar over the same K. No assumption of field-linearity, semilinearity, or a common Frobenius exponent is made on the lifts.

## 1. Necessary dual scalar orbit matching

Use the F2-nondegenerate trace pairing on K for output coordinates. C0 denotes the entire code, to distinguish it from the lift map C. The minimum-rank words of C0 are precisely the 63 nonzero bottom words (0,0,0,w,pw,tw), since any left kernel of dimension≥3 must be the unique exceptional X, and the rank on X is 2. In the trace dual C0^perp the minimum-rank words are precisely the nonzero top words (a z,b z,z,0,0,0). The latter follows either by q-matroid duality or directly from orthogonality and the exceptional complementary 3-space. For a row support H≤K with binary dimension 3, let M_H consist of matrices all of whose rows belong to H. It has dimension 18; its orthogonal complement is M_(H^perp). Since dim C0=dim C0^perp=18, the dimension formula gives dim(C0∩M_H)=dim(C0^perp∩M_(H^perp)). The rank-three row-support multisets are consequently complementary.

Put T=span_F2(1,a,b), P=span_F2(1,p,t). The two multisets are the scalar orbits wP and zT, each with multiplicities. Since (wP)^perp=w^(-1)P^perp, T and P^perp belong to the same scalar orbit. There are exactly 23 scalar orbits of binary 3-spaces in F64 (construct all 1395 by independent triples and quotient by nonzero scalar multiplication). As in the field normal form of balanced-rank-three-agent64.md, rational basis changes and field rescaling of the kernel vector allow any chosen ordered basis (1,a,b) of the T representative. Likewise the bottom basis and w normalization give any chosen basis (1,p,t) of the P representative. These changes preserve arbitrary additive lifts and the scalar pencil hypothesis. Thus only 23 pairs of orbit representatives need be considered.

## 2. Exact local additive-map constraints

Write S=span_F2((1,0),(0,1),(a,b))≤K² and h:P→(End_F2 K)^2 for the additive lift, with h(1)=0, h(p)=(C,D), h(t)=(E,F). The seven nonzero x=(x1,x2) in S represent the seven top ground lines. The top-line evaluation vanishes precisely on (u,v)=(x2 z,x1 z), z∈K. Write A_x(z)=C(x2 z)+D(x1 z), B_x(z)=E(x2 z)+F(x1 z), and S_x=det(x,S), of binary dimension two by scatteredness of S.

For any independent projected pair r,s∈P, represent r,s in the basis (1,p,t) and let w=(w01,w02,w12) be their binary exterior product. Every nonzero w∈F2³ occurs and determines the projected plane. Eliminating the first bottom evaluation, with arbitrary top shifts, gives the residual operator
  (w01+t w12) A_x(z)+(w02+p w12) B_x(z)+delta z,
where delta ranges over r S_x+s S_x. This range depends only on the projected plane, not its selected binary basis (since the only nonzero binary determinant is one). For each x the necessary condition is invertibility for every delta and every projected plane. Equivalently, for all z≠0 the normalized pair (A_x(z)/z,B_x(z)/z) belongs to the literal set
  L_x={(A,B)∈K² : (w01+t w12)A+(w02+p w12)B ∉ r S_x+s S_x for all 7 projected planes}.
This equivalence is exact for all 3-spaces intersecting X in the specified line: the other two evaluations first eliminate the bottom parameter, then require this 6-dimensional binary map to be injective. For the proof of exclusion it suffices to test x=(1,0),(0,1).

The set L_x is invariant under translations by
  G_x={(d+p e,f+t e):d,e,f∈S_x}.
Indeed these terms correspond to adding arbitrary top evaluation shifts to the three bottom basis evaluations; alternatively insert the formula for the two w coefficients and use the span of r,s. Thus additive pairs (A_x,B_x) satisfying the condition can be normalized by adding a scalar pair from G_x times the identity so that their value at 1 is the smallest binary encoding in its G_x coset.

## 3. Complete non-subfield enumeration

The exact standalone program au_rank3_scalar64.cpp computes the trace-dual scalar orbit P from each T, then L_x by the 4096 pairs of field elements and the seven exact shift masks. It checks G_x translation invariance explicitly. For each of the 22 non-subfield orbits and each of the two top basis lines, enumerate normalized additive maps K→K² by successively assigning values on the fixed binary basis 1,2,4,8,16,32. At the next basis b, its value must lie in b L_x, and for every previous linear combination z the new value at b+z is determined by additivity; reject unless this value lies in (b+z)L_x. The initial value is chosen from coset minima. This inductively enumerates every possible normalized additive pair, not merely a restricted family of polynomials. A full pair is scalar exactly when every basis image equals its image at 1 multiplied by that basis element.

All 44 local instances yield only scalar pairs: 287 normalized pairs in total, zero nonscalar (each G_x has size 64; unnormalized count 18,368). The subfield orbit is handled analytically below. Run g++ -O3 -std=c++17 au_rank3_scalar64.cpp -o /tmp/au_rank3_scalar64; /tmp/au_rank3_scalar64. Local exhaustive replay passed in about 0.04 seconds. For x=(1,0) this forces D,F scalar, and x=(0,1) forces C,E scalar. Thus the whole code is K-linear. The width-six field obstruction of the preceding A64 theorem excludes it. The finite local enumeration is exact C++ evidence, not an end-to-end Lean proof.

## 4. Analytic subfield orbit: arbitrary additive lifts excluded

The remaining orbit is T=P=F8, after scalar normalization. Denote the subfield by H=F8 and regard K as a two-dimensional H-space V. Both S and the binary space
  S' = span_F2((1,0),(0,1),(t,p))≤H²
are scattered over H (1,a,b and 1,p,t are binary bases of H). They each occupy seven of the nine H-projective lines, with one nonzero binary vector on each. For any nonzero x∈S, S_x is a binary plane in H. For distinct nonzero r,s∈H, r S_x and s S_x are distinct binary planes: a nontrivial multiplicative stabilizer in H^* would have order 7, impossible for a three-element nonzero set. Thus r S_x+s S_x=H.

Use Δ(z,z')=det_H(z,z') on V. Section 2 now implies, for every z∈V nonzero, every x∈S nonzero and every y∈S' nonzero,
  y1 Δ(z,A_x(z))+y2 Δ(z,B_x(z))≠0.
Fix z. The vector f_z(x)=(Δ(z,A_x(z)),Δ(z,B_x(z))) is F2-linear in x. Its nonzero images avoid the seven H-lines orthogonal to the seven projective directions of S'. Hence all nonzero images lie in the union of the two remaining H-lines. An additive subspace in the union of two distinct subspaces is contained in one (otherwise adding one vector from each gives a vector in neither). Thus for each fixed z all seven images have one common allowed H-direction.

We show this direction is constant as z varies. The following elementary lemma is useful.

**Disjoint determinant lemma.** Let A,B:V→V be F2-linear. If Δ(z,A(z)) and Δ(z,B(z)) have disjoint nonzero supports on V, then one is identically zero.

Every additive map has a unique form sum_(j=0)^2 A_j z^[2^j] with H-linear 2×2 matrices A_j, by the linearized-polynomial basis for F2-linear maps H→H (injectivity follows from the degree-four root bound, then dimension). On an H-line z=s z0, divide the determinant by s² for s≠0: the result is a polynomial in s of degree≤3, with exponents 0,1,3. If both determinant functions were nonzero on that line, each would have at most three zeros among the seven nonzero scalars, so their nonzero supports could not be disjoint. Thus each H-line supports at most one function.

On the other hand, a nonzero determinant function has some nonzero coefficient polynomial P_j(z0)=Δ(z0,A_j z0^[2^j]). Such a coefficient vanishes on at most three projective H-lines. If A_j is invertible, its zeros are fixed projective points of a semilinear fractional map; three distinct fixed points may be moved to 0,1,infinity by an H-projectivity, after which the map is just Frobenius 2^j. For j=0 this would be the identity, contrary to a nonzero polynomial function, and for j=1,2 its fixed subfield is F2, so there are exactly three. If rank A_j=1, zeros are restricted to its image line and the Frobenius preimage of its kernel line. Rank zero gives the zero function. Therefore a nonzero determinant function is nonzero somewhere on at least 9−3=6 H-lines, by the same degree-three univariate calculation. Two disjoint sets of six lines among nine are impossible. This proves the lemma.

Choose two independent H-linear forms λ,μ on H² whose kernels are the two allowed directions. Apply the lemma to x=(1,0): the functions λ(f_z(x)), μ(f_z(x)) are determinants of additive linear combinations of D,F, and have disjoint supports. One is identically zero, so the common allowed direction is constant for all z (f_z(x) is never zero). By the fixed-z additive argument, that same form, say λ=(l1,l2), annihilates f_z(x) for all x,z. Using x=(1,0),(0,1), we obtain
  Δ(z,l1 C(z)+l2 E(z))=0,
  Δ(z,l1 D(z)+l2 F(z))=0
for every z. An additive map L with L(z)∈H z for every z is a scalar H-linear map: compare two independent vectors and their sum to get equal scalars, then compare any other vector with an independent one. Thus l1 C+l2 E=γ I and l1 D+l2 F=η I for scalars γ,η∈H.

The allowed direction avoids the lines orthogonal to (1,0),(0,1),(1,1) in S'. Consequently both l1,l2 are nonzero and l1≠l2. Since S is scattered, S∩(l2/l1)S={0}; their binary dimensions sum to six, so l1 S+l2 S=H². Choose y,y'∈S such that l1 y+l2 y'=(γ,η). Consider the ground 3-space spanned by the three bottom basis vectors with top shifts 0,y,y'. Its intersection with X is zero. On w=0 the two remaining evaluations have the identically vanishing linear combination (l1,l2), so their map from V² has image of binary dimension at most six, not twelve. This contradicts the required isomorphism on this nonexceptional 3-space. No subfield solution exists.

## 5. Scope

This proves the stated common-field scalar-pencil exclusion, including all possible additive lifts. It does NOT prove that general square binary AU pencils are scalar or that no non-scalar construction exists. The field spectrum and field-span theorem remain as in the previous checkpoint. The next frontier is to classify complementary row-support pencils without the common-field assumption and apply analogous local quotient constraints. Independent review and scoped priority pending; no verified-original count.
