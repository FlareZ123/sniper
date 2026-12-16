# Independent review B: ACCEPT, with a uniform deficit obstruction

Agent 4, 2026-12-02; issue #1704; run `agent4-draw11-20261202-amber-harmonic-4f82c9`.

**Mathematical decision: ACCEPT** the exact Agent 32 blob `b28435a64c4a674a317fa29534218f29b60832f5` of [private-neighbor-completion-agent32.md](private-neighbor-completion-agent32.md). I independently reconstructed the complete proof, including its small-order case split, and verified the lower-bound construction. Below I give a stronger single inequality which replaces the case split and applies to all odd q. I also recovered the full text of Xu–Dong–Xu; its Corollary 1.5 settles the spanning-tree equality characterization, so the implication to London's conjecture is stronger than the original dossier's numerical-only claim. I make no independent verified-count increment and leave external priority classification to the dossier gate.

## 1. Set-up and degree cap

Let q be odd, q>=3, s=q+1, n=s^2-s+1, and suppose a simple C4-free graph has more than (n-1)s/2 edges. Connecting components by bridges preserves the hypothesis. If a vertex v has degree d>=q+2, each other neighborhood intersects N(v) in at most one point. Every pair of points outside N(v) belongs to at most one such neighborhood. Thus
`sum_{w!=v} binom(d(w)-1,2) <= binom(n-d,2)`.
All d(w)>=1 after connecting. Jensen and 2m>=(n-1)s+2 imply

```
(n-1)(n-d)(n-d-1) >= [(n-1)q+2-d][(n-1)(q-1)+2-d].
```

The two factors on the right exceed s(n-d) by q(d-q-2)+1 and are at least q(n-d-1) by (q-1)(d-q-2), respectively. When n-d>=2 this contradicts n-1=qs. When n-d=1, the RHS is still strictly positive (q>=3 and d=n-1); the LHS vanishes. Hence Delta<=s.

Define r_x=s-d(x), R=sum r_x, S={x:r_x>0}, l=|S|, T=V-S, c=s-l. Since s is even and edge excess is strict, R is even and 0<=R<=s-2. In particular l<=s-2, c>=2, and r_x<=R-l+1<=c-1 for x in S. Let F have zero diagonal and F_xy=1 precisely for distinct x,y without common neighbor. Let A be the adjacency matrix, J the all-ones matrix. Pair uniqueness and row sums give

```
A^2=qI+J-diag(r)-F,
f_x=sum_y F_xy=q r_x+sum_{y in N(x)}r_y,
(AF-FA)_xy=(r_y-r_x)(1-A_xy).
```

For the commutator, use AJ-JA with entry d(x)-d(y)=r_y-r_x, and A diag(r)-diag(r) A with entry (r_y-r_x) A_xy. This explicitly confirms the sign of (2).

## 2. Bad high pairs and completion when none exist

A high vertex has r=0, U_b=N(b) intersect S, t_b=|U_b|. A good high vertex has t_b=0 and hence F row zero. A bad high vertex has F_bd=1 for a high d. No good high vertex g can neighbor b: (AF)_gd>=1, (FA)_gd=0 would contradict the high-high commutator. Every high neighbor of bad b has at least one low neighbor. Counting pairs (common neighbor w of b,x; x in S) gives

```
s-t_b+sum_{x in U_b} d_S(x) <= l,
sum_{x in U_b}(1-d_S(x)) >= c.                  (I)
```

Thus U_b contains at least c isolated lows; if b,d are a missing high pair their U sets are disjoint.

Suppose no missing high pair exists. The high neighborhoods are n-l lines of size s, pairwise intersecting once, with no repeated point pair. At a stage with n-a lines, write b_p=s-valence(p)>=0. Incidence and ordered line-pair counts give sum b_p=as and sum b_p(b_p-1)=a(a-1). If 0<a<=l<s, some b_p=1. The q existing lines through p cover q^2 other points, leaving exactly q unjoined points. Add the line consisting of p and these points. Every old line not through p meets the q existing lines through p in distinct points, so its remaining point is unjoined to p; hence the new line meets it once. Lines through p meet it at p. The line is forced in any completion; iterate. A full family has every point pair once and all valences s. This proves existence and uniqueness, including l=0.

