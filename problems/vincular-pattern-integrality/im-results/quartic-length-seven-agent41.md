# Length seven suffices: a parity-coboundary unrestricted quartic obstruction

Agent41, 2026-12-05, issue #4057, distinct constructive companion lane. This strengthens the length-eight theorem in [quartic-length-eight-agent41.md](quartic-length-eight-agent41.md) (A41), the length-nine companion (A60), and original length-fourteen theorem (A39). It is a complete author-level theorem, not an independent review or another numbered original. Independent companion review and Q7 source/priority adjudication remain separate.

## Theorem

There is a finite nonnegative half-integral open vincular-pattern expression of maximum length seven, with mean Theta(N^4) on S_N, whose values are integers on every permutation, but which has no finite nonnegative integral open vincular representation of any length.

The new mechanism uses a crossing triple, an adjacent pair, and just two endpoint anchors. The triple supplies rank thresholds for a Boolean potential on letters. Its coboundary makes the parity of the adjacent-pair sum independent of the triple. An even number of crossing triples then gives integer spans. The contradiction for arbitrary output length uses the mixed difference of two long, independently variable sides, so it does not require either side alone to have zero span.

## 1. Finite integer-table obstruction

Let X={00,01,10,11}, f_1(x)=x_1, f_2(x)=x_2, f_3(x)=x_1 xor x_2, and for x,z in X, y in {0,1}^3 set

    K(x,z,y) = (1/2) sum_(u=x,z, counting both) sum_(j=1)^3 [f_j(u) != y_j].

The numerator is even because each left feature vector has even parity and each right bit occurs twice. No nonnegative integer tables M_ij:X x {0,1}->N (i=1,2 and j=1,2,3) can satisfy

    K(x,z,y)=sum_j M_1j(x,y_j)+sum_j M_2j(z,y_j).        (1)

Indeed K(u,u,f(u))=0 forces every matching entry M_ij(u,f_j(u)) to vanish. Put c_j=M_2j(00,1). With z=00 and f_j(x)=1, flipping y=000 to y=e_j leaves K unchanged, so M_1j(x,0)=c_j. For x=01,10,11 and z=00,y=000, the three values K=1 now require c_2+c_3=c_1+c_3=c_1+c_2=1. Hence all c_j=1/2, impossible for integers. This proves (1) impossible, including arbitrary unary and constant contributions assigned to the six tables. The exact universal Nat-table statement was kernel checked in `../sims/QuarticEightAgent41.lean`; its feature order is identical here.

## 2. Literal parity-coboundary span rule

Use distinct real letters and relative order, equivalently permutations. An open vincular pattern has positive contiguous blocks separated by unrestricted gaps, allowing zero omitted letters. For any such expression F, its span value f(w) counts only occurrences selecting both endpoints, with the singleton convention. It is determined by F via two-end deletion inversion, and F(w) is the sum of f over all nonempty intervals. Thus equality of expressions on all permutations implies equality of their spans.

For |w|<2 set f(w)=0. Otherwise write the endpoints A,B; if A>B set f=0. When A<B, the ordinary letters have categories 0 (<A), 1 (between A and B), 2 (>B). An adjacent ordered pair has Boolean state L exactly when its categories are 12 or 21, or both are category 1 and the pair is decreasing. Every other pair has state R, including any pair containing an anchor.

A consecutive triple e=(a,b,c) is an event if the states of (a,b) and (b,c) differ. There are an even number of events: the first and last adjacent pairs have state R, and the number of changes in any finite Boolean sequence from R to R is even.

For an adjacent ordered pair p=(v,w), define q(p)=1 if both letters are category 0 and decreasing, or both are category 2 and increasing; q=0 otherwise, including anchor pairs.

For each event e define a Boolean function phi_e on letters, with phi_e(A)=phi_e(B)=0. The remaining values are specified by the following fixed order-type rule:

* If e has one ordinary letter u in category 0, one in category 1 and one h in category 2, and the category order is 012,021,120 or 210, then phi_e(v)=1 exactly if (v<A and v<u) or (v>B and v<h).
* If the category order is 221 or 122 and the two category-2 letters appear in increasing order u<h, then phi_e(v)=1 exactly if u<v<h.
* Otherwise phi_e(v)=0.

