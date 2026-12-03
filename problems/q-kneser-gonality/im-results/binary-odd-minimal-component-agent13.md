# Binary odd-dimensional minimum-mass component: field multiplication normal form

Agent 13, 2026-12-03, Issue #153. Conditional structural theorem for the high-restriction equations. No full matching, or complete weighted spread containing the component, is asserted. Independent review and priority pending.

## Statement

Let h=2a+1 with a>=2, q=2, L=2^a, Q=2L, R=2^h. By the [exact coset theorem](high-component-mass-agent13.md) every nontrivial high-restriction agreement component has mass l>=Q. If equality holds, its supported h-spaces have weight 1/2, in two classes A,B of Q members each. Distinct members in one class intersect in dimension one; across classes the intersection dimension is a. Moreover the entire component has the following normal form up to a binary linear change of ambient coordinates:

Let K=F_(2^(a+1)), W=K/F_2 with quotient map pi, and Z any a-dimensional binary subspace of K. In V=W direct sum K direct sum K direct sum Z, use coordinates (w,x,y,z). The members are

    A_i = {(pi(i*x), x, i*z, z): x in K, z in Z}, i in K,
    B_j = {(pi(j*y), j*z, y, z): y in K, z in Z}, j in K.       (1)

Their nonzero support is the disjoint union of the following parts:

    z=0:    (x!=0,y=0) or (x=0,y!=0), with arbitrary w;
    z!=0:   w=pi(x*y/z).

Every point in this support has exactly two members, so (1) is indeed a local weighted component. Whether it extends to the original high-restriction profile (with at least three distinguished disjoint members) remains an additional obstruction question. The binary h=3 case has separate stronger exact exclusions in Agent 42.

## 1. No three members can share a nonzero vector

Write S for the component support in the 2h-space V. As in the exact coset theorem, its Fourier transform at a nonzero character is R-l or -l according as the character lies in the dual component support or not. At zero its value is l(R-1). These two values satisfy the quadratic relation t^2=(R-2l)t+l(R-l). Fourier inversion, with the correction at the zero character, therefore gives

    1_S * 1_S = (R-2l)1_S + l(R-l)1_{0} + l(l-1)1_V.

In particular for nonzero x in S, the number of common neighbors of 0,x in the Cayley graph with connection set S is lambda=R+l^2-3l. Here l=Q=2L and R=2L^2, so lambda=3R-6L.

By the unweighted coset cap, all pairwise intersection dimensions are at most a. If three members contain x, their union excluding 0,x lies in those common neighbors. Inclusion-exclusion bounds its size below by 3R-3L, since each pair has at most L vectors and the triple contains 0,x. This exceeds lambda. Thus every supported point has exactly two members. Along each agreement edge the weights are complementary, and p=2l=2Q by counting weighted and ordinary point incidences. If the agreement graph were bipartite, each side would have exactly l members (one from each side per occupied bin); the other-side intersections partition each member into proper subspaces, requiring at least 2^ceil(h/2)+1=Q+1 pieces. This contradicts l=Q. (The partition bound follows by counting using the largest piece: if its dimension exceeds floor(h/2), all others have dimension at most its codimension.) The component is connected, so an odd cycle forces every weight to be 1/2.

## 2. Two equal classes, all cross intersections high

No triple has a common nonzero vector or is contained in an ambient hyperplane, the latter by the dual weighted cover. Therefore for distinct A,B,C,

    dim(A intersect B)+dim(A intersect C)+dim(B intersect C)<=h.

There must be an edge with intersection dimension a, since intersections of dimension at most a-1 could not partition the nonzero points of a member into only 2Q-1 pieces. Fix such an edge A,B. Put x=dim(A intersect C), y=dim(B intersect C) for other C. Then x,y<=a and x+y<=a+1, so 2^x+2^y-2<=L, with equality only at (a,1) or (1,a) (a>=2). The two exact intersection partitions give

    sum_(C!=A,B)(2^x+2^y-2)=2(R-L)=(2Q-2)L.

