# The exceptional A4 second high grading: exact classification and universal torsion

Agent 24, 2026-12-06. New author-level companion to [the all-m triangle-free adjacent-grade theorem](triangle-free-all-m-next-grade-agent24.md). This is an integral presentation theorem, not an extrapolation from modular ranks. Independent nonauthor review and literature priority remain pending; no new numbered-conjecture count.

## 1. Statement

Let G be any finite simple triangle-free graph, with v vertices, e edges, c4 unoriented squares, and h induced K_(2,3) five-sets. Put A4=Z[x]/(x^4), j=3(v-2). Define P as the F2 vector space on induced pentagons modulo the relation that the sum of pentagons containing any fixed induced four-vertex path is zero. Write p=dim P (equivalently the binary nullity of the containment matrix with columns pentagons and rows induced P4).

Define X=Hom(K2,G)/swap. Here Hom(K2,G) is the finite cell complex of products of simplices Delta_A x Delta_B for ordered nonempty sets A,B with every cross-edge present. Swapping the two factors gives a free involution; its quotient has sign local system Z_sgn. Write N=N(G) for the simplicial complex of nonempty sets of vertices having a common neighbor (isolated vertices omitted). The integral cellular chain map f:C(X)->C(N) is transfer to the double cover followed by first projection. Put K=ker f and z2=rank ker(partial:K2->K1). Then

    H^(1,j)(G;A4) = Z^((v-3)c4-h+z2) + (Z/2)^p + Tor H_2(X;Z_sgn),
    H^(2,j)(G;A4) = 0.                                    (T)

All sums are direct sums. The cycle contribution is zero when v<4. Empty complexes use zero chain groups. In particular every finite abelian group is realizable as the ENTIRE torsion subgroup in this single grading by a finite bipartite graph. This contrasts with the torsion-free formula for every m>=5. In bipartite connected components the sign local system is trivial. The theorem supplies a small explicit integer matrix for computing z2 and torsion, and a separate binary pentagon matrix.

## 2. Original integral columns and detecting functionals

In complementary degree 6 write R_ij(b) for a one-edge state whose outside deficits b sum to <=3. Its glued deficit is 3-sum b. Put rows with absent edge ij equal to zero. The d0 column indexed by a in [0,3]^V, sum 6, is

    sum_{ij in E, a_i+a_j>=3} R_ij(a outside ij)=0.          (1)

Support is the endpoints and all positive outside entries; support has size <=5. A column with a label 3 may have terms on one more vertex than its positive support. The complete list of positive-support label types is (2,1,1,1,1), (3,1,1,1), (2,2,1,1), (2,2,2), (3,2,1), (3,3). Thus the following elimination accounts for every column.

Let M=coker d0. For each distinct edge pair D_ef is the corresponding coefficient of d1, vanishing on (1). For disjoint edges take a row on e with outside deficits 1,2 on f; it has only that D-coordinate nonzero, a unit. For adjacent edges take a row on e with outside deficit 3 on the third vertex of the pair; it too has precisely its designated D-coordinate nonzero. These rows give an integral section of d1 onto the full two-edge group, even after the splittings below since those summands are in ker d1. Every three-edge set is a forest, so C^3 in this grade is zero. Consequently H2=0 and H1 is isomorphic to the quotient of M by the chosen D-section.

For each square C, use the integral first-high-grade square functional lambda_C from [the all-algebras theorem](all-algebras-agent24.md), exact 561a2306b0a23568d6ba5a50914f4db12cfe3e9c (A36 nonauthor ACCEPT). In complementary degree 5 it has alternating unit values on four-support rows whose outside labels are (1,1). On C plus isolated q define L_C,q in complementary degree 6 by deleting the q deficit if it equals 1, then applying lambda_C, otherwise zero. Extend by zero off this subgraph. On C alone define L_C by first multiplying at a fixed vertex i of C by x, then applying lambda_C. It has unit value on R_e(1,1) for an edge incident with i. These are full column-annihilating maps: multiplication at a vertex commutes with the differential, and restriction to a subgraph followed by zero extension of a row functional is legitimate because a positive deficit outside the subgraph makes every retained row zero, whereas if there is none the retained column is precisely the subgraph column. Both L_C and D vanish on five-support rows.

## 3. Five-support reduction and its free splitting

