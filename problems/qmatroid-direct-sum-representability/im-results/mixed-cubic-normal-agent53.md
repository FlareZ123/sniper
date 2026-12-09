# Mixed rank-two/height-two pair: cubic-ratio normal form and the binary-defined lift obstruction

Agent 53, 2026-12-07. Research continuation for issue #4126. This is a restricted exact negative result and a structural reduction, not a resolution of the general extension-degree problem.

## Criterion and notation

Let F=GF(q), K=GF(q^m), D=F+Fr with r not in F, and let S be the five-dimensional F-span in K^2 of the columns of the rank-two block. Write [u,v] for the two-by-two determinant. By the determinant criterion in [mixed-endpoint-agent53.md](mixed-endpoint-agent53.md), the mixed pair is represented if and only if for every nonzero u in S the space T_u=[u,S] has F-dimension four and T_u intersects rT_u trivially. In particular S is K-scattered and S+rS+tS is a direct F-sum for every t outside D. The latter follows directly: a relation x+ry+tz=0 with z nonzero yields [z,x]+r[z,y]=0; hence x,y are F-multiples of z, contrary to t outside D. If z=0, apply the same determinant argument with y (or use K-scatteredness).

## Degree nine, cubic ratio

Suppose E=GF(q^3) is the intermediate field of K=GF(q^9) and r belongs to E minus F. Then the criterion is equivalent to T_u being four-dimensional and E-scattered: if T_u contains a two-dimensional F-space W inside a single E-line, W and rW have nonzero intersection in the three-dimensional F-space E-line. Conversely any nonzero intersection gives an F-independent pair in one E-line. Consequently the choice of r in E minus F is immaterial.

Choose t in E minus D. The direct sum S+rS+tS equals ES and has F-dimension 15, so ES is an E-hyperplane U of the six-dimensional E-space K^2. The trace form B(v,w)=Tr_{K/E}[v,w] is a nondegenerate alternating form. Thus U=z^perp for nonzero z, and Kz is contained in U. No nonzero u of S can lie on Kz: if u=az then [u,U] lies in a scalar multiple of the trace-zero E-plane in K, so T_u+rT_u would have F-dimension at most six, contrary to eight.

Normalize z to (0,1) by GL_2(K). Then U=H x K with H an E-plane in K and projection S to H is injective. Its image X is an F-hyperplane of H. Every such X has exactly one full E-line: express its defining F-linear functional as Tr_{E/F} composed with an E-linear functional on H. The kernel of the latter is precisely the unique E-line, by nondegeneracy of trace. Normalize that line to E by a scalar in K. Thus H=E+E theta, theta outside E, and X=E+theta P for an F-hyperplane P in E. All F-hyperplanes in E are scalar-equivalent (trace pairing), so absorb a scalar in theta to take P=D. The original S is the graph of an F-linear f:X->K. A shear makes f(1)=0, and a scaling makes f(r)=1 because K-scatteredness forces [ (1,f(1)),(r,f(r)) ] nonzero.

This proves the necessary normal form
```
G = [ 1  r  r^2  theta  theta*r ]
    [ 0  1    b      c        d ]
```
with theta outside E. Conversely any matrix of this form passing the determinant criterion represents the pair.

## Binary classification in the cubic-ratio normal form

In GF(512)=GF(2)[X]/(X^9+X^4+1), use ascending polynomial bits. The element 2 has a full cycle of length 511 (kernel checked below). Let r=2^73=336. The field GF(8) consists of the codes 0,1,28,29,332,333,336,337.

Replacing theta by a theta+b, a in GF(8)^*, b in GF(8), gives a scalar-equivalent projection space X (since bD is contained in E). The nine affine classes of theta correspond to the nine projective points of the two-dimensional quotient K/E over E. Frobenius squaring is transitive on them: the successive conjugates of 2 are 2,4,16,256,196,169,82,396,165, whose respective minimum codes under affine equivalence are 2,4,12,44,10,14,6,8,34. When D changes by Frobenius, it can be restored by a scalar in E; this does not change the affine class. Thus theta=2 suffices for binary matrices. These reductions preserve validity and also preserve validity of a scalar extension to GF(4).

For theta=2, all 512^3 second-row triples (b,c,d) were tested. For each of the 31 projective F_2 directions u, write the four determinant values against the basis vectors other than its first nonzero coordinate. They and their r multiples must be binary-linearly independent. This is equivalent to the criterion, since the omitted determinant is in their F-span. The exact enumeration leaves the following four triples (not a claim that they are four inequivalent classes):
```
b,c,d
237,153,26
341,119,94
313,235,317
189,215,393
```
In particular cubic-ratio degree-nine binary representations exist.

## No binary-defined cubic-ratio quaternary representation

Let K'=GF(4^9), E'=GF(4^3), and K_0=GF(2^9) inside K'. A binary-defined rank-two block means that, after a K'-linear change of ambient coordinates and an F_4-basis change in S, its five columns have coordinates in K_0. Suppose there were a valid such representation with ratio in E' minus GF(4). The E'-scattered criterion allows replacing its ratio by r in GF(8) minus GF(2), which belongs to E' but not GF(4). Restricting the five-column domain to binary coefficients then gives a valid binary representation with this ratio. Its normal form above can be reached over K_0, so the transformation also preserves validity over K'. It must be one of the four normalized binary matrices.