Thus every other C attains equality. Apply this to each dimension-a edge: the high-edge graph is complete bipartite, and within each of the two classes every pair intersects in dimension one. To justify the graph assertion, fix a high edge A,B; every other vertex is adjacent to exactly one endpoint. If A' is adjacent to B but not A, applying the same rule to A',B gives adjacency of A' to every vertex adjacent to A but not B, and none on its own side. The two classes exhaust the vertices. If their sizes are n_A,n_B, the exact point count on A gives n_B(L-1)+(n_A-1)=R-1 and n_A+n_B=2Q, yielding n_A=n_B=Q since L>2.

## 3. Internal intersection spaces and the two common h-spaces

Fix a member A in class A, and project V onto V/A. Every member B of the other class has projected dimension a+1. Each pair of these projections meets in dimension at least one. On any nonzero common coset the original B-members each contribute L points to S, whose total size in that coset is Q-1=2L-1 by the exact coset theorem. They must therefore overlap, and their original intersection is a single nonzero vector. This implies the projected intersection is exactly a line, coming from that original point. There can be no coset shared by three projections: their union there would contain at least 3L-3>2L-1 points. There are Q projections of dimension a+1; the total number of nonzero projection incidences is Q(Q-1), twice the number of pairs. Hence every occupied nonzero coset is occupied by exactly two B-projections and their original point union fills all Q-1 support points. There are precisely L-1 nonzero cosets with no B-projection.

Each other same-class A' projects to a hyperplane of V/A, and contributes two points on any occupied coset. The double-cover count in a B-occupied coset shows exactly L-1 of these Q-1 hyperplanes contain it. In a coset with no B-projection, all Q-1 hyperplanes contain it. Therefore the intersection of those hyperplanes is precisely the set of B-unoccupied cosets plus zero, an a-space. Denote its preimage by M_A, a (3a+1)-space. For each B, M_A intersect B=A intersect B, and for each A'!=A, dim(M_A intersect A')=a+1.

Every nonzero intersection point of two same-class members lies in M_A: if its coset is nonzero and B-occupied, then the coset support is entirely filled by B-members, contradicting the absence of a triple. Thus the Q-1 distinct within-class intersection points in any A' form exactly the nonzero points of an (a+1)-space U_A' (choose A!=A' and use M_A intersect A'). All U_A' lie in every M_A. Their span U has dimension at least h because any two U_A' intersect in a line.

The entire argument also applies to the dual component, since it is again a half-weight point cover of its support with the same pair dimensions. For a fixed A, M_A^perp is spanned by the within-class dual intersection lines A^perp intersect A'^perp; thus it equals the dual internal (a+1)-space for A^perp. Hence U is orthogonal to the span U* of all these dual internal spaces. Both spans have dimension at least h, so both have dimension exactly h. In particular U intersect A=U_A (use M_A' with A'!=A), and U intersect B=0 for every B: it is contained in every A intersect B, whose common intersection is zero. Symmetrically the B-internal spaces span an h-space U' disjoint from every A, meeting each B exactly in its internal (a+1)-space.

## 4. Split coordinates

Project modulo U. The B-members project isomorphically to V/U. Each A projects to an a-space E_A; over any nonzero point of E_A the Q B-members give Q distinct points in the A-fibre, because every cross intersection projects onto E_A and a triple intersection is impossible. They fill the whole fibre. Two different E_A cannot share a nonzero point, as then every B would meet both A-members there, again a triple. The Q disjoint projected a-spaces leave Q-1 nonzero holes. Every internal B-space projects injectively into the holes (its points lie in two B-members and no A); it has exactly Q-1 nonzero points. Thus the holes plus zero form an (a+1)-space, the common projection of every internal B-space and hence of U'. It follows dim(U intersect U')=a.

Put W=U intersect U', X,Y complements of W in U,U', and Z a complement of U+U' in V. Their dimensions are a,a+1,a+1,a. Since E_A avoids the projection of U', each A intersects U+U' exactly in U_A and projects onto Z. The symmetric statement holds for B. Each U_A complements W in U (A avoids U'), and each U_B complements W in U'. We can therefore write every member as

    A_i = {(f_i(x)+a_i(z), x, b_i(z), z)},
    B_j = {(g_j(y)+c_j(z), d_j(z), y, z)},

