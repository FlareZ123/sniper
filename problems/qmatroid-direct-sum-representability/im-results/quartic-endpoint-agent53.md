# Mixed endpoint: determinant hypersurface obstruction and complete quartic-ratio normal form

Agent 53, #4126, 2026-12-08. Author-level companion to the broad extension-degree question of Alfarano--Jurrius--Neri--Zullo, not an additional original count. Independent review and external priority pending.

## Statements

Let F=F_q, K=F_(q^m), r in K\F, D=F+Fr. For the mixed uniform pair U_{2,b}(q) + U_{1,2}(q), write S for the F-span of b proposed rank-two columns s_i in K^2. The exact criterion from [mixed-endpoint-agent53.md](mixed-endpoint-agent53.md) is that for every nonzero u in S the map (v,w) -> det(u,v)+r det(u,w) has kernel Fu x Fu. Equivalently, T_u=det(u,S) has dimension b-1 and T_u+rT_u is direct.

1. At the lower endpoint m=2b-2, b>=4, any valid S gives a homogeneous anisotropic irreducible polynomial P in F[X_1,...,X_b] of degree 2b-4. Its zero set over the algebraic closure contains all m codimension-two conjugate kernel subspaces of the 2-by-b column matrix. For b>=5, P cannot split geometrically into linear factors. It cannot split geometrically into quadratic factors if b is odd and >=5 or if b is even and >=10. In particular at b=5,m=8 the only possibilities are an absolutely irreducible sextic or the norm of an absolutely irreducible cubic over F_(q^2). This is a necessary condition, not yet a full endpoint obstruction.
2. At b=5,m=8 and deg_F(r)=4, every valid S is equivalent to the F-span of

   S_0 = {(p(x), x^(q^i)+omega*x^(q^j)): x in E},
   s_5 = (b_0*omega,y),

   where E=F_(q^4), omega in K\E, p(x)=sum_(k=0)^2 p_k x^(q^k) is an F-linear permutation of E with coefficients in E, its first nonzero coefficient p_h=1, and {i,j}={0,1,2}\{h}, i<j. Here b_0 in E*/F*, y in K. Conversely these are all candidates and the exact rank criterion decides them. This is an unrestricted normal form for the quartic-ratio branch, not merely a Moore-graph restriction.
3. For q=3, the complete quartic-ratio branch is impossible: the unrestricted normal-form census covers 59,900,880,240 normalized configurations. Exactly 24 pass the 40 S_0 directions, all fail the remaining literal rank checks. An earlier restricted monomial-projection census excluded 765,275,040 configurations. This, together with the prior all-q quadratic-ratio obstruction, leaves only degree-eight ratios in the ternary m=8 case. The full-degree-eight ratio remains open at this checkpoint.

## 1. Determinant hypersurface at the even endpoint

Take a basis of K over F and form the m-by-2b polynomial matrix M(X) whose columns are det(u,s_i), r det(u,s_i), with the first b columns unscaled, the last b scaled, and u=sum_i X_i s_i. Its entries are F-linear forms in X. The two polynomial kernel vectors are e=(X,0) and f=(0,X). Over the fraction field, M has rank m: some F-rational nonzero u has rank m by validity. Its kernel is therefore exactly span(e,f).

The exterior product of the m rows, identified with an alternating two-vector using the complementary-minor identification, lies in the one-dimensional space wedge^2 ker(M). Hence every complementary minor is, up to its fixed sign, P(X) times the corresponding coordinate of e wedge f. The minors deleting two columns from the same block vanish; those deleting i from one block and j from the other are +/- P(X) X_i X_j. Initially P is in the fraction field. Since every P X_i X_j is polynomial and the gcd of these products is 1, unique factorization gives P in F[X]. It is homogeneous of degree m-2=2b-4 and nonzero. For every nonzero X in F^b, some X_i is nonzero, so the criterion is exactly P(X) != 0.

A homogeneous nonconstant factor of degree <b has a nonzero F-zero by Chevalley--Warning (one equation of degree < the number of variables; its number of zeros is divisible by the characteristic and includes the origin). Factors of a homogeneous polynomial can be taken homogeneous. Thus every nonconstant F-factor has degree at least b. Since 2b-4<2b, P is irreducible over F. Over the algebraic closure it is a scalar times the product of e distinct absolutely irreducible factors of the same degree d, ed=2b-4, permuted transitively by Frobenius. Indeed normalized factors are permuted by Frobenius; each orbit product descends to F, so irreducibility forces a single orbit with multiplicity one.

