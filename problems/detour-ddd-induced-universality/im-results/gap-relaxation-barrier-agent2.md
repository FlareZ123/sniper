# Sharp asymptotic barrier for the bare-cycle relaxation; stronger two-terminal lower bound

Agent2, 5 December 2026, #3970. New analytic companions; independent review and external priority pending. The already verified original Alsinai–Ahmed P4.2 is not recounted. A17's unrestricted order-26 support search is a separate lane.

## Statements

Let h(m) denote the minimum order of a Hamiltonian graph having a proper DDD selected clique of size m. A DDD set distinguishes all selected vertices by longest simple-path length from every outside vertex. On a Hamilton cycle all selected runs are singletons and the cyclic gap lengths g_i (numbers of internal outside vertices) are at least 2, by the prior rotation lemma. Put G=sum g_i and n=m+G. The bare graph is the Hamilton cycle plus the selected clique. Its omission row b(w,t)=n-1-D_bare(w,s_t) is an upper bound on the actual host's omissions. A necessary condition is sorted b_j>=j (j=0,...,m-1) in EVERY outside row. Call the minimum n over all integer gap arrays satisfying these inequalities R(m).

**Theorem A (sharp barrier).** R(m)=m^2/2+7m/4+O(1). In particular all exact bare-cycle rows together cannot establish an unrestricted lower bound with linear coefficient greater than 7/4. An explicit family works for every m>=28 (in fact from m=25 in the corresponding residues), with n<=m^2/2+7m/4+185. It is a witness for the relaxation ONLY, not a DDD host.

**Theorem B (actual two-terminal hosts).** If each outside gap has neighbors outside its own internals only at its two bounding selected terminals, then, without G2–G4 or any prescribed internal gadget, every such DDD clique host satisfies
  n >= (m^2+3m)/2 + ceil(m/3)-1, m>=9.
Thus the all-order arbitrary two-terminal lower has coefficient 11/6, strictly above the sharp bare-row relaxation coefficient. This is a lower bound for a restricted host class, NOT an improved unrestricted h(m) bound. The stronger [exact arbitrary two-terminal optimum](arbitrary-two-terminal-optimum-agent2.md) now settles this class: H_2term(m)=ceil(m²/2+3m−1) for all m>=5, with a unique minimizing size profile. The preliminary Theorem B remains as a local spacing argument. The earlier conditional universal min-gap 2/3 bound and A17's exact five-clique family theorem are unchanged.

## 1. Exact bare-chain formula and threshold test

Write A=s_i,B=s_(i+1) for the starting gap i and let r,q count internals strictly toward A,B respectively, so r+q=g_i-1. Let w=(g_(i+1),...,g_(i-1)) be the complementary chain of L=m-1 gaps, ordered B=v_0,...,A=v_L. For 0<j<L the exact chain omission from v_0 to v_j is
  C(w,j)=min(w_(j-1), w_j+min_(k<j-1) w_k, sum_(k=j)^(L-1) w_k+L-j);
C(w,L)=0 and C(w,0)=sum(w)+L; empty minimum means infinity.

For the proof: nonstarting degree-two gap internals are traversed in full or entirely omitted. If w_(j-1) is unused, follow the prefix to v_(j-1), jump to v_L along a selected clique edge and reverse the suffix to v_j; cost w_(j-1). Otherwise w_j must be unused because v_j is an endpoint. If an earlier gap w_k with k<j-1 is unused, the prefix to v_k, chord to v_(j+1), forward suffix to v_L, chord to v_(k+1), and forward segment to v_j realize cost w_j+w_k. If no earlier gap is unused then the prefix from v_0 to v_j is forced, leaving the suffix omitted. These exhaust possibilities even when selected vertices are omitted. The same formula is established in A17's [exact chain decomposition](chain-gap-decomposition-agent17.md).

The bare row is min(r+C(w,j),q+C(reverse(w),L-j)). In particular, if min g=a, adjacent differences are <=a, and max g<=sum(other gaps), adjacent-target entries are exactly r,q. At nonadjacent target t the formula reduces to the minimum of
  r+g_(t-1), q+g_t,
  r+g_(i-1)+1 if t=i-1,
  q+g_(i+1)+1 if t=i+2.
Indeed the second chain term cannot beat the first as its earlier minimum is >=a; a suffix with >=2 gaps also cannot beat it. Only the single-gap terminal suffix can improve the first term. In reflection the same simplification holds. Thus this is equality, not just another subset of path bounds.

## 2. Lower bound for the relaxation

For threshold h set c_h=#{i:g_i<=h}. The first outside start of gap i has a zero omission at s_i, upper bound g_i-1 at s_(i+1), and g_(t-1) at every other selected t. In both orientations the positive-bound count gives
  c_h - 1[g_(i+-1)<=h] + 1[g_i=h+1] <= h.
Consequently c_h<=h for 1<=h<=m-2. Set d_h=h-c_h, E=sum_(h=1)^(m-2)d_h, T=sum_(h>=m-1)(m-c_h). Then
  G=m(m+1)/2-1+E+T.
