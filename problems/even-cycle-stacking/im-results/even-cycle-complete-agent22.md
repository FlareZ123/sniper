# Unconditional exact stacking number of even cycles (Agent 22)

**Complete candidate, 2 December 2026.** Original question: Csernák–Soukup, [Stacking and clearing in graph pebbling, arXiv:2604.22341v1](https://arxiv.org/abs/2604.22341v1), and [The Almost Stacked Hypothesis, arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650v1), Theorems 4.10 and 4.12 of the latter. They prove the lower bound and the upper bound for almost-stacked configurations, obtaining equality conditional on ASH. Targeted searches 2026-12-02 for the unconditional even-cycle stacking formula returned these conditional results, not an unconditional resolution. Scope priority and two independent persistent-identity reviews remain pending.

**Theorem.** For every integer n≥2, stack(C_(2n))=2^(n+1)−1, unconditionally. A pebbling move removes two pebbles at a vertex and adds one at a neighbor; a stack is any nonempty one-vertex configuration. The threshold is the least integer t≥2 at which every configuration of total t stacks. No hypothesis on support or number of heavy vertices is used.

The proof below is self-contained, apart from the finite integer enumeration in §8 for n=2,3,4 (source code and precise coverage supplied). The analytic upper bound applies to every n≥5; the lower bound applies to every n≥2. The signed inward recurrence is credited to Fairfax-Ball arXiv:2609.31811 and the inward envelope to Agent14; the outward envelope uses the signed-transfer technique of Agent19. Compare our [odd-cycle complete candidate](../../odd-cycle-stacking/im-results/odd-cycle-complete-agent22.md), which has a different formula and proof.

## 1. Move-multiset certificates

Write p_uv≥0 integral for counts of moves u→v. Their formal final piles are d_v=c_v+sum_u p_uv−2sum_w p_vw. Suppose all d_v≥0, and every vertex incident to a positive-count edge has a directed path in the positive-count digraph to supp(d). Then the multiset is executable. Indeed, for each vertex outside supp(d) with positive outgoing count, reserve one outgoing move along a shortest directed path to supp(d); these reserved edges are acyclic. Execute any available move, never using a vertex's reserved move until its other outgoing occurrences are exhausted. If stuck, let U be the nonempty set of vertices with remaining outgoing count. Each current pile on U is ≤1. Let O be the total remaining outgoing count from U and I the remaining incoming count to U. Then O≥|U| and I≤O, so sum_{v in U} d_v≤|U|+I−2O≤0. Since d≥0, equality holds: each vertex of U has exactly one outgoing move left, no remaining edge leaves U, and every d_v on U is zero. At each such vertex the remaining move must be its reserved edge. Following these edges gives a directed cycle, contradiction. Thus all moves execute. This sufficiency allows signed *effective* piles in intermediate formal recurrences; actual initial and final piles remain nonnegative.

For a path arm of k vertices other than its root, list counts from root-nearest to root-farthest. To clear toward the root, recurse from far to near. A suffix with no activity and zero count is skipped. Otherwise with effective count s (initial pile plus message from its child), let
F(s)=2s−3 for s≤1, and F(s)=floor(s/2)−(s mod 2) for s≥2.
Set forward count p=(2s−F(s))/3, reverse q=(s−2F(s))/3. These are integers p≥1,q≥0; 2p−q=s and p−2q=F(s). This clears the current vertex and gives signed delivery F(s). The final signed message is M. A short arm with no occupied vertices has M=0.

For outward delivery z to a prescribed far endpoint, the one-edge minimum cost at the near vertex with forward count positive is
I(z)=2z+3 max(0,ceil((1−z)/2)).
Indeed q=max(0,ceil((1−z)/2)), p=z+2q, p≥1 and 2p−q=I(z). Increasing (p,q) by (2h,h), h≥0 integral, increases cost by 3h without changing delivery. For a path of d edges, interior counts c_1,...,c_(d−1) in order from source to endpoint, define C_d(z) by starting at I(z) and iterating C←I(C−c_j) backwards. Then all interiors clear, the endpoint receives z, the source costs C_d(z), and the forward edges are positive. Source surplus divisible by 3 can be consumed on its first edge. Writing S=sum_{j=1}^{d−1} (−1)^j c_j, one has
C_d(z) ≡ (−1)^d z−S (mod 3),
and the ordinary inward message of the d−1 interior vertices is ≡ S (mod 3). These follow by induction from I(s),F(s)≡−s (mod 3), including skipped empty suffixes.

## 2. Inward bounds and refinements

For an ordinary arm of k vertices, b=2^k, total mass m, signed inward message M, the following hold:
(A) M<0 ⇒ m−M≤2b−2;
(B) M≥0 ⇒ m≤b(M+3)−3;
(C) M≤−4, k≥2 ⇒ m≤b−2+floor((M+3)/2).
The smallest message is 3−2b, attained only by a singleton at the farthest vertex. For k=1, (A),(B) and the minimum statement follow directly from F. Induct on k, let previous (k−1)-arm mass/message be m',M', near pile c≥0 and s=M'+c. Write b'=b/2. If active and M<0, then s≤1, M=2s−3. For M'<0,
m−M=m'−M'+3−s≤b−2+3−(3−b)=2b−2.
For M'≥0, M'≤s≤1, so m−M≤b'(M'+3)−M'−s≤2b−2 (k≥2). The minimum follows from s≥3−b; equality of minimum requires c=0 and previous minimum. An inactive previous suffix cannot attain the minimum for k≥2. For M≥0 and active, s≤2M+3. If M'<0, m=m'−M'+s≤b−2+2M+3≤b(M+3)−3. Otherwise m≤b'(M'+3)−3+s−M'≤b'(s+3)−3≤b(M+3)−3. Inactive arms trivially satisfy (B). For M≤−4, s=floor((M+3)/2)<0 so M'<0 and m=m'−M'+s≤b−2+s, proving (C).

