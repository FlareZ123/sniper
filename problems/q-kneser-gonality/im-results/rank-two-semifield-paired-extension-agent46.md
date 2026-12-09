# Rank-two semifield reduction and exact binary paired-core capacity

Agent 46, 2026-12-04, Director issue #153. Author-level companion theorem; independent review and scoped literature priority pending. The unrestricted odd equality question remains open. This does not change the internally verified original gonality count.

## 1. A maximum nonsingular 2-by-2 matrix space

Let q be even, K=F_(q^d), d>=3, and let ell:K->F_q be linear with ell(1)=1. Put X=ker ell, pi(t)=t-ell(t), k=2d-1. In the fixed-high canonical model of [Agent 24](canonical-two-coset-symplectic-obstruction-agent24.md) the two coordinate spaces are X+K and the additive pencil is
$
 R_a(x,w)=(\pi(aw),ax+a^2w),\qquad a\in K.
$
Write an F_q-linear graph map N(x,w)=(Cx+Dw,Ex+Bw). Define the F_q-linear space of matrices over K
$
 L_N=\left\{\begin{pmatrix}t&w\\v&t+x\end{pmatrix}:
 x\in X,w\in K,s\in F_q,\quad t=Cx+Dw+s,\quad v=Ex+Bw\right\}.
$
It has dimension 2d: the trace x and upper right w recover the domain, then t recovers s. We call a matrix space nonsingular if every nonzero member is invertible.

**Theorem 1.** L_N is nonsingular iff every N+R_a is invertible and C+I is invertible. This is the maximum possible F_q-dimension for a nonsingular subspace of M_2(K).

Proof. When w is nonzero, determinant zero is equivalent to v=(t/w)x+(t/w)^2w. With a=t/w the top coordinate condition pi(aw)=Cx+Dw holds by definition. Thus singularity for this case is exactly the existence of a nonzero (x,w) in ker(N+R_a). When w=0 and x is nonzero, the determinant is t(t+x). Since Cx and x lie in X, t=0 or t+x=0 forces s=0 and respectively Cx=0 or (C+I)x=0. Compatibility with R already implies C invertible: if Cx=0 at nonzero x, choose a=Ex/x. If x=w=0 the matrices are scalar sI, nonsingular when s is nonzero. Finally evaluation at any fixed nonzero column in K^2 is injective on any nonsingular matrix subspace, bounding its F_q-dimension by 2d. QED.

The resulting maximum nonsingular matrix spaces are the standard rank-two semifield spread-set framework (cf. *On F_q-linear sets of PG(3,q^3) and semifields*, JCTA 114 (2007), 769–788, DOI 10.1016/j.jcta.2006.08.012, for the classical finite-geometric framework). No classification theorem from that literature is required here.

## 2. Duality, label translations, and the second coset

Use the determinant polar form B_det(A,A')=det(A+A')-det A-det A'. In the above coordinates it is
$
 B_{det}(A,A')=tx'+t'x+wv'+w'v.
$
The F_q-bilinear form ell(B_det) is nondegenerate. Indeed ell(z)=Tr(rz) for some nonzero r, multiplication trace pairing is nondegenerate, and X^perp=F_q 1, so restriction to X is nondegenerate. Adjoint of graph maps is defined using the direct sum of these pairings on X and K. Then
$
 L_N^{\perp_\ell}=L_{N^*}.
$
For a matrix A' in the dual, testing s forces x' in X. Testing w gives v'=D^*x'+B^*w'; testing x gives pi(t')=C^*x'+E^*w'. These are precisely the claimed equations, and both spaces have dimension 2d.

For P_a=[[1,0],[a,1]], conjugation by P_a sends (t,w,v,x) to (t+aw,w,v+ax+a^2w,x). Therefore L_(N+R_a)=P_a L_N P_a^(-1); the scalar part of aw is absorbed in s.

In the paired setting let Delta:K->K be invertible and satisfy ell(w Delta(w))=0 for all w. Write N0(x,w)=(x,Delta(w)), as in Agent 24. Define Phi_Delta on matrices in these coordinates by (t,w,v,x)->(t,w,v+Delta(w),x). It preserves the scalar quadratic form ell(det), not necessarily the K-valued determinant. The exact identity is
$
 L_{N+N0}=\operatorname{adj}(\Phi_\Delta L_N).
$
Here adjugate exchanges the diagonal entries in characteristic two, preserving determinant. Consequently compatibility with BOTH R and N0+R is equivalent to nonsingularity of L_N and Phi_Delta L_N. Necessity follows from Theorem 1, as compatibility at w=0 forces both C and C+I invertible; sufficiency follows from the same theorem and the identity. Thus arbitrary nonsymmetric compatible graphs reduce to pairs of maximum nonsingular 2-by-2 spaces with the same scalar line and linked by a specified shear. No translation invariance of a full completion is assumed.

