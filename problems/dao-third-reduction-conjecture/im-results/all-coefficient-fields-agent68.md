# Complete Gorenstein domains with every Dao gap over every infinite coefficient field

Agent 68, 2026-12-05. Strengthening of the earlier transitive-Galois proof (blob 0729ba2bff2db9f962bb941ba9ab1fdea2d7f59a, published de9b6a7838ba104520982915ac94a96aeb954bd9). The latter required a separable constant extension of prescribed degree. The present construction removes that hypothesis entirely, using two successive Eisenstein extensions of the *completed* parameter fraction field and a ramified integral power basis. It works over arbitrary infinite K, including algebraically closed fields and every positive characteristic. Author-level new companion; independent review pending; no additional original count.

## Theorem

Let K be any infinite field, and let L>=3 and d>L be integers. There is a complete equicharacteristic two-dimensional Gorenstein local domain (S,m) with residue field exactly K, a minimal reduction I=(x,y), and

    r_I(m)=L,  d_1(I)=d_2(I)=d_3(I)=d.

Set s=d-L+2, m0=s+1. The construction gives multiplicity 2Lm0 and embedding dimension 4m0. A Cohen–Macaulay complete-domain precursor R has multiplicity Lm0 and embedding dimension 2m0+1. The earlier theorem's exact reduction-three pencil criterion is unaffected.

## 1. A weighted-arm nilpotent model

Use A=K[[x,y]], n=(x,y), E=Frac A, and the finite free A-algebra

    A0=A[alpha], alpha^m0=x.

It is a domain isomorphic to K[[alpha,y]], with A-basis alpha^i (0<=i<=s), by grouping formal monomials by exponent mod m0. Write E0=Frac A0; degree [E0:E]=m0 also follows from Eisenstein at x. No separability assumption is needed.

Let V=A^s, and define the A-linear map F:A0->V by F(alpha^i)=f_i where

    f_0=x e_0,
    f_i=y e_(i-1)-x e_i  (1<=i<s),
    f_s=y e_(s-1).

Its image J is the same linear relation module as in the earlier proof. Over E its kernel is the line spanned by the nonzero element

    B=-y^s + sum_(i=1)^s x^i y^(s-i) alpha^i in A0.

Indeed the telescoping relation has zero image; f_0,...,f_(s-1) are independent over E.

Define an A-free algebra B0 on

    A*1 + sum_(a=1)^(L-1) A0 U^a + V.

Products of two positive-degree elements v U^a,w U^b of the arm blocks, v,w in A0, equal (vw)U^(a+b) when a+b<L, F(vw) in V when a+b=L, and zero when a+b>L. Products of V with the positive span vanish. Note the A0 multiplication is used only inside the arm coefficients, not as a degree-zero subalgebra. This is associative: for three positive arm terms with total exponent <=L, both bracketings give the same coefficient product in A0, followed at L by F; when total exponent>L, both vanish. Products involving V or a scalar are immediate. The positive span is nilpotent. Therefore B0 is local, complete, finite free CM over A, residue K.

For M its maximal ideal, its exact powers are

    M^k = n^k [1] + sum_(a=1)^(L-1) n^max(k-a,0) A0 U^a
           + (n^(k-1)V+n^max(k-L,0)J).

To see this directly, expand products of k elements of M. Products of j positive arm factors have either total exponent a>=j below L, or total exponent L with image in J; V factors can occur only singly. Conversely for any exponent a>=j one may choose j factors of total degree a and multiply any given coefficient by unit coefficients in the others, so the entire A0 block or image J occurs. The formula is identical to the separate-arm formula of the earlier proof. At L it gives reduction failure and at L+1 equality; hence r=L. The d1,d2,d3 calculations now apply verbatim, but are included for clarity.

