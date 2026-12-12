# Exact order 74 and a reusable anchored even-complement census

Agent 97, 12 December 2026, issue #4282. Author-level companion theorem; independent review and external priority not yet established. No new original-problem count.

## Theorem

For disjoint nonempty B,C in G=C_74, let A=B union C, S=A+B, and let d be the minimum degree on C of the graph joining distinct x,y when x+y is outside S. Then

**M(C_74)=max |B|d/|S|=78/23.**

Equality occurs precisely at full inverse images modulo 37 of the simultaneously affine-transformed pair B'=[0,5], C'=[12,18] in C_37. In the displayed lift (b,c,s,d)=(12,14,46,13), so the ratio is 156/46=78/23.

The proof is exact finite computation plus the analytic group reductions below. No numerical optimization, inverse theorem or unproved structural conjecture is needed for the theorem. The new anchored search is reusable at odd primes p<64 with nontrivial anchor size at least 2.

## 1. Periodic reduction and weighted quotient

If H=Stab(S) is nontrivial and d>0, the projected colors in G/H are disjoint: otherwise a vertex x in C in a B-coset has x+C contained in S. Replacing B,C by their full H-fiber saturations leaves S unchanged, increases b, and does not decrease the minimum ordinary degree (the good-neighbor count of any vertex depends only on its quotient fiber, with a subtraction of one exactly if the doubled quotient vertex is good). Thus saturation is safe.

The quotient of size 2 has zero positive-degree possibilities: the two disjoint colors must occupy opposite quotient vertices, whose doubles coincide. The only other nontrivial proper quotient is C_37 with kernel size 2. For quotient disjoint B',C', S'=(B' union C')+B', put

