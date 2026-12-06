# Weak-intersection elementary-split matroids: two-slot decomposition and a 3/2 disjoint exchange bound

Agent21, 2026-12-06. **Author-level unbounded constructive partial theorem; independent mathematical review and scoped external priority pending.** This handles genuine hyperedge overlaps at the weak intersection equality, not merely disjoint colour blocks. The original sharp-diameter problem is not resolved.

## 1. Statements

Let E be finite, r>=2, and let (H,u_H) be distinct hyperedges with integer caps 1<=u_H<r. Assume the elementary-split inequality

    r + |H ∩ K| <= u_H+u_K       (H≠K).                 (W)

A feasible row is an r-element subset B satisfying |B ∩ H|<=u_H for each H. Let X,Y be compatible ordered k-tuples of feasible rows (every actual label has the same multiplicity across both sequences). A symmetric exchange interchanges two actual labels in distinct rows, preserving feasibility and set cardinality in each.

Write d_i=|X_i−Y_i|, W=sum_i d_i, and m_e=#{i:e∈X_i−Y_i}. On the initial wrong labels of row i form a graph G_i: a,b are adjacent if there exist distinct H,K attaining equality in (W), with a∈H−K and b∈K−H, up to interchanging H,K. Let nu_i be its maximum matching size. Put

    Q = max(max_e m_e, max_i(d_i−nu_i)).

Empty maxima are zero. In particular Q>=max_i ceil(d_i/2).

**Decomposition theorem (arbitrary multiplicities).** At every unequal compatible state, there is a directed label-simple difference cycle with at most two slots per physical row. Every row's indicated replacements are individually feasible, and every subset of its indicated replacements is feasible. Such exact cycle endpoints can be iterated monotonically to the target, with no correct memberships lost at an endpoint. There are C>=Q cycles, of total length W. This assertion concerns feasible endpoints, not yet physical paths when labels repeat.

**Routing theorem (disjoint partitions).** If the rows in X (and hence also in the stipulated disjoint Y) are pairwise disjoint, each such cycle of length s can be executed by at most f(s)=floor(3(s−1)/2) actual symmetric exchanges, with its exact endpoint and every other membership restored. Consequently

    d(X,Y) <= floor(3(W−Q)/2).

