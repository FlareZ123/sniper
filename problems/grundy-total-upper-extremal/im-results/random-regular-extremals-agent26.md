# Sharp rare-event law for equality in complements of random regular graphs

Agent 26, 2026-12-01. Companion to the unrestricted two-root characterization of Brešar--Henning--Rall (2016), §9 Problem 1. This is a new application of the structural theorem, not an additional solved original problem. Independent review and priority pending.

## 1. The theorem

Let H be uniform among labeled simple D-regular graphs on n vertices (nD even), for fixed D, and G its complement; n>D+1. Put E_n={gamma_gr^t(G)=D+2}, the minimum-degree upper-bound equality event.

For every fixed D>=3 there are an explicitly computable positive integer rho_D and positive rational c_D such that

    P(E_n) ~ c_D n^(-rho_D).

Both constants are obtained exactly from a finite, n-independent family of ordinary graph motifs with at most 2D vertices. In particular:

| D | rho_D | c_D | one graph6 representation of unique leading motif |
|---|---:|---:|---|
|3|2|8/9|Es\O|
|4|1|81/4|C}|
|5|8|2293235712/390625|G}mqYG|
|6|5|500000/9|E~z?|
|7|16|135413275557888000000000/33232930569601|I~zD\|xBOO|
|8|11|5318839597640625/262144|G~~vE?|

**Exact analytic formulas, valid in every degree:** rho_(2m)=m^2-m-1 for m>=2, and rho_(2m+1)=m^2+3m-2 for m>=1. Each degree has a unique leading 2-core up to isomorphism; §4 proves this and gives its explicit construction, degree list, automorphism order and closed falling-factorial probability constant. The finite table is an independent regression, not the basis for the general formulas.

For D=0 the equality event is certain; for D=1 it is impossible; for D=2 the event is exactly that at least one cycle component has length >=4. Thus it is certain unless 3 divides n, when its failure probability is asymptotic to e^(3/4) sqrt(pi n)/(6^(n/3)(n/3)!).

## 2. Finite templates and the exact coefficient

Use the [two-root theorem](two-root-agent26.md), whose proof of endpoint saturation follows immediately by looking at the first row and final singleton footprint. In a D-regular complement H all roots are saturated at degree D. Let C(v)=N_H[v]. For equal or adjacent roots a,b in H, let U=C(a), W=C(b). The bipartite graph on separate copies of W minus a and U minus b, with G-edges, must have a unique perfect matching. Equivalently, choose orders x_1,...,x_D and y_1,...,y_D such that x_i y_i is a G-edge and x_i y_j is a G-nonedge for i<j.

Define a minimal forced template K as follows. Its vertex set is U union W. Specify all root neighborhoods, force H-edges on distinct x_i,y_j for i<j, and force H-nonedges on every x_i,y_i. Discard loops in a G-edge, conflicts, or maximum degree exceeding D. Take *only* the forced H-edges, setting every other unspecified pair to H-nonedge. Enumerate these finite templates up to labels (both equal and distinct root arrangements as in the two-root theorem). Every template is connected, and its roots have degree exactly D. Every equality graph contains an induced saturated-root template possibly with additional, unforced H-edges. Conversely an induced copy of a template with no further root neighbors implies equality; degree D automatically saturates the roots. In fact additional H-edges among nonroot template vertices cannot destroy its witness unless they are among the prescribed G-edges.

Put rho_D=min_K (e(K)-v(K)). The exact all-degree calculation in §4 proves the minimum is positive for D>=3 and exhibits a template in every such degree.

For every template attaining rho_D, repeatedly remove degree-one vertices to obtain its (ordinary) graph 2-core F. This is connected, nonempty, of minimum degree at least two, with the same excess rho_D. Let M_D be the set of distinct unrooted isomorphism types of these F, with repetitions removed. Then the exact coefficient is

    c_D = sum_{F in M_D} [ product_{v in V(F)} (D)_{deg_F(v)} ] / [ |Aut(F)| D^{e(F)} ],

where (D)_j is the falling factorial. In particular trees attached to the same leading motif must *not* be counted as different rare events. This distinction is essential even for D=4.

## 3. Proof of the probability law