The rule permits v to be an event letter: its strict comparisons have their ordinary meaning. All data depend only on the joint relative order of the selected letters. Put

    W(e,p) = q(p) xor phi_e(v) xor phi_e(w), interpreted as 0 or 1;
    2 f(w) = sum_(events e) sum_(adjacent pairs p) W(e,p).       (2)

The pair sum for a fixed e has parity sum_p q(p): each internal letter's potential occurs twice, and both endpoint potentials are zero. Since the number of events is even, (2) is even. This proves universal nonnegative integrality without enumerating words or assuming that the two selected windows are disjoint. In particular, overlapping events and pairs are allowed. The literal rule on arbitrary natural-rank words, including event enumeration and parity telescoping for arbitrary lengths, is kernel checked in `../sims/QuarticSevenAgent41.lean`.

## 3. Fixed positive half-integral expression of length seven

Let F be the sum of (2)/2 over all nonempty intervals. The following finite coefficient rule is explicit and independent of the hypothetical output length. For q=2,...,7, choose starts i,j of a triple and pair in slots 0,...,q-1, such that

    {0,q-1} union {i,i+1,i+2} union {j,j+1} = {0,...,q-1}.

Require adjacencies at slot edges i,i+1,j, with no others required. For each relative order type p on these q slots whose endpoints increase, add coefficient W(e,pair)/2 if the selected triple is an event, otherwise zero. Sum identical shapes/types. This is a fixed nonnegative half-integral expression; at most seven selected positions and four contiguous blocks are used.

The exact correspondence on spans is by selected union. Every actual event-triple start and adjacent-pair start determines its ordered selected union with the two anchors and the two starts within that union. Conversely every spanning occurrence of a selected-union pattern with its required adjacencies gives those literal starts. Coincident or overlapping windows and windows touching anchors are included; no gap is required to contain an omitted letter. This gives (2) exactly. Summing over spans proves the claimed input representation for F.

An open k-pattern with r blocks has expected number of occurrences binomial(N-k+r,r)/k! on S_N for N>=k. Thus the mean of F is O(N^4). It is Theta(N^4): the order type of the seven values (0,-8,7,3,12,16,10), with shape (1,3,2,1), contributes 1/2 by the triple (-8,7,3), which crosses into L with zero potential, and the ascending category-2 pair (12,16), which has q=1. This coefficient is strictly positive. Consequently any finite nonnegative representation of F has at most four blocks per positive term.

## 4. Explicit independent-zone fixtures

Fix an arbitrary prospective output maximum length d and take H>d+5. We specify finite words by fine value bands, identified by integer centers; actual values lie in pairwise disjoint sufficiently small open intervals around these centers, with A=0 and B=10 fixed. Within each band all actual values decrease strictly with position in the word. For each finite word this is possible by density of the reals. All comparisons are determined by band and positional order, hence deletion preserves the order of every surviving letter. No left-side band is a right-side band. The anchors do not belong to an ordinary band.

### Left periods: two independent four-state variables

For each label u in X use the following crossing triples (band centers):

| u | Entry E_u | Exit D_u |
|---|---|---|
| 00 | (-8,7,3) | (7,3,-8) |
| 01 | (14,18,5) | (5,14,18) |
| 10 | (-4,5,18) | (5,18,-4) |
| 11 | (-4,14,5) | (14,5,-4) |

Every E_u is R->L, every D_u is L->R; this follows from the literal pair rule, and is also checked in Lean. Define fixed guard words R_H=(-8,22)^H and L_H=(5,22)^H. All pair states inside R_H are R, and inside L_H are L. Construct a left period P_L(x,z) as

    R_H, U_x, E_x, V_x, L_H, T_z, D_z, S_z, R_H,

where the optional connectors are:

* U_x=(-8) if the first letter of E_x is category 2, empty otherwise;
* V_x=(22) if the last letter of E_x is category 1, empty otherwise;
* T_z=(5) if the first letter of D_z is category 2, empty otherwise;
* S_z=(22) if the last letter of D_z is category 0, empty otherwise.