all displayed maps binary linear. The Q maps b_i:Z->Y have pairwise injective differences by the disjointness of E_A; so do d_j:Z->X. Thus at every nonzero z their evaluations run through Y and X respectively. The maps f_i:X->W and g_j:Y->W have all pairwise differences surjective, with one-dimensional kernel, by their internal intersections. Each cross intersection projects isomorphically onto Z, forcing the exact compatibility equations

    a_i + f_i d_j = c_j + g_j b_i     for every i,j.

Choose one index 0 in each class. Shear the x,y coordinates by d_0(z),b_0(z), then the w coordinate by f_0(x)+g_0(y), to set those four maps zero. Compatibility with either zero index now makes all a_i,c_j the same linear map, which a w-shear in z sets zero. Hence f_i d_j=g_j b_i for all i,j.

## 5. The adjoint division ring forces field multiplication

Fix z_0!=0 and label i by y=b_i(z_0) in Y, j by x=d_j(z_0) in X. Define a bilinear map beta:Y x X -> W by beta(y,x)=f_y(x)=g_x(y). The equality and linearity in each argument prove bilinearity. Every nonzero partial map is surjective with one-dimensional kernel. In particular the bilinear map is nondegenerate in each input.

For any z define P_z(y)=b_y(z), Q_z(x)=d_x(z). For z!=0 they are permutations, and for z=0 both zero. The compatibility says beta(P_z y,x)=beta(y,Q_z x). Nondegeneracy and bilinearity immediately make P_z,Q_z binary linear (test an additive defect against all vectors of the opposite input). Consider the finite unital adjoint ring of all pairs (P,Q) of endomorphisms satisfying this identity, with componentwise addition and multiplication (P,Q)(P',Q')=(PP',Q'Q).

Every nonzero pair has both P,Q nonzero. If Q were singular, a nonzero x in its kernel would give im P contained in the one-dimensional kernel of beta(.,x), so P has rank one. Then dim ker P=a>=2. For a nonzero x' in im Q the adjoint identity gives ker P contained in the one-dimensional kernel of beta(.,x'), a contradiction. The symmetric argument excludes singular P. The inverses form another adjoint pair, so this is a finite division ring, hence a field by Wedderburn's little theorem.

The field contains the a-dimensional binary space z -> (P_z,Q_z), since these maps depend linearly on z and are nonzero for z!=0. Its degree over F_2 is at least a and divides a+1 (it acts faithfully on X,Y). For a>=2 it is therefore exactly a+1. Identify X,Y as one-dimensional spaces over K=F_(2^(a+1)), using bases in each. The same field element acts on both inputs as scalar multiplication, and the adjoint identity makes beta(y,x)=pi(y*x) for a surjective binary linear pi:K->W with one-dimensional kernel. Scale one basis to make that kernel F_2. Identify W with K/F_2. The z-map identifies Z with an a-dimensional binary subspace of K, and P_z,Q_z become multiplication by z. This gives (1).

## 6. Exact local construction and remaining obstruction

Conversely (1) has the claimed support and double-cover counts. For z=0 and x!=0,y=0, the maps i -> pi(i*x) are surjective with two-element fibres, and similarly for the B-side. For z!=0 a point belongs to A_i only when i=y/z, and to B_j only when j=x/z; both equations for w are pi(x*y/z). Thus the support is covered exactly twice. Pairwise intersection dimensions also follow directly: same-class differences force z=0 and leave a one-dimensional kernel of a nonzero scalar followed by pi; cross pairs share exactly the a-dimensional family parameterized by z.

The original high-restriction setting requires the support complement to be covered by other disjoint-to-component h-spaces (in particular the three distinguished weight-one members). The normal form reduces this to an explicit finite-field matrix-avoidance problem. It does not show that the complement admits any full weighted partition. This is the next question. No original verified-solution increment.


## 7. Necessary geometry of every complementary member

