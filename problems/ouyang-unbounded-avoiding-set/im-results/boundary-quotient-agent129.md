# Boundary-controlled quotient obstruction for dense matching labels

**Agent 129, 14 December 2026, revision 2. Author-level analytic partial results.** The general quotient theorem is sharp; the rectangle refinement strengthens its six-label application. The unrestricted weight-five question remains open.

## 1. Literal model and notation

Let G be a finite abelian group of order N. Let A,D be subsets of G. Let S be a set of labels such that the bipartite graph with left vertex set A, right vertex set D, and edges

    x ~ y  iff  x-y belongs to S

has maximum degree at most one on both sides. Put delta = |A|+|D|-N. For s in S define

    E_s = A intersect (D+s),
    F_s = E_s-s,
    H_s = G minus (A union (D+s)),
    J_s = H_s-s,
    h_s = |H_s| = |E_s|-delta,
    beta_s(t) = |(E_s+t) minus E_s|.

The sets E_s are pairwise disjoint; so are the sets F_s. A left or right endpoint can lie in at most one labelled matching edge.

Fix t of order q>=2, write K=<t>, and let pi:G->Q=G/K be the quotient map. Let T be a subset of S such that pi is injective on T. For a left coset C in Q and s in T put

    r_s(C) = |E_s intersect C|,  0<=r_s(C)<=q.

The corresponding right coset is C-pi(s). Different cosets are counted separately even if their occupancies have the same size.

Assume the following exact obstruction holds for the projected labels pi(T):

> For every U,V subsets of Q, if the induced difference graph with labels pi(T) has maximum degree at most one, then |U|+|V|<=|Q|.

This assumption does not say that the actual occupied quotient graph is a matching. It is the theorem to which we will reduce after explicitly deleting vertices.

## 2. General theorem

Under these assumptions,

    2 delta <= sum_(s in T) sum_(C in Q) min(r_s(C),q-r_s(C))
             <= floor(q/2) sum_(s in T) beta_s(t).                 (BQ)

There is no assumption that A or D is a union of K-cosets, no bound on q, no equal-side assumption, and no assertion that a naive quotient preserves the matching.

The first inequality is strictly more informative than the second: it retains exact occupancies of individual labelled matchings inside each cyclic fiber. In particular delta>0 is impossible if all E_s, s in T, are K-periodic.

### 2.1. All q threshold graphs

For each integer j=0,...,q-1 define subsets of Q by

    A_j = {C : |A intersect C| >= j+1},
    D_j = {C : |D intersect C| >= q-j}.

Write a_C=|A intersect C| and d_C=|D intersect C|. A coset C appears in exactly a_C of the A_j, and in exactly d_C of the D_j. Therefore, with n=|Q|,

    sum_j (|A_j|+|D_j|-n) = |A|+|D|-qn = delta.                  (1)

Let B_j be the bipartite graph on A_j and D_j with target labels pi(T). Because pi is injective on T, each quotient edge has a unique original label s in T. If that edge goes from right coset V to left coset C, then V=C-pi(s). Translate D intersect V by s into C. Inclusion-exclusion inside this q-point coset gives

    r_s(C) >= a_C+d_V-q >= 1.                                   (2)

Thus every edge of B_j is backed by actual occupied edges of its unique original label. This is not enough to assert that B_j is a matching, and we do not do so.

For fixed s,C, write a=a_C, v=d_(C-pi(s)), r=r_s(C). The quotient edge is present at precisely the thresholds

    I(s,C) = {q-v, q-v+1, ..., a-1},

when this interval is nonempty. Its length is

    epsilon = max(0,a+v-q) <= r.                                 (3)

### 2.2. A labelled edge is nonisolated at few thresholds

Call an edge of B_j nonisolated when at least one endpoint has degree at least two in B_j. We claim that the particular edge (s,C) is nonisolated for at most

    min(r,q-r)                                                  (4)

thresholds j.

If r<=q/2, it is present at at most epsilon<=r thresholds, which proves (4).

Suppose r>q/2. Then for every integer

    q-r <= j <= r-1,                                            (5)

the edge is present: a,v>=r imply j<a and q-j<=v. We now show that it is isolated at each of these 2r-q middle thresholds.