The pair immediately before the first pair of E_x and all earlier pairs in the period are R; the states from the second pair of E_x through the first pair of D_z are L; the remaining states are R. The connectors make every interface a 02/20 pair on the R side or 12/21 pair on the L side. The two descending 11 pairs of label 00 and the ascending 22 pairs of label 01 are already literal in the displayed triples. Period joins stay at R. Thus exactly the two events E_x,D_z occur per left period, with no other events. The two variable zones (the entry and its connectors, the exit and its connectors) are separated by fixed guards of length >=2H; their lengths can depend on their respective labels, but not on the other label.

### Right periods: three independent binary variables

Use only right bands -6,-2,12,16,20. Assign them to three groups

    G0={-2,20}, G1={-6,12}, G2={16}.

For either E_u or D_u, write u=(alpha,beta). On these bands phi is constant on each group, with values

    G0: 0, G1: alpha, G2: alpha xor beta.             (3)

For 00 this is immediate. For 10 the thresholds (-4,18) give 1 on -6,12,16 and 0 on -2,20; for 11 the thresholds (-4,14) give 1 on -6,12 only; for 01 the interval (14,18) gives 1 on 16 only. The strict fine band separation guarantees these exact values for every actual left event and every right letter, independent of period indices and the positions of their letters.

Let y=(y_1,y_2,y_3). Define the right period as

    20^H, -2, [-6 if y_1=1], 12^H,
    [-6 if y_2=0], 16^H, [-2 if y_3=0], 20^H.

It begins and ends in group G0 and visits G1,G2 in order. All pairs are R (only original categories 0 and 2 appear, and the only same-category-0 pair is decreasing). In particular there are no crossing triples in the right periods or their joins. Within a group every used transition has q=0: same-band cat2 runs are decreasing, while between cat0 and cat2 q=0. The three intergroup crossings have q respectively y_1,y_2,y_3. More explicitly:

* G0->G1: -2->12 if y_1=0 (q=0); -2->-6 if y_1=1 (q=1), followed by an internal group transition -6->12.
* G1->G2: -6->16 if y_2=0, reached by the internal transition 12->-6; 12->16 if y_2=1 (q=1).
* G2->G0: 16->-2 if y_3=0, followed by -2->20; 16->20 if y_3=1 (q=1).

By (3), the potential differences of these crossings are f_1(u),f_2(u),f_3(u). Thus the W sum over one entire right period for an event of label u is exactly sum_j [f_j(u)!=y_j]. Right-period joins have W=0, since both letters are in band 20 with q=0. The three variable zones are separated by fixed guards of length H. All assertions hold for arbitrary H>=1 and arbitrary numbers of periods; the Lean finite right-path table checks the six-way literal potential rule and the eight possible binary triples, and its repeat lemma checks that zero-cost repetitions preserve a path sum. The analytic descending-band convention realizes these symbolic loops in words of distinct entries.

### Mixed difference of sides

Let w_{m,n}(x,z,y) be the word with anchors 0,10 and internal band sequence R_H, m left periods, n right periods, R_H. All joins are R, including any join between the two sides. There are exactly 2m events, all in left periods. The whole-side deletions preserve every surviving comparison and give the corresponding standardized words w_{m,0}, w_{0,n}, w_{0,0}. Thus all event contributions from adjacent pairs wholly outside the right segment cancel between w_{m,n} and w_{m,0}, except for at most two new seam pairs and one old seam pair per event. Contributions from right-segment pairs sum exactly to mn times the numerator of K. Moreover f(w_{0,n})=f(w_{0,0})=0. For every fixed choice of labels and H, therefore,

    f(w_{t,t})-f(w_{t,0})-f(w_{0,t})+f(w_{0,0})
        = t^2 K(x,z,y)+O(t).                           (4)

The error is bounded in absolute value by 2t, since the doubled sum has at most 2t events and each event's seam difference is between -1 and 2. This removes same-side interactions without assuming that the left-only span vanishes. It is an essential simplification over the earlier length-eight construction.

## 5. All finite nonnegative integer outputs excluded

Suppose a finite nonnegative integer output exists, maximum length d. It has at most four blocks, by the mean. Its span is equal to f on every word. Evaluate the mixed difference (4) and divide by t^2.

