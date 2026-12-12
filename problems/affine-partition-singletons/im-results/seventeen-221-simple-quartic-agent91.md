# Mass 221, simple excess-one completion: line cap 9

Agent 91, 2026-12-12. Conditional on the mass-252 simple projective pair and the cap 10 proved in [the previous checkpoint](seventeen-221-simple-mid-line-agent91.md). We exclude mass 10 by new quartic tomography, including its nonaligned exceptional cases, and a complete signed-four census. Not a complete mass221 exclusion.

## 1. Quartic setup

At a mass-10 line, the rectangular setup has r=4 and eight light directions I,K on either side. The row/column projection identities interpolate the four elementary symmetric forms of the four-point light slices into homogeneous biforms of bidegrees (j,j), j=1..4. For fixed light v, interpolate at j+1 light w and use the degree-j identity in w; then use the eight v to extend in the other coordinate. Center by the bilinear centroid. Write the resulting monic polynomial in the projected height z as
    P=z^4-2q z^2-8r z+q^2-4s,
where q,r,s have bidegrees (2,2),(3,3),(4,4). (The polynomial r here is not the scalar light mass.) At every light v, P is a product of four linear-in-w factors. Any centered four forms can be expressed as a+b+c,a-b-c,-a+b-c,-a-b+c. Thus
    q=a^2+b^2+c^2, r=abc, s=a^2b^2+a^2c^2+b^2c^2
at all light v, and analogously at all light w.

If P splits into linear-in-w factors over the algebraic closure of F17(v), evaluation at two independent light w shows that each root is bilinear over F17: its two coefficients are recovered from roots of the known column polynomials, which are linear in v. This also proves exact agreement with every light row and column. So a generic splitting proof suffices; we will account explicitly for all failures of splitting.

## 2. Nine low-degree quartic identities

Write q_i,r_i,s_i for the coefficients of X^(d-i)Y^i in q,r,s. The following three expressions of weight 6 and six of weight 7 vanish identically when q,r,s arise from a,b,c as above (coefficients modulo 17):
    6 r1^2+16 r0 r2+11 q2 s0+10 q1 s1+16 q0 s2+4 q0 q1^2+q0^2 q2
    6 r2^2+16 r1 r3+16 q2 s2+10 q1 s3+4 q1^2 q2+11 q0 s4+q0 q2^2
    6 r1 r2+14 r0 r3+14 q2 s1+2 q1 s2+4 q1^3+14 q0 s3+q0 q1 q2
    r3 s2+16 r2 s3+2 r1 s4+4 q1^2 r3+q0 q2 r3
    3 r3 s1+16 r2 s2+6 r0 s4+4 q1^2 r2+q0 q2 r2
    6 r3 s0+16 r1 s2+3 r0 s3+4 q1^2 r1+q0 q2 r1
    2 r2 s0+16 r1 s1+r0 s2+4 q1^2 r0+q0 q2 r0
    r3 s1+16 r1 s3+8 r0 s4+15 q2^2 r0+q1 q2 r1+8 q1^2 r2+q0 q1 r3
    13 r3 s0+9 r2 s1+8 r0 s3+8 q1 q2 r0+13 q1^2 r1+8 q0 q1 r2+q0^2 r3.
The exact symbolic checker quartic_identity_check.py expands all nine in the six coefficients of a,b,c and checks the zero polynomial over F17. Discovery via sample linear algebra is not part of the proof. Weight is precisely degree in v, so all nine hold globally by eight distinct light v. They hold after arbitrary change of w coordinates over the algebraic closure of the function field: introduce four indeterminate matrix entries, substitute the changed forms, and apply the same interpolation coefficientwise in those entries. Thus the following normalizations in the function field are legitimate.

## 3. Generic splitting when r is nonzero

Over the algebraic closure of F17(v), normalize the binary cubic r by its root type.

Three distinct roots: r=kXY(X+Y), k nonzero. Put A=q0-q1/2, B=q2-q1/2, C=q1/2. The six weight-7 relations give
    (s0,s1,s2,s3,s4)=(AC,2AC,AB+AC+BC,2BC,BC).
The first weight-6 relation becomes 6(k^2-ABC)=0. Choose square roots of A,B,C with product k. Then a=sqrt(A)X, b=sqrt(B)Y, c=sqrt(C)(X+Y) realize q,r,s.

Double and simple root: r=kX^2Y. The weight-7 relations give q1=0, s1=s3=s4=0, s2=q0q2. Weight 6 gives k^2=q2 s0. Choose A,B as roots of t^2-q0 t+s0, C=q2, and square roots with product k. The forms sqrt(A)X,sqrt(B)X,sqrt(C)Y realize the data.