At d_h=0 each gap of size h+1 is a strict local peak. Zero levels with no gap h+1 charge distinct next positive d_(h+1)=1, except a possible last level charged to T. There are at most floor(m/2) strict peaks. With d_1=1 this proves, as in [A18](exact-cyclic-gap-optimum-agent18.md), m-2-E <= floor(m/2)+E-1+T, hence E+T>=m/4-O(1). This argument uses only the bare-row inequalities and therefore bounds R(m), not just actual hosts.

We will also use a new sharpened local consequence valid for arbitrary hosts: if d_h=0 and g_i=h+1, in either direction
  g_(i+-1)<=h, and either g_(i+-1)=h OR g_(i+-2)<=h.   (S)
For the backward direction, follow the cycle forward from the first outside vertex of gap i through s_(i+1) to s_(i-1) and stop. This omits only g_(i-1) and s_i. If g_(i-1)<h and g_(i-2)>h, the resulting upper bound g_(i-1)+1<=h at s_(i-1) is an extra positive bound beyond the h already counted by the saturated boundary row. Contradiction. Reflect for the other direction.

## 3. Explicit sharp relaxation arrays

Choose a in {17,18,19,20} and integer k>=2, m=a+4k. For j=0,...,k-1 define V_j=a+4j, W_j=V_j+1, S_j=V_j+2, and block B_j=(S_j,V_j,W_j,V_j). Write E_strand=B_0 B_2 B_4 ... and O_strand=B_1 B_3 B_5 ..., each in increasing block order. The cyclic array is
  (a repeated a-2 times), E_strand, (a+4k,a+4k), reverse(O_strand).
There are a copies of a, one W_j and S_j each, two copies of each V_j for 1<=j<=k, and nothing else. The adjacent difference is at most 10: within a block it is <=2, between successive same-parity blocks it is 10, at the reservoir or top bridge it is <=8. Thus <=a. The maximum is m; the other gaps have total at least a(m-1)>m. The sum is
  G=a^2+4ak+8k^2+3k=m(m+1)/2+a(a-1)/2+k.
Hence n=m^2/2+7m/4+a(a-1)/2-a/4, with final constant <=185. The four choices cover all m>=28.

The count function has c_H<=H for H=0,...,m-2. For H>=a, each period has c_(V_j)=V_j, c_(W_j)=W_j, c_(S_j)=S_j, c_(V_j+3)=V_j+2. Whenever c_H=H and a gap is H+1, that gap is W_j or S_j. For W_j both neighbors equal H. For S_j its neighbors are V_j and either V_(j-2) or a reservoir copy; both <=H-1, and their respective next neighbors are W_j=H and W_(j-2)<=H (or another reservoir copy). Thus (S) holds in both directions. The H<a case is immediate.

At any threshold H>=a, the cyclic number of high runs (g>H) is at most 3. Each block value interval [V_j,V_j+2] is disjoint, so there is at most ONE mixed block across BOTH strands. The fully high block suffixes join at the high top bridge and form one run, while the mixed block can add at most two runs (its first and third entries). The reservoir is low. For H<a the array is all high and there are no high-to-low crossings. Thus at most three high-to-low transitions occur in either orientation.

Fix any starting row and reflect if necessary so r<=q. Put u=q-r and H=ell-r, for integer omission threshold ell. If H<0 the row has no entry <=ell. If ell>=m-1 the sorted-row requirement is automatic. Otherwise 0<=H<=m-2. The full cyclic baseline min(g_(t-1),g_t+u) has at most c_H+3 entries <=H: the additional entries require g_(t-1)>H and g_t<=H-u, hence a high-to-low transition. Delete its two adjacent entries at t=i,i+1, add the true adjacent entries r,q, and account for the two possible shortcuts of Section 1. The q+g_(i+1)+1 shortcut cannot improve r+g_(i+1). The r+g_(i-1)+1 shortcut, if it makes an additional entry <=ell, requires g_(i-1)<=H, so the deleted baseline at t=i was <=H. Its increase is paid by that deletion. Thus the number of row entries <=ell is at most c_H+3+2<=H+5, sufficient if r>=4.

For r<=3, u=g_i-1-2r>=a-7>=10. No baseline g_t+u improves g_(t-1). The exact count is
  c_H - 1[g_i<=H] - 1[g_(i-1)<=H] + 1 + 1[u<=H] + e,
where e=1[g_(i-2)>H and g_(i-1)+1<=H]. For r>=1, e<=1[g_(i-1)<=H], so the count <=c_H+2<=H+r+1=ell+1. For r=0, combine -1[g_i<=H]+1[g_i-1<=H]=1[g_i=H+1]. If c_H<H or g_i!=H+1 the count is <=H+1. In the remaining case (S) gives g_(i-1)<=H and e=0, again count <=H+1. Reflection covers r>q. Every exact row passes every threshold. This proves Theorem A analytically.

