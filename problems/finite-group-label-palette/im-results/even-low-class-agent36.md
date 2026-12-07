# Even low-degree centers in a four-edge class

**Agent 36, 7 December 2026. Author-level companion to issue #4112. Independent mathematical review and scoped priority pending; no original-problem increment.**

## Theorem

Let G be a finite simple connected elementary-binary-feasible graph of order at least three. Let H be its same-ambient-degree-parity spanning subgraph, and K an even-degree component of H. In the parity-bad case form Q by retaining K and contracting each connected component of G-K to a normal vertex, discarding internal edges. Write L(v) for the equivalence class of v under inseparability by a cut of size at most two in Q.

There is a proper incident-sum labeling of G with the fixed nonzero pair {1,3} in C8 if either:

* v in K has H-degree one, its neighbor belongs to L(v), and |L(v)| >= 3;
* v in K has H-degree two and both H-neighbors belong to L(v).

The second statement includes the tight case L(v) consists of the center and its two neighbors. No ambient edge-connectivity condition, minimum degree of K, or bound on its order is imposed. More generally the reserve argument in Section 2 applies when the entire H-star is in a class with at least one free vertex and its spins can be pinned with total absolute value at most four. The previously proved even-terminal cubic-minimum theorem remains complementary, since it does not demand that a prescribed center's entire star lies in one class.

## 1. Reduction and conventions

Use the parity and Eulerian quotient reduction of [even-terminal-agent36.md](even-terminal-agent36.md), Sections 1–2. In brief, elementary feasibility means H is bipartite with proper bits c of even total. With red edges labeled 3 and the remainder 1, W(v)=d(v)+2r(v)=2d(v)+s(v) modulo eight, where s=2r-d. A proper choice of middle bits c is realized modulo four by red-degree parities p=c-floor(d/2) modulo two whenever their sum is even. A spanning tree realizes any even-total red parity vector. If some H-component has odd order, complement its colors to repair that total. The only remaining case is all H-components even, sum floor(d/2) odd. Complementing the colors of any H-component does not change the total parity.

Q is Eulerian: each K vertex retains its even degree; each normal vertex has even boundary because its original exterior component contains whole odd-degree H-components, all of even order. Q is connected and loopless, possibly with parallel edges. A normal vertex's prescribed red parity is the sum of those of the original vertices. Any quotient solution lifts to G by spanning-tree parity completion inside every exterior component. There are no H-edges from K to its exterior.

Complement K if necessary to arrange c(v)=1 and its neighbors c=0. Flip only c(v), obtaining c'. Thus all vertices in the H-star now have middle bit zero, the total red parity is even, and the only H-edges requiring extra high-bit separation are the star edges. Every other edge is proper by its low or middle bit. We may instead complement K and flip v to get the all-one orientation, but the proof below needs only the zero orientation.

## 2. Small pin reserve using the whole class

Every vertex in a nontrivial four-edge class L of the Eulerian multigraph Q has degree at least four. Pin spin zero or four at each star vertex, with opposite spin for equal ambient degree residues modulo four and equal spin for different residues. For h=1 or 2 one can choose pins of total absolute value <=4: if the number k of equal-residue neighbors is at most one, pin the center at zero and exactly those k neighbors at four; if h=k=2 pin the center at four and both neighbors at zero. These spins are allowed at degree >=4 and have the correct middle bits. All defective edges have W difference four.

Every free vertex in L has a parity-compatible spin interval with lower endpoint <=-2 and upper >=2 (use the largest red-degree interval of the prescribed parity). Outside L the analogous interval contains the real number zero, since all degrees are even and positive. Write g,f for the corresponding red-degree bounds, equal in parity at each vertex, with even total f.

By the classical Lovasz parity-factor theorem in the form used in the even-terminal proof, for disjoint S,T, Z=S union T, e=e_Q(S)+e_Q(T), delta=|boundary_Q(Z)| and tau the number of parity-odd components of Q-Z, the deficit satisfies

    2 eta = 2 e + delta - 2 tau + C,
    C = sum_{u in S} upper_spin(u) - sum_{u in T} lower_spin(u).

Eta is even because sum f is even. If Z is nonempty, every complementary component has positive even boundary, so delta-2tau >=0. For Z empty, tau=0. If Z cuts L properly, some complementary component containing a vertex of L has boundary >=4, because it separates two vertices of L. Hence delta-2tau >=2. With total pin magnitude <=4, C>=-4, giving 2eta>=-2. If Z contains the entire L and L has a free vertex, this free vertex contributes >=2, again 2eta>=-2. If Z misses L, all contributions are nonnegative. Evenness gives eta>=0 in every case. The parity factor exists. This proves both asserted cases whenever L has a free vertex. It also proves the same criterion for larger H-stars whenever pins of total magnitude <=4 exist, e.g. at most one equal-residue neighbor or all equal-residue neighbors. With all pins zero, no reserve is necessary.

## 3. Tight three-vertex class: signed compression

Now h=2 and L={v,a,b}, with v adjacent in H to a,b. As in the preceding even-terminal proof, contracting all four-edge classes of Q gives a bridgeless cactus multigraph. Indeed every distinct pair of classes has a separating 2-cut, and such cuts are unions of classes, so the contraction cannot have a theta or three parallel edges. Each component of that cactus after deleting the vertex L attaches by precisely two edges. Each actual connected component D of Q-L maps into a single such component, so its boundary has size <=2; by connectivity and Eulerianity it has size exactly two. This does not require the classes to be induced connected.

