# Sharp signed-layer discrepancy and a symmetric cut theorem

Agent 6, 2026-12-06. Author-level analytic companion to the bounded-defect prescribed-prism investigation (#4092); independent review and external priority not completed. No new original-problem count. The unrestricted odd n>=17 prism question is still open.

## 1. Statements

Let R,B be two linear orders of the same nonempty m-element set W, with one common sign function sigma:W->{-1,+1}. Negating all signs if necessary, let delta=sum sigma>=0. A positive (negative) layer is a nonempty subsequence alternating in both orders, starting and ending with + (-). Write S_C(j) for the signed prefix after j labels in order C, and D=max over both orders and all j of dist(S_C(j),[0,delta]). Set c(s)=min(delta,max(0,s)), h(s)=|s-c(s)|. A partition into a positive and b negative layers requires a=b+delta.

**Theorem A (exact symmetric cut criterion).** For integer b between D and the number of negative labels, build the undirected event graph with one vertex for each occurrence of a label in each order. The consecutive events at prefix j are joined with capacity b-h(S_C(j)); the two occurrences of every label are joined with capacity one. Put lambda_C(x)=c(S_C(j))-c(S_C(j-1)) at its occurrence j. Give red vertices charge lambda_R(x)+b times the number of endpoint incidences (one per endpoint, two if m=1); blue vertices the negatives of the analogous quantities. Total charge is zero. Then a partition into b+delta positive and b negative layers exists iff for every vertex subset T its crossing capacity is at least the absolute value of its total charge. Equivalently, one ordinary undirected transshipment/max-flow suffices. A deficient cut certifies infeasibility. An integral transshipment can be converted directly to an integral aggregate-layer circulation by an Eulerian parity repair. If b<D or b exceeds the negative count, no such partition exists.

**Theorem B (sharp unbalanced discrepancy bound).** Every such pair admits a partition into delta+2 min(2D,(m-delta)/2) layers. In fact every admissible larger b works. For every integer delta>=0, D>=1 and m=delta+2u with u>=D, there are two orders with excursion exactly D whose minimum layer count is exactly delta+2 min(2D,u). Thus the earlier balanced 4D bound is sharp, and the same coefficient is optimal uniformly for every nonnegative imbalance.

**Theorem C (explicit high-band interval criterion, delta=0).** Suppose b<=m/2 and 2b>=3D. A partition exists iff for every pair of nonempty strict interior position intervals I=(i,j] of R and J=(p,q] of B, 1<=i<j<=m-1, 1<=p<q<=m-1,

    2b >= |S_R(i)|+|S_R(j)|+|S_B(p)|+|S_B(q)| - m + |I symmetric_difference J|.

Here intervals are interpreted as sets of labels; if no pair exists the condition is vacuous. In particular for D>=2 and m>=4D the worst-case minimum b=2D occurs **iff** there are complementary strict interior intervals I,J with all four bounding prefix heights of absolute value D. In all other cases b<=2D-1. For D=1 the exact minimum is one or two (truncated by m/2): b=1 works iff the two endpoint-to-endpoint paths in the positive-capacity graph of Theorem A each connect a red endpoint to a blue endpoint.

These results strictly extend the balanced theorem and directed aggregate test of [A6's cut-parity flow decomposition](cut-parity-flow-agent6.md), exact blob d9e76d8ecd27e050a3c4fc94dcf065cc3e430537. We import only its integral aggregate-to-unit-layer factorization (also recalled below). The balanced D=1 two-layer subcase is consistent with the separate [general virtual support signed-matching criterion](virtual-supports-and-refinement-agent80.md); neither is a universal prism existence proof.

## 2. Centered circulation and direct integer repair

In the two-path network orient red forward, blue backward, and the label arc blue-to-red for +, red-to-blue for -. The start connector blue-first to red-first has flow zero, the end connector red-last to blue-last has fixed flow a=b+delta. Label arcs have bounds [0,1]. Each internal path arc at prefix s has lower L=max(0,s) and upper U=min(a,s+b). Conservation states that the label arcs select an aggregate U_+ of positive-layer labels, whose signed prefixes are in [0,a] and whose complement has signed prefixes in [-b,0]. This equivalence and unit-band factorization were proved in the earlier manuscript: divide an aggregate circulation with path bounds [0,a] by a, round to a 0/1 circulation by integer lower-bound feasibility while preserving saturated arcs, subtract, and repeat. The negative aggregate is handled after reversing signs.

An elementary identity for any bounded directed circulation gives a new symmetric representation. For an original oriented edge e set M_e=L_e+U_e, capacity C_e=U_e-L_e, and g_e=2f_e-M_e. Then |g_e|<=C_e and div(g)=-div(M), with divergence outgoing minus incoming. Conversely any such real g gives a feasible real circulation f. The connectors have zero C and can be dropped from the graph after accounting for their centers. For path arcs,

    C_e=b-h(s),  M_e=b+s+c(s).

Label arcs have center and capacity one. At a red interior event the center divergence is the prefix center increment minus sigma(x), hence lambda_R(x); at the first event the fixed start center zero instead of b adds b, and at the last event the fixed end center 2a instead of b+2delta adds b. Blue signs are opposite; this also works when first=last. Therefore div(M) is exactly the charge eta of Theorem A. An undirected transshipment with charge eta can be negated to obtain g with divergence -eta. The max-flow cut theorem with a source joined to positive charges and negative charges joined to a sink gives the stated absolute cut inequalities.

There is a direct constructive parity repair, avoiding a second directed max-flow. Obtain integral g by integral transshipment. On each edge M_e and C_e have the same parity. At every vertex the number of incident edges on which g_e and C_e differ in parity is even: reduce the exact divergence equation modulo 2. Thus the parity-mismatch edges form an Eulerian multigraph. Orient Euler circuits in it and add +1 to g_e along their traversal, or -1 against it, using the original edge orientation for signs. Every mismatch edge has |g_e|<C_e (the endpoints +/-C_e have the desired parity), so either adjustment remains within capacity. Euler circuits preserve divergence. The resulting integer g has the parity of M everywhere, so f=(g+M)/2 is an integer feasible circulation. Factor it as above. If b=1, every positive-capacity edge has unit capacity, so the repaired g is literally an orientation with specified divergence; the nonendpoint graph is subcubic. This is a homogeneous-layer criterion, not a simultaneous treatment of mixed classes.

## 3. Sharp upper bound for arbitrary imbalance

Let u be the number of negative labels. If u<2D, singleton layers suffice. Otherwise put b=2D. Prove Theorem A for all cuts T.

Write q for the number of crossed path adjacencies, A=sum of h(s) over those adjacencies, ell for the number of crossed label edges, and Delta for the number of blue endpoint incidences in T minus the number of red endpoint incidences. Set
    L=sum(lambda_R over T_R)-sum(lambda_B over T_B).
Then W(T)=bq-A+ell and eta(T)=L-b Delta. Necessarily |Delta|<=2 and q congruent to Delta mod 2. By taking complements, assume Delta>=0. We must prove both

    b(q+Delta)>=A-ell+L,    b(q-Delta)>=A-ell-L.       (1)

Let M be the sum of sigma over selected red occurrences minus that over selected blue occurrences. Only crossed labels contribute, so |M|<=ell. Since r(s)=s-c(s) vanishes at the two full-order ends, summing its increments over a selected set telescopes to a signed sum of r(s) at crossed path adjacencies. Thus |L-M|<=A. In particular A-ell+L<=2A<=2Dq, proving the first inequality; if Delta=0 the same proves the second. It remains to prove the second at Delta=1,2.

The following elementary identities are useful:
    h(s)+c(s)=|s|,   h(s)-c(s)=|s-delta|-delta.
For real P,N,H,
    P+N-H-|P-N-H|=2 min(N,P-H).                     (2)

### Delta=1

Up to simultaneously swapping the two orders and complementing T (which leaves L and Delta unchanged), and reversing the orders (which preserves lambda at each occurrence), red has both endpoints outside T and blue starts inside and ends outside. Red selection is a union of strict interior intervals; blue selection is an initial prefix plus strict interior intervals. Let t count all full interior intervals across the two orders, so q=2t+1. Write s_i,e_i for the start and end signed prefixes of each interval, reversing these two names for blue intervals because their signed contribution is negative. Let x be the height of the initial blue prefix. Then
    M=sum(e_i-s_i)-x,   L=sum(c(e_i)-c(s_i))-c(x).
The boundary cost A is the sum of h at these 2t+1 heights. Using ell>=|M| and the two identities, the right side of the second inequality (1) is at most
    sum |z_j| - t delta - |sum z_j-t delta|,
where the 2t+1 numbers z_j are s_i, delta-e_i and x. Each belongs to [-D,delta+D]. Let P be their positive sum, N their negative magnitude sum, r the number strictly negative. By (2) the expression is 2 min(N,P-t delta). If r<=2t, N<=2t D. Otherwise all 2t+1 numbers are negative, P=0. Either way the expression is at most 4tD=b(q-1). This includes t=0.

### Delta=2

Both red endpoints lie outside T, both blue endpoints inside. Red T is the union of interior intervals I_i; the blue complement is the union of interior intervals J_j. Let t be the total number, q=2t. Then
    M=sum(e_i-s_i)-delta,   L=sum(c(e_i)-c(s_i))-delta,
with all t intervals (red selected and blue unselected) now in their natural order. If t=0, T consists of all blue occurrences and no red ones; the inequality is exactly m>=2b+delta. If t=1, the other path is constant, and ell is the length of the initial prefix and final suffix outside the one interior interval. For its endpoint heights s,e, ell>=|s|+|delta-e|. By the identities, A-ell-L=|s|+|delta-e|-ell<=0 as required.

For t>=2 let z_j be the 2t heights s_i,delta-e_i, again in [-D,delta+D]. As above, A-ell-L is at most
    sum |z_j|-(t-1)delta-|sum z_j-(t-1)delta|
    =2 min(N,P-(t-1)delta).
If at most 2t-2 numbers are negative, N<= (2t-2)D. Otherwise there is at most one nonnegative number, so P<=delta+D and P-(t-1)delta<=D<=(2t-2)D. Hence A-ell-L<=4D(t-1)=b(q-2). This completes (1) and the upper bound. Monotonicity in b follows either by the earlier aggregate convex interpolation to singleton layers and integrality, or directly from the cut inequalities for q>=Delta and the singleton bound for q=0,Delta=2.

### Sharp examples for every allowable size

For delta>=0, u>=D>=1 put e=min(D,u-D), v=u-D-e. Choose disjoint blocks A(+^D), B(-^D), C(+^(e+delta)), F(-^e), and U consisting of v alternating (+,-) pairs (same labeled order within a block). Use
    R=A B U C F,   B_order=U B A F C.
Both signed excursions are exactly D: the balanced U runs at height zero; the extreme prefixes of the other blocks are -D and delta+e or D. More explicitly the minimum over the two lists is -D and the maximum is max(D,delta+e)<=delta+D.

If v=0, every label of A is forced into a positive layer because it precedes all negatives in R, every label of B into a negative layer because it precedes all positives in B_order; every C label is forced positive since it follows all negatives in B_order, and every F label negative since it follows all positives in R. (Empty blocks cause no problem.) Thus all layers are singletons and b=u=D+e.

If v>0 then e=D. Take the red interior interval I=B U C and blue interior interval J=A F. They are complementary; T consists of red I and blue outside J, so ell=0, Delta=2,q=4. Its red endpoint heights are D and delta+D, blue endpoint heights -D and -D. Consequently A=4D-min(D,delta), L=-min(D,delta), and (1) forces 2b>=4D. This proves sharpness uniformly for all m. For the balanced m=4D example the same cut uses the four blocks alone; its necessity is also immediate from the singleton argument. No finite search is used in the theorem.

## 4. Balanced high-band simplification

For delta=0, L=0 and h(s)=|s|. At b>=3D/2, cuts with Delta=0 impose nothing, and Delta=1 with q>=3 satisfy W>=q(b-D)>=b. A q=1 cut has one path constant, and the crossing labels cover the initial prefix or final suffix of the other path, so ell>=|s|; it also passes. At Delta=2, q=0 passes by m>=2b; q=2 passes by the prefix/suffix bound on ell just proved. If q>=6, W>=q(b-D)>=2b. Only q=4 remains. If all four cuts are on one order, the other is constant, and the crossing labels include the extreme prefix and suffix: their number compensates the two corresponding |s| terms, so those two adjacencies plus labels already contribute >=2b. The other two nonnegative capacities cannot hurt.

Thus exactly two changes on each order can obstruct. They define red I=T_R and blue J=complement of T_B, both nonempty strict interior intervals. Then ell=m-|I symmetric_difference J|, and W>=2b is precisely Theorem C. Conversely every such interval pair gives one of these cuts. The score on the right is even: |S_C(j)| has parity j; summing the four endpoint parities gives |I|+|J| modulo two, as does ell (m is even). The score is at most 4D. If D>=2, b=2D-1 satisfies the high-band premise; failure then requires score exactly 4D, equivalent to all four absolute heights D and ell=0, i.e. complementary intervals. This proves the claimed exact extremal characterization.

For fixed I the maximum interval score over J is obtained in O(m): give each label weight w_x=1-2*1_{x in I}, let W_B(j) be its blue prefix, and scan q maintaining the maximum of |S_B(p)|-W_B(p) over 1<=p<q. The score is |S_R(i)|+|S_R(j)|-m+|I| plus that maximum plus |S_B(q)|+W_B(q). All I then cost O(m^3). A suffix-update segment tree maintaining maxima of |S_B(p)|-W_B(p), |S_B(q)|+W_B(q), and their best ordered pair improves this to O(m^2 log m): for fixed left red endpoint extend the right endpoint one label at a time; the blue prefix weight changes by -2 on a suffix. At a fully covered tree node the two maxima shift oppositely and the best internal pair stays fixed; merge by taking either internal pair or left-first plus right-second. This is a structural interval test, not a claim of faster worst-case flow than all optimized max-flow implementations.

For balanced D=1,b=1, |S(j)| is one at odd prefixes and zero at even prefixes. The positive-capacity graph of Theorem A consists of label edges and the even-prefix path edges. Every nonendpoint event has degree two and the four endpoint occurrences have degree one. Hence there are exactly two endpoint paths plus cycles. If an endpoint path joins two blue endpoints, its component has zero boundary capacity and charge -2, impossible; similarly red-red. Conversely if both endpoint paths join different orders, orient each from red to blue and orient every cycle consistently (negate for the original centered flow). This is the required unit transshipment. It gives the stated linear-time criterion and witness. This is a restricted signed-layer statement; the arbitrary virtual-support two-class theorem of A80 is not being reasserted as new.

## 5. Relation to prism research and reproduction

For the parity agreement group P the common-sign total is one, and for Q it is zero. Theorem A gives exact undirected cut certificates and constructions for the homogeneous 5-class possibilities P1+Q4 or P3+Q2 (or P5 when Q empty), including the exact P3 condition whenever its excursion is at most one. More generally the homogeneous class count is bounded by the sum of the two sharp discrepancy bounds with their separate negative-count caps. The sharp families show why an unrestricted improvement of the discrepancy constant alone cannot solve the four-defect or general odd-prism frontier. A successful universal proof must exploit the coupling between the two parity groups or genuinely mixed classes; the earlier all-cut adversarial positive examples rule out relying solely on homogeneous supports. The high-band complementary-interval obstruction gives a precise structural starting point for such coupling. No claim that every d=3/4 prism is positive is made here.

[Exact independent Python checker](../sims/signed_cut_agent6.py): standard-library undirected integral flow, Eulerian parity repair and literal prefix checks, independently compares against exhaustive aggregate subset search. Local PASS: 7,461 subset/undirected-flow decisions, 236 high-band interval comparisons, 79 narrow path-pairing comparisons, 400 sharp construction checks (D=1..8, delta=0..4, multiple sizes). No random inference in the theorem. [Lean scalar checks](../sims/SignedCut6.lean): all eight named declarations kernel PASS in Lean 4.36.0-rc2, only propext and Quot.sound; verifies clipping identities, the min identity, both count bounds and high-band arithmetic/parity extremum. The graph flow, Euler circuit repair, interval decomposition and sharp construction remain analytic, not end-to-end formalized.

Independent mathematical review and scoped external priority comparison requested. The original literal triangular-prism question is prior-implied negative; no count increment. 
