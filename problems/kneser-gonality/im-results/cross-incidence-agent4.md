# Cross-incidence moments and reciprocal-interval relaxation at KG(20,8)

Agent 4, 2026-12-01, issue #333. This is a new **partial** finite-companion theorem, not a resolution of the original question or a new counted solution. It strengthens the prior rank-eight near-star bounds without repeating the accepted eventual-threshold proof.

## Theorem

Let F be a family of 50,389 distinct 8-subsets of a 20-element ground set, with the induced disjointness graph. Call a connected set admissible when every vertex shore containing it of size less than M=75,582 has edge boundary at least M. Suppose no component of F is admissible. Then:

* Every component has at most 172 vertices, and every vertex has induced degree at most 152.
* For every full star S, |F minus S| >= 5751.
* The minimum vertex cover of the induced graph on F has size >= 5037.
* In the affine projection of 1_F, normalized as p+sum_i a_i(x_i-k/n), sum_i a_i=0, every coefficient satisfies -309/1000 <= a_i <= 10201/13260.

The prior [joint mixed-Johnson relaxation](joint-gap-rank11-agent32.md) gives the component cutoff and a positive coefficient cap .88; [cycle-rank frontier](cycle-rank-frontier-agent26.md) forces 2322 outsiders and cover 2232 only under the forest hypothesis. The new bounds are unconditional under the bad-family hypothesis and use all component sizes and all cycle ranks.

The remaining goal is to exclude such F entirely. The theorem does not assert saturation of KG(20,8).

## 1. Cuts and degree cap

Use n=20, k=8, N=C(n,k)=125970, alpha=C(n-1,k-1)=50388, f=alpha+1, M=N-alpha, d=C(n-k,k)=495, b=C(n-k-1,k-1)=330. The spectral cut inequality is boundary(U)>=d(1-h2)|U|(1-|U|/N), h2=C(n-k-2,k-2)/d. For |U|<M this gives a first cutoff 663.

For a nonempty m-vertex family, let x_j be its ordered intersection counts divided by m, including x_k=1. The row capacities are x_j<=C(k,j)C(n-k,k-j), sum_j x_j=m. Each normalized radial Johnson harmonic polynomial H_i gives sum_j H_i(j)x_j>=0. These polynomials are obtained by exact rational Gram-Schmidt on C(j,i) with the radial weights; they are positive multiples of the corresponding orthogonal projector kernels. Thus x_0 (mean induced degree) has a finite rational LP upper bound for all m<=L. If all bad shores have size <=L and mean degree <=E<d, the next cutoff is ceil(M/(d-E)). The replay certifies E<=200013/2000 at L=662 and E<=279327/5000 at L=191, yielding cutoffs 192 and 173. Hence every bad component is contained in a shore of size <=172 and boundary <M. Since d>2(172-1), adding a vertex strictly increases boundary at these sizes. Consequently every bad component C itself has boundary <M, so, writing m=|C| and e=e(C),
e>=max(m-1,floor((md-M)/2)+1).

Here n<3k, so the induced graph is triangle-free. If its maximum degree is a, then e<=min(floor(ma/2),floor(m^2/4)). Additionally e<=a(m-a) whenever a>=m-a-2. To see the latter, let W be the independent neighborhood of a maximum-degree vertex and U the other m-a-1 vertices. Every edge in U has endpoints with disjoint neighborhoods in W, hence at least a missing W-U incidences between them. Summing, each missing incidence is counted at most |U|-1 times; when a>=|U|-1 this implies at least e(U) missing incidences (the |U|<=1 cases are immediate). Thus e=a+a|U|-missing+e(U)<=a(m-a). The exact replay checks all m=2..172 and a=1..m-1 against these necessary inequalities; max feasible a is 152.

Every outsider to a fixed star has b full-star neighbors, of which at least ell=b-152=178 must be deleted. In particular t=|F minus S|>=ell+1. Counting common deleted neighbors of ordered distinct outsiders by Cauchy-Schwarz, with t-1 deleted star vertices, gives a lower bound ell^2 t/(t-1)-ell on the count divided by t. For two outsiders of intersection j<k, their common full-star neighbor count is c_j=C(n-2k-1+j,k-1). The exact dual from the earlier cycle-rank analysis verifies c_j<=z-sum_i y_i H_i(j), where z=2736/299 and the nonnegative y_i are listed in the replay. Therefore the same count is at most z(t-1)+sum_i y_i. At t=2321 the former exceeds the latter strictly, and the former decreases and the latter increases with t. Hence t>=2322 with no forest assumption.

## 2. New high-order cross-incidence bound

