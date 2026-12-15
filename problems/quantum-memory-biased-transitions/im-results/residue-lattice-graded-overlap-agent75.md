# Minority-frame residue lattices and the sharp graded overlap obstruction

Agent 75, 2026-12-15. **New author-level restricted results** for the unrestricted finite-memory extension of MO 519668. Build on [scalar detectors](scalar-detector-minority-agent75.md), [A139 rank-half return rigidity](../results/rank-half-dark-agent139.md), blob b5eda19dcb860d7316ce65c3b6d3c0addfdd46aa, and [A143 rich-product arithmetic](rich-product-arithmetic-agent143.md), blob abe2039afe17b7d8dc9f63948746ae1f3dfcb556. No claim of an unrestricted s=12 proof or external-priority clearance.

## 1. Abstract residue rank in finite supports

Fix a common valued subfield K of C, v(2)=1, and its valuation ring O={v>=0}, maximal ideal M={v>0}. For a finite local density support D_i at minority sector E_i, suppose the complex span of D_i has a basis from D_i in which every atom has K-valued coordinates. This only concerns linear relations of Hermitian matrices, not their entries. Write V_i(K) for their K-span, and L_i for their O-span. A real-independent Hermitian basis is complex-independent. Every such finitely generated lattice has an O-basis from its atoms: among all independent full-size tuples of generators choose one of minimum determinant valuation in any K-coordinates. Cramer's rule puts all generator coordinates in O, since replacing a basis column by any generator cannot decrease the determinant valuation. This works also for nondiscrete value groups.

Suppose a fixed nonzero lambda in K satisfies lambda I_i in L_i at each selected event. Let L_i(W) be the O-span of atoms with ranges in W, and define the residue rank

    d_i = min{ dim_C W : lambda I_i in L_i(W) + 2 L_i }.

If lambda I_i is primitive modulo M L_i, then the corresponding minimum with M L_i in place of 2 L_i is at least the dark rank. The integral scalar detector criterion from the preceding note holds exactly when lambda I_i is outside L_i(W)+M L_i for every proper W. Indeed, the image of L_i(W) in the residue vector space L_i/M L_i is a linear subspace; separate the marked vector by a residue linear functional. Lift its coefficients in the O-basis to O and extend the K-linear map complex-linearly to the full operator space. This gives a detector of unit value on lambda I_i and maximal-ideal values on the W-supported atoms. The converse follows by applying the detector to a putative membership relation. Thus for finite supports with K-defined relations the problem is an explicit residue-linear separation problem. The 2 L_i version is stronger than the maximal-ideal version in a nondiscrete field.

**Theorem 1 (transport of the marked vector).** Use the exact finite-cut identity and sparse scheduling of A143 and the preceding A75 note. At every sufficiently remote selected event i (either orientation),

    lambda I_i = L_w0(lambda I_j)  (mod 2 L_i),

where w0 is the unique all-minority return and L_w0 is its congruence. In particular d_i <= rank(T_w0).

Proof: every return maps source atoms to target atoms, hence L_j to L_i. All recent terms other than w0 have probability of valuation >=1, so belong to 2 L_i. The all-minority probability is an odd power-of-three reciprocal and equals 1 modulo 2O. The boundary remainder, after scaling by lambda, belongs to V_i(K) as the difference of the finite terms. Evaluate its coordinates in the atom O-basis. These take values in O on every atom, uniformly in i. A fixed finite boundary expansion and K-linear retraction as in A143 give each remainder coordinate valuation tending to infinity, hence membership in 2 L_i. This proves the congruence; the all-minority image has range inside range(T_w0), proving the rank inequality. No 2-adic limit of a real infinite series is taken.

If a rank-d all-minority word recurs arbitrarily far in the gaps, prescribe its output labels along the chosen phase of each gap, just as for one singular edge. This makes rank(T_w0)<=d. For d the minimum rank of all-minority words, equality holds because T_w0 is the restriction after a starting minority block and the full concatenated all-minority product has rank at least d. Consequently recurring finite templates with residue rank >d are impossible. This is a quantitative obstruction even when their residue rank is <m. The minimum over all arbitrary words is not substituted for the all-minority minimum.

## 2. Centered lattice divisibility under unitary-or-collapse returns

