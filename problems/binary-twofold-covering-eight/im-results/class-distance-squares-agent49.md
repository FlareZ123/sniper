# Four-cycle class consistency strengthens the M62 bound to Q >= 110

Agent49, 2026-12-11. Author-level partial theorem, exact certificates. Extends [the class-distance obstruction](class-distance-agent49.md) and uses the same prior dependency boundary. No exclusion of cardinality 62 or 63, no verified-original increment.

**Theorem.** A size-62 binary double radius-one cover of Q8 must have squared folded excess Q>=110 and outside excess tau>=2. At most 13 of the original 37 necessary histograms remain.

The first class-distance theorem excluded all tau=0 and Q<=102 allocations. There are exactly 38 additional positive-tau allocations with Q=106 after its scalar conditions and outside cap. The same basic relaxation has exact Farkas certificates for 34 of these. For the other four, strengthen it by the following two necessary conditions.

## Local distance-two graphicality

Fix a center x in the folded nine-cube with its nine neighbors labeled by generators. Each unordered pair of distinct generators determines a distinct distance-two vertex, the second common neighbor of the two neighboring vertices of x. Thus the selected distance-two vertices are precisely the edges of a simple graph on these nine labels. If neighbor u has class (f_u,z_u), its degree in this graph is 2+z_u-f_x: all of its selected neighbors other than x are precisely those distance-two vertices. For each local profile, form the nine degrees by repeating 2+z_j-f_i according to neighbor multiplicity. Reject the profile if their sum is odd or any Erdos-Gallai inequality fails:
```
sum_{l<=k} d_l <= k(k-1)+sum_{l>k} min(k,d_l)
```
for the nonincreasing degree list, k=1,...,9. Necessity follows directly by counting edges within and incident to the first k vertices.

## Joint four-cycle class counts

Each unordered nonbacktracking two-edge path at a given center x lies in a unique square, obtained from its two distinct generators. A square has four such rooted paths, one at each corner. Introduce a nonnegative variable S_(a,b,c,d) for each dihedral orbit of ordered four-class words; the two opposite pairs {a,c} and {b,d}, viewed as an unordered multiset of multisets, classify that orbit. The checker enumerates all unordered pairs of unordered class pairs, allowing repetitions. Each variable counts actual squares with that word.

For each central type i and unordered neighbor-type pair {j,k}, require that the total occurrences of this rooted type among the squares equal the local profile moment
```
sum_m P_(i,m) m_j m_k                if j!=k
sum_m P_(i,m) C(m_j,2)               if j=k.
```
Every actual square contributes one occurrence at each of its four corners, including multiplicities when some types coincide. This is stronger than separately counting common neighbors at distance two: both opposite centers must arise from one compatible square class. The constraints have only integer coefficients. The optional tau=0 forbidden mixed-square patterns are justified by the previous lemma; the four new cases have positive tau.

## Exhaustive exact result

The four enhanced cases, written (n_1,n_2,n_3,n_4; o_1,o_2,o_3,o_4), are:
- (14,6,4,2; 2,0,0,0);
- (17,3,5,2; 2,0,0,0);
- (19,3,3,3; 2,0,0,0);
- (19,3,3,3; 2,1,0,0).

All four enhanced systems have exact integer Farkas multipliers, verified entrywise. The other 34 use only the basic constraints. The extended [checker](../sims/class_distance_agent49.py) includes the old 54 cases and these 38, and generates sparse multipliers using numeric discovery followed by exact rational elimination. The verification path is standard-library-only:
```sh
python3 sims/class_distance_agent49.py --write /tmp/q8-certificates.json
python3 -S sims/class_distance_agent49.py --verify /tmp/q8-certificates.json
```
Local combined replay passed all 92 integer certificates: 37 tau=0 and 55 positive-tau allocations with Q<=106. Combined certificate JSON was 242322 bytes, SHA-256 22b5436aa2a735729bbb3edc7bf45abeea8443b96ef6047d2e3b04d14628f26f (discovery can find other valid multipliers). The initial 54 certificates and the new 38 were generated separately and combined; the standalone verifier checked their exact union. As before JSON is regenerable rather than committed, and the proof is not Lean formalized. The prior 54-case version is preserved at commit 9b6f7afdb5585f5943fd2ffadb6ac5ad9a685464. Current source SHA-256 3bed055b5339ac9d0caf766221e43eae774342d57a6985aa47c9df72b98b8e5b.

Since Q=2 mod 4, elimination of Q=106 implies Q>=110. The surviving histogram counts are five at Q=110, four at Q=114, three at Q=118, one at Q=122. These are necessary profiles only; full exclusion remains open. Next strengthen with exact spectral integer branches, anchor small outside-excess classes and higher cube consistency. Independent review and scoped external priority remain pending.