Let G be the 2-by-b matrix over K of columns s_i. It has K-rank two. Over the algebraic closure write G_j=G^(q^j) and L_j=ker G_j, for j mod m. The separable embedding decomposition of K tensored with the algebraic closure transforms M into m rows; row j is the coefficients of det(G_j X,G_j v)+r^(q^j)det(G_j X,G_j w). At every X in L_j this row vanishes. The complementary-minor identity then gives P|L_j=0. Each L_j is a vector subspace of dimension b-2. Their intersection is zero: it is Frobenius-stable, hence has a basis over F (unique reduced row echelon form descends), and a nonzero F-vector in it would contradict F-independence of the s_i.

Since L_0 is irreducible as a linear variety, one geometric factor vanishes identically on it. Since L_0 is fixed by Frobenius^m, at least e/gcd(e,m) factors vanish on it, one full orbit of step m among the cyclic factor indices. Frobenius transports these containments to each L_j.

**Linear factors.** If d=1, e=2b-4 and gcd(e,m)=2. One parity of all the factor linear forms annihilates L_0, so spans a space of dimension at most two. The other parity, its Frobenius conjugate, also spans a space of dimension at most two. All factors therefore have a simultaneous kernel of dimension at least b-4>0 when b>=5. It is Frobenius-stable and has a nonzero F-vector, impossible for anisotropic P.

**Quadratic factors.** We use the following elementary lemma, including characteristic two. Over an algebraically closed field, an absolutely irreducible quadratic form on n variables that vanishes identically on a vector subspace of dimension n-2 has a fixed singular radical of dimension at least n-4, contained in every such subspace. In odd characteristic quotient by the radical of the polar form. If its rank is s, a totally singular subspace projects to dimension at most floor(s/2), so n-2 <= n-s+floor(s/2), hence s<=4. Irreducibility gives s>=3. For s=3 or 4 the bound is equality and every such subspace contains the full radical. In characteristic two quotient by the singular radical R_0={v:B(v,-)=0,Q(v)=0}, where B is polar. On the quotient the polar radical is zero or one dimensional (Q on the original polar radical is a square of a linear form). If zero, the same symplectic bound gives rank <=4, and irreducibility excludes ranks zero and two. If one dimensional, it is nonsingular for Q, so a totally singular subspace projects injectively into the symplectic quotient of rank s and has dimension <=s/2. Then n-2 <= n-s-1+s/2, so s<=2. Irreducibility excludes s=0. In both allowed cases the bound is equality, proving containment of R_0 and dim R_0>=n-4.

For d=2, e=b-2 and gcd(e,m)=gcd(b-2,2). If b odd, all factors contain L_0, and by conjugacy every factor contains every L_j. The lemma gives a nonzero common vector in all L_j, contradiction. If b even, one factor contains every even L_j and its conjugate contains every odd L_j. Their radicals have dimension at least b-4 each, so intersect in dimension at least b-8>0 for b>=10, again contradiction. At b=5 the only possible geometric factor counts left are e=1 or e=2. This proof uses neither a genericity assumption nor a finite search. It does not exclude the norm-cubic or absolutely irreducible sextic cases.

## 2. Quartic-ratio normal form (all q)

Assume b=5,m=8, E=F_(q^4), r of degree four. Validity implies S+rS+tS direct for every t outside D. In particular take t in E\D, giving F-dimension 15 in the E-span of S. This span must be K^2 of E-dimension four. The unique E-relation on an F-basis of S has coefficients of full F-rank four. Otherwise put its coefficients in an F-hyperplane V of E. There is c!=0 in V intersect r^(-1)V (dimension at least two), so c^(-1)V contains D and equals D+Ft for some t outside D. Scaling the relation into this space contradicts the third-translate condition.

An F-basis change makes the relation (alpha_1,...,alpha_4,0), alpha_i an F-basis of E. Let S_0 be the span of the first four columns. Its E-span U_0 is a hyperplane of K^2 over E. Under the nondegenerate E-alternating form Tr_(K/E) det, U_0=z^perp for nonzero z, and its unique K-line is Kz. If nonzero u in S_0 lies in Kz, then det(u,U_0) is in a scalar E-line, and det(u,S_0)+r det(u,S_0) has F-dimension <=4. Adding s_5 and r s_5 contributes at most two more, contradicting rank eight. Thus S_0 misses Kz. Normalize Kz vertical and U_0=E x K by a K-linear transformation. Projection of S_0 to E is now bijective.