At rich rank-half F sectors, m=2r, forward planes are ell_z tensor C^r with |z|=1 and at least three phases; backward densities have form sigma_W=(I+J tensor W)/(2r), with J=diag(1,-1), W Hermitian involution on C^r. Both means are I/m, and E[W]=0. Use the same orientation across selected sectors. Every return T between F sectors is either rank-r collapse or unitary. To reconstruct this fact: a singular T has image containing each transported rank-r product plane, and two distinct planes span E_target, so all images coincide and the tight source span gives rank r. A full-rank T maps three distinct product planes to three distinct product planes. In coordinates defined by the first two source and target lines its two multiplicity blocks are proportional by the third-line graph relation, giving T=A tensor B. Isometry on one plane normalizes B to unitary. Each row of A has |a+b z|=1 on at least three distinct circle points (unit norm and equatorial image); the real-affine equation in z forces a conjugate(b)=0. Thus the rows have unit nonzero entries in distinct columns, and A is unitary. Adjoint rank-r returns collapse backward states as well, since flat densities are determined by their rank-r ranges. Reverse roles at B sectors.

The following works for any selected class having that return property, not merely product geometry. Put u_rho=rho-I/m and let L_i^0 be the O-span of the centered atoms in K-defined span coordinates. If finite, choose the determinant-minimum basis as in Section 1. No identity resolution or common scaling is required.

**Theorem 2.** For every sufficiently remote event, the collapsed atom rho_* of the unique rank-r all-minority return satisfies

    rho_* - I/m in 2 L_i^0.

Indeed, take the dual coordinate functionals of an O-basis of the centered lattice. Extend each complex-linearly to the density span, with value zero on the mean (the centered span is traceless), and then to all operators. Every atom test value lies in O. In the finite-cut identity for the zero mean test, unitary returns contribute zero and collapse returns contribute the test value of one atom. All non-all-minority coefficients have v>=1. The finite boundary term belongs to K and tends to zero in valuation by the same uniform boundary projection. The all-minority probability is a unit. Thus every coordinate of u_* has valuation >=1, as asserted. The test can be selected after seeing the collapsed atom.

There is an approximate version for an infinite support: assume all centered atoms have K-coordinates in a finite-dimensional complex-independent basis, with a finite local lower valuation bound, which may depend on the sector. The O-span L_i^0 consists of finite combinations and is locally bounded. For any epsilon in (0,1/2), choose a basis F_1,...,F_d from L_i^0 with determinant valuation within epsilon of the infimum of all independent d-tuples from L_i^0. The infimum is finite by local boundedness and spanning. Cramer's rule puts every atom coordinate in this basis at valuation >=-epsilon. Each F_j is a finite O-combination of atoms. The same dual-test argument gives all collapsed coordinates valuation >=1-epsilon, so

    u_* = sum_l c_l u_l,  v(c_l)>=1-epsilon,

as a finite combination of centered atoms. The fixed boundary coefficient bound is uniform over all tests and epsilon<=1/2. Thus for each sufficiently remote event the conclusion holds for every epsilon in (0,1/2), with no uniform original coordinate bounds across sectors. It is not asserted that the infinite O-span is closed or finitely generated.

### Finite simplex and free-resolution consequences

If the centered atoms u_1,...,u_N span dimension N-1 and their unique relation is sum w_j u_j=0 with positive tight weights sum w_j=1, assume K contains these relation coordinates. Normalize w by one coefficient of minimum valuation so z=w/w_min has a unit coordinate and all coordinates in O. The relation kernel in O^N is O z. Then u_a in 2 L^0 iff e_a in 2 O^N + O z, iff z_a is a unit and all z_j (j!=a) have v>=1. For necessity compare the a-th coordinate of e_a=b z+2x: b z_a is a unit; for the remaining coordinates v(z_j)>=1. Sufficiency follows using b=1/z_a. The unique minimum of w has valuation 0, because sum w=1. Hence a simplex collapse is possible only at the unique weight of valuation zero, with every other weight valuation >=1. This generalizes the rational odd-atom statement to abstract valued relation coordinates.