On a five-set S the only possible row A_e^S has all three outside labels 1. Columns (2,1,1,1,1) give precisely the unsigned star relations sum_{e incident i} A_e=0. On a bipartite graph multiplying rows of the vertex-incidence matrix by the bipartition signs reduces it to the oriented incidence matrix. The resulting group on edge generators is free of rank |E(S)|-5+components, with free coordinates detected by cycle functionals. On <=5 vertices the only triangle-free nonbipartite case is the chordless pentagon itself: an odd cycle has length at least 5, and a chord would form a triangle. Its unsigned incidence quotient is Z/2, with every edge representing the same element t_S. Every bipartite induced five-set has square cycles only; if more than one, it must be K_(2,3), since the extra vertex has exactly two opposite neighbors on a square. Thus the sum of the free ranks is

    b5 = (v-4)c4 - h.

The convention for v<4 is zero. On a five-set with one square, L_C,q detects a chosen square edge with unit value. On K_(2,3) choose two fundamental cycles sharing a two-edge path; one edge in each exclusive path gives a diagonal matrix of units for the two cycle functionals L_C,q. These maps vanish on all other five-supports and on the pentagon summands. Hence the selected free generators split integrally in the full M, and their quotient kills all A rows except on pentagons, where A_e=t_S and 2t_S=0. No claim has yet been made that these pentagon generators survive the lower-support relations.

## 4. Four-support reduction

On Q of size four write I_ij=R_ij(1,1), and B_ij^k for the outside label 2 at k and label 1 at the remaining vertex. Put a_ij(Q)=sum_{x outside Q} A_ij^(Q+x). Columns (3,1,1,1), with center i, give

    sum_{j in Q} I_ij + sum_{x outside Q} A_ix^(Q+x)=0.

The five-support star relations identify the second sum with -sum_j a_ij. Thus the shifted variables I_ij-a_ij have homogeneous star relations. Each forest Q has zero shifted variables by leaf elimination. Each square Q has one alternating generator, since no pentagon contains a square, so a=0 there. Choose the indicated unit-detected I row for each square and split off its Z using L_C. (D is zero on all I.) After these two free splittings, the only nonzero I rows can occur on induced P4's; on each such Q all its three edges have I=T_Q=sum_{S pentagon containing Q} t_S. Indeed deleting any vertex from a pentagon gives an induced P4.

Now also quotient by the selected D-section, choosing one B row for each disjoint edge pair and one outside-3 row for each adjacent pair. The sole remaining four-support equations, the high-pair columns (2,2,1,1), are

    I_ij + sum_{k in Q minus {i,j}} (B_ik^j + B_jk^i)=0     (2)

for each unordered high pair i,j, even if it is absent. All B equations below are integral substitutions; the converse follows from the displayed reverse assignments.

* Q has zero or one edge, or just two adjacent edges: all B are zero. With one edge ij, high pairs ik and il kill the respective B_ij^k,B_ij^l. With two adjacent edges ij,ik, the high pairs jl,kl kill B_ij^l,B_ik^l; high pairs ij,ik kill B_ik^j,B_ij^k. Isolates cause no additional variable.
* Two disjoint edges: choosing high pairs across the matching identifies the two B values on each edge, and their sums are zero with the opposite edge. The selected D-section kills them.
* Three-leaf star, center i, leaves j,k,l: the six high-pair equations give b_i(j,k)=B_ij^k=-B_ik^j, skew in its two leaves, and b_i(j,k)=b_i(k,l)=b_i(l,j). Thus one unrestricted generator s_(i;j,k,l), alternating in the ordered leaves.
* Path a-b-c-d: denote B on ab by Ec,Ed, on bc by Fa,Fd, on cd by Ga,Gb. The six equations are T+Fa=0, T+Ec+Gb=0, T+Fd=0, Ec+Fa+Ga=0, Ed+Ga=0, Ed+Fd+Gb=0. They give Fa=Fd=-T, Ga=-Ed, Ec=Ed+T, Gb=T-Ed, 3T=0. Since 2T=0, T=0. Conversely with T=0 these assignments solve all equations. The remaining disjoint-pair section kills Ed, leaving all B zero. The relation T_Q=0 on the pentagon variables is EXACTLY the independent binary P4 containment relation; it decouples from all later variables.
* Square with cyclic order 1,2,3,4: write (x,x')=(B12^3,B12^4), (y,y')=(B34^1,B34^2), (z,z')=(B14^2,B14^3), (w,w')=(B23^1,B23^4). High pairs give z+w=0, z'+w'=0, x'+y=0, x+y'=0, x+z'+w+y=0, x'+z+w'+y'=0. Choose the D-sections x'=z=0. Exactly one residual generator x remains: y'=z'=-x, w'=x, the other values zero. Reversing this assignment satisfies all six equations. A section-independent description (once I=0) of the oriented square generator is
      q_(i,j,u,k) = B_ju^k - B_ju^i
  on the cyclically ordered square i-j-u-k. The equations show that it is invariant under cyclic rotation and changes sign under reversal. The explicit local solution above verifies these assertions directly for all four rotations and their reversals.