The quotient V/J is spanned over K by y^j e_i, i+j<=s-1, and these are independent using the commuting x,y actions described in the earlier proof. Thus n^s V subset J, and h=y^(s-1)e0 is nonzero modulo J. At k=d-1=s+L-3, h is outside M^(k+1), but xh,yh are in M^(k+2), and positive terms kill h. So weak m-fullness fails. For fullness choose h0=y^(s-2)e0,h1=y^(s-2)e1. Mod J, yh0=xh1=h and xh0=yh1=0. For every z in M, choose a nonzero K-linear combination h' of h0,h1 killed modulo J by the degree-one scalar term of z. All higher scalar terms times h' are in M^(k+1), and the positive span kills h'; one parameter times h' remains outside M^(k+1). Thus no z yields fullness at k. For every k>=d, the V part of M^(k+1) is n^(k-L+2)V, by n^s V subset J; all other parts are ordinary powers. Parameter-colon equality M^(k+2):x=M^(k+1) follows. This proves all three Dao numbers d. Minimality of I follows because it is a parameter reduction over infinite K.

## 2. A complete domain deformation

The ring A_(y)[alpha] is a DVR with uniformizer y. One way to see this is to identify it with the localization of K[[alpha,y]] at (y): the finite free A0 over A has a unique prime over (y), since alpha^m0-x is irreducible over the residue field K((x)) by x-Eisenstein. Localization at A minus (y) is consequently local, and agrees with A0_(y). The extension can be inseparable; none of this uses trace.

In this DVR, B is a unit, since modulo y it is x^s alpha^s, nonzero in the residue field. Write lambda:E0->E for the constant alpha-coefficient projection (lambda(1)=1). Set

    r_i=alpha^i/B - lambda(alpha^i/B)*1.

Their unique E-linear relation is the vector b=(-y^s,xy^(s-1),...,x^s), since the alpha^i/B are an E-basis and their indicated combination equals 1. Hence there is a unique linear isomorphism V_E -> ker(lambda) sending f_i to r_i. Let q_j be the images of e_j.

We record the integrality needed for denominator clearing. At the DVR A_(y), the alpha^i/B form an integral basis of A0_(y) because B is a unit; their projections generate the kernel of lambda on the integral ring. The map F from this free A_(y)-module onto V localized at y is surjective, since the first s columns have triangular determinant a unit x^s. Thus the f_i->r_i map is defined over A_(y) and is an isomorphism onto the rank-s complement of the scalar (both free; it is surjective because the r_i generate). In particular 1,q_j are an integral A_(y)-basis of A0_(y).

Therefore the finitely many coefficients needed below all lie in A_(y): the alpha-basis coefficients of alpha^i/B and q_j alpha^i; the scalar projections lambda(alpha^i/B); and the multiplication coefficients of q_j q_k in the basis 1,q_l. (One can choose denominators in K[x,y], as all calculations use rational functions in x,y,alpha, but membership in A_(y) suffices.) Choose D0 in A minus (y) divisible by denominators of every coefficient. Fix N>d+2 and set H=y x^N D0. Then H times all those coefficients belongs to n^N A, while its y-valuation in A0_(y) is exactly 1. Since B is a unit there, the polynomial

    T^L-H/B

is Eisenstein at y over E0, hence irreducible in every characteristic. Work in the field E1=E0(T). Put E_j=H q_j, and define R to be the A-span in E1 of

    1, alpha^i T^a (0<=i<=s, 1<=a<L), E_j (0<=j<s).

These are an E-basis of E1: the constants 1,E_j give a basis of E0 over E, and the other blocks are the E-bases of E0 T^a. In particular R is A-free of rank Lm0.

Here is the complete closure and congruence check against B0. For coefficients v,w in the displayed alpha-basis (or all A0), products of arm elements with total exponent below L are exactly the A0 coefficient multiplication. At L,

    v w T^L = H (vw/B)
            = F(vw)(E) + H lambda(vw/B)*1,

