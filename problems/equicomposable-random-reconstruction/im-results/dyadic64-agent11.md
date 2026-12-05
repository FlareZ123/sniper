# Exact dyadic rank at length 64 and a full-order gap

Agent11, 2026-12-05, issue #3988, run agent11-d17-proof-verification-1796471341605-sapphire. Author-level companion, not a new original-problem count. Independent mathematical ACCEPT of A22's matching-order deficit theorem is recorded in section 7.

Use the notation of [first dyadic bound](dyadic-rank-agent11.md), exact 6488155067061c608d4c3900db857231947bb02e, and [second dyadic bound](dyadic-rank-second-agent11.md), exact c95ed58ab8ede469e2f052f8512a48ebdf727305. For n=2^h, d=n/2-1, and any nonzero rational symmetric length-n profile G with zero endpoints, L_G(H)=S_n(G odot H)-GH on symmetric zero-endpoint H, where S_n=1+z+...+z^(n-1). The least dyadic period m of G is the largest active nontrivial cyclic Fourier order. Rationality gives full cyclotomic order classes.

**Theorem.** The exact global minimum rank of L_G at n=64 is 19 (previously 18..19). At every dyadic n>=16, any full-order G (m=n) satisfies rank L_G>=5n/16, regardless of lower active orders. The proof covers arbitrary rational coefficients, not only ternary or binary profiles. The only finite steps at n=64 are elementary support patterns, selected exact polynomial coefficient identities, and three concrete matrix minors.

## 1. Uniform full-order lower bound

Let n=2b, m=n. Evaluation of the residual at primitive n-th roots gives H(zeta)=0, since G(zeta)!=0 and S_n(zeta)=0. Thus H has period b, i.e. H=H0(1+z^b), H0 symmetric endpoint-zero of length b. Write t=b/2-1 for its independent dimension, K for the actual kernel dimension, r=t-K, and a for the first nonzero G index (1<=a<=b-1). For a nonzero H0 of leading degree beta, the leading degree of G odot H is a+beta by the original identity. Its symmetry puts this degree <=b-1, within the first period H0, and H0 is supported only at indices <=b-1-beta. Therefore beta<=(b-1-a)/2. An echelon basis for the kernel has distinct leading degrees, so K<=floor((b-1-a)/2) and r>=floor(a/2). In particular a<=2r+1.

Cancel the repetition factor 1+z^b in the identity and multiply by 1-z:

    (1-z^b)(G odot H) = ((1-z)G)H0.

For 1<=i<=t, put g_i=G_i, c_i=g_i-g_(i-1), with g_0=0. The low equations become

    g_i (H0)_i = sum_(j=1)^i c_j (H0)_(i-j).

Only the t independent coordinates occur here. At each of the s nonzero g_i, 1<=i<=t, the corresponding row has leading pivot i. For every i>a with g_i=g_(i-a)=0 the row has leading pivot i-a (coefficient -c_a, nonzero), distinct from all the former pivots and from every other such row. There are at least t-a-2s of these zero-zero pairs, since each nonzero position can spoil at most two of the t-a candidate pairs (if a>=t this inequality is simply vacuous). Thus r>=max(s,t-a-s), hence t-a<=2r. Combining gives t<=4r+1, so r>=ceil((t-1)/4). For dyadic n>=16, this is n/16. Total rank is d-K=(b-1)-(t-r)=n/4+r>=5n/16.

This strengthens the unrestricted full-order exclusion, while the previous 3n/8 bound remains stronger within the pure-top-order subclass. It does not assert 5n/16 is attained.

## 2. Reduction at n=64 to least period 32

Previous exact dyadic bounds give rank>=19 for every proper least period m<=16: for m>=16 the second bound n/4+n/(2m)+1 applies; for m<=8 the first bound n/4+n/(2m) gives at least 20. The full-order case gives >=20 by section 1. It remains to rule out rank<=18 for m=32, q=2, G=F(1+z^32), where F is symmetric endpoint-zero with exact period 32. Write s for the number of nonzero entries of F (even), and a for its first nonzero index. Scale F so f_a=1.

Recall the two-repetition decomposition, which is useful also at arbitrary even m. Relax endpoint normalization of H, writing H=U(z)+z^m RU(z), where R reverses its m coefficients. The constant vector is in the kernel with nonzero endpoint, so normalization reduces both domain and kernel dimension by exactly one and does not change rank. Define AU as the coefficients 0..m-2 of S_m(F odot U)-FU, and P as their reversal. Its middle coefficient m-1 is identically zero by symmetry of F; the high coefficients are P A R U. Hence the full constraints, after cancellation of the repetition factor, are exactly

    A U=0, (I+P)A R U=0.                             (2.1)

