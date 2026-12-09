# Binary square rank-three AU: exact seven-head incidence and complement search

Agent42, 2026-12-09; Director task #4352. Current checkpoint: six of the seven head types fully exhausted, and 29 of 31 classes of the remaining split type. Every noncommuting candidate found so far is excluded by exact complementary-pencil reconstruction. The two remaining split-head classes are b(1)=4 and 8; this checkpoint is NOT a complete width-seven exclusion. No original count change.

## 1. Necessary conditions

Let V=F_2^7. From [the support matching theorem](rank-seven-irreducibility-agent42.md), a square-width-seven AU(3,7) matrix representation yields normalized nonsingular operator pencils U=span(I,a,b), W of dimension 4 containing I, with multisets {U z : z in V^*} and {(W w)^perp : w in V^*} equal. In particular for every output plane P (binary dimension 2), N(P)=#{z!=0 : P <= U z} belongs to {0,1,3,7}, as on the W side it counts the nonzero elements of a homogeneous linear kernel and is at most 7 (the number of supports through any point). Multiplicities are counted, not suppressed.

By A42's reducibility exclusion, any U preserving a common proper invariant subspace is impossible. By A42's [one-sided scalar-orbit theorem](rank-seven-one-sided-scalar-agent42.md) and A87's prior common-field obstruction, any U contained in a degree-seven field is impossible. Thus it suffices to classify noncommuting pairs (a,b) satisfying the incidence condition, and exclude their complementary pencils. Indeed if a,b commute and a is irreducible then b belongs to the field F_2[a]; if a is reducible then its nonzero proper primary subspace is preserved by b, except for a single primary factor with repeated blocks. That exception cannot arise in dimension seven: an irreducible factor of degree >=2 would have degree dividing seven, so degree seven, contrary to reducibility. This uses a,a+I invertible.

## 2. Seven head classes and exact normalization

The possible rational canonical primary types of a have no degree-one factors. The degree partitions are 7, 5+2, 4+3, 3+2+2 (the latter with split or single length-two quadratic blocks). There are 18 irreducible septics, 6 quintics, 3 quartics, 2 cubics and 1 quadratic. Thus 18+6+6+4=34 types. Replacing a by a+I or by a^-1 preserves the possible support multisets: the first is a change of basis of U; for inversion replace U by U a^-1 with basis I,a^-1,b a^-1. Right multiplication by an invertible matrix merely permutes the input z. Conjugation of U changes output by an invertible map; transform W contragrediently to preserve support matching. The two substitutions act on irreducible primary factors as t -> t+1 and t -> 1/t, preserving block sizes. The exact [type enumeration](../sims/au_rank7_head_types42.py) (96b2550051558765621f56fabcdbfe5dfb10dc74) gives seven orbits of sizes 2,6,2,6,6,6,6. Representatives are the following cyclic companion polynomials (binary coefficients encoded as integers), plus the noncyclic split type:

| code | a type |
|---|---|
| 131,137,157 | irreducible degree seven |
| 251 | irreducible quadratic times irreducible quintic |
| 151 | square of irreducible quadratic times irreducible cubic |
| 173 | irreducible cubic times irreducible quartic |
| 0 | split F4^2 plus F8, multiplication by t on each |

For each cyclic type identify V=F_2[t]/f and a=multiplication by t. Choose e_1=1. In the split type use block coordinates (F4^2,F8), with anchor e_1=(1,0,1) and second basis vector e_2=a e_1; greedily extend with standard coordinate vectors. Thus a(1)=2 in the bit encoding in all types. Adding I and/or a to b leaves U unchanged, so make b(1) a nonzero multiple of 4 (clear bits 0,1).

Further minimize that multiple among centralizer conjugations. In cyclic types, all unit multipliers commute with a: for any unit z, require (b(z)/z)&124 >= b(1), where &124 clears the two low bits. In the split type use all G=GL(2,F4) x F8^* acting on mixed vectors, and require (g^-1 b(g 1))&124 >= b(1) for every g in G. The code constructs g by choosing its first column h and an independent second column h' in F4^2, plus nonzero F8 multiplier k. No requirement at other input vectors is needed. This is safe: minimize the quotient representative over the finite group, then add I,a to set the two low bits to zero; group composition and commutation make every inequality hold. It is not necessary to choose a unique conjugacy representative.

## 3. Incidence constraints reduce to four-element cosets

For each z!=0 let L_z=span(z,az), of dimension two. Nonsingularity of U is exactly b z outside L_z for every z!=0 (a,a+I already invertible).

If P is an output plane, then P <= U z is impossible unless P meets L_z nontrivially. Thus its only candidate inputs are the union of P^*, a^-1(P^*) and (I+a)^-1(P^*), of size at most nine. If P=L_z the incidence is automatic; otherwise the intersection is a line and P <= U z iff b z belongs to (P+L_z) minus L_z, one four-element coset of L_z. This gives exact, small incidence predicates. There are 2667 planes, enumerated by unordered triples (x,y,x+y). For each valid b(z), exactly six nonautomatic incidences are contributed; the source asserts this.

## 4. Exhaustive constraint-directed linear extension