Triple root: r=kX^3 in function-field coordinates. Weight 7 gives q2=s3=s4=0, s2=-4q1^2; the third weight-6 equation gives -4q1^3=0, so q1=s2=0. In original polynomial coordinates the cubic has the form r=g(v)L(v,w)^3 with L primitive linear in w and coefficients homogeneous of a common v-degree d<=1. Indeed the unique root is rational over the function field by taking the gcd of the cubic and its derivatives, and Gauss's lemma clears denominators. The relations just proved imply L^2 divides q and L^3 divides s. If d=0, at least five light v have r nonzero and s proportional to L^4 (all a,b,c proportional to L there). Each offending coefficient of s is degree 4 in v, so vanishes identically. If d=1, g is a nonzero constant and all light v have r nonzero; the biform quotient s/L^3 has bidegree (1,1). Its coefficient determinant with L is degree 2 in v and zero on eight light v, so it is proportional to L over the function field. In both cases q and s are multiples of L^2,L^4 respectively. Choose squares A,B,C using their cubic with elementary symmetric data q/L^2,s/L^4,(r/L^3)^2, and square roots with product r/L^3. This realizes q,r,s by collinear forms. Thus all nonzero r cases give four bilinear tracks.

## 4. Symmetric case r=0, q nonzero

At light v at least one of a,b,c is zero. We may use q=a^2+b^2 and s=a^2b^2. The same holds at light w. Let det(q) be the determinant of its symmetric coefficient matrix, and
    F(v)=12s0 s4-3s1 s3+s2^2-det(q)^2.
The checker verifies F=0 for q=a^2+b^2,s=a^2b^2, as well as covariance under w-coordinate changes (factor det(M)^4). Thus F is a degree-eight homogeneous form vanishing on I.

If q is generically nonsingular, choose function-field coordinates q=2XY. Weight 6 gives s1=s3=0, s2=1/2. If F=0, then s0 s4=1/16. Pick u,v with u^4=-s0 and uv=1/2; then v^4=-s4. For i^2=-1, a=uX+vY, b=i(uX-vY) realize q,s. Thus F=0 suffices.

Suppose q has a rank-one specialization over the algebraic closure. At that time choose constant w coordinates with q0 nonzero, q1=q2=0. Weight 6 gives s2=s3=s4=0, hence F vanishes. If this time is not in I, F has more than eight roots. If it is in I, the actual split light data also have s1=0 (det(q)=det(a,b)^2, so a,b proportional). In a local parameter at that time, the second weight-6 equation forces s4 to vanish to order at least 2: apart from 11q0s4, all terms are products of at least two vanishing factors. Consequently F has a double zero there. In either case F is identically zero by degree 8.

If q is identically rank one, factor q=g(v)L(v,w)^2 with L primitive, degree d<=1. The weight-6 equations in coordinates q proportional to X^2 imply L^3 divides s. When d=0, at least six light v have q nonzero and s proportional to L^4; degree 4 implies this globally. When d=1, q is nonzero at all light v and the biform quotient s/L^3 has bidegree (1,1); its determinant with L vanishes on I and hence globally. In either case choose a,b collinear using the two roots with sum q/L^2 and product s/L^4; splitting follows.

The only remaining nonsingular-q possibility with F nonzero is q=g(v)Q(w) for two nonzero binary quadratics, Q nonsingular. To see this, divide the coefficient triple of q by its common homogeneous gcd in v. If the primitive triple has positive degree, its determinant, a nonzero homogeneous polynomial of positive degree, has a root over the algebraic closure, and the primitive matrix cannot be zero there. This would give a rank-one specialization (choose a root of the primitive determinant; if it coincides with the gcd root, handle below). More explicitly, the primitive matrix has degree either 1 or 2. If the gcd has degree 1, all primitive determinant roots could coincide with its root. In that case the primitive matrix is a linear pencil of symmetric matrices with its determinant a square of that linear gcd. At the gcd root the primitive rank is one. The argument using weight 6 can be applied after dividing the equations by the gcd: with r=0 they are linear in q*s plus cubic q, and become the same linear equations in the primitive q and s with the cubic term multiplied by gcd^2. At this rank-one specialization they still give s2=s3=s4=0. If the time is light and q is zero there, s is a fourth power; the divisibility s2=s3=s4=0 forces it proportional to X^4. The divided second relation again forces s4 of order at least 2, since the primitive off-diagonal and second diagonal vanish there. So F has the extra root or double root as before. In general the same divided-equation argument applies at every rank-one specialization of the primitive q. Therefore F nonzero requires its primitive degree zero, giving the asserted separable q.