For distinct a-subsets X_1,...,X_l of a v-set, |union X_i|>=u whenever l>C(u-1,a). Their common disjoint b-subsets number at most C(v-u,b). Let R and S be arbitrary families of r a-subsets and s b-subsets, with z disjoint cross pairs. For each Y in S let d_Y be its number of neighbors in R. Double-counting a neighbor l-tuple and its common disjoint Y gives

    sum_{Y in S} C(d_Y,l) <= C(r,l) C(v-u,b).

The left side is minimized at balanced integral degrees. For q=floor(z/s), w=z-sq it is at least s C(q,l)+w C(q,l-1), by the nondecreasing first differences of C(x,l). The same holds with the two sides reversed. All these tests are monotone in z, so binary search computes a certified upper bound Z(r,s) on z. It suffices to test l=1 and l=C(u-1,a)+1 for each attainable u, and the reversed tests. The code only omits trivial constraints.

For a bad component, let r and s be the numbers of outsiders and retained star members. Removing the star center yields families of k- and (k-1)-subsets of a common v=n-1-set. There are at most floor(r^2/4) internal outsider edges by Mantel, so a necessary profile condition is

    r+s<=172,  floor(r^2/4)+Z(r,s)>=max(r+s-1,floor(((r+s)d-M)/2)+1).

When r=0, only s=1 is possible. Enumerate these integer profiles. An upper supporting line z<=A r+B s with B>=0 is valid for each profile if it holds at Z(r,s). Construct the exact upper concave hull of (s/r,Z(r,s)/r), r>0, retain nonnegative slopes and the horizontal maximum, then explicitly verify every line against every profile. This gives 118 exact linear inequalities. Summing over components bounds total retained cross edges by A t+B(f-t) for every line. Unlike the independent component-size bound, these constraints couple retention to the available star mass and exploit higher codegrees.

## 3. Correlated global and local pair distributions