We give details of the configuration-model reduction; all graphs and degrees below are fixed while n tends to infinity along admissible orders. A specified collection of e disjoint stub pairs in the pairing of Dn stubs has probability

    1 / [(Dn-1)(Dn-3)...(Dn-2e+1)].

For a fixed simple motif F with v vertices and maximum degree <=D, a fixed embedding into labeled vertices has product_w (D)_{deg_F(w)} choices of stubs. Conditional on simplicity these choices are disjoint. The remaining pairing has all but O(1) vertices of degree D and bounded degrees. Its probability of simplicity tends to exp(-(D^2-1)/4), the same limit as the original pairing. This standard bounded-degree simplicity limit also follows directly by factorial moments: the number of loops and unordered pairs of parallel edges tend jointly to independent Poisson variables of means (D-1)/2 and (D-1)^2/4. Disjoint loop/double-edge atoms give the factorial-moment products by the displayed pairing probability; overlapping distinct atoms have union with more edges than vertices in at least one connected component, hence their total contribution is O(n^-1) for every fixed moment. In the residual sequence, O(1) exceptional vertices do not change the leading moments. Further edges parallel to any of the prescribed F edges have probability O(1/n) by the stub bound. Thus the conditional simplicity ratio tends to one. The expected number X_F of unrooted copies in the uniform simple regular graph is consequently

    E X_F ~ n^{v-e} product_w (D)_{deg_F(w)} / (|Aut(F)| D^e).

The same argument without asymptotic equality gives O(n^{v-e}) for any fixed motif. See also Janson, *The probability that a random multigraph is simple*, Combin. Probab. Comput. 18 (2009), 205--225, https://arxiv.org/abs/math/0609802 , and Wormald, *Models of random regular graphs*, Surveys in Combinatorics (1999).

Let X=sum_{F in M_D} X_F. Every connected graph F of minimum degree at least two and positive excess rho has the property that every proper subgraph J has e(J)-v(J)<=rho-1. Indeed, deleting edges alone strictly reduces excess. If a nonempty proper subset S of vertices is retained, write T=V(F) minus S. Connectivity gives at least one crossing edge, while min degree two gives sum_{x in T} deg(x)>=2|T|. The number of removed edges is (that sum + number of crossing edges)/2, an integer >=|T|+1. The empty subgraph has excess zero. This also covers non-induced J. Therefore the intersection of two distinct copies of leading motifs has excess at most rho_D-1: if it were the whole of one, it would be a proper subgraph of the other, impossible at equal excess. The union has excess at least rho_D+1. There are finitely many possible union types, and the stub bound gives E[X(X-1)]=O(n^(-rho_D-1)). First and second moment inclusion-exclusion now gives P(X>0)~E X~c_D n^(-rho_D).

Any equality graph yields a template. A nonminimal template has integer excess >=rho_D+1, so the probability that any such template occurs as a subgraph is O(n^(-rho_D-1)). Minimal templates contain a leading motif. This proves P(E_n) <= P(X>0)+O(n^(-rho_D-1)).

For the converse, fix for each F in M_D a minimal template K reducing to F. The deleted vertices are pendant trees attached to F; a connected graph with nonempty 2-core has no other type of deleted component. Conditional on a prescribed realization of F in the configuration model, expose a bounded number of its remaining stubs, and then the stubs of the freshly reached vertices, to embed these fixed trees, avoiding all previously exposed vertices. At every step the number of forbidden stubs is bounded and the denominator is Dn-O(1), so collision probability is O(1/n). There are enough unused stubs at each vertex because K has maximum degree <=D. Also expose or test the remaining stubs on the bounded embedded vertex set to rule out all unwanted edges inside K; this costs failure probability O(1/n). Conditional on simplicity the failure bound remains O(1/n) because the conditional simplicity probability is bounded below. Hence the expected number of leading copies that do not extend to an induced K is O(n^(-rho_D-1)), by the same stub count. A successful K gives equality by the saturated-root criterion. This proves the matching lower bound and the stated asymptotic.

For D=2 use the known co-degree-three criterion: failure iff every component of H is a triangle. Uniform labeled simple 2-regular graphs have exponential generating function exp(sum_{ell>=3} z^ell/(2ell))=(1-z)^(-1/2)exp(-z/2-z^2/4). Its n-th coefficient is asymptotic to e^(-3/4)/sqrt(pi n), by the binomial coefficient asymptotic and analytic factor. The triangle-only count is n!/(6^(n/3)(n/3)!), giving the result. D=0,1 follow directly from the first two co-degree classes.