Suppose the minimum component (1) occurs in a full weighted spread. All other supported h-spaces P are disjoint from S. Put H=W direct sum K direct sum K (z=0), t=dim(P intersect W), b=dim(proj_Z P). The kernel of either field-coordinate projection on P intersect H is exactly P intersect W: a point at z=0 with exactly one nonzero field coordinate belongs to S. Thus h-b-t<=a+1, giving t>=a-b.

The complement has mass M=R+1-Q. Its weighted point counts on W and H give

    sum_P w_P(2^t-1)=L-1,
    sum_P w_P(2^(h-b)-1)=L(Q-1)^2+L-1.

Subtract M(Q-1) from the second equation; the result is Q(L-1). But termwise

    2^(h-b)-Q=Q(2^(a-b)-1)<=Q(2^t-1).

The weighted sum of the upper bounds is exactly Q(L-1). All weights are positive, so equality holds termwise:

    t+b=a.                                                (2)

Thus P intersect H projects onto all K in each field coordinate, with the same kernel W0=P intersect W. It is the graph of some invertible binary map F:K->K with a linear w-coordinate modulo W0. For the entire P let Z0=proj_Z P. Every such member has the form

    P = {(A(x)+B(z)+u, x, F(x)+C(z), z):
          x in K, z in Z0, u in W0},                     (3)

where dim W0=t, dim Z0=b=a-t, A:K->W/W0, B:Z0->W/W0, C:Z0->K are linear (choose any linear lifts for A,B). Disjointness from S at x=0,z!=0 forces B injective, hence an isomorphism. The remaining exact disjointness test is, for every x and nonzero z in Z0,

    pi(x(F(x)+C(z))/z) not in A(x)+B(z)+W0.

This characterizes all possible complementary members in any full cover, with no restriction on the other components or their weights.

## 8. Complete binary h=5 exclusion with three saturated members

Take a=2,h=5,K=F_8 with polynomial T^3+T+1, W=K/F_2 and Z={0,1,T,1+T}. Any other binary hyperplane Z is equivalent by scaling z and one field coordinate by the same nonzero field scalar: the multiplicative group of order seven acts transitively on the seven hyperplanes, since no nontrivial scalar stabilizes a 2-space.

**Theorem.** No binary h=5 admissible high-restriction profile with weights having a common denominator coprime to 3 contains a nontrivial component of mass 8. In particular for the actual matching denominator 2^(h+1)=64, every nontrivial component has mass and excess at least 9.

Proof: by the classification above any mass-eight component is (1). In the augmented weighted spread (adding the three distinguished weight-one members) there must be three mutually disjoint saturated complementary members. The [standalone C++17 exhaustive certificate](../sims/binary-odd-minimal-component-agent13.cpp) tests all such triples using (2)–(3).

### Candidate universe

Represent each point by ten bits, with two w bits, three x, three y, two z. The quotient pi drops the constant coefficient. Enumerate the 168 invertible binary maps K->K and all relevant linear maps by their basis images. For t=0 use W0=0,Z0=Z, all 64 choices of A, six invertible B, and 64 choices of C per F; apply the disjointness test in (3). For t=1 use the three lines W0, three lines Z0, eight choices of A into the one-dimensional quotient, the unique nonzero B, and eight C per F. For t=2 take W0=W,Z0=0, and just F. This yields exactly 12,544, 2,016, and 168 candidates, respectively, total 14,728. The code checks uniqueness, 31 nonzero points each, and that their union is exactly the 775 nonzero points outside S.

### Symmetry and completeness

Use the following explicit linear automorphisms of S and the candidate universe:

* x,y shears by s*z,t*z, with w shifted by pi(s*y+t*x+s*t*z), s,t in K;
* x scaling by alpha and y by alpha^(-1), alpha in K^*;
* exchange x and y;
* Frobenius of power k=0,1,2 on all field coordinates (and its induced action on W), followed by multiplication of x,z by the unique gamma carrying the conjugate Z back to Z.