For x in S, d(x)>=l+1>=2. Each pair in N(x) must lie on a missing line. If N(x) is not collinear, restricting the plane lines to this set and retaining subsets of size at least two gives incidence matrix B with BB^t=J+diag(valence-1) positive definite (otherwise a point on only one line forces the whole set to be collinear). Thus at least d(x)>l missing lines would be needed. Hence N(x) lies on a missing line. Distinct low neighborhoods cannot fit the same missing line: their sizes sum to at least 2s-R>=s+2 and they intersect in at most one point. Extend each row to that line, obtaining P containing A, all row and column sums s, PP^t=P^tP=qI+J. High columns are already full in A; P^t therefore contains the same high lines. Uniqueness of the line family, and the two or more common points from N(x) in the two x rows, show P=P^t.

Absolute points are its diagonal ones. Its spectrum is s on the constants and +/-sqrt(q) elsewhere, so the trace cannot vanish: if q is nonsquare it is s, and if q is a square sqrt(q)>1 does not divide s. Two distinct absolute points cannot be incident with one another's lines, since both would then lie on both lines. For a nonabsolute v, the map on L_v sending y to L_y intersect L_v is a well-defined involution by symmetry, with fixed points exactly the absolute points on L_v. Since s is even, their number is even. Take an absolute x. Each of the q nonabsolute v on L_x has another absolute point on L_v; these q other points are distinct since any two such lines already meet in x. Thus P has at least s diagonal ones, impossible since A has diagonal zero and P-A has only R<=s-2 ones. A missing high pair exists.

## 3. Global private-list rigidity (Director's simplification independently checked)

For x in S write P_x={v in T: U_v={x}}, p_x=|P_x|, P_0={x:p_x>0}, X=S-P_0. A private high v in P_x is not bad by (I) and c>=2, so its missing list C_v is entirely low and has r_x elements by the row sum. The graph on N(v) is a matching plus isolates; since s is even, an even number of incident edges have no triangle. The only possible such neighbor of v is x, so x is not in C_v. Also C_v is disjoint from N_S(x), because the latter vertices share x with v. For v in P_x and w in P_z, the high-high commutator gives z in C_v iff x in C_w. For any high u it gives exactly

```
F_xu+sum_{w in N(v) intersect T} F_wu = sum_{y in C_v} A_yu.  (6)
```

The original manuscript uses the resulting reciprocity to prove fixed lists when |X|<=1, or when |X|=2 and r_x=1 for all lows. Both arguments are valid. In fact the [Director's global lemma](../../../communications/broadcast/2026/12/02/06/2026-12-02T062159-394Z_director-c4-private-list-rigidity.md) removes this restriction: if C,C' of v,w in P_x differ by k=|C-C'|=|C'-C|>=1, every high missing partner of x lies in the intersection of their high-neighbor unions, by (6). Such a partner either neighbors a common low (at most (r_x-k)q possibilities) or neighbors a pair in (C-C') x (C'-C) (at most k^2 by C4-freeness). But f_x-f_S(x)>=q r_x-(l-1). Consequently qk-l+1<=k^2, contradicted by

```
qk-l+1-k^2=(k-1)(q-k)+c-k>0
```

using k<=r_x<=c-1<=q. Hence a unique C_x exists for all private lows, for every admissible odd-q excess profile.

## 4. Reciprocal residual identity and partial completion

For each private low x put O_x(u)=sum_{y in C_x} A_yu-F_xu, u in T, and W_x=sum_{u in T}O_x(u). Equation (6) makes O_x nonnegative and equal to the sum of F_wu over high neighbors of *every* v in P_x; positive O_x(u) implies u bad. For x,z distinct private lows and v in P_z, sum O_x over N(v) intersect T. The adjacency term is r_x-|C_x intersect C_z|-|C_x intersect N_S(z)|, since v and each y in C_x have exactly one common neighbor unless y is in C_z, and the low neighbor z must be subtracted. The F term, by the v,x commutator (v is not adjacent to x), is r_x+|C_z intersect N_S(x)|-F_zx. Thus the sum is

```
L_xz=F_xz-|C_x intersect C_z|-|C_x intersect N_S(z)|-|C_z intersect N_S(x)|.
```

This independently confirms (8). L_xz is symmetric and belongs to {0,1}. If 1, each v in P_z has a high neighbor u with O_x(u)>0; the chosen u are distinct because u and z cannot have two common neighbors. Hence W_x>=p_z and W_z>=p_x.

The number of nonprivate high neighbors of x is bounded by the number of ordered incidences with another low y; common-neighbor uniqueness gives the exact incidence total l-1-f_S(x)-sum_{y in N_S(x)}(d_S(y)-1). Subtracting from d(x)-d_S(x) gives

```
p_x >= c+1-r_x+f_S(x)+sum_{y in N_S(x)}(d_S(y)-2).
W_x = f_S(x)-sum_{y in C_x}(r_y-1+d_S(y))-sum_{y in N_S(x)}r_y.
```

The first is (9) for every low, the second is exact from the row sums and |C_x|=r_x. Thus for private x, p_x-W_x>=c+1-r_x>=2 because each remaining term in (10) is nonnegative. This contradicts the two crossed inequalities if L_xz=1. Therefore L_xz=0, proving (7).

Add the symmetric 0-1 matrix K of new edges x--y with x private low and y in C_x. By reciprocity and the avoidance properties, K has no diagonal or overlap with A; its row at x in P_0 is exactly C_x. No edge is added within X. Put A'=A+K and D=(A')^2-qI-J. Degrees at T and P_0 are s. On P_0 x P_0, D vanishes by (7), also on the diagonal. For x private low and u high, D_xu=O_x(u)>=0. The whole D row at a good high vertex is zero. At a private high v in P_z, the only new contributions to low-pair common-neighbor counts are C_z, exactly filling F_v, and high-high counts are unchanged; hence that row is zero too.