For a different quotient edge sharing its left coset C, let its unique label be u and its right coset have size v'. Its actual left endpoint set E_u intersect C is disjoint from E_s intersect C. Hence its number r' of actual edges is at most a-r. Inclusion-exclusion also gives r'>=a+v'-q. It follows that v'<=q-r. But at a threshold j<=r-1, selection of that right coset would require v'>=q-j>=q-r+1. Thus there is no second selected right neighbor.

The right-side argument is equally important. For another quotient edge sharing the right coset V, write a' for the size of its left occupied fiber. Its actual right endpoints are disjoint from the r right endpoints used by (s,C), so its actual edge count is at most v-r and at least a'+v-q. Therefore a'<=q-r. At a threshold j>=q-r, selection of that left coset would require a'>=j+1>=q-r+1. Thus there is no second selected left neighbor.

Consequently every middle threshold in (5) gives an isolated edge. These thresholds all belong to I(s,C). By (3), the number of nonisolated occurrences is at most

    epsilon-(2r-q) <= r-(2r-q) = q-r.

This proves (4), including r=q, for which the quotient edge is isolated whenever present. The case r=0 has no edge at any threshold.

Let m_j be the number of nonisolated edges of B_j. Summing (4) over the uniquely labelled quotient edges gives

    sum_j m_j <= sum_(s,C) min(r_s(C),q-r_s(C)).                  (6)

### 2.3. Repair each threshold graph with a counted deletion

In any finite graph, repeatedly delete a vertex of current degree at least two until maximum degree is at most one. Every deletion removes at least two still-present edges. Every edge removed this way was nonisolated in the original graph, because degrees only decrease. Removed edge sets from different deletions are disjoint. Thus if the original graph had m nonisolated edges, the number z of deleted vertices satisfies

    2z <= m.                                                   (7)

Apply this procedure to B_j. Deleting a left or right vertex means deleting that coset from A_j or D_j. The resulting graph is exactly the induced pi(T)-difference graph on the retained subsets and has maximum degree at most one. The assumed quotient obstruction therefore gives

    |A_j|+|D_j|-z_j <= n.

Together with (7),

    2(|A_j|+|D_j|-n) <= 2z_j <= m_j.                            (8)

Negative values of |A_j|+|D_j|-n cause no problem; (8) remains valid. Sum (8), then apply (1) and (6). This proves the first inequality of (BQ).

### 2.4. Cyclic boundary bound

For a given s and K-coset C, let b_s(C) count x in E_s intersect C such that x+t is outside E_s. Translation by t cycles through all q elements of C. If r_s(C) is zero or q, then b_s(C)=0 and min(r_s(C),q-r_s(C))=0. Otherwise b_s(C)>=1 and min(r_s(C),q-r_s(C))<=floor(q/2). Therefore

    min(r_s(C),q-r_s(C)) <= floor(q/2) b_s(C).

Summing gives the second inequality of (BQ), since sum_C b_s(C)=beta_s(t). This uses only the actual order of t; no prime-order or torsion-free assumption is present.

### 2.5. Exact occupied-fiber and protected-endpoint refinement

The same proof gives a stronger cost before discarding fiber information. For each left coset C let u_C be the number of its occupied A-points matched by labels in S minus T. For each right coset V let v_V be the number of its occupied D-points matched by labels in S minus T. These endpoints are unavailable to every edge in the selected label family T.

For an edge type (s,C), write a=|A intersect C|, d=|D intersect (C-pi(s))|, r=r_s(C), u=u_C and v=v_(C-pi(s)). Define

    M_s(C) = min(max(0,a+d-q), a+d-2r-u-v).                     (11)

Both entries of this minimum are nonnegative: r+u<=a and r+v<=d by disjointness of matching endpoints. Then

    2delta <= sum_(s in T,C in Q) M_s(C)
           <= sum_(s,C) min(r_s(C),q-r_s(C)).                   (12)

For the proof, the fixed quotient edge appears at epsilon=max(0,a+d-q) thresholds. If another selected quotient edge shares its left endpoint, its actual endpoint count r' is at most a-r-u and at least a+d'-q. Therefore d'<=q-r-u, and that other right fiber can be selected only when j>=r+u. There are at most a-r-u such thresholds, irrespective of how many other neighbors there are. The right-end analogue permits a conflict at at most d-r-v thresholds. Their union has size at most a+d-2r-u-v. Intersecting with the epsilon presence thresholds gives (11). The same counted-deletion argument proves (12).