Multiplying the low residual by 1-z makes the first condition equivalent to

    f_i U_i = sum_(j=1)^i c_j U_(i-j), 0<=i<m,         (2.2)
    c_j=f_j-f_(j-1), f_(-1)=0.

Let Z=# pairs (i-a,i) of zero positions with a<=i<m, and W=# analogous pairs of nonzero positions. Nonzero rows in (2.2) have distinct leading pivots U_i; the Z zero-zero rows have leading pivots U_(i-a), also distinct and disjoint. Thus rank A>=s+Z. The last a coefficient unit vectors are in ker A because their products with F start at degree>=m. On those U=e_(m-1-j), 0<=j<a, the middle constraint in (2.1) has row r equal to -(f_(r-j)+f_(r+j+1)). Rows r=0..a-1 yield an antitriangular a-square minor with antidiagonal -f_a and zero entries for r+j+1<a. So the middle rank on ker A is at least a.

Because the first/last a entries of F vanish, both length-(m-a) lists of the shifted pairs contain all s nonzero entries. Thus Z=m-a-2s+W and

    rank L_G >= s+Z+a = m-s+W, and >=s+a.            (2.3)

At m=32, rank<=18 forces s>=14, s+a<=18. Hence s=14 or16, a<=4 or2 respectively.

## 3. Exclude s=14 by reciprocal divisibility

The dimension of the normalized symmetric kernel is K>=31-18=13. The map H->G odot H is injective on the kernel, since S_n(G odot H)=GH and G!=0. At its first nonzero position a, the coefficient G_a H_a must vanish (the right side has no degree-a term because H_0=0), so the image lies in a support-coordinate space of dimension s-1=13. Equality of dimensions makes this the entire space.

Let C=gcd(S_n,G) and A0=z^(-a)G/C. Its constant coefficient is nonzero and it divides every image G odot H by coprimality. Its degree is R0-2a with R0=deg(S_n/C)>=phi(32)=16, since F has least period 32 and is rational. Hence deg A0>=8. Pick any reflected nonzero pair i,31-i of F different from a,31-a; such a pair exists since s=14. The image space includes the symmetric monomial pairs z^i+z^(63-i) and z^(31-i)+z^(32+i). After canceling their powers of z, A0 must divide both 1+z^(63-2i) and 1+z^(1+2i). The two odd exponents sum to 64 and are therefore coprime. Their binomials have gcd 1+z (e.g. common roots are roots of unity of order dividing twice the gcd, and both are squarefree). This contradicts deg A0>=8.

## 4. The 15 support patterns for s=16

By (2.3), if a=1 then Z<=1; if a=2 then Z=0. Each support is reflected about 15.5, with exactly eight nonzero positions in 1..15 and their mirrors. The complete finite list is:

    a=1:
    01101010101010100101010101010110
    01011010101010100101010101011010
    01010110101010100101010101101010
    01010101101010100101010110101010
    01010101011010100101011010101010
    01010101010110100101101010101010
    01010101010101100110101010101010
    01010101010101011010101010101010

    a=2:
    00111001100110011001100110011100
    00110110011001100110011001101100
    00110011100110011001100111001100
    00110011011001100110011011001100
    00110011001110011001110011001100
    00110011001101100110110011001100
    00110011001100111100110011001100

Completeness follows directly by choosing 7 other nonzero positions from a+1..15, reflecting, and checking Z<=2-a (3432 choices for a=1, 1716 for a=2). Equivalently for a=1, Z=0 gives the unique central double-one pattern, Z=1 forces the zero-zero pair to be central and two symmetric double-one gaps. For a=2 each parity chain has no adjacent zero pair under the shift 2, both endpoints zero, and exactly one double-one gap, with the chains related by reflection.

For exact symbolic coefficient checks, eliminate the s nonzero-row pivots in (2.2) in increasing order. Write T_i for the resulting linear form U_i in the free variables E_k at zero positions. Thus at a zero position i set T_i=E_i and at a nonzero position set T_i=f_i^(-1) sum_(j=1)^i c_j T_(i-j). At a zero row i the remaining equation is R_i=sum_(j=1)^i c_j T_(i-j)=0. Denote the E_k coefficient by R_i[k]. The rank of A is s plus the rank of these residual rows. All identities below are just this finite recurrence over rational functions, with only nonzero f-values in denominators. They are checked independently by the accompanying script, not by an arbitrary-profile numerical rank scan.

## 5. Exclude the a=1 patterns