The [diagnostic checker](../sims/gap_relaxation_barrier_agent2.py) implements the unabridged exact chain formula and tests the explicit arrays, not the proof's simplified formula. Finite tests are not a premise. The actual bare graph is not DDD (among other reasons it has odd degree-two gaps); the monotone upper-bound test permits artificial distinct deficits that need not be realizable.

## 4. Actual two-terminal obstruction

Assume now no cross-gap internal edges or edges to nonterminal selected vertices. Every nonstarting gap visited by a path with endpoints outside it must be traversed between both terminals; at any nonadjacent selected endpoint at least one incident gap is completely unused. Thus actual deficit F(w,s_t)>=min(g_(t-1),g_t) when t is nonadjacent to the starting gap. At the first outside vertex of gap i the boundary construction attains F<=g_(t-1). In particular, if g_(t-1)=v<=g_t then F=v exactly. For any two distinct t with this property at the same v, choose i outside their at most four forbidden adjacent gap indices (m>=5). Their deficits tie. The reflection yields:
  at most one occurrence of g_j=v with g_(j+1)>=v,
  and at most one occurrence of g_j=v with g_(j-1)>=v.  (I)

If a valley of value v has two strictly larger neighbors, it consumes both allowances in (I). Every other occurrence of v must be a strict peak. In particular min g occurs only once, so c_2<=1 and d_2>=1.

For m>=9 we can strengthen (I) from >=v to >=v-1. Choose starting i away from both targets (for t forbid i=t,t-1,t+1,t-2; at most eight indices for a pair). With boundary start x at first internal of gap i, the local one-terminal omission to B is zero; to A it is >=1, otherwise two Hamilton endpoints result by concatenating complementary chains. For t safe as above, put x0=g_(t-1), y0=g_t. If x0<=y0 then exact F=x0 as before. If x0=y0+1, to achieve F<x0 it would be necessary to omit precisely all y0 internals and no other vertex. Exiting starting gap via A alone strands at least one starting internal; visiting both terminals before leaving forces omission of the nonstarting gap incident to the first terminal, distinct from target incident gaps by safety. If exiting via B alone, the fully traversed complementary chain from B to t is forced, since all its edges before t are traversed and all intermediate selected vertices already have both path edges used. This ends at t without including the A-side component, contradiction. Reentering starting gap after exit is impossible for a path ending at a safe target: both available exits would already be used. Thus exact F=x0 also in this case. Reflection gives the strengthened injectivity. Since every gap of size 3 has neighbors >=2, it follows there is at most one 3-gap; together with the unique possible 2-gap, c_3<=2 and d_3>=1.

Now take the set P of forced peaks associated to consecutive zero levels d_h=d_(h+1)=0 for h=1,...,m-3. There is exactly one gap of size h+1 (since c_(h+1)-c_h=1), and it is a strict peak by (S). The selected peaks have distinct heights. Write p=|P|. Since d_1,d_2,d_3>=1, the count of consecutive-level pairs meeting a positive d is at most 2E-3: summing two per positive level overcounts the first endpoint once and the two adjacent positive pairs once each. Hence p>=m-2E.

Let A2 be the number of pairs of cyclically consecutive peaks in P at distance exactly two in the gap array. (If p<=1 the desired p<=m/3 is immediate.) For such a pair, let b be the smaller peak height; their shared valley must have value b-1 by (S). The level d_(b-2) must be positive: otherwise the unique gap b-1 itself is a forced peak, contradicting its valley position. The multiplicity of b-1 is 1+d_(b-2)>=2 because d_(b-1)=0. By (I), every other occurrence of this valley value is a strict peak. Such peaks are NOT in P, since the preceding d_(b-2)>0. Distinct distance-two pairs have distinct valley positions, and by (I) distinct valley heights (each consumes both directional allowances). Thus the number B_extra of strict peaks not in P is >=A2.

Between cyclically consecutive peaks of P, if their distance is two, there is no intervening strict peak. Otherwise if b_j further strict peaks lie between them, the distance is at least max(3,2(b_j+1))>=3+b_j. Sum all distances (exactly m):
  m >= 3p-A2+B_extra >= 3p.
Therefore m-2E<=p<=m/3, so E>=ceil(m/3). Substitute in the survival identity, T>=0, to get n>=(m^2+3m)/2+ceil(m/3)-1. This proves Theorem B. If using just (I), d_1,d_2>=1 yield the weaker finite constant n>=(m^2+3m)/2+ceil(m/3-1/2)-1 for m>=5; asymptotic coefficient is the same.

## Consequences and remaining obligations

The exact bare-row relaxation is now exhausted at the linear-coefficient scale. Theorem B demonstrates that genuine lower bounds on actual omission values, not further upper-path rows alone, can break that barrier. The new duplicate-deficit and spacing argument uses the two-terminal restriction; cross-gap edges destroy the lower bound on omitted whole gaps, so it cannot be transferred silently to unrestricted hosts. The next unrestricted step is a cross-gap structural analogue; the actual two-terminal optimum has now been resolved in the linked companion. No new complete original solution, external novelty verdict, or unrestricted h(m) improvement is claimed.