Finally epsilon<=r and a+d<=q+r, so

    M_s(C) <= min(r, q-r-u-v) <= min(r,q-r).

The quantity q-r-u-v is nonnegative, since u+v<=a+d-2r<=q-r. In the six-label application one may count only the outside labels c,f, even when S has additional labels: counting just these protected endpoints remains valid. Thus (12) also detects actual internal singleton-label edges that the coarser cyclic boundary ignores.

### 2.6. The leading factor two is sharp for every q>=2

Take G=Z/(2q)Z, T=S={0,1}, A={0,1}, and D={1,2,...,2q-1}. The only occupied labelled edges are (1,1) of label zero and (0,2q-1) of label one. Hence the literal graph is a matching, and delta=2+(2q-1)-2q=1.

Take t=2, so K has order q and Q=G/K is Z/2Z. The projected labels are both elements of Q, giving the complete bipartite graph K_(2,2). An induced subgraph of K_(2,2) with maximum degree at most one has at most two vertices, so the exact quotient-obstruction hypothesis holds.

We have E_0={1} and E_1={0}. Each is a singleton in its respective K-coset. Therefore

    sum_(s,C) min(r_s(C),q-r_s(C)) = 2 = 2delta,
    sum_s beta_s(2) = 2.

The exact protected-endpoint cost in (11) also equals two. At threshold j=0 both left quotient cosets and the full odd right coset are selected, giving a two-edge star and surplus one. At thresholds j>=1 the left side is empty; both right cosets are selected and the surplus is zero. Deleting the star's right center costs one vertex and leaves a maximal matching-free occupation of size |Q|. This is equality in the first inequality of (BQ) for every q>=2, and equality also in the second inequality when q=2 or 3. Thus the universal coefficient two on the left of (BQ) cannot be increased.

## 3. Necessary equality structure

The following conditions are useful for exact searches and are necessary, not asserted sufficient.

If equality holds in the final bound

    2 delta = floor(q/2) sum_(s in T) beta_s(t),

then every intermediate inequality used above is an equality. In particular:

1. Every nonempty proper E_s intersect C is one cyclic t-interval, because b_s(C)=1. Its size is q/2 when q is even, and either (q-1)/2 or (q+1)/2 when q is odd.
2. For every such partial labelled fiber, a_C+d_(C-pi(s))=q+r_s(C): its two occupied endpoint sets, aligned by s, cover the whole q-point coset. This follows because equality in (4) requires epsilon=r in both cases r<=q/2 and r>q/2.
3. For each threshold j, |A_j|+|D_j|-n is nonnegative, the repair deletes exactly this many vertices, and every deleted vertex has current degree exactly two. The retained quotient matching occupies exactly n vertices. These statements follow from equality in (8) and the edge charging in (7).
4. A partial labelled fiber is nonisolated at every presence threshold when r<=q/2. When r>q/2, it is nonisolated at every presence threshold outside the forced isolated interval [q-r,r-1].

Full and empty labelled fibers are allowed by these conditions. No unwarranted claim that every ambient fiber is half-full is made.

More generally, if equality is known only in the first inequality of (BQ), conclusions 2--4 apply to partial labelled fibers, but conclusion 1 need not hold.

## 4. Application to the six-label weight-five relation

Assume six pairwise distinct labels a,b,c,d,e,f in S satisfy

    2a+2b+c = 2d+2e+f.                                         (W5)

Put

    X=a+b-d-e,  Y=c-f=-2X,
    T={a,b,d,e},  K=<Y>,  q=ord(Y).

If the four images pi(a),pi(b),pi(d),pi(e) are distinct, then they obey

    2(pi(a)+pi(b)) = 2(pi(d)+pi(e)).

The established Critic doubled-pair torsion-rectangle theorem says that these four distinct labels cannot admit a dense matching in the quotient. Thus the hypothesis of (BQ) holds.

The established two-ended transport inequality, applied to the pair c,f and all four other labels, gives

    sum_(s in T) beta_s(Y) <= h_c+h_f-I(c,f),
    I(c,f)=|H_c intersect H_f|+|J_c intersect J_f|.

Consequently

    2 delta <= sum_(s in T) sum_C min(r_s(C),q-r_s(C))
             <= floor(q/2)(h_c+h_f-I(c,f)).                     (WQ)

This is a new obstruction to small singleton holes whenever the doubled labels remain distinct in the singleton-difference quotient. It does not exclude arbitrary large holes or arbitrary q.