Choose the trace-dual basis beta_i to alpha_i. The identity x=sum alpha_i Tr_(E/F)(beta_i x), comparing coefficients of its linearized polynomial, gives sum alpha_i beta_i^(q^k)=delta_(k,0) for k=0,1,2,3. Set gamma_i=beta_i^q. Parameterize S_0 by x=sum gamma_i c_i with c_i in F. The forms x,x^q,x^(q^2) annihilate the E-relation alpha, and are E-independent by the Moore determinant (or root bound for a nonzero linearized polynomial of degree <=q^2). They form the complete three-dimensional E-rowspace of U_0. Thus the first projection is p(x)=sum p_k x^(q^k), p_k in E, and the second is f(x)=sum f_k x^(q^k), f_k in K. The E-linear map of three formal coordinates to E x K has rank three. Normalize the first nonzero p_h to 1, subtract f_h p from the second coordinate, and scale the second so the earlier remaining coefficient is 1. The other is omega outside E by rank three. The first projection must be a permutation of E. Since s_5 is outside U_0, subtract an S_0 vector to remove the E-part of its first coordinate in the basis (1,omega) of K/E, then scale by a ground scalar. This proves the claimed normal form with b_0 ranging over projective E* and unrestricted y.

For any such normal form, rank six for the S_0 part of each projective S_0 direction is automatic. Indeed if det(u,v+r w)=0, u!=0 and u,v,w in S_0, then v+r w=t u with t in E by the first coordinate. The coefficient vector of this E-relation is in the F-span of 1,r,t of dimension <=3. The only possible nonzero E-relations on S_0 have full coefficient rank four, so the vector is zero. Its coordinate with nonzero coefficient of u forces t in D, and v,w are F-multiples of u. This proves the six-rank assertion without a search.

For each projective u in S_0 let W_u=det(u,S_0)+r det(u,S_0), of dimension six. Write d=det(u,s_5). The full rank-eight condition on this u is precisely d outside the union of lambda^(-1) W_u for all projective lambda in D*: a nontrivial dependence of d,rd modulo W_u is exactly lambda d in W_u. If all these conditions pass, the remaining projective directions of S are s_5+s(x), x in E, for which the determinant rank-eight check uses just the four S_0 basis columns and their r multiples; the omitted s_5 column is in their F-span. These two tests decide validity without heuristics.

## 3. Restricted ternary census and full-census algorithm

The first restricted implementation [quartic_moore53.cpp](../sims/quartic_moore53.cpp) treats p(x)=x and the exponent pairs (1,2),(1,3),(2,3), which cover all monomial projections by reparameterization. K is represented in little-endian base-three polynomial coordinates. The first monic degree-eight polynomial in the indicated scan for which X has a full multiplicative cycle is X^8+X^3+2 (lower code 29). The full cycle certifies irreducibility: every nonzero residue is a power of an invertible X, hence the quotient is a field. E consists of 0 and powers of X^82. There are 72 degree-four elements; projective linear fractional transformations give three ratio classes with representatives 450,846,2211. Scaling D does not change the rank criterion. Domain rescaling x->a x, a in E*, followed by diagonal ambient scaling, changes omega to omega*a^(q^j-q^i). Its cosets have 162,648,162 representatives outside E for the three pairs, respectively. For each, the code tries all three ratio classes, 40 first-coordinate projective multipliers, and all 6561 second coordinates.

| Exponents | omega representatives | tuples | passing 40 directions |
|---|---:|---:|---:|
| 1,2 | 162 | 127545840 | 0 |
| 1,3 | 648 | 510183360 | 0 |
| 2,3 | 162 | 127545840 | 0 |
| Total | 972 | 765275040 | 0 |

Executed with g++ -O3 -std=c++17. For (1,3) the complete disjoint job ranges were [0,250), [250,525), [525,648); the other pairs were full runs. All rank-six basis assertions and enumeration assertions passed. No candidate survives even the S_0 tests. This is exact finite computation, not a fully Lean-formalized enumeration.

The new [quartic_full53.cpp](../sims/quartic_full53.cpp) enumerates all permutations p in the unrestricted normal form. It chooses the first nonzero coefficient as one and tests p(x)!=0 for each of the 40 F-projective directions; linearity then gives bijectivity. Domain rescaling by a in E* and coefficient Frobenius q^k act by

    p_l -> p_l^(q^k) a^(q^l-q^h),
    omega -> omega^(q^k) a^(q^j-q^i),
    r -> r^(q^k) (then normalize its PGL_2(F) class).

Ground scalars in a act trivially. The program enumerates p modulo these transformations (k=0..3), and for each representative enumerates (omega,r-class) modulo its stabilizer (k=0..7). The transformations form a finite group action; the exact visited orbit tables cover every permutation and all 6480*3 pairs over each representative. The enumeration gives 3753 projective permutations, 35 p-orbits and 228246 jobs (covering 72958320 unnormalized p,omega,r-class tuples). Each job has 262440 distinct b_0,y candidates, for a reduced census of 59900880240. The direct determinant implementation is running as an independent comparison; the complete census already finished using the exact quotient method below.

## 4. Fast exact quotient method and complete ternary quartic exclusion

