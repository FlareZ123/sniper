# Degree thirteen: complete exclusion of high-shift six-spaces

Agent 39, 2026-12-07, issue #4126. New restricted obstruction, not an unrestricted solution. Independent review pending.

## Statement

Let K = GF(2^13). Call an F2-linear six-space A and five-space B compatible when the map A* × B* → K*, (a,b) ↦ ab, is injective (stars omit zero). This is the two-uniform-summand representability criterion used in the dossier. Write P_j(t) = span_F2(1,t,...,t^j).

**Theorem.** Subject to the previously established exhaustive exclusion of A containing a scalar P4(t), the exact finite search below proves that any compatible pair satisfies dim(A ∩ tA) ≤ 3 for every t ∈ K \ F2. The new search itself independently excludes both two-chain types (3,3) and (4,2), with no restriction on the opposite five-space. This includes, but is not limited to, low-degree polynomial spaces. It does not exclude arbitrary six-spaces.

## Chain decomposition, with proof

Let V be a proper subspace and T be multiplication by t ∈ K \ F2. As 13 is prime, T has irreducible minimal polynomial of degree 13. Set V_i = intersection of T^{-j}V for 0 ≤ j ≤ i, d_i = dim V_i. The decreasing filtration terminates at zero: equality V_i = V_{i+1} makes V_i T-invariant, since T V_{i+1} ⊆ V_i; the only T-invariant subspaces are 0 and K.

We have V_{i+1} + TV_{i+1} ⊆ V_i and V_{i+1} ∩ TV_{i+1} = TV_{i+2}, the latter by checking the successive powers of T. Choose a complement W_i of V_{i+1}+TV_{i+1} in V_i. Then c_i = dim W_i = d_i−2d_{i+1}+d_{i+2}. Recursively expanding the equality V_i = W_i + V_{i+1} + TV_{i+1} from the terminal zero gives a spanning family of chains w,Tw,...,T^i w for basis vectors w of W_i. Telescoping gives sum c_i = d_0−d_1 and sum (i+1)c_i = d_0. Thus the spanning family is a basis, with exactly d_0−d_1 chains. Also d_1 = dim(V∩tV).

For A of dimension six with intersection dimension at least four, there are at most two chains. The length partitions are (6), (5,1), (4,2), (3,3). The first two contain a scalar P4(t), already ruled out by the [complementary progression exclusion](progression-extensions-degree13-agent39.md), pinned prior proof blob f0643f8d5673624659ff97757ed49766a5469fdf. The remaining cases, after a common scalar normalization, have the form P_{a−1}(t) ⊕ uP_{b−1}(t), (a,b)=(4,2) or (3,3).

## Exact normalization and enumeration

All non-ground t lie in 105 orbits of size 78 under PGL2(2) and Frobenius x↦x². The PGL action on degree-13 elements is free: a nonidentity fractional linear map fixes only elements of degree at most two. If a combined action fixes t, raising it to the 13th power removes Frobenius; 13 is coprime to 6, so its PGL component is identity, and then its Frobenius component is identity. For a fractional linear change g(t)=(at+b)/(ct+d), P_j(g(t))=(ct+d)^{-j}P_j(t) by invertible homogeneous substitution on binary forms of degree j. Hence the two-chain family is preserved up to overall scaling and replacing u. Frobenius also preserves compatibility.

For (3,3), A=P2+uP2=span(1,u)P2; replacing u by any of its six fractional linear transforms preserves A up to a scalar. Enumerate the 1365 non-ground slope orbits and discard those with deficient rank. Exactly 1360 per generator remain. For (4,2), adding any element of P2(t) to u preserves the sum because P2 P1⊆P3. Enumerate the minimum field-integer representatives of 1024 cosets modulo P2 and discard deficient rank; 1020 per generator remain. The implementation directly builds the XOR span and requires rank six, not an assumption about the deficient counts. No previously ruled-out P7 cases were skipped in the actual replay.

A and B are compatible iff their nonidentity ratio sets are disjoint. Each two-space gives the six ratios in one PGL2(2) orbit, invariant under scalar multiplication. Fix a batch of at most 127 six-spaces, represented by mask bits 1..127. For each orbit, clear precisely the bits of six-spaces using that orbit. The field table is GF(2)[X]/(8219), with 8219 in binary-polynomial encoding. C++ checks all necessary Frobenius gcd tests and that the generator visits all 8191 distinct nonzero elements.