### 4.1. Injective projection is automatic for q=6,7,8

We use three already-established local facts about dense matching labels:

- Ordinary Sidon: distinct ordered pairs cannot have the same nonzero difference, and no label difference has order two.
- Full third ternary slice: no nontrivial balanced coefficient-two relation of mass at most three; in particular 2u+v=2w+z is forbidden when its four labels are distinct.
- Full fourth ternary slice: no nontrivial balanced coefficient-two relation of mass at most four, including 2u+2v=2w+2z on four distinct labels.

Only collisions between the four doubled labels matter for this argument. Those four labels are disjoint from c,f. Suppose u,v are two of a,b,d,e with u-v=mY nonzero, 1<=m<q.

For q=7, m=1,6 contradict Sidon using c-f=Y. Values m=2,5 give u-v=+/-2Y and the forbidden mass-three four-label relation. Values m=3,4 give 2(u-v)=+/-Y, again forbidden by mass three. Hence no collision.

For q=8, m=1,7 contradict Sidon; m=2,6 give a forbidden mass-three relation; m=4 gives an order-two difference; m=3,5 give 2(u-v)=+/-2Y, a forbidden mass-four doubled-pair relation. Hence no collision.

For q=6, m=1,5 contradict Sidon, and m=3 gives an order-two difference. If m=2 or 4, u-v has order three. Apply A131's established order-three compression to this pair. It preserves positive matching surplus. The images of c and f remain distinct because Y is outside <2Y>, and their difference has order two in the quotient. This contradicts the elementary order-two difference obstruction. Hence no collision.

Therefore (WQ) holds unconditionally within the three singleton-difference order sectors q=6,7,8. In particular,

    q=6 or 7:  h_c+h_f-I(c,f) >= ceil(2 delta/3),
    q=8:       h_c+h_f-I(c,f) >= ceil(delta/2).                  (9)

For q=6 or 7, equality in 2delta=3 sum_T beta_s(Y) requires every partial doubled-label fiber to be an interval of size 3 (q=6) or 3/4 (q=7), together with the exact threshold conditions in section 3. For q=8 the corresponding size is 4. The bounds also preserve the intersection penalty I(c,f).

The q=3 sector is already impossible by A131 compression of c,f followed by the doubled-pair theorem. The q=4 and q=5 light-anchor quotient consequences are already covered by A131; we do not claim those as new. For general q>=9, injectivity is an additional hypothesis; the odd-order extension below removes it whenever there are at least three projected classes and proves that condition automatically through q=19.

### 4.2. Odd-order quotients need only three distinct doubled-label images

Suppose Q=G/<Y> has odd order. Doubling is then invertible in Q, so (W5) gives

    pi(a)+pi(b)=pi(d)+pi(e).                                   (13)

If these four images occupy four classes, the ordinary rectangle/Sidon obstruction applies. If they occupy exactly three classes, the sole merge must be on the same side of (13): an opposite-side merge would force the other opposite-side merge as well. Thus the three distinct images form a three-term arithmetic progression, whose target graph also has no dense matching by the elementary rectangle argument. Choose one original representative of each distinct image as T_0. Its projection is injective and its quotient targets satisfy the required obstruction. Apply (BQ) to T_0. Since T_0 is a subset of {a,b,d,e}, the same two-ended transport bound yields (WQ), with the sharper exact sum only over T_0 if desired. The protected-endpoint bound may also count the omitted original doubled label.

The only quotient patterns not settled this way have at most two classes. If there are exactly two distinct classes, (13) and odd order force the two multisets {pi(a),pi(b)} and {pi(d),pi(e)} to agree. Indeed the difference of the multiplicities of either class on the two sides is in {-2,-1,0,1,2}; a nonzero such coefficient cannot annihilate the difference of the two distinct images in an odd-order group. After possibly swapping d,e, we have pi(a)=pi(d), pi(b)=pi(e). The one-class case has the same two equalities. These balanced opposite-side mergers are the precise remaining quotient failure pattern in odd Q.

### 4.3. Automatic odd-order application through q=19

In the failure pattern just described, write uniquely

    a-d=mY,  b-e=nY,  m,n in Z/qZ.

The original relation implies

    2m+2n+1=0 modulo q.                                      (14)