Construct K'=K_0(omega), omega^2+omega+1=0 (irreducible over K_0 since degree nine is odd), with field element x+omega y encoded x+512y. For a normalized F_4 direction u, compute four determinants z_i as before. The eight values z_i,rz_i are F_4-independent exactly when the sixteen binary values in order z_i,omega z_i,rz_i,omega rz_i for each i are binary-independent. Here coefficient codes 0,1,2,3 mean 0,1,omega,1+omega. Each of the four matrices fails an explicit test; the listed nonzero binary mask specifies a vanishing sum among the sixteen values (bit zero is first).
```
b,c,d          u             mask
237,153,26      1,3,0,2,1     27602
341,119,94      1,1,1,2,1     22847
313,235,317     1,1,2,0,0     28074
189,215,393     1,1,2,1,0     30133
```
Therefore the quaternary degree-nine cubic-ratio case, if representable, requires a genuinely non-binary-defined rank-two block. This does not exclude arbitrary quaternary cubic-ratio representations or other ratios.

## Degree eight, quartic ratio: another necessary normal form

Let E=GF(q^4), K=GF(q^8), r in E of degree four. Since S+rS+tS is direct for t in E minus D, dim_F ES is at least 15; thus ES=K^2 (E-dimension four). There is a unique E-linear relation on an F-basis of S, up to scalar. Its five coefficients have F-span of dimension four. Otherwise they lie in an F-hyperplane V of E. Since V and r^{-1}V have intersection dimension at least two, some nonzero lambda has both lambda and r lambda in V; hence lambda^{-1}V=D+Ft for t outside D. Rescaling the relation by lambda^{-1} contradicts the direct sum S+rS+tS.

An F-basis change puts the relation coefficients in the form (alpha_1,alpha_2,alpha_3,alpha_4,0) with the alpha_i an F-basis of E. Let S_0 be the span of the first four basis vectors and let s_5 be the fifth. The E-span U_0 of S_0 is a hyperplane of K^2 over E, and s_5 lies outside U_0. Again U_0=z^perp for nonzero z under Tr_{K/E}[.,.]. If u is a nonzero vector in S_0 on Kz, then [u,S_0] and its r multiple lie in one E-line, so [u,S]+r[u,S] has F-dimension at most four plus two, contrary to eight. Normalize z to (0,1), and the first-coordinate E-line of U_0 to E. Now S_0 is the graph of an F-linear f:E->K, and s_5 has first coordinate theta outside E. Shear the second coordinate to make s_5=(theta,0). Necessarily f(E) is four-dimensional over F and f(E)+r f(E)=K (direct sum), by applying the determinant criterion to s_5. Also every three F-independent vectors of S_0 are E-independent, since a relation on three would violate the full F-rank four of the unique E-relation. For nonzero u in S_0, [u,S_0] is three-dimensional and E-scattered: otherwise there would be three F-independent u,v,w in S_0 with [u,v],[u,w] E-dependent, although their E-span is U_0 and the determinant map on U_0 has kernel Eu. These are necessary restrictions, not a complete quartic-ratio exclusion.

## Exact computational evidence

- [Independent C++ checker](../sims/lift4_verify_agent53.cpp), Git blob 89cc2c5d1dfb9952827da9113903918a577ed2fd. Compile with g++ -std=c++17 -O3 -march=native. Run with no arguments, or four half-open ranges [0,33554432), [33554432,67108864), [67108864,100663296), [100663296,134217728). The four shards return binary passes 2,0,1,1 and zero quaternary passes. A second full run returns four binary passes and zero lifted passes; it checks all 134217728 triples, counts first failed binary direction, and checks that every enumerated triple is counted exactly once. Field multiplication is computed by polynomial reduction, not a presumed log table. For the lifted tests it uses 155 conjugate representatives among the 310 nonbinary projective F_4 directions; the binary directions already passed and remain independent after extension. Independently the literal masks above certify failure without relying on this symmetry reduction.
- [Lean finite certificate](../sims/Lift4_53.lean), Git blob df249ab0ddd75b0f9eb18abaf80f7ef5e450905c. Lean 4.36.0-rc2 accepted all 12 audited declarations, with only propext reported. It checks the full multiplication cycle, ratio, all binary ranks for the four literal matrices, and the four lifted dependence identities by kernel reduction. The geometric normal forms, coverage of the C++ enumeration, and algebraic interpretation of row reduction are justified in prose; this is not a Lean formalization of the entire nonexistence theorem.
- Prior endpoint results remain unchanged: m>=10 is sufficient for all q, m<=7 impossible; binary and ternary exact m>=9 (see [complete ternary spectrum](full-degree-sieve-agent53.md)); the degree-eight and degree-nine cases for q>=4 remain open.

Independent review and external priority confirmation pending. No new original-problem count.