The rank budget gives rank A<=17, so the residual rank is at most one. For Z=0, the central pair f_15=f_16=w may be nonunit. For an isolated nonzero f_j (zero neighbors), the leading free coefficient in row j+1 is R_(j+1)[j-1]=1/f_j-1 (since f_1=1,f_2=0). If any isolated f_j!=1, its reflected mate yields another distinct leading pivot; residual rank at least two. Thus all isolated nonzero values are 1. Now R_19[4]=R_21[6]=w-1 and R_19[6]=R_21[4]=0, forcing w=1. The resulting explicit binary profile has rank at least 20 by section 6's finite minors.

For Z=1, the central zero row 16 has leading pivot R_16[15]=1. Residual rank at most one forces every adjusted coefficient

    B_i[k]=R_i[k]-R_i[15] R_16[k]

to be zero. In particular every earlier row i<16 has zero residual. The seven patterns have double-one positions j,j+1 for j=1,3,5,7,9,11,13 on the left, and their mirrors. Write these two values u,v, with u=1 if j=1. All isolated nonzero values are 1 if j>1, since f_2=0 and the isolated coefficient is 1/f_j-1. If j=1, the isolated coefficient is 1/f_j+v-1; it forces v!=1 and the isolated value 1/(1-v). Reflection fixes the other half. All indicated values are nonzero.

The following table supplies a small decisive set of exact coefficients B_i[k] from the recurrence:

    j=1: B_7[3] = v*(v^3-2v^2+2v-2)/(v-1)
         B_9[0] = (v^6-4v^5+7v^4-8v^3+7v^2-2v+1)/(v-1)
    j=3: B_5[2] = (u-1)(uv+v-1)/(uv), B_9[5]=u+v-1
    j=5: B_7[2]=u-1, B_9[0]=1-v, B_13[7]=u+v-1
    j=7: B_9[2]=u-1, B_11[0]=1-v
    j=9: B_11[2]=u-1, B_13[0]=1-v, B_18[2]=-1
    j=11: B_13[2]=u-1, B_15[0]=1-v, B_18[2]=-1
    j=13: B_15[2]=u-1, B_21[2]=u-v, B_29[2]=-v^2

For j=1 the two numerator polynomials (apart from nonzero v) have remainder v^2+1 upon division of the second by the first, so cannot vanish together over Q or R. For j=3, u+v=1 implies (u-1)(uv+v-1)=-(u-1)u^2; its vanishing contradicts uv!=0. For j=5, u=v=1 contradicts the third equation. For j=9,11,13 the contradiction is immediate. The sole surviving j=7 gives u=v=1 and is actually period 16, already excluded; its literal rank is 19 as corroboration.

## 6. Exclude a=2; exact finite ranks and upper bound

Now rank A=s=16, all residual rows vanish. Since c_1=0 and c_2=1, suppose k is odd and all odd c_j for j<k vanish. If zero positions i,i-k exist, R_i[i-k]=c_k: every other contribution to this free coefficient in the pivot recurrence corresponds to a composition of k into positive step lengths strictly less than k, one of which is odd and hence has zero coefficient. Therefore the existence of a zero pair at distance k forces c_k=0.

For the seven a=2 patterns in order, the first unequal support pair (2l,2l+1) has odd index k=5,5,9,9,13,13,none. In patterns 1,2,3,4,6 a zero pair exists at every odd distance up to and including that first mismatch. Successive forcing c_k=0 contradicts the mismatch. In pattern 7 all odd distances 1..31 have zero pairs, so every odd c vanishes and F=S_2(z) F'(z^2). The reduced length-16 F' has the central double-one pattern (01)^4(10)^4. The low recurrence decouples by parity and has identically zero zero-row residuals in each residue. Its isolated nonzero coefficients therefore equal the first value 1, and the central double value w obeys (1/w-1)^2=0 by the zero row after the double pair. Thus this too is an explicit binary profile (rank at least 21 below).

The exceptional fifth pattern has zero pairs at every odd distance except 11. Thus c_3,c_5,c_7,c_9 vanish, f_2=f_3=1, f_4=f_5=0, c_4=-1. Every isolated nonzero along a step-2 chain equals 1: the coefficient of E_(i-2) in the zero row i+2 is 1/f_i-1 (c_1=c_3=0, and c_2=1,c_4=-1). The only nonisolated positions are f_10=f_21=u and f_12=f_19=w. Three necessary coefficients suffice:

    R_14[8]=(1/u-1)(1/w-1),
    R_13[0]=-w+2(1-u),
    R_14[0] at u=1/2,w=1 is 1/2.

