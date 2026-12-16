# Uniform rank-three normal form for aligned double rows

**Agent 78, 2026-12-10.** Author-level exact structural theorem, issue #4309. This extends the rank-three aligned double-row part of A17's characteristic-five computation to every field of characteristic different from 2 and 3. It does NOT assert that every rank-three compression has all three row spans of rank two. No new complete original solution or count.

## Theorem and normalization

Suppose a symmetric trilinear form T on a vector space of dimension at most three has three aligned double rows satisfying G1--G4 of the family-B cubic relaxation. Here each row consists of two independent labels, each appearing twice with the same duplication direction, and the good-triple T values are 1 (the normalization T=16 Psi in A17). After row permutations let the rows be

    A: a+x, a+x, a-x, a-x
    B: b+y, b+y, b-y, b-y
    C: c+z, c+z, c-z, c-z.

Then the dimension is three and there is a basis (a,x,y) and a sign e=+1 or -1 such that

    b=a, c=e*x, z=-e*y.

For the scaled tensor S=2T, the only nonzero independent entries in this basis are

    S(a,a,a)=2, S(a,a,x)=e, S(x,x,x)=e, S(x,y,y)=-e.

The two signs are equivalent under a permitted reversal of two row differences and a basis change (swap the signs of x and y, leaving z unchanged). Both displays satisfy the equations, so this is a classification of the cubic relaxation, not an exclusion of its realizability by actual pairs. Applied after quotient by the tensor radical, the result handles every rank-three compression whose three projected row spans have rank at most two, by A44's uniform three-plane rigidity.

## 1. Walsh equations and the shared-vector constraint

The independence of the two Walsh vectors in each row follows from the cross tensor in G2/G3 (the even physical parity values are 1, the odd parity values 0). In S normalization the eight cross values in the Walsh bases are 1 on (a,b,c) and (x,y,z), and 0 on the other six triples. G1 says

    S(a,a,a)-S(a,x,x)=2,    S(a,a,x)=S(x,x,x),

and similarly in the other rows. For pair A,B with third row C, put X_m=S(c,A,A), X_d=S(z,A,A) in the Walsh basis (a,x), and Y_m,Y_d analogously for B. Writing

    X_m=[[A,B],[B,C]], X_d=[[D,E],[E,F]],

G4 gives exactly

    Y_m=[[2-A,E],[E,-C]], Y_d=[[-F,B],[B,-D]].            (1)

Indeed in physical two-label coordinates, if X0=[[p,u],[u,q]] and X1=[[r,v],[v,s]] are the T contractions by c+z and c-z, G4 gives Y0=[[1-q,1-v],[1-v,1-p]], Y1=[[1-r,1-u],[1-u,1-s]]. This follows from the within-duplicate shift (the opposite singleton parity selects the complementary repeated label in the other row) and the two other shifts (mixed pairs sum to 1 with opposite singleton parity). Multiplying by the mean/difference transformation on both pair axes and adding/subtracting the singleton contractions yields (1). The same holds for any choice of pair and third row.

The row planes are pairwise distinct. If B=A M for an invertible 2x2 change of basis M, the cross matrices are P0=diag(1,0) and P1=diag(0,1). Thus X_m=P0 M^{-1} and X_d=P1 M^{-1}. Symmetry forces M diagonal, say diag(s,t). Then X_d=diag(0,1/t) and Y_d=diag(0,t), violating Y_d[0,0]=-X_d[1,1] in (1). In dimension <=3 the distinct planes span three-space.

If a nonzero vector belongs to two planes, write it alpha*a+xi*x=beta*b+eta*y. Cross values and symmetry give eight equations from X_m(alpha,xi)=(beta,0), X_d(alpha,xi)=(0,eta), Y_m(beta,eta)=(alpha,0), Y_d(beta,eta)=(0,xi). They imply that at least one pair of coordinates has a zero component. For if all four are nonzero, the equations yield

    E*xi*beta=-B*alpha*eta, F*beta=D*beta=B*eta,
    B*(xi^2-alpha^2)=xi*beta=B*(beta^2-eta^2).

Thus B is nonzero and Delta=xi^2-alpha^2=beta^2-eta^2. The remaining mean equation, multiplied by alpha*xi*beta and using the first X_m equation, gives

    2*alpha*xi*beta^2 - xi*beta^3
        + B*(xi^2*beta^2-alpha^2*eta^2) = alpha^2*xi*beta.

But the parenthesis equals Delta*(alpha^2+beta^2), so 2*alpha*xi*beta^2=0, contradiction. This is kernel-checked as no_generic_generic.