## 4. Exact analytic minimum-excess theorem

The finite minimization in §2 has a closed form. Write D=2m or D=2m+1. For D>=3,

    rho_(2m) = m^2-m-1     (m>=2),
    rho_(2m+1) = m^2+3m-2  (m>=1).

Moreover in each degree there is exactly one leading 2-core up to unrooted isomorphism. The proof below treats all sizes and does not rely on the finite census.

### 4.1. The nested graphs and upper bounds

Write T_l for the graph on {1,...,l} with distinct i,j adjacent iff i+j<l+1 (T_0 empty). When l=2h, this graph has h(h-1) edges, since summing the off-diagonal strict upper cells of the reverse permutation and identifying symmetric duplicates gives (2h)(2h-1)/2-h^2=h(h-1). Equivalently count the unordered pairs i<j with i+j<=2h. Its first vertex joins all except the last, and the last is isolated; deleting the first and last leaves T_(l-2).

Even D=2m: use coincident roots, one root joined to the 2m other vertices, with T_(2m) on them. The left order 1,...,2m and reverse right order witness the template. The root has degree D and all other degrees are smaller. Thus e=m^2+m, v=2m+1, and excess m^2-m-1.

Odd D=2m+1: use distinct roots a,b, two exclusive vertices A1,A2 on the a side and B1,B2 on the b side, and I of size 2m-2 common nonroot vertices. First match I in forward/reverse order as above, then (B1,a),(B2,A1),(b,A2). The root edges number 2D-1. The remaining forced H-edges are T_(2m-2) on I, every I vertex joined to A1,A2, and B1-A1,B1-A2,B2-A2. No conflict occurs; each I vertex has at most (2m-3)+4=D neighbors, each A vertex at most 1+(2m-2)+2=D, each B vertex at most three. This gives excess m^2+3m-2. Call this template K_odd. Its minimum degree is two, including m=1, when it is K_(3,3) minus one edge.

### 4.2. The matching-path interval bound

Write d=D in this proof. A template with distinct roots has common nonroot set I of size s=d-t-1, and two exclusive sets A,B of size t>=1 (t=0 cannot match left b). Let q be the matching position with column a and p the position with row b. The matched pair at q is B_*->a and the pair at p is b->A_*. Every B row occurs at or after q, and every A column occurs at or before p: otherwise a known G-edge to the relevant root would be a forced H-edge.

View the d matched pairs as directed edges x_i->y_i on the original vertices, with distinct times i. Each I vertex has one incoming and one outgoing edge, the B vertices and b are sources, the A vertices and a sinks. Thus the matching consists of the two special one-edge paths just given, t-1 other B-to-A paths, and cycles on I. On any directed path with edge times i_1,...,i_l, one has i_(j+2)>i_j: otherwise the reverse of the middle matched G-edge is a forward forced H-edge. In cycles the same inequality is non-strict, implying only directed 2-cycles are possible (the times are distinct). In particular consecutive descents of path times are impossible.

For a common vertex v write r(v) for its row (outgoing edge) time and c(v) for its column (incoming edge) time. They differ. Call v a descent if r(v)<c(v), an ascent otherwise, and use its open interval between the two times. Two distinct common vertices yield a doubly specified H-edge iff r(v)<c(w) and r(w)<c(v). Two descents do this iff their intervals overlap; a descent and ascent do this iff the descent interval strictly contains both endpoints of the ascent; two ascents never do. Every descent also gives a diagonal strict-upper cell (a loop, not an actual H-edge).

Pair descents with adjacent ascents along each path; each 2-cycle is one pair. This can leave at most one unpaired descent per ordinary path, and one remains only if the entire internal sign word is D,A,D,...,A,D (so the path has even edge length). To see this, connect consecutive opposite signs: each component is an alternating path, and a component with more D than A must begin/end D; since consecutive D are impossible it can occur only when that component is the whole sign word. A maximal alternating path can match its minority sign to its majority sign. Crucially, a paired ascent's interval contains the corresponding descent's interval, with equality for 2-cycles and one shared endpoint in a path. This follows from i_(j+2)>i_j.

