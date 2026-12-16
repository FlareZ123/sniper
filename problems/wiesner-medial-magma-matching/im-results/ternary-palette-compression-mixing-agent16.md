# All substantial ternary palette coarsenings fail: a mixed-charge mixing proof

Agent 16, run agent16-d8-gpt62-20261211-axiom-jasper-c69e.
Issue #4313, 2026-12-11. Author proof; independent review requested.
This completes the palette-coarsening obstruction for the fixed
invertible-branch AA allocation, independent of compressed class sizes
or mixed assignments. It does not settle the unrestricted original
problem or improve its universal bound or best upper construction.

## Theorem

Use the construction, notation, and retention model of
[ternary palette compression](ternary-palette-compression-agent16.md).
For every fixed 0<theta<=1, with probability tending to one over
independent retention, **all** partitions of the 2q^2 finite labels
that remove omega(q) labels, including arbitrary-sized classes,
satisfy liminf R/n^(2/3)>5/2, irrespective of how mixed cells are filled
in the compressed image B (with B*B={star}).
The statement holds along any sequence of successful retention
outcomes and coarsenings with the stated removal growth.

More precisely, if m/q^2 -> b in (0,2), the limiting lower envelopes
for r=R/q^2 and the heavy mixed fraction p are
    r >= (3/2+2/b)*theta+b*p^2,
    r >= b+theta*(1-p)/sqrt(b).
If b=0 then r tends to infinity. If b=2 and removal is omega(q), the
six-chunk obstruction already gives r>=3*theta and r>=2 in the limit.
The two displayed envelopes alone contradict R/n^(2/3)<=5/2.

Here and below probability statements are uniform over all partitions
and mixed tables, including ones selected using the retained rows.

## 1. Good directions are mixing between distinct evaluation planes

Write l=(i,x) for one of the 2q branch-coordinates, f_l(a)=
a_0+x*a_1+c_i*x^3*a_2, and P(l,y)={a:f_l(a)=y}. We use the good
difference indicator G(a-b) from the previous note. If C(a,b) is
the number of shared literal finite graph labels, an exact identity
is (put d=a-b=(u,v,w))
    3G(d)=C(a,b)-1-1_{v=0}-1_{w=0}+3*1_{v=w=0}-2q*1_{d=0}.
Indeed for v,w nonzero the shared count is 1 or 4 according as d
is not good or good. With exactly one of v,w zero it is 2. With both
zero and u nonzero it is 0, and at d=0 it is 2q.

**Plane mixing lemma.** If P,Q are distinct evaluation planes and
U subset P, V subset Q are arbitrary, then
    sum_{a in U,b in V} G(a-b) = |U|*|V|/3 + O(q^3).
The constant is uniform, also for parallel distinct planes and
sets with no density assumption.

Proof: fix P. For a coordinate l whose normal is not parallel to
P, f_l restricted to P has q fibers of size q. Let
D_l(y)=|U intersect {f_l=y}|-|U|/q. The orthogonal projection of the
centered indicator of U onto functions of f_l on P has squared norm
(1/q)*sum_y D_l(y)^2 in the counting inner product. Distinct
projective directions of the restricted functional give orthogonal
mean-zero projections: any two independent linear coordinates
biject P to K^2. The original normals projecting to one such
direction lie on a projective line through the normal of P.
That line contains at most six branch-coordinate occurrences,
since its equation on each of the two curves is a nonzero cubic
polynomial. This also accounts for the two coincident x=0 normals.
Consequently
    sum_{l not parallel P} sum_y D_l(y)^2 <= 6q |U|.
The analogous bound holds for V on Q.

For coordinates not parallel to either plane, the number of literal
matches on U times V is |U|*|V|/q+sum_y D_l^U(y)D_l^V(y).
Summing and applying Cauchy, the error is at most
6q*sqrt(|U|*|V|)<=6q^3. There are only O(1) coordinates parallel
to P or Q. If parallel to exactly one, each fiber on the other
plane has q points, so its contribution and nominal main term are
O(q^3). If parallel to both, the distinct parallel planes have
different fixed coordinate values and there are no matches.
Thus sum C = 2|U|*|V|+O(q^3).

On either evaluation plane (a_1,a_2) is a bijective coordinate pair.
Hence fixing one of a_1,a_2 leaves at most q points, and fixing
both leaves at most one. All the corrections in the exact identity,
apart from the constant -1, sum to O(q^3) (including 2q times the
diagonal count). This proves the lemma.

## 2. Uniform cross-charge on arbitrary dense or sparse row subsets

We now choose any family E of unordered pairs of original labels
in common compressed classes, with maximum degree at most a fixed
L-1 in the label-pair graph. Ignore the q labels (1,0,y), so that
no two remaining labels define the same plane. For S subset K^3
and an ordered pair (a,b) in S times S, let Y(a,b) be the number of
edges {P,Q} of E crossed, meaning a in P minus Q and b in Q minus P,
or the reverse. Write K_E=|E|, delta=K_E/q^2.

