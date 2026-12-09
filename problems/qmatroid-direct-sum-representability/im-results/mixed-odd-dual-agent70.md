# Odd mixed endpoint: exact dual progression reduction and high-weight obstruction

Agent70, 2026-12-07, issue #4126. Author-level mathematical companion to [A53's sharp binary minimum](rank-two-six-agent53.md) (exact blob cbe4655951511d25ee0e5874cac2005a2080f122) and [full-degree odd normal form](mixed-odd-normal-agent53.md) (6e3497a864deab2e9f0b9308e01e95f591ea8588). Source: Alfarano–Jurrius–Neri–Zullo, Combinatorial Theory 6(1) (2026), DOI 10.5070/C66165691, §5 first bullet. This advances one unresolved field-degree case; it is not a solution of the broad source question and adds no verified original.

## 1. Statements

Let F=GF(q), K=GF(q^m), b>=3, m=2b-1, r of full degree m, D=F+Fr. For an F-space S of rank b in K², the mixed pair U_{2,b}(q) ⊕ U_{1,2}(q) represented by S,D is valid iff every nonzero u in S has dim_F det(u,S)=b-1 and det(u,S)∩r det(u,S)=0. This is A53's exact criterion from source Theorem 2.4. We prove:

1. Every valid pair admits the exact dual progression normal form in §2. Conversely that form plus a line-weight avoidance condition suffices. The normal form is universal, not restricted to Moore graphs or a particular polynomial family.
2. With W=S+rS and n_d the number of K-lines of F-weight d in W, the following weighted excess identity holds:
   
   sum_{d>=3} n_d (q^d-q)(q^d-q²)
     = q(q²-1)(q^b-q²) + q² sum_{t in K* minus D/D}(q^{dim(R∩tR)}-1),
   
   where R=W^perp under the trace-determinant form and D/D denotes ratios of nonzero elements of D. In particular W must have a line of weight at least three, and that line is outside the support of S. At (q,b,m)=(2,6,11), all line weights lie in 1..5 and n_3+7 n_4+35 n_5 >=15. Equality iff R has no nontrivial scalar intersection outside D/D.
3. At (2,6,11), there is no valid S of the form span_F{(a^i,c^i):0<=i<=5}, even after an invertible K-linear coordinate change, for any a,c in K and any r outside F. This is a complete restricted exclusion of a family extending beyond the previously exhausted maximum-scattered Moore graphs. Two independent exact algorithms reject all normalized triples.
   
The unrestricted degree-eleven case remains open. In particular the minimum 10 and the known positive degrees 12 and above are unchanged.

## 2. Universal dual progression graph