These are all triangle-free graphs on four vertices. In particular the pentagon group P has separated as a direct summand, and the remaining B-generators are oriented stars and squares only.

## 5. Triple-support and pair-support coupling

For T={i,j,k}, use Y_i(a) for the row on the opposite edge jk with positive outside deficit a at i (1<=a<=3). Set absent-edge rows to zero. Column (2,2,2) gives sum_i Y_i(2)=0. Column (3,2,1) with 3 at i and 2 at j gives

    Y_i(3)+Y_j(2)+Y_k(1)+E_ij=0,
    E_ij = sum_{x outside T} B_ix^j(T+x).                  (3)

If T has one edge, the E's are all zero because no induced star or square contains a three-set with precisely one edge. The six permutations of (3) kill each of the three Y values. If T is independent, only the stars centered outside T adjacent to all three contribute; all six equations are equivalent up to sign to

    sum_{x common neighbor of i,j,k} s_(x;i,j,k)=0.         (4)

For a wedge j-i-k, put X(a)=Y_j(a), Z(a)=Y_k(a) and Y_i=0. The seven equations are

    X2+Z2=0,
    X2+Z1+Eij=0, Z2+X1+Eik=0,
    X3+Z1+Eji=0, X3+Z2+Ejk=0,
    Z3+X1+Eki=0, Z3+X2+Ekj=0.

Choose Z3=0 as the adjacent D-section. The exact solution is X2=-Ekj, Z2=Ekj, Z1=Ekj-Eij, X1=-Ekj-Eik, X3=-Ekj-Ejk, subject precisely to Eij-Eji+Ejk=0 and Eik-Eki+Ekj=0. Substitution checks all seven equations, so this is not just a necessary condition. A fourth vertex x adjacent only to center i in T contributes the star s_(i;j,k,x) to the first constraint and its negative to the second. A fourth vertex x adjacent to both leaves contributes the square q_(i,j,x,k) to the first, negative to the second, by its section-independent formula. All other configurations contribute zero. Triangle-freeness excludes other star/square patterns. Hence the exact wedge relation is

    sum_{x in N(i) minus {j,k}} s_(i;j,k,x)
      + sum_{x in N(j) intersect N(k) minus {i}} q_(i,j,x,k)=0.   (5)

Finally column (3,3) on an actual edge has coefficient one on its empty-outside row, so eliminates that row. On a nonedge pair j,k, it gives a sum over common centers i of Y_j(3)+Y_k(3) on their wedge. The six equations above give this sum per center as -Ejk-Ekj (independent of which section was chosen). No star contributes to these E's. Each square j-i-k-x with opposite j,k is counted twice, at centers i and x; the four B terms are precisely the high-pair equation (2) for the absent pair j,k, so their sum is zero. Thus no new pair relations arise. Every column has now been eliminated or accounted for.

This proves directly, without topology, the integral isomorphism

    H1 = Z^((v-3)c4-h) + P + R,                            (6)

where R has oriented-star and oriented-square generators with precisely (4),(5) as relations. All orientations reverse signs as described. The argument gives a literal smaller integer presentation valid for arbitrary graph orders.

## 6. Topological interpretation of R

Write Y=Hom(K2,G), X=Y/swap, and N=N(G). The cells of X in degrees 0,1,2 are edges, wedges, and three-leaf stars or squares. Orient a wedge W_(i;j,k) from edge ij to ik, and a star by its ordered leaves. Its cellular boundary is W_(i;j,k)+W_(i;k,l)+W_(i;l,j). Orient a square with cyclic labels i,j,u,k by the boundary W_(i;j,k)+W_(j;u,i)+W_(u;k,j)+W_(k;i,u). These are the boundaries of the product cells up to choice of orientation, and the orientation of a star or square agrees with its generator sign in (4),(5).

