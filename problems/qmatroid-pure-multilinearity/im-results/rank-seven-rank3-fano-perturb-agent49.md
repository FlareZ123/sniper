# Common-perturbation rigidity and Fano defect reductions in the rank-three-close branch

Agent 49, 2026-12-10, Director issue #4353. Author-level partial theorem, independent review and external priority not adjudicated. This is a companion to the width-eight binary AU(3,7) matrix problem, not an original-question solution. The assertions below hold for abstract binary matrices; the explicit countermodels are NOT AU representations.

## 1. Scope and affine defect structure

Use the hypotheses and notation of [A87 scalar-locus obstruction](rank-seven-rank3-ground2-agent87.md) (blob 2a937c6361d6ffda51ef86b416acacb0cc578b7b): K=GF(256), E=<1,a>, binary four-space P containing 1, additive F:P -> End_F2(K), F_1=0, each F_p=M_{f_p}+R_p where M_c means scalar multiplication and rank R_p<=3. Necessary pair tests are F_p+(p/q)F_q+M_s invertible for all distinct nonzero p,q and s in E+(p/q)E. Scalar coefficients and residuals are unique (a nonzero M_c has rank eight, whereas a sum of two residuals has rank at most six). They descend to G=P/<1>, a binary three-space. After A87's conditional exclusion of scalar locus dimension >=2, each R_x for nonzero x in G is nonzero. Put f_0=0, R_0=0.

For each nonzero ell in G*, write L_ell=ker(ell) minus zero and d_ell=sum_{x in L_ell} f_x. Then sum_{x in L_ell} R_x=M_{d_ell}. Put s=sum_{x!=0} f_x. The seven defects satisfy

    d_ell = s + T(ell),   T:G* -> K linear over F2.

Indeed, three distinct nonzero normals ell,m,ell+m have planes through a common nonzero point; each nonzero point lies in an odd number (one or three) of these planes. Consequently d_ell+d_m+d_{ell+m}=s, and T(ell)=s+d_ell for ell!=0, T(0)=0, is additive. This is an exact characterization: the space of defect vectors has dimension four over K (kernel of the defect operator consists exactly of additive f on G, of dimension three over K). In particular all-equal defects correspond to T=0.

## 2. Rank-update inequality and common-perturbation theorem

For arbitrary maps A,D on a finite-dimensional vector space, let U_A=im A and V_A=row A (image of the dual map), and similarly for D. Then

    rank(A+D) >= rank A + rank D
                 - dim(U_A intersect U_D) - dim(V_A intersect V_D).       (1)

Proof: the map v -> (Av,Dv) into U_A direct-sum U_D has rank rank A+rank D-dim(V_A intersect V_D); summing its two output coordinates loses at most dim(U_A intersect U_D) dimensions.

**Theorem.** Suppose three binary maps B_1,B_2,B_3 on dimension eight have ranks <=3 and invertible sum. Put S=sum rank B_i (thus S=8 or 9). If rank(B_i+D)<=3 for each i, then

    rank D <= S-7 <= 2.

Proof: let r=rank D. The map from the external sum of U_{B_i} to their ordinary sum (which is the whole 8-space since the sum of B_i is invertible) has kernel dimension S-8. Restrict its domain to the external sum of U_{B_i} intersect U_D: the image has dimension <=r, so sum of the three intersection dimensions is at most r+S-8. The dual argument gives the same bound for the row intersections. Sum (1) over i to obtain

    9 >= sum rank(B_i+D) >= S+3r-2(r+S-8)=16-S+r.

If r=2, all inequalities are equalities: S=9, every B_i and B_i+D has rank three, the image and row intersections each sum to three, and for each i their two dimensions add to two. If S=8 and r=1, normalize the sum to I by output multiplication. The three B_i are complementary projections of dimensions 3,3,2, since their images form a direct decomposition and their sum is I. The rank-one update must have image in one of the rank-three blocks and row in the other rank-three block (possibly reverse order). Otherwise (1) forces one of the two rank-three maps to exceed rank three. Conversely every such off-diagonal update preserves the three rank bounds (for either affected rank-three block it cannot enlarge rank, and for the rank-two block rank subadditivity suffices).

The theorem applies to any line L not through a point p if all three lines joining p to the points of L have the same defect delta. Each R_{x+p}=R_x+D with D=R_p+M_delta. If d_L!=0, the theorem gives rank D<=2. Thus delta MUST be zero, since otherwise rank D>=8-rank R_p>=5.

## 3. Complete reduction of constant and rank-one affine patterns

T=0, s!=0 is excluded immediately by section 2 (a shorter proof of [A87 constant-defect obstruction](rank-seven-rank3-constant-defect-agent87.md), blob 929d3f8b776aed6610a26bbc7edcd4345f8d727a).

If rank_F2 T=1, its kernel is the annihilator of a unique nonzero p in G. The three lines through p have equal defect s; the other four lines equal s+t, t the unique nonzero value of T. If both values are nonzero, section 2 gives a contradiction. Exactly the following two nonconstant possibilities remain, with d!=0:
- Weight three: d on the three lines through p, zero on the four not through p (s=d,t=d).
- Weight four: zero on the three lines through p, d on the four not through p (s=0,t=d).

Here weight means number of nonzero defects, not matrix rank. In particular any nonzero pattern whose defect values span a binary one-space is covered, as is every rank-one affine pattern whose two distinct values are both nonzero. This is not a classification of rank(T)>=2.

**Weight four.** Section 2 gives rank R_p<=2 by taking D=R_p and any line not through p. If rank R_p=2, all six other residuals have rank three, with the equality and overlap restrictions for every one of the four nonzero lines. If some nonzero line has rank sum eight, rank R_p<=1, and its update has exactly the off-diagonal form described above after normalizing the line sum.