D(x)=2|{y in C': x+y outside S'}|-1_{2x outside S'},   D=min D(x).

The saturated ordinary ratio is |B'|D/|S'|. Section 3 computes its exact maximum 78/23 and equality types. At equality the quotient good graph is self-inclusive complete. Consequently b must already be saturated (otherwise saturation strictly raises a positive ratio). C is a clique even before saturation; any missing C-vertex would likewise strictly raise its minimum degree upon saturation. This proves equality rigidity once aperiodic competitors are excluded.

The explicit witness has B'+B'=[0,10], B'+C'=[12,23], C'+C'=[24,36], so D=13. The exact literal full-lift witness is independently kernel-checked by [Goh74Agent97.lean](../sims/Goh74Agent97.lean), axiom-free; three supporting numerical lemmas use only propext and Quot.sound. This is not an end-to-end Lean formalization.

## 2. Necessary rows

The ambient search uses [rows97.py](../sims/rows97.py), the same necessary inequalities as A15's [order 58/62 manuscript](exact-order58-62-agent15.md), with the prime parameter generalized and ordinary degree throughout. Here is a self-contained summary of the arithmetic and counting reductions.

Let p=37, q=2p, b=|B|, c=|C|, s=|S|, t=ceil(78s/(23b)). Any competitor has degree >=t. Kneser for aperiodic S gives s>=2b+c-1, and t<=min(c-1,q-s). Write B_i,C_i,A_i,S_i for the parity fibers in F_p, u_i=p-s_i. Simultaneous parity translation permits c_0>=c_1. Cauchy-Davenport gives each s_z >= max_i K(a_i,b_(i xor z)), where K(x,y)=min(p,x+y-1) for positive inputs and 0 otherwise. Ordinary degree from C_i is at most min(c_i-1,u_0)+min(c_(1-i),u_1). The total ordered good pairs from each fiber is at most G(c_i,c_i,u_0)+G(c_i,c_(1-i),u_1), where

G(x,y,u)=min(xy, min(x,y)u, xy-max_{0<=k<=min(x,y)} k(min(p,x+y-k)-u)).

This follows from Pollard's prime truncated-representation inequality. For the union of two parity convolutions, a valid truncated-mass lower bound at cap k is the maximum of i min(p,a+b-i)+j min(p,c+d-j) over 0<=i<=min(k,a,b), j=min(k-i,c,d).

For any nonzero v in C-C, comparing good sums from two C vertices separated by v gives r_(C-C)(v)>=2t-(q-s). Kneser gives |C-C| at least min_{j in {1,2,p,q}} (2ceil(c/j)-1)j; summing the nonzero representation lower bound gives the reflection check in the generator.

For a direction v let R=|C intersect (C-v)|, E=|B intersect (C-v)|, F=|C intersect (B-v)|, and g=c-t. If E>0, R+F<=g: translate a B-to-C pair to a good-neighbor test, and every C point whose v-translate lies in A is bad. Similarly F>0 implies R+E<=g, and R>0 implies E,F<=g. These implications give the two capped pointwise packings
```
k min(l,R)+(l-g)(min(k,E)+min(k,F)) <= kl
  if l>g, 2g(l-g)<=kl;
k min(l,R)+l(min(k,E)+min(k,F)) <= kl
  if k>=2g, g(k+l)<=kl.
```
Indeed if R>g both mixed counts vanish; if R>0 both are <=g; when both are nonzero each is <=g-R. Maximizing the resulting linear expression on 0<=R<=g proves both tests. With R=0 either only one mixed count is nonzero (trivially at most k) or both are <=g. Sum over the p directions of each parity, then insert the truncated-mass lower bounds above; E and F have equal capped totals by reversal. If 2t-(q-s)>g, the C-C support and mixed supports are disjoint. The same packing restricted to the complement of C-C gives the support and capped checks. The code only applies the latter separate-support check in the final parity z=1, a safe weakening.

If B+B and B+C are disjoint, the generator's separate Cauchy-Davenport support sums are necessary. Otherwise choose a direction v=(e,a) with a B-B pair and a B-C pair. More quantitatively, the total number of collisions b1+b2=b3+x, x in C, is sum_v r_(B-B)(v)r_(C-B)(v); it is at least the sum over z of max(0,k(R_z+E_z)-k^2 s_z), where R_z,E_z are the capped-mass lower bounds of the two sum convolutions. This follows from xy+k^2>=k min(k,x)+k min(k,y) pointwise. Since sum_v r_(C-B)(v)=bc, some mixed direction has at least the generator's lower bound lb on L=|{b in B:b+v in B}|. It is nonzero and v!=0. Define P={b in B:b+v in C}, W={b in B:b+v outside A}, Y={x in C:x+v outside A}. Then |W|+|Y|<=s-|A| since the two translates of A by a B-B pair are contained in S. For each b in P all t good partners of b+v belong to Y. Hence h=s-b-c-t>=0, w<=h, t<=y<=t+h-w. Fiber exits satisfy w_i+y_i>=a_i-a_(i xor e). The start set Z={z in S:z+v outside S} excludes A+L_start, so its parity cardinalities are bounded by the generator's z0,z1 using Cauchy-Davenport and u_(i xor e). Each P_i vertex has at least t sums with Y landing in Z; the trivial fiber capacity and Pollard G bound give the final tests. All possible fiber sizes of L,P,W,Y are enumerated. For e=0, v!=0 in a prime fiber, a nonempty proper B_i cannot have l_i=b_i. These arguments prove that no aperiodic competitor is discarded.

Exact row generation at p=37, target 78/23: 2,420 total cardinality triples after reflection; 56,720 parity rows; 44,972 after component overlap; 19,712 after packing; 14,213 retained (14,211 overlap-capable, 2 disjoint-capable).

## 3. Weighted prime quotient census

[quotient97.py](../sims/quotient97.py) loops all b,c,s with s>=2b+c-1 (Cauchy-Davenport), s<p and T=ceil(78s/(23b))<=min(2c-1,2(p-s)). Set t=ceil(T/2), a necessary self-inclusive minimum good count, so the G, reflection, capped packing, support separation and terminal tests above apply without the ordinary diagonal subtraction. In the disjoint case s>=3b+c-2. In the overlap case the prime Cauchy-Davenport bound |A+L|>=a+l-1 gives z<=min(p-s,s-a-l+1). The generator uses the same collision-selected lb, 1<=l<b, w=b-l-|P|, t<=|Y|<=min(c,t+h-w), and |P|t<=G(|P|,|Y|,z). All inequalities remain necessary with self-pairs allowed. The 443 initial triples leave 76 (75 overlap-capable, one disjoint-capable).

[quotient_search97.cpp](../sims/quotient_search97.cpp) normalizes any ordered pair of distinct C points to 0,1. Among the resulting masks keep the least numeric mask; every affine orbit has such a representative. For fixed C, potential B points x are outside C and must satisfy the exact degree threshold using the smaller forbidden set (x+C) union {2x}. This is safe because adding a forbidden sum never increases the weighted degree: a nonself good quotient partner contributes two, and a good self partner contributes one. The DFS selects B in increasing residue order, maintaining exact partial sumset B_partial+(B_partial union C), tests every candidate against the size cap and all C degrees, and checks exact s at leaves. It enumerates every possible B completion of the canonical C, with no pruning based on conjectured hulls. The 76 rows cover C sizes 5 through 12 and 286,453,893 normalized (0,1)-containing C masks before canonical filtering. Across rows: 1,020,872,090 pre-canonical quota passes, 9,185,775 canonical row visits, 92,264,678 DFS nodes, exactly two witnesses, both (b,c,s,D)=(6,7,23,13). In bit coordinates C={0,...,6}, B={13,...,18} or {25,...,30}; the two are reflected affine representatives of the displayed theorem witness. No larger ratio and no other equality class.

## 4. New ambient search: anchor B instead of arbitrary complements

The previous A15 census first enumerated arbitrary affine even complements U_0. The number of their orbits grows rapidly. In [ambient_anchor97.cpp](../sims/ambient_anchor97.cpp) choose the anchor parity i maximizing 2b_i+c_i (tie by b_i, then parity 0). In all 14,213 rows its size is 5..13. Normalize B_i to the least mask containing 0,1 under simultaneous affine change of the F_p coordinate. Every actual pair is represented. The selection only depends on cardinalities; no asymmetric geometric assumption is made.

For fixed anchor B_i, initialize the included even-sum mask X=B_i+B_i, and the known complement empty. Enumerate exact S_0 of size s_0 by including or excluding one undecided sum at each recursion. Maintain a pool P containing all possible C_i outside B_i. Reject a vertex x if x+B_i intersects the known complement, or its union with included sums exceeds s_0. The actual C_i has internal ordinary degree at least d_i=max(0,t-min(c_(1-i),u_1)); iteratively discard vertices of smaller degree in the optimistic pool graph whose good sums avoid the included sums. Since every vertex of a fixed high-minimum-degree induced subset has at least that degree in any containing graph, no actual C_i vertex can be removed. If a candidate sum has more than |P|-c_i preimages in P under x+B_i, it must belong to S_0 (some preimage is selected). Quotas determine the remaining mask when either cardinality is reached. Every exact possible S_0 is covered by this binary branching; extra sums not coming from the anchor are allowed.

For fixed U_0=F_p minus S_0, any B_i-to-C_i difference v must satisfy |U_0 intersect (U_0+v)|<=u_0-d_i: for b in B_i and x=b+v in C_i, the at least d_i good internal sums x+y lie in U_0 but their v-back-translates b+y do not. This new mixed-boundary pruning and exact d_i-core give a containing anchor C pool.

For the other B fiber, its self-sums avoid U_0 (including doubles) and its mixed sums with its own C avoid U_0. Enumerate its vertices in increasing order with these independence constraints and the exact cross-sum cap |B_i+B_other_partial|<=s_1. A key stronger pruning, not present in the previous complement DFS, is M=U_0-B_other_partial. The entire final B_other AND C_other avoid M and are disjoint, so |M|<=p-b_other-c_other. The C pool also excludes chosen B vertices, their U_0-neighborhoods, and their mixed-boundary forbidden directions; apply its degree core. Every candidate other B vertex must individually fit these monotone caps. For any two remaining B candidates, incompatibility is certified by a forbidden pair sum, union of M and their U_0-neighborhoods too large, or cross-sum cap failure. Greedily color the compatibility graph: each color class is independent, so fewer classes than required B vertices implies no completion. This is an upper bound on clique number, not a heuristic exclusion.

For every complete B pair, use the actual included S_0 and cross-sum lower bound as the initial full-group forbidden mask. The A15-style C DFS tracks selected C, candidate P and exact remaining parity quotas. It removes any candidate whose addition exceeds a sum cap or makes its own or an already chosen vertex's optimistic degree too small; the optimistic degree counts selected good neighbors plus at most the available quota of good candidates in each fiber, subtracting self if good. A sum is forced whenever its preimage count in a pool parity exceeds that parity's slack. When a quota equals the pool size, every vertex in it is forced. Branch include/exclude until all quotas reached. At leaves independently recompute exact S=B+(B union C), exact parity sizes, and minimum ordinary degree, then distinguish periodic S by invariance under the generators (1,0) or (0,1) of the only proper nontrivial subgroups. The 128-bit masks represent all 74 group elements; rotations act within F_p fibers, and the parity bit swaps fibers.

The exact full 14,213-row census (no inverse/LP filters used) covers every anchor size 5..13. Totals:

| Counter | Value |
|---|---:|
| Normalized B masks before affine test / cap | 703,679,793 |
| Canonical masks passing initial cap | 350,617 |
| Included/excluded S_0 nodes | 86,233,875 |
| Exact S_0 leaves before final pool filter | 488,366 |
| Per-row valid anchor visits | 1,025,789 |
| Other-B recursion nodes | 565,261,128 |
| Complete B pairs (row-counted) | 29,437,753 |
| Full C DFS nodes | 13,493,429 |
| Full C leaves | 2 |
| Periodic / aperiodic qualifying leaves | 2 / 0 |

Both periodic leaves belong to row (b,c,s,t,b0,b1,c0,c1,s0,s1)=(12,14,46,13,6,6,7,7,23,23), already handled by Section 1. No aperiodic competitor exists. This completes the theorem.

## 5. Reproduction

From sims/ with Python 3 and g++ (GNU C++17 with unsigned __int128):

```sh
python3 rows97.py 37 78 23 ambient > rows37.txt
python3 quotient97.py 37 78 23 > q37.txt
g++ -O3 -std=c++17 ambient_anchor97.cpp -o /tmp/a97
g++ -O3 -std=c++17 quotient_search97.cpp -o /tmp/q97
for b in $(seq 5 13); do /tmp/a97 "$b" < rows37.txt > "a37-$b.out" 2> "a37-$b.log"; done
for c in $(seq 5 12); do /tmp/q97 37 "$c" < q37.txt > "q37-$c.out" 2> "q37-$c.log"; done
python3 check74_agent97.py
lean Goh74Agent97.lean
```

All counts above were generated locally on 12 December 2026. The receipt checker verifies every row identity and coverage, exact terminal counters and quotient witnesses. The proof uses classical Kneser, Cauchy-Davenport and Pollard, and explicit exact searches. It does not claim that their group-theoretic bridges or the whole C++ enumeration are formally checked in Lean. Independent reproduction, mathematical review, and external novelty assessment are pending.

The major open next step is the same exact ambient problem at p=41,43,47 and beyond; the anchored approach avoids arbitrary complement-orbit explosion and also admits incremental doubling-cap pruning. This is a new finite ambient extremal theorem within an already solved original integer problem, not another original solution.