Write [x,y]=det(x,y), B(x,y)=Tr_{K/F}[x,y]. The form B is nondegenerate: for x nonzero the determinant map onto K is surjective, and trace is a nonzero F-linear functional. For a valid S the criterion gives S∩rS=0 and S⊕rS⊕tS direct for every t outside D (A53's third-translate lemma, also immediate by taking determinant with a nonzero vector of S in a relation). Thus W has rank 2b and R=W^perp has rank 2m-2b=m-1=2b-2. Also
   R∩r^{-1}R=(S+rS+r²S)^perp
has rank 2m-3b=b-2.

For any K-line L, L=L^perp under B. Rank-nullity applied to the determinant projection onto K gives
   dim(R∩L)=m-dim(det(L_generator,W))
             =m-(2b-dim(W∩L))=dim(W∩L)-1.
For every line Ku with nonzero u in S, W∩Ku=D u exactly by the mixed criterion, and R∩Ku has rank one. Since R has only q^{m-1}-1 nonzero vectors, it misses some K-line; that line misses S too. Send it to the vertical axis by an invertible K-linear coordinate change. To preserve B-orthogonality one may choose the accompanying action on S to be the adjoint inverse of the action on R; for a determinant-one change both actions coincide. Every projective coordinate change can be chosen determinant one up to separately scaling one coordinate, so this normalization is possible. More directly, first apply a determinant-one change sending the missing line to the vertical axis, and scale the first coordinate of R and the reciprocal second coordinate of R; the first projection can thereby be normalized while still acting identically on S and R.

R is now the graph of an F-linear f on an F-hyperplane X0 in K. Every F-hyperplane is a scalar multiple of P_{m-2}=span_F(1,r,...,r^{m-2}): nondegeneracy of scalar trace gives X0=ker Tr(h·), and any two such kernels differ by scalar multiplication. Normalize to X0=P_{m-2}, then shear the second coordinate to have f(1)=0. Write f_i=f(r^i), i=0..m-2, and
   delta_i=f_{i+1}-r f_i, i=0..m-3.
The graph intersection R∩r^{-1}R projects exactly to ker(delta:P_{m-3}→K), since X0∩r^{-1}X0=P_{m-3}. Consequently the F-span U of the m-2 successive differences has rank (m-2)-(b-2)=b-1.

S=(R+rR)^perp: both containments follow from R=(S+rS)^perp and the dimensions agree (R+rR rank 2m-b). For coordinates (u,v) of S, the equations of orthogonality are
   Tr(u f_i-v r^i)=0 and Tr(r u f_i-r v r^i)=0 for i=0..m-2.
Subtract the second equation for i from the first for i+1. The result is Tr(u delta_i)=0. Conversely, if u∈U^perp (scalar trace orthogonal), there is a unique v, specified by its trace pairings with the basis 1,r,...,r^{m-1}:
   Tr(v r^i)=Tr(u f_i) for i=0..m-2,
   Tr(v r^{m-1})=Tr(r u f_{m-2}).
All the second equations then follow. Thus S is a graph on U^perp of rank b. The vertical line misses R, so it has weight one in W. Hence the first projection of W has rank m, i.e. U^perp+r U^perp=K. Taking scalar trace duals gives U∩r^{-1}U=0, equivalently U∩rU=0. Thus U is an r-splitting (b-1)-space, occupying 2b-2=m-1 dimensions with its translate.

Conversely, choose any such U and any m-2 differences in U spanning U; reconstruct f by f_0=0 and f_{i+1}=r f_i+delta_i. Form R as graph on P_{m-2}, S as graph by the trace equations above. These have ranks m-1 and b; S=(R+rR)^perp. Put W0=R^perp, rank 2b. Then S+rS⊂W0. For every nonzero u∈S, W0∩Ku contains Du and hence R∩Ku has weight at least one. **Exact criterion:** no nonzero vector of S may lie on a K-line of R-weight >=2. If this condition holds then W0∩Ku=Du. In particular S∩rS=0, since otherwise u,ru∈S nonzero would give u,ru,r²u∈W0 on one line, independent over F. Thus S+rS=W0, and the original determinant criterion follows, including uniformity. Necessity follows from the first half. This is an exact finite construction and test; not a claim that arbitrary differences suffice.

### Explicit useful non-Moore search family

In the binary degree-eleven case choose any four-space A0⊂K. Its monic subspace polynomial P_A(X)=product_{a∈A0}(X+a)=sum_{i=0}^4 c_i X^{2^i} is linearized, with kernel A0. The usual recursion P_{A+Fa}(X)=P_A(X)^2+P_A(a)P_A(X) proves this directly. For 1<=j<=6 set
   f(X)=sum_{i=0}^4 c_i^{2^j}/(r^{2^{i+j}}+r) X^{2^{i+j}}.
All denominators nonzero since r has degree eleven and 1<=i+j<=10. Then f(rX)+r f(X)=P_A(X)^{2^j} exactly. Choose nonzero h∈(A0+rA0)^perp and R={(x,f(x)):Tr(hx)=0}. The intersection R∩r^{-1}R has rank four, so S=(R+rR)^perp rank six. If f* denotes the scalar-trace adjoint and delta*=adjoint of P_A^{2^j}, then S consists exactly of
   (u, f*(u)+a h) with delta*(u)=b h+a r h, a,b∈F2.
Indeed the first orthogonality equation gives v=f*(u)+a h; the second gives the displayed difference. Both h,rh lie in A0^perp=im(delta*), so every a,b has 16 solutions u, yielding 64 vectors. This constructs rank-six candidates without a Moore assumption; test the determinant criterion. A sampled family alone proves no negative statement.

## 3. Weighted high-line identity

All W-line weights d are at least 1 since W has rank 2b=m+1 in ambient rank 2m, and each K-line has rank m. Count ordered pairs of nonzero vectors on one K-line which are not F-collinear. A line of weight d contributes (q^d-1)(q^d-q). Equivalently each scalar t∈K* minus F* contributes q^{dim(W∩tW)}-1. Thus the two sums agree.

The scalar stabilizer of D is F*: if a scalar outside F stabilizes the two-space then its field of definition acts on D, has degree two and equals D (since 1∈D), contradicting full degree m>=5. For t∈D/D minus F*, D∩tD has rank one; each such t has exactly q-1 ordered representations as a/b, a,b∈D nonzero. Counting pairs on distinct F-lines in D gives exactly q(q²-1) such scalars. For these t, D+tD is rank three and contains D; third-translate directness gives W+tW rank 3b and W∩tW rank b. For other t outside F*, W+tW has rank at most 2m, and
   dim(W∩tW)=2+dim(R∩t^{-1}R)
by orthogonality and dimension. Inversion permutes K* minus D/D.

Finally summing q^d-q over all K-lines gives
   (q^{2b}-1)-(q-1)(q^m+1)=q^m-q.
Subtract (q²-1) times this last equality from the collision count. The left becomes the weighted sum in §1 (terms d=1,2 vanish), and the right is exactly the claimed identity. Its positive first term for b>2 forces a high-weight line, necessarily outside S since S-lines have weight two. On an outside line L the projection det(L_generator,S) is injective of rank b. Its r-overlap has rank d, equal to dim(W∩L) because W=S⊕rS; this overlap cannot have rank b, since an r-stable proper nonzero space in K would contradict full degree. Hence d<=b-1. At b=6,q=2, substituting gives 24 n3+168 n4+840 n5 >=360, i.e. n3+7 n4+35 n5>=15. In particular if maximum weight is three, there are at least fifteen distinct high-weight lines. Choosing any high-weight line as vertical produces a graph on a six-space X with dim(X∩rX)>=3 (r-growth <=3). This complements the missing-line normalization in §2; they are two different coordinate choices, not claimed simultaneously.

## 4. Complete double-progression exclusion

Use field K=F2[X]/(X^11+X²+1), binary coefficient codes, modulus 2053. Every nonbinary element has full degree eleven. If a or c belongs to F2, or a=c, the six columns cannot be uniform: a binary linear combination of the six distinct powers in the constant coordinate has a kernel of dimension at least five, giving a K-line of weight >=5 (or the matrix has rank one). Hence restrict a,c>=2, a!=c.

The action of a fractional linear change over F2 on the polynomial input P of degree <=5 preserves the whole polynomial space. For g(z)=(alpha z+beta)/(gamma z+delta), substitute Q(z)=(gamma z+delta)^5 P(g(z)). The induced transformation is invertible, with inverse from the inverse fractional transformation; evaluation at a,c yields only independent nonzero coordinate scalars. Denominators do not vanish since a,c∉F2. Thus simultaneous fractional transforms of a,c preserve the mixed criterion up to invertible K-linear coordinates, leaving r fixed. Simultaneous Frobenius also preserves validity, transforming a,c,r together. So a can be restricted to the 31 fractional/Frobenius orbit representatives
   2,6,8,12,14,18,22,24,28,30,32,34,40,42,44,46,48,50,54,60,62,76,96,98,102,112,144,166,210,242,248.
Each orbit has 66 elements, exhaustively checked. Independently scaling D and changing its F2-basis preserves validity, so for each (a,c), r need only range over the 341 six-element fractional classes. There are exactly 31*2045=63395 normalized (a,c) pairs and 21617695 normalized triples.

For each u in F2^6 minus zero, choose the five basis columns other than the least nonzero index of u; their determinants with Gu span T_u (the omitted determinant is their binary sum). First implementation computes the rank-five span and forbids every fractional ratio class of two distinct nonzero elements of T_u. This rejects exactly all r with T_u∩rT_u nonzero (fractional transforms of a ratio generate the same scalar class of D). If T_u rank is below five, reject all r. Intersect the remaining classes across all u. Every pair had no remaining ratio.
   
Second implementation independently uses literal polynomial multiplication (constructing all nonzero inverses), low-pivot Gaussian elimination, and direct rank-ten tests for each currently surviving ratio representative at each u. Both algorithms completed locally and returned zero survivors; the independent checker ends:
   
   a=248 cases=63395 candidate triples=21617695 survivors=0
   PASS
   
[Ratio-set checker](../sims/double_progression70.cpp), [literal rank checker](../sims/double_progression_verify70.cpp); compile each g++ -O3 -march=native -std=c++17. The latter took about 15 seconds on the local runtime. This is complete only for the double-progression family, not arbitrary graph subspaces. No inference from absence of a witness in sampled families.

[Lean scalar and finite core](../sims/MixedOddDual70.lean), Lean 4.36.0-rc2: collision arithmetic, weighted bound, dual dimension identity, literal modulus factor test and four-failure near-witness are kernel-checked (propext/Quot.sound as listed). Orbit coverage uses explicitly trusted native_decide, not a pure kernel certificate. The entire geometric argument and C++ census remain prose/executable proof, not end-to-end Lean. Independent nonauthor review and external priority pending.