Replace each D by a signed edge between its two boundary endpoints in L, allowing loops. Sign m is the required xor of the two incidence bits: it equals the sum of prescribed red parities in D modulo two. For a signed edge oriented i to j the endpoint bits are x and x xor m. All pairs with that xor can be extended inside D by a spanning tree, independently of other D. Real edges in L are positive (m=0). There are real positive edges 01 and 02 (0=v,1=a,2=b); no real 12 edge because H is bipartite. The compression retains all three degrees and all three singleton cut lower bounds >=4: assign every exterior D to a shore in a cut minimizing its boundary contribution, which is one if the two endpoints lie on opposite shores, zero otherwise. For an even degree d_i put R_i=d_i/2+r_i modulo four. It suffices to realize R_i even for all i and R_0 unequal to R_1,R_2. The red parity constraints are consistent: the global original target has even sum and is realized on connected Q by a spanning tree. The signed compression projects that assignment onto its incidence bits.

For a nonloop pair ij with p positive and q negative edges, let a,b be the counts of ones at i on the respective groups. Its contribution to (r_i,r_j) is (a+b,a+q-b), with 0<=a<=p, 0<=b<=q. At fixed first-endpoint parity t=(a+b) mod2, the second parity is t+q mod2.

If p+q>=3, for either t we can increase one of the counts by two without changing the other or violating its range (if p>=3 use a=t,b=0; if q>=3 use b=t,a=0; otherwise the group with at least two receives count 0 or 2 and the other receives t). Thus there is an available toggle of both endpoint high bits, preserving all parities. For exactly two edges, a pure-sign group has such a toggle at t=0 and is rigid at t=1. A mixed-sign group at t=0 toggles just the first high bit, at t=1 just the second. These observations refer to choices between two assignments at the specified parity, not necessarily a toggle from every given assignment.

A high-bit toggle of one vertex induces one of the three distinct nonzero changes of the two-bit vector (R_0 differs from R_1, R_0 differs from R_2). A toggle of two vertices induces the same change as toggling the omitted vertex. Hence two independent groups with distinct directions allow every difference vector, including (1,1).

Let n_ij be the multiplicities of nonloop pairs. All three are congruent modulo two, since all degrees are even. Also n01,n02>=1, and each incident sum n_ij+n_ik>=4. If they are odd, at least two groups have multiplicity >=3; those have distinct directions at every feasible parity. If they are even and n12=0, both other groups have size >=4. If all three are positive even and at least two have size >=4, the same argument applies. With precisely one group of size >=4, the other groups have size two. Starting from a feasible parity assignment, all three first-endpoint group parities can be toggled simultaneously, since the nonloop support is a triangle and the resulting change at each vertex is even. For either small group select its parity to give a direction distinct from the large group's: for a pure group use parity zero (pair direction), and for a mixed group select one of its two singleton directions. Now select the independent binary choices in the two groups. Loops may be held fixed in this argument.

This covers every multiplicity pattern except n01=n02=n12=2.

## 4. Exact double triangle, certified in Lean

Let m01,m02,m12 count negative nonloop edges, in ranges 0..1,0..1,0..2 respectively because 01 and 02 contain actual positive edges. Each nonloop degree is four. Let P_i,N_i be the positive and negative loop counts. A negative loop contributes exactly one red incidence; positive loops contribute 0,2,...,2P_i. The residue at i is therefore

    R_i = 2+P_i+2N_i + (nonloop red count at i) + 2j_i mod4,
    0<=j_i<=P_i.

Reduce positive counts to p_i=0 if P_i=0, 1 if P_i is odd, 2 otherwise; negative counts to q_i=N_i mod2. The possible loop-adjusted offsets are identical, since P_i-p_i is even and whenever P_i>0 both choices 0 and 2 modulo four occur. For the zero-middle-bit orientation the parity consistency condition becomes

    (m01+m02+m12+p0+p1+p2) mod2 = 0.

The equality follows by summing the three red contributions; negative nonloop edges each contribute one, negative loops have already been included twice in the offset. Conversely the compressed nonloop support is connected, so that one equation is enough for the individual parities.

[PaletteEvenLow36.lean](../sims/PaletteEvenLow36.lean) checks every one of the 1296 consistent zero-orientation profiles by kernel reduction (the theorem double_triangle_c0 is axiom-free). The theorem double_triangle_literal derives actual integer witness counts for all profiles with the stated ranges, correct parities, and both inequalities, rather than merely asserting a Boolean evaluation. It uses only standard axioms. The finite arithmetic plus the graph compression prove the entire tight three-vertex case. The [independent literal Python checker](../sims/palette_even_low_agent36.py) enumerates actual incidence bits by residue DP: 1296 consistent profiles for each orientation, zero failures for c'=0, ten for c'=1 (all with no positive loops). It also checks 438 large-pair and 121 loop-compression profiles. The c'=1 failures are not graph counterexamples; the zero orientation is always available.

## 5. Scope, certificate, and remaining frontier

All quotient reduction and extension steps above are analytic. Lean 4.36.0-rc2 passes ten named declarations: the three deficit lemmas, three pair lemmas, two loop lemmas, the axiom-free finite certificate and the quantified count theorem. Standard axioms only, no sorry or native_decide. The full graph theorem has not been kernel-formalized, and independent review and external priority are pending. The exact leaf case of a size-two class with equal degree residue may have rigid boundary parity, as in [A47's leaf criterion](common-cyclic-eight-agent47.md); it is not asserted here. Stars crossing two-edge classes, and arbitrary bare/noncactus reservoirs without a certified center, remain open. No original count change.