The cellular transfer t:C(X)->C(Y) sends each oriented cell to the sum of its two oriented lifts. The first projection pi:Y->N is cellular: a product of positive-dimensional factors maps to a face of lower dimension, whereas a simplex times a vertex maps homeomorphically to the simplex. Thus f=pi_*t in degree 2 sends a star to its oriented leaf triple and a square to zero; in degree 1 it sends a wedge to the oriented pair of leaves; in degree 0 it sends an edge to the sum of its endpoints. This is a chain map. In every positive degree f is onto, since each simplex with a common neighbor is the projection of the product of that simplex with a singleton (and the other lift projects to a lower-dimensional cell).

Let M2 be the stacked matrix (partial_2,f_2):C2(X)->C1(X) direct-sum C2(N). Its rows are precisely (5) and (4); independent triples without common neighbors are zero rows. Thus R=coker M2^T. Split the surjective f_2 over Z. Elementary integral row/column operations eliminate its unit section, identifying coker M2 with coker(partial_2 restricted to K2) in C1(X), where K=ker f. Since C1(X)/K1 is free, the torsion of this cokernel is the torsion of K1/partial K2, hence of H1(K) (the further quotient by cycles maps to a free subgroup of K0). The nonzero Smith diagonals of an integer matrix and its transpose agree. Also rank R=rank ker M2=z2. Therefore R=Z^z2+Tor H1(K).

To identify H1(K), first note pi:Y->N is a homotopy equivalence. Here is a finite-poset argument rather than an appeal to a particular Hom-complex convention. The face-poset map sends (A,B) to A. For any nonempty simplex A0 of N, its inverse upper ideal consists of A containing A0. The order-preserving maps (A,B)->(A0,B), then (A0,B)->(A0,N(A0)), are pointwise comparable (first below, second above); they contract this inverse upper ideal to a point. The usual finite-poset fiber argument follows by forming the poset mapping cylinder with relations q<=p iff q<=pi(p). It retracts to the target via p->pi(p) by a pointwise-below comparison. Delete target elements in decreasing order: the upper link of each deleted vertex is the contractible inverse upper ideal, so each deletion is a homotopy equivalence (its link is a join with a contractible complex). What remains is the source. On barycentric subdivisions the cellular projection is homotopic to the face-poset map: both map each simplex into its largest projected face, which is contractible. This proves the claimed equivalence, including componentwise disconnected graphs.