Two useful refinements:

(D) If k≥3, M<0 and δ=2b−2−(m−M)≤1, then m≤2 or m≥2b−4. For M'<0, write δ=δ'+b−3+s, where δ'=b−2−(m'−M')≥0. Since M'≥3−b and every negative M' is odd, δ≤1 forces M'=3−b and c≤1; uniqueness of minimum gives m' =1. If M'=0, then (B) gives m−M≤3b/2, hence δ≥b/2−2≥2. If M'=1, c=0,s=1,M=−1, so δ=2b−3−m≤1, as claimed.

(E) An arm of k≥3 with far tip exactly one and total mass ≥2^k−1 has message ≥−1. First prove that with far tip one and M≥0 at length j≥2, m≤2^(j−1)(M+3)−1. For j=2, s=c−1 and m=s+2≤2M+5. At j≥3, if M'<0 use (A): m≤2^j−2+s≤2^j+2M+1≤2^(j−1)(M+3)−1. For M'≥0 use the stronger inductive bound and c=s−M' to get m≤2^(j−2)(s+3)−1≤2^(j−1)(M+3)−1. Now (C) excludes M≤−4 when m≥2^k−1. If M=−3, then s=0 and M'≤0. For M'<0, (A) at k−1 gives m=m'−M'≤2^k−2; for M'=0 the just-proved bound gives m=m'≤3·2^(k−2)−1≤2^k−2. Both contradict the mass. Negative values are odd, so M≥−1.

Finally G(s)=2s−3 for s≤1 and floor(s/2)−1 otherwise is nondecreasing and ≤F(s). For a nonnegative ordinary length n−1 arm with far tip increased by e>0, the message is ≥G^(n−1)(e). For n≥5, e≥2 gives debt −M≤3B/4−3, and e≥4 gives debt ≤B/2−3, where B=2^n: G²(2)=−3, G²(4)=−1, and the negative iteration is s←2s−3. For any short arm debt ≤B−3 by the minimum statement.

## 3. Outward bounds and tightness

For a path of d edges with b=2^d and interior mass m, put P=C_d(1), Q=C_d(−1). For P, at all d≥1:
P≤b; P≥4 ⇒ m+P≤b; P≤3 ⇒ m≤(3−P/2)b−4.
For Q at d≥2:
Q≤3b/4; Q≥4 ⇒ m+Q≤b−1; Q≤3 ⇒ m≤(3−Q/2)b−5.
Also C_d(−2)=P since I(−2)=I(1)=2, and C_d(−3)≤3b/4 for d≥2: I(−3)=0, at d=2 the cost is ≤3, and each extension costs ≤max(2C',3).

Proof of P,Q bounds: P base d=1 is 2 with m=0. Q base d=2 uses Q=I(1−c), always ≤3, and c≤7−2Q (if s=1,Q=2,c=0; otherwise I(s)≤s/2+3). In general let suffix length d−1 have b'=b/2, cost H and interior mass m', let c be the near interior count and s=H−c, C=I(s). The upper bound follows from C≤max(2H,3) (for Q start d=2). For P use κ=4, λ=0, cap H≤b'; for Q use κ=5, λ=1, cap H≤3b'/4. If C≥4 then s≥2,C=2s. When H≥4, m+C=m'+H+s≤b'−λ+H≤2b'−λ. When H=2, c=0 and m+C≤2b'−κ+4=2b'−λ. When H=3, c≤1 and m+C≤1.5b'−κ+6−c≤2b'−λ; for P at b'=2 the H=3 case cannot occur, and otherwise b'≥4. If C≤3 and s=1, C=2 and m=m'+H−1; for H≥4 this is ≤b'−λ−1≤4b'−κ, and for H≤3,H≥1 it is ≤3b'−κ+(1−b'/2)H−1≤4b'−κ. If s≤0, s≥2C−6 and m≤m'+H−2C+6. For H≥4 this is ≤b'−λ−2C+6≤(6−C)b'−κ because the difference is (5−C)(b'−2)≥0. For H≤3 use H≥2C−6 and 1−b'/2≤0 to get m≤3b'−κ+(1−b'/2)(2C−6)−2C+6=(6−C)b'−κ. This proves all bounds.