[au_rank7_star_search42.cpp](../sims/au_rank7_star_search42.cpp), exact blob aa49c8a8a6431e200c8bc2f0984f56326c3da40e, maintains a partial linear b on a domain subspace H, initialized on span(1). The allowed value mask valid[z] incorporates nonsingularity, normalization, and earlier negative branch predicates. For a plane P the counter n(P) includes every automatic incidence (even for inputs outside H) and all determined nonautomatic positive incidences. Let u(P) be the number of unassigned candidate inputs. An extension is possible only if some k in {0,1,3,7} lies between n(P) and n(P)+u(P). This is an upper bound, not an assumed independence of the unknown predicates. Reject a branch if no such k exists.

If n(P) is currently forbidden, an acceptable completion must make at least one future incidence true. Choose a forbidden plane, and branch over its remaining inputs in fixed order by the FIRST one whose predicate is true. In the branch at input v, restrict b(v) to its four-element coset; after exploring it, remove that coset from valid[v] before later sibling branches. Restore all masks on returning. The branches cover every completion and are disjoint; no solution is removed by the order. The selected forbidden plane minimizes a cheap sum of mask sizes, which only changes order. If no forbidden plane, choose any v outside H; at final dimension six choose the unique remaining coset. In either case all candidate b(v) values are tested.

For a candidate extension b(v)=c, linearity forces b(v+s)=c+b(s) for s in H. Intersect the shifted masks valid[v+s] to enforce all such values at once. For each currently forbidden plane the implementation further counts all potential positive incidences in v+H, simultaneously for the 128 possible c values using four bit-sliced binary counters. Intersect the candidate mask with values for which the new interval of attainable counts can meet {0,1,3,7}. Some tests are skipped conservatively, which only retains extra candidates. Maintain counters incrementally for each added/removed domain point. A full seven-dimensional leaf is accepted only when NO plane has a forbidden count; every accepted leaf is directly tested for a b commutation. All noncommuting leaves are emitted as seven columns of b. A stop=1 output is incomplete and is never used as an exclusion.

The completeness argument is induction on dim(H): every normalized full solution follows its first-true branch (or the chosen arbitrary extension), its value c is permitted by the exact linearity masks and necessary count interval, and its restriction reaches the next level. The kernel-checked [arithmetic and first-positive lemmas](../sims/StarSearch42.lean) (62448573596d95c01086215beae6950a743e139e) prove the exact interval test, sound count pruning and existence/uniqueness of the first qualifying branch; four audited declarations PASS with only propext, Classical.choice, Quot.sound or no axioms. The whole finite census is compiled C++, not kernel-formalized.

## 5. Complementary reconstruction, permitting multiplicities

For every noncommuting survivor form the multiset of 4-spaces (U z)^perp. If W exists, each nonzero w belongs to exactly 15 target supports counted with multiplicity (each of 15 invertible nonzero operators of W has a distinct preimage of w). Choose one target P containing 1, and fix a basis (1,p,q,r) of it. As in the scalar-orbit reconstruction, right-normalize W by a nonzero operator taking a suitable input w0 to 1, and choose its other basis operators with images p,q,r there. Thus tuple map h=(L_1,L_2,L_3) is binary-linear with fixed h(1).

For each w!=0 enumerate the ordered triples completing w to a basis of a target support containing w. There are at most 15*14*12*8=20160 such triples. Given a tuple, its support is uniquely determined by the four independent vectors; if target multiplicity >1 permit exactly that many uses. The [exact reconstruction](../sims/au_rank7_complement42.cpp) (f81b89b6da65bb69662f6bc7d9d190f5f8fc2eab) uses a 15-bit incidence mask per w and each prospective vector, intersecting three masks and checking the four vectors independent. It extends on the six remaining standard basis vectors, checking every forced tuple and target multiplicity. It exhausts all normalized W even when supports repeat. Any actual W would give a leaf. No assumptions on mixed lifts are used.

## 6. Checkpoint results and reproduction

Compile:
```
g++ -O3 -std=c++17 sims/au_rank7_star_search42.cpp -o /tmp/au7star
g++ -O3 -std=c++17 sims/au_rank7_complement42.cpp -o /tmp/au7comp
python3 sims/au_rank7_head_types42.py
for m in 131 137 157 251 151 173 0; do
  for c in $(seq 4 4 124); do /tmp/au7star "$m" "$c" 0; done
done
```
Each noncommuting candidate is checked by /tmp/au7comp followed by head code and seven integer columns. The final parameter 0 disables time limits.

As of 13:56:41Z: codes 131,137,157 each 31 completed classes and 31 commuting leaves, zero noncommuting. Code 251 all 31 completed, zero leaves. Code 151 all 31 completed, 11 noncommuting, zero commuting. Code 173 all 31 completed, 1 noncommuting and 12 commuting. Code 0 has 29/31 completed, 5 noncommuting and 6 commuting among those classes. Every one of these 17 noncommuting leaves fails the complementary reconstruction (zero leaves). The two pending split classes are c=4 and c=8. Complete width-seven exclusion follows only if those remaining two classes are fully exhausted and all their noncommuting leaves fail reconstruction (or are otherwise excluded). No claimed full theorem yet, no original count.