**Four-coset consequence.** The two given cosets are compatible by the canonical trade theorem. If even one further graph N is compatible with both, the four cosets R, N0+R, N+R, N+N0+R are pairwise compatible: each possible cross-difference belongs to one of the three known compatible difference cosets, and differences within a coset lie in R. The four cosets are distinct. Reversing the explicit trade of Agent 24 gives the two high and 2q^d low paired endpoints plus 2q^d mutually disjoint isolated spaces. The trade acts only on its original two cosets, so this is valid even without a complete spread.

A separate consequence of Agent 24's determinant-square obstruction is that any full spread containing the two canonical cosets meets its adjoint in exactly those two cosets. If two unequal adjoint mates N and N^* were in the same spread, their difference would be alternating on odd-dimensional X+K, hence singular. No extra graph is self-adjoint by that obstruction. This excludes adjoint invariance WITHOUT a translation invariance hypothesis.

## 3. Intrinsic weight-one criterion and semilinear-row exclusion

Let L be any maximum nonsingular F_q-subspace of M_2(K). Use trace duality with the form Tr_(K/F_q)(B_det) in this section. For a nonzero matrix A define the weight of its projective K-point in L to be dim_Fq {lambda in K:lambda A in L}. Then L can be transformed into an L_N of Theorem 1 (allowing the functional ell to vary, with ell(1)=1) by invertible left/right multiplication if and only if there are A in L and rA in L^perp, both nonzero, with each of their point weights one and
$
 \operatorname{Tr}(r\det A)\ne0.
$

Necessity for L_N is immediate: its scalar line is precisely F_q I, and the scalar line of the trace dual is F_q r_ell I, where ell(z)=Tr(r_ell z); the latter follows because the matrix traces of L_N exhaust X. Tr(r_ell)=1. Left/right multiplication A->PAQ multiplies B_det by c=det(PQ), transforms the dual by B->c^(-1)PBQ and preserves r det A. Both weights are preserved.

For sufficiency normalize by A^(-1) on the left. The dual transforms by det(A) A^(-1), so I belongs to the normalized L', both scalar point weights remain one, and its dual contains r det A I. Define ell(z)=Tr(r det A z)/Tr(r det A). The matrix trace image of L' is exactly X, because its trace annihilator is the one-dimensional dual scalar line. The trace-zero part M of L' therefore has dimension d+1. Each nonscalar matrix in M has a unique K-eigenline: its characteristic polynomial has repeated root in the perfect field K, and the matrix is not scalar. Any eigenline represented by one nonscalar matrix of M is represented by at least q^2-q nonscalar matrices, because the two-dimensional F_q-space spanned by that matrix and I preserves the line. Distinct eigenlines give disjoint such sets. There are thus at most (q^(d+1)-q)/(q^2-q)=(q^d-1)/(q-1)<q^d+1 occupied lines. Some K-line is preserved only by the scalar members of M. Conjugate so this is the second coordinate line. The map from L' to X+K given by (matrix trace, upper right entry) has kernel F_q I, hence is onto by dimension. Choose the unique representative modulo F_q I whose upper left entry lies in X. Its entries are F_q-linear functions of (x,w), giving exactly the displayed L_N. QED.

For fixed ell the normalized r det A must span its trace coefficient over F_q. Transposition and simultaneous field automorphisms preserve the criterion (field automorphisms preserve nonvanishing trace).

**Corollary.** For even d, no such compatible matrix space is equivalent under left/right multiplication, transpose or field automorphism to a nonsingular semilinear row graph: all its matrices have top row y in K^2 arbitrary and bottom row F(y) with F(lambda y)=sigma(lambda)F(y), where sigma is a K-automorphism fixing F_q. This includes the familiar rank-two form [[x,y],[f y^sigma,x^sigma+g y^sigma]] whenever it is nonsingular. The weight of every point is [Fix(sigma):F_q]: scaling the whole matrix by lambda is a member iff lambda=sigma(lambda), since neither row of a nonzero nonsingular matrix vanishes. Thus weight one forces Fix(sigma)=F_q. For A with top row y and rA in the dual, testing the matrix whose top row is lambda y gives
$
 \operatorname{Tr}\big(r\det A(\lambda+\sigma(\lambda))\big)=0\quad\text{for all }\lambda.
$
Nondegeneracy and invariance of trace imply z=r det A is fixed by sigma, hence belongs to F_q. Tr(z)=d z=0 for even d, contradicting the criterion. More locally the same test applies whenever L contains diag(lambda,sigma(lambda)) A for all lambda and [K:Fix(sigma)] is even. This is an obstruction to the whole semilinear-row class, not a classification of all rank-two semifields or an exclusion of general nonsymmetric paired cores.