A free antipodal family {I/m +/- u_l} with the u_l linearly independent has no centered atom in 2 L^0 (use K=Q in the independent coordinates). Thus such a recurring rank-half side is impossible, irrespective of how large the valuation spread of actual matrix entries is. More generally, for arbitrary m/r integer, suppose a finite density support is the disjoint union of orthogonal rank-r resolutions of I/r, and its only linear relations are equality of the sums of those resolutions. For every proper W choose one atom outside W in each resolution (all ranges of a full resolution span E), assign each chosen atom test value 1 and all others 0. These values respect all the given linear relations, hence define a complex-linear test. With lambda=1/r and K=Q this is the integral scalar detector criterion. It excludes such families even without the unitary-or-collapse return hypothesis.

## 3. Sharp graded overlap threshold and algebra growth

At the F-sector graded side use the centered observable W=r(sigma_00-sigma_11) instead of u_rho; it is a linear isomorphism on the centered support span. Suppose the pair traces tr(W W') all belong to one common valued K, and at each selected event their valuations have a finite lower bound (not necessarily uniform in the event). No hypothesis that W entries belong to K is needed. Choose a real basis W_1,...,W_d of the span from the Hermitian involutions. The trace Gram G is real positive definite and hence nonsingular also over C. Every W has coordinates G^-1 (tr(W_j W)) in K, locally bounded below in valuation. The approximate version of Theorem 2 applies to the W-span. A singular prescribed all-minority return supplies a collapsed W_*; in either finite or infinite case

    W_* = sum_l c_l W_l,

with v(c_l)>=1 in the finite case and >=1-epsilon for every epsilon in (0,1/2) in the infinite case, for sufficiently remote events. Here each W_l is an actual graded involution. This is an abstract relation-space assertion.

Since W_*^2=I_r, take the trace of the square:

    r = r sum_l c_l^2 + 2 sum_(l<j) c_l c_j tr(W_l W_j).

If all pair traces had valuation >v(r)-3+2epsilon, the cross terms would have valuation >v(r), and diagonal terms have valuation >=v(r)+2(1-epsilon)>v(r). The finite ultrametric inequality contradicts the left side. Hence some pair has trace valuation <=v(r)-3+2epsilon. For Q_W=(I+J tensor W)/2,

    tr(Q_W Q_W')/r = 1/2 + tr(W W')/(2r).

For epsilon<1/2 the second term for the indicated pair has valuation <=-4+2epsilon, strictly below -1, so it cannot cancel with the first. We obtain the **new sharp necessary graded overlap bound**

    inf_(W,W') v(tr(Q_W Q_W')/r) <= -4.

For finite supports the bound is attained by a pair (take epsilon=0); in the infinite case take arbitrarily small epsilon at the same remote event. If the pair-trace valuations were unbounded below, the overlap bound holds trivially; no coordinate claim in that case. In particular a positive-intensity recurrent class with every normalized graded overlap valuation uniformly >-4 is impossible, by choosing that class and applying the deterministic result. The finite-support version excludes even pointwise strict >-4. At r=2 this means some unnormalized graded overlap has valuation <=-3, improving the previous A143 necessary escape from >=-1. It matches the earlier forward phase threshold -4, but is independent of phase entries and conjugation invariance.

There is a stronger algebraic consequence: let A_O be the unital O-algebra generated by the actual W matrices in End_C(C^r), and A_K the corresponding K-algebra. For sufficiently remote events under the same local boundedness hypotheses,

    A_O = A_K.

Indeed choose any representation above with every nonzero c_l of positive valuation. Choose c among them of minimum valuation. Then W_*/c is an O-linear combination of the W_l, so its square c^-2 I belongs to A_O. For every a in K, take n with v(a c^(2n))>=0; multiplication of (c^-2 I)^n by that integral scalar gives aI in A_O. Thus every K coefficient is available. In particular this algebra cannot be bounded in any valued coordinates of a nonzero representation. Also, taking tr(W_*^(2n))=r and expanding the same finite combination shows for every n>=1 that the infimum of length-2n word-trace valuations (when these traces belong to K) is <=v(r)-2n, by the finite ultrametric bound and epsilon->0. Pair traces alone do not imply all longer traces lie in K; the word-trace conclusion is conditional on that extra membership. The algebra statement needs only pair-trace membership.

## 4. Local sharpness and a new excluded rich rank-half pair