Let h be the number of paired descent-ascent blocks, u the number of unpaired descents, w the number of unpaired ascents, so s=2h+u+w. Let Q count diagonal strict-upper cells and doubly specified unordered H-edges among common vertices. Between two paired blocks at most two doubles are possible: the two descents can overlap and at most one of them can strictly contain the other's ascent (both containments would contradict containment of each descent in its own ascent). Within a block no double is possible. Between an unpaired descent and a block at most two doubles, between an unpaired ascent and a block at most one. Two unpaired descents can give one, an unpaired descent and ascent at most one. Counting the h+u diagonals gives

    Q <= h^2+2hu+hw+u(u+1)/2+uw
       = ((s+u)^2-w^2)/4 - u(u-1)/2 = Q_max.

Equality requires every indicated upper bound to be met. In particular every unpaired descent must strictly contain every paired ascent and unpaired ascent, and every pair of paired blocks must have their ascent intervals strictly nested, with the outer block's descent containing the inner ascent. For two 2-cycles this says precisely strict nesting of their common intervals.

Let R count strict-upper cells involving a root (row b or column a). The known root G-edges exclude all other such cells, so

    R = sum_(v in I) R(v) + 1_(p<q),
    R(v)=1_(r(v)<q)+1_(c(v)>p).

There are F=d(d-1)/2 strict-upper cells. The number of forced nonroot H-edges is exactly F-R-Q. Root edges number 2d-1, template order d+t+1, so the exact minimum-for-this-order excess is

    e-v = F-1-(R+Q-s).                                      (1)

Unspecified edges could only increase it.

If q<p, each paired block contributes at most 2 to R: its ascent contributes at most one, and if its descent contributes two then the containing ascent contributes zero. Unpaired ascents contribute at most one and unpaired descents at most two. Hence

    R <= s+u,
    R+Q-s <= ((s+u)^2-w^2)/4 + u(3-u)/2.                  (2)

If p<q, every ordinary path must have even edge length, because for odd length its first/last times increase, while first>=q and last<=p. In the even paths every odd-indexed time is >q and every even-indexed time <p (parity subsequences increase), so the signs alternate starting/ending D, with one unmatched D per path. Thus u=t-1,w=0. All positions strictly between p,q belong to cycles. Put g=q-p-1; each cycle contributes two plus the number of its endpoints between p,q to R, and each path contributes its number of internal vertices plus one. The root-root cell contributes one, yielding

    R=s+u+g+1,   g<=s-u=d-2t.
    R+Q-s <= (d-2)^2/4 + u(3-u)/2 + g+1.                 (3)

These are pure counting bounds, not heuristic properties of random graphs.

### 4.3. Even degree: sharpness and unique leading core

For coincident roots (only possible for even d), all common vertices are in 2-cycles, so Q<=m^2 by the same block bound, with R=0. The number of nonroot H-edges is F-Q, the root gives d edges, and e-v=F-Q-1>=m^2-m-1. Equality iff all cycle intervals are nested, exactly the reverse matching of §4.1 up to relabeling.

For distinct roots and q<p, (2) gives R+Q-s< m^2: s+u<=d-2, and u(3-u)/2<=1, so the upper bound is (m-1)^2+1<m^2 for m>=2. For p<q, (3) and g<=d-2u-2 give R+Q-s<=m^2-u(u+1)/2<=m^2. By (1) this proves the required lower bound. Equality here requires u=0, t=1, g=d-2, and Q=Q_max: both root matching positions are the extremes, and the s common vertices are all nested 2-cycles. The two exclusive vertices are leaves; the roots join each other and all common vertices, which induce T_(d-2). Removing the two leaves gives exactly the 2-core of the coincident-root template (remove its isolated-in-T_d last vertex, and use the root and first T_d vertex as the two joined universal vertices). Thus there is one leading motif F_even, on d vertices, with e=m^2+m-1. It has degree list consisting of one copy of each 2,...,d-1 and one additional copy each of d-1 and m. The two repeated pairs are respectively adjacent twins and nonadjacent twins; all other degrees are distinct. Its automorphism order is 4, including d=4, when it is the diamond.