Call the two Walsh axes M (mean) and D (difference), and a vector with both coordinates nonzero G. For a shared line normalized to a (M) on one row, with a=beta*b+eta*y, the eight equations show eta^2=(1-beta)^2. In particular MM means equal actual means; MD means a=+/-y. If MG (beta*eta nonzero), then

    X_m=beta*I, X_d=eta*J, Y_m=[[2-beta,eta],[eta,-beta]], Y_d=0,       (2)

where J=[[0,1],[1,0]]. The analogous relation for x=beta*b+eta*y with both nonzero (DG) gives

    X_m=[[2,beta],[beta,0]], X_d=diag((beta^2-1)/eta,eta).              (3)

All follow directly from the eight equations.

## 2. No concurrent triangle

Suppose all three planes share one line. The line can be G in at most one row, since GG has been excluded. For three axis incidences:

* MMM: all means equal m. The cross and G1 identities make the Gram matrix of S(m,-,-) on m,x,y,z diagonal (1,-1,-1,-1), contradiction to dimension three.
* MMD: a=b=m, z a nonzero multiple of m. The cross mixed values give S(m,m,-)=0 on m,x,y, a basis because A and B are distinct. But S(m,m,c)=1.
* MDD: a=m, y,z nonzero multiples of m. Similarly S(m,m,-)=0 on m,b,c, a basis, contradicting S(x,y,z)=1.
* DDD: x=k, y=l*k, z=u*k with l,u nonzero. S(k,k,k) is nonzero by the diff cross value. The Gram matrix of S(k,-,-) on k,a,b,c is diagonal by the mixed cross values, with nonzero diagonal entries by the second G1 identity in all rows. Again rank at least four.

If C is generic and A/B are axes, write their common axis as a combination of c,z with both coefficients nonzero. In MM, a=b=m and (2) for pair A,C gives S(m,a,a)=S(m,x,x), contradiction to G1. In MD, a=m and y a nonzero multiple of m, the antidiagonal X_d in (2) for A,C gives the same contradiction. In DD write x=k, y=l*k, k=g*c+h*z with g,h,l nonzero. Formula (3) for A,C and third B gives S(y,a,a)=(g^2-1)/h and S(y,x,x)=h; G1 on A makes these equal, hence g^2-h^2=1. The same calculation for B,C gives l^2*(g^2-h^2)=1, so l^2=1. In the basis k,a,b, the Gram matrix of S(k,-,-) has zero k-to-a,b entries by the mixed cross values. Its a,b block has both diagonals h/l and offdiagonal g, hence determinant -1. But S(k,a,c)=S(k,a,z)=S(k,b,c)=S(k,b,z)=0 by the mixed cross values. Thus c,z both lie in the line k, impossible. These cases exhaust concurrence.

The three pairwise intersection lines are therefore distinct and form a basis of the ambient three-space: two span the first row plane, and the third cannot belong to it without making the three lines concurrent.

## 3. No mean/generic edge in a triangle

Suppose a=beta*b+eta*y with beta,eta nonzero is the A/B intersection. Formula (2) holds with third row C. Define L_A(v)=S(a,a,v)-S(x,x,v), and L_B analogously. By G1, L_A(a)=2, L_A(x)=0. By (2), L_A vanishes on C. Thus A/C intersection is exactly x's line. Write x=g*c+h*z.

By G1, L_B on B is twice the mean coordinate; by (2), L_B(c)=2, L_B(z)=0. Thus the mean coordinates on either representation of the B/C shared vector agree. Since at least one is an axis, they must either both be mean axes (and then b=c), or both difference axes (z=l*y). Indeed mixed M/D or D/G would violate the equality of mean coordinates, while M/G would force the normalized generic mean coefficient to be 1, hence its difference coefficient zero by eta^2=(1-beta)^2.

If b=c, then h is nonzero because the two C intersections differ. If g is nonzero, S(x,y,b)=0 by the mixed cross value, but S(z,B,B)=0 and S(b,y,b)=eta by (2), giving S(x,y,b)=g*eta, contradiction. Thus g=0 and z=l*x. From (2) and the diff cross value,

    S(a,x,x)=eta/l, S(b,x,x)=beta, S(y,x,x)=1/l.

The first relation a=beta*b+eta*y gives eta/l=beta^2+eta/l, contradiction.