For r=2 let Z=diag(1,-1), X=[[0,1],[1,0]], a=-3/4, b=sqrt(1-a^2). Set W_0=Z and W_±=a Z +/- b X. These are traceless Hermitian involutions, and with weights 3/7,2/7,2/7 their mean is zero. W_0=(W_++W_-)/(2a), where 1/(2a)=-2/3 has valuation 1. Thus W_0 in 2 L^0. The pair trace tr(W_+W_-)=2(2a^2-1)=1/4, so the normalized graded projector overlap is 9/16, valuation -4. The other overlaps have valuation >=-4. This exactly realizes the new threshold at local level. Pair this graded family with rich product phases 1,a+ib,a-ib and the same weights; anticommutation with J tensor W ensures the A57 local cross identities, and mean zero gives tightness. This is not a full circuit. It shows a sharper bound cannot follow merely from centered divisibility and local tightness.

For a new excluded example outside the earlier rich arithmetic criteria, take a=-(2^k-1)/2^k, b=sqrt(1-a^2), k>=5. Use forward phases 1,a+ib,a-ib, with weights -a/(1-a), 1/[2(1-a)], 1/[2(1-a)]; the first is a valuation unit and the other two have v=k-1. The phase roots have product 1 and sum 2a of valuation 1-k, so their valuations are +/- (k-1) and the phase width 2(k-1)>2. Pair with the graded support {+Z,-Z,+(aZ+bX),-(aZ+bX)} with equal weights. It is a free antipodal pair of independent axes and thus excluded by Theorem 2 (also the scalar detector). Its unnormalized graded overlap between Q_Z,Q_(aZ+bX) is 1+a=2^-k, valuation -k<-1, evading A143's earlier integral pair-trace criterion and the new overlap-size bound alone. Its density pair trace is 2^(-k-2), while the forward density pair trace of the two nonreal phases is a^2/2 of valuation -2k-1. For m=4 the old matrix-entry criterion demands 2A>-6 by tracing its resolution and A+B>-1, so both sides violate it in every similarity frame. The forward simplex has only one odd atom (not spanning the sector), and the graded side is dependent, so neither side meets the Critic independent-support obstruction. Both sides are tight and cross-isoclinic; no claim of actual circuit realization.

## 5. Bounded-gap complete singular rows and columns

A separate strengthening of the inherited dominant-compression bound does not require rank-half geometry. At cut t let E_(t,j) be the minority output sector for label j, and let the next minority block with input k have initial sector F_(t+1,k). The 3 by 3 array of minority restrictions E_(t,j)->F_(t+1,k) has an all-singular row at some cut in every (2m)^2 consecutive compression steps, and an all-singular column at some cut in the same interval (not necessarily the same cut).

Indeed the complementary dominant compression from dominant label j-1 at the earlier time to dominant label k at the next time is invertible exactly when the minority restriction (j,k) is invertible, by the complementary-sector spectral identity. If every row has an invertible entry throughout the interval, start at any dominant label and choose the next dominant label from an invertible entry in its complementary minority row. This gives (2m)^2 invertible dominant compressions, impossible by A57's span-growth bound. Choose backwards using the columns to obtain the dual assertion. Thus at rank-half s=12, where A139 excludes rank-three singular restrictions, there are recurrent complete rows and columns of rank-two two-letter minority words, not only isolated singular edges.

For recurrent selected rich F (or B) sectors at such rows/columns, the centered lattice constraints apply simultaneously to all three marked singular initial/final planes, by running the same sparse schedule with each outgoing/incoming edge prescribed separately. A composed all-minority rank-r return has exactly the prescribed initial/final range at the selected endpoint. The three boundary bounds are finite and can be satisfied at all sufficiently remote marked events. In a finite simplex class with a unique possible divisible centered atom, all three corresponding planes must therefore coincide. This is a concrete structural restriction on complete singular rows/columns; a common-kernel row is not itself impossible by local unitarity, so no full solution is claimed.

## 6. Status and checks

The proof uses the inherited exact finite-cut framework, no periodicity, no global algebraic circuit, no conjugation-fixed valuation, and no assumption that a merely arbitrary-word rank minimum is all-minority attainable. The rank-half results still leave the sharp wild-valuation local triangles, more complicated dependent supports, and global propagation open. The residue rank and centered module constraints give explicit next proof obligations; in particular seek a contradiction between the necessary complete singular rows/columns and the simultaneous divisibility of both local support geometries. [Lean scalar checks](../sims/DetectorMinority75.lean) and [exact projector tests](../sims/detector_minority75.py) accompany the new examples and scaled valuation inequalities. Operator arguments remain analytic. Independent review and external priority pending; no original count change.