**Weight three.** After scaling outputs by d^{-1}, subtract from the scalar coefficient function an additive scalar function so that its only nonzero value is 1 at p: that function has exactly the required defects, so the difference has zero defects and is additive. This is a pure rank-analysis operation, not a claim that arbitrary scalar shear preserves AU tests. There is now an additive binary matrix map A on G with A_p=I+R_p and A_x=R_x for x!=0,p (rescaled R). Let H=A_p. For every other nonzero x, A_x+A_{x+p}=H; hence 5<=rank H<=6.

Rank six is impossible. In that case the two summands in each such pair have rank three and complementary images in im H, and both vanish on ker H (rank additivity). They descend to maps on V/ker H, identified with im H by H. Every normalized map A_x in this 6-space is a projection since it and its rank-three partner have complementary images and sum to I. The map for p is I; the normalized system is additive, so the square of a sum of any two projections shows that they commute in characteristic two. They are simultaneously diagonalizable over F2. Each common eigencharacter lambda:G->F2 satisfies lambda(p)=1. For a basis u,v,p let the multiplicities of (lambda(u),lambda(v))=(0,0),(0,1),(1,0),(1,1) be a,b,c,e. The ranks of u,v,u+v are all three; thus c+e=b+e=b+c=3 and a+b+c+e=6. This has no integer solution. Therefore rank H=5, rank R_p=3, and R_p is a projection: its 3-dimensional fixed space equals its image. For each x!=0,p, the common kernel of A_x,A_{x+p} has dimension >=2 inside ker H (dimension three); therefore restriction of A_x to ker H has rank <=1, and the dual statement gives rank <=1 after projecting its output modulo im H. These constraints do not require AU pair tests.

## 4. Exact abstract rank-two update normal forms

For a nonzero line of weight four and rank R_p=2, normalize the line sum to I. Each B_i has rank three, so write W as the external direct sum of their images, dim W=9. Let A:W->V sum the inclusions, and B:V->W give the three components B_i; AB=I. Thus ker A=<k>, im B=ker phi, phi(k)=1. For each block W_i, A|W_i is injective and the projection of im B onto W_i is surjective, so both k and phi have at least two nonzero blocks. Conversely any such (k,phi) gives a valid triple, with B_i equal to the quotient of the ith block of the unique section into ker phi.

Independent GL(3,2) basis changes in the three ordered blocks normalize each k_i!=0 to its first coordinate vector. On a nonzero-k block the covector phi_i is zero, first-coordinate covector (phi_i(k_i)=1), or second-coordinate covector (nonzero but phi_i(k_i)=0); on a zero-k block it is zero or the first-coordinate covector. There are exactly 28 ordered types with >=2 nonzero blocks on both sides and phi(k)=1. These cover every ordered triple up to conjugacy (after output normalization); uniqueness of the conjugacy representative is not needed.

The exact [Python checker](../sims/rank7_perturb49.py) constructs these 28 triples on W/<k>, enumerates all 10795 binary two-spaces for possible image and row support of D, filters by the equalities in section 2, and checks all six rank-two maps for each remaining ordered support pair by literal binary elimination. The totals:

| # nonzero k blocks | # nonzero phi blocks | # blocks with phi_i(k_i)=1 | ordered types | compatible D across these representatives |
|---:|---:|---:|---:|---:|
|2|2|1|12|510|
|2|3|1|6|42|
|3|2|1|6|42|
|3|3|1|3|0|
|3|3|3|1|2|
|Total|||28|596|

These are exact counts of maps over normalized ordered triples, not orbit counts of D under their stabilizers and not counts of AU solutions. The algorithm is exhaustive: every rank-two map is determined by its image and row two-spaces and an isomorphism between the row-defined quotient and the image (six choices). Each two-space has unique ordered nonzero vectors a<b<a+b. Intersection dimensions and ranks are computed over F2. The result is a small explicit structural catalog for the rank-two-update case, suitable for imposing actual scalar pair tests next.

## 5. Rank-only obstruction is not sufficient

Both remaining one-dimensional defect patterns genuinely occur for abstract rank<=3 residuals with no scalar directions on G. For weight three, take the additive diagonal map A_x whose eight coordinate characters have binary encodings [0,0,0,1,1,2,4,7] (characters are dot product with x). Set f_7=1, other f_x=0, and R_x=A_x+f_x I. Residual ranks for x=1..7 are [3,2,3,2,3,2,3]. For weight four, let B1,B2 be projections onto the first and second three-coordinate blocks; let D send the first vector of the second block to the first vector of the first block and vanish elsewhere. Take A_x=x_1 B1+x_2 B2+x_3 D; f_3=f_7=1, others zero. Residual ranks are [3,3,2,1,3,3,3]. The seven line defects are respectively nonzero on three lines through p=7, and four lines not through p=4. Both examples are reproduced in the Python checker. Neither satisfies any asserted AU invertibility tests. Thus a rank-only impossibility theorem for all nonconstant patterns is false.

## 6. Reproduction and remaining work

Run python3 sims/rank7_perturb49.py from the problem directory; expected totals 28/596 and both witness checks. The exact [Lean arithmetic and affine-defect identities](../sims/RankDefect49.lean) locally checked on Lean 4.36.0-rc2 with --error=hasSorry and all nine named declarations have only propext, Classical.choice and/or Quot.sound. These verify the numerical inequalities and binary affine identity, not the full rank-theoretic proof or Python census.

Remaining: apply the actual scalar-field pair tests to the weight-three/weight-four normal forms, then rank(T)>=2. No claim of eliminating the additive decomposition (T=s=0), arbitrary nonscalar top, or the remaining irreducible nonscalar-bottom pencils. No original-question count.