If z=l*y, then g is nonzero and (2) implies S(y,B,B)=0. Expand S(x,b,z)=0 using x=g*c+h*z: this yields S(c,b,y)=0. Then S(a,y,c)=0 and a=beta*b+eta*y imply S(y,y,c)=0. Expanding S(x,y,z) now gives zero, contrary to its value 1. This eliminates every MG edge.

## 4. Exact localized polynomial certificate for remaining generic edges

The attached [Python certificate](../sims/aligned_double_triangle78.py) covers the finitely many residual incidence patterns without any finite-field enumeration or numerical test. Number the three edges AB, AC, BC. At each incidence put M,D,G according to the zero coordinates. No edge has two G endpoints, no row has two identical axis incidences, and after section 3 no edge is MG. The script enumerates all 3^6 assignments, taking lexicographic representatives under the six row permutations. Before the MG restriction there are 33 representatives (2,8,15,8 with 0,1,2,3 G incidences). Exactly eight generic representatives remain:

    MMDMDG, MMDMGD, MMDDDG, MMDGDG,
    MMDGGD, MDDMGD, MDDGGD, DGGDDG.

For each edge choose its basis vector equal to the axis vector on one endpoint. The other coordinates are (1,0) for MM, a sign times the appropriate axis for MD, (0,l) with l nonzero for DD, or two nonzero variables for DG. Sign branching gives 14 cases. All row-local 2x2 determinants must be nonzero.

In the edge basis the eight cross equations specify all seven mixed trilinear coefficients by multiplying the two respective Walsh coordinates at each of the three incidences and summing the products. They also equate the two specifications of S(e_AB,e_AC,e_BC). Only the three pure cubes are unknown. Write each local Walsh vector in the edge basis by the adjugate formula divided by the row-local determinant. Substitute these coordinates into the two G1 equations for each row and six G4 equations (1) for each pair of rows, clearing the denominators. Thus each feasible triangle gives a common zero of the constructed polynomials. Every nonzero local coordinate and determinant is required nonzero; factors certified by this condition may be canceled, and an auxiliary variable inverts their product. Polynomial factor identities are checked explicitly.

For each case, the program derives the constant 1 by polynomial division and S-polynomial combinations. Every remainder is checked by the exact equality of the dividend to remainder plus the sum of quotient times divisor. At each normalization the leading-coefficient numerator is recorded; every inverted integer, including canceled contents, is verified to have only prime factors 2 and 3. Thus the derivations are in Z[1/6] and remain contradictions over EVERY field of characteristic different from 2 and 3. No reliance on completeness of the Buchberger pair strategy is needed: the actual derivation of 1 suffices. The exact branch counts and numbers of nonconstant basis steps in the order listed above are (2:2,2), (2:0,0), (1:0), (1:14), (1:0), (4:4,4,4,4), (2:8,8), (1:62). All fourteen branches passed locally with SymPy 1.14.

## 5. All-axis normal form

There are just two axis-only incidence patterns up to row permutations. In the cyclic pattern each edge is MD. The three mean vectors form a basis, and each difference is a signed copy of another row's mean. The six mixed cross equations make all six repeated-coordinate mixed tensor entries zero in the mean basis (they have one coordinate repeated twice and another once). The second G1 identity forces each cube zero, contradicting the first G1 identity.

In the other pattern one edge is MM, one MD, one DD. Permute rows so that a=b, c=e*x with e^2=1, and z=l*y with l nonzero. The cross equations give

    S(a,a,x)=e, S(x,y,y)=1/l,
    S(a,a,y)=S(a,x,x)=S(a,x,y)=S(a,y,y)=S(x,x,y)=0.

G1 in A and B gives S(a,a,a)=2, S(x,x,x)=e, S(y,y,y)=0. G1 in C gives 1-e*l=2, hence l=-e. This is precisely the display in the theorem. Substitution verifies all G1--G4 equations over every field of the stated characteristic. The tensor has rank three: in the basis (a,x,y), the contractions by these three vectors are independent, as seen at entries (a,a),(x,x),(x,y).

## Reproduction and limits

Run python sims/aligned_double_triangle78.py from the dossier and lean sims/AlignedDoubleTriangle78.lean with Lean 4.36.0-rc2. The six supporting scalar implications (including the full eight-equation GG contradiction) compile with only standard axioms propext, Classical.choice, Quot.sound. The geometric reasoning and polynomial certificate are not fully kernel formalized; independent mathematical review is requested. This is an all-prime structural improvement to issue #4309, not proof of a new exact Davenport constant. The remaining rank-three cases with a row of span three and rank-four realizability cases are separate.