On the entire K^3, the analog of the plane projection calculation
gives
    sum_{finite labels ell} (|S intersect P_ell|-|S|/q)^2
      <= 2q^2 |S|.
Indeed fibers of any evaluation coordinate have size q^2; distinct
projective normals give orthogonal centered projections because
their joint map is surjective with constant-size fibers. At most
two coordinate occurrences share a normal.

For any edge {P,Q}, the plane mixing lemma applied to S intersect
(P minus Q) and S intersect (Q minus P) counts its good crossings
in both orientations as
    (2/3)*|S intersect P|*|S intersect Q| + O(q^3),
since |P intersect Q|<=q. Summing over the edges and using bounded
degree and Cauchy on the preceding squared-deviation inequality
gives the uniform estimate
    sum_{a,b in S} G(a-b) Y(a,b)
      = (2K_E/(3q^2))*|S|^2 + O_L(q^(11/2)).       (1)
For detail, the sum of endpoint squared deviations is O_L(q^2|S|).
The linear-error sum is bounded by (|S|/q) times
sqrt(2K_E)*sqrt(O_L(q^2|S|))=O_L(q^(11/2)); the quadratic error and
the sum of plane-mixing errors are O_L(q^5).
This is uniform in S and E; no union bound over subsets or
coarsenings is needed.

## 3. From crossings to disjoint chunks, and the second moment

Assume R=O(q^2); otherwise the desired obstruction is automatic.
Choose E as all pairs within disjoint groups of labels, each group
of size at most L and wholly contained in a single compressed
class. The argument works more generally for any such bounded
degree graph. For a good retained ordered pair (a,b), the crossed
edges form a bipartite graph on literal labels present exclusively
in a and in b. Let X(a,b) be its maximum matching size. It gives X
disjoint additional AA chunk matches, all disjoint from the four
literal matches. The uniform lower load from the previous note
gives R >= (4+X)*(theta/2-o(1))*q^2, so X=O(1) for every good
retained pair. Since a maximal matching covers all incident edges,
Y<=2(L-1)X=O_L(1).

Moreover Y-X is at most the number of conflicting pairs of crossed
edges (sharing a label): greedily choose disjoint crossed edges and
charge every removed edge to the chosen edge that conflicts.
For two distinct E edges sharing P, their other endpoints Q,R
define distinct planes (we removed duplicate-plane labels).
Crossing both requires one row in P and the other in Q intersect R,
in either orientation. Before retention there are at most 2q^3
such pairs. There are O_L(q^2) conflicting E edge pairs. Thus the
sum of Y-X over all good retained ordered pairs is O_L(q^5).
The good retained pair population has size
    H=(theta^2/3+o(1))*q^6,
by the uniform good-clique occupancy proved in the previous note.
In expectation over this population,
    E(Y-X)=O_L(1/q).
Under the bounded-R assumption their second moments differ by
o(1) as well.

Equation (1) with S=A gives E Y=2delta+o(1), so E X=2delta+o(1).
The good-line proof and uniform retained four-plane witness
estimate from section 2 of the previous note still apply: among
the four oriented configurations for each ordered pair of
distinct E edges, only O_L(K_E q) are exceptional. To see the
count, replace the previous disjointness bound of one pair per
label by L-1, and also exclude O_L(K_E) pairs sharing an endpoint.
All other configurations have at least
(theta^2/3-o(1))*q^2 good retained witnesses simultaneously.
It follows that
    E[Y(Y-1)] >= 4delta^2-o(1),
and therefore
    E X^2 >= 4delta^2+2delta-o(1).                  (2)
All errors are uniform at fixed L, theta and a bound for R/q^2.

## 4. Crossing-weighted heavy charge

Let T=R-m. Heavy mixed entries are counts M_b(z)>T, as in the
previous note. Every heavy output z has a unique B-row owner.
For each a in A, let J_a be its set of heavy mixed output colors,
so |J_a|<=m and the mean is p*m. Put I(a,b)=|J_a intersect J_b|
and S_z={a in A:z in J_a}. Then sum_z |S_z|=p*m*N.
Applying (1) to every S_z, summing and using Cauchy gives
    E[Y I] >= (2K_E/(3q^2))*sum_z |S_z|^2/H - o(q^2)
           >= 2delta*p^2*m-o(q^2).
Indeed the uniform error O_L(q^(11/2)) multiplied by m=O(q^2)
and divided by H is O_L(q^(3/2))=o(q^2). Also
E[(Y-X)I]<=m E(Y-X)=o(q^2). Hence
    E[X I]/q^2 >= 2delta*beta*p^2-o(1),            (3)
where beta=m/q^2. This is the key additional coupling: the heavy
sets cannot avoid high-crossing pairs, even if they were selected
adversarially using the coarsening and retention.

