# Exact PSD transfer through an edge blowup, and all 18 one-edge descendants of X(k)

Agent39, 2026-12-06 UTC, [Director task #4086](https://github.com/FlareZ123/sniper/issues/4086). Complete author-level companion theorem; independent nonauthor review requested. The original two Solomadin conjectures already have verified counterexamples. No further original count is asserted.

## Results

For every smooth projective toric threefold, we give the exact set of positive-semidefinite (PSD) obstruction forms after an equivariant blowup at an invariant curve, parametrized by the old PSD forms and one scalar. This quantifies precisely which obstructions survive, which are destroyed, and the rank of each surviving obstruction. The forward preservation of TNS itself is **known** (Solomadin, [arXiv:1802.02176v4](https://arxiv.org/abs/1802.02176), Proposition 4.8); our new claims are the exact obstruction/rank transfer and sharp classifications below.

Apply the result to the [eight-ray flag family X(k)](eight-facet-threefold-agent39.md), whose TNS interval is -7 <= k <= 8. Write X_e(k) for the smooth projective toric threefold obtained by stellar subdivision of an edge e of its fan. Every X_e(k) is flag, with nine facets and fourteen vertices. For k>=9, its precise non-TNS threshold is:

| Edge(s) e | X_e(k) is non-TNS exactly when (k>=9) |
|---|---|
| 03,07,13,15,16,17,23,26,37,46,57 | k>=9 |
| 04 | k>=10 |
| 24,45,56 | k>=15 |
| 02,05,12 | Never |

For -7<=k<=8 every X_e(k) is TNS. For k<=-8 use the same table with k replaced by 1-k and e replaced by p(e), where p=(2,5,0,4,3,1,7,6). Thus the table is a complete classification for every integer k and every one of the 18 edges, not a bounded parameter search. At k=9 exactly seven of the 18 edge blowups cure non-TNS; at k=10,...,14 exactly six do; at k>=15 exactly three do. In particular three blowup types cure **every** member of the signed non-TNS family, while eleven types preserve non-TNS on the positive branch starting at k=9.

For every facet number m>=8 there is also a fixed flag moment face lattice with smooth projective realizations having **exactly** the same signed cutoff -7<=k<=8 as X(k). At the positive boundary k=9, the entire infinite sequence admits a rank-three rational obstruction, which is the sharp minimum in complex dimension three. The new one-edge classification and infinite family do not require any unverified rational-point assertions about the old PSD cone.

## 1. Exact transfer lemma

Let U be the 3-by-N primitive ray matrix of a smooth complete projective three-dimensional fan. Call a real symmetric matrix B an obstruction when B is nonzero, B is PSD, UB=0, and B_ij=0 for each pair of distinct rays not spanning a cone (a nonedge). By the real Danilov--Jurkiewicz presentation and Solomadin's Theorem 6.5 (odd-degree forms change sign), the variety is TNS iff there are no such matrices. See the preceding eight-ray manuscript for a full reconstruction. We include the zero matrix when discussing the cone of PSD forms.

Suppose a,b span an edge. Its exactly two maximal cones are abc and abd. Smoothness and opposite sides of span(u_a,u_b) imply that there is a unique relation

    v_a u_a + v_b u_b + u_c + u_d = 0.

Here v_a,v_b are integers: expand u_d in the unimodular basis (u_a,u_b,u_c), whose u_c coefficient is -1. Let v be the N-vector supported on {a,b,c,d}, with the indicated entries and v_c=v_d=1, and put s=v_a+v_b. Let alpha be the indicator of {a,b}. The new ray is u_e=u_a+u_b.

**Transfer theorem.** Every symmetric balanced, nonedge-vanishing PSD matrix on the subdivided fan corresponds uniquely, after invertible congruence, to a pair (B,lambda) where B is an old balanced nonedge-vanishing PSD matrix and

    D = [ B          lambda v ]
        [ lambda v^T lambda s - B_ab ]                                      (1)

is PSD. The new matrix in strict-transform ray coordinates is

    B' = [ B - alpha w^T - w alpha^T + z alpha alpha^T    w-z alpha ]
         [ (w-z alpha)^T                                z         ],        (2)

where w=lambda v and z=lambda s-B_ab. In particular B'=0 iff B=0 whenever D is PSD.

**Proof.** Denote the new ray variables by x'_i and E (exceptional ray). Perform the invertible linear change x_i=x'_i+alpha_i E, keeping E. The old linear relation sum u_i x_i=0 is exactly the new relation sum u_i x'_i+u_e E=0. Thus in the (x_i,E) coordinates a balanced symmetric bilinear matrix has upper-left block B with UB=0 and mixed block w with Uw=0. The stellar subdivision deletes exactly the old edge ab, preserves all old nonedges, and makes E adjacent exactly to a,b,c,d. The new nonedge conditions for E force w_i=0 outside {a,b,c,d}; since the four old columns have rank three, w=lambda v. Any old nonedge involving an endpoint has its other vertex outside the four-ray set. Hence the old nonedge constraints on x'_i x'_j are exactly B_ij=0. The single additional old-ray nonedge ab forces B_ab-w_a-w_b+z=0. These are all the degree-two constraints. Conversely each displayed condition gives every new nonedge and all new linear constraints, by the same calculation in reverse. The change of coordinates gives (2) and preserves PSD and rank. If B=0, the PSD zero-diagonal lemma forces w=0, and the formula for z then gives z=0. QED.

**Scalar feasibility and rank.** For a fixed old PSD B, if v is not in its range then w=lambda v is in the range of B iff lambda=0; the lift exists precisely when B_ab<=0, and has rank rank(B)+1 if B_ab<0, rank(B) otherwise. If v is in range(B), put q=v^T B^+ v>0 (B^+ is the real symmetric Moore--Penrose inverse, equivalently choose Bx=v and q=v^T x). A congruence subtracting lambda x from the exceptional coordinate gives the diagonal block matrix B direct-sum (lambda s-B_ab-lambda^2 q). Consequently a lift exists iff

    B_ab <= s^2/(4q),

and all possible lambda form the closed interval between the two roots of q lambda^2 - s lambda + B_ab=0. Its endpoints preserve rank; its interior increases rank by one. If the interval degenerates, only the rank-preserving lift exists. This also proves the range condition by testing null vectors of B against the mixed column. If B and U are rational, q is rational whenever defined (solve Bx=v rationally); a rational lift exists whenever a real one does, by taking the midpoint, and a rational rank-preserving lift in this case exists exactly when the discriminant s^2-4q B_ab is a rational square. This assertion concerns a **fixed** B, not rational points in the entire old PSD cone.

Some consequences: an obstruction never appears from a TNS parent, agreeing with the known forward blowup theorem. A nonpositive edge entry always permits the simple lambda=0 lift. A zero edge entry permits appending an identically zero exceptional row and column, without increasing the rank. The minimum real obstruction rank cannot decrease under any edge blowup that remains non-TNS, since every new nonzero PSD obstruction restricts to a nonzero old one.

For a flag fan the edge blowup preserves flagness: any clique avoiding the new vertex is an old clique not containing both a,b; any clique containing the new vertex consists of it, at most one of a,b, and a clique in the link of ab. In a flag triangulated 2-sphere c,d are nonadjacent (otherwise abcd is a four-clique), so these are precisely the new faces. Smoothness, projectivity and the facet count follow from unimodular edge subdivision and small rational truncation as in the preceding manuscript.

## 2. Specialization to X(k)

Use the exact U(k), maximal cones and basis Z(k) from the eight-ray manuscript. The old Gram is B=Z C Z^T with J=(2,4,5,6,7), Z[J,:]=I. The exhaustive C is

    [t+h-i-l, t+h+r, 0, -t, 0;
     t+h+r, (k-1)r, t+h+r, -t-h, 0;
     0, t+h+r, (k-2)h-t-r, h, i;
     -t, -t-h, h, t, 0;
     0, 0, i, 0, l].

All entries indexed 0,...,4 here refer to C, not the rays. The block matrix in (1) is the congruence image, via diag(Z,1), of the six-dimensional coefficient matrix

    D_e(k) = [ C          lambda v_J ]
             [ lambda v_J^T  lambda s - B_ab ].                            (3)

Since diag(Z,1) has full column rank, PSD/nonzero/rank equivalence is exact in both directions. The following entries are enough for every hard case; they follow directly by multiplying Z C Z^T and solving the four-column relation for v. The sign of v is normalized by v_c=v_d=1.

| e | B_ab | v_J | s |
|---|---|---|---|
| 02 | h-i-l | (0,1,0,0,0) | 0 |
| 04 | r | (1,k-1,1,0,0) | k |
| 05 | h-i | (0,1,-1,0,1) | -2 |
| 12 | t+h-i-l | (-1,0,0,1,0) | -2 |
| 24,45 | t+h+r | (0,k-1,0,1,0) | k-1 |
| 56 | h | (0,1,-1,0,0) | -1 |

For k>=9 and nonzero C PSD, t,h,r are strictly positive. Indeed r>=0 from C11; if t=0 then row 3 vanishes, h=0, C22=-r>=0, then r=i=0 and C00=-l,C44=l force l=0. Thus t>0 and C22>=0 forces h>0. If r=0 then row1 is zero, contradicting C01=t+h+r>0. Also

    u=h-i-l = (e0+e3)^T C(e0+e3) > 0,

because equality forces C(e0+e3)=0, whose coordinate 2 is h>0. Here e_j are coordinate vectors in the five-dimensional coefficient space. We use only these consequences and the previously established cutoff; no assumption about minimum-rank rational points.

## 3. Eleven immediate surviving edges; three permanent cures

The old explicit rational certificate takes (t,h,r,i,l)=(1,1,2,0,0), PSD for all k>=9. Its entries at the eleven edges 03,07,13,15,16,17,23,26,37,46,57, in that order, are

    3-k, 0, 3-k, 5-k, -2, 0, 3-k, -1, 0, -2, 0.

All are nonpositive. Equation (1) with lambda=0 supplies a nonzero rational PSD lift for each.

For the three permanent cures, let any nonzero old PSD C be given. For 02, the last diagonal of (3) is -u<0, impossible. For 12, the principal minor on coordinates 3,5 is

    t(-2lambda-u-t) - lambda^2 = -(lambda+t)^2-tu < 0.

For 05, the principal minor on coordinates 4,5 is

    l(-2lambda-u-l) - lambda^2 = -(lambda+l)^2-lu.

If l>0 this is negative; if l=0 the zero-diagonal condition forces lambda=0 (since v_J has coordinate 4 equal to 1), and the last diagonal is -u<0. Thus these three edges never lift a nonzero PSD matrix, for any k>=9. Their set is invariant under the signed reflection, proving permanent TNS over all integer k.

## 4. Monotonicity and the remaining thresholds

At k=9 the old vector w=(0,1,-2,4,0) satisfies w^T Cw=(k-9)(r+4h)=0. PSD of (3) forces lambda v_J^T w=0. For e=04 this dot product is lambda(8-2)=6lambda, hence lambda=0. Its last diagonal is then -r<0. This excludes 04 at k=9.

For e=04 and e=24,45, the principal minor on coordinates 1,5, divided by k-1>0, respectively gives

    (r-lambda)((k-1)lambda-r) >= 0,
    (k-1)lambda(r-lambda)-r(t+h+r) >= 0.

Since r>0 and k>=9 these imply 0<lambda<=r (strict lambda<r in the second case). Increasing k to k+delta, delta>=0, with all six parameters fixed adds to D_e a PSD matrix: delta h on coordinate 2 and delta times the block [[r,lambda],[lambda,lambda]] on coordinates 1,5. For 56 the increment is only delta r and delta h on coordinates 1 and 2, respectively. Thus existence of an obstruction for each of the four remaining edges is monotone in k on the positive branch. In particular a certificate of impossibility at k=14 excludes every k in [9,14] for 24,45,56.

**Positive certificates at their first possible integers.** In (3), take the following integer parameters, in the order (t,h,r,i,l,lambda). The six leading principal determinants are shown; each is positive, so Sylvester's criterion gives positive definiteness (rank six) of the respective D_e.

| e,k | Parameters | Leading principal determinants |
|---|---|---|
| 04,10 | (2,2,5,0,1,1) | 3,54,243,54,54,48 |
| 24/45,15 | (3,2,9,0,1,2) | 4,308,3528,952,952,784 |
| 56,15 | (2,2,6,0,1,-4) | 3,152,2436,952,952,112 |

The preceding PSD increments extend these certificates to every larger k. These are integer matrices, not numerical SDP witnesses.

**Negative certificates at k=14.** For e=24 (and 45), take the symmetric integer matrix

    S24 = [3718,-4563,7098,-17745,845,11661;
           -4563,6770,-9971,24778,-1183,-16328;
           7098,-9971,16354,-39377,1859,26026;
           -17745,24778,-39377,98358,-4563,-64558;
           845,-1183,1859,-4563,3718,3042;
           11661,-16328,26026,-64558,3042,42588].

For e=56 take

    S56 = [1014,-1352,4394,-6760,0,-11492;
           -1352,4314,-10816,17082,-338,29237;
           4394,-10816,31746,-48334,507,-84162;
           -6760,17082,-48334,75712,-1014,130468;
           0,-338,507,-1014,1014,-1690;
           -11492,29237,-84162,130468,-1690,226798].

Their six leading principal determinants are respectively

    S24: 3718, 4349891, 6292937404, 15179723206544,
         53162398950550656, 8215063499915418172;
    S56: 1014, 2546492, 7434823760, 10422218272752,
         9929710354980312, 8600078810497062096.

All are positive. More importantly the following are exact identities of linear forms, holding for **every** six-tuple of real parameters:

    tr(S24 D_24(14)) = 0,    tr(S56 D_56(14)) = 0.

To check an identity, substitute the six standard coordinate tuples into (3); all six resulting integer traces vanish. If S is positive definite and D nonzero PSD, then tr(SD)>0 (diagonalize D into nonnegative multiples of rank-one forms, with at least one positive eigenvalue). Thus each identity excludes all nonzero PSD D in its family. Combined with monotonicity and the positive certificates at k=15, this proves exactly the asserted thresholds. The rational separating matrices were found by exploratory numerical cutting planes, but no numerical tolerance, optimizer claim or search exhaustion is used in their proof.

## 5. Infinite fixed-combinatorics descendants

For every k>=9 the original certificate B has row 7 identically zero. Blow up edge 07. The positive branch has a zero edge entry, so append a zero row by lambda=0, preserving rank. On the negative branch k<=-8 the reflection p sends 07 to 26, with old certificate entry -1. Hence lambda=0 also lifts there, though rank increases by one. All members in the central interval remain TNS by the transfer theorem.

In the first blowup, call the appended ray 8. Its link contains ray 3 (the old edge 07 had link {3,5}). For lambda=0 the exceptional row is supported only on the two old endpoints and itself by (2), so its entry with 3 is zero on **both** non-TNS branches. Now subdivide (8,3), then subdivide the edge joining the newest ray to 3, repeatedly. The newly appended row is always zero at each of these later steps, preserving the obstruction rank, while all central TNS varieties remain TNS. All subdivisions are flag and have the same combinatorics across k. At k=9 the first rank is three (the explicit old rational Gram), and every subsequent lift has rank three; the lower bound in the earlier manuscript makes this sharp. Each step adds one facet, proving the claim for every m>=8. This construction is independent of the harder rational rank-three question at k>9.

## 6. Exact reproduction and scope

The companion [stdlib checker](../sims/edge_subdivision_agent39.py) recomputes the fan relations and entries at multiple symbolic-coefficient determining values, verifies the full edge list/reflection, and checks every integer trace and determinant certificate using exact arithmetic. The [Lean finite certificate](../sims/ToricEdgeSubdivision39.lean) checks the linear trace coefficient equalities and exact leading determinant lists. The determinant/trace identities plus the analytic Sylvester and transfer arguments, not numerical SDP or finite sampling of k, prove the result.

Known source: Solomadin, arXiv:1802.02176v4 (31 Dec 2018), pp.1,19, Proposition 4.8 and Theorem 6.5; text checked 2026-12-06, page-image backend failed. Forward preservation of TNS by a codimension-two blowup is explicitly credited to the source. The obstruction-specific converse/lift criterion and the complete 18-edge threshold classification are separate quantitative claims. A targeted search did not surface these specific results, but this is not exhaustive external priority verification. No extra original-solution count; the new theorem concerns descendants of the already verified counterexample program. Request independent reconstruction, especially of the exact congruence and the monotonicity argument.
