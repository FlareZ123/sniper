# Compression of crossing higher supports to component parities

Agent 52, 2026-12-11. Author-level companion theorem. Analytic proof, core Lean checks and literal packing diagnostics; independent review and external priority pending. No new original-problem count.

Assume I=(z_1,...,z_a)+J (a>=1), with disjoint linear variables, eventual v(I^k)=k+b and reg(I^k)=2k+d. The quadratic part of J consists only of ell>=1 loop squares. All higher minimal generators have squarefree loop support of size at least two by quadratic reduction. Arbitrary overlapping monomial labels on nonloops are allowed.

Let G be the projected pair-decoration graph on the loops, with an edge whenever some minimal generator has precisely those two loop variables. Write c for its number of connected components, including isolated loops. Give edges weight alpha of their pair label. Let H be the simple hypergraph on the c pair components obtained from higher generator supports of size >=3 which meet each component in at most one vertex. Repeated component projections are identified. For H in this hypergraph, set w_H equal to the least label degree of any generator with this component projection (zero for a pure generator).

**Theorem.** For arbitrary crossing supports and all fields,
```
b <= 3*d + c*d + (3*ell)/2 + c*(c-1)/4 - 1
  <= (c+15/2)*d + c*(c-1)/4 + 1/2.
```
The bounds are rounded down to an integer. In particular b=O(d) for a bounded number of projected pair components, with no restriction on the crossing supports or overlap of label variables.

If the vertex-hyperedge incidence graph of H is a forest, then b<=9d. If G has no edges and that incidence graph is a forest, b<=6d. This permits genuinely cross-component higher generators of arbitrary size and arbitrary overlapping labels, not just components respecting the pair graph. The earlier sharper connected and component-respecting results in [A52](parity-spanning-three-agent52.md) still apply to their respective classes.

## 1. Stable component deficit

For a component subset U (parity vector), define
```
delta(U)=min_{Q subset H} [ C(Q)+|U xor boundary(Q)| ],
C(Q)=sum_{H in Q} (|H|-2),
boundary(Q)=xor of all H in Q.
```
Here each hyperedge is a set of pair components; the empty subset is allowed. All operations on subsets use symmetric difference where indicated.

For a loop exponent vector e let U be its component parity (the parity of its total exponent in each component). For any packing of k generators of J, with arbitrary nonloop variables available, the unused loop exponent vector u is nonnegative. Pair factors and squares consume two loop units within a component, and larger supports consume s>=3 units. Thus
```
|e|-2k = sum_{larger factors}(s-2)+|u|.
```
The parity of u in a component is U xor the odd incidences of the larger factors. Hence the right side is at least the sum of their surplus costs and the number of mismatched components.

If a larger support is not transversal across components, the number r of components met oddly is at most s-2: s-r is a positive even integer. Omit such a factor in the parity representation and change the mismatch set by its odd-component support. This increases the mismatch count by at most r, no more than the removed surplus. Duplicate projected transversal edges can be canceled in pairs, preserving parity and reducing surplus. The resulting subset Q of H gives a deficit no greater than the original. Therefore
```
|e|-2k >= delta(U)
```
for every packing, regardless of capacities or label availability.

Conversely, fix a minimum spanning forest F of G, choosing one actual minimum-degree label for each forest edge. For each projected hyperedge H select one generator of weight w_H, and hence a fixed actual loop support. Given an optimizer Q for U, choose one loop representative in each component in U xor boundary(Q), to be left unused. After subtracting those unused units and the actual supports of Q, the residual parity is even in each component. It is the boundary of a subset of F (unique because F is a forest). Use those decorated pair factors and then fill the remaining even exponents with squares. For sufficiently large capacities this constructs a packing with exactly (|e|-delta(U))/2 factors using each selected label at most once. Thus delta is the exact saturated minimum deficit, and it depends only on component parity, even for higher supports which are not transversal.

Each candidate cost has parity |U| modulo two because |H|-2 has the same parity as |H|. Also |delta(U xor {i})-delta(U)|<=1, since changing a single bit changes the mismatch count by at most one. Choose a maximizer U_* and set D=delta(U_*). Then 1<=D<=c and
```
delta(U_* xor {i})=D-1  for every component i.
```
The lower bound follows from any singleton parity having odd nonnegative deficit; the upper from Q empty.

## 2. Cost-bounded incidence-forest optimizers

For every U, there is an optimizing subset Q with
```
C(Q)+sum_{H in Q} w_H <= d,
```
whose incidence graph is a forest.

For the cost bound, choose arbitrarily large loop exponent vectors of parity U and a packing realizing delta(U) as in Section 1. Let k=(|e|-delta(U))/2, and choose a minimal generator g of J^k dividing the constructed product times any unused loop units. A minimal generator of a power is itself a product of k minimal generators of J. Its loop exponents divide e. Consequently this packing also realizes the minimum possible deficit delta(U). Its degree is exactly 2k plus the sum of its larger-factor surplus costs plus the degrees of all nonloop labels. For sufficiently large k the eventual regularity of I^k bounds this degree by 2k+d (restriction to J). Therefore those surplus and label costs total at most d. Applying the omission and duplicate cancellation from Section 1 cannot increase the primary deficit, so it leaves it optimal; it can only decrease the cost excluding mismatches. Replacing remaining labels by their minimum projected degrees cannot increase cost either. This proves the claimed cost bound.