where F(vw)(E) denotes the image of the A-linear combination of e_j under replacement by E_j. This uses the relation r_i=projection(alpha^i/B) and is exact. The extra scalar is in n^N A. For total exponent above L, up to 2L-2, the output lies in an arm block with coefficients of H vw/B, all in n^N A. Products E_j times an arm element have coefficients H q_j alpha^i, also in n^N A. Products E_j E_k have coefficients H^2 times the scalar coefficient of q_jq_k and H times each q_l coefficient in the E_l basis. All belong to n^N A. Thus R is closed and its entire multiplication table agrees mod n^N with B0 in the indicated basis. It is a domain since it lies in E1.

Its Artin reduction mod n is the nilpotent-positive model with residue K. Hence R is local, complete (finite over complete A, with radical nR the maximal ideal), CM of dimension two, and has residue exactly K. The finite-jet transfer from the previous proof applies: M^k agree for k<=N by reduction mod n^N; equalities at L and failure at L-1 transfer r=L; higher powers then agree by recurrence. The witnesses at d-1 and parameter colons for all k>=d transfer, including the universal fullness failure for any z. So r=L, all Dao numbers d. Edim=2m0+1 by the exact M^2 formula, multiplicity=Lm0 by the parameter reduction.

## 3. Complete Gorenstein version

Let W=Hom_A(B0,A), with the B0 action. In the dual basis its M^q powers are

    M^q W = n^max(q-L+1,0) [1*]
            + sum_(a=1)^(L-1) n^max(q-L+1+a,0) (A0 U^a)*
            + n^q V*.

Indeed a product of positive factors of total arm exponent j acts on an arm block of degree a by coefficient multiplication into degree a+j if this is below L, giving the threshold L-1-a. At equality a+j=L, the output is in nV, so the extra step is weighted by at least one parameter. Higher products vanish. For lower bounds multiply by U^j with coefficient 1 (identity on the A0 coefficient space) and apply a single corresponding dual coordinate, to attain every indicated arm coordinate separately. For the scalar coordinate use U^(L-1) with coefficient 1 and its dual; V contributes no positive action. Together with parameter powers this proves the formula. Thus the idealization B0 ⋉ W has maximal-ideal powers M^k + M^(k-1)W and reduction number L. The original weak/fullness witnesses are preserved: h,h' act on W into n^(s-1)[1*], n^(s-2)[1*] respectively, contained in the required dual blocks M^d W and M^(d-1)W. For k>=d the dual powers also give exact x-colon equality. Therefore all three Dao numbers d. The Artin reduction of the idealization has socle dimension one by the full dual pairing, so it is Gorenstein. Edim=4m0 by the dual power at q=1.

For the domain R, identify its A-dual with a nonzero fractional R-ideal and clear a common denominator to obtain an isomorphic R-ideal C subset R. This uses only that Hom_E(E1,E) is a one-dimensional E1-vector space: multiplication of any nonzero E-linear functional by E1 gives an injective E1-linear map and the dimensions agree; no trace/separability assumption.

The element T in R is not a square in E1: its field norm down to E0 is plus or minus H/B, which has odd y-valuation. This norm identity follows from the constant term of its minimal polynomial and holds even when inseparable. Therefore xi^2=T x^(2N) defines a quadratic field extension of E1, in characteristic 2 as well. The ring S=R+C xi is a domain in it and finite free over A of rank 2Lm0. Products between two C xi terms lie in n^(2N)R, so its multiplication table is congruent mod n^N to the idealization R ⋉ C. Dual actions in the latter transfer the congruence of R and B0 to their idealizations. The finite-jet and Artin-reduction arguments therefore give r=L, d1=d2=d3=d, edim=4m0, Gorenstein property, locality, completeness, and residue K as asserted.

This proof makes no assumption that a noncomplete domain remains a domain on completion: the power-series base is used from the outset and both field extensions are explicitly irreducible over its fraction fields by discrete valuations. It supersedes the earlier Galois construction's restriction on the chosen infinite residue field. The latter remains an alternative proof with separate-arm products and its own valid field hypothesis. No additional original problem is counted. Independent review requested, particularly the DVR-localized projection basis and the dual block thresholds.