Use homological mapping cones with differential d(y,x)=(dy+f(x),-dx). For n>=2, H_n(cone f)=H_(n-1)(K), because f is onto in positive degrees. Explicitly, in a cycle choose z with f(z)=y and subtract d(0,z), leaving (0,x+dz) in K; conversely if (0,k)=d(y',z), lift y' to u with f(u)=y' to see that z+du lies in K and has differential -k. Since pi is a homotopy equivalence, the induced map cone(t)->cone(f) is a homology isomorphism by the long exact cone sequences. The transfer t is an injective chain map and its image is the invariant sum of two lifted cells. Its quotient is the cellular chain complex on X with sign local coefficients: the two lifts become negatives of each other and the incidence maps are exactly the signed transport along the double cover. Thus H_n(cone t)=H_n(X;Z_sgn). In particular H1(K)=H2(X;Z_sgn), proving (T). This argument does not assume an orientable quotient or a connected graph.

For explicit ranks, f is onto in degrees >=1, so k2=rank K2=#stars+#squares-#neighbor triples, k1=#wedges-#neighbor pairs. Degree zero f is unsigned incidence, with k0=e-v_nonisolated+b where b counts bipartite connected components with edges. The same cone argument in degree 1 uses surjectivity of f_1,f_2, giving H0(K)=H1(X;Z_sgn). Consequently z2=k2-k1+k0-beta1^sgn+beta2^sgn, where beta_i^sgn is the rational rank of H_i(X;Z_sgn). Or compute z2 directly by rational nullity of M2.

## 7. Universal torsion in bipartite graphs

For connected bipartite G, Y consists of two ordered copies of X, according to which bipartition contains A. The double cover splits, so Z_sgn is the trivial integral system. Take any finite connected simplicial complex L with at least one vertex and form its incidence bipartite graph G with parts vertices of L and maximal faces of L, joining membership pairs. The copy of Y with A on the vertex side projects onto precisely L, and the inverse-upper-ideal proof above gives X homotopy equivalent to L. The graph is connected, triangle-free, and has no pentagons. Hence (T) gives

    Tor H^(1,3(v-2))(G;A4) = Tor H2(L;Z).

For any integer p>=2, form a simplicial mapping cone of the degree-p covering of a 3p-cycle with vertices s_i onto a 3-cycle t0,t1,t2. Its mapping cylinder has triangles [s_i,t_(i mod 3),t_((i+1) mod 3)] and [s_i,s_(i+1),t_((i+1) mod 3)], with cyclic indices; cone the source circle by adding [c,s_i,s_(i+1)]. This is a finite simplicial complex realizing the mapping cone, with H1=Z/p by the cone exact sequence. Suspend with two fresh vertices to get H2=Z/p. Wedge such suspended complexes at one vertex for the invariant factors of any finite abelian group; reduced homology is their direct sum. This proves realization of the entire prescribed torsion subgroup, not merely divisibility or occurrence of a summand. The construction uses 21p+6 vertices and 72p edges in the incidence graph for a single cyclic factor (3p+6 vertices in suspended L, 18p maximal tetrahedra). For p=2,3 the small independent modular diagnostics below detect the predicted prime.

This differs from the earlier A3 neighborhood/Hom-complex torsion mechanism of Pabiniak–Przytycki–Sazdanovic [arXiv:math/0607326v1](https://arxiv.org/abs/math/0607326), and from A78's cone-transfer theorem: here G itself is bipartite, no added universal vertex, A4, exactly the second high grading, and the entire torsion is controlled by H2 instead of H1. No literature priority assertion is made without independent source work.

## 8. Pentagon summand and examples

For a blowup of C5 with independent parts of positive sizes a0,...,a4, each induced pentagon chooses one vertex per part. Each P4 containment equation sums its coefficient along the missing coordinate. The kernel of this system is the tensor product of the five augmentation kernels over F2 (choose a splitting into one unit-sum vector and the kernel in every factor). Thus p=product_i(a_i-1), including zero if any part is singleton. In particular this source of 2-torsion is independent of the sign-homology torsion.

For K_(3,3), X is Delta^2 x Delta^2, so twisted Betti ranks vanish in positive degrees. Here c4=9, h=6, and explicitly k2=6+9-2=13, k1=18-6=12, k0=9-6+1=4, so z2=5 and H1=27-6+5=26, in agreement with the exact literal unit-pivot test. For a single C5, no square or star; every induced P4 has one extension, so P=0 and H1=0. More generally if girth>=5, there are no squares, each triple has at most one common neighbor, hence (4) kills every star, and each P4 has at most one pentagon extension (two common neighbors of its endpoints would create a square). Thus H1=0 for all such graphs.

## 9. Reproducibility and boundaries of evidence

[Lean local algebra](../sims/GradeFourStructure24.lean) kernel PASS seven named lemmas: path reduction including the integral cancellation of 2T and 3T, star and square reductions, square reverse assignment, wedge reduction and reverse assignment, nonedge pair cancellation. Lean 4.36.0-rc2; only propext, Classical.choice, Quot.sound. Not a formalization of the whole graph/topological argument.

[Independent literal/structural matrix diagnostic](../sims/check_a4_structure_agent24.py) compares original degree-six columns against the derived matrix over F2,F3,F1000003: PASS all 171 triangle-free atlas graphs of orders 2..7, six complete bipartite examples, C5 blowups with part size 2 or 3. The latter give literal cokernel dimensions (366,365,365) and (3087,3055,3055); pentagon nullities 1 and 32. The efficient incidence-complex generator confirms for p=2 graph order 48, 144 edges, reduced matrix 3972x3778, R dimensions (461,460,460,460) over primes 2,3,5,1000003; p=3 graph order 69, 216 edges, 11292x11139, dimensions (1167,1168,1167,1167). Larger p=5 dense sparse-elimination run exceeded the interactive command timeout; no numerical claim for it. Modular ranks do not by themselves prove integral invariant factors; (T) and the mapping-cone construction do. No independent review yet, no extra original count.