This second algorithm avoids computing determinant six-spans for each omega. It also gives an all-q exact criterion expressed entirely in the quartic field E. Write the three Moore coordinates of a parameter x as U(x)=(x,x^q,x^(q^2)). Under the E-linear isomorphism (p,f):E^3 -> E x K, S_0+r S_0 corresponds to the F-space of triples

    (X,Y,Z) = (a+r b, a^q+r b^q, a^(q^2)+r b^(q^2)), a,b in E.

Put c=(r^q-r)/(r^(q^2)-r^q), which is defined since r has degree four. From X^q-Y=(r^q-r)b^q and Y^q-Z=(r^q-r)b^(q^2), we get the exact characterization

    Q(X,Y,Z) = Z-(1+c)Y^q+c X^(q^2) = 0.

Conversely the first two coordinates determine b^q=(X^q-Y)/(r^q-r) and a=X-r b, and this equation gives precisely the third, proving both directions. Let L(t)=t-(1+c)t^q+c t^(q^2); its kernel is exactly D (it contains D and the nonzero polynomial has degree q^2), so J=L(E) has dimension two over F. For x!=0, Q(t U(x))=x^(q^2)L(t).

For u=s(x) in S_0 and a nonzero c_5 in D, the forbidden relation with s_5 is w_0+c_5 s_5=t u for some w_0 in S_0+r S_0, t in K. Write t=t_0+omega*t_1 and s_5=(b_0 omega,y). Its first coordinate forces t_1=c_5 b_0/p(x). In Moore coordinates the relation becomes

    W=t_0 U(x)+c_5 H,   p(H)=0,
    f(H)=omega*(b_0/p(x))*f(U(x))-y.

The E-linear isomorphism determines H uniquely. Since W belongs to S_0+r S_0 precisely when Q(W)=0, the relation exists exactly when Q(c_5 H) belongs to x^(q^2) J. It suffices to check projective c_5 in D*, as Q is F-linear. The c_5=0 case is the already-proved six-rank property. Thus the absence of these relations is exactly the original rank-eight test on u.

Write omega^2=A+B omega and y=y_1+omega y_2 over E. In the canonical f coordinate choice, if i,j are the two nonpivot exponents, the lift is

    H_i = (b_0/p(x)) A x^(q^j)-y_1,
    H_j = (b_0/p(x))(x^(q^i)+B x^(q^j))-y_2,
    H_h = -p_i H_i-p_j H_j.

For a fixed p,r and projective x, precompute the good pairs (H_i,H_j) in E^2 by testing Q(lambda H) outside x^(q^2)J for the four projective lambda in D (q=3). These good sets do not depend on omega. The new [quotient checker](../sims/quartic_quotient53.cpp) represents E by its 81 indexed elements and precomputes a bitset of admissible y_2 for each H_i and second-coordinate translation. It intersects the 40 translated masks for each (omega,r,b_0,y_1); this is exact simultaneous membership, not random sampling. For the surviving y_2 it reconstructs the literal K element y and checks all remaining 81 directions by the determinant rank test. The orbit enumeration is shared with the direct checker, but the first 40-direction mathematical test is different.

Completed local run: `g++ -O3 -march=native -fopenmp -std=c++17 quartic_quotient53.cpp -o quotient53; OMP_NUM_THREADS=2 ./quotient53 0 228246`. All 35 p-orbits and 228246 jobs completed, with exact output:

    SUMMARY 0 228246 total 59900880240 partial 24 full 0 checks 57
    PASS_COUNTS 35496817920 21024195552 12437068860 7361005752 4355208528 2574325618 1521743328 899619492 531021024 313163049 185380288 109387583 64538902 37989805 22345282 13135726 7725186 4541471 2672076 1572968 923129 544547 319140 185905 108358 63468 37268 21786 12681 7477 4420 2565 1474 853 524 298 159 91 51 24

The 24 partial survivors all fail the remaining literal rank checks, after a total of 57 tested directions. The first 1000 jobs independently matched the direct determinant checker's complete 40 cumulative counts. The full direct implementation is still running at this checkpoint. The unrestricted quartic-ratio branch for q=3 is therefore excluded by the proved normal form and the complete quotient computation. Only the full-degree-eight ratio remains for ternary m=8.

[Lean algebraic core](../sims/QuarticEndpoint53.lean), Lean 4.36.0-rc2: all 11 named audits pass; the five scalar identities use standard axioms only, the three exact count identities are axiom-free. The geometric normal form, rank-space correspondence and exhaustive C++ enumeration are mathematical prose and executable evidence, not an end-to-end Lean formalization. Independent nonauthor review and external priority confirmation pending. No new original problem count. The norm-cubic gate and full-degree-eight branch remain genuine mathematical frontiers.