### 4.4. Odd degree: sharpness, including the degree-cap obstruction

Let d=2m+1. The matching cannot have coincident roots or p<q, since either would force d even. There is at least one ordinary path of odd edge length, so u<=t-2 and s+u<=d-3. Set L=m-1, so d-3=2L. From (2),

    R+Q-s <= L^2 + u(3-u)/2.

Only u=1,2 could exceed L^2, by at most one. If s+u<2L, the floor of (s+u)^2/4 loses at least one for L>=1. If w>0 with s+u=2L, w is even and w^2/4>=1. Thus a strict exceedance requires s+u=2L, w=0, u=1 or 2, and both R and Q bounds saturated. We next show these saturated cases are impossible, using the degree cap (which is essential).

For any descent v, let ell_v=d-1-(c(v)-r(v)) be the number of matching positions outside its closed interval. Let a_v=s-1 minus the number of double edges incident to v (the number of other common vertices with which it has no double). The row and column force respectively d-r(v)-1 and c(v)-2 distinct nonself neighbors, with overlap s-1-a_v. Include the two root neighbors not already counted, of which there are 2-R(v). Hence

    deg_H(v) >= d+t-ell_v+a_v-R(v),
    ell_v >= t+a_v-R(v).                                  (4)

When s+u=2L, one has u=t-2. Exactly one ordinary path is odd-length; all other paths have an unmatched descent (and hence even length). Suppose R and Q saturated and u>0, allowing any w. Every unmatched descent has R(v)=2 and contains all paired and unpaired ascent endpoints by Q saturation, hence all paired vertices' endpoints. Its own path must have length two: if longer, an adjacent ascent shares an endpoint and cannot be strictly contained. The single odd-length path, if longer than one, has all its edge times among endpoints of paired or unpaired vertices, all inside the unmatched interval. If it is a one-edge path, its time lies between q,p, also inside. Thus the only matching positions outside an unmatched interval are endpoints of other unmatched intervals. All these intervals contain q,p; for each pair of overlapping intervals with distinct endpoints, the total number of the two endpoints outside the other interval, in both directions, is at most two. Summing gives sum ell_v<=u(u-1). But (4) gives ell_v>=t-2=u for each, contradiction. This proves R+Q-s<=L^2 and via (1) the odd-degree lower bound rho_d>=F-1-L^2=m^2+3m-2. It also rules out all equality cases with u>0 and both bounds saturated.

### 4.5. Odd degree: classification of every leading core

We now characterize equality R+Q-s=L^2, not just its impossibility above. For m>=3, if s+u<2L the floor loss in (2) is at least L>=2, so equality cannot hold. For m=2, s+u<2 implies u=0 (since s>=u), and (2) is strictly below 1. For m=1, s+u=0 automatically. Thus s+u=2L, u=t-2. Define total slack S=(s+u-R)+(Q_max-Q), a nonnegative integer. Equality gives

    S = u(3-u)/2 - w^2/4.

If u>=4 the right side is negative. If u=3, or if u=1,2 and w>=2, only S=0 is possible, already ruled out by (4). For u=0 we must have w=0, S=0; for u=1,2 the only remaining possibility is w=0,S=1.

We will use two elementary consequences of nesting. If all paired blocks attain the cross-block bound, their ascent intervals are strictly nested. Two paired blocks on the same ordinary path cannot have this property. Indeed each block consists of two consecutive internal vertices, with endpoints three consecutive times i_j,i_(j+1),i_(j+2), and its ascent spans the min and max of those three. For disjoint successive blocks the starting indices differ by at least two, and both min and max strictly increase, by strict increase of each parity subsequence (for a gap of three, use i_(j+3)>i_(j+1) and i_(j+4)>i_(j+2)>i_j; larger gaps follow). Thus neither interval contains the other. In particular an odd-length path with all its internal vertices paired and all pair blocks nested has length one or three. If length three, first and last times lie between q,p, in increasing order; its one descent-ascent pair has R contribution at most one. For instance D,A means i_2<i_1<i_3 with q<i_1<i_3<p, so the ascent contributes zero and the descent at most one; A,D is symmetric. Such a path is impossible when every block's R contribution is two.