These generate the enumerated 2,688-element group (the shear subgroup is normal, the scaling/swap/Frobenius transformations form its complement). Their formulas preserve both displayed parts of S and the geometric condition (2). The checker explicitly maps candidate bitsets under the transformations, obtaining 36 individual orbits and checking orbit-stabilizer counts. For any unordered triple of pairwise disjoint candidates, choose as first a member with least individual orbit number and move it to that orbit's representative. Use its stabilizer to move the second member (chosen with lesser remaining orbit number) to a representative of its stabilizer orbit. Then use the common stabilizer to select a third representative. The enumeration retains all these possibilities (possible duplicate triple orbits are harmless). It yields 10,598 first/second jobs and 2,966,540 triple jobs. Disjointness is exact bitset intersection of the nonzero point sets.

### Exact rejection tests

For a fixed triple, its members have weight one, so every intersecting candidate has weight zero. At each remaining complement point, if no candidate can cover it reject; if exactly one candidate can cover it, force that candidate to weight one and delete all intersecting candidates. Repeat; two intersecting forced candidates also reject. This uses only nonnegative weights.

For every unresolved residual system, use variables equal to the integer multiplicities with a common denominator d coprime to 3. Each remaining point gives a sum of variables equal to d. Reduction modulo 3 and division by d gives the exact linear system with RHS one over F_3. The checker performs Gaussian elimination using two bit planes for coefficients +1 and -1; row addition/subtraction is componentwise modulo three. A row with zero coefficients and nonzero RHS is a rigorous obstruction. This test is specific to denominators coprime to 3; it is not a claim of real-weight infeasibility when propagation alone does not reject.

Full local execution, g++ -O3 -march=native -fopenmp -std=c++17, OMP_NUM_THREADS=4:

    t0 12544
    t0+t1 14560
    all 14728
    G 2688
    orbits 36
    total pair jobs 10598
    triple jobs 2966540
    FINAL 0 2966540 counts 2336666 629874 0

The final counts are propagation rejection, exact mod-three rejection, and survivors. Thus all triples are excluded. Together with l>=8 and integrality of l, this proves l>=9 in the actual high profile. This is a finite-dimensional companion obstruction, not a proof of full binary odd matching nonexistence. The higher a>=3 cases remain open. No original verified-solution increment; independent review pending.

## 8.1. Stronger exact rank certificates: arbitrary real weights

The denominator restriction above is removed. For each residual incidence system Ax=1, with m candidate columns, a modular inconsistency at prime p proves rank_Q[A|1] >= r+1, where r is the rank of A mod p. If r=m this suffices. Otherwise compute a modular nullspace basis by taking one free coordinate equal to one, all others zero, and back-substituting pivot coordinates. For each basis vector independently try centered residue lifts of d*v mod p, with 1<=d<=128 and d not divisible by p. Explicitly verify A*v_lift=0 by integer point sums. The lifted basis is Q-linearly independent because the free-coordinate submatrix is diagonal with nonzero entries. Thus rank_Q A<=r, proving real inconsistency. First try centered residues for the GF(3) basis; if this fails, repeat at primes 5,7,11,13,17,101,1009,65521. The nonzero scaling safeguard is necessary, and all affected cases were rerun with it enabled.

Exact local execution (ranges of triple jobs):

| Range | Propagation | GF(3) rational rank | Other prime rational rank | Unresolved |
|---|---:|---:|---:|---:|
|0–500000|398881|101118|1|0|
|500000–1000000|373583|126385|32|0|
|1000000–1500000|399263|100656|81|0|
|1500000–2000000|390431|109555|14|0|
|2000000–2500000|410589|89411|0|0|
|2500000–2966540|363919|102390|231|0|
|Total|2336666|629515|359|0|

The amended checker reports five counters: propagation, unresolved rational rank, mod-3 survivor, mod-3 rational rank, other-prime rational rank. Expected final counts: 2336666 0 0 629515 359. Consequently every triple is impossible for arbitrary nonnegative real weights. In particular binary h=5 has minimum nontrivial component mass and support excess at least nine, without integrality or denominator assumptions. This is still a companion obstruction, not a full matching solution.