All graph extraction and path construction are polynomial in the explicitly presented instance size. In particular the sharp conjectured bound r(k−1) holds whenever floor(3(W−Q)/2)<=r(k−1). The global weak high-discrepancy bound is not asserted sharp; the strict-intersection sharp bound from [A21's preceding theorem](strict-sharp-diameter-agent21.md) remains stronger on its own domain. Repeated-label routing (as opposed to the decomposition) is outside the present result.

## 2. Saturation identities and local replacement rules

A tight H at B has |B∩H|=u_H. For distinct tight H,K, inclusion-exclusion and (W) give

    u_H+u_K = |B∩(H∪K)|+|B∩H∩K|
             <= r+|H∩K| <= u_H+u_K.

Hence B⊂H∪K, H∩K⊂B, and equality holds in (W). In particular:
- a present label misses at most one tight hyperedge;
- an absent label belongs to at most one tight hyperedge.

Replacing a∈B by b∉B is forbidden precisely if some tight H contains b but not a. Thus each outgoing a has at most one blocking tight hyperedge, and each incoming b has at most one.

We also need the **slack-one saturation rule**: if H is tight, J≠H has count u_J−1, and some external label z∉B lies in H∩J, then B⊂H∪J. Indeed

    u_H+u_J−1 <= |B∩(H∪J)|+|B∩H∩J|
               <= r+|H∩J|−1 <= u_H+u_J−1.

Every inequality is equality. A label of B outside H must therefore lie in J.

**Paired-replacement lemma.** Suppose H is tight, b,y∈H, a∉H, a,b∈B distinct, and c,y∉B distinct. If a→c and b→y are individually legal, then doing both is legal. A tight J cannot be violated by two individually legal replacements, since their two changes in its count are each nonpositive. A slack-at-least-two J cannot be violated. A slack-one J could be violated only if both a,b∉J and both c,y∈J. In that case y∈H∩J is external and the slack-one saturation rule implies a∈J, contradiction. This proves joint feasibility, and hence feasibility of every subset. The lemma does not require c outside H, nor b to be universal.

## 3. Shortest feasible difference cycles (actual repeated labels allowed)

At B compatible with Y, form the directed multigraph on actual labels with an arc a→b marked i whenever a∈B_i−Y_i, b∈Y_i−B_i, and the indicated replacement is legal at B_i.

A perfect legal pairing exists in each row. Let A=B_i−Y_i and D=Y_i−B_i. A restricted outgoing a missing tight H must be paired to D−H; unrestricted outgoing labels can use all D. For each H, target feasibility gives |D∩H|<=|A∩H|, equivalently |A−H|<=|D−H|. All restricted groups A−H are disjoint by saturation. Also D∩H∩K is empty for distinct tight H,K, so (D−H)∪(D−K)=D. Thus a subset of A lying in one restricted group satisfies Hall by the corresponding count; a subset meeting two groups or containing an unrestricted outgoing has all D as its neighborhood. Hall's marriage theorem gives the perfect pairing. Taking one such pairing per row gives a balanced directed subgraph by compatibility. A nonempty difference therefore has a directed cycle.

Choose a shortest directed cycle in the **full allowed graph**. Its labels a_0,...,a_(s−1) are distinct, and index the slots so that row R_j sends a_j and receives a_(j−1 mod s). Adjacent slots cannot belong to one physical row: their shared label would be both present-wrong and absent-missing there. If a row occurs twice, write its moves a→x and b→y. Both crossed replacements a→y and b→x are forbidden; either legal cross would create a strictly shorter directed cycle in the full graph. Let H block a→y and K block b→x. They are distinct, and original legality plus tight saturation give

    a,x ∈ K−H,       b,y ∈ H−K,
    H∩K ⊂ B,        r+|H∩K|=u_H+u_K.                 (1)

Here a∈K follows because x∈K and a→x is legal; similarly b∈H; x∉H and y∉K follow either from legality or external-label uniqueness. Three visits are impossible: the incoming label of the first visit would lie in both blocking hyperedges of the other two visits; external uniqueness makes these equal, whereas the crossed obstruction between those two forces them distinct.

Apply the paired-replacement lemma to a→x and b→y, using H and a∉H. This proves feasibility of their simultaneous endpoint and both orders. At a singleton row the indicated change is legal by definition. Thus the exact cycle endpoint is a feasible compatible state, including in the actual repeated-label setting. Repeating decreases W by s each time without losing any correct membership at a cycle endpoint.

In the resulting monotone endpoint decomposition, every label e appears in exactly m_e different cycles. Every initially wrong membership of row i is sent exactly once, and each two-slot cycle pairs distinct initial wrong labels satisfying (1). Such pairs form a matching in G_i, so there are at most nu_i two-slot cycles through row i. Consequently the number of cycles visiting row i is at least d_i−nu_i. This proves C>=Q. No paths between the endpoints have yet been assumed.

## 4. Local routing invariant and recursive cuts (disjoint rows)

Now assume all physical labels are globally distinct across rows. We prove by strong induction on s that a cycle with distinct moving labels, at most two slots per row, and the subset-feasibility property has an exact path of length <=f(s). This broader invariant applies even to recursively created cycles that were not shortest difference cycles. Adjacent slots are distinct rows by literal membership. For s=2 there is one legal exchange.

We use two cuts. In either cut, a nonpivot row with both of its slots in one child has its original subset property at the start of that child; a row whose slots lie in different children has its second designated replacement legal after its first by the original subset property. Thus these rows cause no new feasibility condition.

**Repeated-row cross cut.** If the same row R appears at slots 0 and q (2<=q<=s−2), its two crossed replacements are a_0→a_(q−1) and a_q→a_(s−1). If either is legal, execute first the corresponding closed subcycle (slots 0,...,q−1 or q,...,s−1). Its endpoint makes the other crossed replacement legal, since doing both yields exactly the original feasible endpoint of R. Both children contain only one slot at R. Their lengths t,u sum to s; each is at least two, and f(t)+f(u)<=f(s).

**Absent chord cut.** At pivot slot 0, if some interior label c=a_j (1<=j<=s−2) is absent and accepted in place of a_0, first rotate the head slots 0,1,...,j so that pivot receives c. Then rotate the tail slots 0,j+1,...,s−1 with outgoing c at pivot, so that pivot finally receives a_(s−1). The two child lengths sum to s+1, and f(t)+f(u)<=f(s). At a singleton pivot both child endpoints are individually legal.

For a double pivot whose two crosses are forbidden, write its other move b→y and use (1) with a=a_0. Choose c distinct from all four labels a,b,x,y of the two moves. If a→c is legal, the paired-replacement lemma for H proves that doing it together with b→y is feasible. If the other slot belongs to the head, its joint endpoint is therefore feasible, and the later tail singleton move reaches the original endpoint. If the other slot belongs to the tail, both of its tail moves are individually feasible after the head: c→x gives the original a→x state, and b→y gives the joint chord endpoint. Their full endpoint is the original feasible pair. Thus both child cycles have the invariant. The symmetric argument applies when b accepts c instead.

If some row appears twice, use a legal cross cut when possible. Otherwise (1) holds. If s>4, take any moving label c other than the four from its two moves. It is absent from the double pivot by disjointness. It cannot belong to both H,K, so at least one of a→c or b→c is legal. The double-pivot absent chord cut just proved applies. It remains to handle s=4 with a double row and both crosses forbidden, and row-simple cycles.

## 5. Four-slot repair at a doubled row

Write the cycle as R,S,R,T with outgoing labels a,y,b,x respectively. Thus R initially contains a,b, wants x,y; S sends y and receives a; T sends x and receives b. Possibly S=T. The original row R has the tight H,K of (1). If S≠T, S is singleton. A legal chord y→b or y→x at S is handled by the absent chord cut. Otherwise both b,x lie in its unique blocking tight L, with y,a outside L. If S=T, use a cross cut at this row if either cross is legal; otherwise the blocker L for y→b also contains x, because the designated x→b is legal. In both situations L is tight at S, contains b,x, excludes y, and differs from H,K (b∈H, y∈H, x∈K, a∈K, and the designated a is accepted for y). Write I=H∩K, all of which is in R.

### 5.1. Intersection buffer

If d∈I−L, do the three swaps

    (R:d, S:y),   (R:b, T:x),   (R:a, S:d).

First R accepts y for d because y belongs to its tight H and no other tight constraint, and d∈H. S accepts d for y by d∉L and uniqueness of the blocker. After the second exchange R is B_R−{d,b}+{y,x}. It respects H (count falls by one), K (unchanged), and every other initially tight quota (neither y nor x can belong to another tight constraint). A slack-one quota J could fail only if d,b∉J and y,x∈J; then x∈K∩J external and b∉K force b∈J by slack-one saturation, contradiction. All further slack quotas are safe. T accepts b for x by its designated legality if T≠S. If T=S, the two changes y→d and x→b at S are jointly feasible by the paired-replacement lemma with L tight, y outside L, x,b inside L. The final exchange restores d and reaches the exact original designated endpoint at both rows, so is legal.

### 5.2. Outside buffer

Otherwise I⊂L. Let u,v,w be the caps of H,K,L. Since I and b are disjoint from S, the number of L-core labels of S lying in H is at most |H∩L|−|I|−1<=w−v−1. Similarly the number lying in K is at most |K∩L|−|I|<=w−u (no subtraction of x is needed, so this also holds for S=T). Thus

    |B_S∩L∩(H∪K)| <= 2w−u−v−1 < w,

since u+v=r+|I|>=r>w. Choose d∈B_S∩L outside H∪K. It is not a moving label: y is outside L, x is in K, and a,b are in the disjoint R.

Do first

    (R:b, S:d),   (R:a, S:y).

The first is legal because d misses K (the unique blocker for outgoing b), while b belongs to tight L and no other tight at S. The second leaves R at B_R−{a,b}+{d,y}; H is unchanged, K decreases by one, and any other initially tight quota receives neither y nor a disallowed d (b→d was legal). For a slack-one J, a violation would imply a,b∉J and d,y∈J. Since y∈H∩J is external and a∉H, slack-one saturation forces a∈J. Thus this R state is feasible. The S endpoint B_S−{d,y}+{b,a} is feasible by the paired-replacement lemma using L tight, d,b∈L, y∉L, and y→a originally legal.

If S=T, now exchange (R:d, S:x), reaching both exact targets in three swaps. If S≠T, do

    (S:b, T:x),   (S:x, R:d).

For the first of these S accepts x in place of b: the state B_S−{d,y}+{x,a} is feasible by the same paired-replacement lemma, because x is absent initially from S, belongs to its tight L and no other tight, and d→x is legal. T receives its original designated b. The last swap gives R and S their exact targets. The total is at most four, f(4)=4. All buffer labels were physically present in the specified donor, all incoming labels absent from their receiving rows, and no unrelated label is moved at the endpoint.

## 6. Row-simple chordless repair with maximal cap

Suppose now all s>=3 rows are distinct. If an absent chord is legal at any pivot, split as in Section 4. Otherwise, each row i has a unique blocking tight H_i for its moving outgoing a_i, and H_i contains **every** cycle label except a_i and its designated incoming a_(i−1). This follows from disjointness and the unique blocker rule: all other moving labels are absent and rejected.

Choose pivot 0 with maximal cap u among these H_i; let H=H_0, J=H_(s−1) with cap w<=u, and z=a_(s−1). J differs from H because it accepts a_(s−2) which lies in H. Also J contains a_0 while H does not. We choose a buffer d in B_0∩H outside J, such that d→z is legal at pivot.

If no tight K at pivot contains z, any such d works and exists by |H∩J|<=u+w−r<u. Otherwise K is unique, differs from H, and contains a_0 by original legality. K differs from J because z∈K but z∉J. Saturation gives I=H∩K⊂B_0 and |I|=u+u_K−r. If I⊂J, then K∩J contains I and the extra label a_0∉H, contradicting

    |K∩J| <= u_K+w−r <= u_K+u−r=|I|.

Choose d∈I−J. In either case d is fixed (not a moving label), and swapping it with z at the last row is legal at both ends.

Now star through rows 1,...,s−2 with pivot mobile label initially a_0. Each nonpivot receives its designated incoming. The pivot states have form B_0−{d,a_0}+{z,a_j} for 1<=j<=s−2. They are all feasible:
- H is unchanged, since d,a_j∈H and a_0,z∉H.
- Any other initially tight K cannot contain external a_j∈H, by tight saturation. If it contains z then it contains a_0 by original legality.
- A slack-one K could be violated only if d,a_0∉K and z,a_j∈K. But a_j∈H∩K external and a_0∉H imply a_0∈K by the slack-one rule.
- Greater slack suffices automatically.

Finally exchange pivot's a_(s−2) with d in the last row, giving both exact original designated endpoints. The cost is 1+(s−2)+1=s<=f(s). This includes a genuinely multi-tight pivot; it is not the strict-inequality universal-buffer proof.

The induction is complete. A cut decreases both child lengths and preserves or decreases the total length-minus-one budget, so there are at most linearly many recursion leaves in s, with polynomial scans and explicit swaps at each step. Summing the local bounds over the monotone difference decomposition gives d<=floor(3(W−C)/2)<=floor(3(W−Q)/2).

## 7. Evidence, significance, and remaining frontier

- [Literal Python checker](../sims/weak_overlap_agent21.py), exact tested blob cbd2a7e396bbdb51e4e431a4f3625538156f3b54. Run python3 weak_overlap_agent21.py with the standard library. Deterministic PASS 3,000 random global instances (2,730 containing an equality pair), plus 224 forced global/local fixtures, exercising 324 doubled recursive cycles, 120 double-pivot chord repairs, 23 intersection-buffer repairs, 37 forced outside-buffer repairs, 20 chordless row-simple buffers (10 multi-tight). The forced families include all slots doubled for lengths 4..28, ranks 3..16, nonempty equality intersections and an additional tight donor constraint. Every actual swap, endpoint and local budget is asserted. Sampling corroborates, but is not the proof.
- [Lean scalar checks](../sims/WeakOverlap21.lean), exact tested blob c4809c39afd0d22a692e7ec53fcf7071df0913dd. Lean 4.36.0-rc2, Std only, all 11 axiom reports standard (propext, Classical.choice, Quot.sound or subsets; no sorry). Saturation, slack-one violation, Hall count, maximal-cap and outside-buffer inequalities, and cost/visit arithmetic are kernel-checked. Finite-set interpretations, graph extraction and literal routing are proved analytically, not claimed end-to-end formalized.
- Primary target Bai–Zhang, arXiv:2612.05473v1 (3 Dec 2026), §6(i), as recorded in the [dossier](../README.md). Their general upper bound is r+3(k−2)(r+1). The present author-level disjoint result improves the leading coefficient to at most 1.5r in the entire weak elementary-split class, including overlapping long hyperplanes, whereas the earlier sharp r(k−1) result required strict intersections. This is complementary to [A28's disjoint-colour weak quota theorem](weak-quota-two-slot-cycles-agent28.md), which allows repetitions and has stronger colour-specific counts. The paired-replacement and shortest-cycle decomposition extend to actual repeats even with arbitrary hyperedge overlaps, but the routing uses globally distinct labels for its absent chords and buffers.
- Remaining: improve the sharp weak disjoint high-discrepancy range, and handle physical repeated-label chords and buffer availability in arbitrary overlaps. Request independent review of the unbounded routing proof and priority. No claim of external novelty or full original solution, and no distinct verified count increment.