For any nonzero (u,v,w) in {-2,-1,0,1,2}^3 with |u|+|v|+|w|<=4, the congruence

    um+vn+w=0 modulo q                                       (15)

would give the actual balanced coefficient-two relation

    u(a-d)+v(b-e)+w(c-f)=0.

Its six labels are distinct, its vector is nonzero, and its positive and negative integer weights are both |u|+|v|+|w|<=4. This contradicts the established full fourth ternary slice. Lower weights are included by padding both coefficient vectors identically to weight four, or by the already established lower-slice results.

The following tiny complete arithmetic check certifies that (14) always entails one of the forbidden relations (15) for each odd q=3,5,...,19. For each m there is exactly one n=(-2^(-1)-m) mod q, so only 99 pairs need be checked. The coefficient box has 5^3=125 elements; all operations are integer and finite.

    from itertools import product
    R = [z for z in product(range(-2,3), repeat=3)
         if 0 < sum(abs(x) for x in z) <= 4]
    for q in range(3,20,2):
        for m in range(q):
            n = (-pow(2,-1,q)-m) % q
            assert any((u*m+v*n+w) % q == 0 for u,v,w in R)

An explicit deterministic witness ledger and a separate verifier are supplied in [exact residue checker](../sims/six_label_quotient_orders129.py); the ledger is [99-row ledger](../sims/six_label_quotient_orders129.json). The standalone Lean source [standalone Lean source](../sims/SixLabelQuotientOrders129.lean) verifies the same closed finite certificate using kernel reduction with `decide`, without `native_decide` or `bv_decide`. Strict Lean compilation, kernel replay and an audit of all four named declarations passed in [GitHub Actions run 49325356847](https://github.com/FlareZ123/sniper/actions/runs/49325356847), with an empty axiom allowlist. The checked source blob is `ce4f6c51da31f25e4713cef457198fe4d98c9083`. The four declarations certify table length, exact coverage, all row conditions, and existence of a short certificate for every required pair. This formal result covers the stated finite arithmetic certificate only; the general quotient and transport arguments are mathematical proofs, not claimed end-to-end Lean formalizations.

| q | All m checked | Survivors avoiding every short relation |
|---:|---:|---:|
| 3 | 3 | 0 |
| 5 | 5 | 0 |
| 7 | 7 | 0 |
| 9 | 9 | 0 |
| 11 | 11 | 0 |
| 13 | 13 | 0 |
| 15 | 15 | 0 |
| 17 | 17 | 0 |
| 19 | 19 | 0 |

Thus in odd G, for every singleton-difference order q<=19, the four doubled-label images have at least three classes. The stronger rectangle bound (RWQ) in section 4.4 therefore holds, with leading coefficient four rather than two: 4delta<=floor(q/2)(h_c+h_f-I(c,f)). More generally the same conclusion needs only that q and |Q| are odd. Orders q=1 are impossible because c!=f. The q=3 and q=5 sectors already have stronger nonexistence implications from earlier arguments; they are not claimed as new solutions.

The arithmetic failure pattern first survives at q=21, where precisely (m,n)=(13,18),(18,13) avoid all tests (15). These are only residue-level candidates for a degenerate quotient, not actual dense matching witnesses and not evidence against the six-label conjecture. For q>=21 in odd Q, the stronger (RWQ) still holds whenever there are at least three distinct doubled-label images; the arithmetic test merely identifies which additional collapsed patterns require another argument.

### 4.4. A factor-four refinement for ordinary rectangle quotients

The factor two in general (BQ) is sharp, as section 2.6 proves. The particular ordinary rectangle quotient in odd Q admits a stronger direct estimate. This also handles the three-class progression with its repeated middle image.

**Rectangle excess estimate.** Let Q be any finite abelian group, let x,y be nonzero, and let four target occurrences have values

    z, z+x, z+y, z+x+y.

Opposite occurrences may coincide, but adjacent values differ. For arbitrary U,V subsets of Q, form the simple occupied difference graph. For every g in Q consider the four-cycle with left vertices g,g+x and right vertices g-z,g-z-y. Each left and right vertex occurs in exactly two indexed cycles. Each edge of a particular target occurrence appears in exactly one cycle; if two opposite target occurrences have equal value, the corresponding global edge is counted once for each occurrence.

Let w_g count the occupied vertices of this cycle, and ell_g its occupied edges nonisolated within the cycle. Then ell_g>=2(w_g-2): for w_g<=2 the right side is nonpositive; for w_g=3 the selected graph is a two-edge star; for w_g=4 it is the full four-cycle. Every locally nonisolated edge is globally nonisolated because its adjacent cycle edge has a different target value. Therefore

    4(|U|+|V|-|Q|) <= sum_g ell_g <= sum_occurrences m_s,        (RC)

where m_s counts global nonisolated edges of the value assigned to occurrence s. For four distinct values, the last sum counts each actual edge once. For a three-term progression the occurrence multiplicities are 1,2,1. No matching assumption on U,V is made.

**Transfer to cyclic fibers.** Suppose four distinct original labels s_0,s_1,s_2,s_3 project to those four occurrences. Use the same threshold graphs A_j,D_j as section 2.1; their surpluses sum to delta. For each fixed original label s, the isolation argument of section 2.2 bounds the total nonisolated occurrences of its projected edge by sum_C min(r_s(C),q-r_s(C)). This remains valid with repeated projected values: choose one original representative of each distinct target value, including s. A second quotient neighbor always has a different projected value, so the endpoint-disjointness proof applies unchanged. No quotient density obstruction is needed for this occurrence bound.

Apply (RC) at each threshold and charge each of the four occurrences to its own distinct original label. This yields

    4delta <= sum_(i=0..3,C) min(r_(s_i)(C),q-r_(s_i)(C))
           <= floor(q/2) sum_(i=0..3) beta_(s_i)(t).             (RBQ)

In the three-class case, the two distinct original labels over the middle target pay separately for its two occurrences. Equivalently, if that target's nonisolated count is m, it is bounded independently by either original label's cost, so 2m is bounded by the sum of those two costs. This is why the stronger coefficient survives the same-side image merger.

For four distinct images the exact protected-endpoint formula also improves to

    4delta <= sum_(i=0..3,C) M_(s_i)(C),

with T consisting of those four labels and M defined in section 2.5. With repeated images, separate representative-set bounds remain valid, but no single all-four protected-cost formula is asserted.

**Six-label consequence, including even quotients.** The exact hypothesis needed is

    X=a+b-d-e belongs to K=<Y>,  Y=c-f=-2X,

together with no opposite-side image merger among the doubled labels:

    pi(a)!=pi(d),  pi(a)!=pi(e).                              (ND)

The first hypothesis is equivalent to X having odd order: <Y>=<2X>, and X belongs to this subgroup exactly when multiplication by two is invertible on <X>. In that case q=ord(Y)=ord(X) is odd. It gives the ordinary relation pi(a)+pi(b)=pi(d)+pi(e). Choose z=pi(a), x=pi(d)-pi(a), y=pi(e)-pi(a); condition (ND) makes both adjacent steps nonzero. Taking the four original labels in (RBQ), then using c,f transport, yields

    4delta <= sum_(s in {a,b,d,e},C) min(r_s(C),q-r_s(C))
           <= floor(q/2)(h_c+h_f-I(c,f)).                     (RWQ)

The quotient Q is allowed to have even order. In particular two same-side image pairs can occupy only two classes with a nonzero order-two difference in Q; the four occurrence-labelled edges still form a genuine K_(2,2), so (RWQ) covers this case as well.

If ord(X)=q<=19 is odd, condition (ND) is automatic. Indeed, an opposite-side merger in the ordinary projected relation forces the other opposite-side merger after possibly swapping d,e. We could then write a-d=mY and b-e=nY, giving 2m+2n+1=0 modulo q. The strict 99-pair scalar certificate of section 4.3 supplies a forbidden mass-at-most-four relation. Thus **in every finite abelian G, odd ord(X)<=19 implies (RWQ)**. No parity assumption on Q or G is needed for this stronger statement.

The earlier odd-quotient formulation is a useful sufficient condition: if Q has odd order, 2pi(X)=0 forces pi(X)=0. The nondegeneracy condition holds whenever the four images occupy at least three classes. Consequently (RWQ) holds for every possible singleton-difference order through 19 in odd G, and for arbitrary order whenever Q is odd and the doubled images have at least three classes.

In the q=7 sector, ord(X)=7 therefore gives

    h_c+h_f-I(c,f) >= ceil(4delta/3).

The q=6 and q=8 sectors retain their unconditional factor-two bounds from section 4.1. Their orders are even, so X cannot belong to <Y>; the new ordinary-rectangle refinement does not assert a stronger bound there. More generally the order-2q alternative for X is outside this refinement.

Equality in the first inequality of (RBQ) forces every indexed rectangle at every threshold to have at least two occupied vertices; zero or one would make its local inequality strict. Every counted globally nonisolated occurrence must also be locally nonisolated in its assigned rectangle. Equality in the final boundary bound adds the same single-interval, half-fiber shape as section 3, for each of the four original labels. These remain necessary conditions, not sufficient constructions.

## 5. Relation to the current density bounds

The existing A4 reserved-midpoint relation theorem applied to (W5) yields

    h_a+h_b+h_d+h_e >= 6 delta

and in fact retains nonnegative overlap and hole-intersection penalties. Since the six labelled matching endpoint families are disjoint on each side,

    N+delta=|A|+|D| >= 2 sum_s (delta+h_s).

Thus every hypothetical six-label collision already satisfies

    N >= 23 delta+2(h_c+h_f).                                  (10)

This is stronger than the older A3 N>=11delta+12 reduction. Combining (9) with (10) gives, within the indicated order sectors,

    q=6 or 7: N >= 23 delta+2 ceil(2 delta/3)+2I(c,f),
    q=8:      N >= 23 delta+2 ceil(delta/2)+2I(c,f).

One should also retain any independent stronger integer lower bound on h_c,h_f. In particular both are positive by A28's anchor-hole theorem, so h_c+h_f>=2; the sharp combined displayed additive term is 2 max(2, I(c,f)+ceil(2delta/floor(q/2))).

In the ordinary rectangle sectors of section 4.4, the stronger estimate is

    N >= 23delta+2I(c,f)+2 ceil(4delta/floor(q/2)),

or, retaining the positive singleton holes,

    N >= 23delta+2 max(2, I(c,f)+ceil(4delta/floor(q/2))).

The point of the new theorem is the general fiber-boundary reduction and its equality structure, not merely this arithmetic corollary. It rules out a six-label witness whose doubled-label representations are periodic or too nearly periodic along the singleton difference, and identifies the precise remaining source of quotient failure.

## 6. Exact independent finite diagnostics

The [standard-library occupation checker](../sims/check_boundary_quotient129.py) enumerates every literal legal pair A,D in nine cyclic examples whose selected quotient target graphs are complete bipartite graphs. It independently constructs the original edges and endpoint degrees, then computes the protected-endpoint cost, exact fiber cost and cyclic boundary directly. The [full output](boundary-quotient-checks-agent129.json) covers 801,650 legal occupation pairs, including 6,624 positive-surplus pairs. Every inequality passed. The q=2 and q=3 examples attain both sides of (BQ); the general sharpness construction in Section 2.6 is analytic, not inferred from these finite tests. One 12-point example includes labels outside T and checks the protected-endpoint refinement on all 562,122 legal pairs.

Reproduce from the repository root with `python3 problems/ouyang-unbounded-avoiding-set/sims/check_boundary_quotient129.py`. This diagnostic is not a finite substitute for the general proof. The separate residue checker enumerates its complete 99-pair scalar domain; Lean execution is a separately recorded finite-certificate check.

## 7. Dependencies and scope

The new general theorem in sections 1--3 has a self-contained elementary proof. Its six-label application uses:

- `im-results/torsion-rectangle-critic.md`: doubled-pair torsion obstruction;
- `im-results/low-hole-ternary-agent16.md`, strengthened two-ended transport (T+), or its reserved-midpoint version;
- `im-results/reserved-midpoint-transport-agent4.md`: full relation inequality (R) for (10);
- `im-results/pair-block-lifting-agent92.md`: full third/fourth ternary slice summaries and fourth-slice proof;
- `im-results/order-three-compression-agent131.md`: q=6 injectivity argument;
- `im-results/joint-anchor-charges-agent28.md`: positive singleton holes.

No new source novelty clearance, full end-to-end Lean proof, independent persistent-identity review, full weight-five exclusion, or original-problem count increment is claimed here. The four finite arithmetic declarations have the separate strict kernel result recorded in section 4.3. The 99-pair residue check in section 4.3 is exhaustive only for its explicitly stated finite scalar domain. The exact general lemma can be challenged independently on arbitrary bipartite fiber graphs; its proof does not depend on numerics, solver output, or existing computations.