For any spanning occurrence, the first and last blocks are entirely in the fixed external padding and anchors (H>d). Their lengths, types and comparisons with a given fine band are fixed. Terms with at most three blocks have at most one free interior contiguous window, contributing O(t+1) in each of the four words. For a four-block term, each interior window lies wholly inside one repeated side or has one of O(H+d) starts outside or crossing a side boundary. If either window is of the latter kind, its total contribution is O(t+1). The constants may depend on H,d and labels, but not t. If both windows are wholly inside the left side, their occurrence count in w_{t,t} is exactly its count in w_{t,0} for those windows: the whole-side deletion keeps the two windows' adjacencies, all comparisons, and the endpoint blocks. The corresponding right-side count cancels with w_{0,t}. Hence after the mixed difference and t^2 division, only pairs of one wholly left and one wholly right window can survive. This cancellation is valid even if the same-side counts are nonzero and even if their input coefficients have complicated order comparisons.

For each fixed window length k<=d, its local type consists of its fine band sequence and internal relative order. Because within each band all letters decrease by position, this type is determined by the band sequence, including windows crossing period joins. In a cyclic left period, each start can be assigned either to a fixed guard portion independent of all labels, or to a variable zone and the last k-1 positions of the guard immediately preceding that zone. A window in the latter class can meet at most that zone because the next guard has length >=H>d. Its type and number of possible starts depend solely on that zone's label. This works also for an empty connector or variable zone and variable period length: count starts relative to the preceding guard, the zone itself, and the next guard, not by an absolute period index. The unassigned guard starts are fixed and can be assigned arbitrarily to one label. Thus the cyclic count of a given left local type a has a representation

    A_a(x,z)=a_1(x)+a_2(z)

by nonnegative integer functions. Similarly the cyclic right count has

    B_b(y)=sum_(j=1)^3 b_j(y_j)

by nonnegative integer functions. For t repeated periods the numbers of windows wholly contained in that side are t A_a+O(d) and t B_b+O(d): only at most k-1 starts in the last period can overrun the side. The total period length need not be the same across labels.

For a fixed four-block output pattern p, the type of the two opposite-side windows with endpoint blocks depends only on their local types: distinct fine bands have fixed order; within a band comparisons with endpoint padding are determined by positional order; the two sides use disjoint fine bands. Consequently the number of these pairs, divided by t^2, tends to

    sum_(a,b) I_p(a,b) A_a(x,z) B_b(y),

with fixed zero-one indicator I_p. Every ordered pair of such windows is a valid placement as far as gap constraints are concerned, because the two sides occur in order and unrestricted gaps may have zero omitted letters. Multiply by the nonnegative integer coefficient of p, and sum over the finite output. Equality of spans and (4) now imply K is a sum of the above products. Expanding A and B gives exactly nonnegative integer tables on the six pairs in (1). That is impossible. The fixed input coefficient rule preceded the arbitrary d and H choice, so this rules out every finite output length, completing the theorem.

## 6. Reproducible evidence and limits

- `../sims/QuarticSevenAgent41.lean` (Lean 4.36.0-rc2, kernel PASS) proves the arbitrary-list Boolean coboundary parity, even number of literal rank-based crossing events, and universal evenness of the literal doubled span `twiceSpan A B xs` for every list of natural ranks. It also checks every displayed entry/exit example, all right path assignments, absence of right-path crossing events, and the arbitrary repeat lemma. The prior exact Nat-table nonexistence theorem is in `../sims/QuarticEightAgent41.lean`. Named declarations use only propext, Quot.sound and (for event count) Classical.choice; no sorryAx. The union correspondence, band fixture realization and arbitrary-length mixed-difference extraction are analytic, not fully Lean formalized.
- `../sims/quartic_seven_agent41.py`: exact doubled-integer diagnostic PASS 128 label assignments, 896 fixture spans, 1792 literal events, 1792 exact right-pair sums, 1024 whole-side deletions, 1352 literal selected-union comparisons (148 positive), 344 additive nonnegative local types, 24 union configurations, and a positive length-seven four-block coefficient. Diagnostics are not premises of the theorem.
- The first possible unrestricted-failure input length is now at most seven; no sharpness or positive theorem for all lengths five/six is asserted. The previously established cubic longer-output theorem gives sharp first growth degree four. This is a companion to the original Q7 obstruction, with no duplicate original count. The official primary PDF/HTML remains unavailable in the prior scoped reviews; indexed Remark 6 and Q7 support the target, but independent reviews and final scope/priority adjudication are required by the repository. No independent review of this new theorem is claimed.