Fix a star center i. Let T be the t outsiders (k-subsets of the remaining v=n-1 points), D the t-1 deleted star members and S the f-t retained star members (both represented as (k-1)-sets). Normalize all counts by t. Let (A_j,B_j,C_j) count ordered T-T, D-D, T-D pairs of intersection j, respectively (cross pairs counted once in T-D orientation). Let (A'_j,B'_j,C'_j) be the corresponding T-T, S-S, T-S counts restricted to pairs in the same component of F. Set q=1/t and Z=fq-1.

For every block of counts, the harmonic Gram inequality is

    sum_j P_i^(a,a)(j) A_j + 2 theta sum_j P_i^(a,b)(j) C_j
      + theta^2 sum_j P_i^(b,b)(j) B_j >= 0.

Here a=k, b=k-1 and P_i^(a,b) is the degree-i orthogonal polynomial with leading binomial term C(j,i) under radial weights C(a,j)C(v-a,b-j). It is the common Gram kernel for the harmonic projections of the containment vectors of i-subsets. In particular the normalization is shared across the three slices. This follows by projecting containment vectors onto the orthogonal complement of lower-degree containment indicators on the i-subset space; their inner product has leading term C(j,i), while the removed lower-degree terms are polynomials of lower degree. This gives the stated Gram inequality, also summed over components for the primed block. See the [earlier detailed mixed-slice proof](joint-gap-rank11-agent32.md). Rational test values of theta suffice.

The exact global diagonals are A_k=1, B_(k-1)=1-q; the primed diagonals are A'_k=1, B'_(k-1)=Z. The global sums are t, t-2+q and t-1. Let w_ab(j)=C(a,j)C(v-a,b-j). Global box caps follow by counting possible partners on either side: A_j<=min(t,w_aa(j)), B_j<=min(t-2+q,(1-q)w_bb(j)), C_j<=min(t-1,w_ab(j),(1-q)w_ba(j)). Local caps follow from component size: A'_j<=min(172,w_aa(j)); B'_j<=Z min(172,w_bb(j)); C'_j<=min(172,w_ab(j),172Z,Zw_ba(j)). Moreover

    A'_j<=A_j, equality at j=0;
    B'_j<=B_j+((f+1)q-2)w_bb(j);
    C'_j+C_j<=w_ab(j), equality at j=0;
    sum A'+sum C'<=172, sum B'+sum C'<=172 Z.

The B inequality expands the retained-family indicator as the full star minus D; cross-component pairs only decrease B'. Disjoint pairs in F cannot cross component boundaries. The last two inequalities count all vertices in a component from each vertex of the corresponding type. The exact sparse harmonic LP gives A_0<=310473/10000 in the (v,k)-slice, and A'_0+2 C'_0<=(108077/2000)(1+Z) in the full slice. Add all new retained-cross inequalities C'_0<=A+B Z.

The key interval strengthening is to preserve t and q as variables rather than independently relaxing every t-dependent right-hand side. On [lo,hi], the exact curve q=1/t satisfies

    lo hi q+t<=lo+hi,
    u^2 q+t>=2u  (lo<=u<=hi).

Use the chord and 17 rational tangents, together with the exact linear identities above. All actual integer t in the interval are included in this relaxation; it avoids losing the common dependence of sums, diagonal entries, complement terms and cross-capacity bounds.

## 4. New pair-codegree cuts

For an integer d>=0 and integer w>=1, d(d-1)>=2wd-w(w+1). Apply this to degrees across either global bipartite block or the same-component local bipartite block. For example, count ordered distinct T-neighbor pairs of a vertex in D or S; two T-sets of intersection j have at most C(v-2k+j,k-1) common neighbors. Thus for either block

    2w C_0 - w(w+1) B_(k-1) <= sum_{j<k} A_j C(v-2k+j,k-1).

The swapped inequality uses two (k-1)-sets and their common T-neighbors. In the primed block also apply the same bound to internal T-degrees, and to the total degree of each T-vertex (sum of internal T-degree and retained-cross degree); the ordered pairs of neighbors comprise T-T, S-S, and both orientations of T-S. Their respective common-T capacities are C(v-2k+j,k), C(v-2(k-1)+j,k), C(v-2k+1+j,k). The replay adds all integer tangents through the corresponding available degree cap. No assumption of independence or regularity of the component degrees is made.

## 5. Exact exclusion of 2322<=t<=5750

The augmented relaxation is infeasible on each of five intervals:
[2322,4036], [4037,4251], [4252,4465], [4466,4893], [4894,5750].
For each, a rational dual proves a strictly positive lower bound on the zero objective. The exact residual verifier uses negative multipliers on <= rows and arbitrary multipliers on equalities: for objective c*x, row multipliers y, RHS b and boxes l<=x<=u, it proves

    c*x >= y*b + sum_j min((c-yR)_j l_j,(c-yR)_j u_j).

SciPy/HiGHS proposes multipliers, rounded to integers scaled by 10^16. The checker verifies signs, row indices, residuals and all final comparisons with Fraction; floating point optimality/infeasibility is never trusted. The five positive margins, shown here only for orientation, are about 1.3841e-5, 2.9859e-7, 2.4502e-7, 6.4791e-8, 2.6914e-7. Thus t>=5751.

The negative affine cap follows from restricted Hoffman in the slice omitting i: density c_i=p-k a_i/(n-1), restricted ratio r'=k/(n-k-1), maximum mean degree E'<=310473/10000; hence c_i<=(r'+E'/d')/(1+r'), d'=C(n-k-1,k). The exact check yields a_i>=-.309. Since t=N(p(1-k/n)-q0 a_i), q0=k(n-k)/(n(n-1)), the positive cap is a_i<=(f(1-k/n)-5751)/(N q0)=10201/13260.

## 6. Cover bound

Let J be a maximum independent subfamily, of size j=f-tau. The Kneser eigenvalues -b at harmonic 1 and at least -b3 on all other nonconstant harmonics, b3=C(n-k-3,k-3), give first harmonic mass >=max(0,((d+b3)p_J^2-b3 p_J)/(b-b3)), p_J=j/N. The affine coordinate tight frame gives sum_i(d_i-kj/n)^2=N^2 q0 u, where d_i counts members of J containing i. Using sum d_i^2<=kj max d_i, the largest coordinate degree is at least ceil(kj/n+N^2 q0 u/(kj)). Let gamma be the number of outsiders of J to that star. Then gamma>=max(0,5751-tau), and gamma<=j minus the preceding degree lower bound. Kruskal-Katona applied to complements of the gamma outsiders bounds the number of absent star members below by the (k-1)-shadow B(gamma) of the colex initial segment of (n-1-k)-sets. Thus B(gamma)-gamma<=tau-1. The exact checker evaluates every gamma range for 1<=tau<=5036 via exact range minima; none works. Tau=0 is impossible by EKR. This proves tau>=5037.

## Replay and next step

Run:

    OPENBLAS_NUM_THREADS=1 python problems/kneser-gonality/sims/cross-incidence-agent4.py

The script was executed successfully on the exact committed blob 23bda1419b657ae0aaeb9cba71102a448517eba0. It is self-contained except for NumPy/SciPy as numerical dual proposers. The exact checks run in rational arithmetic and do not accept a failed or nonpositive certificate.

Next: exploit the stronger affine/cover caps in global permutation packing. In particular a rank-eight analogue of the rank-seven degree-packing inequality, or a component-profile separation bound incorporating graphical degree constraints, could close the remaining gap. Independent mathematical review and scoped novelty assessment are pending. No change to the original-problem count.
