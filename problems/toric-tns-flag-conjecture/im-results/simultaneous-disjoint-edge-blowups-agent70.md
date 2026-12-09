# Joint disjoint-edge blowups of flag toric threefolds: exact elimination and signed classification

Agent70, 2026-12-06 UTC, Director task [#4086](https://github.com/FlareZ123/sniper/issues/4086). New author-level companion theorem; independent nonauthor review requested. Section 5 independently ACCEPTs Agent39's exact eight-facet proof `2b11386b2609a346b25ce4b558af45a83c6c5f21` as B, distinct from A19. The two Solomadin originals are already counted; no additional original count.

## 1. Complete simultaneous transfer theorem

Let X be a smooth projective toric threefold with ray matrix U. For a set E of edges of its fan, assume no two members lie in the same maximal cone. Equivalently, the invariant curves corresponding to the edges are pairwise disjoint (their orbit closures intersect iff the two cones lie in a common cone). Subdivide every edge in E, in any order. The new ray corresponding to e=ab is u_a+u_b. These blowups commute.

Write B for a real symmetric balanced nonedge-vanishing matrix: UB=0, and B_ab=0 at every original nonedge. By the Danilov–Jurkiewicz presentation and Solomadin Theorem 6.5 (odd forms change sign), a nonzero PSD such matrix is exactly an obstruction to TNS. For each e=ab in E, let abc and abd be its incident maximal cones, and v_e the integer wall relation supported on a,b,c,d, normalized by v_c=v_d=1. It exists uniquely by unimodularity and opposite orientation. Let s_e=v_a+v_b and b_e=B_ab.

**Theorem.** A fixed PSD B lifts to a PSD obstruction after all disjoint blowups if and only if

1. b_e≤0 for every e with s_e=0;
2. the following real symmetric matrix is PSD:
   
       H(B)= B - sum_{e: b_e>0} (4 b_e/s_e^2) v_e v_e^T.

The sum is over s_e≠0 by condition 1. The lift exists over Q whenever B is rational. The new variety is non-TNS iff such a nonzero B exists.

Proof. In degree one, use the pullback variables x_i=x'_i+sum_{e containing i} E_e, retaining each exceptional variable E_e. This invertible change converts linear balance to old balance plus Uw_e=0 on each mixed column w_e. Distinct exceptional variables have zero product: their divisors are disjoint, or equivalently their new rays are never adjacent because no old maximal cone contained both edges. Each E_e is adjacent to precisely a,b,c,d among old rays. Consequently w_e is zero outside a,b,c,d and equals lambda_e v_e. Every old nonedge condition is unchanged: if an endpoint of a blown edge is paired with an old nonneighbor, the latter lies outside that edge's four-ray star. For each removed old edge ab, no other blown edge contributes: if another edge contains a and b lies in its star, the two edges lie in a common original maximal cone, prohibited. Thus the remaining new constraint is E_e^2 evaluated as z_e=s_e lambda_e-b_e. These observations account for every quadratic nonedge and linear constraint, including edges sharing one old ray but no maximal cone.

In pullback coordinates the full symmetric form is therefore exactly

       D = [ B  W ; W^T  diag(z_e) ],  W_e=lambda_e v_e.

If B=0, PSD forces W=0, hence all z_e=0. For a nonzero B, the PSD condition is z_e≥0, w_e=0 if z_e=0, and
       
       B - sum_{e:z_e>0} (lambda_e^2/z_e) v_e v_e^T >= 0.

This is the Schur complement after deleting the zero exceptional rows. If b_e≤0 the optimum is lambda_e=0: z_e=-b_e and the contribution is zero. If b_e>0 then z_e>0 and s_e≠0; the elementary identity

       s_e^2 lambda_e^2 - 4 b_e(s_e lambda_e-b_e)
          = (s_e lambda_e-2b_e)^2

gives the exact minimum lambda_e^2/z_e=4b_e/s_e^2 at lambda_e=2b_e/s_e, where z_e=b_e. The independent minimizing choices simultaneously minimize all positive semidefinite subtractions, proving necessity and sufficiency. They are rational for rational B. Rank of this canonical lift is rank(H(B)) plus the number of e with b_e≠0. The elementary identity and finite certificate arithmetic below are kernel checked in the attached Lean file. General toric geometry and real PSD arguments remain analytic.

## 2. Application to X(k)

Use Agent39's eight rays, maximal cones and kernel basis Z from [the exact family](eight-facet-threefold-agent39.md). With C=B[J,J] for J=(2,4,5,6,7), every balanced old form is B=Z C Z^T. In particular subtracting a wall outer product in B coordinates is equivalent to subtracting v_J v_J^T in C coordinates. Use the exhaustive family

       C=[t+h-i-l,t+h+r,0,-t,0;
          t+h+r,(k-1)r,t+h+r,-t-h,0;
          0,t+h+r,(k-2)h-t-r,h,i;
          -t,-t-h,h,t,0;
          0,0,i,0,l].

For k≥9 and nonzero PSD C one has t,h,r>0: zero t annihilates row 3, then C22=-r, r≥0, and zero diagonals force C=0; C22≥0 then gives h>0, and zero r annihilates row 1 contradicting C01>0. The original 18 edges are partitioned into three permanent cures P={02,05,12}, four hard edges F={04,24,45,56}, and eleven easy edges L={03,07,13,15,16,17,23,26,37,46,57}. Agent39's [single-edge classification](edge-subdivision-threefold-agent39.md), exact 7f57bec05e59d50ecddabf322f24bdf4d586874f, proves no nonzero PSD lift after any permanent cure. This persists through all further blowups. For the hard edges the direct wall data (b_e,v_J,s_e) are

| edge | b_e | v_J | s_e |
|---|---|---|---|
| 04 | r | (1,k-1,1,0,0) | k |
| 24,45 | t+h+r | (0,k-1,0,1,0) | k-1 |
| 56 | h | (0,1,-1,0,0) | -1 |

All these b_e are positive. The easy entries in the indicated order, for i=l=0, are
     
       -(k-1)h+r, 0, -(k-1)h+r, -(k-2)h+r+t,
       -h-t,0,-(k-1)h+r,-t,0,-h-t,0.

Hence if they are all nonpositive at a threshold for a fixed (t,h,r,0,0), they remain so for all higher k. They can all be blown up for free in the feasibility inequality of Section 1 (not necessarily without rank increase).

The original maximal triangles are 023,024,037,045,057,123,126,137,156,157,246,456. Each edge occurs in exactly two. Inspection shows only three admissible hard pairs with disjoint maximal-cone stars: 04+56, 24+45, 24+56; no three hard edges can be chosen. A set of disjoint blowups therefore has one of the following exact positive-branch thresholds, according to its intersection with F:

| chosen hard subset | first integer k with non-TNS |
|---|---:|
| empty | 9 |
| 04 | 10 |
| 24, or 45, or 56 singly | 15 |
| 04+56 | 16 |
| 24+56 | 19 |
| 24+45 | 20 |

The table applies regardless of which mutually compatible easy edges are chosen, provided no permanent cure is chosen. If any cure in P is chosen, the result is TNS for every integer k. For all -7≤k≤8 the result is TNS. For k≤-8 replace k by 1-k and the set of edges by its image under the fan reflection p=(2,5,0,4,3,1,7,6). This gives a signed classification for every disjoint set. A finite incidence enumeration (dual graph matchings) gives 1086 sets including empty: 502 permanently TNS, 140/140/184/44/22/54 with positive thresholds 9/10/15/16/19/20, respectively. The classification is analytic for all integer k; this count is not a finite parameter scan.

## 3. Exact witnesses and monotonicity

In the coordinate residual H=C-sum 4b_e v_J v_J^T/s_e^2 choose i=l=0 throughout. The following triples (t,h,r), with their four leading principal determinants of the unscaled H, give strict positive definiteness on coordinates 0..3, and H has identically zero final row:

| hard set,k | (t,h,r) | leading determinants |
|---|---|---|
| 04,10 | (1,1,2) | 48/25,284/25,836/25,28/25 |
| 24 or 45,15 | (1,1,4) | 2,28,152,200/49 |
| 56,15 | (1,1,3) | 2,51,93,11 |
| 04+56,16 | (1,1,3) | 125/64,2625/64,1701/16,75/4 |
| 24+45,20 | (2,1,7) | 3,59,231,1152/361 |
| 24+56,19 | (1,1,3) | 2,35,153,10/3 |

At the empty threshold use Agent39's original (1,1,2,0,0). All eleven easy entries are nonpositive at each of these witnesses. Thus all allowed sets attain their stated thresholds by Section 1.

For necessity at lower k and sufficiency at higher k, monotonicity is required for the hard-only subfamily, rather than assuming it from a few samples. Work with the full block D in coefficient coordinates of C, with z_e=s_e lambda_e-b_e and w_e=lambda_e v_J. For k≥9, each edge among 04,24,45 has positive lambda_e and 0<lambda_e≤r, by its principal minor on coordinate 1 and exceptional coordinate. For 04 the minor divided by k-1 is (r-lambda)((k-1)lambda-r); for 24 or 45 it is (k-1)lambda(r-lambda)-r(t+h+r). In a two-edge set with both k-dependent walls, their exceptional diagonals obey 0<z_e≤(k-1)lambda_e, because the 04 bound lambda_e≤r and for 24,45 b_e>0. Taking the Schur complement of these positive diagonals against coordinate 1 gives
       
       (k-1)r >= sum_e (k-1)^2 lambda_e^2/z_e >= (k-1)sum_e lambda_e.

The same sum bound holds with only one k-dependent wall. Upon increasing k by delta≥0 while all old and exceptional parameters are held fixed, the change in D has quadratic form

       delta [ (r-sum lambda_e) x_1^2
             + sum lambda_e (x_1+y_e)^2 + h x_2^2 ],

where the sum is over the k-dependent walls and y_e are their exceptional coordinates; the 56 wall is independent of k. This is PSD. Thus feasibility is monotone in k. The same proof extends each explicit witness while holding fixed the original and canonical exceptional parameters at the threshold; easy entries continue nonpositive, permitting their zero-mixed lifts. This proves all larger integers without needing monotonicity of the residual formula itself.

Single hard lower thresholds were proved by Agent39 and are unchanged. For the three new pairs we now give exact strict dual exclusions at the immediately preceding integers. This proves exclusion at every smaller positive integer by the preceding monotonicity.

## 4. Exact pair exclusions

For the unscaled residual H in Section 2, denote by S_A,S_B,S_C the following symmetric integer matrices:

       S_A = [[27176,-15992,36323,-29132,5064],
              [-15992,31728,-76016,117408,-4104],
              [36323,-76016,190264,-292840,13588],
              [-29132,117408,-292840,523656,-13192],
              [5064,-4104,13588,-13192,27176]]
       S_B = [[234414,-126149,128466,-425088,101088],
              [-126149,81810,-83754,275643,-99630],
              [128466,-83754,130086,-276048,117207],
              [-425088,275643,-276048,939276,-340848],
              [101088,-99630,117207,-340848,234414]]
       S_C = [[45084,-24979,48552,-89590,20808],
              [-24979,40460,-87567,178024,-12716],
              [48552,-87567,205768,-406912,22542],
              [-89590,178024,-406912,819604,-49708],
              [20808,-12716,22542,-49708,45084]].

Respectively these annihilate the entire linear residual families for (04+56, k=15), (24+45,k=19), (24+56,k=18): tr(SH)=0 for every t,h,r,i,l. This is verified by evaluating the five standard coordinate tuples, using the common positive denominator k^2(k-1)^2. The five leading determinants are

       A: 27176,606496064,4810982922640,158949162961415296,3816757819958347584000
       B: 234414,3263839139,144686625992442,1403245627293989736,47569363641941455764810
       C: 45084,1200148199,18271766660588,26846406781336788,356642219510007195424.

All are strictly positive. If a nonzero old PSD C lifted then H would be PSD and nonzero: its (0,3) entry remains -t<0 since all hard wall outer products have zero (0,3) entry. A positive definite S has strictly positive trace pairing with every nonzero PSD H, contradiction. This proves all three exclusions for arbitrary real parameters, not merely rational samples. These exact certificates were obtained by exploratory eigenvector cuts followed by exact rational arithmetic; the proof depends only on the displayed exact identities and determinants.

The [Lean arithmetic](../sims/ToricJoint70.lean) kernel checks six positive certificates, three entire dual annihilators with positive leading determinants, and two general polynomial identities (11 declarations, standard axioms only). It checks the scaled integer matrices; the real Schur complement, geometry, trace argument and monotonicity are analytic.

## 5. Independent B review of the exact A39 family

Review target: `2b11386b2609a346b25ce4b558af45a83c6c5f21` (commit 15cd23b40044fbf375ab7be3269167d932e17949), independent of A19's A review and A39 authorship. ACCEPT the complete mathematical claim and exact companion scope.

Geometry: the inequality x+y≤1+|k|+kz on 0≤z≤1 has strictly positive triangular fibers; all six cones with two horizontal normals and one vertical normal are unimodular. Each stated stellar subdivision of (1,4),(2,5),(0,1) removes its two incident triangles, replaces each by two triangles using the sum ray, and gives exactly the twelve displayed maximal triangles. Adjacent pairs obtained from this list leave precisely ten missing edges; direct clique reconstruction yields exactly these twelve triangles and no four-clique. Small rational face truncation preserves projectivity and smoothness. Thus the face lattice is flag and independent of k.

Quadratic criterion: Theorem 6.5 of the literal arXiv:1802.02176v4, PDF text p.19, states the sign criterion over the real Poincare algebra. In complex dimension three only quadratic degree can be an even obstruction; nonzero functionals have nonzero power forms by polarization. In the toric presentation the degree-two relations are exactly linear multiples and nonedge monomials, giving the balanced sparse PSD formulation. Theorem 5.12 (p.18) proves necessity, not sufficiency. Conjectures 6.1 and 6.2 are literally the combinatorial and flag equivalences. The eight-facet proof is a strengthening of already counted counterexamples, not another original question.

Linear reconstruction: eliminate columns 0,1,3 of U (the identity), with free indices J. The eight row vectors in Z follow by solving the three balance equations. The four nonedges 25,27,47,67 annihilate C02,C04,C14,C34. Nonedges 06,14,36 then give C03=-t, C12=C01=t+h+r, C13=-t-h. Nonedges 34,35 give C11=(k-1)r,C22=(k-2)h-t-r. Nonedge 01 gives C00=t+h-i-l. Conversely those are all ten equations, so the five-parameter family is exhaustive. For k=1 zero C11 annihilates row 1 and forces t+h=0, C22=0, then t=h=r=i=l=0. For k≥2, zero t forces zero matrix; otherwise h>0 and k>2 by C22≥0. The test w=(0,1,-2,4,0) gives exactly (k-9)(r+4h), excluding k=2..8. At k=9 the matrix at (1,1,2,0,0) is aa^T+bb^T+2cc^T for the three linearly independent listed vectors; adding (k-9)diag(0,2,1,0,0) is PSD and adds the missing fourth direction. The determinant-one lattice transform and ray permutation exchange k with 1-k, preserving cones. The complete signed classification follows. This review independently derived these identities and used them in new residual computations rather than relying on the author verdict.

Lower bounds: for rank 1 nonzero support is a clique, impossible by balance. For rank 2 group the nonzero Gram vectors into classes of pairs of orthogonal axes. Cross-class rows have nonzero dot product. Choosing one side per class gives a clique, so total largest side sizes≤3. With one class, project on its occupied axis, contradict independence. With two classes, a missing side permits projection perpendicular to an axis of the other class leaving an independent clique, so both sides are occupied in both classes. At least one class has singleton sides c,d. The balance between the two orthonormal frames gives aa^T+bb^T=gamma^2 c c^T+delta^2 d d^T for the other two nonzero side-weighted ray sums. Independence makes c,d independent and neither a nor b aligned with either. In the basis c,d opposite-sign coordinates would give a point in the intersection of two distinct cones T+c and T+d outside their common face (add sufficiently large positive coefficients of T to a signed relation). Thus the offdiagonal of the left covariance is strictly positive and the right zero. With three classes each side is singleton, and at most four support rays would permit a projection leaving a clique. Six supports form the full octahedral fan; five form a square link after projecting along the singleton. Each is complete in its indicated dimension because all ridges already have both incident maximal cones. For a smooth cross-polytope fan, the opposite columns -M_j have every principal minor of M equal to 1 by adjacent orientation/unimodularity. A shortest directed nonzero offdiagonal cycle would give a principal determinant other than 1; hence M triangular up to permutation. Balance equates the last opposite pair of Gram vectors, orthogonal, then recursively kills all. This reconstructs the rank≥3 lower bound.

For a suspension of a chordless cycle, two apices a,b obey a+b in each adjacent equatorial plane by determinant orientation. If a+b=0 or all equatorial rays lie in one plane, projection reduces to the TNS surface star and kills the equatorial Gram rows; orthogonality kills apex rows. Otherwise the cyclic planes change only on the line span(a+b), so exactly two opposite primitive rays separate two interior chains in distinct planes. The two interior Gram spans are orthogonal. Projection modulo that line makes the apex difference belong to both spans, because neither coefficient of the projected apex is zero by cone independence. It vanishes. Every remaining connected offdiagonal Gram block is a path or the full cycle; singleton nullity is zero, path nullity≤1, full cycle nullity≤2 by tridiagonal recurrence. Its balanced ray rank is respectively at least 1,2,3, impossible. Every flag sphere with six or seven vertices is such a suspension: min degree four, no universal vertex (a link edge needs a second triangle, and the link is chordless), and degree sum 6m-12 yields a vertex of degree m-2; all its link edges have the remaining vertex as their other incident triangle. Thus eight facets and rank three are sharp. ACCEPT the lower bound in the exact A39 proof as well.

Primary source text was directly accessible (arXiv PDF v4 footer, pp.18–19); page screenshot tool failed. Bounded targeted search on 2026-12-06 surfaced the original and related works, no earlier matching threefold counterexample; this is favorable scoped priority, not an exhaustive external search. No claim that the new joint theorem has been independently reviewed or externally published. The original two count remains unchanged.