If g is singular, swap v,w; the identically rank-one case just treated gives splitting. If both g,Q nonsingular, their determinants are squares over F17, since at a nonzero light slice det(q) is the square of a 2x2 determinant. Since -1 is square in F17, both quadratics split. Choose coordinates over F17 with q=2 v0 v1 w0 w1. The weight-6 equations in both coordinates give
    s=v0^4(A w0^4+B w1^4)+v1^4(C w0^4+D w1^4)+(1/2)v0^2 v1^2 w0^2 w1^2.
If (A+C lambda)(B+D lambda)-lambda/16 is the zero polynomial then F=0 and we are done. Otherwise it has at most two projective roots lambda; for nonaxis v, lambda=(v1/v0)^4 lies in H={1,4,13,16}. At light axes split data with q=0 require AB=0 or CD=0 respectively, the corresponding projective roots 0 or infinity. Each nonaxis root contributes at most four times and each axis at most one. Eight light times therefore force two distinct roots in H, both fully occupied, with A,B,C,D nonzero. At these times the split over F17 additionally requires A+C lambda and B+D lambda to be in H: from q=2tXY write a=uX+vY, b=i(uX-vY) with uv=t/2, so s0=-u^4,s4=-v^4. The same argument in w gives two roots mu in H and A+B mu,C+D mu in H with product mu/16. The exact enumeration of 16^4 coefficient tuples gives 48 possibilities with two light classes on both sides.

For each of those 48, at each rich v the projection multiset along every light w consists of one of each field element plus the four roots, counted with multiplicity, of P(z) evaluated at v,w. This follows from the actual light columns, not from assuming nonexistent virtual tracks. Enumerate the required 21-point simple row by the column-capacity DFS (row_profile.cpp). Check until a rich row has no realization. All 48 fail: 112 row tests, 64 distinct profiles after caching, 1,510,502 nodes. (The first axis alone is insufficient: 32 of 48 profiles there have two local realizations.) This excludes the separable nonsplitting exception.

## 5. Symmetric case r=q=0

Here every light slice gives a nonzero s equal to minus a fourth power: if q=a^2+b^2=0, then b=+/-i a and s=-a^4. Nonzero follows from the four distinct points. Write s as a 5x5 coefficient matrix between the degree-four binary Veronese vectors in v,w, and let its rank be R.

R=5: the projectivity sends eight distinct points on the rational normal quartic to eight distinct pure fourth-power points. Seven points suffice to imply preservation of the rational normal curve. For completeness, choose finite coordinates on seven input and output directions. The relation space of the 5x7 matrix with columns (1,t,t^2,t^3,t^4) has basis (1/P'(t_i))_i and (t_i/P'(t_i))_i, with P=product(X-t_i), by Lagrange interpolation. Projective equivalence of the columns gives equivalence of the relation spaces up to diagonal column scales. Their seven projective row pairs therefore give a single PGL(2,17) map taking the seven input directions to their outputs. The induced fourth-power projectivity has the same effect as the original matrix on seven points, so they agree projectively (six points are a projective frame). Account for the invertible diagonal binomial coefficients in pure-fourth coefficient vectors. Hence s is a scalar times the fourth power of a bilinear form, and P splits over the function field.

R<5: any at most five distinct pure fourth-power forms are independent. The light evaluations span the R-dimensional image since the eight input Veronese vectors span their five-space. Thus exactly R distinct pure output directions occur. For each of these directions the corresponding independent coefficient polynomial in v has degree four and vanishes on every other group; so its group has size at least four. Hence R<=2. At rank one, s is a product of pure fourth powers, by applying the light condition in both coordinates; splitting follows.

Rank two: the two groups of light directions each have four elements on both sides. Choose the two independent linear forms on each side as coordinates, so s/v0^4w0^4=A+B lambda+C mu+D lambda mu, with lambda=(v1/v0)^4, mu=(w1/w0)^4. All four matrix coefficients are nonzero: a pure component as one of the vanishing group coefficient polynomials would have just one projective root, not four. The two v groups are complete nonzero fourth-power classes lambda0,lambda1, and similarly mu0,mu1. Interchanging labels if needed, the coefficient conditions give lambda1/lambda0=mu1/mu0=rho in H-{1}. Scale coordinates to lambda0=mu0=1. The form becomes D(rho-lambda-mu+lambda mu), with D(rho-1) in H from the actual minus-fourth powers. A common height scale normalizes D(rho-1)=1. At the rich v=(1,0) the required extras are the four roots of z^4=4 along the four w slopes t with t^4=1, and four copies of zero along the four slopes t^4=rho. Thus three exact 21-point row-profile searches suffice. With rho=4,13,16 the node counts are 3331,3227,2836 respectively, all zero leaves. This excludes rank two.