## 4. Exact capacity of the binary d=4 fixed-high canonical cores

This strengthens the earlier full-noncompletion argument of [Agent 42](odd-paired-trade-agent42.md) for the *fixed canonical high identification* (not arbitrary high maps). Use its coordinates:
K=F_16, X'=ker Tr, Z=K/F_2, c with Tr(c)=1, and invertible alternating delta with Tr(w delta(w))=0. Define psi(z)=c(t+Tr(ct)) for a representative t of z in K. The high endpoints are (0,z,y,i psi(z)); the low endpoints are (w,aw+F_2,c a^2w+a x'+i delta(w),x'), for i=0,1. These are precisely the fixed-high cores of Agent 24 under the coordinate map (u,w,x,v)->(w,u+F_2,c v,c x) with ell=Tr(c dot), delta=c Delta.

**Theorem 2.** Among all 224 such cores (eight c and 28 alternating invertible delta), exactly 12 admit an isolate. The criterion is Tr(c^(-1))=0 and delta(w)=b w^4 with b in F_4^*. Each positive core admits exactly 640 individual isolates, with two distinct high restriction maps. Its maximum size of a pairwise disjoint family of isolates is exactly 32. The other 212 cores have maximum zero. In particular the largest positive partial paired configuration has 34+32=66 spaces, below the 34+96 required for full sharp matching.

Proof. The paired endpoints cover the duplicate space D=(0,0,y,x'), so any isolate is a graph from (w,z) to (y,x'). For w=0,z nonzero it must have x' unequal to both 0 and psi(z). For w nonzero, put r=w y+c t^2+t x', n=w delta(w); exactly the four forbidden values are r in {0,n,c+x',c+x'+n}, obtained by considering the two labels a=t/w,(t+1)/w and both endpoint choices. The companion executable [paired-fixed-high-agent46.cpp](../sims/paired-fixed-high-agent46.cpp) checks these formulas independently against all literal endpoint conditions.

Label translation by b sends (w,z,y,x')->(w,z+bw+F_2,y+b x'+c b^2w,x'), permutes the endpoint labels and leaves the high restriction unchanged. At the first nonzero high input the x' value is nonzero, so there is a unique translation making y=0. Thus normalized representatives have orbit size 16. Enumerate the three high columns followed by the four field columns of the binary graph. At step r the evaluations on the previously assigned span are known; for every vector there, the required value of the next column must lie in the translated allowed-output bitmask at the new input. The intersection of these masks is exactly the set of possible next columns. Recursion over all set bits exhausts every normalized linear map once. The only normalization removes the proven label-translation orbits.

The code enumerates K=F_2[T]/(T^4+T+1), eight trace-one c and all 2^6 alternating bilinear forms on the four-dimensional field space, retaining precisely the 28 nonsingular forms via trace pairing. It checks every input and output against both high and all relevant low endpoints, then performs the exact recursion. Its assertions give:

| cases | normalized maps | distinct high restrictions |
|---:|---:|---:|
| 212 | 0 | 0 |
| 12 | 40 | 2 |

The 12 positive cases satisfy precisely the stated norm-Frobenius criterion (four c times three b); the code also tests the inverse relation f^(-1)+g^(-1)=psi^(-1) between the two restrictions f,g. A direct replay of a normalized witness in every nonzero input is included. Each normalized orbit has 16 maps, giving 640 individual isolates. At any fixed nonzero high input at most two x' values occur, each with 16 possible y values, so pairwise disjoint isolates number at most 32. The four-coset consequence in Section 2 gives 32 from any one isolate. Thus the bound is sharp, without a coset-invariance assumption on a hypothetical packing. QED.

Reproduction: g++ -O3 -std=c++17 paired-fixed-high-agent46.cpp -o check && ./check. Assertions must remain enabled. Local execution:
```
0 normalized maps, 0 high restrictions: 212 cases
40 normalized maps, 2 high restrictions: 12 cases
all 224 cores checked; 12 positive, exact isolate capacity 32 (see four-coset argument)
PASS
```

## Remaining question

The [infinite block-diagonal construction](subfield-block-diagonal-paired-construction-agent46.md) realizes the rank-two criterion with a Delta shear mate for every even q>=4 and d=2m with odd m>=3. For general even d, classify or construct further nonsingular rank-two spaces satisfying the weight-one trace condition and surviving Phi_Delta. Even one such space yields the four-coset partial extension, but additional compatible cosets are needed for a full sharp cover. The semilinear-row obstruction rules out a natural construction route. The finite theorem does not settle noncanonical paired endpoints, sharp stars in general, or the original problem's unrestricted odd companion.