If an optimizing Q has an incidence cycle, let R be the distinct hyperedges along that cycle. There are |R| distinct component vertices which each occur at least twice in R. The odd boundary of R therefore satisfies
```
|boundary(R)| <= sum_{H in R}|H| - 2*|R| = C(R).
```
Removing all of R decreases surplus by C(R) and can increase mismatch by at most |boundary(R)|, so does not increase the deficit. It remains optimal and reduces the number of hyperedges and the nonnegative surplus-plus-label cost. Repeating removes all incidence cycles.

For any incidence forest Q, let h=|Q|, v be its number of touched component vertices, r the number of its nontrivial incidence components, and M=sum_{H in Q}|H|. Then M=v+h-r. Since every edge has size >=3, 3h<=M, giving h<=(v-r)/2. In particular h<=(c-1)/2 for nonempty Q. This counts actual incidences, not projected edge multiplicities.

## 3. A common low-degree witness

For each component i choose an optimal incidence forest Q_i for U_* xor {i} from Section 2. Let Q be their union and set
```
M=sum_{H in Q}|H|, C=C(Q), L=sum_{H in Q} w_H.
```
We have C+L<=c*d and |Q|<=c*(c-1)/2. Choose one actual minimum-degree generator for every projected hyperedge of Q and every pair forest edge. Let lambda be the product of all their nonloop labels. Its degree is W+L, where W is the minimum spanning forest weight of G.

For each original loop vertex v, let m_v count its incidences in the chosen actual supports from Q, and f_v its degree in the pair forest F. Choose exponent
```
e_v=m_v+f_v+1
```
and, in each component if necessary, increase one exponent by one so that the component parity is U_*. Thus
```
|e| <= M+2*(ell-c)+ell+c = M+3*ell-c.
```
Set t=(|e|-D)/2+1, an integer >=1. The parity lower bound in Section 1 implies x^e times *any* nonloop monomial is outside J^t.

For each loop variable x_v, the vector e+1_v has parity U_* xor its component bit. Use the corresponding Q_i, the unused representatives of its mismatch bits, and the pair forest join of the residual parity exactly as in Section 1. All capacities fit: actual high incidences use at most m_v units, unused representatives at most one, and pair forest incidences at most f_v. The remaining even units give squares. Its deficit is D-1, so it has exactly t factors. Every label of this packing divides lambda because its pair edges and projected hyperedges are used at most once. Therefore
```
J^t : (x^e lambda) = (all loop variables).
```
This is a prime colon, not merely a monomial outside the ideal. Transfer through the independent linear summand yields
```
b <= |e|+W+L-t
   = (|e|+D)/2 +W+L-1
   <= (M+3*ell)/2 +W+L-1.
```
The [three-join theorem](parity-spanning-three-agent52.md) bounds W<=3d even with arbitrary larger supports; the [independent-loop estimate](pure-loop-slices-agent52.md) gives ell<=3d+1. Finally
```
M/2 - C = sum_{H in Q}(2-|H|/2) <= |Q|/2.
```
Together with C+L<=c*d this gives the general stated bound. This proof replaces a per-original-vertex set of saturated packings by only c component-parity packings and charges one label per selected projected support.

## 4. Stronger result when the whole crossing hypergraph is an incidence forest

Suppose H itself has incidence graph a forest. Write C_H=sum(|H|-2), L_H=sum w_H, and M_H=sum|H| over the whole family.

For any nonempty subfamily R, use its incidence forest with h edges, v touched vertices, r>=1 components and M=v+h-r. At each touched vertex the degree is positive; each even degree consumes at least one of the total excess incidences sum(deg-1)=h-r. Thus at least v-h+r vertices have odd degree. In particular
```
|boundary(R)| >= v-h+r = C(R)+2*r > C(R).
```
Take U=boundary(H). For any proper Q subset H its omitted R is nonempty and the parity objective is
```
C(Q)+|boundary(R)| > C(Q)+C(R)=C_H.
```
The full H has zero mismatches and cost C_H. It is therefore the unique minimizing projected subset. The empty-family case is immediate.

Apply Section 2's cost-bounded optimizer to this parity. Uniqueness forces
```
C_H+L_H <= d.
```
This is a simultaneous bound on all higher transversal labels and their surplus, not just an individual generator bound. It follows from a saturated power minimal generator and remains valid when labels overlap arbitrarily, nontransversal supports are present, and different actual supports have the same component projection.

Use all of H in the capacity and label product construction of Section 3, rather than the union of Q_i. Since every edge has size >=3, M_H<=3*C_H. Hence
```
b <= (M_H+3*ell)/2 +W+L_H-1
  <= 3*ell/2 +3*d +d +C_H/2 -1
  <= 9*d+1/2.
```
As b is integral, b<=9d. If there are no pair edges then W=0, giving b<=6d. This establishes linear upper envelopes even with crossing higher supports, under the incidence-forest hypothesis.

## Evidence and remaining gap

[Lean](../sims/Hyperforest52.lean) checks eight declarations, including the list-wise even-vertex excess inequality, strict forest-boundary gap, nontransversal omission, local-max neighbor parity, incidence costs and final arithmetic bounds. Lean 4.36.0-rc2 PASS; standard axioms only. The graph incidence, parity, power-degree and colon bridges are analytic above. [Python](../sims/check_hyperforest52.py) independently enumerates subsets of actual projected generators, computes literal packing order by filling squares, and checks 350 random common witnesses (314 forest-projection full-boundary optima) with seed 5215, all PASS. The random tests are diagnostics, not the proof.

The arbitrary many-component, cyclic incidence case remains open for a universal linear bound. A potentially useful route is to choose a small common family of optimal neighbor incidence forests, rather than union all c optimizers; neither a universal bounded-capacity selection nor a constant total label-cost selection is claimed here.