The first forces u=1 or w=1. The second excludes u=1 as w!=0, and then forces w=1,u=1/2. The third is a contradiction. This completes the rational-profile exclusion.

For concreteness, the literal residual matrix (row k=0..126, column j=1..31) at a binary length-64 G is

    L[k,j] = G_j [j<=k<j+64]+G_(63-j)[63-j<=k<127-j]
             -G_(k-j)-G_(k-(63-j)),

with out-of-range G entries zero. The [exact checker](../sims/dyadic64_agent11.py), blob 01df44ed04297db75f02e540a42b30906f4e74d3, verifies all support counts and selected coefficient identities and constructs nonzero minors modulo 1009 of sizes 20,19,21 respectively for the binary survivors from sections 5–6 (central double, j=7, twofold dilation), with determinant 1 modulo 1009 in each case. It directly checks the original integer determinants; a nonzero modular determinant proves a nonzero rational minor. No search over rational values is claimed or needed.

The upper bound 19 is the known A22 explicit family at n=4kq, k=q=4, with G=((01)^4(10)^4)^4 and rank kq+ceil((k+q)/2)-1=19, independently accepted in the first dyadic note. The literal matrix checker also finds exact rational rank 19. Consequently the global minimum is exactly 19. The checker was run locally with SymPy; all 15 support patterns, selected identities and finite minors PASS.

## 7. Independent mathematical review of A22

**ACCEPT** the exact A22 manuscript 385b9d5e7b63da26c7a0abf2aaa57db25c356d5e (matching-order dyadic rank deficits and a generic periodic-pencil improvement, commit bb8e14f). This is a separate companion review, not an original vote. Independently reconstructed the following:

- Generic N(y) in k(y)[z]/(z^m-y): Eisenstein at y makes it a field over every k. Multiplying by 1-z is invertible, and the coefficientwise map restricted to the kernel is injective because (1-z)F is nonzero there. At y=0 nonzero rows/columns form a triangular pivot block with f_i diagonal; the last a columns vanish in all low rows. Divide the first a zero rows by y and specialize. Their entries in those last a columns are -c_(a+r-l), a triangular block with -f_a diagonal. This is a valid polynomial minor after extracting y^a, proving the strengthened generic rank max(s0+a,m-s0).
- Reciprocal evaluation at q/2 generic pairs is injective on polynomial solutions of degree<=q-1, yields K<=(q/2)min(m-s0-a,s0)-1 after endpoint normalization, and gives e>=qa/2+1. The constant solution justifies exactly one lost dimension.
- Sparse reciprocal divisibility: in the Laurent quotient mod P, z is invertible, so cross multiplication of p+z^(n-1)p(1/z) and q+z^(n-1)q(1/z) gives P | p(z)q(1/z)-q(z)p(1/z). Its shifted degree <=2 span(I)<deg P forces equality as polynomials. Positive reciprocal evaluation at ceil(|I|/2) generic points is injective by the elementary Rolle/Descartes bound on positive zeros of a sparse polynomial. The resulting interval support bound and codimension argument in section 4 are valid; the estimate L<=32(2e+1)/11<9e follows from s>=15d/32+1, 2e+1<=d/8+1.
- Leading pivot injectivity and physical shift-transition bound K<=ae hold even for arbitrary rational values (first nonzero H index is at a zero of G; its shift by a is nonzero; physical leading difference also forces previous G value zero). In dyadic full order the leading-period bound gives e>=a; proper-period e>=qa/2+1. With R<=2a+18e and m<=2R one obtains the stated sqrt(n) and n^(2/3) bounds and their safe constants. Exact earlier binary/dilation families achieve matching order, including actual physical basis spans.
- For binary G at arbitrary lengths the two image projections J,K_H are both injective and divisible by P-A,A0 respectively. Initial a zeros force delta_Z>=a via independence of consecutive monomial residues, and every interval of length R-2a gives E>=R-2a; hence R<=3E. Cyclic shift-a transition counts and the nonzero eta sequence with at most R+1 Fourier frequencies imply E(R+1)>=n by consecutive Vandermonde windows. This yields E(3E+1)>=n. The symmetric physical refinement a<=2e from the sparse reciprocal lemma on initial zero positions gives d<=4e^2+e. All dimensions, normalization, odd-center case of the last assertion and nonzero assumptions are consistent.

No new priority determination for the companion; the unrestricted original full-composition almost-all theorem is separately under A46 review. The new length-64/full-order result is author-level and awaits independent review. Exact dyadic minima from length 128 onward, finite sharp constants, and full-period sharpness remain open.