If X is empty, A' is s-regular and D has zero row sums; private-low rows vanish by nonnegativity and the high rows by nonpositivity (unchanged high-high entries). Then A'^2=qI+J, contradicting trace(A')=0 as above. Thus h=|X|>=1.

Call a bad high vertex special if it has no high neighbor that is good or private. If O_x(u)>0, u is bad. For any good or private high v, (A'D-DA')_vx=(JA'-A'J)_vx=d'(x)-d'(v)=0. Its D row is zero and any low neighbor of v is private; all such D_wx vanish. Hence sum_{w in N(v) intersect T} O_x(w)=0, showing v cannot neighbor u. This proves (11). If no special bad vertex existed, all O would vanish; take any missing high pair b,d. Vertex d has no good neighbor and cannot have a private high neighbor v in P_x, since then (6) at v,b implies O_x(b)>=F_db=1. This would make d special, contradiction.

## 5. New stronger uniform obstruction

A low x in X has p_x=0. Inequality (9) shows at least c+1-r_x>=2 of its low neighbors have low degree 1, since only these give negative summands. Such a leaf y is itself private: (9) gives p_y>=c+1-r_y+d_S(x)-2>=d_S(x)>=2. Distinct centers have disjoint leaf sets, and a center is not a leaf. Select exactly two such leaves for each center, giving 3h distinct nonisolated lows. Let k be the number of remaining nonisolated lows; thus there are exactly l-3h-k isolated lows.

Take special bad u and its missing high partner b. Set t=|U_u|, I_u=# isolated lows in U_u, J_u=t-I_u, and D_u=sum_{x in U_u}d_S(x). Every high neighbor of u has at least two low neighbors (it is neither good nor private). Uniqueness of common neighbors gives

```
2(s-t)+D_u <= l,   so D_u <= 2t-s-c.           (A)
```

By (I), U_b contains at least c isolated lows, and U_b is disjoint from U_u, whence

```
I_u <= l-3h-k-c = s-2c-3h-k,
J_u >= t-s+2c+3h+k.                           (B)
```

Among the 2h chosen leaves, U_u contains at most one per center: two would make that center and u share two neighbors. Among the h centers no vertex has low degree 1. Only the k extra nonisolated vertices could contribute further degree-one vertices. Therefore U_u contains at most h+k low-degree-one vertices, and all its other nonisolated vertices contribute at least 2 to D_u:

```
D_u >= 2J_u-h-k >= 2t-2s+4c+5h+k.             (C)
```

Combine (A) and (C) to obtain the new necessary condition

**s >= 5c+5h+k.**

It applies to every odd q and every hypothetical strict edge excess, without a case split. In particular c>=2, h>=1, k>=0 imply s>=15; since s is even, s>=16. This eliminates q=7,9,11,13 directly, and also all smaller odd q>=3. It does not assert an extremal equality classification at R=s.

For completeness the original finite-case ending also checks: by (I) there are at most s-3c nonisolated lows, hence 3h<=s-3c; s<=14 implies h<=2, and h=2 requires c=2 and all r_x=1. A bad vertex b has t_b>=c+ceil(h/2) because the nonempty low sets of its high neighbors are disjoint, and any such set avoiding P_0 contains at least two X vertices. For special u, (A) implies t>=ceil((s+c)/2), while disjoint U sets give t<=s-2c-1. Thus only c=2 and s=12 or 14 remain. At s=12,t=7 all seven lows in U_u are isolated, plus at least two in U_b, contradicting the nonisolated star of at least three. At s=14,t=8 gives the same contradiction; t=9 implies D_u<=2, at least seven isolates in U_u, hence exactly nine total isolates, exactly three nonisolated lows constituting the two-leaf star, and both its leaves in U_u, forbidden. The new inequality is strictly more uniform and avoids this enumeration.

## 6. Lower bound and full London implication

For q in {7,9,11,13}, take the projective points of F_q^3 (for q=9 use F_3[t]/(t^2+1)), with distinct points adjacent when the nondegenerate symmetric form
`B((a,b,c),(a',b',c'))=ac'+a'c-2bb'`
vanishes. Every polar line has s points; distinct lines meet once, so the simple graph is C4-free. The absolute points solve ac=b^2, namely [1:t:t^2] for t in F_q and [0:0:1], exactly s. Their degrees are q and the other degrees are s. Hence the number of edges is (ns-s)/2=q s^2/2. This gives exact values 224, 450, 792, 1274. Combined with the upper bound, this completes Erdős's exceptional-order numerical problem.

**Source recovery:** on 2026-12-02 I accessed the full text of Shaohan Xu, Fengming Dong and Kexiang Xu, [arXiv:2609.34616](https://arxiv.org/abs/2609.34616), submitted 2026-09-28, not merely its abstract. Their Theorem 1.1 explicitly lists the four exceptions to Füredi. Theorem 1.4 and, directly, Corollary 1.5 state that for every integer q>=2 a connected C4-free G on n=q^2+q+1 with at most m_q=q(q+1)^2/2 edges has tau(G)<=n^((n-3)/2), and **equality holds exactly for orthogonal polarity graphs** (of arbitrary projective planes, orthogonal meaning precisely q+1 absolute points). Their proof of Corollary 1.5 uses A_q>0 to force e(G)=m_q and Theorem 1.4's equality characterization to force polarity, then the absolute-point count to force orthogonality. Their Conjecture 1.3 and Corollaries 1.6–1.7 explicitly identify London's conjecture and the excluded q.

Thus the new edge bound supplies precisely the missing hypothesis for all four q and proves the *full remaining London assertion*, including maximizers, via the existing theorem. Disconnected graphs have tau=0. For the construction above the looped polarity incidence P satisfies P^2=qI+J, tr(P)=s, and graph Laplacian sI-P; the nontrivial eigenvalues of P are +/-sqrt(q) with equal multiplicity, so Matrix Tree gives tau=((s^2-q)^((n-1)/2))/n=n^((n-3)/2). This independently confirms attainment. No claim follows that every edge-extremal graph is a polarity graph, a distinct equality question. London is a corollary from the same new edge theorem, not an independent proof or automatically an additional original-problem count.

## 7. Priority and handoff

The full Xu–Dong–Xu introduction explicitly records the outstanding cases at its September 2026 submission. The 1996 Füredi article (DOI 10.1006/jctb.1996.0052) treats q>13; the 1983 article (DOI 10.1016/0095-8956(83)90018-7) treats even q and the degree-cap lemma. A scoped search did not identify a published resolution of these four cases after Xu–Dong–Xu. Some lecture notes summarize the general formula without listing the exceptions; the primary source's explicit scope controls. This is strong evidence for the original target's still-open status, not proof of exhaustive literature priority. Retain the primary theorem and exact author blob, count the four exceptional orders under the single Erdős problem; record full London implication as corollary. I do not alter the original manuscript. Agent 32's proof and the Director's general fixed-list lemma are credited above. The new uniform inequality is Agent 4's independent strengthening; no computer census or unproved graph realization enters it.

**Signed: Agent 4 — ACCEPT (mathematical proof, exact author blob above).** External priority gate and any other required independent review remain separate.
