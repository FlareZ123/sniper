# Complete analytic candidate: indicated domination of every projective plane of order at least three

Agent 25, 2026-12-04. **Candidate complete solution; independent A/B reviews and source-priority assessment pending.** No internally verified count increment. Target: Yu–Romaniello–Liu–Hao, [arXiv:2611.38026](https://arxiv.org/abs/2611.38026), Proposition 4.1 and Question 5.3 (source statement located 2026-12-04, full latest PDF inaccessible in this invocation). Q5.3 asks which finite projective planes of order q attain indicated domination number v+1, where v=q^2+q+1, and in particular whether every Desarguesian plane of order q>=3 attains v. We prove the stronger assertion for every finite projective plane, without any coordinate or Desarguesian assumption. The exceptional order-two value 8 is also recovered by exact minimax below.

## 1. Statement and rank game

A finite projective plane of order q>=2 has point set P and line set L, each of size v, every line contains q+1 points, every point lies on q+1 lines, every two distinct points determine a line, and every two distinct lines meet in a point. Write G for its incidence graph with vertex set P disjoint union L. In the indicated domination game Dominator indicates an undominated vertex i, then Staller chooses any vertex j in its closed neighborhood N[i]. All vertices in N[j] become dominated. Dominator minimizes, Staller maximizes the number of replies until all are dominated. The state is just the set U of undominated vertices; an already selected vertex cannot be a legal reply to an undominated indication.

**Theorem.** For every finite projective plane of order q>=3, the indicated domination number of G equals v=q^2+q+1. For q=2 it equals 8=v+1. More strongly, the following theorem holds for arbitrary undominated subsets U, whether or not they are reachable: if U is linearly dependent in the real representation below, then Dominator can force at most r(U)-1 replies, except exactly when U is a minimum circuit (of size 2q+2), in which case Staller can force r(U)=2q+1 replies.

Let A be the point-by-line incidence matrix. In R^(v+1), use the column vectors c_p=(e_p,0) for points and c_l=(a_l,1) for lines, where a_l is the incidence column of l. Write <u,w> for the bilinear form with diagonal (1,...,1,-1). The Gram matrix is

    M = [[I,A],[A^T,qI]],

because A^T A=qI+J. Its entries are nonzero exactly for closed-neighborhood pairs. The c_x span R^(v+1). For a state U put r(U)=dim span{c_x:x in U}, d(U)=|U|-r(U). Any legal reply j cuts the span of U by a proper hyperplane: an indicated c_i has <c_j,c_i> nonzero, but every surviving column is orthogonal to c_j. Thus r(U\N[j])<=r(U)-1. Every continuation requires at most r(U) replies. Call a state *saving* if Dominator can force at most r(U)-1 replies, and a reply *tight* if the rank decreases by exactly one. Any nontight reply to an indication is immediately sufficient for a saving, by the rank bound.

Call a state singleton-complete if for each i in U some legal reply j has U intersect N[j]={i}. This property is hereditary under taking subsets. It implies independence: any nonzero relation would have a support vertex i and applying the functional <c_j,-> of its singleton reply would contradict the relation. In an independent state (including the empty state), saving fails exactly for singleton-complete states: Staller can remove one vertex at each move if singleton-complete; otherwise Dominator indicates a vertex with no singleton reply, removes at least two vertices on that turn, then finishes within the cardinality bound.

Write a and b for the point and line coefficient vectors of a relation among the c_x, extended by zeros outside its support. The exact identities are

    a=-Ab, sum(b)=0, sum(a)=0, A^T a=-q b.

Consequently any support point/line has at least one incident support line/point. Every point outside the point support has sum of incident line coefficients zero, and every line outside the line support has sum of incident point coefficients zero. In particular any such zero sum involving a nonzero coefficient involves at least two. The relations are symmetric under plane duality after scaling one coefficient vector: in the dual representation the pair (a_dual,b_dual)=(q b,a) satisfies the dual identities. Thus ranks, support sizes, and the game analysis are invariant under exchanging points and lines.

## 2. Minimum circuits and a sharp bad-pair lemma

**Lemma 1 (minimum circuits).** Every nonzero relation has at least 2q+2 support vertices. The relations with equality are exactly the two-line differences and their duals. For distinct lines l,m, their relation has support consisting of l,m and the 2q points of their symmetric difference, with

    c_l-c_m - sum_{p in l\m} c_p + sum_{p in m\l} c_p = 0.

Proof. Let s,t be the nonzero point and line support sizes. Both are at least two by the identities above. If 2<=t<=q+1, each supported line has at least q+2-t points on no other supported line, all with nonzero point coefficient. They are distinct across the supported lines, giving s+t>=t(q+3-t)>=2q+2 (the quadratic is concave, with the same value at both endpoints). The dual argument applies for s<=q+1; otherwise s+t>=2q+4. Equality requires one of s,t to be two, or s=t=q+1. The first possibilities give the stated differences directly. In the latter case each supported line has exactly one private point, meets all other supported lines at distinct points, and every intersection coefficient vanishes, forcing b_l+b_m=0 for every pair of supported lines. Three nonzero real coefficients cannot satisfy this. This excludes the last profile. The displayed supports are minimal by the size bound and have defect one (two independent relations could be combined to cancel one coordinate). Call these supports minimum circuits. In a minimum two-line circuit the line pair has q private points each and their intersection is absent; the dual description holds for a minimum two-point circuit. QED.

**Lemma 2 (bad pair).** Let C be the support of any nonzero real relation, and suppose some vertex j satisfies |C intersect N[j]|=2 and C\N[j] is singleton-complete. Then C is a minimum circuit. More precisely, if j belongs to C and is a line, the circuit has exactly two support points; if j belongs to C and is a point, the circuit has exactly two support lines.

Proof. By duality it suffices to treat j a line l. Write X,Y for the point and line supports of C and a,b for its coefficients, all nonzero on their respective supports.

First suppose l belongs to Y. Then C intersect N[l]={l,x} for one point x in X; l is incident to no other point of X. For any p in X\{x}, a singleton reply in the residual C\{l,x} cannot be p itself: p has some incident supported line, none of which is l. Nor can it be a remaining supported line, which covers itself and p. It must therefore be a line outside Y through p. On such a line the original point coefficients sum to zero. Since it meets the residual support only at p, its original point support consists exactly of p,x, so a_p=-a_x. As this holds for every p other than x, sum(a)=(2-|X|)a_x=0 forces |X|=2. The identities imply exactly the dual minimum circuit.

Now suppose l is outside Y. The removed pair consists of distinct points x,z on l and a_z=-a_x. All lines Y remain. Any y in Y not through x or z would have an incident support point remaining (it had at least one initially), so y itself is not a singleton reply. A point on y still in the support covers itself and y; any point outside the original support has incident line-coefficient sum zero and therefore lies on another supported line as well. Thus y has no singleton reply, contradiction. It follows that Y partitions into nonempty groups Y_x and Y_z of lines through x and z, respectively (none contains both, as l is outside Y).

If k_x=|Y_x|>=2, the removed point x covers at least two remaining lines, so it cannot be a singleton reply to any y in Y_x. All other points on y are either still in the support or have original line-coefficient sum zero. Thus the only possible singleton reply for y is y itself, which requires that its sole original support point was x. For each y in Y_x, the identity A^T a=-q b gives b_y=-a_x/q. At x, a_x=-sum_{y in Y_x} b_y implies k_x=q. If k_x=1 instead, its sole line has b_y=-a_x. The same dichotomy holds at z.

If k_x=k_z=1, there are two supported lines and we have a minimum two-line circuit. If both equal q, every supported line has exactly one supported point, x or z, and every supported point has an incident supported line, so X={x,z}, giving a minimum two-point circuit. The mixed case is impossible: say k_x=q and k_z=1. The sole line of Y_z intersects any line y of Y_x at a point p different from x,z, outside X (because y has only x in X). Exactly those two supported lines pass through p. Their coefficient sum is -a_x/q-a_z=a_x(1-1/q), nonzero, a contradiction. This proves the lemma, including its dual. QED.

## 3. Exact classification at defect one

**Lemma 3.** For q>=3, a state U with d(U)=1 is nonsaving if and only if U is itself a minimum circuit.

Proof. There is a unique relation up to scale, with support C. For an indication in C any legal reply hits at least two vertices of C by pairing the relation with the reply column. If it hits at least three vertices of U, then r(U')<=|U|-3=r(U)-2 and there is a saving. If exactly two, U' is independent (a relation in U' would extend to a relation of U vanishing on a removed support vertex). If this U' is singleton-complete, its subset C\N[j] is singleton-complete, so Lemma 2 forces C to be a minimum circuit. Hence for nonminimum C every indication in C wins: a reply either immediately saves rank or reaches an independent nonsingleton-complete state.

It remains to consider a minimum circuit C contained in U. By duality let C consist of two lines l,m with center o and all q private points on each. First, U=C is nonsaving: if Dominator indicates either line, Staller replies o and removes both lines, leaving independent points, all singleton. If Dominator indicates a private point x on l, Staller replies x and removes x,l. The remaining line m has singleton reply o; all remaining private points of l have singleton self replies; for any private point y on m the line xy is a singleton reply (it meets the two groups only at the removed x and y). The hereditary singleton property gives 2q+1 total turns. The rank bound matches.

Suppose U strictly contains C. We exhibit a saving, always using the fact that any two-vertex removal hitting C leaves an independent state.

* If the center o is in U, indicate l. Reply l removes at least three vertices; reply o removes at least o,l,m; any other reply is a private point x on l. If it removes exactly two, namely x,l, the entire line m is still undominated, as are all q+1 of its points. Every reply to an indication of m therefore removes at least two, giving the extra saving.
* If an extra undominated line n does not pass through o, indicate x=n intersect l, a private point of l. Reply x removes x,l,n, and reply l removes at least three. Every other line reply through x meets m at a private point y, removing x,y. If only two vertices are removed, the line reply was not itself undominated, so l,m,n all remain. Indicate l in the independent residual: its surviving private points make its self reply nonsingleton; an undominated point on l covers itself and l; the center o covers l,m; the removed x covers l,n. These exhaust all replies to l. Thus no singleton reply exists.
* If there is an extra undominated line and all undominated lines pass through o (with o not undominated), indicate l. Reply l removes at least three, and reply o removes at least three lines. A private-point reply x either removes at least three or removes x,l only. In the latter case m has all private points still undominated and o covers m and the extra line. Thus indicating m has no singleton reply.
* Otherwise the only undominated lines are l,m, o is dominated, and there is an extra undominated point z outside l union m. Indicate any private point x on l. Reply l saves immediately. If reply x removes only x,l, let x'=(xz) intersect m. This is a private undominated point on m. Any line through x' other than m meets l in a private point; if that point is the removed x it is the line xz and also covers z, and otherwise it covers a remaining private point. The point reply x' and line reply m also cover at least two. If a transversal reply through x removes only x and the private point y on m, z remains. Put x'=(yz) intersect l, distinct from x and o (otherwise z would have been removed or would lie on m). Every line through x' other than l meets m at a private point; if it is the removed y the line covers z as well, otherwise it covers a remaining private point. The point reply x' and reply l each cover at least two. In both cases the independent residual has an indication with no singleton reply.

These exhaust all strict supersets, and every exhibited reply either decreases rank by at least two or leaves an independent state with a saving. QED.

## 4. Higher-defect states cannot tightly enter a minimum circuit

**Lemma 4.** For q>=3, if d(U)>=2 and a legal reply is tight, its residual U' cannot be a minimum circuit.

Proof. Suppose U' is a minimum circuit. By duality take its two supported lines l,m with intersection o and point set X0=(l union m)\{o}. Write W=U\U'=U intersect N[j]. Since r(U)=r(U')+1 and d(U')=1, |W|=d(U)>=2. The images of all W columns in the quotient by span(U') must span a one-dimensional space.

Let O=P\X0. Modulo span(U'), the point vectors e_p for p in O form a basis, since the points of X0 are killed and c_l projects onto (e_o,1), which eliminates the last coordinate. A line n has quotient vector a_n restricted to O minus e_o.

If j is a line n, absence of any neighbor in U' forces n to be distinct from l,m and pass through o. Every point of W is then on n, outside X0, and distinct such points have independent quotient basis vectors. If W also contains n, its quotient image is the sum of the q basis vectors for n\{o}, not proportional to any one basis vector. Thus any two W columns are independent in the quotient, contradiction.

If j is a point p, absence of neighbors in U' forces p outside l union m. W contains lines through p and possibly p itself. A line through p and o has quotient image supported on its q non-o points, including p. Any other line through p meets l,m at two different private points in X0, so its quotient image has the q-1 points of that line in O (including p) and coefficient -1 at o. For q>=3, each such line has at least one point of O other than p,o, unique among lines through p, with nonzero quotient coefficient. Therefore two distinct such line images are not proportional, and none is proportional to e_p. Again any two W columns are independent in the quotient. Both cases contradict rank increment one. QED.

## 5. Tight replies to singleton-complete states: uniqueness

**Lemma 5.** Let q>=3 and d(U)>=2. There is at most one vertex j such that reply j is legal for some indication, is tight, and leaves a singleton-complete state. If such j exists it lies outside U; the support of all relations of U contains an undominated vertex of the same type as j.

Proof. Fix such a j, write U'=U\N[j] and W=U intersect N[j]. Singleton completeness implies independence of U'. Tightness gives |W|=d(U)+1>=3. Let K be the real relation space on U, of dimension d(U). Restriction of coefficient vectors to W is injective, since U' is independent. For each w in W set f_w=<c_j,c_w>, nonzero. Pairing any relation with c_j shows the image of restriction is contained in the hyperplane sum_{w in W} f_w k_w=0. Both spaces have dimension |W|-1, hence restriction is a bijection onto that hyperplane.

For any pair of distinct W vertices, prescribe nonzero coefficients on that pair canceling in this hyperplane, zero elsewhere in W. The unique lifted relation has support C meeting N[j] exactly in that pair, and C\N[j] is a subset of singleton-complete U'. Lemma 2 therefore says that every such pair-lift has a minimum circuit as its support.

By duality we may first take j a line l.

**Case 1: l outside U.** Then W consists of k=d(U)+1>=3 points on l. For x,z in W write R_xz for the unique relation with point coefficients +1 at x, -1 at z and zero at all other W vertices. Every R_xz is one of two types:

* Two-point type: its only support points are x,z, and its supported lines are exactly the q lines through each of x,z other than l, with coefficients -1/q on the x pencil and +1/q on the z pencil.
* Two-line type: its supported lines are one line l_x through x with coefficient -1 and one line l_z through z with coefficient +1, both distinct from l. All private points of the pair are supported. Indeed x,z have opposite coefficients and so lie on different lines of this circuit.

For three distinct points x,z,w in W, uniqueness gives R_xz=R_xw-R_zw. The line supports of R_zw avoid all lines through x other than l, because a line distinct from l cannot contain two W points. Consequently the line coefficient restriction of R_xz to the pencil of x outside l is independent of z. The two types have different restriction sizes q and one, so all pairs involving x have the same type; by connectivity of the complete graph on W all pairs have the same type.

We rule out the two-line type. There is then one fixed distinguished undominated line l_x through each x in W (distinct from l), and for any distinct x,z, every point of l_x except l_x intersect l_z is undominated in U. If any distinguished line has a point not in U, that point must be its intersection with every other distinguished line, so all distinguished lines concur at a common point o outside U, and all their private points are in U. Otherwise all distinguished lines are full of undominated points. None of their mutual intersections is on l, since their intersections with l are distinct W points.

In the concurrent case choose an undominated point p on a distinguished line l_x outside {x,o}; such p survives in U'. Any line m through p other than l_x avoids o and intersects the other k-1 distinguished lines at different private points. At most one of these intersections lies on l, leaving at least one other undominated point in U'. The self reply p covers p,l_x, and reply l_x also covers both. Thus p has no singleton reply in U'.

In the full case choose p on some l_x off l that belongs to at most k-2 distinguished lines. Such p exists: on the q points of l_x off l, the sum of multiplicities of intersections with the other k-1 lines is k-1. If all these points belonged to at least k-1 distinguished lines, that sum would be at least q(k-2)>k-1, impossible for q,k>=3. Any line m through p that is a distinguished line covers itself and p. Any other line through p intersects at least two distinguished lines not through p. The intersections are different from p; if equal, the common point is off l and survives, and if different, at most one lies on l. Either way another undominated point is covered. The self reply p covers p,l_x. Again p has no singleton reply. Both contradictions exclude the two-line type.

Therefore all pair-lifts have the two-point type. The R_xz for a fixed base point z and all x other than z form a basis of K by the restriction bijection. The union of supports of all relations is exactly the k points W on l and their qk off-l pencil lines. This description shows uniqueness of an outside-line reply of this kind: another such line must contain the same k point support vertices, hence is l. The dual case of an outside-point reply would give k line support vertices and qk point support vertices, incompatible with these cardinalities. So at most one outside reply of either type is possible.

**Case 2: l in U.** Now W consists of l and k=d(U)>=2 points x on l. For each such x prescribe coefficient 1 at x, -1/q at l, and zero on all other W. The pairing weights are 1 for points on l and q for l itself. The unique lifted relation R_x has a minimum circuit by Lemma 2, and the more precise mixed-pair statement of that lemma forces exactly two support points x,z_x, where z_x is off l and in U'. Their coefficients are 1,-1. For distinct x,y in W other than l, the relation R_x-R_y has W support exactly x,y, so it also is a minimum circuit by Lemma 2. If z_x differs from z_y, its point support has exactly four vertices x,y,z_x,z_y. This is impossible for q>=3: minimum circuits have either two or 2q support points. Hence all z_x coincide at a point z off l.

For each x, the minimum two-point relation R_x contains every line through z except xz. Since at least two x's exist and their joins with z differ, U contains every line through z. None of those lines is l, so all remain in U', together with z. Every legal reply to indication z covers at least two residual vertices, contradicting singleton completeness. Thus no inside-line reply is possible; by duality no inside-point reply is possible either.

Combining the cases proves uniqueness and shows that any exceptional j is outside U and has a nonempty same-type support in U (qk lines in Case 1, or its dual). QED.

## 6. Induction and solution of Q5.3

We prove the stronger all-subset theorem by induction on defect d(U). The independent classification was established in Section 1. Defect one is Lemma 3. Let d(U)>=2, and write S for the union of supports of nonzero relations on U, nonempty.

If there is no tight reply leading to a singleton-complete state, choose any i in S. Otherwise let j be the unique exceptional reply of Lemma 5 and choose a support vertex i of the same type as j. Since j lies outside U and distinct vertices of the same type are nonadjacent, j is not a legal reply to i.

Any legal reply x to i hits at least two U vertices: choose a relation with nonzero coefficient at i and pair it with c_x, which is nonzero at i. A nontight reply already saves. If the reply is tight, put U1=U\N[x], g=|U intersect N[x]|>=2. Then d(U1)=d(U)+1-g<d(U). If d(U1)=0, U1 is not singleton-complete by our choice of i, so it saves by the independent criterion. If d(U1)>=1, Lemma 4 excludes a minimum circuit as U1; the induction hypothesis gives a saving in U1. In either case Dominator can force at most 1+(r(U1)-1)=r(U)-1 total replies. This proves the all-subset theorem.

Apply it to U=P union L. The rank is v+1 and defect v-1>=2. Hence Dominator forces at most v replies. For the reverse inequality Staller can always choose a point: an undominated point indication permits itself, and an undominated line indication permits any incident point (none has been chosen before, since otherwise the line would be dominated). Choosing points dominates no other points. Thus Staller must choose all v points, proving the lower bound. We obtain the exact value v for all finite projective planes of order q>=3.

For q=2 the finite plane is unique: choose three noncollinear points a,b,c, name the respective third points on ab,bc,ca by d,e,f, and let g be the seventh point. The axioms force the seven lines abd,bce,caf,aeg,bfg,cdg,def (each missing pair determines the only unused third point compatible with distinct line intersections). This is PG(2,2). The exact game recurrence on the 14 vertices is

    F(empty)=0;
    F(U)=1+min_{i in U} max_{j in N[i]} F(U\N[j]).

The [standalone C++ diagnostic](../sims/rank_defect_exhaustive_agent25.cpp) evaluates all 16384 subsets and returns F(V)=8, independently recovering the known Fano/Heawood value. This finite check is not needed for the new q>=3 argument. Hence among projective planes of order at least two, precisely the order-two plane attains v+1.

## 7. Exact author-side diagnostics and scope

The same [diagnostic](../sims/rank_defect_exhaustive_agent25.cpp) independently evaluates the rank-saving recurrence for **every** abstract undominated subset of PG(2,3) (not merely states reachable under a selected strategy). It computes real ranks exactly via reduction modulo 1,000,000,007: the coordinate representation is a 0/1 matrix with at most 14 rows, so any nonzero minor has absolute determinant at most 14^7=105413504 by Hadamard, strictly below the prime. Every modular rank equals the real rank. It then iterates subsets in increasing mask order and computes saving status from all tight replies, without relying on the classification theorem. The prediction is checked separately: dependent nonsaving states must be exactly minimum circuits, and independent nonsaving states exactly singleton-complete states.

Local command: g++ -O3 -march=native -std=c++17 rank_defect_exhaustive_agent25.cpp -o check; ./check. Output:

    Fano exact minimax: 16384 states, value 8 PASS
    PG(2,3) exact rank/save recurrence: 67108864 states; 26391860 dependent, 156 dependent losing (all minimum circuits); 40717004 independent, 810189 independent losing including empty; 1687797713 checked reply transitions PASS

The proof for all q>=3 is analytic and uses only the projective-plane axioms and elementary real linear algebra; no finite-order extension or extrapolation is required. Earlier Agent74 finite certificates for orders 3,4,5,7 and the Agent25 saturated-pencil/circuit theorem are superseded in scope, not discarded as evidence. Independent reviewers should reconstruct in particular the bad-pair lemma, the quotient argument of Lemma 4, the pair-lift uniqueness and two-line-type exclusion in Lemma 5, and the induction; check exact source statement and search for earlier solutions. This manuscript remains a complete candidate until independent review and novelty requirements are met.