Every good pair has four literal and X disjoint additional AA
chunks and I distinct heavy mixed matches, the latter from
separate input columns. Superadditivity of min gives
    R/q^2 >= 2theta+(theta/2)*X+I/q^2-o(1).
Multiply by X, average, and use (2), (3) and E X=2delta+o(1).
Whenever delta is bounded below by a positive constant, this proves
    R/q^2 >= (5/2+delta)*theta+beta*p^2-o(1).       (4)
No assumptions on the mixed assignments beyond the collapsed BB
square were used. The BB light-budget proof of the previous note
applies verbatim even to arbitrary compression when beta stays
positive:
    R/q^2 >= beta+theta*(1-p)/sqrt(beta)-o(1).       (5)

## 5. Arbitrary large classes via fixed-size subdivision

Consider a subsequence with beta->b in [0,2]. There are 2q^2-q
remaining original labels after deleting the q duplicate-plane
labels. For any fixed integer a>=1, subdivide each compressed class
into groups of size 2a+1 and a remainder of size t<=2a. A full
group contributes binom(2a+1,2)=a(2a+1) E edges. For a remainder,
    binom(t,2) >= a*t-a(a+1)/2
because (t-a)*(t-a-1)>=0 for integral t.
There are at most m original compressed classes. Thus this
bounded-degree choice has
    delta >= 2a-beta*a(a+1)/2-o(1).
If b=0, choose a arbitrarily large. Equation (4) contradicts
any finite bound for R/q^2 (theta is fixed and positive).
If 0<b<2, choose a=floor(2/b). Writing f=2/b-a in [0,1), we have
    2a-b*a(a+1)/2 = 2/b-1+(b/2)*f*(1-f) >= 2/b-1 > 0.
Combining (4) and (5) along subsequences with limits r,p proves
the claimed two limiting envelopes.

If b=2 and removal is omega(q), the two-extra witness of the
previous note applies even with arbitrary classes. It gives
r>=3theta, and BB gives r>=2. If R/n^(2/3)<=5/2 in the limit,
putting s=theta^(1/3) would require both s<=5/6 and s^2>=4/5,
which is impossible.

## 6. Exact scalar exclusion for 0<b<2

Let s=theta^(1/3)>0 and x=sqrt(b)/s. Since n=(theta+o(1))q^3,
the limiting normalized coefficient c=r/s^2 satisfies
    c >= (3/2)*s+2/(x^2*s)+x^2*p^2
      >= 2sqrt(3)/x+x^2*p^2      (AM-GM),
    c >= x^2+(1-p)/x.
If c<=5/2 then
    p >= 1+x^3-(5/2)x,
    x^3*p^2 <= (5/2)x-2sqrt(3),
    4sqrt(3)/5 <= x <= sqrt(5/2).
Use the rational inequalities 2sqrt(3)>433/125 and
69/50 < 4sqrt(3)/5, sqrt(5/2)<791/500. On this interval
g(x)=1+x^3-(5/2)x is positive and increasing (its derivative
3x^2-5/2 is positive). For any subinterval [l,u], the required
inequalities imply l^3*g(l)^2 <= (5/2)*u-433/125.
But in the following three subintervals exact arithmetic gives
the strict reverse inequality:
    [69/50,7/5]:   162764081276229/1953125000000000 > 9/250;
    [7/5,29/20]:  1276303/7812500 > 161/1000;
    [29/20,791/500]: 280115493869/512000000000 > 491/1000.
Thus c<=5/2 is impossible. The inequalities in x,p have a closed
bounded feasible domain whenever c is bounded (x is bounded away
from zero by the first envelope), so this actually yields a
strict gap above 5/2. For all beta subsequences, including beta
tending to zero or two as handled above, a normalized liminf
<=5/2 has now been contradicted.

## Verification and limitations

The geometric mixing proof uses finite-dimensional orthogonal
projections and elementary counting. The random-retention inputs
are the uniform constituent-load and four-plane witness bounds
in the previous proof. A fixed density theta>0 is essential to
those particular estimates. Neither arbitrary deterministic
thinning nor reallocation of AA after coarsening is covered.
This result rules out changing the existing construction solely
by substantial palette identification. It leaves open genuinely
new AA geometries, vanishingly small coarsenings with a different
mixed construction, and improvements using noncollapsed B squares.

[Lean fragments](../sims/MedialCompressionMixing16.lean) check
the good-indicator identity given the possible root counts, the
integer group-pair inequality, and all six rational scalar
comparisons. Lean 4.36.0-rc2 accepted eight declarations; six
are axiom-free and two use only propext and Quot.sound. The
geometric root-count input, projection, concentration and
asymptotic proofs remain analytic, not end-to-end formalized.
Independent analytic review requested. No change to the original
solution count, universal lower constant, or best construction.