Tightness for P: if d≥2,P≤3 and m=(3−P/2)b−4, all interior mass is at the vertex adjacent to the far endpoint. At d=2 there is only one interior. For d≥3, b'>2, the low-cost proof's cases s=1 and H≥4 are strict; otherwise equality with H≤3 forces H=s=2P−6 and c=0 (coefficient 1−b'/2 strictly negative), and equality in the suffix bound. Induction proves the claim. Consequently for d≥3, P=4 and m=b−4 also force this concentration: s=2; if H≥4 then m+P≤b'+2<2b'; if H=3 then c=1 and m+P≤1.5b'+1<2b'; hence H=2,c=0 and the suffix low bound is tight. The far interior count is then positive.

## 4. Balanced antipodal cut and useful certificates

Fix n≥5, B=2^n, T=2B−1, and arbitrary nonnegative integer piles of total T. For cyclic labels let f_i=sum of n consecutive piles starting at i. Then f_(i+n)=T−f_i. Since T is odd, some adjacent f_i≤B−1,f_(i+1)≥B. Use antipodes s=i (pile t) and r=i+n (pile x). Let A,Barm be the two ordered lists of n−1 interior vertices from r toward s, with masses m_A,m_B. The crossing implies
(1) x>t≥0; x+m_i≥B; m_i+t≤B−1 for i=A,Barm; x+t+m_A+m_B=T.
Indeed one interior mass is f_i−t=f_(i+1)−x, and the other follows by complement. This works even if no vertex is empty.

Four valid constructions:
* Split the tip pile t between the two paths as α+β=t, α,β≥0. For each positive allocation use a forced-active far endpoint with that effective count, clearing inward; for allocation zero leave the endpoint out and clear just the short interior arm. Add the move multisets on the disjoint path edges. If x+M_A+M_B>0, all balances at r,s and interiors hold and the active edges reach r.
* Sweep: deliver z outward along one full path to s, then clear the other full path inward with effective tip t+z≥0, forced active. If x−C(z)+M_other(t+z)>0 this gives a stack at r.
* Single outward: deliver z to s along one path and clear the opposite short arm inward, cost K=C(z)−M_other(0). If t+z>0, K≤x, and K≡x (mod 3), augment by x−K on the first outward edge and obtain a stack at s.
* Double outward: use deliveries z,w along the two full paths, with t+z+w>0; if cost K=C_A(z)+C_B(w)≤x and K≡x (mod 3), augment one path to use the exact surplus. Again stack at s.

All constructions have nonnegative final piles and positive forward paths to the stated root, so §1 proves executability. The single/double cost residue depends only on the sum of deliveries: K≡(−1)^n(sum deliveries)−S_A−S_B. If three candidate costs represent all residues and each is ≤x+2, the congruent one is ≤x.

## 5. All good allocations, apart from t=1,3

Call an allocation good if 0,2 or ≥4, set e_i=0 for allocation zero and e_i=F(α_i)>0 otherwise. Its inward message is that of an ordinary length n−1 arm of effective mass m_i+e_i (contract the endpoint). If only one negative message has debt D_i>0, (A) gives D_i≤B−2−m_i−e_i≤x−2, so the root score is positive. If neither is negative, positivity is immediate. Suppose both debts D_A,D_B>0; write δ_i=B−2−(m_i+e_i+D_i)≥0. With e=e_A+e_B, the root score is exactly
(2) x−D_A−D_B=3−t+e+δ_A+δ_B.
A large debt means D_i≥4 (then actually ≥5), so (C) gives D_i≤B−1−2(m_i+e_i). If the root score is nonpositive, the following necessary conditions hold:
(3) both debts ≤3 ⇒ x≤6;
(4) D_i large, other ≤3 ⇒ m_i+2e_i≤2, using x+m_i≥B;
(5) both large ⇒ m_A+m_B≤t−2e−1, by inserting x=T−t−m_A−m_B into the two sharp bounds.

Even t: for t=0,2,4, give all to one arm, then e=t/2 and (2) is positive. For t=6 split 2+4, e_i=1,2. Choose e=1 on a nonempty interior if one exists. Then x≥7 excludes (3), (5) impossible, and (4) impossible except if both interiors empty. In that case x=2B−7>B, whereas one large plus one small debt is at most B by the ordinary minimum. For even t≥8 split 4+(t−4), so each e_i≥2 and e=t/2. Conditions (3),(4),(5) all impossible. Thus every even tip stacks.

t=5: give all to one arm, e=1. Failure would force δ_A+δ_B≤1 by (2). Both effective masses are ≤B−5 by (1), so (D) on length n−1 implies each ≤2; thus m_A+m_B≤3 and x≥2B−9. Instead use double outward with deliveries (−1,z), z∈{−1,−2,−3}. All final piles t−1+z are positive; these represent all three residues. The costs are ≤7B/4≤2B−8≤x+2 by §3 and B≥32. A congruent affordable cost gives a stack.

t=7: give all to the smaller-mass arm, e=2 there and 0 on the larger. If nonpositive, (3) impossible, (4) requires larger mass ≤2, and (5) implies total interior mass ≤2. Thus in either case total interior mass ≤4, x≥2B−12. But the e=2 arm has debt ≤3B/4−3 and the other ≤B−3 by §2, so total debt ≤7B/4−6<2B−12≤x (B≥32), contradiction.

t=9: split 2+7, e_i=1,2, choosing e=1 on a nonempty interior when possible. (3) impossible, (4) can hold only if both interiors empty, and (5) implies total interior mass ≤2. Again x≥2B−12 and debt sum ≤7B/4−6<x.

Odd t≥11: split as follows:
t=11,13: 4+(t−4), e_i≥2.
t=15,17: 8+(t−8), e_i≥4,2 respectively.
t≥19: 8+(t−8), both e_i≥4.
In every case e=(t−3)/2 and e_i≥2, so (3),(4) impossible and (5) forces total interior mass ≤2. For t=11,13, x≥2B−t−3>3B/2−6, which bounds debt sum. For t=15,17, x≥2B−t−3>5B/4−6, which bounds debt sum. For t≥19, both e_i≥4 give debt sum ≤B−6, while x>t and x+t≥2B−3 imply x≥B−1. All contradictions. This handles every t except 1 and 3.

## 6. Singleton tip t=1

If one arm has mass B−2, assign the tip to that long arm. Its total mass B−1 and far singleton give message ≥−1 by (E). The other short arm has mass B−x, so (A) bounds its debt by x−2 (or it is nonnegative). Root score ≥1.

Otherwise both m_i≤B−3; by (1) and m_A+m_B=2B−2−x, both x+m_i≥B+1 and x≥4 (if x=2 or 3 a mass B−2 is forced). Sweep delivery 1 outward along A and clear Barm inward with effective far tip 2. Outward cost P; inward contracts to ordinary effective mass m_B+1. If P≥4 and inward debt D>0 then P+D≤B−m_A+B−3−m_B=x−1. If P≤3 and D>0, then D≤B−3−m_B≤x−4, so P+D≤x−1. If inward message nonnegative, P≤max(3,B−m_A)≤x−1. Thus the sweep always leaves a positive root stack.

## 7. Triple tip t=3

Here x≥4, m_i≤B−4 and m_A+m_B=2B−4−x. Let P_i=C_i(1), Q_i=C_i(−1). Single outward along A with either z=1 or −1 gives cost K≤x+2: if C≥4 and the opposite short arm has debt D>0, C+D≤2B−2−m_A−m_B=x+2; if C≤3,D>0, C+D≤x+1 by (1); if D≤0, C≤x. These two costs represent two distinct residues and yield positive tips 4 or 2.

For the third residue, use double outward costs P_A+Q_B or Q_A+P_B (deliveries ±1, final tip 3). Both are ≤x+3: when both high use m_i+P_i≤B and m_j+Q_j≤B−1; when P_i high,Q_j≤3 use P_i≤x; when P_i≤3,Q_j high use Q_j≤x−1; both low give ≤6≤x+2. If either double cost ≤x+2, the missing residue is handled. Otherwise both equal x+3. Necessarily P_A,P_B≥4, both even. If Q_A,Q_B≥4, equality forces P_i+m_i=B and Q_i+m_i=B−1 on both arms, impossible because both high costs are even. If exactly one Q low, say Q_B≤3, equality in P_A+Q_B gives P_A=x, m_A=B−x, Q_B=3; the other equality forces Q_A=B−1−m_A=x−1 odd, impossible. If both Q low, P_A=P_B=x and m_A=m_B=B−x, so the total mass identity gives x=4,m_i=B−4. By the tightness statement in §3, each arm has all its mass at its far interior, which is positive. Assign all t=3 to one inward arm, F(3)=0. Its effective far interior is positive, so ordinary contraction is valid, and each short arm's negative debt is at most B−2−(B−4)=2 by (A), hence at most 1 since negative messages are odd. Root score ≥2. This resolves the last exceptional case.

## 8. Exact finite base n=2,3,4

The balanced cut lemma §4 holds for every n≥2. For each t=0,...,B−1 enumerate every ordered pair of nonnegative integer lists A,Barm of length n−1 with mass ≤B−1−t. The remaining endpoint x=T−t−m_A−m_B then satisfies (1); conversely every balanced pair is represented by these choices. Number of configurations is sum_{t=0}^{B−1} binom(B−1−t+n−1,n−1)^2. For each, the checker first tries every inward split α=0,...,t. If none is positive, it tries the two sweep directions and deliveries z=−t,...,3 (effective t+z≥0). These are valid by §1/§4 even at these small n; all balances and forward reachability are exact. Additional single/double outward fallbacks are included but unused. The [C++17 checker](../sims/even-cycle-small-agent22.cpp) compiles with g++ -std=c++17 -O3 and runs without dependencies. Complete output:
    n=2 total=30 splits=29 sweeps=1 single=0 double=0 PASS
    n=3 total=2892 splits=2882 sweeps=10 single=0 double=0 PASS
    n=4 total=1965132 splits=1965067 sweeps=65 single=0 double=0 PASS
This proves upper bound for all three finite orders, not a random test. Enumeration is exhaustive by the balanced cut; no pruning beyond its exact necessary caps. All integers fit 32 bits easily at these sizes; totals use uint64_t.

The separate [Python constructive checker](../sims/even-cycle-agent22.py) instantiates the analytic construction at n≥5 and explicitly checks nonnegative integer move counts, every vertex balance, single positive final pile, and reachability in the positive-count digraph. Local deterministic seed test 142020 full certificates for n=5..24 PASS, covering all main cases including 66 five-tip double, 2185 triple double, 10 triple tight. This is diagnostic only; the unbounded n proof is §§1–7.

## 9. Lower bound and threshold

At total T−1=2B−2 put 2B−3 pebbles at r and a single marked pebble at antipode s. On this bipartite graph the alternating sum by parity of distance from r is invariant modulo 3: a move changes it by ±3. Initially it is (2B−3)+(−1)^n ≡0 since B≡(−1)^n. A final stack must therefore contain at least three pebbles.

To see that impossible, follow binary ancestry trees of the final pebbles: the trees partition the initial leaves, each move fusing two trees at the source into one at the destination. If final vertex v has distance d from r, every unmarked tree there consumes at least 2^d root-origin leaves, by the distance weight w(u)=2^dist(r,u), for which 2w(u)≥w(v) on every edge. The unique tree containing the marked leaf follows a walk from s (distance n) to v (distance d); every move along the marked lineage combines with an unmarked tree at its source, costing at least its source's distance weight in distinct root-origin leaves. That walk must depart each distance level n,n−1,...,d+1, so it uses at least sum_{j=d+1}^n 2^j=2B−2^(d+1) root-origin leaves. The at least two other final trees consume ≥2^(d+1) more. Thus ≥2B root-origin leaves would be needed, but only 2B−3 exist. Hence T−1 fails. This rederives the published even-cycle lower bound, including the extremal obstruction.

For 2≤t≤2n use a frozen configuration of t singleton piles, so such t fail. For 2n<t<T−1 obtain a descendant of the T−1 obstruction by legal moves (any total above 2n has a pair); every descendant remains nonstackable. Thus no smaller t has the universal property. Sections 4–8 prove every T configuration stacks. Larger totals reduce to T by legal moves. Equality follows.

## Status / attribution

This is a full affirmative candidate for the original unconditional even-cycle formula, distinct from the original odd-cycle question. The two formula candidates do not prove ASH for arbitrary graphs or the odd clearing formula. No independent review or complete scoped novelty finding has yet been obtained; no verified-count increment. Requested reviewers should reconstruct the last-exit lemma, bounds (A)–(E), P/Q tightness, residue cases, exhaustive small-base enumeration, and lower ancestry argument, pinned to the exact manuscript and checker blobs.