We have now either obtained four bilinear tracks or excluded the nonaligned case. These exceptions are genuine possibilities of the polynomial splitting conditions alone; the row-capacity contradictions are needed.

## 6. Complete signed-four census and the final aligned obstruction

Subtract the four graph lines after alignment. Every rich row is signed mass17 with negative mass k<=4, uniform in eight light directions. The signed1 and signed2 censuses exclude k=1,2; signed3 permits only the known eight-mask (0,1,2,3,4,9,12,infinity), with distinct collinear negatives of separation direction 8 up to its stabilizer.

For k=4 we enumerate 17 PGL orbits of eight direction masks. As in signed3, translate/scale a distinct negative pair to origin and (1,d) or (0,1); enumerate both other negatives with repetition and canonicalize the sorted four-multiset. Include all equal negatives. The resulting 64843 translation-scaling classes are quotiented by each mask stabilizer. The capacity DFS is the same exact exhaustive algorithm as for signed3; all 580619 cases complete. Table: mask omits 0,1,infinity.

|mask|cases|nodes|leaves|
|---|---:|---:|---:|
|2,3,4,5,6|32555|279317858|0|
|2,3,4,5,7|32555|251542346|0|
|2,3,4,5,8|32555|254248883|0|
|2,3,4,5,9|64843|544903615|0|
|2,3,4,5,10|32422|251309171|0|
|2,3,4,5,11|32555|280801792|0|
|2,3,4,6,8|64843|543696781|0|
|2,3,4,6,10|16278|110760198|0|
|2,3,4,6,12|32422|252437129|0|
|2,3,4,6,13|32422|247806275|0|
|2,3,4,6,15|16411|130404482|0|
|2,3,4,8,9|64843|527591975|1|
|2,3,4,9,12|4220|25619297|2|
|2,3,5,6,9|32422|246221214|0|
|2,3,5,6,12|64843|539198740|0|
|2,3,5,6,14|16278|112827442|0|
|2,3,5,11,13|8152|49530950|1|

Total 4,648,218,148 nodes. All four leaves have four distinct collinear negatives. For the three nonempty normalized masks, their separation direction orbits under the respective stabilizers are:
- (0,1,2,3,4,8,9,infinity): slope 8 only.
- (0,1,2,3,4,9,12,infinity): slopes 8,13 (also includes the signed3 possibility).
- (0,1,2,3,5,11,13,infinity): slopes 6,15.
One signed4 witness has nine balanced directions; its appearance in two different eight-mask cases is intentional. The replay checks every leaf and these direction orbits.

Each of the four track graph lines has at most 10 of its 18 points in the original simple pair, hence misses at least eight times, all rich. For any pair of distinct tracks, there are at least 8+8-10=6 simultaneous misses. At each such time both absent positions occur in the negatives, which are distinct and collinear and have at most two allowable separation directions for the fixed mask K. A rank-two difference map would have different separation directions at the six times, impossible. Thus every pair difference has rank one.

A rank-one clique of 2x2 maps has either a common kernel for all differences or a common image: subtract one map and write the other nonzero rank-one maps as a_i tensor b_i. The rank-one pairwise differences require a_i,a_j proportional or b_i,b_j proportional. If some a_i,a_j are not proportional, their b's are proportional, and every other b must have that same direction (otherwise its a would be proportional to both). Otherwise all a's share a direction. A common kernel forces all four tracks to coincide at a rich time, since they are distinct on light times. The simple row then has a negative multiplicity at least 3 at that point, impossible by the signed3/4 censuses. A common image gives a common kernel after dual transpose, and the same contradiction on the opposite side.

Thus mass 10 is excluded, and the simple mass-252 pair has global line cap 9.

## 7. Replay and limitations

In sims/mass252-simple-agent91:
    g++ -O3 -std=c++20 negative4.cpp -o negative4
    g++ -O3 -std=c++20 signed4.cpp -o signed4
    g++ -O3 -std=c++20 row_profile.cpp -o row_profile
    python3 quartic_identity_check.py
    python3 simple_mass10.py
The last script regenerates the group/masks, negative classes and complete signed census, and reproduces both exceptional row-profile exclusions. Requires Python3, SymPy for the symbolic certificate, C++20. The locally completed census and profile runs used the exact algorithms in these sources. No probabilistic search or numerical arithmetic is needed in the proof. The quartic normal-form reasoning is an analytic proof, not a fully Lean-formalized result, and should receive independent scrutiny.

Next frontier: mass9 (five-point light slices), or a global cap9 obstruction. The original minimum and simple pair remain unresolved.