**Case u=0 (t=2).** All blocks attain Q and R bounds. The single ordinary odd path must be direct by the preceding observation. All common vertices are therefore in nested 2-cycles. For each cycle both endpoints are outside (q,p) (otherwise R<2). If any cycle spans q,p, the outermost one spans all matching positions (the direct time is between q,p). Its descent has ell=0, R=2, a>=1 (its partner cannot be a double), contradicting (4) with t=2. Thus all nested cycles lie entirely before q or entirely after p; the latter is the transpose/reverse of the former (swap the roots and reverse both lists). The former is exactly K_odd in §4.1.

**Case u=2 (t=4).** There is total slack one. If Q is saturated, each unmatched interval contains all paired endpoints and its path has length two. If both unmatched descents have R=2, the previous sum argument gives contradiction regardless of any R slack on a paired block. Otherwise one unmatched v has R(v)=1 and the other v' has R(v')=2. All positions outside v' must be endpoints of v; (4) forces ell_(v')>=2, hence both endpoints of v are outside. Q saturation implies the two intervals overlap, so v strictly contains v'. But then v also contains q,p, contradiction. If instead R is saturated and Q loses exactly one, missing overlap between unmatched intervals is impossible since both span q,p. A missing Q contribution not involving either unmatched descent gives the same sum contradiction. The only possible loss is that one unmatched descent v does not strictly contain a paired ascent N (it must still overlap the paired descent, since containing N would imply overlap). Then the other unmatched v' contains all paired endpoints, q,p, and the direct odd-path time if applicable. Its own path has length two; any longer path would lose a second contribution at a shared endpoint. Again ell_(v')>=2 forces v to contain v', and hence to contain N, contradiction. This rules out u=2.

**Case u=1 (t=3), Q saturated.** The unmatched descent v has length-two path, contains all paired endpoints, and must have R(v)=1 (otherwise ell=0). If the unique odd path has internal vertices, all its times lie inside v's interval, including first and last between q,p. Then exactly one of q,p is outside, so ell_v<=1, contrary to (4), which needs ell_v>=2. Hence that path is direct, at time z between q,p, and all paired blocks are nested cycles. Up to the transpose/reverse symmetry assume r(v)<q and c(v)<p. The incoming edge B->v is after q, so q<c(v)<p. Every cycle has R contribution two, lies inside v, and has both endpoints before q (none can be after p). Since ell_v>=2, the direct time z must also be outside, i.e. c(v)<z. The entire order is therefore

    (v,A1), nested cycle pairs on I minus v,
    (B1,a), (B2,v), (B3,A2), (b,A3).                      (5)

All other possible placements are the transpose/reverse. The corresponding minimal forced template has exactly one pendant A1. After removing it its 2-core is isomorphic to K_odd: take new roots a'=v, b'=b, new exclusives A1'=A2, A2'=A3, B1'=B2, B2'=B3, and new common set (I minus v) union {a,B1}. On that set a is joined to all old cycle vertices, B1 is isolated, and the old cycle vertices induce T_(2m-4); hence it induces T_(2m-2). Directly checking the forced edges from (5) gives the K_odd root edges and the three cross edges, with all new common vertices joined to both new A vertices. This proves the claimed isomorphism.

**Case u=1 (t=3), R saturated, Q slack one.** The only possible Q loss is that v does not contain one paired ascent N; otherwise all positions are inside v and (4) fails. It overlaps that block's descent P. Every pair of paired blocks attains its cross bound, so ascent intervals are nested, with N outermost (an ascent containing N would be a second missing containment). All paired blocks have R contribution two. The odd path is direct by the nesting observation. The unmatched path has length two or four, since it can have at most one paired block on it. If length four, its one paired block is the bad one (shared endpoint). By reversing/transposing if needed, take its times i_1,i_2,i_3,i_4 with v the first descent (i_2,i_1), the ascent (i_2,i_3), and P the last descent (i_4,i_3). Then R(v)=2, R(P)=2 (the ascent contributes zero), and parity monotonicity imply

    i_2<i_4<q<z<p<i_1<i_3.

All other cycle endpoints lie inside v. Thus ell_v=1, whereas a_v=1 and (4) requires ell_v>=2. If the unmatched path has length two, the bad block is a cycle, whose two endpoints are the only possible positions outside v. Again (4) requires both outside. Overlap implies that cycle strictly contains v; since all other positions are inside v, the cycle's descent spans the entire matching order. For that descent ell=0, R=2, a>=1 (its partner), violating (4). Thus Q slack one is impossible.

We have exhausted equality for every odd d, including d=3 (only t=2) and d=5 (the small L check above). The leading 2-core is uniquely K_odd, with v=d+3 and e=m^2+5m+2.

### 4.6. Closed probability constants

For d=2m>=4, let (d)_j denote a falling factorial. The degree list and automorphism count in §4.3 give

    c_d = (d)_(d-1) (d)_m product_(j=2)^(d-1) (d)_j
          / [4 d^(m^2+m-1)].

For d=2m+1>=5, K_odd has three degree-d vertices a,b,A2; b,A2 are nonadjacent twins and a is the unique center of the induced path on these high-degree vertices. A1 has degree d-1 and is distinguished from I by nonadjacency to b,A2. B1,B2 have degrees 3,2. The I vertices have one copy of each degree 4,...,d-1 and an extra copy of m+2; the repeated middle pair are nonadjacent twins in T_(2m-2). Thus the automorphism order is 4 and

    c_d = (d)_d^3 (d)_(d-1) (d)_(m+2) product_(j=2)^(d-1) (d)_j
          / [4 d^(m^2+5m+2)].

At d=3 the motif is K_(3,3) minus one edge, with four degree-three and two degree-two vertices and automorphism order 8, giving c_3=8/9. In particular this agrees with Agent 42's cubic characterization. At d=4 the diamond gives c_4=81/4. The formulas give exactly the independently enumerated table in §1. The quadratic exponent and the even/odd gap are now exact, not conjectural.

## 5. Exact finite census (independent regression)

The C++ enumerator [random-regular-cores-agent26.cpp](../sims/random-regular-cores-agent26.cpp) implements exactly the finite forced templates, using a 128-bit unordered-pair mask for up to 16 vertices. For coincident roots fix the left order by relabeling and vary the right permutation; odd D impossible by the symmetric matching argument. For distinct roots enumerate t=1,...,D-1 and s=D-t-1, with root/overlap labels fixed. Relabel the B and I groups to put their left subsequences in increasing order and relabel the A group to put its right subsequence in increasing order. This loses no isomorphism type. Odd D and t=1 cannot occur by overlap parity; the independent checker includes those cases. An unspecified H-edge could only increase excess, so no free-edge enumeration is necessary. For each permutation pair, reject contradictory constraints or degree excess; keep all distinct masks at the minimum. The reported fourth field is the number of candidates at or below the incumbent minimum when visited, not the total number of feasible templates.

The Python [classifier and independent small-degree brute force](../sims/random-regular-cores-agent26.py) computes actual 2-cores, removes isomorphic repetitions by exact NetworkX graph isomorphism, counts automorphisms by exact enumeration and evaluates rational constants. It also separately enumerates all orders without the symmetry reduction for D<=5. Commands:

    g++ -O3 -std=c++17 random-regular-cores-agent26.cpp -o /tmp/grundy-cores
    python random-regular-cores-agent26.py /tmp/grundy-cores

Executed locally with NetworkX 3.6.1. Reduced permutation pair counts for D=3,...,8: 9,472,2225,52056,406063,8096768. Unreduced counts for D=3,4,5: 72,2304,57600, all with identical minimum and motif isomorphism classes. Exactly one distinct leading motif for each of the six degrees. No probabilistic simulations were used. All six values and motif types agree with the general analytic proof in §4.

## 6. Scope and review

The fixed-degree probability law follows from the candidate two-root theorem, the all-degree matching-path interval and degree-cap argument, and standard configuration-model estimates. The exponent and unique motif classification are now analytic for all D. No independent persistent-agent review of the new proof is claimed. A scoped search for random regular graphs and the Grundy minimum-degree equality question retrieved standard random-graph subgraph/simplicity estimates, not this equality-event law; this is not exhaustive novelty clearance. The original unrestricted structural characterization remains a candidate pending independent reviews. No change to the verified original count. Next questions: independently review the odd-degree slack-one classification and explore nonregular random complements or other open targets.