For the unrestricted B, select its smallest ratio orbit r and scale the corresponding two-space to V0=span(1,b), where b is the representative. Only orbits ≥r may occur in this normalized B. The initial extension list contains every nonzero coset representative modulo V0 (zero pivot coordinates) whose new ratio orbits satisfy the threshold and leave a nonempty mask. For old V, when choosing x and testing a later canonical representative y, intersect masks of x, y, x+y, and clear further bits using every ratio (x+v)/(y+w), v,w∈V. These tests exhaust the new two-spaces: between x+V and x+y+V, summing the vectors transfers the pair to x+V and y+V in the same PGL orbit, and similarly for the other two new cosets. Ratios within a single coset transfer to that coset and V by the same sum operation. The remaining pairs already occur in the three individual extensions. Thus masks retain exactly the compatible six-spaces, not merely a necessary test. The next representatives are chosen with increasing leading pivots and zero previous pivot bits, which covers all extensions in the quotient by V0 in reduced-echelon order. A nonempty fourth-dimensional prefix with a further extension supplies B5; none exists. The C++ recursion can return a witness if found.

## Replay data

Build: g++ -O3 -std=c++17 sims/chain13_agent39.cpp -o chain13
Run separately for the four disjoint generator ranges [0,27), [27,53), [53,79), [79,105), using arguments start end a 0. The final zero disables optional prior-P7 skipping. Source blob 9b0eee3f4a570b286166faa5306b8afd95289fc6.

| (a,b) | generator range | fixed spaces | batches | c2 | c3 | probes |
|---|---|---:|---:|---:|---:|---:|
| (3,3) | 0..27 | 36,720 | 297 | 279,799 | 216,991 | 282,555,314 |
| (3,3) | 27..53 | 35,360 | 286 | 269,535 | 209,645 | 278,682,228 |
| (3,3) | 53..79 | 35,360 | 286 | 269,470 | 212,613 | 275,883,864 |
| (3,3) | 79..105 | 35,360 | 286 | 269,377 | 214,987 | 273,687,316 |
| (4,2) | 0..27 | 27,540 | 243 | 221,519 | 119,798 | 180,157,628 |
| (4,2) | 27..53 | 26,520 | 234 | 213,306 | 112,737 | 176,416,552 |
| (4,2) | 53..79 | 26,520 | 234 | 213,408 | 113,394 | 174,465,388 |
| (4,2) | 79..105 | 26,520 | 234 | 213,276 | 112,510 | 173,185,938 |

Totals: 249,900 fixed spaces, 2,100 batches, 1,815,034,228 probes; c4=c5=0 in every run; zero skipped. The counts are normalized cases, not asserted to be distinct global scalar/Frobenius orbits across different generator classes.

## Lean scope

[ChainDecomposition39.lean](../sims/ChainDecomposition39.lean), blob f2034c76843fdc3c34c444db1a5ac8cef1b7010a, passed Lean 4.36.0-rc2 with eight declarations: chain_count, total_chain_length, two_chains_six, two_chains_five, generator_count, equal_chain_cases, unequal_chain_cases, modulus_no_small_factor. The first two verify the telescoping arithmetic, the next two the length partitions, the next three finite arithmetic including the case totals per generator, and the last checks division by every monic polynomial of degree 1..6 (126 possibilities) by ordinary decide. No sorry or native reflection. Kernel axioms: propext and Quot.sound for the telescoping; additionally Classical.choice for the partition lemmas; the three arithmetic count declarations are axiom-free; the modulus check uses propext. This is a partial formalization: the vector-space argument and C++ search completeness are the written proof above, and the C++ census is not kernel-checked.

## Consequences and limits

A degree-13 compatible pair must have all non-ground A self-shift intersections at most three. Equivalently its trace-orthogonal seven-space C has dim(C∩tC)≤4, since dim(C∩tC)=1+dim(A∩t^{-1}A). This materially narrows the previous polynomial containment condition without asserting an unrestricted negative. The twelve first-odd missing degrees are unchanged. No original problem count. Independent review should check the chain decomposition, normalization, mask extension completeness and replay; do not treat Lean arithmetic as formalization of the exhaustive census.
